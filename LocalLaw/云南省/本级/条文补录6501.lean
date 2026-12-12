import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第五条（节选）　云龙水库输水设施按照本条例的规定进行管理和保护，具体保护范围由昆明市人民政府划定并公布。
明示承办与办理环节
-/
def check_59a511bca632_5 : Rule :=
  ⟨"云龙水库输水设施按照本条例的规定进行管理和保护，具体保护范围", false, .government, "昆明市人民政府", .decision, "划定并公布"⟩
theorem rule_59a511bca632_5 (e : Evidence) :
    review check_59a511bca632_5 e = .matched ↔ confirmed check_59a511bca632_5 e :=
  matched_iff check_59a511bca632_5 e
example : tests check_59a511bca632_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第二十六条（节选）　有输水管道桥涵的路面，由其输水设施产权单位报请交通运输行政主管部门设置车辆通过限重标志，
明示承办与办理环节
-/
def check_59a511bca632_26 : Rule :=
  ⟨"有输水管道桥涵的路面，", false, .unit, "其输水设施产权单位", .submission, "报请交通运输行政主管部门设置车辆通过限重标志"⟩
theorem rule_59a511bca632_26 (e : Evidence) :
    review check_59a511bca632_26 e = .matched ↔ confirmed check_59a511bca632_26 e :=
  matched_iff check_59a511bca632_26 e
example : tests check_59a511bca632_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第七条（节选）　对影响国计民生的重要产品实行经销单位售前报检制度，报检管理办法和报检产品目录由省技术监督管理部门提出报省人民政府批准施行。
明示承办与办理环节
-/
def check_a038fca6cae9_7 : Rule :=
  ⟨"对影响国计民生的重要产品实行经销单位售前报检制度，报检管理办法和报检产品目录", false, .department, "省技术监督管理部门", .drafting, "提出报省人民政府批准施行"⟩
theorem rule_a038fca6cae9_7 (e : Evidence) :
    review check_a038fca6cae9_7 e = .matched ↔ confirmed check_a038fca6cae9_7 e :=
  matched_iff check_a038fca6cae9_7 e
example : tests check_a038fca6cae9_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第二十八条（节选）　本条例由省技术监督管理部门负责解释。
明示承办与办理环节
-/
def check_a038fca6cae9_28 : Rule :=
  ⟨"本条例", false, .department, "省技术监督管理部门", .response, "负责解释"⟩
theorem rule_a038fca6cae9_28 (e : Evidence) :
    review check_a038fca6cae9_28 e = .matched ↔ confirmed check_a038fca6cae9_28 e :=
  matched_iff check_a038fca6cae9_28 e
example : tests check_a038fca6cae9_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第二十六条（节选）　本条例具体应用的问题由人事行政部门负责解释。
明示承办与办理环节
-/
def check_0f5246af47fb_26 : Rule :=
  ⟨"本条例具体应用的问题", false, .department, "人事行政部门", .response, "负责解释"⟩
theorem rule_0f5246af47fb_26 (e : Evidence) :
    review check_0f5246af47fb_26 e = .matched ↔ confirmed check_0f5246af47fb_26 e :=
  matched_iff check_0f5246af47fb_26 e
example : tests check_0f5246af47fb_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十五条（节选）　省人大有关专门委员会、常委会工作机构对代表团的审议意见汇总研究后，提出审议结果或者研究意见的报告，再由主席团审议决定提请大会全体会议作出决议或者决定。
明示承办与办理环节
-/
def check_e9109e2158a0_15 : Rule :=
  ⟨"省人大有关专门委员会、常委会工作机构对代表团的审议意见汇总研究后，提出审议结果或者研究意见的报告，再", false, .presidium, "主席团", .approval, "审议决定提请大会全体会议作出决议或者决定"⟩
theorem rule_e9109e2158a0_15 (e : Evidence) :
    review check_e9109e2158a0_15 e = .matched ↔ confirmed check_e9109e2158a0_15 e :=
  matched_iff check_e9109e2158a0_15 e
example : tests check_e9109e2158a0_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十二条（节选）　地方性法规的规定需要进一步明确具体含义的，或者地方性法规制定后出现新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_97c3cc85b930_62 : Rule :=
  ⟨"地方性法规的规定需要进一步明确具体含义的，或者地方性法规制定后出现新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_97c3cc85b930_62 (e : Evidence) :
    review check_97c3cc85b930_62 e = .matched ↔ confirmed check_97c3cc85b930_62 e :=
  matched_iff check_97c3cc85b930_62 e
