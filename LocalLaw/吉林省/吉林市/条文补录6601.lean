import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第十一条（节选）　国家机关工作人员在文明祭祀管理工作中存在不作为、滥用职权、徇私舞弊等行为，由其所在单位或者相关机关按照规定给予相应处分。
机关承办候选逐项核对
-/
def check_2c90b9e5672d_11 : Rule :=
  ⟨"国家机关工作人员在文明祭祀管理工作中存在不作为、滥用职权、徇私舞弊等行为，", "其所在单位", "相关机关", "按照规定给予相应处分"⟩
theorem rule_2c90b9e5672d_11 (e : Evidence) :
    review check_2c90b9e5672d_11 e = .found ↔ (e check_2c90b9e5672d_11).applicable = .yes ∧
      (documented check_2c90b9e5672d_11 e check_2c90b9e5672d_11.first ∨ documented check_2c90b9e5672d_11 e check_2c90b9e5672d_11.second) :=
  found_iff check_2c90b9e5672d_11 e
example : tests check_2c90b9e5672d_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八十条（节选）　未按照规定建立物业专项维修资金的，发生大中修、更新改造时，由业主委员会或者社区居民委员会（村民委员会）组织实施，
机关承办候选逐项核对
-/
def check_eb7a7c354e0f_80 : Rule :=
  ⟨"未按照规定建立物业专项维修资金的，发生大中修、更新改造时，", "业主委员会", "社区居民委员会（村民委员会）组织", "实施"⟩
theorem rule_eb7a7c354e0f_80 (e : Evidence) :
    review check_eb7a7c354e0f_80 e = .found ↔ (e check_eb7a7c354e0f_80).applicable = .yes ∧
      (documented check_eb7a7c354e0f_80 e check_eb7a7c354e0f_80.first ∨ documented check_eb7a7c354e0f_80 e check_eb7a7c354e0f_80.second) :=
  found_iff check_eb7a7c354e0f_80 e
example : tests check_eb7a7c354e0f_80 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第二十三条（节选）　防汛指挥机构和水行政主管部门的工作人员不认真履行工作职责、滥用职权、徇私舞弊的，按其情节由所在单位或上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_79a6d7b4b86b_23 : Rule :=
  ⟨"防汛指挥机构和水行政主管部门的工作人员不认真履行工作职责、滥用职权、徇私舞弊的，按其情节", "所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_79a6d7b4b86b_23 (e : Evidence) :
    review check_79a6d7b4b86b_23 e = .found ↔ (e check_79a6d7b4b86b_23).applicable = .yes ∧
      (documented check_79a6d7b4b86b_23 e check_79a6d7b4b86b_23.first ∨ documented check_79a6d7b4b86b_23 e check_79a6d7b4b86b_23.second) :=
  found_iff check_79a6d7b4b86b_23 e
example : tests check_79a6d7b4b86b_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
