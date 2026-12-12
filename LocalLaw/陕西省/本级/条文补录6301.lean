import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第二十六条（节选）　会展所在地管理专利工作的部门应当按照有关规定派员进驻展会现场开展专利监管，
明示办理依据核对
-/
def check_f7f5119d8a14_26 : Rule :=
  ⟨"会展所在地管理专利工作的部门应当", false, "按照有关规定", "派员进驻展会现场开展专利监管", .rules, false⟩
theorem rule_f7f5119d8a14_26 (e : Evidence) :
    review check_f7f5119d8a14_26 e = .met ↔ observed check_f7f5119d8a14_26 e :=
  met_iff check_f7f5119d8a14_26 e
example : tests check_f7f5119d8a14_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第十六条（节选）　常务委员会组成人员应当依照规定积极参加选举单位组织的有关活动，
明示办理依据核对
-/
def check_91fc532e592d_16 : Rule :=
  ⟨"常务委员会组成人员应当", false, "依照规定", "积极参加选举单位组织的有关活动", .rules, false⟩
theorem rule_91fc532e592d_16 (e : Evidence) :
    review check_91fc532e592d_16 e = .met ↔ observed check_91fc532e592d_16 e :=
  met_iff check_91fc532e592d_16 e
example : tests check_91fc532e592d_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第二十一条（节选）　农产品成本调查户，应当按照规定向县级价格主管部门提供农产品成本调查数据和相关信息。
明示办理依据核对
-/
def check_1a4f310e09fc_21 : Rule :=
  ⟨"农产品成本调查户，应当", false, "按照规定", "向县级价格主管部门提供农产品成本调查数据和相关信息", .rules, false⟩
theorem rule_1a4f310e09fc_21 (e : Evidence) :
    review check_1a4f310e09fc_21 e = .met ↔ observed check_1a4f310e09fc_21 e :=
  met_iff check_1a4f310e09fc_21 e
example : tests check_1a4f310e09fc_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第五十四条（节选）　在经营性健身活动场所从事体育健身指导服务的人员，应当按规定取得职业资格证书。
明示办理依据核对
-/
def check_754ec10b081f_54 : Rule :=
  ⟨"在经营性健身活动场所从事体育健身指导服务的人员，应当", false, "按规定", "取得职业资格证书", .rules, false⟩
theorem rule_754ec10b081f_54 (e : Evidence) :
    review check_754ec10b081f_54 e = .met ↔ observed check_754ec10b081f_54 e :=
  met_iff check_754ec10b081f_54 e
example : tests check_754ec10b081f_54 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第二十五条（节选）　就业困难人员、符合条件的高校毕业生等创办小型微型企业，可以按照规定向创业所在地人力资源和社会保障部门申请一次性创业补贴。
可选办理依据核对
-/
def check_4bdb5d66fb2b_25 : Rule :=
  ⟨"就业困难人员、符合条件的高校毕业生等创办小型微型企业，可以", true, "按照规定", "向创业所在地人力资源和社会保障部门申请一次性创业补贴", .rules, false⟩
theorem rule_4bdb5d66fb2b_25 (e : Evidence) :
    review check_4bdb5d66fb2b_25 e = .met ↔ observed check_4bdb5d66fb2b_25 e :=
  met_iff check_4bdb5d66fb2b_25 e
example : tests check_4bdb5d66fb2b_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第二十六条（节选）　符合条件的创业者和小型微型企业借款人，可以按照规定向县（市、区）人力资源和社会保障部门申请一定额度的创业担保贷款。
可选办理依据核对
-/
def check_4bdb5d66fb2b_26 : Rule :=
  ⟨"符合条件的创业者和小型微型企业借款人，可以", true, "按照规定", "向县（市、区）人力资源和社会保障部门申请一定额度的创业担保贷款", .rules, false⟩
theorem rule_4bdb5d66fb2b_26 (e : Evidence) :
    review check_4bdb5d66fb2b_26 e = .met ↔ observed check_4bdb5d66fb2b_26 e :=
  met_iff check_4bdb5d66fb2b_26 e
example : tests check_4bdb5d66fb2b_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六十五条（节选）　专门委员会、常务委员会办事机构、工作机构收到人大代表、机关、社会团体、企业事业组织和公民对常务委员会监督工作的意见和建议，应当按照职责分工研究处理，
明示办理依据核对
-/
def check_221747cf4789_65 : Rule :=
  ⟨"专门委员会、常务委员会办事机构、工作机构收到人大代表、机关、社会团体、企业事业组织和公民对常务委员会监督工作的意见和建议，应当", false, "按照职责分工", "研究处理", .division, false⟩
theorem rule_221747cf4789_65 (e : Evidence) :
    review check_221747cf4789_65 e = .met ↔ observed check_221747cf4789_65 e :=
  met_iff check_221747cf4789_65 e
example : tests check_221747cf4789_65 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第三十一条（节选）　县级以上人民政府社会福利彩票本级留成的公益金，应当按照有关规定用于支持发展养老服务业。
明示办理依据核对
-/
def check_d8db80da7842_31 : Rule :=
  ⟨"县级以上人民政府社会福利彩票本级留成的公益金，应当", false, "按照有关规定", "用于支持发展养老服务业", .rules, false⟩
theorem rule_d8db80da7842_31 (e : Evidence) :
    review check_d8db80da7842_31 e = .met ↔ observed check_d8db80da7842_31 e :=
  met_iff check_d8db80da7842_31 e
example : tests check_d8db80da7842_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四十六条（节选）　县级以上林业、自然资源、水利、住房城乡建设、生态环境、农业农村等主管部门应当按照职责分工依法履行监督检查职责，
明示办理依据核对
-/
def check_ec8e9484c4d5_46 : Rule :=
  ⟨"县级以上林业、自然资源、水利、住房城乡建设、生态环境、农业农村等主管部门应当", false, "按照职责分工", "依法履行监督检查职责", .division, false⟩
theorem rule_ec8e9484c4d5_46 (e : Evidence) :
    review check_ec8e9484c4d5_46 e = .met ↔ observed check_ec8e9484c4d5_46 e :=
  met_iff check_ec8e9484c4d5_46 e
example : tests check_ec8e9484c4d5_46 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第五十二条（节选）　邮政企业、快递企业应当按规定向省邮政管理部门上报相关统计报表和报告。
明示办理依据核对
-/
def check_1dd78c77459d_52 : Rule :=
  ⟨"邮政企业、快递企业应当", false, "按规定", "向省邮政管理部门上报相关统计报表和报告", .rules, false⟩
theorem rule_1dd78c77459d_52 (e : Evidence) :
    review check_1dd78c77459d_52 e = .met ↔ observed check_1dd78c77459d_52 e :=
  met_iff check_1dd78c77459d_52 e
example : tests check_1dd78c77459d_52 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
