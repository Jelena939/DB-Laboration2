package vetclinic;

import jakarta.persistence.*;

@Entity
    @Table(name = "pet", schema = "vetclinic")
    public class Pet {
        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        @Column(name = "pet_id")
        private Integer petId;

        @Column(name = "name")
        private String name;

        @Column(name = "species")
        private String species;

        public Pet() {}

        public Pet(int petId, String name, String species) {
            this.petId = petId;
            this.name = name;
            this.species = species;
        }
        public Integer getPetId() {return petId;}
        public void setPetId(Integer petId) {this.petId = petId;}

        public String getName() {return name;}

        public void setName(String name) {this.name = name;}

        public String getSpecies() {return species;}

        public void setSpecies(String species) {this.species = species;}
        @Override
        public String toString() {
            return "Pet{" + "petId=" + petId + '\'' +
                    ", name=" + name + '\'' +
                    ", species=" + species +
                    "}";
        }
    }