example : tests check_97c3cc85b930_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十五条（节选）　省人大常委会组成人员、省人民代表大会专门委员会组成人员，辞去代表职务的请求被接受，或者代表职务被罢免，其在常委会、专门委员会的职务相应终止或者撤销，由省人大常委会予以公告。
明示承办与办理环节
-/
def check_07c036b9f43e_25 : Rule :=
  ⟨"省人大常委会组成人员、省人民代表大会专门委员会组成人员，辞去代表职务的请求被接受，或者代表职务被罢免，其在常委会、专门委员会的职务相应终止或者撤销，", false, .standing, "省人大常委会", .publication, "予以公告"⟩
theorem rule_07c036b9f43e_25 (e : Evidence) :
    review check_07c036b9f43e_25 e = .matched ↔ confirmed check_07c036b9f43e_25 e :=
  matched_iff check_07c036b9f43e_25 e
example : tests check_07c036b9f43e_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第十一条（节选）　有关机关在建议自行改正的期限内仍不报告或者不自行撤销的，由省人大常委会责令其报告或者依法予以撤销。
明示承办与办理环节
-/
def check_0669701bbd59_11 : Rule :=
  ⟨"有关机关在建议自行改正的期限内仍不报告或者不自行撤销的，", false, .standing, "省人大常委会", .order, "责令其报告或者依法予以撤销"⟩
theorem rule_0669701bbd59_11 (e : Evidence) :
    review check_0669701bbd59_11 e = .matched ↔ confirmed check_0669701bbd59_11 e :=
  matched_iff check_0669701bbd59_11 e
example : tests check_0669701bbd59_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第八条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_b8a7c30951b7_8 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_b8a7c30951b7_8 (e : Evidence) :
    review check_b8a7c30951b7_8 e = .matched ↔ confirmed check_b8a7c30951b7_8 e :=
  matched_iff check_b8a7c30951b7_8 e
example : tests check_b8a7c30951b7_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十四条（节选）　预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_b8a7c30951b7_14 : Rule :=
  ⟨"预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_b8a7c30951b7_14 (e : Evidence) :
    review check_b8a7c30951b7_14 e = .matched ↔ confirmed check_b8a7c30951b7_14 e :=
  matched_iff check_b8a7c30951b7_14 e
example : tests check_b8a7c30951b7_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十二条（节选）　省人民代表大会主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府向省人民代表大会提出的议案，由主席团决定列入会议议程。
明示承办与办理环节
-/
def check_b8a7c30951b7_32 : Rule :=
  ⟨"省人民代表大会主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府向省人民代表大会提出的议案，", false, .presidium, "主席团", .decision, "决定列入会议议程"⟩
theorem rule_b8a7c30951b7_32 (e : Evidence) :
    review check_b8a7c30951b7_32 e = .matched ↔ confirmed check_b8a7c30951b7_32 e :=
  matched_iff check_b8a7c30951b7_32 e
example : tests check_b8a7c30951b7_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十六条（节选）　省人民代表大会常务委员会副主任、委员，省人民政府副省长，本省选举的全国人民代表大会代表候选人如果获得过半数选票的候选人数少于应选名额时，不足的名额由主席团依法确定差额比例，
明示承办与办理环节
-/
def check_b8a7c30951b7_56 : Rule :=
  ⟨"省人民代表大会常务委员会副主任、委员，省人民政府副省长，本省选举的全国人民代表大会代表候选人如果获得过半数选票的候选人数少于应选名额时，不足的名额", false, .presidium, "主席团", .decision, "依法确定差额比例"⟩
theorem rule_b8a7c30951b7_56 (e : Evidence) :
    review check_b8a7c30951b7_56 e = .matched ↔ confirmed check_b8a7c30951b7_56 e :=
  matched_iff check_b8a7c30951b7_56 e
example : tests check_b8a7c30951b7_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十七条（节选）　省人民代表大会会议选举和通过的相关国家机关工作人员的具体办法，由大会全体会议通过。
明示承办与办理环节
-/
def check_b8a7c30951b7_57 : Rule :=
  ⟨"省人民代表大会会议选举和通过的相关国家机关工作人员的具体办法，", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_b8a7c30951b7_57 (e : Evidence) :
    review check_b8a7c30951b7_57 e = .matched ↔ confirmed check_b8a7c30951b7_57 e :=
  matched_iff check_b8a7c30951b7_57 e
