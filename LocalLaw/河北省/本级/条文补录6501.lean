import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第三十七条（节选）　本条例由河北省人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_adb475454362_37 : Rule :=
  ⟨"本条例", false, .standing, "河北省人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_adb475454362_37 (e : Evidence) :
    review check_adb475454362_37 e = .matched ↔ confirmed check_adb475454362_37 e :=
  matched_iff check_adb475454362_37 e
example : tests check_adb475454362_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十一条（节选）　列入常委会会议审议的法规草案，有关单位应当按照常委会议事规则，在省人大常委会举行会议的二十五日前将有关材料送交省人大常委会办公厅，由办公厅负责将有关材料及时送交省人大常委会组成人员。
明示承办与办理环节
-/
def check_1d20e7b2c661_11 : Rule :=
  ⟨"列入常委会会议审议的法规草案，有关单位应当按照常委会议事规则，在省人大常委会举行会议的二十五日前将有关材料送交省人大常委会办公厅，", false, .office, "办公厅", .operation, "负责将有关材料及时送交省人大常委会组成人员"⟩
theorem rule_1d20e7b2c661_11 (e : Evidence) :
    review check_1d20e7b2c661_11 e = .matched ↔ confirmed check_1d20e7b2c661_11 e :=
  matched_iff check_1d20e7b2c661_11 e
example : tests check_1d20e7b2c661_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第九条（节选）　常务委员会会议议程，由主任会议提请常务委员会全体会议决定。
明示承办与办理环节
-/
def check_f3694bfb8133_9 : Rule :=
  ⟨"常务委员会会议议程，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议决定"⟩
theorem rule_f3694bfb8133_9 (e : Evidence) :
    review check_f3694bfb8133_9 e = .matched ↔ confirmed check_f3694bfb8133_9 e :=
  matched_iff check_f3694bfb8133_9 e
example : tests check_f3694bfb8133_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_e331197abdc3_6 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_e331197abdc3_6 (e : Evidence) :
    review check_e331197abdc3_6 e = .matched ↔ confirmed check_e331197abdc3_6 e :=
  matched_iff check_e331197abdc3_6 e
example : tests check_e331197abdc3_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十三条（节选）　省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员辞去省人民代表大会代表职务被原选举单位接受的，其省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员的职务相应终止，由省人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_e331197abdc3_53 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员辞去省人民代表大会代表职务被原选举单位接受的，其省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员的职务相应终止，", false, .standing, "省人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_e331197abdc3_53 (e : Evidence) :
    review check_e331197abdc3_53 e = .matched ↔ confirmed check_e331197abdc3_53 e :=
  matched_iff check_e331197abdc3_53 e
example : tests check_e331197abdc3_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十六条（节选）　质询案以书面答复的，受质询机关的负责人应当签署，由主席团决定印发会议。
明示承办与办理环节
-/
def check_e331197abdc3_56 : Rule :=
  ⟨"质询案以书面答复的，受质询机关的负责人应当签署，", false, .presidium, "主席团", .decision, "决定印发会议"⟩
theorem rule_e331197abdc3_56 (e : Evidence) :
    review check_e331197abdc3_56 e = .matched ↔ confirmed check_e331197abdc3_56 e :=
  matched_iff check_e331197abdc3_56 e
example : tests check_e331197abdc3_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十八条（节选）　本条例具体应用中的问题，由河北省体育行政主管部门负责解释。
明示承办与办理环节
-/
def check_d0ae82183e88_28 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "河北省体育行政主管部门", .response, "负责解释"⟩
theorem rule_d0ae82183e88_28 (e : Evidence) :
    review check_d0ae82183e88_28 e = .matched ↔ confirmed check_d0ae82183e88_28 e :=
  matched_iff check_d0ae82183e88_28 e
example : tests check_d0ae82183e88_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第二十三条（节选）　供热设备设施在保修期内或者因建设单位未履行、拖延履行保修责任延长保修期的，维护费用由建设单位承担。
明示承办与办理环节
-/
def check_cd7fc4f3f073_23 : Rule :=
  ⟨"供热设备设施在保修期内或者因建设单位未履行、拖延履行保修责任延长保修期的，维护费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_cd7fc4f3f073_23 (e : Evidence) :
    review check_cd7fc4f3f073_23 e = .matched ↔ confirmed check_cd7fc4f3f073_23 e :=
  matched_iff check_cd7fc4f3f073_23 e
example : tests check_cd7fc4f3f073_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第五十二条（节选）　违反本条例规定，利用财政性资金设立的科技项目的承担者未按照规定提交科技报告、将科技成果和相关知识产权信息汇交到科技成果信息系统的，由组织实施科技项目的县级以上人民政府有关部门责令改正；
明示承办与办理环节
-/
def check_71bf86719977_52 : Rule :=
  ⟨"违反本条例规定，利用财政性资金设立的科技项目的承担者未按照规定提交科技报告、将科技成果和相关知识产权信息汇交到科技成果信息系统的，", false, .organization, "组织", .operation, "实施科技项目的县级以上人民政府有关部门责令改正"⟩
theorem rule_71bf86719977_52 (e : Evidence) :
    review check_71bf86719977_52 e = .matched ↔ confirmed check_71bf86719977_52 e :=
  matched_iff check_71bf86719977_52 e
example : tests check_71bf86719977_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十五条（节选）　用人单位违反本条例规定，在招用农民工时收取或者变相收取抵押金、保证金以及其他不合理费用，扣押农民工居民身份证、居住证、驾驶证、资格证、毕业证等证件的，由县级以上人民政府人力资源和社会保障行政部门责令限期退还本人，
明示承办与办理环节
-/
def check_452f45bcf5e9_55 : Rule :=
  ⟨"用人单位违反本条例规定，在招用农民工时收取或者变相收取抵押金、保证金以及其他不合理费用，扣押农民工居民身份证、居住证、驾驶证、资格证、毕业证等证件的，", false, .department, "县级以上人民政府人力资源和社会保障行政部门", .order, "责令限期退还本人"⟩
