import Std

/- 《无锡市科技创新促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市科技创新促进条例»

/- 原文
第二十二条　高等学校、科研院所等事业单位对其持有的科技成果，可以依法自主决定成果的实施、转让、许可或者作价投资等转化方式。科技成果转化所获得的收入全部留归单位，收益管理依照有关法律、法规规定执行。
-/

/- 第二十二条第一句的列举方式。高等学校、科研院所等事业单位持有科技成果时，可以依法自主决定成果的实施、转让、许可或作价投资 -/
inductive ListedTransferMode where
  | implementation | transfer | license | investmentInKind
  deriving DecidableEq

def coveredAutonomousDecision (publicInstitution holdsResult actsLawfully : Bool)
    (_mode : ListedTransferMode) : Bool :=
  publicInstitution && holdsResult && actsLawfully

theorem lawfulInvestmentOfHeldResultIsCovered :
    coveredAutonomousDecision true true true .investmentInKind = true := rfl

example : coveredAutonomousDecision true true true .license = true := rfl
example : coveredAutonomousDecision true false true .transfer = false := rfl
example : coveredAutonomousDecision true true false .investmentInKind = false := rfl

/- 原文
第二十四条　高等学校、科研院所等单位应当推动科技成果转化，对于职务科技成果可以按照市场定价的原则，授权科技成果完成人以转让、许可或者入股等方式自主转化。
科技成果完成人在约定期限内没有转化，高等学校、科研院所依法授权他人进行转化的，科技成果完成人应当予以配合。
-/

/- 第二十四条第二款。成果完成人在约定期限内未转化，且高等学校、科研院所依法授权他人转化时，成果完成人应予配合 -/
def cooperationRequired (convertedWithinAgreement lawfulAuthorizationOfAnother : Bool) : Bool :=
  !convertedWithinAgreement && lawfulAuthorizationOfAnother

theorem timelyConversionExcludesCooperationTrigger (lawfulAuthorizationOfAnother : Bool) :
    cooperationRequired true lawfulAuthorizationOfAnother = false := rfl

example : cooperationRequired false true = true := rfl
example : cooperationRequired false false = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市科技创新促进条例»


/- 《无锡市科技创新促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市科技创新促进条例».Extra23

/- 原文
第二十三条　高等学校、科研院所等利用财政性资金形成的职务科技成果，项目承担单位享有所有权的，鼓励按照权利与责任对等、贡献与回报匹配的原则，依法赋予科技成果完成人所有权和使用权，但不得影响国家安全、国家利益和重大社会公共利益。
-/

/- 职务科技成果权利。财政资金形成的职务科技成果在项目承担单位拥有所有权时，鼓励依法赋予完成者权利，须遵循贡献权责原则及国家安全等公共利益条件。 -/
def encouragesResearchRightsGrant (publicFunding institutionOwns lawful balancedRightsAndResponsibility
    contributionMatchesReward harmsNationalSecurity harmsNationalInterest harmsMajorPublicInterest : Bool) : Bool :=
  publicFunding && institutionOwns && lawful && balancedRightsAndResponsibility &&
  contributionMatchesReward && !harmsNationalSecurity && !harmsNationalInterest && !harmsMajorPublicInterest
theorem researchRightsPublicInterestLimit (publicFunding institutionOwns lawful balancedRightsAndResponsibility
    contributionMatchesReward harmsNationalInterest harmsMajorPublicInterest : Bool) :
    encouragesResearchRightsGrant publicFunding institutionOwns lawful balancedRightsAndResponsibility
      contributionMatchesReward true harmsNationalInterest harmsMajorPublicInterest = false := by
  simp [encouragesResearchRightsGrant]
example : encouragesResearchRightsGrant true true true true true false false false = true := by decide
example : encouragesResearchRightsGrant true true true true true false false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市科技创新促进条例».Extra23
