import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第二十一条（节选）　市和柯桥区、诸暨市、嵊州市人民政府通过设立古香榧群遗产展示厅、博物馆、主题公园等途径，展示传统栽培、采摘、炒制等技艺和景观资源、历史文化、民俗风情，
列明手段与对应事项核对
-/
def check_f2245953167f_21 : Rule :=
  ⟨"市和柯桥区、诸暨市、嵊州市人民政府通过", ["设立古香榧群遗产展示厅", "博物馆", "主题公园"], "途径", "展示传统栽培、采摘、炒制等技艺和景观资源、历史文化、民俗风情"⟩
theorem rule_f2245953167f_21 (e : Evidence) :
    review check_f2245953167f_21 e = .listed ↔ matched check_f2245953167f_21 e :=
  listed_iff check_f2245953167f_21 e
example : tests check_f2245953167f_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