example : tests check_b8a7c30951b7_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十一条（节选）　省人民代表大会常务委员会组成人员和省人民代表大会专门委员会组成人员辞去省人民代表大会代表职务被原选举单位接受的，其省人民代表大会常务委员会组成人员和省人民代表大会专门委员会组成人员的职务相应终止，由省人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_b8a7c30951b7_61 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员和省人民代表大会专门委员会组成人员辞去省人民代表大会代表职务被原选举单位接受的，其省人民代表大会常务委员会组成人员和省人民代表大会专门委员会组成人员的职务相应终止，", false, .standing, "省人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_b8a7c30951b7_61 (e : Evidence) :
    review check_b8a7c30951b7_61 e = .matched ↔ confirmed check_b8a7c30951b7_61 e :=
  matched_iff check_b8a7c30951b7_61 e
example : tests check_b8a7c30951b7_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第二十六条（节选）　在确保安全前提下，对社会投资的小型低风险新建、改扩建项目，由政府部门发布统一的企业开工条件，
明示承办与办理环节
-/
def check_dbcf27b4b922_26 : Rule :=
  ⟨"在确保安全前提下，对社会投资的小型低风险新建、改扩建项目，", false, .department, "政府部门", .publication, "发布统一的企业开工条件"⟩
theorem rule_dbcf27b4b922_26 (e : Evidence) :
    review check_dbcf27b4b922_26 e = .matched ↔ confirmed check_dbcf27b4b922_26 e :=
  matched_iff check_dbcf27b4b922_26 e
example : tests check_dbcf27b4b922_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第二十二条（节选）　本条例具体应用的问题由省体育行政部门负责解释。
明示承办与办理环节
-/
def check_700b1c6fe47b_22 : Rule :=
  ⟨"本条例具体应用的问题", false, .department, "省体育行政部门", .response, "负责解释"⟩
theorem rule_700b1c6fe47b_22 (e : Evidence) :
    review check_700b1c6fe47b_22 e = .matched ↔ confirmed check_700b1c6fe47b_22 e :=
  matched_iff check_700b1c6fe47b_22 e
example : tests check_700b1c6fe47b_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第三十七条（节选）　科技成果完成单位在职务科技成果转移转化后，未依法给予完成、转化职务科技成果的人员奖励或者报酬的，由其主管部门责令其限期改正，
明示承办与办理环节
-/
def check_063ba18f75c9_37 : Rule :=
  ⟨"科技成果完成单位在职务科技成果转移转化后，未依法给予完成、转化职务科技成果的人员奖励或者报酬的，", false, .department, "其主管部门", .order, "责令其限期改正"⟩
theorem rule_063ba18f75c9_37 (e : Evidence) :
    review check_063ba18f75c9_37 e = .matched ↔ confirmed check_063ba18f75c9_37 e :=
  matched_iff check_063ba18f75c9_37 e
example : tests check_063ba18f75c9_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第四十二条（节选）　违反本条例第三十四条第一款规定的，由公路路政管理机构责令公路服务设施所有者、管理者改正，
明示承办与办理环节
-/
def check_cf49fd4f3a54_42 : Rule :=
  ⟨"违反本条例第三十四条第一款规定的，", false, .agency, "公路路政管理机构", .order, "责令公路服务设施所有者、管理者改正"⟩
theorem rule_cf49fd4f3a54_42 (e : Evidence) :
    review check_cf49fd4f3a54_42 e = .matched ↔ confirmed check_cf49fd4f3a54_42 e :=
  matched_iff check_cf49fd4f3a54_42 e
example : tests check_cf49fd4f3a54_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第二十四条（节选）　本条例具体应用的问题由省农业行政主管部门负责解释。
明示承办与办理环节
-/
def check_5daa6db1bd0f_24 : Rule :=
  ⟨"本条例具体应用的问题", false, .department, "省农业行政主管部门", .response, "负责解释"⟩
theorem rule_5daa6db1bd0f_24 (e : Evidence) :
    review check_5daa6db1bd0f_24 e = .matched ↔ confirmed check_5daa6db1bd0f_24 e :=
  matched_iff check_5daa6db1bd0f_24 e
example : tests check_5daa6db1bd0f_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十四条（节选）　四级以上农村公路工程、中型以上桥梁和隧道工程的设计，应当由具有相应资质的设计单位承担；
明示承办与办理环节
-/
def check_d68e3d3cfcfe_14 : Rule :=
  ⟨"四级以上农村公路工程、中型以上桥梁和隧道工程的设计，应当", false, .unit, "具有相应资质的设计单位", .operation, "承担"⟩
