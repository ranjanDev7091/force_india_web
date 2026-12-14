window.fiOpenRazorpay = function (optionsJson, onSuccess, onDismiss) {
  try {
    if (typeof window.Razorpay === 'undefined') {
      if (onDismiss) onDismiss('Unable to load the payment gateway. Please refresh the page and try again.');
      return;
    }

    const opts = JSON.parse(optionsJson);

    const rzpOptions = {
      key: opts.key,
      amount: opts.amount,
      currency: opts.currency || 'INR',
      name: opts.name || 'ForceIndia',
      description: opts.description || 'FORCE Magazine Annual Subscription',
      order_id: opts.order_id,
      prefill: {
        name: opts.prefill_name || '',
        email: opts.prefill_email || '',
        contact: opts.prefill_contact || '',
      },
      theme: {
        color: '#9E1C1C',
      },
      handler: function (response) {
        if (onSuccess) {
          onSuccess(
            JSON.stringify({
              razorpay_payment_id: response.razorpay_payment_id || '',
              razorpay_order_id: response.razorpay_order_id || '',
              razorpay_signature: response.razorpay_signature || '',
            })
          );
        }
      },
      modal: {
        ondismiss: function () {
          if (onDismiss) onDismiss('Payment was cancelled. You can try again anytime.');
        },
      },
    };

    const rzp = new window.Razorpay(rzpOptions);
    rzp.on('payment.failed', function (resp) {
      const reason =
        (resp && resp.error && resp.error.description) ||
        'Payment failed. Please try again.';
      if (onDismiss) onDismiss(reason);
    });
    rzp.open();
  } catch (e) {
    if (onDismiss) onDismiss('Unable to open the payment checkout. Please try again.');
  }
};