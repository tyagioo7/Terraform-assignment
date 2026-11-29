const form = document.getElementById("asgardForm")

    const output = document.getElementById("output")


    form.addEventListener("submit", async (event) => {
        event.preventDefault()



        const formdata = {
            superpower: document.getElementById('power').value.trim(),
            galaxy: document.getElementById('home').value.trim(),
            stay: document.getElementById('days').value.trim()
        };


        try {

            const response = await fetch('/api/data', {
                method: "POST",
                headers: {
                    "Content-type": "application/json"
                },
                body: JSON.stringify(formdata)
            })

            const result = await response.json()

            if (!response.ok) {
                throw new Error(result.message || "Request failed")
            }

            output.textContent = JSON.stringify(result, null, 2);

            alert(result.message)



        } catch (error) {

            console.log(error.message);

            output.textContent = `Error: ${error.message}`


        }
    })