theorem rule_d68e3d3cfcfe_14 (e : Evidence) :
    review check_d68e3d3cfcfe_14 e = .matched ↔ confirmed check_d68e3d3cfcfe_14 e :=
  matched_iff check_d68e3d3cfcfe_14 e
example : tests check_d68e3d3cfcfe_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第二十五条（节选）　在省级历史文化名城、名镇、名村、名街保护范围内，拆除确定保护的建筑物、构筑物或者其他设施的，应当由县级人民政府规划（建设）行政主管部门审核，
明示承办与办理环节
-/
def check_de6d0d43c97f_25 : Rule :=
  ⟨"在省级历史文化名城、名镇、名村、名街保护范围内，拆除确定保护的建筑物、构筑物或者其他设施的，应当", false, .department, "县级人民政府规划（建设）行政主管部门", .approval, "审核"⟩
theorem rule_de6d0d43c97f_25 (e : Evidence) :
    review check_de6d0d43c97f_25 e = .matched ↔ confirmed check_de6d0d43c97f_25 e :=
  matched_iff check_de6d0d43c97f_25 e
example : tests check_de6d0d43c97f_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第五十九条（节选）　乡级人大主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_dbd3652ddcc7_59 : Rule :=
  ⟨"乡级人大主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_dbd3652ddcc7_59 (e : Evidence) :
    review check_dbd3652ddcc7_59 e = .matched ↔ confirmed check_dbd3652ddcc7_59 e :=
  matched_iff check_dbd3652ddcc7_59 e
example : tests check_dbd3652ddcc7_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十一条（节选）　县级人大常委会组成人员、县级人大专门委员会成员，辞去代表职务的请求被接受的，其常委会组成人员、专门委员会成员的职务相应终止，由常委会予以公告。
明示承办与办理环节
-/
def check_dbd3652ddcc7_61 : Rule :=
  ⟨"县级人大常委会组成人员、县级人大专门委员会成员，辞去代表职务的请求被接受的，其常委会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常委会", .publication, "予以公告"⟩
theorem rule_dbd3652ddcc7_61 (e : Evidence) :
    review check_dbd3652ddcc7_61 e = .matched ↔ confirmed check_dbd3652ddcc7_61 e :=
  matched_iff check_dbd3652ddcc7_61 e
example : tests check_dbd3652ddcc7_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第十六条（节选）　主办单位应当主动与协办单位协商，协办单位应当配合主办单位，自交办之日起1个月内，将办理意见书面告知主办单位，由主办单位统一答复代表。
明示承办与办理环节
-/
def check_e934690c6559_16 : Rule :=
  ⟨"主办单位应当主动与协办单位协商，协办单位应当配合主办单位，自交办之日起1个月内，将办理意见书面告知主办单位，", false, .unit, "主办单位", .response, "统一答复代表"⟩
theorem rule_e934690c6559_16 (e : Evidence) :
    review check_e934690c6559_16 e = .matched ↔ confirmed check_e934690c6559_16 e :=
  matched_iff check_e934690c6559_16 e
example : tests check_e934690c6559_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十条（节选）　耕地开垦费征收标准及使用办法由省人民政府制定。
明示承办与办理环节
-/
def check_05f6355fd45e_20 : Rule :=
  ⟨"耕地开垦费征收标准及使用办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_05f6355fd45e_20 (e : Evidence) :
    review check_05f6355fd45e_20 e = .matched ↔ confirmed check_05f6355fd45e_20 e :=
  matched_iff check_05f6355fd45e_20 e
example : tests check_05f6355fd45e_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第三十五条（节选）　违反本条例规定，擅自预售商品房的，由县级以上住房城乡建设行政主管部门责令停止违法活动，
明示承办与办理环节
-/
def check_0b2ce50a859b_35 : Rule :=
  ⟨"违反本条例规定，擅自预售商品房的，", false, .department, "县级以上住房城乡建设行政主管部门", .order, "责令停止违法活动"⟩
theorem rule_0b2ce50a859b_35 (e : Evidence) :
    review check_0b2ce50a859b_35 e = .matched ↔ confirmed check_0b2ce50a859b_35 e :=
  matched_iff check_0b2ce50a859b_35 e
