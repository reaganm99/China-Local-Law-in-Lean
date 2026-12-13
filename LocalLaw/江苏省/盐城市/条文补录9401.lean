import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第二十四条（节选）　收取费用的，应当依法办理相关证照，并参照本条例相关规定进行管理。
按参照援引核对办理
-/
def check_03b784ddc9c4_24 : Rule :=
  ⟨"收取费用的，应当依法办理相关证照，并", "参照", "本条例相关规定", "进行管理", .analogous⟩
theorem rule_03b784ddc9c4_24 (e : Evidence) :
    review check_03b784ddc9c4_24 e = success check_03b784ddc9c4_24.mode ↔
    e.scope check_03b784ddc9c4_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_03b784ddc9c4_24.authority = .yes ∧ e.version check_03b784ddc9c4_24.authority = .yes ∧
    route check_03b784ddc9c4_24 e = .yes ∧ e.performed check_03b784ddc9c4_24.act = .yes ∧
    e.conformity check_03b784ddc9c4_24.authority check_03b784ddc9c4_24.act = .yes :=
  success_iff check_03b784ddc9c4_24 e
example : tests check_03b784ddc9c4_24 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第六十九条（节选）　审计、财政等部门应当按照各自职责和有关规定，对政府投资举办或者接受政府补贴、补助的养老服务机构的财务状况、政府补贴资金使用情况进行监督。
按明文援引核对办理
-/
def check_b2f8fe3a0bd9_69 : Rule :=
  ⟨"审计、财政等部门应当", "按照", "各自职责和有关规定", "对政府投资举办或者接受政府补贴、补助的养老服务机构的财务状况、政府补贴资金使用情况进行监督", .direct⟩
theorem rule_b2f8fe3a0bd9_69 (e : Evidence) :
    review check_b2f8fe3a0bd9_69 e = success check_b2f8fe3a0bd9_69.mode ↔
    e.scope check_b2f8fe3a0bd9_69.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b2f8fe3a0bd9_69.authority = .yes ∧ e.version check_b2f8fe3a0bd9_69.authority = .yes ∧
    route check_b2f8fe3a0bd9_69 e = .yes ∧ e.performed check_b2f8fe3a0bd9_69.act = .yes ∧
    e.conformity check_b2f8fe3a0bd9_69.authority check_b2f8fe3a0bd9_69.act = .yes :=
  success_iff check_b2f8fe3a0bd9_69 e
example : tests check_b2f8fe3a0bd9_69 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第三十六条（节选）　市人民代表大会修改、废止其制定的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_3cc0e546483a_36 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_3cc0e546483a_36 (e : Evidence) :
    review check_3cc0e546483a_36 e = success check_3cc0e546483a_36.mode ↔
    e.scope check_3cc0e546483a_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3cc0e546483a_36.authority = .yes ∧ e.version check_3cc0e546483a_36.authority = .yes ∧
    route check_3cc0e546483a_36 e = .yes ∧ e.performed check_3cc0e546483a_36.act = .yes ∧
    e.conformity check_3cc0e546483a_36.authority check_3cc0e546483a_36.act = .yes :=
  success_iff check_3cc0e546483a_36 e
example : tests check_3cc0e546483a_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第九条（节选）　城市、镇总体规划，按照《中华人民共和国城乡规划法》《江苏省城乡规划条例》的规定编制和审批。
按明文援引核对办理
-/
def check_28c886dec12c_9 : Rule :=
  ⟨"城市、镇总体规划，", "按照", "《中华人民共和国城乡规划法》《江苏省城乡规划条例》的规定", "编制和审批", .direct⟩
theorem rule_28c886dec12c_9 (e : Evidence) :
    review check_28c886dec12c_9 e = success check_28c886dec12c_9.mode ↔
    e.scope check_28c886dec12c_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_28c886dec12c_9.authority = .yes ∧ e.version check_28c886dec12c_9.authority = .yes ∧
    route check_28c886dec12c_9 e = .yes ∧ e.performed check_28c886dec12c_9.act = .yes ∧
    e.conformity check_28c886dec12c_9.authority check_28c886dec12c_9.act = .yes :=
  success_iff check_28c886dec12c_9 e
example : tests check_28c886dec12c_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
