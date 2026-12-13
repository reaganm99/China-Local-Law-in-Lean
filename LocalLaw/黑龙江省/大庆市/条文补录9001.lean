import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第十七条（节选）　（三）公园和绿地建设应当因地制宜采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等措施，增强城市海绵体功能，
列明手段与对应事项核对
-/
def check_bf5663d9e07e_17 : Rule :=
  ⟨"（三）公园和绿地建设应当因地制宜采取", ["雨水花园", "下沉式绿地", "人工湿地", "植被缓冲带", "雨水塘", "生态堤岸"], "措施", "增强城市海绵体功能"⟩
theorem rule_bf5663d9e07e_17 (e : Evidence) :
    review check_bf5663d9e07e_17 e = .listed ↔ matched check_bf5663d9e07e_17 e :=
  listed_iff check_bf5663d9e07e_17 e
example : tests check_bf5663d9e07e_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
