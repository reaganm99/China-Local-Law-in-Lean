import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第四条（节选）　本市对非物质文化遗产采取认定、记录、建档等措施予以保存，
列明手段与对应事项核对
-/
def check_21ca395ce06e_4 : Rule :=
  ⟨"本市对非物质文化遗产采取", ["认定", "记录", "建档"], "措施", "予以保存"⟩
theorem rule_21ca395ce06e_4 (e : Evidence) :
    review check_21ca395ce06e_4 e = .listed ↔ matched check_21ca395ce06e_4 e :=
  listed_iff check_21ca395ce06e_4 e
example : tests check_21ca395ce06e_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