theorem rule_452f45bcf5e9_55 (e : Evidence) :
    review check_452f45bcf5e9_55 e = .matched ↔ confirmed check_452f45bcf5e9_55 e :=
  matched_iff check_452f45bcf5e9_55 e
example : tests check_452f45bcf5e9_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第六十条（节选）　建筑施工企业违反本条例规定，拖欠、未足额支付农民工工资的，由县级以上人民政府人力资源和社会保障行政部门责令限期支付；
明示承办与办理环节
-/
def check_452f45bcf5e9_60 : Rule :=
  ⟨"建筑施工企业违反本条例规定，拖欠、未足额支付农民工工资的，", false, .department, "县级以上人民政府人力资源和社会保障行政部门", .order, "责令限期支付"⟩
theorem rule_452f45bcf5e9_60 (e : Evidence) :
    review check_452f45bcf5e9_60 e = .matched ↔ confirmed check_452f45bcf5e9_60 e :=
  matched_iff check_452f45bcf5e9_60 e
example : tests check_452f45bcf5e9_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五十三条（节选）　乡级人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_8cc259167bfe_53 : Rule :=
  ⟨"乡级人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_8cc259167bfe_53 (e : Evidence) :
    review check_8cc259167bfe_53 e = .matched ↔ confirmed check_8cc259167bfe_53 e :=
  matched_iff check_8cc259167bfe_53 e
example : tests check_8cc259167bfe_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五十七条（节选）　本细则由河北省人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_8cc259167bfe_57 : Rule :=
  ⟨"本细则", false, .standing, "河北省人民代表大会常务委员会", .response, "解释"⟩
theorem rule_8cc259167bfe_57 (e : Evidence) :
    review check_8cc259167bfe_57 e = .matched ↔ confirmed check_8cc259167bfe_57 e :=
  matched_iff check_8cc259167bfe_57 e
example : tests check_8cc259167bfe_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第十二条（节选）　城镇开发边界外乡村地区的村庄规划作为详细规划，以一个或者几个行政村为单元，由乡（镇）人民政府负责组织编制，
明示承办与办理环节
-/
def check_ee9f3207d4c1_12 : Rule :=
  ⟨"城镇开发边界外乡村地区的村庄规划作为详细规划，以一个或者几个行政村为单元，", false, .government, "乡（镇）人民政府", .drafting, "负责组织编制"⟩
theorem rule_ee9f3207d4c1_12 (e : Evidence) :
    review check_ee9f3207d4c1_12 e = .matched ↔ confirmed check_ee9f3207d4c1_12 e :=
  matched_iff check_ee9f3207d4c1_12 e
example : tests check_ee9f3207d4c1_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第四十二条（节选）　符合《划拨用地目录》规定的建设用地项目，由建设单位提出申请，
明示承办与办理环节
-/
def check_ee9f3207d4c1_42 : Rule :=
  ⟨"符合《划拨用地目录》规定的建设用地项目，", false, .unit, "建设单位", .drafting, "提出申请"⟩
theorem rule_ee9f3207d4c1_42 (e : Evidence) :
    review check_ee9f3207d4c1_42 e = .matched ↔ confirmed check_ee9f3207d4c1_42 e :=
  matched_iff check_ee9f3207d4c1_42 e
example : tests check_ee9f3207d4c1_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第四十七条（节选）　乡（镇）村公共设施、公益事业建设，需要使用农民集体所有土地的，经乡（镇）人民政府审核，向设区的市、县（市）人民政府自然资源主管部门提出申请，由本级人民政府批准。
明示承办与办理环节
-/
def check_ee9f3207d4c1_47 : Rule :=
  ⟨"乡（镇）村公共设施、公益事业建设，需要使用农民集体所有土地的，经乡（镇）人民政府审核，向设区的市、县（市）人民政府自然资源主管部门提出申请，", false, .government, "本级人民政府", .approval, "批准"⟩
theorem rule_ee9f3207d4c1_47 (e : Evidence) :
    review check_ee9f3207d4c1_47 e = .matched ↔ confirmed check_ee9f3207d4c1_47 e :=
  matched_iff check_ee9f3207d4c1_47 e
example : tests check_ee9f3207d4c1_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第十七条（节选）　本条例具体应用中的问题由河北省人民政府教育行政部门负责解释。
明示承办与办理环节
-/
def check_5979f53dbc01_17 : Rule :=
  ⟨"本条例具体应用中的问题", false, .department, "河北省人民政府教育行政部门", .response, "负责解释"⟩
theorem rule_5979f53dbc01_17 (e : Evidence) :
    review check_5979f53dbc01_17 e = .matched ↔ confirmed check_5979f53dbc01_17 e :=
  matched_iff check_5979f53dbc01_17 e
example : tests check_5979f53dbc01_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十六条（节选）　立法规划和立法计划草案由省人民代表大会常务委员会法制工作委员会提请主任会议研究，
明示承办与办理环节
-/
def check_acb76ce5812d_16 : Rule :=
  ⟨"立法规划和立法计划草案", false, .committee, "省人民代表大会常务委员会法制工作委员会", .submission, "提请主任会议研究"⟩
theorem rule_acb76ce5812d_16 (e : Evidence) :
    review check_acb76ce5812d_16 e = .matched ↔ confirmed check_acb76ce5812d_16 e :=
  matched_iff check_acb76ce5812d_16 e