example : tests check_0b2ce50a859b_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第十五条（节选）　依照本条例有关规定收取的耕地开垦费、闲置费，专项用于新的基本农田开垦、建设，具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_9db4b5cfef9b_15 : Rule :=
  ⟨"依照本条例有关规定收取的耕地开垦费、闲置费，专项用于新的基本农田开垦、建设，具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_9db4b5cfef9b_15 (e : Evidence) :
    review check_9db4b5cfef9b_15 e = .matched ↔ confirmed check_9db4b5cfef9b_15 e :=
  matched_iff check_9db4b5cfef9b_15 e
example : tests check_9db4b5cfef9b_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十八条（节选）　在招商引资活动中弄虚作假，骗取奖励、荣誉称号的，由表彰奖励机关取消该奖励和荣誉称号，
明示承办与办理环节
-/
def check_29ddc9b31494_48 : Rule :=
  ⟨"在招商引资活动中弄虚作假，骗取奖励、荣誉称号的，", false, .body, "表彰奖励机关", .response, "取消该奖励和荣誉称号"⟩
theorem rule_29ddc9b31494_48 (e : Evidence) :
    review check_29ddc9b31494_48 e = .matched ↔ confirmed check_29ddc9b31494_48 e :=
  matched_iff check_29ddc9b31494_48 e
example : tests check_29ddc9b31494_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第四十五条（节选）　建设单位新建、改建、扩建城镇居住小区未按照规划配套建设学前教育设施或者建成后改变用途的，由所在地县级人民政府责令其补缴学前教育设施建设费用，
明示承办与办理环节
-/
def check_f8a63c1ff232_45 : Rule :=
  ⟨"建设单位新建、改建、扩建城镇居住小区未按照规划配套建设学前教育设施或者建成后改变用途的，", false, .government, "所在地县级人民政府", .order, "责令其补缴学前教育设施建设费用"⟩
theorem rule_f8a63c1ff232_45 (e : Evidence) :
    review check_f8a63c1ff232_45 e = .matched ↔ confirmed check_f8a63c1ff232_45 e :=
  matched_iff check_f8a63c1ff232_45 e
example : tests check_f8a63c1ff232_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三十五条（节选）　代表工作委员会负责拟订年度代表工作计划草案稿，征求有关方面意见后，形成代表工作计划草案，由主任会议通过，
明示承办与办理环节
-/
def check_45c62a798ac7_35 : Rule :=
  ⟨"代表工作委员会负责拟订年度代表工作计划草案稿，征求有关方面意见后，形成代表工作计划草案，", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_45c62a798ac7_35 (e : Evidence) :
    review check_45c62a798ac7_35 e = .matched ↔ confirmed check_45c62a798ac7_35 e :=
  matched_iff check_45c62a798ac7_35 e
example : tests check_45c62a798ac7_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十四条（节选）　用人单位工会委员会的专职工作人员的工资、奖励、补贴，由所在单位支付。
明示承办与办理环节
-/
def check_422f3b11db0d_24 : Rule :=
  ⟨"用人单位工会委员会的专职工作人员的工资、奖励、补贴，", false, .unit, "所在单位", .response, "支付"⟩
theorem rule_422f3b11db0d_24 (e : Evidence) :
    review check_422f3b11db0d_24 e = .matched ↔ confirmed check_422f3b11db0d_24 e :=
  matched_iff check_422f3b11db0d_24 e
example : tests check_422f3b11db0d_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十四条（节选）　依照《实施条例》规定应当建立档案和设立标志的，由所在县的水行政主管部门负责。
明示承办与办理环节
-/
def check_0ce113956418_24 : Rule :=
  ⟨"依照《实施条例》规定应当建立档案和设立标志的，", false, .department, "所在县的水行政主管部门", .operation, "负责"⟩
theorem rule_0ce113956418_24 (e : Evidence) :
    review check_0ce113956418_24 e = .matched ↔ confirmed check_0ce113956418_24 e :=
  matched_iff check_0ce113956418_24 e
example : tests check_0ce113956418_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十七条（节选）　设立广播电视节目制作经营单位，经当地广播电视行政主管部门审核同意后，逐级上报，由省广播电视行政主管部门批准。
明示承办与办理环节
-/
def check_729dd2e81900_17 : Rule :=
  ⟨"设立广播电视节目制作经营单位，经当地广播电视行政主管部门审核同意后，逐级上报，", false, .department, "省广播电视行政主管部门", .approval, "批准"⟩
theorem rule_729dd2e81900_17 (e : Evidence) :
    review check_729dd2e81900_17 e = .matched ↔ confirmed check_729dd2e81900_17 e :=
  matched_iff check_729dd2e81900_17 e
