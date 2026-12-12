import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第二十条（节选）　调解组织可以指定一名或者数名调解员进行调解，也可以由当事人选择一名或者数名调解员进行调解。
两条可选路径核对
-/
def check_e4657d5ccd5d_20 : Rule := ⟨"调解组织", "指定一名或者数名调解员进行调解", "由当事人选择一名或者数名调解员进行调解"⟩
theorem rule_e4657d5ccd5d_20 (e : Evidence) (choice : Selection) :
    review check_e4657d5ccd5d_20 e choice = .available ↔ fitsOption check_e4657d5ccd5d_20 e choice :=
  review_iff check_e4657d5ccd5d_20 e choice
example : tests check_e4657d5ccd5d_20 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第十条（节选）　当事人可以书面约定由一方办理登记备案手续，也可以书面委托他人或者从事房屋租赁业务的经纪机构代为办理登记备案手续。
两条可选路径核对
-/
def check_60221131462e_10 : Rule := ⟨"当事人", "书面约定由一方办理登记备案手续", "书面委托他人或者从事房屋租赁业务的经纪机构代为办理登记备案手续"⟩
theorem rule_60221131462e_10 (e : Evidence) (choice : Selection) :
    review check_60221131462e_10 e choice = .available ↔ fitsOption check_60221131462e_10 e choice :=
  review_iff check_60221131462e_10 e choice
example : tests check_60221131462e_10 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第十一条（节选）　教育督导机构根据需要，可以会同有关部门开展教育督导工作，也可以聘请一定数量的兼职督学和特约督学参加督导活动。
两条可选路径核对
-/
def check_93e1e9685eff_11 : Rule := ⟨"教育督导机构根据需要，", "会同有关部门开展教育督导工作", "聘请一定数量的兼职督学和特约督学参加督导活动"⟩
theorem rule_93e1e9685eff_11 (e : Evidence) (choice : Selection) :
    review check_93e1e9685eff_11 e choice = .available ↔ fitsOption check_93e1e9685eff_11 e choice :=
  review_iff check_93e1e9685eff_11 e choice
example : tests check_93e1e9685eff_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十八条（节选）　旧住宅区综合改造后，业主大会可以自行选聘物业服务企业，也可以委托街道办事处、乡镇人民政府将本住宅区纳入临近物业管理小区统一管理。
两条可选路径核对
-/
def check_81d0ef21968e_48 : Rule := ⟨"旧住宅区综合改造后，业主大会", "自行选聘物业服务企业", "委托街道办事处、乡镇人民政府将本住宅区纳入临近物业管理小区统一管理"⟩
theorem rule_81d0ef21968e_48 (e : Evidence) (choice : Selection) :
    review check_81d0ef21968e_48 e choice = .available ↔ fitsOption check_81d0ef21968e_48 e choice :=
  review_iff check_81d0ef21968e_48 e choice
example : tests check_81d0ef21968e_48 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
