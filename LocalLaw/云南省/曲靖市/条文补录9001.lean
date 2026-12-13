import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十二条（节选）　政府投资建设或者产权归属政府的公共养老服务设施，可以采取委托管理、租赁经营等方式，交由社会力量依法运营管理。
可选手段及所属事项核对
-/
def check_05e5cb713eb2_12 : Rule :=
  ⟨"政府投资建设或者产权归属政府的公共养老服务设施，可以采取", ["委托管理", "租赁经营"], "方式", "交由社会力量依法运营管理"⟩
theorem rule_05e5cb713eb2_12 (e : Evidence) :
    review check_05e5cb713eb2_12 e = .listed ↔ matched check_05e5cb713eb2_12 e :=
  listed_iff check_05e5cb713eb2_12 e
example : tests check_05e5cb713eb2_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
