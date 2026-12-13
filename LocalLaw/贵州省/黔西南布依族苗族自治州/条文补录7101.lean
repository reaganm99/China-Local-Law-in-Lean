import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第一条（节选）　为了规范黔西南布依族苗族自治州（以下简称自治州）的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治州，维护法制统一，根据宪法、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《贵州省地方立法条例》，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_236d998a8ac7_1 : Rule :=
  ⟨"规范黔西南布依族苗族自治州（以下简称自治州）的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治州", "维护法制统一"], (some "根据宪法、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《贵州省地方立法条例》"), (some "结合自治州实际")⟩
theorem rule_236d998a8ac7_1 (e : Evidence) :
    review check_236d998a8ac7_1 e = .allSupported ↔ aligned check_236d998a8ac7_1 e :=
  allSupported_iff check_236d998a8ac7_1 e
example : tests check_236d998a8ac7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
