%module(directors="1") PyIndi
%{
#include <indiversion.h>
#include <indibase.h>
#include <indiapi.h>
#include <baseclient.h>
#include <basedevice.h>


#include <indiproperty.h>
#include <indiproperties.h>

#include <indipropertybasic.h>
#include <indipropertytext.h>
#include <indipropertynumber.h>
#include <indipropertyswitch.h>
#include <indipropertylight.h>
#include <indipropertyblob.h>

#include <stdexcept>
%}

%include "std_vector.i"
%include "std_except.i"
%include "std_string.i"
%include "stdint.i"

%implicitconv INDI::Property;

%feature("director") BaseMediator;
%feature("director") BaseClient;

%feature("director:except") {
    if( $error != NULL ) {
        PyObject *ptype, *pvalue, *ptraceback;
        PyErr_Fetch( &ptype, &pvalue, &ptraceback );
        PyErr_Restore( ptype, pvalue, ptraceback );
        PyErr_Print();
        Py_Exit(1);
    }
} 

%template(BaseDeviceVector) std::vector<INDI::BaseDevice *>;
%template(PropertyVector) std::vector<INDI::Property *>;

%include <indiversion.h>
%include <indimacros.h>
%include <indibasetypes.h>
%include <indibase.h>
%include <indiapi.h>
%include <baseclient.h>
%include <basedevice.h>
%include <indiwidgettraits.h>

// INDI::PropertyView (low-level decorator for IXXXPropertyView)
// INDI::WidgetView (low-level decorator for IXXX)
%ignore INDI::PropertyView::apply;
%ignore INDI::PropertyView::define;
%ignore INDI::PropertyView::vapply;
%ignore INDI::PropertyView::vdefine;

%include <indiwidgetview.h>
%include <indipropertyview.h>

%exception {
    try {
        $action
    } catch (std::out_of_range &e) {
      SWIG_exception(SWIG_IndexError, "Index out of bounds");
    }
}

/* Disable problematic copy constructors for WidgetView to avoid template compilation issues with SWIG 4.3+ and modern GCC */
%feature("ignore") INDI::WidgetView<IText>::WidgetView(const INDI::WidgetView &);
%feature("ignore") INDI::WidgetView<IText>::WidgetView(INDI::WidgetView &&);
%feature("ignore") INDI::WidgetView<INumber>::WidgetView(const INDI::WidgetView &);
%feature("ignore") INDI::WidgetView<INumber>::WidgetView(INDI::WidgetView &&);
%feature("ignore") INDI::WidgetView<ISwitch>::WidgetView(const INDI::WidgetView &);
%feature("ignore") INDI::WidgetView<ISwitch>::WidgetView(INDI::WidgetView &&);
%feature("ignore") INDI::WidgetView<ILight>::WidgetView(const INDI::WidgetView &);
%feature("ignore") INDI::WidgetView<ILight>::WidgetView(INDI::WidgetView &&);
%feature("ignore") INDI::WidgetView<IBLOB>::WidgetView(const INDI::WidgetView &);
%feature("ignore") INDI::WidgetView<IBLOB>::WidgetView(INDI::WidgetView &&);

/* Instantiate WidgetView templates so SWIG wraps their methods */
%template(WidgetViewText)     INDI::WidgetView<IText>;
%template(WidgetViewNumber)   INDI::WidgetView<INumber>;
%template(WidgetViewSwitch)   INDI::WidgetView<ISwitch>;
%template(WidgetViewLight)    INDI::WidgetView<ILight>;
%template(WidgetViewBlob)     INDI::WidgetView<IBLOB>;

/* Provide index and len helpers for each concrete PropertyView specialization */
%extend INDI::PropertyView<IText> {
  const INDI::WidgetView<IText> * __getitem__(int index) {
    if (index >= $self->count()) {
      throw std::out_of_range("Index out of bounds");
    }
    return $self->at(index);
  }

  int __len__() {
    return $self->count();
  }
}

%extend INDI::PropertyView<INumber> {
  const INDI::WidgetView<INumber> * __getitem__(int index) {
    if (index >= $self->count()) {
      throw std::out_of_range("Index out of bounds");
    }
    return $self->at(index);
  }

  int __len__() {
    return $self->count();
  }
}

%extend INDI::PropertyView<ISwitch> {
  const INDI::WidgetView<ISwitch> * __getitem__(int index) {
    if (index >= $self->count()) {
      throw std::out_of_range("Index out of bounds");
    }
    return $self->at(index);
  }

  int __len__() {
    return $self->count();
  }
}

%extend INDI::PropertyView<ILight> {
  const INDI::WidgetView<ILight> * __getitem__(int index) {
    if (index >= $self->count()) {
      throw std::out_of_range("Index out of bounds");
    }
    return $self->at(index);
  }

  int __len__() {
    return $self->count();
  }
}

%extend INDI::PropertyView<IBLOB> {
  const INDI::WidgetView<IBLOB> * __getitem__(int index) {
    if (index >= $self->count()) {
      throw std::out_of_range("Index out of bounds");
    }
    return $self->at(index);
  }

  int __len__() {
    return $self->count();
  }
}

