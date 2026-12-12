import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第四条（节选）　不可移动文物保护工作应当遵循政府主导、属地管理、社会参与的原则。
原则适用核对
-/
def check_43395950b01d_4 : Rule := ⟨"不可移动文物保护工作", none, .principle, "政府主导、属地管理、社会参与的原则",
    "政府主导、属地管理、社会参与的原则", [], none⟩
theorem rule_43395950b01d_4 (e : Evidence) :
    review check_43395950b01d_4 e = .unmet ↔ gap check_43395950b01d_4 e :=
  gap_iff check_43395950b01d_4 e
example : tests check_43395950b01d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第二条（节选）　本市城乡规划的制定、实施、修改、监督检查和规划区内的建设活动，应当遵守本条例。
遵守执行核对
-/
def check_bfe44ea86808_2 : Rule := ⟨"本市城乡规划的制定、实施、修改、监督检查和规划区内的建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bfe44ea86808_2 (e : Evidence) :
    review check_bfe44ea86808_2 e = .unmet ↔ gap check_bfe44ea86808_2 e :=
  gap_iff check_bfe44ea86808_2 e
example : tests check_bfe44ea86808_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第二十一条（节选）　国家机关、基层自治组织、企业事业单位和社会组织应当结合实际情况，积极参加或者组织本单位人员参加文明行为评选、表彰活动。
结合因素核对
-/
def check_94b247d91894_21 : Rule := ⟨"国家机关、基层自治组织、企业事业单位和社会组织", none, .consider, "实际情况",
    "实际情况", [], some "积极参加或者组织本单位人员参加文明行为评选、表彰活动"⟩
theorem rule_94b247d91894_21 (e : Evidence) :
    review check_94b247d91894_21 e = .unmet ↔ gap check_94b247d91894_21 e :=
  gap_iff check_94b247d91894_21 e
example : tests check_94b247d91894_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