example : tests check_acb76ce5812d_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四十二条（节选）　常务委员会会议一次审议即交付表决的法规案，在全体会议上听取提案人的说明，分组会议审议后，由法制委员会提出审议结果的报告和表决稿。
明示承办与办理环节
-/
def check_acb76ce5812d_42 : Rule :=
  ⟨"常务委员会会议一次审议即交付表决的法规案，在全体会议上听取提案人的说明，分组会议审议后，", false, .committee, "法制委员会", .drafting, "提出审议结果的报告和表决稿"⟩
theorem rule_acb76ce5812d_42 (e : Evidence) :
    review check_acb76ce5812d_42 e = .matched ↔ confirmed check_acb76ce5812d_42 e :=
  matched_iff check_acb76ce5812d_42 e
example : tests check_acb76ce5812d_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第四十四条（节选）　违反本条例规定，不按期缴纳应当缴纳的费用的，由登记管理机关责令限期缴纳，
明示承办与办理环节
-/
def check_edd9a7f1d50c_44 : Rule :=
  ⟨"违反本条例规定，不按期缴纳应当缴纳的费用的，", false, .body, "登记管理机关", .order, "责令限期缴纳"⟩
theorem rule_edd9a7f1d50c_44 (e : Evidence) :
    review check_edd9a7f1d50c_44 e = .matched ↔ confirmed check_edd9a7f1d50c_44 e :=
  matched_iff check_edd9a7f1d50c_44 e
example : tests check_edd9a7f1d50c_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第五十二条（节选）　本条例具体应用中的问题，由省人民政府地质矿产主管部门负责解释。
明示承办与办理环节
-/
def check_edd9a7f1d50c_52 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "省人民政府地质矿产主管部门", .response, "负责解释"⟩
theorem rule_edd9a7f1d50c_52 (e : Evidence) :
    review check_edd9a7f1d50c_52 e = .matched ↔ confirmed check_edd9a7f1d50c_52 e :=
  matched_iff check_edd9a7f1d50c_52 e
example : tests check_edd9a7f1d50c_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第二十一条（节选）　其他镇的控制性详细规划，由镇人民政府组织编制，
明示承办与办理环节
-/
def check_0713ee63705a_21 : Rule :=
  ⟨"其他镇的控制性详细规划，", false, .government, "镇人民政府", .operation, "组织编制"⟩
theorem rule_0713ee63705a_21 (e : Evidence) :
    review check_0713ee63705a_21 e = .matched ↔ confirmed check_0713ee63705a_21 e :=
  matched_iff check_0713ee63705a_21 e
example : tests check_0713ee63705a_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十条（节选）　必要时由共同的上一级人民政府城乡规划主管部门组织协调。
明示承办与办理环节
-/
def check_0713ee63705a_30 : Rule :=
  ⟨"必要时", false, .department, "共同的上一级人民政府城乡规划主管部门", .operation, "组织协调"⟩
theorem rule_0713ee63705a_30 (e : Evidence) :
    review check_0713ee63705a_30 e = .matched ↔ confirmed check_0713ee63705a_30 e :=
  matched_iff check_0713ee63705a_30 e
example : tests check_0713ee63705a_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第三十三条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_ba99343dfed8_33 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_ba99343dfed8_33 (e : Evidence) :
    review check_ba99343dfed8_33 e = .matched ↔ confirmed check_ba99343dfed8_33 e :=
  matched_iff check_ba99343dfed8_33 e
example : tests check_ba99343dfed8_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十八条（节选）　必要时，由主任会议决定提请常务委员会审议，
明示承办与办理环节
-/
def check_8d5e0ad5b425_38 : Rule :=
  ⟨"必要时，", false, .meeting, "主任会议", .decision, "决定提请常务委员会审议"⟩
theorem rule_8d5e0ad5b425_38 (e : Evidence) :
    review check_8d5e0ad5b425_38 e = .matched ↔ confirmed check_8d5e0ad5b425_38 e :=
  matched_iff check_8d5e0ad5b425_38 e
example : tests check_8d5e0ad5b425_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第二十二条（节选）　接受国家通用语言文字测试的人员违反测试规定，弄虚作假的，由语言文字工作主管部门取消其测试成绩；
明示承办与办理环节
-/
def check_e8c2bda906c2_22 : Rule :=
  ⟨"接受国家通用语言文字测试的人员违反测试规定，弄虚作假的，", false, .department, "语言文字工作主管部门", .response, "取消其测试成绩"⟩
theorem rule_e8c2bda906c2_22 (e : Evidence) :
    review check_e8c2bda906c2_22 e = .matched ↔ confirmed check_e8c2bda906c2_22 e :=
  matched_iff check_e8c2bda906c2_22 e
example : tests check_e8c2bda906c2_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第十二条（节选）　本办法实施前已经在学校或者其他教育机构中任教教师的资格认定，按国家的有关规定办理，由省教育行政部门具体组织实施。
明示承办与办理环节
-/
def check_63b1c111e238_12 : Rule :=
  ⟨"本办法实施前已经在学校或者其他教育机构中任教教师的资格认定，按国家的有关规定办理，", false, .department, "省教育行政部门", .operation, "具体组织实施"⟩
theorem rule_63b1c111e238_12 (e : Evidence) :
    review check_63b1c111e238_12 e = .matched ↔ confirmed check_63b1c111e238_12 e :=
  matched_iff check_63b1c111e238_12 e
example : tests check_63b1c111e238_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十二条（节选）　具有历史、艺术、科学价值的尚未核定公布为文物保护单位的不可移动文物，由所在地县级人民政府文物行政主管部门予以登记，
明示承办与办理环节
-/
def check_b2b559d2d279_12 : Rule :=
  ⟨"具有历史、艺术、科学价值的尚未核定公布为文物保护单位的不可移动文物，", false, .department, "所在地县级人民政府文物行政主管部门", .operation, "予以登记"⟩
