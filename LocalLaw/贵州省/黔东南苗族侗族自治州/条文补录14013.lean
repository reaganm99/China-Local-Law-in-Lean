import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二十七条（节选）　鼓励梯田承包权人、传统民居所有权人以及其他权利人，采取经营权流转、入股、合作等方式参与月亮山梯田的开发利用。
列明手段与对应事项核对
-/
def check_97375c274624_27 : Rule :=
  ⟨"鼓励梯田承包权人、传统民居所有权人以及其他权利人，采取", ["经营权流转", "入股", "合作"], "方式", "参与月亮山梯田的开发利用"⟩
theorem rule_97375c274624_27 (e : Evidence) :
    review check_97375c274624_27 e = .listed ↔ matched check_97375c274624_27 e :=
  listed_iff check_97375c274624_27 e
example : tests check_97375c274624_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
