import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第十八条（节选）　列席人员因病或者其他特殊原因不能列席会议的，参照本规则第十七条第二款的规定办理请假手续。
按参照援引核对办理
-/
def check_f0f6c9e5c15a_18 : Rule :=
  ⟨"列席人员因病或者其他特殊原因不能列席会议的，", "参照", "本规则第十七条第二款的规定", "办理请假手续", .analogous⟩
theorem rule_f0f6c9e5c15a_18 (e : Evidence) :
    review check_f0f6c9e5c15a_18 e = success check_f0f6c9e5c15a_18.mode ↔
    e.scope check_f0f6c9e5c15a_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f0f6c9e5c15a_18.authority = .yes ∧ e.version check_f0f6c9e5c15a_18.authority = .yes ∧
    route check_f0f6c9e5c15a_18 e = .yes ∧ e.performed check_f0f6c9e5c15a_18.act = .yes ∧
    e.conformity check_f0f6c9e5c15a_18.authority check_f0f6c9e5c15a_18.act = .yes :=
  success_iff check_f0f6c9e5c15a_18 e
example : tests check_f0f6c9e5c15a_18 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十九条（节选）　全市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_f0f6c9e5c15a_39 : Rule :=
  ⟨"全市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_f0f6c9e5c15a_39 (e : Evidence) :
    review check_f0f6c9e5c15a_39 e = success check_f0f6c9e5c15a_39.mode ↔
    e.scope check_f0f6c9e5c15a_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f0f6c9e5c15a_39.authority = .yes ∧ e.version check_f0f6c9e5c15a_39.authority = .yes ∧
    route check_f0f6c9e5c15a_39 e = .yes ∧ e.performed check_f0f6c9e5c15a_39.act = .yes ∧
    e.conformity check_f0f6c9e5c15a_39.authority check_f0f6c9e5c15a_39.act = .yes :=
  success_iff check_f0f6c9e5c15a_39 e
example : tests check_f0f6c9e5c15a_39 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第二十条（节选）　旅游景区、广场、停车场、车站、码头、公园、市场等露天公共场所，经营管理单位应当参照前款规定进行清扫保洁，防止扬尘污染。
按参照援引核对办理
-/
def check_7c48223a669e_20 : Rule :=
  ⟨"旅游景区、广场、停车场、车站、码头、公园、市场等露天公共场所，经营管理单位应当", "参照", "前款规定", "进行清扫保洁，防止扬尘污染", .analogous⟩
theorem rule_7c48223a669e_20 (e : Evidence) :
    review check_7c48223a669e_20 e = success check_7c48223a669e_20.mode ↔
    e.scope check_7c48223a669e_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7c48223a669e_20.authority = .yes ∧ e.version check_7c48223a669e_20.authority = .yes ∧
    route check_7c48223a669e_20 e = .yes ∧ e.performed check_7c48223a669e_20.act = .yes ∧
    e.conformity check_7c48223a669e_20.authority check_7c48223a669e_20.act = .yes :=
  success_iff check_7c48223a669e_20 e
example : tests check_7c48223a669e_20 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
