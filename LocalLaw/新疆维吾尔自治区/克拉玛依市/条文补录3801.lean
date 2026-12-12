import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《克拉玛依市城区路面防滑规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c
原文节选
第四条（节选）　设计单位应当按照防滑标准进行设计；
依规办理核对
-/
def check_e9449ab6540f_4 : Rule := ⟨"设计单位", none, .applyRule, "防滑标准",
    "防滑标准", [], some "进行设计"⟩
theorem rule_e9449ab6540f_4 (e : Evidence) :
    review check_e9449ab6540f_4 e = .unmet ↔ gap check_e9449ab6540f_4 e :=
  gap_iff check_e9449ab6540f_4 e
example : tests check_e9449ab6540f_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第三条（节选）　城市绿化工作应当遵循生态优先、科学规划、政府主导、社会参与、建管并重的原则。
原则适用核对
-/
def check_bf6d1108ee5d_3 : Rule := ⟨"城市绿化工作", none, .principle, "生态优先、科学规划、政府主导、社会参与、建管并重的原则",
    "生态优先、科学规划、政府主导、社会参与、建管并重的原则", [], none⟩
theorem rule_bf6d1108ee5d_3 (e : Evidence) :
    review check_bf6d1108ee5d_3 e = .unmet ↔ gap check_bf6d1108ee5d_3 e :=
  gap_iff check_bf6d1108ee5d_3 e
example : tests check_bf6d1108ee5d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
