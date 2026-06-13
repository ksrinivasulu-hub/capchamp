using ProductService as service from '../../srv/product_service';
using from '../../db/schema';

annotate service.Products with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : name,
                Label : 'name',
            },
            {
                $Type : 'UI.DataField',
                Value : rating,
                Label : 'rating',
            },
            {
                $Type : 'UI.DataField',
                Value : emission,
                Label : 'emission',
            },
            {
                $Type : 'UI.DataField',
                Value : price,
                Label : 'price',
            },
            {
                $Type : 'UI.DataField',
                Value : stock,
                Label : 'stock',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Supplier Information',
            ID : 'SupplierInformation',
            Target : '@UI.FieldGroup#SupplierInformation1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Conversations',
            ID : 'Conversations',
            Target : 'conversation/@UI.LineItem#Conversations',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ProductService.fingerPrint',
            Label : '{i18n>Fingerprint}',
            Inline : true,
            Criticality : #Positive,
            IconUrl : 'sap-icon://biometric-thumb',
        },
        {
            $Type : 'UI.DataField',
            Value : name,
            Label : '{i18n>Product}',
            @UI.Importance : #High,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ProductService.orderProduct',
            Label : 'orderProduct',
            Inline : true,
            Criticality : #Negative,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ProductService.createPurchaseOrder',
            Label : '{i18n>Purchaseorder}',
        },
        {
            $Type : 'UI.DataField',
            Value : price,
            Label : '{i18n>Price}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ProductService.updatePrice',
            Label : '{i18n>Updateprice}',
            Inline : true,
            Criticality : #Positive,
            IconUrl : 'sap-icon://edit',
        },
        {
            $Type : 'UI.DataField',
            Value : stock,
            Label : '{i18n>Stock}',
        },
        {
            $Type : 'UI.DataFieldForAnnotation',
            Target : '@UI.DataPoint#criticality',
            Label : '{i18n>5StarRating}',
        },
        {
            $Type : 'UI.DataFieldForAnnotation',
            Target : '@UI.DataPoint#emission',
            Label : 'Emission',
        },
    ],
    UI.HeaderInfo : {
        Title : {
            $Type : 'UI.DataField',
            Value : name,
        },
        TypeName : '',
        TypeNamePlural : '',
        Description : {
            $Type : 'UI.DataField',
            Value : supplier.name,
        },
        TypeImageUrl : 'sap-icon://car-rental',
    },
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ProductService.orderProduct',
            Label : '{i18n>OrderProduct}',
            Criticality : #Negative,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ProductService.fingerPrint',
            Label : 'Fingerprint',
            Determining : true,
            Criticality : #Positive,
        },
    ],
    UI.FieldGroup #SupplierInformation : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : supplier.ID,
                Label : '{i18n>Id}',
            },
            {
                $Type : 'UI.DataField',
                Value : supplier.name,
                Label : '{i18n>Name1}',
            },
            {
                $Type : 'UI.DataField',
                Value : supplier.contact,
                Label : '{i18n>Contact}',
            },
            {
                $Type : 'UI.DataField',
                Value : supplier.city,
                Label : '{i18n>City}',
            },
        ],
    },
    UI.FieldGroup #SupplierInformation1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : supplier.ID,
                Label : 'ID',
            },
            {
                $Type : 'UI.DataField',
                Value : supplier.name,
                Label : 'name',
            },
            {
                $Type : 'UI.DataField',
                Value : supplier.contact,
                Label : 'contact',
            },
            {
                $Type : 'UI.DataField',
                Value : supplier.city,
                Label : 'city',
            },
        ],
    },
    UI.DataPoint #criticality : {
        Value : criticality,
        Visualization : #Rating,
        TargetValue : 5,
    },
    UI.DataPoint #emission : {
        Value : emission,
        Visualization : #Progress,
        TargetValue : 200,
        Criticality : criticality,
    },
    
);

annotate service.Products with {
    supplier @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Suppliers',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : supplier_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'contact',
            },
        ],
    }
};

annotate service.Products.conversation with @(
    UI.LineItem #Conversations : [
        {
            $Type : 'UI.DataField',
            Value : message,
            Label : 'message',
        },
        {
            $Type : 'UI.DataField',
            Value : processor,
            Label : 'processor',
        },
        {
            $Type : 'UI.DataField',
            Value : timestamp,
            Label : 'timestamp',
        },
    ]
);





annotate service.Suppliers with {
    ID @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Suppliers',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : ID,
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'city',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'contact',
                },
            ],
        },
        Common.ValueListWithFixedValues : false,
        Common.Text : name,
)};

