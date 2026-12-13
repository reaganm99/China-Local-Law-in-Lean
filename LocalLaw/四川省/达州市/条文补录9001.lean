import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第二十一条（节选）　鼓励公民、法人和其他组织通过捐赠、出借文物等方式支持巴遗址遗迹保护、展示和利用等工作，
列明手段与对应事项核对
-/
def check_0938bb995836_21 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过", ["捐赠", "出借文物"], "方式", "支持巴遗址遗迹保护、展示和利用等工作"⟩
theorem rule_0938bb995836_21 (e : Evidence) :
    review check_0938bb995836_21 e = .listed ↔ matched check_0938bb995836_21 e :=
  listed_iff check_0938bb995836_21 e
example : tests check_0938bb995836_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
