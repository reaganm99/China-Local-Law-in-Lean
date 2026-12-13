import Std

/- 《盐城市淮剧保护条例》
盐城市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市淮剧保护条例»

/- 原文
第十四条　淮剧项目的保护单位享有下列权利：
（一）开展知识和技艺传授、生产、展示、讲学、学术研究等活动；
（二）依法向他人提供产品和服务；
（三）参加非公益性活动并获取相应的报酬；
（四）开展保护工作有经济困难的，可以向市或者县（市、区）人民政府及其文化主管部门申请资助；
（五）其他与淮剧保护相关的权利。
-/

/- 第四项资助申请。淮剧项目保护单位开展保护工作有经济困难时，可以向市或者县（市、区）人民政府及其文化主管部门申请资助 -/
inductive ProtectionFundingRecipient where
  | cityGovernment | countyGovernment | cityCultureDepartment | countyCultureDepartment | other

def mayApplyForProtectionFunding (isProtectionUnit hasProtectionFinancialDifficulty : Bool)
    (recipient : ProtectionFundingRecipient) : Bool :=
  isProtectionUnit && hasProtectionFinancialDifficulty &&
    match recipient with
    | .cityGovernment | .countyGovernment | .cityCultureDepartment | .countyCultureDepartment => true
    | .other => false

theorem mayApplyToCityCulture_iff (unit difficulty : Bool) :
    mayApplyForProtectionFunding unit difficulty .cityCultureDepartment = true ↔
      unit = true ∧ difficulty = true := by
  cases unit <;> cases difficulty <;> decide

example : mayApplyForProtectionFunding true true .countyGovernment = true := rfl
example : mayApplyForProtectionFunding true false .cityCultureDepartment = false := rfl
example : mayApplyForProtectionFunding true true .other = false := rfl

/- 原文
第三十六条　市、县（市、区）人民政府应当落实大中专淮剧职业教育生均拨款制度，对中等职业教育淮剧专业学生免收学费。
-/

/- 中等职业教育免学费。对中等职业教育淮剧专业学生免收学费 -/
def huaiOperaTuitionWaiver (inSecondaryVocationalEducation majorsInHuaiOpera : Bool) : Bool :=
  inSecondaryVocationalEducation && majorsInHuaiOpera

theorem huaiOperaTuitionWaiver_iff (secondaryVocational huaiOpera : Bool) :
    huaiOperaTuitionWaiver secondaryVocational huaiOpera = true ↔
      secondaryVocational = true ∧ huaiOpera = true := by
  cases secondaryVocational <;> cases huaiOpera <;> decide

example : huaiOperaTuitionWaiver true true = true := rfl
example : huaiOperaTuitionWaiver true false = false := rfl
example : huaiOperaTuitionWaiver false true = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市淮剧保护条例»


/- 《盐城市淮剧保护条例》
盐城市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市淮剧保护条例».Extra21

/- 原文
第二十一条　鼓励、支持和保障民营表演团体艺术专业人员、民间艺人等淮剧从业人员参与研修研习培训、申报评审职称。
-/

/- 全文。淮剧从业人员参加研修研习培训或申报职称评审属于鼓励、支持和保障范围。 -/
def supportedActivity21 (huaiOperaWorker training titleReview : Bool) : Bool :=
  huaiOperaWorker && (training || titleReview)
theorem folkArtistTitle21 : supportedActivity21 true false true = true := rfl
example : supportedActivity21 true true false = true := rfl
example : supportedActivity21 false true true = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市淮剧保护条例».Extra21
