import Std

/- 《哈尔滨市城乡容貌和环境卫生条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城乡容貌和环境卫生条例»

/- 原文
第三条　城乡容貌和环境卫生工作坚持统一领导、分级管理、分区负责、专业服务和社会参与相结合的原则。
-/

/- 城乡容貌和环境卫生工作。原则要求结合统一领导、分级管理、分区负责、专业服务和社会参与。 -/
def followsJointPrinciples (unified tiered zoned professional publicParticipation : Bool) : Bool :=
  unified && tiered && zoned && professional && publicParticipation

theorem missingParticipation (u t z p : Bool) :
    followsJointPrinciples u t z p false = false := by
  simp [followsJointPrinciples]

example : followsJointPrinciples true true true true true = true := by decide
example : followsJointPrinciples true true false true true = false := by decide

/- 原文
第二十九条　从事城市生活垃圾清扫、收集、运输、处理和建筑垃圾处置等直接关系公共利益项目的经营市场准入，实行特许经营制度。
-/

/- 直接关系公共利益项目的经营市场准入。城市生活垃圾清扫、收集、运输、处理和建筑垃圾处置等公共利益项目实行特许经营。 -/
inductive WasteActivity where
  | cleaning | collection | transportation | treatment | constructionDisposal | other

def franchiseRequired (activity : WasteActivity) (directPublicInterest isMarketEntry : Bool) : Bool :=
  isMarketEntry && (match activity with
    | .other => directPublicInterest
    | _ => true)

theorem constructionWasteFranchise :
    franchiseRequired .constructionDisposal true true = true := rfl

example : franchiseRequired .transportation true true = true := by decide
example : franchiseRequired .other false true = false := by decide
example : franchiseRequired .cleaning true false = false := by decide

/- 原文
第七十八条　本条例所称的主要街路，由市、县（市）人民政府确定并公布。
-/

/- 主要街路的确定与公布。由市、县（市）人民政府确定并公布主要街路。 -/
inductive StreetAuthority where
  | municipalGovernment | countyLevelGovernment | other

def meetsStreetDesignationRule (authority : StreetAuthority) (determined published : Bool) : Bool :=
  match authority with
  | .municipalGovernment | .countyLevelGovernment => determined && published
  | .other => false

theorem municipalDeterminationNeedsPublication :
    meetsStreetDesignationRule .municipalGovernment true false = false := rfl

example : meetsStreetDesignationRule .countyLevelGovernment true true = true := by decide
example : meetsStreetDesignationRule .other true true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城乡容貌和环境卫生条例»
