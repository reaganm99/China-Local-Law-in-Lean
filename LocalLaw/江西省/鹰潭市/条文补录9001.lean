import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第十四条（节选）　运输建筑土方、工程渣土、建筑垃圾的企业，应当获得城市管理主管部门核准，使用符合条件的车辆，采用遮盖、密闭等措施，防止运输途中产生扬尘及物料泄漏、散落，
列明手段与对应事项核对
-/
def check_344396f4155e_14 : Rule :=
  ⟨"运输建筑土方、工程渣土、建筑垃圾的企业，应当获得城市管理主管部门核准，使用符合条件的车辆，采用", ["遮盖", "密闭"], "措施", "防止运输途中产生扬尘及物料泄漏、散落"⟩
theorem rule_344396f4155e_14 (e : Evidence) :
    review check_344396f4155e_14 e = .listed ↔ matched check_344396f4155e_14 e :=
  listed_iff check_344396f4155e_14 e
example : tests check_344396f4155e_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第七条（节选）　市人民代表大会常务委员会通过立法规划项目库、年度立法计划等形式，统筹安排立法工作。
列明手段与对应事项核对
-/
def check_ac889c8e4b5b_7 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划项目库", "年度立法计划"], "形式", "统筹安排立法工作"⟩
theorem rule_ac889c8e4b5b_7 (e : Evidence) :
    review check_ac889c8e4b5b_7 e = .listed ↔ matched check_ac889c8e4b5b_7 e :=
  listed_iff check_ac889c8e4b5b_7 e
example : tests check_ac889c8e4b5b_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
