import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第十六条（节选）　认养主体经市绿化东西山管理机构或者有关区（县）林业行政管理部门同意，可以对认养的林地、林木进行冠名，也可以树立纪念碑。
两条可选路径核对
-/
def check_12753e8c963d_16 : Rule := ⟨"认养主体经市绿化东西山管理机构或者有关区（县）林业行政管理部门同意，", "对认养的林地、林木进行冠名", "树立纪念碑"⟩
theorem rule_12753e8c963d_16 (e : Evidence) (choice : Selection) :
    review check_12753e8c963d_16 e choice = .available ↔ fitsOption check_12753e8c963d_16 e choice :=
  review_iff check_12753e8c963d_16 e choice
example : tests check_12753e8c963d_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第三十四条（节选）　抵押房地产的价值可以由具有房地产价格评估资质的中介机构进行评估，也可以由抵押当事人协商约定。
两条可选路径核对
-/
def check_e25811167d23_34 : Rule := ⟨"抵押房地产的价值", "由具有房地产价格评估资质的中介机构进行评估", "由抵押当事人协商约定"⟩
theorem rule_e25811167d23_34 (e : Evidence) (choice : Selection) :
    review check_e25811167d23_34 e choice = .available ↔ fitsOption check_e25811167d23_34 e choice :=
  review_iff check_e25811167d23_34 e choice
example : tests check_e25811167d23_34 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二十条（节选）　城市桥梁的定期检测和特殊检测可以对城市桥梁进行整体检测，也可以进行特定部位检测。
两条可选路径核对
-/
def check_51625aff058f_20 : Rule := ⟨"城市桥梁的定期检测和特殊检测", "对城市桥梁进行整体检测", "进行特定部位检测"⟩
theorem rule_51625aff058f_20 (e : Evidence) (choice : Selection) :
    review check_51625aff058f_20 e choice = .available ↔ fitsOption check_51625aff058f_20 e choice :=
  review_iff check_51625aff058f_20 e choice
example : tests check_51625aff058f_20 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第十二条（节选）　学前教育机构可分为全日制、半日制、定时制和寄宿制等类型，可以分别设置，也可以混合设置。
两条可选路径核对
-/
def check_b700a3725558_12 : Rule := ⟨"学前教育机构可分为全日制、半日制、定时制和寄宿制等类型，", "分别设置", "混合设置"⟩
theorem rule_b700a3725558_12 (e : Evidence) (choice : Selection) :
    review check_b700a3725558_12 e choice = .available ↔ fitsOption check_b700a3725558_12 e choice :=
  review_iff check_b700a3725558_12 e choice
example : tests check_b700a3725558_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第十五条（节选）　科技风险投资机构可以以其全额资本进行投资，也可以在法律规定的范围内通过债权融资方式增强投资能力。
两条可选路径核对
-/
def check_4bca7d91571b_15 : Rule := ⟨"科技风险投资机构", "以其全额资本进行投资", "在法律规定的范围内通过债权融资方式增强投资能力"⟩
theorem rule_4bca7d91571b_15 (e : Evidence) (choice : Selection) :
    review check_4bca7d91571b_15 e choice = .available ↔ fitsOption check_4bca7d91571b_15 e choice :=
  review_iff check_4bca7d91571b_15 e choice
example : tests check_4bca7d91571b_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
