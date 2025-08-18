/// Module: floristeria
module floristeria::Floristeria {
    use sui::vec_map::{Self, VecMap};
    use std::string::String;

    // * Estructura principal
    public struct Floristeria has key, store {
        id: UID,
        ramos: VecMap<u64, Ramillete>,
    }
     
    public struct Ramillete has copy, drop, store {
        titulo: String,
        tipo: String,
        precio: u16,
        disponible: bool
    }

    // * Códigos de error
    const ID_EN_EXISTENCIA: u64 = 10;
    const ID_NO_EXISTENCIA: u64 = 11;

    // * Funciones
    #[allow(lint(self_transfer))]
    public fun crear_floristeria(ctx: &mut TxContext) {
         let floristeria = Floristeria {
         id: object::new(ctx),
         ramos: vec_map::empty(),
     };
        //let ramillete = Ramillete(id: object::new(ctx));
        transfer::transfer(floristeria, tx_context::sender(ctx));
    }

    // * Agrega un ramillete con los datos proporcionados.
    public fun agregar_ramillete(floristeria: &mut Floristeria, identificador: u64, titulo: String, tipo: String, precio: u16, disponible: bool) {
        let ramillete = Ramillete { titulo, tipo, precio, disponible };

        assert!(!floristeria.ramos.contains(&identificador), ID_EN_EXISTENCIA);

        floristeria.ramos.insert(identificador, ramillete)
    }

    // * Actualiza el titulo de un ramillete en base a los datos proporcionados
    public fun actualizar_titulo(floristeria: &mut Floristeria, identificador: u64, titulo: String) {
        assert!(floristeria.ramos.contains(&identificador), ID_NO_EXISTENCIA);

        let titulo_actual = &mut floristeria.ramos.get_mut(&identificador).titulo;
        *titulo_actual = titulo;
    }

    // * Actualiza el tipo  de ramillete en base a los datos proporcionados
    public fun actualizar_tipo(floristeria: &mut Floristeria, identificador: u64, tipo: String) {
        assert!(floristeria.ramos.contains(&identificador), ID_NO_EXISTENCIA);

        let tipo_actual = &mut floristeria.ramos.get_mut(&identificador).tipo;
        *tipo_actual = tipo;
    }

    // * Actualiza el precio de un ramillete  floral en base a los datos proporcionados
    public fun actualizar_precio(floristeria: &mut Floristeria, identificador: u64, precio: u16) {
        assert!(floristeria.ramos.contains(&identificador), ID_NO_EXISTENCIA);

        let precio_actual = &mut floristeria.ramos.get_mut(&identificador).precio;
        *precio_actual = precio;
    }

    // * Actualiza si un ramillete está disponible o no en base a los datos proporcionados
    public fun actualizar_disponibilidad(floristeria: &mut Floristeria, identificador: u64, disponible: bool) {
        assert!(floristeria.ramos.contains(&identificador), ID_NO_EXISTENCIA);

        let disponibilidad_actual = &mut floristeria.ramos.get_mut(&identificador).disponible;
        *disponibilidad_actual = disponible;
    }

    // * Borra un ramillete  en base al ID proporcionado
    public fun borrar_ramillete(floristeria: &mut Floristeria, identificador: u64) {
        assert!(floristeria.ramos.contains(&identificador), ID_NO_EXISTENCIA);

        floristeria.ramos.remove(&identificador);
    }

    // * Borrar la ramillete completa
    public fun eliminar_floristeria(floristeria: Floristeria) {
        let Floristeria { id, ramos: _ } = floristeria;
        id.delete();
    }
    

}

   



   
   
   
   
   
   // use std::string::utf8;

   // fun practica1() {
       
//       let a=100;
  //     let b=a;
  //     print(&b);
       // let saludo=b"Hola mundo";
        //print(&utf8(saludo));
   // }
  //  fun practica2() {
    //    let suma=0;
  //      while (suma < 10) {
  //          suma=suma+1
      //      print (&suma)
      //   }
    //}

   // #[test]
  //  fun prueba() {
  //      practica2();
  //  }

//}




// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions


