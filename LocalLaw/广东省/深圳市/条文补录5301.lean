import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第十三条（节选）　建议、批评和意见可以通过网络、纸质文件交办，也可以召开交办会交办。
两条可选路径核对
-/
def check_abd9cb42a643_13 : Rule := ⟨"建议、批评和意见", "通过网络、纸质文件交办", "召开交办会交办"⟩
theorem rule_abd9cb42a643_13 (e : Evidence) (choice : Selection) :
    review check_abd9cb42a643_13 e choice = .available ↔ fitsOption check_abd9cb42a643_13 e choice :=
  review_iff check_abd9cb42a643_13 e choice
example : tests check_abd9cb42a643_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第二十八条（节选）　重点建议、批评和意见可以是单件建议、批评和意见，也可以由多件内容相同、相近或者相关联的建议、批评和意见合并而成。
两条可选路径核对
-/
def check_abd9cb42a643_28 : Rule := ⟨"重点建议、批评和意见", "是单件建议、批评和意见", "由多件内容相同、相近或者相关联的建议、批评和意见合并而成"⟩
theorem rule_abd9cb42a643_28 (e : Evidence) (choice : Selection) :
    review check_abd9cb42a643_28 e choice = .available ↔ fitsOption check_abd9cb42a643_28 e choice :=
  review_iff check_abd9cb42a643_28 e choice
example : tests check_abd9cb42a643_28 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第二条（节选）　代表议案既可以是单个的议事原案，也可以由多个相同或者类似的议事原案合并组成。
两条可选路径核对
-/
def check_058c7ceaaf3c_2 : Rule := ⟨"代表议案既", "是单个的议事原案", "由多个相同或者类似的议事原案合并组成"⟩
theorem rule_058c7ceaaf3c_2 (e : Evidence) (choice : Selection) :
    review check_058c7ceaaf3c_2 e choice = .available ↔ fitsOption check_058c7ceaaf3c_2 e choice :=
  review_iff check_058c7ceaaf3c_2 e choice
example : tests check_058c7ceaaf3c_2 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第十八条（节选）　停车场可以由停车场产权人自行管理，也可以出租等方式委托专业停车场管理单位管理。
两条可选路径核对
-/
def check_e77d893e5646_18 : Rule := ⟨"停车场", "由停车场产权人自行管理", "出租等方式委托专业停车场管理单位管理"⟩
theorem rule_e77d893e5646_18 (e : Evidence) (choice : Selection) :
    review check_e77d893e5646_18 e choice = .available ↔ fitsOption check_e77d893e5646_18 e choice :=
  review_iff check_e77d893e5646_18 e choice
example : tests check_e77d893e5646_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第十三条（节选）　当事人申请人民调解委员会调解民间纠纷的，可以向就近的人民调解委员会申请调解，也可以自行协商选择其他人民调解委员会调解。
两条可选路径核对
-/
def check_121760d8b423_13 : Rule := ⟨"当事人申请人民调解委员会调解民间纠纷的，", "向就近的人民调解委员会申请调解", "自行协商选择其他人民调解委员会调解"⟩
theorem rule_121760d8b423_13 (e : Evidence) (choice : Selection) :
    review check_121760d8b423_13 e choice = .available ↔ fitsOption check_121760d8b423_13 e choice :=
  review_iff check_121760d8b423_13 e choice
example : tests check_121760d8b423_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第二条（节选）　市、区人大常委会可以就法律、法规实施情况进行全面检查，也可以就其中部分内容实施情况进行检查。
两条可选路径核对
-/
def check_8fc50242d53c_2 : Rule := ⟨"市、区人大常委会", "就法律、法规实施情况进行全面检查", "就其中部分内容实施情况进行检查"⟩
theorem rule_8fc50242d53c_2 (e : Evidence) (choice : Selection) :
    review check_8fc50242d53c_2 e choice = .available ↔ fitsOption check_8fc50242d53c_2 e choice :=
  review_iff check_8fc50242d53c_2 e choice
example : tests check_8fc50242d53c_2 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
