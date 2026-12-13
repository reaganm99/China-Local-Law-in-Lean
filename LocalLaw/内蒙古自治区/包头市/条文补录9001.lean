import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十一条（节选）　市、旗县区人民政府市政设施主管部门对城市道路范围内设置的停车场、停车泊位，需要进行收费管理的，通过招标、拍卖等方式确定停车场经营单位，
列明手段与对应事项核对
-/
def check_2adbdcce9b70_31 : Rule :=
  ⟨"市、旗县区人民政府市政设施主管部门对城市道路范围内设置的停车场、停车泊位，需要进行收费管理的，通过", ["招标", "拍卖"], "方式", "确定停车场经营单位"⟩
theorem rule_2adbdcce9b70_31 (e : Evidence) :
    review check_2adbdcce9b70_31 e = .listed ↔ matched check_2adbdcce9b70_31 e :=
  listed_iff check_2adbdcce9b70_31 e
example : tests check_2adbdcce9b70_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