theorem rule_b2b559d2d279_12 (e : Evidence) :
    review check_b2b559d2d279_12 e = .matched ↔ confirmed check_b2b559d2d279_12 e :=
  matched_iff check_b2b559d2d279_12 e
example : tests check_b2b559d2d279_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第二十四条（节选）　挪用、挤占未成年人活动场所和设施的，由人民政府责令退回；
明示承办与办理环节
-/
def check_49adac10ca29_24 : Rule :=
  ⟨"挪用、挤占未成年人活动场所和设施的，", false, .government, "人民政府", .order, "责令退回"⟩
theorem rule_49adac10ca29_24 (e : Evidence) :
    review check_49adac10ca29_24 e = .matched ↔ confirmed check_49adac10ca29_24 e :=
  matched_iff check_49adac10ca29_24 e
example : tests check_49adac10ca29_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第三十五条（节选）　省人民政府有关行业主管部门应当制定本行政区域内行业用水定额，报同级水行政主管部门和市场监督管理部门审核同意后，由省人民政府公布，
明示承办与办理环节
-/
def check_68cbbe0d7045_35 : Rule :=
  ⟨"省人民政府有关行业主管部门应当制定本行政区域内行业用水定额，报同级水行政主管部门和市场监督管理部门审核同意后，", false, .government, "省人民政府", .publication, "公布"⟩
theorem rule_68cbbe0d7045_35 (e : Evidence) :
    review check_68cbbe0d7045_35 e = .matched ↔ confirmed check_68cbbe0d7045_35 e :=
  matched_iff check_68cbbe0d7045_35 e
example : tests check_68cbbe0d7045_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第十一条（节选）　现已建在规划保留区内的厂房、仓库等与防洪无关的设施，由县级以上人民政府责令产权单位限期迁出。
明示承办与办理环节
-/
def check_b1dc87ef592f_11 : Rule :=
  ⟨"现已建在规划保留区内的厂房、仓库等与防洪无关的设施，", false, .government, "县级以上人民政府", .order, "责令产权单位限期迁出"⟩
theorem rule_b1dc87ef592f_11 (e : Evidence) :
    review check_b1dc87ef592f_11 e = .matched ↔ confirmed check_b1dc87ef592f_11 e :=
  matched_iff check_b1dc87ef592f_11 e
example : tests check_b1dc87ef592f_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第十九条（节选）　河道、淀泊和水库、闸坝等防洪工程的管理范围，由县级以上人民政府组织水利、民政、国土资源管理等有关部门依照国家和省人民政府的有关规定划定。
明示承办与办理环节
-/
def check_b1dc87ef592f_19 : Rule :=
  ⟨"河道、淀泊和水库、闸坝等防洪工程的管理范围，", false, .government, "县级以上人民政府", .operation, "组织水利、民政、国土资源管理等有关部门依照国家和省人民政府的有关规定划定"⟩
theorem rule_b1dc87ef592f_19 (e : Evidence) :
    review check_b1dc87ef592f_19 e = .matched ↔ confirmed check_b1dc87ef592f_19 e :=
  matched_iff check_b1dc87ef592f_19 e
example : tests check_b1dc87ef592f_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第二十二条（节选）　对壅水、阻水严重，或者因河道整治需要改建、拆除本办法第二十一条规定的工程设施的，由有关人民政府水行政主管部门商河系管理机构提出处置方案，
明示承办与办理环节
-/
def check_b1dc87ef592f_22 : Rule :=
  ⟨"对壅水、阻水严重，或者因河道整治需要改建、拆除本办法第二十一条规定的工程设施的，", false, .agency, "有关人民政府水行政主管部门商河系管理机构", .drafting, "提出处置方案"⟩
theorem rule_b1dc87ef592f_22 (e : Evidence) :
    review check_b1dc87ef592f_22 e = .matched ↔ confirmed check_b1dc87ef592f_22 e :=
  matched_iff check_b1dc87ef592f_22 e
example : tests check_b1dc87ef592f_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第四十八条（节选）　本办法第四十五条、第四十六条、第四十七条规定的行政处罚和行政措施，由县级以上人民政府水行政主管部门决定，
明示承办与办理环节
-/
def check_b1dc87ef592f_48 : Rule :=
  ⟨"本办法第四十五条、第四十六条、第四十七条规定的行政处罚和行政措施，", false, .department, "县级以上人民政府水行政主管部门", .decision, "决定"⟩
theorem rule_b1dc87ef592f_48 (e : Evidence) :
    review check_b1dc87ef592f_48 e = .matched ↔ confirmed check_b1dc87ef592f_48 e :=
  matched_iff check_b1dc87ef592f_48 e
example : tests check_b1dc87ef592f_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e
原文节选
第七条（节选）　河北省人民代表大会及其常务委员会选举或者决定任命、任命的国家工作人员，进行宣誓仪式的具体操作程序，由河北省人民代表大会常务委员会主任会议制定。
明示承办与办理环节
-/
def check_c8db9eda92ee_7 : Rule :=
  ⟨"河北省人民代表大会及其常务委员会选举或者决定任命、任命的国家工作人员，进行宣誓仪式的具体操作程序，", false, .meeting, "河北省人民代表大会常务委员会主任会议", .drafting, "制定"⟩
theorem rule_c8db9eda92ee_7 (e : Evidence) :
    review check_c8db9eda92ee_7 e = .matched ↔ confirmed check_c8db9eda92ee_7 e :=
  matched_iff check_c8db9eda92ee_7 e
