import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第二十一条（节选）　不愿协商或者协商不成的，专利权人或者利害关系人可以向人民法院起诉，也可以请求专利行政部门处理。
两条可选路径核对
-/
def check_22d3c53fcb99_21 : Rule := ⟨"不愿协商或者协商不成的，专利权人或者利害关系人", "向人民法院起诉", "请求专利行政部门处理"⟩
theorem rule_22d3c53fcb99_21 (e : Evidence) (choice : Selection) :
    review check_22d3c53fcb99_21 e choice = .available ↔ fitsOption check_22d3c53fcb99_21 e choice :=
  review_iff check_22d3c53fcb99_21 e choice
example : tests check_22d3c53fcb99_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三十五条（节选）　重点办理的建议、批评和意见按照类别确定，可以是单件，也可以是内容相近或者相关的多件。
两条可选路径核对
-/
def check_79caa0aa885c_35 : Rule := ⟨"重点办理的建议、批评和意见按照类别确定，", "是单件", "是内容相近或者相关的多件"⟩
theorem rule_79caa0aa885c_35 (e : Evidence) (choice : Selection) :
    review check_79caa0aa885c_35 e choice = .available ↔ fitsOption check_79caa0aa885c_35 e choice :=
  review_iff check_79caa0aa885c_35 e choice
example : tests check_79caa0aa885c_35 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第十二条（节选）　对不符合议案基本要求的，可以建议提议案代表进行修改完善或者撤回，也可以建议提议案代表以代表建议、批评和意见形式提出。
两条可选路径核对
-/
def check_e3cb0d9b003f_12 : Rule := ⟨"对不符合议案基本要求的，", "建议提议案代表进行修改完善或者撤回", "建议提议案代表以代表建议、批评和意见形式提出"⟩
theorem rule_e3cb0d9b003f_12 (e : Evidence) (choice : Selection) :
    review check_e3cb0d9b003f_12 e choice = .available ↔ fitsOption check_e3cb0d9b003f_12 e choice :=
  review_iff check_e3cb0d9b003f_12 e choice
example : tests check_e3cb0d9b003f_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第十三条（节选）　在大会闭会期间提出的代表议案，代表可以直接送交省人民代表大会常务委员会代表与选举任免工作委员会，也可以由设区的市人民代表大会常务委员会代表工作机构送交省人民代表大会常务委员会代表与选举任免工作委员会。
两条可选路径核对
-/
def check_e3cb0d9b003f_13 : Rule := ⟨"在大会闭会期间提出的代表议案，代表", "直接送交省人民代表大会常务委员会代表与选举任免工作委员会", "由设区的市人民代表大会常务委员会代表工作机构送交省人民代表大会常务委员会代表与选举任免工作委员会"⟩
theorem rule_e3cb0d9b003f_13 (e : Evidence) (choice : Selection) :
    review check_e3cb0d9b003f_13 e choice = .available ↔ fitsOption check_e3cb0d9b003f_13 e choice :=
  review_iff check_e3cb0d9b003f_13 e choice
example : tests check_e3cb0d9b003f_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第五条（节选）　台湾同胞投资，可以举办全部或者部分由台湾同胞投资者投资的企业（以下简称台湾同胞投资企业），也可以采用法律、行政法规或者国务院规定的其他投资形式。
两条可选路径核对
-/
def check_68e78f9bb642_5 : Rule := ⟨"台湾同胞投资，", "举办全部或者部分由台湾同胞投资者投资的企业（以下简称台湾同胞投资企业）", "采用法律、行政法规或者国务院规定的其他投资形式"⟩
theorem rule_68e78f9bb642_5 (e : Evidence) (choice : Selection) :
    review check_68e78f9bb642_5 e choice = .available ↔ fitsOption check_68e78f9bb642_5 e choice :=
  review_iff check_68e78f9bb642_5 e choice
example : tests check_68e78f9bb642_5 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
