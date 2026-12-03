(() => {
    "use strict";

    const form = document.querySelector("[data-dept-validation]");
    if (!form) {
        return;
    }

    const textEncoder = new TextEncoder();
    const rules = {
        deptno: {
            pattern: /^[1-9]\d?$/,
            message: "부서번호는 1부터 99까지의 정수로 입력하세요."
        },
        dname: {
            pattern: /^(?=.*\S)[\s\S]+$/,
            maxBytes: 14,
            emptyMessage: "부서명을 입력하세요.",
            lengthMessage: "부서명은 한글 4자 또는 영문 14자 이내로 입력하세요."
        },
        loc: {
            pattern: /^(?=.*\S)[\s\S]+$/,
            maxBytes: 13,
            emptyMessage: "지역을 입력하세요.",
            lengthMessage: "지역은 한글 4자 또는 영문 13자 이내로 입력하세요."
        }
    };

    function setState(input, isValid, message) {
        const feedback = document.getElementById(`${input.id}-feedback`);
        input.classList.toggle("is-valid", isValid);
        input.classList.toggle("is-invalid", !isValid);
        input.setAttribute("aria-invalid", String(!isValid));

        if (feedback && !isValid) {
            feedback.textContent = message;
        }
    }

    function validate(input) {
        const rule = rules[input.id];
        if (!rule || input.readOnly) {
            return true;
        }

        const value = input.value;
        if (!rule.pattern.test(value)) {
            setState(input, false, rule.emptyMessage || rule.message);
            return false;
        }

        if (rule.maxBytes && textEncoder.encode(value).length > rule.maxBytes) {
            setState(input, false, rule.lengthMessage);
            return false;
        }

        setState(input, true, "");
        return true;
    }

    const inputs = Array.from(form.querySelectorAll("input[data-validate]"));

    inputs.forEach((input) => {
        input.addEventListener("input", () => validate(input));
        input.addEventListener("blur", () => validate(input));
    });

    form.addEventListener("submit", (event) => {
        for (const input of inputs) {
            if (!validate(input)) {
                event.preventDefault();
                input.focus();
                return;
            }
        }
    });
})();
