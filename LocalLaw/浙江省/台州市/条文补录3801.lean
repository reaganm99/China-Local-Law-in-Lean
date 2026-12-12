import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第三条（节选）　传统村落保护和利用应当遵循保护优先、合理利用、活态传承、注重民生、因地制宜、分类推进、政府主导、村民自主的原则。
原则适用核对
-/
def check_eb7ff3bd2059_3 : Rule := ⟨"传统村落保护和利用", none, .principle, "保护优先、合理利用、活态传承、注重民生、因地制宜、分类推进、政府主导、村民自主的原则",
    "保护优先", ["合理利用", "活态传承", "注重民生", "因地制宜", "分类推进", "政府主导", "村民自主"], none⟩
theorem rule_eb7ff3bd2059_3 (e : Evidence) :
    review check_eb7ff3bd2059_3 e = .unmet ↔ gap check_eb7ff3bd2059_3 e :=
  gap_iff check_eb7ff3bd2059_3 e
example : tests check_eb7ff3bd2059_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第三条（节选）　市容和环境卫生管理应当遵循统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则。
原则适用核对
-/
def check_4a0e015fb313_3 : Rule := ⟨"市容和环境卫生管理", none, .principle, "统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则",
    "统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则", [], none⟩
theorem rule_4a0e015fb313_3 (e : Evidence) :
    review check_4a0e015fb313_3 e = .unmet ↔ gap check_4a0e015fb313_3 e :=
  gap_iff check_4a0e015fb313_3 e
example : tests check_4a0e015fb313_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第三条（节选）　居家养老服务应当遵循政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则。
原则适用核对
-/
def check_173307afd12c_3 : Rule := ⟨"居家养老服务", none, .principle, "政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则",
    "政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则", [], none⟩
theorem rule_173307afd12c_3 (e : Evidence) :
    review check_173307afd12c_3 e = .unmet ↔ gap check_173307afd12c_3 e :=
  gap_iff check_173307afd12c_3 e
example : tests check_173307afd12c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第三条（节选）　城墙保护应当遵循尊重历史、保护为主、安全优先、合理利用、依法管理的原则。
原则适用核对
-/
def check_898bf84f1a66_3 : Rule := ⟨"城墙保护", none, .principle, "尊重历史、保护为主、安全优先、合理利用、依法管理的原则",
    "尊重历史、保护为主、安全优先、合理利用、依法管理的原则", [], none⟩
theorem rule_898bf84f1a66_3 (e : Evidence) :
    review check_898bf84f1a66_3 e = .unmet ↔ gap check_898bf84f1a66_3 e :=
  gap_iff check_898bf84f1a66_3 e
example : tests check_898bf84f1a66_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
