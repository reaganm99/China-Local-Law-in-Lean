import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_01bc652ff294_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定"), (some "结合本地实际")⟩
theorem rule_01bc652ff294_1 (e : Evidence) :
    review check_01bc652ff294_1 e = .allSupported ↔ aligned check_01bc652ff294_1 e :=
  allSupported_iff check_01bc652ff294_1 e
example : tests check_01bc652ff294_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
