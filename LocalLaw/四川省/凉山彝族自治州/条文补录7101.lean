import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第一条（节选）　为了推进民族团结进步事业，巩固和发展平等团结互助和谐的社会主义民族关系，促进各民族共同团结奋斗、共同繁荣发展，依据《中华人民共和国宪法》《中华人民共和国民族区域自治法》《凉山彝族自治州自治条例》等有关法律法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。
并列立法目的与制定依据
-/
def check_663943060dda_1 : Rule :=
  ⟨"推进民族团结进步事业", "巩固和发展平等团结互助和谐的社会主义民族关系", ["促进各民族共同团结奋斗、共同繁荣发展"], (some "依据《中华人民共和国宪法》《中华人民共和国民族区域自治法》《凉山彝族自治州自治条例》等有关法律法规"), (some "结合凉山彝族自治州（以下简称自治州）实际")⟩
theorem rule_663943060dda_1 (e : Evidence) :
    review check_663943060dda_1 e = .allSupported ↔ aligned check_663943060dda_1 e :=
  allSupported_iff check_663943060dda_1 e
example : tests check_663943060dda_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第一条（节选）　为了规范凉山彝族自治州地方立法活动，提高立法质量，发挥地方立法对改革发展的引领和推动作用，推进依法治州，根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的有关规定，结合凉山彝族自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_c870e5fa9ef4_1 : Rule :=
  ⟨"规范凉山彝族自治州地方立法活动", "提高立法质量", ["发挥地方立法对改革发展的引领和推动作用", "推进依法治州"], (some "根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的有关规定"), (some "结合凉山彝族自治州实际")⟩
theorem rule_c870e5fa9ef4_1 (e : Evidence) :
    review check_c870e5fa9ef4_1 e = .allSupported ↔ aligned check_c870e5fa9ef4_1 e :=
  allSupported_iff check_c870e5fa9ef4_1 e
example : tests check_c870e5fa9ef4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
