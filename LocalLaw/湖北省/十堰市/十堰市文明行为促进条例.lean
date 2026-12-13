import Std

/- 《十堰市文明行为促进条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市文明行为促进条例»

/- 原文
第二十三条　单位、个人进行房屋室内装饰装修应当文明施工，遵守物业服务人或者居（村）民委员会限制作业时间的具体规定，并采取有效措施减轻、避免对周围居民造成环境噪声污染。
-/

/- 室内装修。遵守限制作业时间并有效降噪 -/
def renovationMeetsRequirements (observesHours mitigatesNoise : Bool) : Bool :=
  observesHours && mitigatesNoise

theorem hours_alone_insufficient :
    renovationMeetsRequirements true false = false := rfl

example : renovationMeetsRequirements true true = true := rfl
example : renovationMeetsRequirements false true = false := rfl

/- 原文
第四十三条　因违反本条例规定应当受到罚款处罚，违法行为人自愿参加相关社会服务的，作出处罚决定的行政执法部门根据违法行为人完成社会服务的情况，可以依法从轻、减轻或者免除罚款处罚。违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。多次违反本条例规定实施不文明行为或者拒不改正的，有关行政执法部门可以从重处罚。
-/

/- 轻微违法不予行政处罚。轻微且及时纠正且没有危害后果时适用本款不予处罚规则 -/
def minorViolationExemption (minor promptlyCorrected causedHarm : Bool) : Bool :=
  minor && promptlyCorrected && !causedHarm

theorem late_correction_excludes_exemption (minor causedHarm : Bool) :
    minorViolationExemption minor false causedHarm = false := by
  cases minor <;> rfl

example : minorViolationExemption true true false = true := rfl
example : minorViolationExemption true true true = false := rfl

end LocalLaw.«湖北省».«十堰市».«十堰市文明行为促进条例»
