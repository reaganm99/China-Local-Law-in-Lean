import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第五十一条（节选）　司法机关在办理案件时，可以采取司法建议、检察建议等形式，为投资者和企业在生产经营中涉及法律的有关问题提供有效服务，
可选手段及所属事项核对
-/
def check_f9422a839238_51 : Rule :=
  ⟨"司法机关在办理案件时，可以采取", ["司法建议", "检察建议"], "形式", "为投资者和企业在生产经营中涉及法律的有关问题提供有效服务"⟩
theorem rule_f9422a839238_51 (e : Evidence) :
    review check_f9422a839238_51 e = .listed ↔ matched check_f9422a839238_51 e :=
  listed_iff check_f9422a839238_51 e
example : tests check_f9422a839238_51 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
