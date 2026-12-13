import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第一条（节选）　为规范财政监督，维护财经秩序，提高财政资金使用效益，确保财政资金安全，根据《中华人民共和国预算法》、《中华人民共和国会计法》及《财政违法行为处罚处分条例》等法律、行政法规规定，结合本自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_39c6fad0c7ba_1 : Rule :=
  ⟨"规范财政监督", "维护财经秩序", ["提高财政资金使用效益", "确保财政资金安全"], (some "根据《中华人民共和国预算法》、《中华人民共和国会计法》及《财政违法行为处罚处分条例》等法律、行政法规规定"), (some "结合本自治区实际")⟩
theorem rule_39c6fad0c7ba_1 (e : Evidence) :
    review check_39c6fad0c7ba_1 e = .allSupported ↔ aligned check_39c6fad0c7ba_1 e :=
  allSupported_iff check_39c6fad0c7ba_1 e
example : tests check_39c6fad0c7ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
