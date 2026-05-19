package com.example.miniecommerce.services.impl;

import com.example.miniecommerce.entities.Utilisateurs;
import com.example.miniecommerce.enums.UtilisateurRoleEnum;
import com.example.miniecommerce.repositories.UtilisateursRepositorie;
import com.example.miniecommerce.services.PaniersService;
import com.example.miniecommerce.services.UtilisateurService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@AllArgsConstructor
public class UtilisateurServiceImpl implements UtilisateurService {

    private UtilisateursRepositorie utilisateursRepositorie;
    private PaniersService paniersService;

    @Override
    public Utilisateurs saveUtilisateurs(Utilisateurs utilisateurs) {
        return utilisateursRepositorie.save(utilisateurs);
    }

    @Override
    public Utilisateurs updateUtilisateurs(Utilisateurs utilisateurs) {
        return utilisateursRepositorie.save(utilisateurs);
    }

    @Override
    public void deleteUtilisateurs(Long id) {
        utilisateursRepositorie.deleteById(id);
    }

    @Override
    public Utilisateurs getUtilisateurs(Long id) {
        return utilisateursRepositorie.findById(id).orElse(null);
    }

    @Override
    public void deleteAllUtilisateurs() {
        utilisateursRepositorie.deleteAll();
    }

    @Override
    public List<Utilisateurs> getAllUtilisateurs() {
        return utilisateursRepositorie.findAll();
    }

    @Override
    public Utilisateurs getOrCreateDefaultClient() {
        List<Utilisateurs> tous = utilisateursRepositorie.findAll();
        for (Utilisateurs u : tous) {
            if (u.getUtilisateurRole() == UtilisateurRoleEnum.Client) {
                return u;
            }
        }
        Utilisateurs user = Utilisateurs.builder()
                .nom("")
                .prenom("")
                .email("")
                .UtilisateurRole(UtilisateurRoleEnum.Client)
                .build();
        user = utilisateursRepositorie.save(user);
        paniersService.getOrCreatePanierForUtilisateur(user.getId());
        return user;
    }

    @Override
    public Utilisateurs checkAndGetCurrentUser(jakarta.servlet.http.HttpSession session) {
        Utilisateurs user = (Utilisateurs) session.getAttribute("currentUser");
        if (user == null) {
            user = getOrCreateDefaultClient();
            session.setAttribute("currentUser", user);
        }
        return user;
    }
}
