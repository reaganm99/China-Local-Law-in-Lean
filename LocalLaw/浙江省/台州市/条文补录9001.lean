import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第九条（节选）　（五）依托农业龙头企业、农民专业合作社、家庭农场等农业经营主体，通过订单收购、股份合作等形式，推动片区与企业共赢发展的村企融合模式；
列明手段与对应事项核对
-/
def check_09e0775738ae_9 : Rule :=
  ⟨"（五）依托农业龙头企业、农民专业合作社、家庭农场等农业经营主体，通过", ["订单收购", "股份合作"], "形式", "推动片区与企业共赢发展的村企融合模式"⟩
theorem rule_09e0775738ae_9 (e : Evidence) :
    review check_09e0775738ae_9 e = .listed ↔ matched check_09e0775738ae_9 e :=
  listed_iff check_09e0775738ae_9 e
example : tests check_09e0775738ae_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