example : tests check_c8db9eda92ee_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第五十四条（节选）　违反本条例第九条规定，由建设行政主管部门责令改正。
明示承办与办理环节
-/
def check_71241f330ea1_54 : Rule :=
  ⟨"违反本条例第九条规定，", false, .department, "建设行政主管部门", .order, "责令改正"⟩
theorem rule_71241f330ea1_54 (e : Evidence) :
    review check_71241f330ea1_54 e = .matched ↔ confirmed check_71241f330ea1_54 e :=
  matched_iff check_71241f330ea1_54 e
example : tests check_71241f330ea1_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第五十五条（节选）　违反本条例第十五条第一款规定的，中标无效，由建设行政主管部门责令改正，
明示承办与办理环节
-/
def check_71241f330ea1_55 : Rule :=
  ⟨"违反本条例第十五条第一款规定的，中标无效，", false, .department, "建设行政主管部门", .order, "责令改正"⟩
theorem rule_71241f330ea1_55 (e : Evidence) :
    review check_71241f330ea1_55 e = .matched ↔ confirmed check_71241f330ea1_55 e :=
  matched_iff check_71241f330ea1_55 e
example : tests check_71241f330ea1_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十三条（节选）　违反本条例第十四条第一款规定的，由省新闻出版行政管理部门责令撤销，
明示承办与办理环节
-/
def check_8a75f6250797_33 : Rule :=
  ⟨"违反本条例第十四条第一款规定的，", false, .department, "省新闻出版行政管理部门", .order, "责令撤销"⟩
theorem rule_8a75f6250797_33 (e : Evidence) :
    review check_8a75f6250797_33 e = .matched ↔ confirmed check_8a75f6250797_33 e :=
  matched_iff check_8a75f6250797_33 e
example : tests check_8a75f6250797_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第四十一条（节选）　国家机关指令发表的，由该国家机关承担法律责任。
明示承办与办理环节
-/
def check_8a75f6250797_41 : Rule :=
  ⟨"国家机关指令发表的，", false, .body, "该国家机关", .operation, "承担法律责任"⟩
theorem rule_8a75f6250797_41 (e : Evidence) :
    review check_8a75f6250797_41 e = .matched ↔ confirmed check_8a75f6250797_41 e :=
  matched_iff check_8a75f6250797_41 e
example : tests check_8a75f6250797_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第十二条（节选）　户籍不在本村，但在本村居住一年以上且尽村民义务的，由户籍所在地村（居）民委员会出具未在户籍所在地参加选民登记的证明，
明示承办与办理环节
-/
def check_861609c9625e_12 : Rule :=
  ⟨"户籍不在本村，但在本村居住一年以上且尽村民义务的，", false, .committee, "户籍所在地村（居）民委员会", .operation, "出具未在户籍所在地参加选民登记的证明"⟩
theorem rule_861609c9625e_12 (e : Evidence) :
    review check_861609c9625e_12 e = .matched ↔ confirmed check_861609c9625e_12 e :=
  matched_iff check_861609c9625e_12 e
example : tests check_861609c9625e_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十一条（节选）　村镇规划批准后，由乡级人民政府公布。
明示承办与办理环节
-/
def check_b963c3a0416f_11 : Rule :=
  ⟨"村镇规划批准后，", false, .government, "乡级人民政府", .publication, "公布"⟩
theorem rule_b963c3a0416f_11 (e : Evidence) :
    review check_b963c3a0416f_11 e = .matched ↔ confirmed check_b963c3a0416f_11 e :=
  matched_iff check_b963c3a0416f_11 e
example : tests check_b963c3a0416f_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十一条（节选）　在村镇规划区内，未按规划实施审批程序批准而取得建设用地批准文件占用土地的，批准文件无效，占用的土地由乡级以上人民政府责令退回。
明示承办与办理环节
-/
def check_b963c3a0416f_41 : Rule :=
  ⟨"在村镇规划区内，未按规划实施审批程序批准而取得建设用地批准文件占用土地的，批准文件无效，占用的土地", false, .government, "乡级以上人民政府", .order, "责令退回"⟩
theorem rule_b963c3a0416f_41 (e : Evidence) :
    review check_b963c3a0416f_41 e = .matched ↔ confirmed check_b963c3a0416f_41 e :=
  matched_iff check_b963c3a0416f_41 e
example : tests check_b963c3a0416f_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十三条（节选）　违反本条例第二十一条、第二十二条、第二十三条、第二十四条、第二十五条第一款规定的，由县级人民政府建设行政主管部门责令停止设计或者施工，
明示承办与办理环节
-/
def check_b963c3a0416f_43 : Rule :=
  ⟨"违反本条例第二十一条、第二十二条、第二十三条、第二十四条、第二十五条第一款规定的，", false, .department, "县级人民政府建设行政主管部门", .order, "责令停止设计或者施工"⟩
theorem rule_b963c3a0416f_43 (e : Evidence) :
    review check_b963c3a0416f_43 e = .matched ↔ confirmed check_b963c3a0416f_43 e :=
  matched_iff check_b963c3a0416f_43 e
example : tests check_b963c3a0416f_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十四条（节选）　违反本条例第十七条和第十九条第一款规定的，由乡级人民政府责令限期拆除。
明示承办与办理环节
-/
def check_b963c3a0416f_44 : Rule :=
  ⟨"违反本条例第十七条和第十九条第一款规定的，", false, .government, "乡级人民政府", .order, "责令限期拆除"⟩
theorem rule_b963c3a0416f_44 (e : Evidence) :
    review check_b963c3a0416f_44 e = .matched ↔ confirmed check_b963c3a0416f_44 e :=
  matched_iff check_b963c3a0416f_44 e