example : tests check_729dd2e81900_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第九条（节选）　房屋建筑工程和市政工程的初步设计概算由建设行政主管部门审批，
明示承办与办理环节
-/
def check_1822cd00a144_9 : Rule :=
  ⟨"房屋建筑工程和市政工程的初步设计概算", false, .department, "建设行政主管部门", .approval, "审批"⟩
theorem rule_1822cd00a144_9 (e : Evidence) :
    review check_1822cd00a144_9 e = .matched ↔ confirmed check_1822cd00a144_9 e :=
  matched_iff check_1822cd00a144_9 e
example : tests check_1822cd00a144_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二十六条（节选）　违反本条例第二十条规定，擅自收取费用的，由同级价格行政主管部门责令将擅自收取的费用退还当事人，
明示承办与办理环节
-/
def check_1822cd00a144_26 : Rule :=
  ⟨"违反本条例第二十条规定，擅自收取费用的，", false, .department, "同级价格行政主管部门", .order, "责令将擅自收取的费用退还当事人"⟩
theorem rule_1822cd00a144_26 (e : Evidence) :
    review check_1822cd00a144_26 e = .matched ↔ confirmed check_1822cd00a144_26 e :=
  matched_iff check_1822cd00a144_26 e
example : tests check_1822cd00a144_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第七十三条（节选）　抚仙湖沿湖面山的具体范围由玉溪市人民政府划定并公布。
明示承办与办理环节
-/
def check_825220ef7a38_73 : Rule :=
  ⟨"抚仙湖沿湖面山的具体范围", false, .government, "玉溪市人民政府", .decision, "划定并公布"⟩
theorem rule_825220ef7a38_73 (e : Evidence) :
    review check_825220ef7a38_73 e = .matched ↔ confirmed check_825220ef7a38_73 e :=
  matched_iff check_825220ef7a38_73 e
example : tests check_825220ef7a38_73 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第九条（节选）　国家所有和集体所有的林地，以及公民、法人和其他组织依法享有使用权的林地，由县级以上人民政府登记造册，
明示承办与办理环节
-/
def check_728fa0ad8392_9 : Rule :=
  ⟨"国家所有和集体所有的林地，以及公民、法人和其他组织依法享有使用权的林地，", false, .government, "县级以上人民政府", .operation, "登记造册"⟩
theorem rule_728fa0ad8392_9 (e : Evidence) :
    review check_728fa0ad8392_9 e = .matched ↔ confirmed check_728fa0ad8392_9 e :=
  matched_iff check_728fa0ad8392_9 e
example : tests check_728fa0ad8392_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十四条（节选）　经省林木品种审定委员会审（认）定通过的林木良种，由省人民政府林业主管部门公告，
明示承办与办理环节
-/
def check_b940776861cd_14 : Rule :=
  ⟨"经省林木品种审定委员会审（认）定通过的林木良种，", false, .department, "省人民政府林业主管部门", .publication, "公告"⟩
theorem rule_b940776861cd_14 (e : Evidence) :
    review check_b940776861cd_14 e = .matched ↔ confirmed check_b940776861cd_14 e :=
  matched_iff check_b940776861cd_14 e
example : tests check_b940776861cd_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第三十九条（节选）　本条例规定的行政处罚，由县级以上人民政府水行政主管部门实施；
明示承办与办理环节
-/
def check_abd02babb14d_39 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "县级以上人民政府水行政主管部门", .operation, "实施"⟩
theorem rule_abd02babb14d_39 (e : Evidence) :
    review check_abd02babb14d_39 e = .matched ↔ confirmed check_abd02babb14d_39 e :=
  matched_iff check_abd02babb14d_39 e
example : tests check_abd02babb14d_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第十三条（节选）　其他水文情报预报由县级以上水文机构发布。
明示承办与办理环节
-/
def check_233b9ca539c8_13 : Rule :=
  ⟨"其他水文情报预报", false, .agency, "县级以上水文机构", .publication, "发布"⟩
theorem rule_233b9ca539c8_13 (e : Evidence) :
    review check_233b9ca539c8_13 e = .matched ↔ confirmed check_233b9ca539c8_13 e :=
  matched_iff check_233b9ca539c8_13 e
example : tests check_233b9ca539c8_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第二十一条（节选）　建设单位编制的国家基本水文测站功能恢复方案，应当由省水文机构组织专家论证。
明示承办与办理环节
-/
def check_233b9ca539c8_21 : Rule :=
  ⟨"建设单位编制的国家基本水文测站功能恢复方案，应当", false, .agency, "省水文机构", .operation, "组织专家论证"⟩
