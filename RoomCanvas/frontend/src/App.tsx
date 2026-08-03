import { useEffect, useState } from "react";

type HealthResponse = {
  status: string;
};

function App() {
  const [status, setStatus] = useState("Checking backend...");

  useEffect(() => {
    async function checkBackend() {
      try {
        const apiUrl = import.meta.env.VITE_API_URL;

        const response = await fetch(`${apiUrl}/api/health`);

        if (!response.ok) {
          throw new Error(`Request failed with status ${response.status}`);
        }

        const data: HealthResponse = await response.json();
        setStatus(`Backend status: ${data.status}`);
      } catch (error) {
        console.error(error);
        setStatus("Could not connect to the backend");
      }
    }

    void checkBackend();
  }, []);

  return (
    <main>
      <h1>Roomly</h1>
      <p>{status}</p>
    </main>
  );
}

export default App;