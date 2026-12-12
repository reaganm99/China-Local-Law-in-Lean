import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二条（节选）　在本市行政区域内从事古茶树资源保护、管理和开发利用等活动，应当遵守本条例。
遵守执行核对
-/
def check_c20b556d0919_2 : Rule := ⟨"在本市行政区域内从事古茶树资源保护、管理和开发利用等活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c20b556d0919_2 (e : Evidence) :
    review check_c20b556d0919_2 e = .unmet ↔ gap check_c20b556d0919_2 e :=
  gap_iff check_c20b556d0919_2 e
example : tests check_c20b556d0919_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三条（节选）　物业管理应当遵循党建引领、政府监管、业主自治、多方参与、协商共建的原则。
原则适用核对
-/
def check_445492ab2ce7_3 : Rule := ⟨"物业管理", none, .principle, "党建引领、政府监管、业主自治、多方参与、协商共建的原则",
    "党建引领、政府监管、业主自治、多方参与、协商共建的原则", [], none⟩
theorem rule_445492ab2ce7_3 (e : Evidence) :
    review check_445492ab2ce7_3 e = .unmet ↔ gap check_445492ab2ce7_3 e :=
  gap_iff check_445492ab2ce7_3 e
example : tests check_445492ab2ce7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
