import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第十条（节选）　（五）城市河湖、湿地、坑塘等水体整治项目，采取控源截污、清淤疏浚、生态修复等措施，恢复和保护水系的自然连通，
列明手段与对应事项核对
-/
def check_0201aaa4c06d_10 : Rule :=
  ⟨"（五）城市河湖、湿地、坑塘等水体整治项目，采取", ["控源截污", "清淤疏浚", "生态修复"], "措施", "恢复和保护水系的自然连通"⟩
theorem rule_0201aaa4c06d_10 (e : Evidence) :
    review check_0201aaa4c06d_10 e = .listed ↔ matched check_0201aaa4c06d_10 e :=
  listed_iff check_0201aaa4c06d_10 e
example : tests check_0201aaa4c06d_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
