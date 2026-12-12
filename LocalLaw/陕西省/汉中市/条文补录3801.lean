import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第四条（节选）　农村供水应当遵循政府主导、社会参与、因地制宜、节约用水、保障安全的原则。
原则适用核对
-/
def check_30ee02ec2b22_4 : Rule := ⟨"农村供水", none, .principle, "政府主导、社会参与、因地制宜、节约用水、保障安全的原则",
    "政府主导、社会参与、因地制宜、节约用水、保障安全的原则", [], none⟩
theorem rule_30ee02ec2b22_4 (e : Evidence) :
    review check_30ee02ec2b22_4 e = .unmet ↔ gap check_30ee02ec2b22_4 e :=
  gap_iff check_30ee02ec2b22_4 e
example : tests check_30ee02ec2b22_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第十二条（节选）　新建、改建、扩建的公共建筑、商业街区、住宅小区、大（中）型建筑等，应当按照规划要求配建、增建停车场。
依规办理核对
-/
def check_81c89f070323_12 : Rule := ⟨"新建、改建、扩建的公共建筑、商业街区、住宅小区、大（中）型建筑等，", none, .applyRule, "规划要求",
    "规划要求", [], some "配建、增建停车场"⟩
theorem rule_81c89f070323_12 (e : Evidence) :
    review check_81c89f070323_12 e = .unmet ↔ gap check_81c89f070323_12 e :=
  gap_iff check_81c89f070323_12 e
example : tests check_81c89f070323_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
