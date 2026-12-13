import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第一条（节选）　为了规范阿坝藏族羌族自治州人民代表大会及其常务委员会的立法活动，提高立法质量,发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》和《四川省人民代表大会及其常务委员会立法条例》的有关规定，结合阿坝藏族羌族自治州(以下简称自治州)实际，制定本条例。
并列立法目的与制定依据
-/
def check_73c48b1aaf1b_1 : Rule :=
  ⟨"规范阿坝藏族羌族自治州人民代表大会及其常务委员会的立法活动", "提高立法质量,发挥立法的引领和推动作用", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》和《四川省人民代表大会及其常务委员会立法条例》的有关规定"), (some "结合阿坝藏族羌族自治州(以下简称自治州)实际")⟩
theorem rule_73c48b1aaf1b_1 (e : Evidence) :
    review check_73c48b1aaf1b_1 e = .allSupported ↔ aligned check_73c48b1aaf1b_1 e :=
  allSupported_iff check_73c48b1aaf1b_1 e
example : tests check_73c48b1aaf1b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第一条（节选）　为保障和促进藏语言文字的学习、使用、管理、研究、发展,推动藏语言文字的规范化、标准化和信息化建设，发挥藏语言文字在各项事业中的作用，根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》《中华人民共和国国家通用语言文字法》《阿坝藏族羌族自治州自治条例》等法律法规，结合阿坝藏族羌族自治州（以下简称自治州）实际，制定本条例。
并列立法目的与制定依据
-/
def check_13bff76714e9_1 : Rule :=
  ⟨"保障和促进藏语言文字的学习、使用、管理、研究、发展,推动藏语言文字的规范化、标准化和信息化建设", "发挥藏语言文字在各项事业中的作用", [], (some "根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》《中华人民共和国国家通用语言文字法》《阿坝藏族羌族自治州自治条例》等法律法规"), (some "结合阿坝藏族羌族自治州（以下简称自治州）实际")⟩
theorem rule_13bff76714e9_1 (e : Evidence) :
    review check_13bff76714e9_1 e = .allSupported ↔ aligned check_13bff76714e9_1 e :=
  allSupported_iff check_13bff76714e9_1 e
example : tests check_13bff76714e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
