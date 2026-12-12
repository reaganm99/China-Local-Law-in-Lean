import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第十三条（节选）　流入小南海水库、南海泉、彰武水库的水流水质应当满足相应水体水质要求。
符合要求核对
-/
def check_fb2c2dd231f7_13 : Rule := ⟨"流入小南海水库、南海泉、彰武水库的水流水质", none, .matchRule, "相应水体水质要求",
    "相应水体水质要求", [], none⟩
theorem rule_fb2c2dd231f7_13 (e : Evidence) :
    review check_fb2c2dd231f7_13 e = .unmet ↔ gap check_fb2c2dd231f7_13 e :=
  gap_iff check_fb2c2dd231f7_13 e
example : tests check_fb2c2dd231f7_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第三条（节选）　卫河保护应当坚持统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则。
原则适用核对
-/
def check_47cf90c40795_3 : Rule := ⟨"卫河保护", none, .principle, "统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则",
    "统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则", [], none⟩
theorem rule_47cf90c40795_3 (e : Evidence) :
    review check_47cf90c40795_3 e = .unmet ↔ gap check_47cf90c40795_3 e :=
  gap_iff check_47cf90c40795_3 e
example : tests check_47cf90c40795_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第三条（节选）　居家社区养老服务应当坚持政府主导、家庭尽责、社会参与、市场运作、保障基本、普惠多样、就近便利的原则。
原则适用核对
-/
def check_0f3e22b9d0dd_3 : Rule := ⟨"居家社区养老服务", none, .principle, "政府主导、家庭尽责、社会参与、市场运作、保障基本、普惠多样、就近便利的原则",
    "政府主导、家庭尽责、社会参与、市场运作、保障基本、普惠多样、就近便利的原则", [], none⟩
theorem rule_0f3e22b9d0dd_3 (e : Evidence) :
    review check_0f3e22b9d0dd_3 e = .unmet ↔ gap check_0f3e22b9d0dd_3 e :=
  gap_iff check_0f3e22b9d0dd_3 e
example : tests check_0f3e22b9d0dd_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第三条（节选）　在红旗渠保护范围和建设控制地带内从事保护管理、开发建设、经营服务、生产生活、参观游览等活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_b7491f1d1ecf_3 : Rule := ⟨"在红旗渠保护范围和建设控制地带内从事保护管理、开发建设、经营服务、生产生活、参观游览等活动的组织和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b7491f1d1ecf_3 (e : Evidence) :
    review check_b7491f1d1ecf_3 e = .unmet ↔ gap check_b7491f1d1ecf_3 e :=
  gap_iff check_b7491f1d1ecf_3 e
example : tests check_b7491f1d1ecf_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