example : tests check_b963c3a0416f_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四十六条（节选）　本条例具体应用中的问题由省人民政府卫生行政部门负责解释。
明示承办与办理环节
-/
def check_78aeaaba71f9_46 : Rule :=
  ⟨"本条例具体应用中的问题", false, .department, "省人民政府卫生行政部门", .response, "负责解释"⟩
theorem rule_78aeaaba71f9_46 (e : Evidence) :
    review check_78aeaaba71f9_46 e = .matched ↔ confirmed check_78aeaaba71f9_46 e :=
  matched_iff check_78aeaaba71f9_46 e
example : tests check_78aeaaba71f9_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三十四条（节选）　基层单位组织的民兵、预备役活动所需经费，由本单位解决。
明示承办与办理环节
-/
def check_7b8bcce6671f_34 : Rule :=
  ⟨"基层单位组织的民兵、预备役活动所需经费，", false, .unit, "本单位", .response, "解决"⟩
theorem rule_7b8bcce6671f_34 (e : Evidence) :
    review check_7b8bcce6671f_34 e = .matched ↔ confirmed check_7b8bcce6671f_34 e :=
  matched_iff check_7b8bcce6671f_34 e
example : tests check_7b8bcce6671f_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第六十八条（节选）　有关行业协会商会、中介服务机构违反本条例第六十条第一款规定，由有关部门责令改正，
明示承办与办理环节
-/
def check_f6a8a87281b7_68 : Rule :=
  ⟨"有关行业协会商会、中介服务机构违反本条例第六十条第一款规定，", false, .department, "有关部门", .order, "责令改正"⟩
theorem rule_f6a8a87281b7_68 (e : Evidence) :
    review check_f6a8a87281b7_68 e = .matched ↔ confirmed check_f6a8a87281b7_68 e :=
  matched_iff check_f6a8a87281b7_68 e
example : tests check_f6a8a87281b7_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第十二条（节选）　受益或者影响范围在一个行政区域内的水利工程，由所在行政区域水行政主管部门管理；
明示承办与办理环节
-/
def check_7c2b09fcee1e_12 : Rule :=
  ⟨"受益或者影响范围在一个行政区域内的水利工程，", false, .department, "所在行政区域水行政主管部门", .operation, "管理"⟩
theorem rule_7c2b09fcee1e_12 (e : Evidence) :
    review check_7c2b09fcee1e_12 e = .matched ↔ confirmed check_7c2b09fcee1e_12 e :=
  matched_iff check_7c2b09fcee1e_12 e
example : tests check_7c2b09fcee1e_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第四十八条（节选）　本条例规定的行政措施和行政处罚由县级以上人民政府水行政主管部门决定。
明示承办与办理环节
-/
def check_7c2b09fcee1e_48 : Rule :=
  ⟨"本条例规定的行政措施和行政处罚", false, .department, "县级以上人民政府水行政主管部门", .decision, "决定"⟩
theorem rule_7c2b09fcee1e_48 (e : Evidence) :
    review check_7c2b09fcee1e_48 e = .matched ↔ confirmed check_7c2b09fcee1e_48 e :=
  matched_iff check_7c2b09fcee1e_48 e
example : tests check_7c2b09fcee1e_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二十条（节选）　制作智能网联汽车使用的基础地图、高级辅助驾驶地图、高精度地图、自动驾驶地图等导航电子地图，应当由具有导航电子地图制作等测绘资质的单位承担。
明示承办与办理环节
-/
def check_cd176c1254da_20 : Rule :=
  ⟨"制作智能网联汽车使用的基础地图、高级辅助驾驶地图、高精度地图、自动驾驶地图等导航电子地图，应当", false, .unit, "具有导航电子地图制作等测绘资质的单位", .operation, "承担"⟩
theorem rule_cd176c1254da_20 (e : Evidence) :
    review check_cd176c1254da_20 e = .matched ↔ confirmed check_cd176c1254da_20 e :=
  matched_iff check_cd176c1254da_20 e
example : tests check_cd176c1254da_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十九条（节选）　海域使用补偿的具体办法，由省人民政府制定。
明示承办与办理环节
-/
def check_67c069c82dd8_29 : Rule :=
  ⟨"海域使用补偿的具体办法，", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_67c069c82dd8_29 (e : Evidence) :
    review check_67c069c82dd8_29 e = .matched ↔ confirmed check_67c069c82dd8_29 e :=
  matched_iff check_67c069c82dd8_29 e
example : tests check_67c069c82dd8_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第四十三条（节选）　违反本条例的规定，海域使用权人自取得海域使用权之日起一年以上未开发使用海域的，由颁发海域使用权证书的人民政府海洋行政主管部门责令限期使用；
明示承办与办理环节
-/
def check_67c069c82dd8_43 : Rule :=
  ⟨"违反本条例的规定，海域使用权人自取得海域使用权之日起一年以上未开发使用海域的，", false, .department, "颁发海域使用权证书的人民政府海洋行政主管部门", .order, "责令限期使用"⟩
theorem rule_67c069c82dd8_43 (e : Evidence) :
    review check_67c069c82dd8_43 e = .matched ↔ confirmed check_67c069c82dd8_43 e :=
  matched_iff check_67c069c82dd8_43 e
example : tests check_67c069c82dd8_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第三十四条（节选）　因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，由县级以上人民政府组织实施修复。
明示承办与办理环节
-/
def check_a1e3bca57542_34 : Rule :=
  ⟨"因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，", false, .government, "县级以上人民政府", .operation, "组织实施修复"⟩
theorem rule_a1e3bca57542_34 (e : Evidence) :
    review check_a1e3bca57542_34 e = .matched ↔ confirmed check_a1e3bca57542_34 e :=
  matched_iff check_a1e3bca57542_34 e
