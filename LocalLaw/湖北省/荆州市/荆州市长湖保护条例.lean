import Std

/- 《荆州市长湖保护条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市长湖保护条例»

/- 原文
第六条　长湖流域保护实行河湖长制。长湖流域各级河湖长负责长湖流域保护和发展相关工作，组织协调解决有关重大问题，对长湖流域保护目标任务完成情况进行督导和考核。
-/

/- 河湖长履职。河湖长负责流域保护和发展，协调解决重大问题并督导考核目标任务。 -/
def lakeChiefDuties (protectionAndDevelopment : Bool) (coordinatesMajorIssues : Bool) (supervises : Bool) (evaluates : Bool) : Bool :=
  protectionAndDevelopment && coordinatesMajorIssues && supervises && evaluates

theorem lakeChiefDuties_with_required_conditions : lakeChiefDuties true true true true = true := by decide

example : lakeChiefDuties true true true true = true := by decide
example : lakeChiefDuties true true true false = false := by decide

/- 原文
第十条　人民检察院或者法律规定的社会组织对污染长湖流域水环境、破坏长湖流域水生态等损害社会公共利益的行为，依法提起诉讼。
人民检察院对在长湖流域生态环境和资源保护领域负有监督管理职责的行政机关和法律、法规授权的其他组织违法行使职权或者不作为，致使社会公共利益受到侵害的，依法提出检察建议、提起诉讼。
-/

/- 第一款的公益诉讼。针对污染水环境或破坏水生态等损害公共利益的行为，由人民检察院或法律规定的社会组织依法起诉。 -/
def lakePublicInterestSuit (eligiblePlaintiff : Bool) (waterEnvironmentalMisconduct : Bool) (publicInterestHarm : Bool) (lawfulFiling : Bool) : Bool :=
  eligiblePlaintiff && waterEnvironmentalMisconduct && publicInterestHarm && lawfulFiling

theorem lakePublicInterestSuit_with_required_conditions : lakePublicInterestSuit true true true true = true := by decide

example : lakePublicInterestSuit true true true true = true := by decide
example : lakePublicInterestSuit true true false true = false := by decide

/- 原文
第十九条　长湖及其主要入湖河道的水体水质根据水功能区划要求，按照不低于国家《地表水环境质量标准》Ⅱ类标准的目标采取保护和污染防治措施。
-/

/- 水质保护目标。在水功能区划要求下，保护和污染防治措施的目标不得低于地表水Ⅱ类标准。 -/
def meetsWaterQualityFloor (classNumber : Nat) : Bool :=
  decide (1 ≤ classNumber ∧ classNumber ≤ 2)

theorem class_two_meets_floor : meetsWaterQualityFloor 2 = true := by decide

example : meetsWaterQualityFloor 1 = true := by decide
example : meetsWaterQualityFloor 3 = false := by decide

/- 原文
第三十三条　市农业农村主管部门应当会同市长湖生态管理机构定期开展长湖流域渔业资源调查、监测，坚持自然增殖和人工放流相结合的原则，保护鲌类鱼等水产种质资源。
长湖设立禁渔区，确定禁渔期。在长湖禁渔区内和禁渔期间，任何单位和个人不得进行捕捞和爆破等水下作业，不得销售非法捕捞的渔获物。国家、省对以特定资源利用、科研调查、苗种繁育和增殖渔业等为目的的捕捞有规定的除外。
-/

/- 渔业资源调查和监测。市农业农村主管部门会同市长湖生态管理机构定期开展渔业资源调查和监测。 -/
def fisherySurveyDuties (jointWork : Bool) (regularWork : Bool) (surveys : Bool) (monitors : Bool) : Bool :=
  jointWork && regularWork && surveys && monitors

theorem fisherySurveyDuties_with_required_conditions : fisherySurveyDuties true true true true = true := by decide

example : fisherySurveyDuties true true true true = true := by decide
example : fisherySurveyDuties false true true true = false := by decide

/- 原文
第四十二条　违反本条例，在长湖保护范围内，由市长湖生态管理机构予以处罚；在长湖保护范围以外的区域，由市、区人民政府相关主管部门按照各自职责予以处罚。
-/

/- 处罚管辖。保护范围内由市长湖生态管理机构处罚，范围外由市、区有关主管部门依职责处罚。 -/
inductive PenaltyAuthority where
  | lakeManagement
  | competentDepartments
  deriving DecidableEq

def penaltyAuthority (withinProtectionArea : Bool) : PenaltyAuthority :=
  if withinProtectionArea then .lakeManagement else .competentDepartments

theorem penalty_inside_assigned_to_lake_agency :
    penaltyAuthority true = .lakeManagement := by decide

example : penaltyAuthority false = .competentDepartments := by decide
example : penaltyAuthority true ≠ .competentDepartments := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市长湖保护条例»
