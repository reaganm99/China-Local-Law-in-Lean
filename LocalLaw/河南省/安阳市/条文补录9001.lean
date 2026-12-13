import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第四十条（节选）　市人民政府与焦作市、新乡市、鹤壁市、濮阳市人民政府应当在省人民政府防汛指挥机构的统一组织下，通过水库群拦蓄、河道泄水、蓄滞洪区运用、泵站和水闸控制运用等措施，实现汛期水库、河道枢纽工程等防洪工程的联合调度。
列明手段与对应事项核对
-/
def check_47cf90c40795_40 : Rule :=
  ⟨"市人民政府与焦作市、新乡市、鹤壁市、濮阳市人民政府应当在省人民政府防汛指挥机构的统一组织下，通过", ["水库群拦蓄", "河道泄水", "蓄滞洪区运用", "泵站和水闸控制运用"], "措施", "实现汛期水库、河道枢纽工程等防洪工程的联合调度"⟩
theorem rule_47cf90c40795_40 (e : Evidence) :
    review check_47cf90c40795_40 e = .listed ↔ matched check_47cf90c40795_40 e :=
  listed_iff check_47cf90c40795_40 e
example : tests check_47cf90c40795_40 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
