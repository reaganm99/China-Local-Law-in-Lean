import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第六条（节选）　鼓励公民、法人和其他组织通过捐赠、赞助、志愿服务等方式，支持体育事业发展。
列明手段与对应事项核对
-/
def check_b5d95046d618_6 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过", ["捐赠", "赞助", "志愿服务"], "方式", "支持体育事业发展"⟩
theorem rule_b5d95046d618_6 (e : Evidence) :
    review check_b5d95046d618_6 e = .listed ↔ matched check_b5d95046d618_6 e :=
  listed_iff check_b5d95046d618_6 e
example : tests check_b5d95046d618_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