theorem rule_233b9ca539c8_21 (e : Evidence) :
    review check_233b9ca539c8_21 e = .matched ↔ confirmed check_233b9ca539c8_21 e :=
  matched_iff check_233b9ca539c8_21 e
example : tests check_233b9ca539c8_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第四条（节选）　本条例由各级人民政府组织实施。
明示承办与办理环节
-/
def check_213c6e873c81_4 : Rule :=
  ⟨"本条例", false, .government, "各级人民政府", .operation, "组织实施"⟩
theorem rule_213c6e873c81_4 (e : Evidence) :
    review check_213c6e873c81_4 e = .matched ↔ confirmed check_213c6e873c81_4 e :=
  matched_iff check_213c6e873c81_4 e
example : tests check_213c6e873c81_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十八条（节选）　入湖河道的具体管理范围由昆明市水行政主管部门划定并向社会公布。
明示承办与办理环节
-/
def check_d6c95ee6fdca_28 : Rule :=
  ⟨"入湖河道的具体管理范围", false, .department, "昆明市水行政主管部门", .decision, "划定并向社会公布"⟩
theorem rule_d6c95ee6fdca_28 (e : Evidence) :
    review check_d6c95ee6fdca_28 e = .matched ↔ confirmed check_d6c95ee6fdca_28 e :=
  matched_iff check_d6c95ee6fdca_28 e
example : tests check_d6c95ee6fdca_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第八十五条（节选）　滇池最内层面山、最外层面山区域的具体范围由昆明市人民政府划定并公布。
明示承办与办理环节
-/
def check_d6c95ee6fdca_85 : Rule :=
  ⟨"滇池最内层面山、最外层面山区域的具体范围", false, .government, "昆明市人民政府", .decision, "划定并公布"⟩
theorem rule_d6c95ee6fdca_85 (e : Evidence) :
    review check_d6c95ee6fdca_85 e = .matched ↔ confirmed check_d6c95ee6fdca_85 e :=
  matched_iff check_d6c95ee6fdca_85 e
example : tests check_d6c95ee6fdca_85 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第三十四条（节选）　在电力设施保护区内非法搭建建筑物、构筑物及其他设施，危及电力设施安全的，由当地人民政府予以公告，
明示承办与办理环节
-/
def check_b5cedd6ce132_34 : Rule :=
  ⟨"在电力设施保护区内非法搭建建筑物、构筑物及其他设施，危及电力设施安全的，", false, .government, "当地人民政府", .publication, "予以公告"⟩
theorem rule_b5cedd6ce132_34 (e : Evidence) :
    review check_b5cedd6ce132_34 e = .matched ↔ confirmed check_b5cedd6ce132_34 e :=
  matched_iff check_b5cedd6ce132_34 e
example : tests check_b5cedd6ce132_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第四十二条（节选）　本条例第三十六条、第三十七条第一款、第三十八条、第三十九条、第四十条规定的行政处罚由违法行为发生地的县级人民政府地质矿产行政主管部门决定；
明示承办与办理环节
-/
def check_6f9021159113_42 : Rule :=
  ⟨"本条例第三十六条、第三十七条第一款、第三十八条、第三十九条、第四十条规定的行政处罚", false, .department, "违法行为发生地的县级人民政府地质矿产行政主管部门", .decision, "决定"⟩
theorem rule_6f9021159113_42 (e : Evidence) :
    review check_6f9021159113_42 e = .matched ↔ confirmed check_6f9021159113_42 e :=
  matched_iff check_6f9021159113_42 e
example : tests check_6f9021159113_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第十条（节选）　新造林地和未核发林权证书的成林地，由县级以上人民政府登记造册，
明示承办与办理环节
-/
def check_7b28f62dd237_10 : Rule :=
  ⟨"新造林地和未核发林权证书的成林地，", false, .government, "县级以上人民政府", .operation, "登记造册"⟩
theorem rule_7b28f62dd237_10 (e : Evidence) :
    review check_7b28f62dd237_10 e = .matched ↔ confirmed check_7b28f62dd237_10 e :=
  matched_iff check_7b28f62dd237_10 e
example : tests check_7b28f62dd237_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第四十条（节选）　违反本条例第十条第一款的规定，由登记管理机关责令限期改正；
明示承办与办理环节
-/
def check_a92ef30ec1ab_40 : Rule :=
  ⟨"违反本条例第十条第一款的规定，", false, .body, "登记管理机关", .order, "责令限期改正"⟩
