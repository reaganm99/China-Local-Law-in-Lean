import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十四条（节选）　联组会议可以由各组联合召开，也可以分别由两个以上的组联合召开。
两条可选路径核对
-/
def check_4a0f2003a56d_14 : Rule := ⟨"联组会议", "由各组联合召开", "分别由两个以上的组联合召开"⟩
theorem rule_4a0f2003a56d_14 (e : Evidence) (choice : Selection) :
    review check_4a0f2003a56d_14 e choice = .available ↔ fitsOption check_4a0f2003a56d_14 e choice :=
  review_iff check_4a0f2003a56d_14 e choice
example : tests check_4a0f2003a56d_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十四条（节选）　台湾同胞投资者投资获得的合法利润、股息、利息、租金、特许权使用费、清算后的资金和其他合法收入，可以依法汇回台湾地区或者汇往境外，也可以依法转让、继承或者再投资。
两条可选路径核对
-/
def check_c72ec35c080a_14 : Rule := ⟨"台湾同胞投资者投资获得的合法利润、股息、利息、租金、特许权使用费、清算后的资金和其他合法收入，", "依法汇回台湾地区或者汇往境外", "依法转让、继承或者再投资"⟩
theorem rule_c72ec35c080a_14 (e : Evidence) (choice : Selection) :
    review check_c72ec35c080a_14 e choice = .available ↔ fitsOption check_c72ec35c080a_14 e choice :=
  review_iff check_c72ec35c080a_14 e choice
example : tests check_c72ec35c080a_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第十六条（节选）　会员提议召开临时大会的，可以向基层工会委员会提出，也可以向上一级工会提出。
两条可选路径核对
-/
def check_e6a3cf3b0c02_16 : Rule := ⟨"会员提议召开临时大会的，", "向基层工会委员会提出", "向上一级工会提出"⟩
theorem rule_e6a3cf3b0c02_16 (e : Evidence) (choice : Selection) :
    review check_e6a3cf3b0c02_16 e choice = .available ↔ fitsOption check_e6a3cf3b0c02_16 e choice :=
  review_iff check_e6a3cf3b0c02_16 e choice
example : tests check_e6a3cf3b0c02_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第六条（节选）　台湾学生来福建省就学，可以按国家规定接受学历教育，也可以接受非学历教育。
两条可选路径核对
-/
def check_51b8f05c8d4d_6 : Rule := ⟨"台湾学生来福建省就学，", "按国家规定接受学历教育", "接受非学历教育"⟩
theorem rule_51b8f05c8d4d_6 (e : Evidence) (choice : Selection) :
    review check_51b8f05c8d4d_6 e choice = .available ↔ fitsOption check_51b8f05c8d4d_6 e choice :=
  review_iff check_51b8f05c8d4d_6 e choice
example : tests check_51b8f05c8d4d_6 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第五十八条（节选）　投标人和其他利害关系人认为招标投标活动违反法律、法规规定的，可以向招标人提出异议，也可以向有关行政监督部门投诉。
两条可选路径核对
-/
def check_e6718b0a6d5c_58 : Rule := ⟨"投标人和其他利害关系人认为招标投标活动违反法律、法规规定的，", "向招标人提出异议", "向有关行政监督部门投诉"⟩
theorem rule_e6718b0a6d5c_58 (e : Evidence) (choice : Selection) :
    review check_e6718b0a6d5c_58 e choice = .available ↔ fitsOption check_e6718b0a6d5c_58 e choice :=
  review_iff check_e6718b0a6d5c_58 e choice
example : tests check_e6718b0a6d5c_58 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十九条（节选）　教育督导机构根据教育发展需要或者本级人民政府的要求，可以就本条例第十六条、第十七条规定的一项或者几项事项对被督导单位实施专项督导，也可以就本条例第十六条、第十七条规定的所有事项对被督导单位实施综合督导。
两条可选路径核对
-/
def check_96bc2f7f8a28_19 : Rule := ⟨"教育督导机构根据教育发展需要或者本级人民政府的要求，", "就本条例第十六条、第十七条规定的一项或者几项事项对被督导单位实施专项督导", "就本条例第十六条、第十七条规定的所有事项对被督导单位实施综合督导"⟩
theorem rule_96bc2f7f8a28_19 (e : Evidence) (choice : Selection) :
    review check_96bc2f7f8a28_19 e choice = .available ↔ fitsOption check_96bc2f7f8a28_19 e choice :=
  review_iff check_96bc2f7f8a28_19 e choice
example : tests check_96bc2f7f8a28_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三十七条（节选）　问责方式可以单独使用，也可以合并使用。
两条可选路径核对
-/
def check_711703063382_37 : Rule := ⟨"问责方式", "单独使用", "合并使用"⟩
theorem rule_711703063382_37 (e : Evidence) (choice : Selection) :
    review check_711703063382_37 e choice = .available ↔ fitsOption check_711703063382_37 e choice :=
  review_iff check_711703063382_37 e choice
example : tests check_711703063382_37 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二十条（节选）　个人建筑住宅的，可以委托设计，也可以选用县级以上建设行政主管部门推荐的通用设计图。
两条可选路径核对
-/
def check_75a7ddc08d4e_20 : Rule := ⟨"个人建筑住宅的，", "委托设计", "选用县级以上建设行政主管部门推荐的通用设计图"⟩
theorem rule_75a7ddc08d4e_20 (e : Evidence) (choice : Selection) :
    review check_75a7ddc08d4e_20 e choice = .available ↔ fitsOption check_75a7ddc08d4e_20 e choice :=
  review_iff check_75a7ddc08d4e_20 e choice
example : tests check_75a7ddc08d4e_20 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第三十条（节选）　发生赔偿纠纷时，当事者双方可以依照本条例规定的有关部门的职责分工向海事管理机构或者渔业行政主管部门申请调解，也可以依法提请诉讼或者申请仲裁。
两条可选路径核对
-/
def check_827a225daf50_30 : Rule := ⟨"发生赔偿纠纷时，当事者双方", "依照本条例规定的有关部门的职责分工向海事管理机构或者渔业行政主管部门申请调解", "依法提请诉讼或者申请仲裁"⟩
theorem rule_827a225daf50_30 (e : Evidence) (choice : Selection) :
    review check_827a225daf50_30 e choice = .available ↔ fitsOption check_827a225daf50_30 e choice :=
  review_iff check_827a225daf50_30 e choice
example : tests check_827a225daf50_30 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第十一条（节选）　案件移送可以专人送达，也可以邮寄送达。
两条可选路径核对
-/
def check_8651ef4bffe6_11 : Rule := ⟨"案件移送", "专人送达", "邮寄送达"⟩
theorem rule_8651ef4bffe6_11 (e : Evidence) (choice : Selection) :
    review check_8651ef4bffe6_11 e choice = .available ↔ fitsOption check_8651ef4bffe6_11 e choice :=
  review_iff check_8651ef4bffe6_11 e choice
example : tests check_8651ef4bffe6_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
