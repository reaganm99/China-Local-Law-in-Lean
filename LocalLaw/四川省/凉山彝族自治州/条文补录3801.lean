import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第二条（节选）　在自治州行政区域内的国家机关、企事业单位、社会团体、其他组织和个人应当遵守本条例。
遵守执行核对
-/
def check_663943060dda_2 : Rule := ⟨"在自治州行政区域内的国家机关、企事业单位、社会团体、其他组织和个人", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_663943060dda_2 (e : Evidence) :
    review check_663943060dda_2 e = .unmet ↔ gap check_663943060dda_2 e :=
  gap_iff check_663943060dda_2 e
example : tests check_663943060dda_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第四条（节选）　自治州的民族团结进步事业，应当坚持中国共产党的领导、中国特色社会主义道路、民族区域自治制度、维护祖国统一、各民族一律平等、依法治州的原则。
原则适用核对
-/
def check_663943060dda_4 : Rule := ⟨"自治州的民族团结进步事业，", none, .principle, "中国共产党的领导、中国特色社会主义道路、民族区域自治制度、维护祖国统一、各民族一律平等、依法治州的原则",
    "中国共产党的领导、中国特色社会主义道路、民族区域自治制度、维护祖国统一、各民族一律平等、依法治州的原则", [], none⟩
theorem rule_663943060dda_4 (e : Evidence) :
    review check_663943060dda_4 e = .unmet ↔ gap check_663943060dda_4 e :=
  gap_iff check_663943060dda_4 e
example : tests check_663943060dda_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
