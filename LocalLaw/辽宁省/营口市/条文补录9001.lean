import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第二十五条（节选）　市、县（市）区人才工作综合主管部门会同有关部门按照相关标准和程序，通过集中评审、大赛认定、专家举荐等方式进行人才认定。
列明手段与对应事项核对
-/
def check_cb17a89e187d_25 : Rule :=
  ⟨"市、县（市）区人才工作综合主管部门会同有关部门按照相关标准和程序，通过", ["集中评审", "大赛认定", "专家举荐"], "方式", "进行人才认定"⟩
theorem rule_cb17a89e187d_25 (e : Evidence) :
    review check_cb17a89e187d_25 e = .listed ↔ matched check_cb17a89e187d_25 e :=
  listed_iff check_cb17a89e187d_25 e
example : tests check_cb17a89e187d_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第十一条（节选）　（三）通过融资、合作、入股等方式，合理利用非物质文化遗产资源，
列明手段与对应事项核对
-/
def check_343f08b9059a_11 : Rule :=
  ⟨"（三）通过", ["融资", "合作", "入股"], "方式", "合理利用非物质文化遗产资源"⟩
theorem rule_343f08b9059a_11 (e : Evidence) :
    review check_343f08b9059a_11 e = .listed ↔ matched check_343f08b9059a_11 e :=
  listed_iff check_343f08b9059a_11 e
example : tests check_343f08b9059a_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