example : tests check_a1e3bca57542_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第三十五条（节选）　本条例具体应用中的问题，由河北省爱国卫生运动委员会负责解释。
明示承办与办理环节
-/
def check_b40629d06a8d_35 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .committee, "河北省爱国卫生运动委员会", .response, "负责解释"⟩
theorem rule_b40629d06a8d_35 (e : Evidence) :
    review check_b40629d06a8d_35 e = .matched ↔ confirmed check_b40629d06a8d_35 e :=
  matched_iff check_b40629d06a8d_35 e
example : tests check_b40629d06a8d_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第六十二条（节选）　畜禽定点屠宰证书、畜禽定点屠宰标志牌以及肉品品质检验合格验讫印章和肉品品质检验合格证的式样，生猪的按照国务院农业农村主管部门统一的规定执行，牛、羊、鸡、鸭的由省人民政府农业农村主管部门统一规定。
明示承办与办理环节
-/
def check_66b50374a6d6_62 : Rule :=
  ⟨"畜禽定点屠宰证书、畜禽定点屠宰标志牌以及肉品品质检验合格验讫印章和肉品品质检验合格证的式样，生猪的按照国务院农业农村主管部门统一的规定执行，牛、羊、鸡、鸭的", false, .department, "省人民政府农业农村主管部门", .decision, "统一规定"⟩
theorem rule_66b50374a6d6_62 (e : Evidence) :
    review check_66b50374a6d6_62 e = .matched ↔ confirmed check_66b50374a6d6_62 e :=
  matched_iff check_66b50374a6d6_62 e
example : tests check_66b50374a6d6_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第十四条（节选）　对有争议的勘查项目，由省地质矿产主管部门组织有关主管部门协调解决；
明示承办与办理环节
-/
def check_b5e7776a47e1_14 : Rule :=
  ⟨"对有争议的勘查项目，", false, .department, "省地质矿产主管部门", .operation, "组织有关主管部门协调解决"⟩
theorem rule_b5e7776a47e1_14 (e : Evidence) :
    review check_b5e7776a47e1_14 e = .matched ↔ confirmed check_b5e7776a47e1_14 e :=
  matched_iff check_b5e7776a47e1_14 e
example : tests check_b5e7776a47e1_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十九条（节选）　在采矿过程中发生采矿权属纠纷或矿界争议的，涉及国有矿山企业的由省地质矿产主管部门组织有关工业主管部门协调解决，
明示承办与办理环节
-/
def check_b5e7776a47e1_29 : Rule :=
  ⟨"在采矿过程中发生采矿权属纠纷或矿界争议的，涉及国有矿山企业的", false, .department, "省地质矿产主管部门", .operation, "组织有关工业主管部门协调解决"⟩
theorem rule_b5e7776a47e1_29 (e : Evidence) :
    review check_b5e7776a47e1_29 e = .matched ↔ confirmed check_b5e7776a47e1_29 e :=
  matched_iff check_b5e7776a47e1_29 e
example : tests check_b5e7776a47e1_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第三十五条（节选）　省人民政府设立科普奖励项目，并将其纳入省科学技术进步奖励范围，具体奖励标准、管理办法，由省人民政府另行制定。
明示承办与办理环节
-/
def check_a84fe293e96d_35 : Rule :=
  ⟨"省人民政府设立科普奖励项目，并将其纳入省科学技术进步奖励范围，具体奖励标准、管理办法，", false, .government, "省人民政府", .drafting, "另行制定"⟩
theorem rule_a84fe293e96d_35 (e : Evidence) :
    review check_a84fe293e96d_35 e = .matched ↔ confirmed check_a84fe293e96d_35 e :=
  matched_iff check_a84fe293e96d_35 e
example : tests check_a84fe293e96d_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第四十二条（节选）　本条例具体应用中的问题由省人民政府科学技术行政主管部门负责解释。
明示承办与办理环节
-/
def check_a84fe293e96d_42 : Rule :=
  ⟨"本条例具体应用中的问题", false, .department, "省人民政府科学技术行政主管部门", .response, "负责解释"⟩
theorem rule_a84fe293e96d_42 (e : Evidence) :
    review check_a84fe293e96d_42 e = .matched ↔ confirmed check_a84fe293e96d_42 e :=
  matched_iff check_a84fe293e96d_42 e
example : tests check_a84fe293e96d_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第七十条（节选）　违反本条例规定，擅自在城市绿地内搭建建筑物、构筑物的，由城市绿化行政主管部门责令停止违法建设，
明示承办与办理环节
-/
def check_9227b2ae6c0c_70 : Rule :=
  ⟨"违反本条例规定，擅自在城市绿地内搭建建筑物、构筑物的，", false, .department, "城市绿化行政主管部门", .order, "责令停止违法建设"⟩
theorem rule_9227b2ae6c0c_70 (e : Evidence) :
    review check_9227b2ae6c0c_70 e = .matched ↔ confirmed check_9227b2ae6c0c_70 e :=
  matched_iff check_9227b2ae6c0c_70 e
example : tests check_9227b2ae6c0c_70 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第五十四条（节选）　违反本条例规定，固定资产投资项目建设单位未按规定进行节能审查或者审查未获通过，擅自开工建设或者擅自投入生产、使用的，由节能主管部门责令停止建设或者停止生产、使用，
明示承办与办理环节
-/
def check_4c37fd95da13_54 : Rule :=
  ⟨"违反本条例规定，固定资产投资项目建设单位未按规定进行节能审查或者审查未获通过，擅自开工建设或者擅自投入生产、使用的，", false, .department, "节能主管部门", .order, "责令停止建设或者停止生产、使用"⟩
