import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十九条（节选）　市和区、县（市）妇女联合会应当运用咨询、教育、协商、调解、协调和参与听证等方式，依法、及时、合理地处理妇女诉求，
办理要求中的列举方式核对
-/
def check_6c9e04c59817_19 : Rule :=
  ⟨"市和区、县（市）妇女联合会应当运用", ["咨询", "教育", "协商", "调解", "协调和参与听证"], "方式", "依法、及时、合理地处理妇女诉求"⟩
theorem rule_6c9e04c59817_19 (e : Evidence) :
    review check_6c9e04c59817_19 e = .listed ↔ matched check_6c9e04c59817_19 e :=
  listed_iff check_6c9e04c59817_19 e
example : tests check_6c9e04c59817_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第二十九条（节选）　政务部门在依法利用和保障安全的条件下，可以通过政府采购、服务外包等方式，开展政务数据资源市场化开发应用。
可选手段及所属事项核对
-/
def check_b0fc2a046ba2_29 : Rule :=
  ⟨"政务部门在依法利用和保障安全的条件下，可以通过", ["政府采购", "服务外包"], "方式", "开展政务数据资源市场化开发应用"⟩
theorem rule_b0fc2a046ba2_29 (e : Evidence) :
    review check_b0fc2a046ba2_29 e = .listed ↔ matched check_b0fc2a046ba2_29 e :=
  listed_iff check_b0fc2a046ba2_29 e
example : tests check_b0fc2a046ba2_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
