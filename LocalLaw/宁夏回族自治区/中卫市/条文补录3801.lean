import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第十一条（节选）　停车场建设应当按照建设工程基本建设程序依法办理有关手续。
依规办理核对
-/
def check_be880f346a46_11 : Rule := ⟨"停车场建设", none, .applyRule, "建设工程基本建设程序",
    "建设工程基本建设程序", [], some "依法办理有关手续"⟩
theorem rule_be880f346a46_11 (e : Evidence) :
    review check_be880f346a46_11 e = .unmet ↔ gap check_be880f346a46_11 e :=
  gap_iff check_be880f346a46_11 e
example : tests check_be880f346a46_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第三条（节选）　养犬管理应当遵循政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。
原则适用核对
-/
def check_b8e19ce71264_3 : Rule := ⟨"养犬管理", none, .principle, "政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则",
    "政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则", [], none⟩
theorem rule_b8e19ce71264_3 (e : Evidence) :
    review check_b8e19ce71264_3 e = .unmet ↔ gap check_b8e19ce71264_3 e :=
  gap_iff check_b8e19ce71264_3 e
example : tests check_b8e19ce71264_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
