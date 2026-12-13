import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十七条（节选）　大型车停车场、大型车维修点的停车场地、道路应当硬化，其他裸露地面采取铺装、绿化等措施，出入口设置车辆清洗设施，
列明手段与对应事项核对
-/
def check_0470e0d492b7_27 : Rule :=
  ⟨"大型车停车场、大型车维修点的停车场地、道路应当硬化，其他裸露地面采取", ["铺装", "绿化"], "措施", "出入口设置车辆清洗设施"⟩
theorem rule_0470e0d492b7_27 (e : Evidence) :
    review check_0470e0d492b7_27 e = .listed ↔ matched check_0470e0d492b7_27 e :=
  listed_iff check_0470e0d492b7_27 e
example : tests check_0470e0d492b7_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
