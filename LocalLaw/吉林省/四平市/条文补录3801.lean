import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第二十一条（节选）　携外来犬只进入本条例适用区域的，携犬人应当遵守本章规定；
遵守执行核对
-/
def check_039b165116c3_21 : Rule := ⟨"携外来犬只进入本条例适用区域的，携犬人", none, .observe, "本章规定",
    "本章规定", [], none⟩
theorem rule_039b165116c3_21 (e : Evidence) :
    review check_039b165116c3_21 e = .unmet ↔ gap check_039b165116c3_21 e :=
  gap_iff check_039b165116c3_21 e
example : tests check_039b165116c3_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第三条（节选）　城市供热应当坚持政府主导、企业经营、社会参与、保障安全、节能环保的原则。
原则适用核对
-/
def check_efd72403a056_3 : Rule := ⟨"城市供热", none, .principle, "政府主导、企业经营、社会参与、保障安全、节能环保的原则",
    "政府主导、企业经营、社会参与、保障安全、节能环保的原则", [], none⟩
theorem rule_efd72403a056_3 (e : Evidence) :
    review check_efd72403a056_3 e = .unmet ↔ gap check_efd72403a056_3 e :=
  gap_iff check_efd72403a056_3 e
example : tests check_efd72403a056_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第三条（节选）　城市绿化应当坚持生态优先、因地制宜、科学规划、建管并重、全民参与原则。
原则适用核对
-/
def check_3161adc50523_3 : Rule := ⟨"城市绿化", none, .principle, "生态优先、因地制宜、科学规划、建管并重、全民参与原则",
    "生态优先、因地制宜、科学规划、建管并重、全民参与原则", [], none⟩
theorem rule_3161adc50523_3 (e : Evidence) :
    review check_3161adc50523_3 e = .unmet ↔ gap check_3161adc50523_3 e :=
  gap_iff check_3161adc50523_3 e
example : tests check_3161adc50523_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第三条（节选）　爱国卫生运动应当坚持党委领导、政府主导、部门协调、全民参与、预防为主、社会监督的原则。
原则适用核对
-/
def check_c2289e226f3f_3 : Rule := ⟨"爱国卫生运动", none, .principle, "党委领导、政府主导、部门协调、全民参与、预防为主、社会监督的原则",
    "党委领导、政府主导、部门协调、全民参与、预防为主、社会监督的原则", [], none⟩
theorem rule_c2289e226f3f_3 (e : Evidence) :
    review check_c2289e226f3f_3 e = .unmet ↔ gap check_c2289e226f3f_3 e :=
  gap_iff check_c2289e226f3f_3 e
example : tests check_c2289e226f3f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
