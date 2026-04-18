import { useParams, Link } from "react-router-dom";

function MovieDetails({ movies }) {
  const { id } = useParams();

  const movie = movies.find((m) => m.id === Number(id));

  if (!movie) {
    return <h2>Film non trouvé</h2>;
  }

  return (
    <div style={{ padding: "20px" }}>
      <h1>{movie.title}</h1>

      <p>{movie.description}</p>

      <iframe
        width="600"
        height="350"
        src={movie.trailer}
        title={movie.title}
        frameBorder="0"
        allowFullScreen
      ></iframe>

      <br /><br />

      <Link to="/">⬅ Retour à l'accueil</Link>
    </div>
  );
}

export default MovieDetails;