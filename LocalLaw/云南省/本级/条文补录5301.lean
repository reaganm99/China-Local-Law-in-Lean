import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第十一条（节选）　继续教育实施周期与专业技术人员职务聘任周期一致，一个周期内的学习时间可以集中使用，也可以分散使用。
两条可选路径核对
-/
def check_8d91c83b2b61_11 : Rule := ⟨"继续教育实施周期与专业技术人员职务聘任周期一致，一个周期内的学习时间", "集中使用", "分散使用"⟩
theorem rule_8d91c83b2b61_11 (e : Evidence) (choice : Selection) :
    review check_8d91c83b2b61_11 e choice = .available ↔ fitsOption check_8d91c83b2b61_11 e choice :=
  review_iff check_8d91c83b2b61_11 e choice
example : tests check_8d91c83b2b61_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第二十一条（节选）　协商不成的，可以由人事行政部门调解或者仲裁，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_0f5246af47fb_21 : Rule := ⟨"协商不成的，", "由人事行政部门调解或者仲裁", "依法向人民法院提起诉讼"⟩
theorem rule_0f5246af47fb_21 (e : Evidence) (choice : Selection) :
    review check_0f5246af47fb_21 e choice = .available ↔ fitsOption check_0f5246af47fb_21 e choice :=
  review_iff check_0f5246af47fb_21 e choice
example : tests check_0f5246af47fb_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第三十一条（节选）　种子使用者因种子质量问题或者因种子标签和使用说明标注的内容不真实而遭受损失的，可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_013ccef456ad_31 : Rule := ⟨"种子使用者因种子质量问题或者因种子标签和使用说明标注的内容不真实而遭受损失的，", "向出售种子的经营者要求赔偿", "向种子生产者或者其他经营者要求赔偿"⟩
theorem rule_013ccef456ad_31 (e : Evidence) (choice : Selection) :
    review check_013ccef456ad_31 e choice = .available ↔ fitsOption check_013ccef456ad_31 e choice :=
  review_iff check_013ccef456ad_31 e choice
example : tests check_013ccef456ad_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第二十五条（节选）　选区可以按照村（居）民委员会（社区）的辖区单独或者联合划分，也可以一个村（居）民委员会（社区）划为几个选区；
两条可选路径核对
-/
def check_dbd3652ddcc7_25 : Rule := ⟨"选区", "按照村（居）民委员会（社区）的辖区单独或者联合划分", "一个村（居）民委员会（社区）划为几个选区"⟩
theorem rule_dbd3652ddcc7_25 (e : Evidence) (choice : Selection) :
    review check_dbd3652ddcc7_25 e choice = .available ↔ fitsOption check_dbd3652ddcc7_25 e choice :=
  review_iff check_dbd3652ddcc7_25 e choice
example : tests check_dbd3652ddcc7_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第九条（节选）　人大街道工委举行会议时，根据会议议题和工作需要，可以邀请街道办事处、有关国家机关在街道设立的派出机构（以下简称有关派出机构）、县级人民代表大会专门委员会、常务委员会办事机构和工作机构等单位负责人列席，也可以邀请街道辖区内的各级人大代表列席。
两条可选路径核对
-/
def check_e59ace26e153_9 : Rule := ⟨"人大街道工委举行会议时，根据会议议题和工作需要，", "邀请街道办事处、有关国家机关在街道设立的派出机构（以下简称有关派出机构）、县级人民代表大会专门委员会、常务委员会办事机构和工作机构等单位负责人列席", "邀请街道辖区内的各级人大代表列席"⟩
theorem rule_e59ace26e153_9 (e : Evidence) (choice : Selection) :
    review check_e59ace26e153_9 e choice = .available ↔ fitsOption check_e59ace26e153_9 e choice :=
  review_iff check_e59ace26e153_9 e choice
example : tests check_e59ace26e153_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十五条（节选）　林地使用权发生流转时，林地上林木的所有权或者使用权可以同时流转，也可以分别流转；
两条可选路径核对
-/
def check_728fa0ad8392_25 : Rule := ⟨"林地使用权发生流转时，林地上林木的所有权或者使用权", "同时流转", "分别流转"⟩
theorem rule_728fa0ad8392_25 (e : Evidence) (choice : Selection) :
    review check_728fa0ad8392_25 e choice = .available ↔ fitsOption check_728fa0ad8392_25 e choice :=
  review_iff check_728fa0ad8392_25 e choice
example : tests check_728fa0ad8392_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第二十六条（节选）　林木种子使用者因林木种子质量问题或者因种子的标签和使用说明标注的内容不真实遭受损失的，种子使用者可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_b940776861cd_26 : Rule := ⟨"林木种子使用者因林木种子质量问题或者因种子的标签和使用说明标注的内容不真实遭受损失的，种子使用者", "向出售种子的经营者要求赔偿", "向种子生产者或者其他经营者要求赔偿"⟩
theorem rule_b940776861cd_26 (e : Evidence) (choice : Selection) :
    review check_b940776861cd_26 e choice = .available ↔ fitsOption check_b940776861cd_26 e choice :=
  review_iff check_b940776861cd_26 e choice
example : tests check_b940776861cd_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第九条（节选）　商品林的林木所有权和林地使用权依法可以同时转让，也可以分别转让。
两条可选路径核对
-/
def check_92400f06f3dc_9 : Rule := ⟨"商品林的林木所有权和林地使用权依法", "同时转让", "分别转让"⟩
theorem rule_92400f06f3dc_9 (e : Evidence) (choice : Selection) :
    review check_92400f06f3dc_9 e choice = .available ↔ fitsOption check_92400f06f3dc_9 e choice :=
  review_iff check_92400f06f3dc_9 e choice
example : tests check_92400f06f3dc_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
两条可选路径核对
-/
def check_6f346e22ed29_17 : Rule := ⟨"当事人对行政处罚决定不服的，", "依法申请行政复议", "依法提起行政诉讼"⟩
theorem rule_6f346e22ed29_17 (e : Evidence) (choice : Selection) :
    review check_6f346e22ed29_17 e choice = .available ↔ fitsOption check_6f346e22ed29_17 e choice :=
  review_iff check_6f346e22ed29_17 e choice
example : tests check_6f346e22ed29_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第四十五条（节选）　当事人对地质矿产行政主管部门和有关部门及其工作人员依照本条例作出的具体行政行为或者行政处罚决定不服的，可以依法申请行政复议，也可以直接向人民法院起诉。
两条可选路径核对
-/
def check_6f9021159113_45 : Rule := ⟨"当事人对地质矿产行政主管部门和有关部门及其工作人员依照本条例作出的具体行政行为或者行政处罚决定不服的，", "依法申请行政复议", "直接向人民法院起诉"⟩
theorem rule_6f9021159113_45 (e : Evidence) (choice : Selection) :
    review check_6f9021159113_45 e choice = .available ↔ fitsOption check_6f9021159113_45 e choice :=
  review_iff check_6f9021159113_45 e choice
example : tests check_6f9021159113_45 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第二十三条（节选）　秘书长可以通过选举产生，也可以向社会公开招聘产生。
两条可选路径核对
-/
def check_a92ef30ec1ab_23 : Rule := ⟨"秘书长", "通过选举产生", "向社会公开招聘产生"⟩
theorem rule_a92ef30ec1ab_23 (e : Evidence) (choice : Selection) :
    review check_a92ef30ec1ab_23 e choice = .available ↔ fitsOption check_a92ef30ec1ab_23 e choice :=
  review_iff check_a92ef30ec1ab_23 e choice
example : tests check_a92ef30ec1ab_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