theorem rule_4c37fd95da13_54 (e : Evidence) :
    review check_4c37fd95da13_54 e = .matched ↔ confirmed check_4c37fd95da13_54 e :=
  matched_iff check_4c37fd95da13_54 e
example : tests check_4c37fd95da13_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第五十条（节选）　违反本条例规定，超越批准的矿区范围采矿的，由县级以上人民政府自然资源主管部门责令退回本矿区范围内开采、赔偿损失，
明示承办与办理环节
-/
def check_7508e01623e8_50 : Rule :=
  ⟨"违反本条例规定，超越批准的矿区范围采矿的，", false, .department, "县级以上人民政府自然资源主管部门", .order, "责令退回本矿区范围内开采、赔偿损失"⟩
theorem rule_7508e01623e8_50 (e : Evidence) :
    review check_7508e01623e8_50 e = .matched ↔ confirmed check_7508e01623e8_50 e :=
  matched_iff check_7508e01623e8_50 e
example : tests check_7508e01623e8_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第四十七条（节选）　满意度测评结果应当由本级人民代表大会常务委员会报送本级党委、抄送本级政府。
明示承办与办理环节
-/
def check_7de628630cf4_47 : Rule :=
  ⟨"满意度测评结果应当", false, .standing, "本级人民代表大会常务委员会", .submission, "报送本级党委、抄送本级政府"⟩
theorem rule_7de628630cf4_47 (e : Evidence) :
    review check_7de628630cf4_47 e = .matched ↔ confirmed check_7de628630cf4_47 e :=
  matched_iff check_7de628630cf4_47 e
example : tests check_7de628630cf4_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第十条（节选）　省级风景名胜区因自然灾害或者人为因素遭到破坏的，由风景名胜区管理机构责令限期进行修复，
明示承办与办理环节
-/
def check_f177ee929501_10 : Rule :=
  ⟨"省级风景名胜区因自然灾害或者人为因素遭到破坏的，", false, .agency, "风景名胜区管理机构", .order, "责令限期进行修复"⟩
theorem rule_f177ee929501_10 (e : Evidence) :
    review check_f177ee929501_10 e = .matched ↔ confirmed check_f177ee929501_10 e :=
  matched_iff check_f177ee929501_10 e
example : tests check_f177ee929501_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第六十四条（节选）　小作坊、小餐饮、小摊点在一年内累计三次因违反本条例规定受到责令停产停业、吊销登记证、取消备案卡以外处罚的，由县级以上人民政府市场监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_aa22771d1c87_64 : Rule :=
  ⟨"小作坊、小餐饮、小摊点在一年内累计三次因违反本条例规定受到责令停产停业、吊销登记证、取消备案卡以外处罚的，", false, .department, "县级以上人民政府市场监督管理部门", .order, "责令停产停业"⟩
theorem rule_aa22771d1c87_64 (e : Evidence) :
    review check_aa22771d1c87_64 e = .matched ↔ confirmed check_aa22771d1c87_64 e :=
  matched_iff check_aa22771d1c87_64 e
example : tests check_aa22771d1c87_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十九条（节选）　擅自开办碘盐加工企业的，由县级以上盐业行政部门责令停止加工、没收其碘盐和违法所得，
明示承办与办理环节
-/
def check_47ccbc2a936c_19 : Rule :=
  ⟨"擅自开办碘盐加工企业的，", false, .department, "县级以上盐业行政部门", .order, "责令停止加工、没收其碘盐和违法所得"⟩
theorem rule_47ccbc2a936c_19 (e : Evidence) :
    review check_47ccbc2a936c_19 e = .matched ↔ confirmed check_47ccbc2a936c_19 e :=
  matched_iff check_47ccbc2a936c_19 e
example : tests check_47ccbc2a936c_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第二十条（节选）　碘盐加工企业加工、供应不合格碘盐的，由县级以上盐业行政部门责令停止加工、销售，
明示承办与办理环节
-/
def check_47ccbc2a936c_20 : Rule :=
  ⟨"碘盐加工企业加工、供应不合格碘盐的，", false, .department, "县级以上盐业行政部门", .order, "责令停止加工、销售"⟩
theorem rule_47ccbc2a936c_20 (e : Evidence) :
    review check_47ccbc2a936c_20 e = .matched ↔ confirmed check_47ccbc2a936c_20 e :=
  matched_iff check_47ccbc2a936c_20 e
example : tests check_47ccbc2a936c_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第二十三条（节选）　盐业行政部门、供销合作社在食盐加碘消除碘缺乏危害工作中行政不作为的，由县级以上卫生行政部门提请同级人民政府责成有关部门对当事人和直接责任人给予批评教育；
明示承办与办理环节
-/
def check_47ccbc2a936c_23 : Rule :=
  ⟨"盐业行政部门、供销合作社在食盐加碘消除碘缺乏危害工作中行政不作为的，", false, .department, "县级以上卫生行政部门", .submission, "提请同级人民政府责成有关部门对当事人和直接责任人给予批评教育"⟩
theorem rule_47ccbc2a936c_23 (e : Evidence) :
    review check_47ccbc2a936c_23 e = .matched ↔ confirmed check_47ccbc2a936c_23 e :=
  matched_iff check_47ccbc2a936c_23 e
example : tests check_47ccbc2a936c_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第二十六条（节选）　本条例具体应用中的问题，由省卫生行政部门负责解释。
明示承办与办理环节
-/
def check_47ccbc2a936c_26 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "省卫生行政部门", .response, "负责解释"⟩
theorem rule_47ccbc2a936c_26 (e : Evidence) :
    review check_47ccbc2a936c_26 e = .matched ↔ confirmed check_47ccbc2a936c_26 e :=
  matched_iff check_47ccbc2a936c_26 e
example : tests check_47ccbc2a936c_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
