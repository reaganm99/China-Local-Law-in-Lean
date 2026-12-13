import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第八条（节选）　鼓励公民、法人和其他组织通过捐赠、资助和志愿服务等形式参与浑江流域水环境保护，
列明手段与对应事项核对
-/
def check_d69535dbb2d1_8 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过", ["捐赠", "资助和志愿服务"], "形式", "参与浑江流域水环境保护"⟩
theorem rule_d69535dbb2d1_8 (e : Evidence) :
    review check_d69535dbb2d1_8 e = .listed ↔ matched check_d69535dbb2d1_8 e :=
  listed_iff check_d69535dbb2d1_8 e
example : tests check_d69535dbb2d1_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
