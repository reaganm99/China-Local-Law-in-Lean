import Std

/- 《重庆市台湾同胞投资促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
-/

namespace LocalLaw.«重庆市».«重庆市台湾同胞投资促进条例»

/- 原文
第十八条　经有关金融监管部门批准，台湾地区金融机构可以在本市设立银行或者非银行金融机构。
台湾地区金融机构和企业可以按照国家有关规定在本市设立或者参与设立小额贷款公司、融资担保公司和融资租赁公司等地方金融组织。
-/

/- 第一款银行或非银行金融机构。台湾地区金融机构在本市设立所列机构须经有关金融监管部门批准。 -/
inductive FinancialKind where
  | bank
  | nonBank

def meetsEstablishmentConditions (taiwanInstitution inCity approved : Bool)
    (_kind : FinancialKind) : Bool :=
  taiwanInstitution && inCity && approved

theorem noApprovalBlocksBothKinds (taiwanInstitution inCity : Bool) (kind : FinancialKind) :
    meetsEstablishmentConditions taiwanInstitution inCity false kind = false := by
  cases taiwanInstitution <;> cases inCity <;> rfl

example : meetsEstablishmentConditions true true true .bank = true := rfl
example : meetsEstablishmentConditions true true false .nonBank = false := rfl

/- 原文
第二十二条　对台湾同胞投资者的投资不实行国有化和征收；在特殊情况下，根据社会公共利益的需要，对台湾同胞投资者的投资可以依照法律程序实行征收，并给予相应的补偿。
补偿标准以该投资在政府作出征收决定时的市场价值计算，台湾同胞投资者可以依法选择产权调换或者货币补偿，货币补偿款以及按照合理利率计算的利息可以依法兑换外汇、汇回台湾或者汇往境外。
-/

/- 第一款特殊情形征收。特殊情况、社会公共利益需要、法定程序和相应补偿均须具备。 -/
def meetsExpropriationException (special publicNeed legalProcedure compensated : Bool) : Bool :=
  special && publicNeed && legalProcedure && compensated

theorem noPublicNeedBlocksExpropriation (special legalProcedure compensated : Bool) :
    meetsExpropriationException special false legalProcedure compensated = false := by
  cases special <;> rfl

example : meetsExpropriationException true true true true = true := rfl
example : meetsExpropriationException true true true false = false := rfl

/- 原文
第二十三条　市、区县（自治县）人民政府及其有关部门向台湾同胞投资者依法作出的政策承诺，以及在招商引资、政府与社会资本合作等活动中与台湾同胞投资者依法签订的协议，不得违约毁约；因违约毁约侵犯台湾同胞投资者合法权益的，依法承担法律责任。
因国家利益、社会公共利益或者其他法定事由确需改变政府承诺或者协议约定的，应当依照法定权限和程序进行，并对台湾同胞投资者因此受到的损失依法予以补偿。
-/

/- 第二款改变政府承诺或协议约定。法定事由可来自国家利益、社会公共利益或其他法定事由，且须确需改变并遵守法定权限和程序。 -/
def meetsChangeConditions (national publicInterest otherLegal necessary authority procedure : Bool) : Bool :=
  (national || publicInterest || otherLegal) && necessary && authority && procedure

theorem missingProcedureBlocksChange (necessary authority : Bool) :
    meetsChangeConditions true true true necessary authority false = false := by
  cases necessary <;> cases authority <;> rfl

example : meetsChangeConditions false false true true true true = true := rfl
example : meetsChangeConditions true false false false true true = false := rfl

/- 原文
第三十条　市人民政府台商投诉协调中心负责受理台湾同胞投资者的投诉并且根据有关规定履行职责。台湾同胞投资者的重大投诉事项，或者需要多个部门共同处理的投诉事项，可以由市人民政府台商投诉协调中心提请市人民政府协调处理。
司法机关、行政复议机构与台湾事务办事机构建立台湾同胞投资者案件诉调、复调对接机制。
推动本市与其他地区加强区域协作，建立健全台湾同胞投资者投诉信息互通机制和重大投诉纠纷事项通报协调机制。
-/

/- 第一款提请市政府协调。重大投诉或需要多部门共同处理的投诉均可提请市政府协调。 -/
def meetsReferralThreshold (major multipleDepartments : Bool) : Bool :=
  major || multipleDepartments

theorem majorComplaintQualifies (multipleDepartments : Bool) :
    meetsReferralThreshold true multipleDepartments = true := rfl

example : meetsReferralThreshold false true = true := rfl
example : meetsReferralThreshold false false = false := rfl

end LocalLaw.«重庆市».«重庆市台湾同胞投资促进条例»
