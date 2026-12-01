package seminar7.repository.db;
import java.sql.*;
import seminar7.repository.RepositoryException;

import seminar7.domain.Movie;
import seminar7.domain.validators.Validator;
import seminar7.repository.Repository;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class MovieDBRepository implements Repository<Long,Movie> {
    private final Validator<Movie> validator;
    private final String url;
    private final String username;
    private final String password;

    public MovieDBRepository(Validator<Movie> validator, String url, String username, String password) {
        this.validator = validator;
        this.url = url;
        this.username = username;
        this.password = password;
    }

    @Override
    public Optional<Movie> findOne(Long id) {
        return Optional.empty();
    }

    @Override
    public Iterable<Movie> findAll() {
        List<Movie> movies = new ArrayList<>();
        String sql = "SELECT id, titlu, regizor, an, durata FROM filme";

        try (Connection connection = DriverManager.getConnection(url, username, password);
             PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Long id = rs.getLong("id");
                String title = rs.getString("titlu");
                String director = rs.getString("regizor");
                int year = rs.getInt("an");
                int duration = rs.getInt("durata");

                Movie movie = new Movie(title, director, year, duration);
                movie.setId(id);
                movies.add(movie);
            }
            return movies;
        } catch (SQLException e) {
            throw new RepositoryException("Error finding all movies", e);
        }
    }

    @Override
    public Optional<Movie> save(Movie entity) {
        return Optional.empty();
    }

    @Override
    public Optional<Movie> delete(Long id) {
        return Optional.empty();
    }

    @Override
    public Optional<Movie> update(Movie entity) {
        return Optional.empty();
    }


    public List<Movie> findByDirector(String director) {
        List<Movie> movies = new ArrayList<>();
        // TODO: Implement the logic to retrieve movies by director order by year from the database
        return movies;
    }
}