theorem rule_a92ef30ec1ab_40 (e : Evidence) :
    review check_a92ef30ec1ab_40 e = .matched ↔ confirmed check_a92ef30ec1ab_40 e :=
  matched_iff check_a92ef30ec1ab_40 e
example : tests check_a92ef30ec1ab_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第十七条（节选）　执行本条例的各种行政执法监督专用文书样式由省人民政府的法制工作机构统一制定。
明示承办与办理环节
-/
def check_c082dad216e7_17 : Rule :=
  ⟨"执行本条例的各种行政执法监督专用文书样式", false, .agency, "省人民政府的法制工作机构", .drafting, "统一制定"⟩
theorem rule_c082dad216e7_17 (e : Evidence) :
    review check_c082dad216e7_17 e = .matched ↔ confirmed check_c082dad216e7_17 e :=
  matched_iff check_c082dad216e7_17 e
example : tests check_c082dad216e7_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第二条（节选）　本条例所称赤水河流域，是指云南省昭通市镇雄县、威信县行政区域内赤水河干流及其支流形成的集水区域，具体范围由省人民政府组织划定并向社会公布。
明示承办与办理环节
-/
def check_b8ffb56a6d1d_2 : Rule :=
  ⟨"本条例所称赤水河流域，是指云南省昭通市镇雄县、威信县行政区域内赤水河干流及其支流形成的集水区域，具体范围", false, .government, "省人民政府", .operation, "组织划定并向社会公布"⟩
theorem rule_b8ffb56a6d1d_2 (e : Evidence) :
    review check_b8ffb56a6d1d_2 e = .matched ↔ confirmed check_b8ffb56a6d1d_2 e :=
  matched_iff check_b8ffb56a6d1d_2 e
example : tests check_b8ffb56a6d1d_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十七条（节选）　违反本条例第十二条规定，危害堤防安全和妨碍河道行洪活动的，由县级以上人民政府水行政主管部门责令停止违法行为、限期恢复原状，
明示承办与办理环节
-/
def check_2ad8874db37a_27 : Rule :=
  ⟨"违反本条例第十二条规定，危害堤防安全和妨碍河道行洪活动的，", false, .department, "县级以上人民政府水行政主管部门", .order, "责令停止违法行为、限期恢复原状"⟩
theorem rule_2ad8874db37a_27 (e : Evidence) :
    review check_2ad8874db37a_27 e = .matched ↔ confirmed check_2ad8874db37a_27 e :=
  matched_iff check_2ad8874db37a_27 e
example : tests check_2ad8874db37a_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第十二条（节选）　防震减灾规划由审批的人民政府负责向社会公布，
明示承办与办理环节
-/
def check_d4cbab675a47_12 : Rule :=
  ⟨"防震减灾规划", false, .government, "审批的人民政府", .publication, "负责向社会公布"⟩
theorem rule_d4cbab675a47_12 (e : Evidence) :
    review check_d4cbab675a47_12 e = .matched ↔ confirmed check_d4cbab675a47_12 e :=
  matched_iff check_d4cbab675a47_12 e
example : tests check_d4cbab675a47_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第四十四条（节选）　境内合作或者依托机构违反本条例第十四条规定，由县级以上人民政府文化行政主管部门责令改正，
明示承办与办理环节
-/
def check_f5ea3bef7e3b_44 : Rule :=
  ⟨"境内合作或者依托机构违反本条例第十四条规定，", false, .department, "县级以上人民政府文化行政主管部门", .order, "责令改正"⟩
theorem rule_f5ea3bef7e3b_44 (e : Evidence) :
    review check_f5ea3bef7e3b_44 e = .matched ↔ confirmed check_f5ea3bef7e3b_44 e :=
  matched_iff check_f5ea3bef7e3b_44 e
example : tests check_f5ea3bef7e3b_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十二条（节选）　已批准设立的省级风景名胜区，县级以上人民政府提出撤销申请的，由省风景名胜区主管部门组织调查、论证和评价，
明示承办与办理环节
-/
def check_4527826d65d0_12 : Rule :=
  ⟨"已批准设立的省级风景名胜区，县级以上人民政府提出撤销申请的，", false, .department, "省风景名胜区主管部门", .operation, "组织调查、论证和评价"⟩
theorem rule_4527826d65d0_12 (e : Evidence) :
    review check_4527826d65d0_12 e = .matched ↔ confirmed check_4527826d65d0_12 e :=
  matched_iff check_4527826d65d0_12 e
example : tests check_4527826d65d0_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
