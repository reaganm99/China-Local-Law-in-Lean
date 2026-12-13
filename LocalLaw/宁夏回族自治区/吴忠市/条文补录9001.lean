import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第十一条（节选）　老旧城区应当结合城市更新、老旧小区改造等建设工程，采取地面引流、排水系统雨污分流等措施，重点解决内涝及溢流污染等问题。
列明手段与对应事项核对
-/
def check_437c84a13893_11 : Rule :=
  ⟨"老旧城区应当结合城市更新、老旧小区改造等建设工程，采取", ["地面引流", "排水系统雨污分流"], "措施", "重点解决内涝及溢流污染等问题"⟩
theorem rule_437c84a13893_11 (e : Evidence) :
    review check_437c84a13893_11 e = .listed ↔ matched check_437c84a13893_11 e :=
  listed_iff check_437c84a13893_11 e
example : tests check_437c84a13893_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
