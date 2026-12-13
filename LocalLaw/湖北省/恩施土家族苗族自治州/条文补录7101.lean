import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第一条（节选）　为了规范恩施土家族苗族自治州人民代表大会及其常务委员会（以下简称州人民代表大会及其常务委员会）立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，全面推进依法治州，建设法治恩施，根据《中华人民共和国民族区域自治法》《中华人民共和国立法法》《湖北省人民代表大会及其常务委员会立法条例》等法律、法规，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_e974b325f56d_1 : Rule :=
  ⟨"规范恩施土家族苗族自治州人民代表大会及其常务委员会（以下简称州人民代表大会及其常务委员会）立法活动", "完善立法程序", ["提高立法质量和效率", "发挥立法的引领和推动作用", "全面推进依法治州", "建设法治恩施"], (some "根据《中华人民共和国民族区域自治法》《中华人民共和国立法法》《湖北省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本州实际")⟩
theorem rule_e974b325f56d_1 (e : Evidence) :
    review check_e974b325f56d_1 e = .allSupported ↔ aligned check_e974b325f56d_1 e :=
  allSupported_iff check_e974b325f56d_1 e
example : tests check_e974b325f56d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