// INDI::Property - generic container for INDI properties
%ignore INDI::Property::apply;
%ignore INDI::Property::define;
%ignore INDI::Property::vapply;
%ignore INDI::Property::vdefine;

%include <indiproperty.h>

// INDI::Property Typed -typed container for INDI properties
%ignore INDI::PropertyBasic::apply;
%ignore INDI::PropertyBasic::define;
%ignore INDI::PropertyBasic::vapply;
%ignore INDI::PropertyBasic::vdefine;
%ignore INDI::PropertyBasic::operator->;

%include <indipropertybasic.h>

/* Provide indexed accessors for each concrete PropertyBasic specialization */
%extend INDI::PropertyBasic<IText> {
  const INDI::WidgetView<IText> * __getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->size()) throw std::out_of_range("PropertyBasic index out of bounds");
    return $self->at(index);
  }

  int __len__() {
    return $self->size();
  }
}

%extend INDI::PropertyBasic<INumber> {
  const INDI::WidgetView<INumber> * __getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->size()) throw std::out_of_range("PropertyBasic index out of bounds");
    return $self->at(index);
  }

  int __len__() {
    return $self->size();
  }
}

%extend INDI::PropertyBasic<ISwitch> {
  const INDI::WidgetView<ISwitch> * __getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->size()) throw std::out_of_range("PropertyBasic index out of bounds");
    return $self->at(index);
  }

  int __len__() {
    return $self->size();
  }
}

%extend INDI::PropertyBasic<ILight> {
  const INDI::WidgetView<ILight> * __getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->size()) throw std::out_of_range("PropertyBasic index out of bounds");
    return $self->at(index);
  }

  int __len__() {
    return $self->size();
  }
}

%extend INDI::PropertyBasic<IBLOB> {
  const INDI::WidgetView<IBLOB> * __getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->size()) throw std::out_of_range("PropertyBasic index out of bounds");
    return $self->at(index);
  }

  int __len__() {
    return $self->size();
  }
}

%template(PropertyBasicText)   INDI::PropertyBasic<IText>;
%template(PropertyBasicNumber) INDI::PropertyBasic<INumber>;
%template(PropertyBasicSwitch) INDI::PropertyBasic<ISwitch>;
%template(PropertyBasicLight)  INDI::PropertyBasic<ILight>;
%template(PropertyBasicBlob)   INDI::PropertyBasic<IBLOB>;

%include <indipropertytext.h>
%include <indipropertynumber.h>
%include <indipropertyswitch.h>
%include <indipropertylight.h>
%include <indipropertyblob.h>

typedef enum {
B_NEVER=0,
B_ALSO,
B_ONLY
} BLOBHandling;

%extend _ITextVectorProperty {
  IText *__getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->ntp) throw std::out_of_range("VectorProperty index out of bounds");
    return $self->tp + index;
  }
  int __len__() {
    return $self->ntp;
  }
 };
%extend _INumberVectorProperty {
  INumber *__getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->nnp) throw std::out_of_range("VectorProperty index out of bounds");
    return $self->np + index;
  }
  int __len__() {
    return $self->nnp;
  }
 };
%extend _ISwitchVectorProperty {
  ISwitch *__getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->nsp) throw std::out_of_range("VectorProperty index out of bounds");
    return $self->sp + index;
  }
  int __len__() {
    return $self->nsp;
  }
 };
%extend _ILightVectorProperty {
  ILight *__getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->nlp) throw std::out_of_range("VectorProperty index out of bounds");
    return $self->lp + index;
  }
  int __len__() {
    return $self->nlp;
  }
 };
%extend _IBLOBVectorProperty {
  IBLOB *__getitem__(int index) throw(std::out_of_range) {
    if (index >= $self->nbp) throw std::out_of_range("VectorProperty index out of bounds");
    return $self->bp + index;
  }
  int __len__() {
    return $self->nbp;
  }
 };


%extend IBLOB {
  PyObject *getblobdata() {
    PyObject *result;

    PyGILState_STATE gstate;
    gstate = PyGILState_Ensure();

    result = PyByteArray_FromStringAndSize((const char*) $self->blob, $self->size);

    PyGILState_Release(gstate);

    return result;
  }
 };


%ignore INDI::Properties::at;
%ignore INDI::Properties::front;
%ignore INDI::Properties::back;
%ignore INDI::Properties::empty;

%include <indiproperties.h>

%extend INDI::Properties {
  INDI::Property * __getitem__(int index) throw(std::out_of_range) {
    if ((unsigned int)index >= $self->size()) throw std::out_of_range("Properties index out of bounds");
    return &($self->at(index));
  }

  int __len__() {
    return $self->size();
  }
}


%extend INDI::BaseClient {
  %typemap(in) (char *data, long len) {
    $1 = PyBytes_AsString($input);
    $2 = PyBytes_Size($input);
  }


  public:
    void sendOneBlobFromBuffer(const char *name, const char *type, char *data, long len) {
      $self->sendOneBlob(name, len, type, (void*)(data));
    }
 }
