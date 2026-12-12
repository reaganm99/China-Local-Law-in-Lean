import Std

/- 《广西壮族自治区民兵预备役工作条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区民兵预备役工作条例»

/- 原文
第八条　各级人民政府和企业、事业单位应当把民兵、预备役人员的政治教育纳入全民国防教育计划，保证人员、时间、内容的落实。
-/

/- 政治教育计划及落实要求。各级人民政府和企业、事业单位将政治教育纳入全民国防教育计划，并保证人员、时间和内容落实。 -/
def educationPlanComplete (included staff time content : Bool) : Bool :=
  included && staff && time && content

theorem educationPlanRequiresAll (staff time content : Bool) :
    educationPlanComplete true staff time content = true ↔
      staff = true ∧ time = true ∧ content = true := by
  cases staff <;> cases time <;> cases content <;> decide

example : educationPlanComplete true true true true = true := by decide
example : educationPlanComplete true true false true = false := by decide

/- 原文
第九条　各级人民政府和企业、事业单位应当围绕经济建设开展民兵、预备役工作，组织发动民兵、预备役人员带头发展生产和扶贫帮困，主动承担急难险重任务。
-/

/- 经济建设事项中的生产和扶贫帮困。仅刻画经济建设相关的组织发动事项，生产发展和扶贫帮困均列为要求。 -/
def civilDevelopmentComplete (production povertyRelief : Bool) : Bool :=
  production && povertyRelief

theorem civilDevelopmentIncludesBoth (production povertyRelief : Bool) :
    civilDevelopmentComplete production povertyRelief = true ↔
      production = true ∧ povertyRelief = true := by
  cases production <;> cases povertyRelief <;> decide

example : civilDevelopmentComplete true true = true := by decide
example : civilDevelopmentComplete true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区民兵预备役工作条例»
