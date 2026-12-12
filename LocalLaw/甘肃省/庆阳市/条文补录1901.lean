import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第二十三条（节选）　鼓励乡村建设工匠或者建筑施工单位为从事危险作业的施工人员或者本人办理意外伤害保险，支付保险费。
政策表述与事项
-/
def check_f78c0f63a0fc_23 : Rule := ⟨"", [.encourage], .none, "乡村建设工匠或者建筑施工单位为从事危险作业的施工人员或者本人办理意外伤害保险，支付保险费"⟩
theorem rule_f78c0f63a0fc_23 (e : Evidence) (cs : List Claim) :
    review check_f78c0f63a0fc_23 e cs = .matchesText ↔ applies check_f78c0f63a0fc_23 e cs :=
  matches_iff check_f78c0f63a0fc_23 e cs
example : tests check_f78c0f63a0fc_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第八条（节选）　鼓励采用互联网、物联网等信息化、智能化技术，提升物业服务质量和管理水平，推进智慧小区建设。
政策表述与事项
-/
def check_e39cb1f0f207_8 : Rule := ⟨"", [.encourage], .none, "采用互联网、物联网等信息化、智能化技术，提升物业服务质量和管理水平，推进智慧小区建设"⟩
theorem rule_e39cb1f0f207_8 (e : Evidence) (cs : List Claim) :
    review check_e39cb1f0f207_8 e cs = .matchesText ↔ applies check_e39cb1f0f207_8 e cs :=
  matches_iff check_e39cb1f0f207_8 e cs
example : tests check_e39cb1f0f207_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第七条（节选）　支持和鼓励农村集体经济组织、畜牧业合作经济组织和农民发展舍饲养殖，转变养殖方式。
政策表述与事项
-/
def check_bfba18517205_7 : Rule := ⟨"", [.support, .encourage], .none, "农村集体经济组织、畜牧业合作经济组织和农民发展舍饲养殖，转变养殖方式"⟩
theorem rule_bfba18517205_7 (e : Evidence) (cs : List Claim) :
    review check_bfba18517205_7 e cs = .matchesText ↔ applies check_bfba18517205_7 e cs :=
  matches_iff check_bfba18517205_7 e cs
example : tests check_bfba18517205_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第十六条（节选）　鼓励、支持社会资本参与小流域综合治理、坡耕地综合整治、侵蚀沟治理、淤地坝建设、固沟保塬等水土保持工程项目投资、设计、建设、管护，提升水土流失治理效益。
政策表述与事项
-/
def check_56798317ad8d_16 : Rule := ⟨"", [.encourage, .support], .none, "社会资本参与小流域综合治理、坡耕地综合整治、侵蚀沟治理、淤地坝建设、固沟保塬等水土保持工程项目投资、设计、建设、管护，提升水土流失治理效益"⟩
theorem rule_56798317ad8d_16 (e : Evidence) (cs : List Claim) :
    review check_56798317ad8d_16 e cs = .matchesText ↔ applies check_56798317ad8d_16 e cs :=
  matches_iff check_56798317ad8d_16 e cs
example : tests check_56798317ad8d_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十八条（节选）　鼓励、支持民间资本兴办岐黄中医药馆、国学馆，提升中医药发展水平。
政策表述与事项
-/
def check_56798317ad8d_28 : Rule := ⟨"", [.encourage, .support], .none, "民间资本兴办岐黄中医药馆、国学馆，提升中医药发展水平"⟩
theorem rule_56798317ad8d_28 (e : Evidence) (cs : List Claim) :
    review check_56798317ad8d_28 e cs = .matchesText ↔ applies check_56798317ad8d_28 e cs :=
  matches_iff check_56798317ad8d_28 e cs
example : tests check_56798317ad8d_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
