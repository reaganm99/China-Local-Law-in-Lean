import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第三条（节选）　公共停车场的建设与管理，应当遵循政府主导、社会参与、便民利民、依法管理的原则。
原则适用核对
-/
def check_076b07001083_3 : Rule := ⟨"公共停车场的建设与管理，", none, .principle, "政府主导、社会参与、便民利民、依法管理的原则",
    "政府主导、社会参与、便民利民、依法管理的原则", [], none⟩
theorem rule_076b07001083_3 (e : Evidence) :
    review check_076b07001083_3 e = .unmet ↔ gap check_076b07001083_3 e :=
  gap_iff check_076b07001083_3 e
example : tests check_076b07001083_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第三条（节选）　学校食品安全管理工作应当遵循预防为主、全程管控、社会共治、安全有序的原则。
原则适用核对
-/
def check_8770546c87ce_3 : Rule := ⟨"学校食品安全管理工作", none, .principle, "预防为主、全程管控、社会共治、安全有序的原则",
    "预防为主、全程管控、社会共治、安全有序的原则", [], none⟩
theorem rule_8770546c87ce_3 (e : Evidence) :
    review check_8770546c87ce_3 e = .unmet ↔ gap check_8770546c87ce_3 e :=
  gap_iff check_8770546c87ce_3 e
example : tests check_8770546c87ce_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第三条（节选）　文明行为促进工作应当坚持党的领导、法治与德治相结合、倡导与规范相结合、政府主导与社会共治相结合、教育与奖惩相结合的原则。
原则适用核对
-/
def check_8f3d0a0a6e65_3 : Rule := ⟨"文明行为促进工作", none, .principle, "党的领导、法治与德治相结合、倡导与规范相结合、政府主导与社会共治相结合、教育与奖惩相结合的原则",
    "党的领导、法治与德治相结合、倡导与规范相结合、政府主导与社会共治相结合、教育与奖惩相结合的原则", [], none⟩
theorem rule_8f3d0a0a6e65_3 (e : Evidence) :
    review check_8f3d0a0a6e65_3 e = .unmet ↔ gap check_8f3d0a0a6e65_3 e :=
  gap_iff check_8f3d0a0a6e65_3 e
example : tests check_8f3d0a0a6e65_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第三条（节选）　电梯安全管理工作应当坚持安全第一、预防为主、综合管理、多元共治的原则。
原则适用核对
-/
def check_21708708c562_3 : Rule := ⟨"电梯安全管理工作", none, .principle, "安全第一、预防为主、综合管理、多元共治的原则",
    "安全第一、预防为主、综合管理、多元共治的原则", [], none⟩
theorem rule_21708708c562_3 (e : Evidence) :
    review check_21708708c562_3 e = .unmet ↔ gap check_21708708c562_3 e :=
  gap_iff check_21708708c562_3 e
example : tests check_21708708c562_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
