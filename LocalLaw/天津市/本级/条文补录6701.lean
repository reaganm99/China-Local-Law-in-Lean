import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十一条（节选）　注册在自贸试验区内的银行机构，对于境外机构按照规定能够开展即期结售汇交易的业务，可以办理人民币与外汇衍生产品交易，
同一记录可选事项核对
-/
def check_fa197034e485_41 : Rule :=
  ⟨"注册在自贸试验区内的银行机构，对于境外机构按照规定能够开展即期结售汇交易的业务，可以", true, .actProcess, "人民币与外汇衍生产品交易"⟩
theorem rule_fa197034e485_41 (e : Evidence) :
    review check_fa197034e485_41 e = .matched ↔ backed check_fa197034e485_41 e :=
  matched_iff check_fa197034e485_41 e
example : tests check_fa197034e485_41 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三十四条（节选）　申请国有建设用地使用权及房屋所有权不动产转移登记的，应当提交本条例第十二条规定的材料，
同一记录办理事项核对
-/
def check_33d26e8efb13_34 : Rule :=
  ⟨"申请国有建设用地使用权及房屋所有权不动产转移登记的，应当", false, .actSubmit, "本条例第十二条规定的材料"⟩
theorem rule_33d26e8efb13_34 (e : Evidence) :
    review check_33d26e8efb13_34 e = .matched ↔ backed check_33d26e8efb13_34 e :=
  matched_iff check_33d26e8efb13_34 e
example : tests check_33d26e8efb13_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三十五条（节选）　申请国有建设用地使用权及房屋所有权不动产变更登记的，应当提交本条例第十二条规定的材料，
同一记录办理事项核对
-/
def check_33d26e8efb13_35 : Rule :=
  ⟨"申请国有建设用地使用权及房屋所有权不动产变更登记的，应当", false, .actSubmit, "本条例第十二条规定的材料"⟩
theorem rule_33d26e8efb13_35 (e : Evidence) :
    review check_33d26e8efb13_35 e = .matched ↔ backed check_33d26e8efb13_35 e :=
  matched_iff check_33d26e8efb13_35 e
example : tests check_33d26e8efb13_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三十八条（节选）　申请集体建设用地使用权及建筑物、构筑物所有权不动产首次登记的，应当提交本条例第十二条规定的材料，
同一记录办理事项核对
-/
def check_33d26e8efb13_38 : Rule :=
  ⟨"申请集体建设用地使用权及建筑物、构筑物所有权不动产首次登记的，应当", false, .actSubmit, "本条例第十二条规定的材料"⟩
theorem rule_33d26e8efb13_38 (e : Evidence) :
    review check_33d26e8efb13_38 e = .matched ↔ backed check_33d26e8efb13_38 e :=
  matched_iff check_33d26e8efb13_38 e
example : tests check_33d26e8efb13_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四十八条（节选）　申请海域使用权不动产转移登记的，应当提交本条例第十二条规定的材料，
同一记录办理事项核对
-/
def check_33d26e8efb13_48 : Rule :=
  ⟨"申请海域使用权不动产转移登记的，应当", false, .actSubmit, "本条例第十二条规定的材料"⟩
theorem rule_33d26e8efb13_48 (e : Evidence) :
    review check_33d26e8efb13_48 e = .matched ↔ backed check_33d26e8efb13_48 e :=
  matched_iff check_33d26e8efb13_48 e
example : tests check_33d26e8efb13_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十二条（节选）　人才培养开发应当遵循人才成长规律，
同一记录办理事项核对
-/
def check_78f151ec4977_12 : Rule :=
  ⟨"人才培养开发应当", false, .actFollow, "人才成长规律"⟩
theorem rule_78f151ec4977_12 (e : Evidence) :
    review check_78f151ec4977_12 e = .matched ↔ backed check_78f151ec4977_12 e :=
  matched_iff check_78f151ec4977_12 e
example : tests check_78f151ec4977_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十一条（节选）　经三次答复后，代表仍不满意的，代表工作机构可以召开会议，
同一记录可选事项核对
-/
def check_6d1388a5ca37_31 : Rule :=
  ⟨"经三次答复后，代表仍不满意的，代表工作机构可以", true, .actConvene, "会议"⟩
theorem rule_6d1388a5ca37_31 (e : Evidence) :
    review check_6d1388a5ca37_31 e = .matched ↔ backed check_6d1388a5ca37_31 e :=
  matched_iff check_6d1388a5ca37_31 e
example : tests check_6d1388a5ca37_31 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第十四条（节选）　执法检查组应当召开全体会议，
同一记录办理事项核对
-/
def check_9b878f7b56ad_14 : Rule :=
  ⟨"执法检查组应当", false, .actConvene, "全体会议"⟩
theorem rule_9b878f7b56ad_14 (e : Evidence) :
    review check_9b878f7b56ad_14 e = .matched ↔ backed check_9b878f7b56ad_14 e :=
  matched_iff check_9b878f7b56ad_14 e
example : tests check_9b878f7b56ad_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第十五条（节选）　执法检查组应当开展集中培训，
同一记录办理事项核对
-/
def check_9b878f7b56ad_15 : Rule :=
  ⟨"执法检查组应当", false, .actCarryOut, "集中培训"⟩
theorem rule_9b878f7b56ad_15 (e : Evidence) :
    review check_9b878f7b56ad_15 e = .matched ↔ backed check_9b878f7b56ad_15 e :=
  matched_iff check_9b878f7b56ad_15 e
example : tests check_9b878f7b56ad_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二十一条（节选）　法律、法规或者相关法律制度实施主管机关应当配合执法检查工作，
同一记录办理事项核对
-/
def check_9b878f7b56ad_21 : Rule :=
  ⟨"法律、法规或者相关法律制度实施主管机关应当", false, .actAssist, "执法检查工作"⟩
theorem rule_9b878f7b56ad_21 (e : Evidence) :
    review check_9b878f7b56ad_21 e = .matched ↔ backed check_9b878f7b56ad_21 e :=
  matched_iff check_9b878f7b56ad_21 e
example : tests check_9b878f7b56ad_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十条（节选）　列入市人民代表大会会议议程的议案，提案人和有关专门委员会、市人民代表大会常务委员会有关工作机构应当提供有关资料。
同一记录办理事项核对
-/
def check_afc2181346ad_30 : Rule :=
  ⟨"列入市人民代表大会会议议程的议案，提案人和有关专门委员会、市人民代表大会常务委员会有关工作机构应当", false, .actSupply, "有关资料"⟩
theorem rule_afc2181346ad_30 (e : Evidence) :
    review check_afc2181346ad_30 e = .matched ↔ backed check_afc2181346ad_30 e :=
  matched_iff check_afc2181346ad_30 e
example : tests check_afc2181346ad_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二十一条（节选）　用户应当配备多路电源而不配备，
同一记录办理事项核对
-/
def check_1932c9dd51bc_21 : Rule :=
  ⟨"用户应当", false, .actEquip, "多路电源而不配备"⟩
theorem rule_1932c9dd51bc_21 (e : Evidence) :
    review check_1932c9dd51bc_21 e = .matched ↔ backed check_1932c9dd51bc_21 e :=
  matched_iff check_1932c9dd51bc_21 e
example : tests check_1932c9dd51bc_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十六条（节选）　市和区县人民政府及其有关部门应当监督中小企业严格执行环境保护、安全生产、节能降耗等法律法规，
同一记录办理事项核对
-/
def check_fd08311c2ccb_36 : Rule :=
  ⟨"市和区县人民政府及其有关部门应当", false, .actOversee, "中小企业严格执行环境保护、安全生产、节能降耗等法律法规"⟩
theorem rule_fd08311c2ccb_36 (e : Evidence) :
    review check_fd08311c2ccb_36 e = .matched ↔ backed check_fd08311c2ccb_36 e :=
  matched_iff check_fd08311c2ccb_36 e
example : tests check_fd08311c2ccb_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十三条（节选）　残疾人联合会应当开展适合残疾人需求的健身活动，
同一记录办理事项核对
-/
def check_ccea61a72eec_23 : Rule :=
  ⟨"残疾人联合会应当", false, .actCarryOut, "适合残疾人需求的健身活动"⟩
theorem rule_ccea61a72eec_23 (e : Evidence) :
    review check_ccea61a72eec_23 e = .matched ↔ backed check_ccea61a72eec_23 e :=
  matched_iff check_ccea61a72eec_23 e
example : tests check_ccea61a72eec_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十八条（节选）　体育主管部门和有关部门、组织应当落实社会体育指导员制度，
同一记录办理事项核对
-/
def check_ccea61a72eec_38 : Rule :=
  ⟨"体育主管部门和有关部门、组织应当", false, .actImplement, "社会体育指导员制度"⟩
theorem rule_ccea61a72eec_38 (e : Evidence) :
    review check_ccea61a72eec_38 e = .matched ↔ backed check_ccea61a72eec_38 e :=
  matched_iff check_ccea61a72eec_38 e
example : tests check_ccea61a72eec_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第六条（节选）　本市应当落实京津冀协同发展重大国家战略，
同一记录办理事项核对
-/
def check_14204e7dde11_6 : Rule :=
  ⟨"本市应当", false, .actImplement, "京津冀协同发展重大国家战略"⟩
theorem rule_14204e7dde11_6 (e : Evidence) :
    review check_14204e7dde11_6 e = .matched ↔ backed check_14204e7dde11_6 e :=
  matched_iff check_14204e7dde11_6 e
example : tests check_14204e7dde11_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第二十八条（节选）　公路路政管理车辆应当设置统一标志和标志灯。
同一记录办理事项核对
-/
def check_14204e7dde11_28 : Rule :=
  ⟨"公路路政管理车辆应当", false, .actSetUp, "统一标志和标志灯"⟩
theorem rule_14204e7dde11_28 (e : Evidence) :
    review check_14204e7dde11_28 e = .matched ↔ backed check_14204e7dde11_28 e :=
  matched_iff check_14204e7dde11_28 e
example : tests check_14204e7dde11_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第四十二条（节选）　收费公路服务区应当设置停车、临时休息、饮用水供应、公共卫生间等免费使用的公益性服务设施，
同一记录办理事项核对
-/
def check_14204e7dde11_42 : Rule :=
  ⟨"收费公路服务区应当", false, .actSetUp, "停车、临时休息、饮用水供应、公共卫生间等免费使用的公益性服务设施"⟩
theorem rule_14204e7dde11_42 (e : Evidence) :
    review check_14204e7dde11_42 e = .matched ↔ backed check_14204e7dde11_42 e :=
  matched_iff check_14204e7dde11_42 e
example : tests check_14204e7dde11_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十五条（节选）　农民专业合作社应当开展农业标准化生产，
同一记录办理事项核对
-/
def check_d0155772349b_35 : Rule :=
  ⟨"农民专业合作社应当", false, .actCarryOut, "农业标准化生产"⟩
theorem rule_d0155772349b_35 (e : Evidence) :
    review check_d0155772349b_35 e = .matched ↔ backed check_d0155772349b_35 e :=
  matched_iff check_d0155772349b_35 e
example : tests check_d0155772349b_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第六条（节选）　举行立法听证，应当制定听证工作方案。
同一记录办理事项核对
-/
def check_e57897d929e7_6 : Rule :=
  ⟨"举行立法听证，应当", false, .actMake, "听证工作方案"⟩
theorem rule_e57897d929e7_6 (e : Evidence) :
    review check_e57897d929e7_6 e = .matched ↔ backed check_e57897d929e7_6 e :=
  matched_iff check_e57897d929e7_6 e
example : tests check_e57897d929e7_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第二十二条（节选）　街道办事处、乡镇人民政府应当组织协调居民委员会、村民委员会，
同一记录办理事项核对
-/
def check_1be1187dbca8_22 : Rule :=
  ⟨"街道办事处、乡镇人民政府应当", false, .actOrganize, "协调居民委员会、村民委员会"⟩
theorem rule_1be1187dbca8_22 (e : Evidence) :
    review check_1be1187dbca8_22 e = .matched ↔ backed check_1be1187dbca8_22 e :=
  matched_iff check_1be1187dbca8_22 e
example : tests check_1be1187dbca8_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三十四条（节选）　历史文化名城、名镇、名村、街区、历史地段等遭受灾害造成重大损失、发生或者可能发生危及安全的突发事件时，区人民政府应当组织有关部门及时采取应急措施，
同一记录办理事项核对
-/
def check_cb0a147a2168_34 : Rule :=
  ⟨"历史文化名城、名镇、名村、街区、历史地段等遭受灾害造成重大损失、发生或者可能发生危及安全的突发事件时，区人民政府应当", false, .actOrganize, "有关部门及时采取应急措施"⟩
theorem rule_cb0a147a2168_34 (e : Evidence) :
    review check_cb0a147a2168_34 e = .matched ↔ backed check_cb0a147a2168_34 e :=
  matched_iff check_cb0a147a2168_34 e
example : tests check_cb0a147a2168_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第三十四条（节选）　市和区应当设立历史风貌建筑保护专项资金，
同一记录办理事项核对
-/
def check_69180cb24895_34 : Rule :=
  ⟨"市和区应当", false, .actCreate, "历史风貌建筑保护专项资金"⟩
theorem rule_69180cb24895_34 (e : Evidence) :
    review check_69180cb24895_34 e = .matched ↔ backed check_69180cb24895_34 e :=
  matched_iff check_69180cb24895_34 e
example : tests check_69180cb24895_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第三条（节选）　商品房交易应当遵循自愿公平、等价有偿、诚实信用的原则。
同一记录办理事项核对
-/
def check_9e9379235293_3 : Rule :=
  ⟨"商品房交易应当", false, .actFollow, "自愿公平、等价有偿、诚实信用的原则"⟩
theorem rule_9e9379235293_3 (e : Evidence) :
    review check_9e9379235293_3 e = .matched ↔ backed check_9e9379235293_3 e :=
  matched_iff check_9e9379235293_3 e
example : tests check_9e9379235293_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第十二条（节选）　土地所有人或者使用人应当提供有关资料，
同一记录办理事项核对
-/
def check_a4b35057b5bb_12 : Rule :=
  ⟨"土地所有人或者使用人应当", false, .actSupply, "有关资料"⟩
theorem rule_a4b35057b5bb_12 (e : Evidence) :
    review check_a4b35057b5bb_12 e = .matched ↔ backed check_a4b35057b5bb_12 e :=
  matched_iff check_a4b35057b5bb_12 e
example : tests check_a4b35057b5bb_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十九条（节选）　土壤污染责任人无法认定的，土地使用权人应当实施土壤污染风险管控和修复。
同一记录办理事项核对
-/
def check_3edf90c2581f_29 : Rule :=
  ⟨"土壤污染责任人无法认定的，土地使用权人应当", false, .actApply, "土壤污染风险管控和修复"⟩
theorem rule_3edf90c2581f_29 (e : Evidence) :
    review check_3edf90c2581f_29 e = .matched ↔ backed check_3edf90c2581f_29 e :=
  matched_iff check_3edf90c2581f_29 e
example : tests check_3edf90c2581f_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十七条（节选）　常务委员会会议审议地方性法规案，应当安排合理的时间，
同一记录办理事项核对
-/
def check_2f5eb3d9452c_27 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "合理的时间"⟩
theorem rule_2f5eb3d9452c_27 (e : Evidence) :
    review check_2f5eb3d9452c_27 e = .matched ↔ backed check_2f5eb3d9452c_27 e :=
  matched_iff check_2f5eb3d9452c_27 e
example : tests check_2f5eb3d9452c_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五十三条（节选）　石油、化工及其他生产和使用挥发性有机溶剂的企业，应当采取泄漏检测与修复技术，
同一记录办理事项核对
-/
def check_9a0d228dba15_53 : Rule :=
  ⟨"石油、化工及其他生产和使用挥发性有机溶剂的企业，应当", false, .actTake, "泄漏检测与修复技术"⟩
theorem rule_9a0d228dba15_53 (e : Evidence) :
    review check_9a0d228dba15_53 e = .matched ↔ backed check_9a0d228dba15_53 e :=
  matched_iff check_9a0d228dba15_53 e
example : tests check_9a0d228dba15_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第八条（节选）　制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_a245b9d067f2_8 : Rule :=
  ⟨"制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_a245b9d067f2_8 (e : Evidence) :
    review check_a245b9d067f2_8 e = .matched ↔ backed check_a245b9d067f2_8 e :=
  matched_iff check_a245b9d067f2_8 e
example : tests check_a245b9d067f2_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第十条（节选）　报刊、广播、电视、网络媒体等应当开展男女平等、保障妇女合法权益的公益宣传和舆论监督。
同一记录办理事项核对
-/
def check_a245b9d067f2_10 : Rule :=
  ⟨"报刊、广播、电视、网络媒体等应当", false, .actCarryOut, "男女平等、保障妇女合法权益的公益宣传和舆论监督"⟩
theorem rule_a245b9d067f2_10 (e : Evidence) :
    review check_a245b9d067f2_10 e = .matched ↔ backed check_a245b9d067f2_10 e :=
  matched_iff check_a245b9d067f2_10 e
example : tests check_a245b9d067f2_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第二十一条（节选）　学龄前儿童的父母或者其他监护人，应当配合幼儿园做好儿童的保育和教育工作。
同一记录办理事项核对
-/
def check_14e681cbdce0_21 : Rule :=
  ⟨"学龄前儿童的父母或者其他监护人，应当", false, .actAssist, "幼儿园做好儿童的保育和教育工作"⟩
theorem rule_14e681cbdce0_21 (e : Evidence) :
    review check_14e681cbdce0_21 e = .matched ↔ backed check_14e681cbdce0_21 e :=
  matched_iff check_14e681cbdce0_21 e
example : tests check_14e681cbdce0_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三条（节选）　学校安全工作应当遵循以人为本、预防为主、各负其责、社会参与的原则。
同一记录办理事项核对
-/
def check_3812ede41d41_3 : Rule :=
  ⟨"学校安全工作应当", false, .actFollow, "以人为本、预防为主、各负其责、社会参与的原则"⟩
theorem rule_3812ede41d41_3 (e : Evidence) :
    review check_3812ede41d41_3 e = .matched ↔ backed check_3812ede41d41_3 e :=
  matched_iff check_3812ede41d41_3 e
example : tests check_3812ede41d41_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十一条（节选）　学生的监护人可以监督学校安全管理工作，
同一记录可选事项核对
-/
def check_3812ede41d41_41 : Rule :=
  ⟨"学生的监护人可以", true, .actOversee, "学校安全管理工作"⟩
theorem rule_3812ede41d41_41 (e : Evidence) :
    review check_3812ede41d41_41 e = .matched ↔ backed check_3812ede41d41_41 e :=
  matched_iff check_3812ede41d41_41 e
example : tests check_3812ede41d41_41 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第十三条（节选）　生产经营单位制定或者修改安全生产规章制度，应当听取工会的意见。
同一记录办理事项核对
-/
def check_7628bfb9f148_13 : Rule :=
  ⟨"生产经营单位制定或者修改安全生产规章制度，应当", false, .actHear, "工会的意见"⟩
theorem rule_7628bfb9f148_13 (e : Evidence) :
    review check_7628bfb9f148_13 e = .matched ↔ backed check_7628bfb9f148_13 e :=
  matched_iff check_7628bfb9f148_13 e
example : tests check_7628bfb9f148_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第四十三条（节选）　负有安全生产监督管理职责的部门应当完善安全生产执法体系，
同一记录办理事项核对
-/
def check_7628bfb9f148_43 : Rule :=
  ⟨"负有安全生产监督管理职责的部门应当", false, .actImprove, "安全生产执法体系"⟩
theorem rule_7628bfb9f148_43 (e : Evidence) :
    review check_7628bfb9f148_43 e = .matched ↔ backed check_7628bfb9f148_43 e :=
  matched_iff check_7628bfb9f148_43 e
example : tests check_7628bfb9f148_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第五十六条（节选）　乡镇人民政府、街道办事处，以及开发区、工业园区、港区、风景区等应当制定相应的生产安全事故应急救援预案，
同一记录办理事项核对
-/
def check_7628bfb9f148_56 : Rule :=
  ⟨"乡镇人民政府、街道办事处，以及开发区、工业园区、港区、风景区等应当", false, .actMake, "相应的生产安全事故应急救援预案"⟩
theorem rule_7628bfb9f148_56 (e : Evidence) :
    review check_7628bfb9f148_56 e = .matched ↔ backed check_7628bfb9f148_56 e :=
  matched_iff check_7628bfb9f148_56 e
example : tests check_7628bfb9f148_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十一条（节选）　教师应当遵守教师职业道德规范，
同一记录办理事项核对
-/
def check_a5d0d9d206bc_31 : Rule :=
  ⟨"教师应当", false, .actObserve, "教师职业道德规范"⟩
theorem rule_a5d0d9d206bc_31 (e : Evidence) :
    review check_a5d0d9d206bc_31 e = .matched ↔ backed check_a5d0d9d206bc_31 e :=
  matched_iff check_a5d0d9d206bc_31 e
example : tests check_a5d0d9d206bc_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第九条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_05ecc0f8c64e_9 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_05ecc0f8c64e_9 (e : Evidence) :
    review check_05ecc0f8c64e_9 e = .matched ↔ backed check_05ecc0f8c64e_9 e :=
  matched_iff check_05ecc0f8c64e_9 e
example : tests check_05ecc0f8c64e_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第三条（节选）　经营者在市场交易中，应当遵循自愿、平等、公平、诚实信用的原则和公认的商业道德，
同一记录办理事项核对
-/
def check_c0eb69eaf61a_3 : Rule :=
  ⟨"经营者在市场交易中，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则和公认的商业道德"⟩
theorem rule_c0eb69eaf61a_3 (e : Evidence) :
    review check_c0eb69eaf61a_3 e = .matched ↔ backed check_c0eb69eaf61a_3 e :=
  matched_iff check_c0eb69eaf61a_3 e
example : tests check_c0eb69eaf61a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十一条（节选）　居民委员会成员应当遵守宪法、法律、法规、规章和国家的政策，
同一记录办理事项核对
-/
def check_20c636b1e497_21 : Rule :=
  ⟨"居民委员会成员应当", false, .actObserve, "宪法、法律、法规、规章和国家的政策"⟩
theorem rule_20c636b1e497_21 (e : Evidence) :
    review check_20c636b1e497_21 e = .matched ↔ backed check_20c636b1e497_21 e :=
  matched_iff check_20c636b1e497_21 e
example : tests check_20c636b1e497_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第十二条（节选）　人数较多或者居住分散的村，可以设立村民代表会议，
同一记录可选事项核对
-/
def check_0cb8576f97a7_12 : Rule :=
  ⟨"人数较多或者居住分散的村，可以", true, .actCreate, "村民代表会议"⟩
theorem rule_0cb8576f97a7_12 (e : Evidence) :
    review check_0cb8576f97a7_12 e = .matched ↔ backed check_0cb8576f97a7_12 e :=
  matched_iff check_0cb8576f97a7_12 e
example : tests check_0cb8576f97a7_12 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第二十二条（节选）　人民政府对村民委员会协助政府开展工作应当提供必要的条件；
同一记录办理事项核对
-/
def check_0cb8576f97a7_22 : Rule :=
  ⟨"人民政府对村民委员会协助政府开展工作应当", false, .actSupply, "必要的条件"⟩
theorem rule_0cb8576f97a7_22 (e : Evidence) :
    review check_0cb8576f97a7_22 e = .matched ↔ backed check_0cb8576f97a7_22 e :=
  matched_iff check_0cb8576f97a7_22 e
example : tests check_0cb8576f97a7_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第六条（节选）　从事母婴保健工作的医务工作者，应当遵守医德规范，
同一记录办理事项核对
-/
def check_2f6c88a4c174_6 : Rule :=
  ⟨"从事母婴保健工作的医务工作者，应当", false, .actObserve, "医德规范"⟩
theorem rule_2f6c88a4c174_6 (e : Evidence) :
    review check_2f6c88a4c174_6 e = .matched ↔ backed check_2f6c88a4c174_6 e :=
  matched_iff check_2f6c88a4c174_6 e
example : tests check_2f6c88a4c174_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第七条（节选）　机关、团体、企业事业单位和公民应当履行本办法规定的各项义务。
同一记录办理事项核对
-/
def check_2f6c88a4c174_7 : Rule :=
  ⟨"机关、团体、企业事业单位和公民应当", false, .actFulfill, "本办法规定的各项义务"⟩
theorem rule_2f6c88a4c174_7 (e : Evidence) :
    review check_2f6c88a4c174_7 e = .matched ↔ backed check_2f6c88a4c174_7 e :=
  matched_iff check_2f6c88a4c174_7 e
example : tests check_2f6c88a4c174_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十九条（节选）　各级人民政府和老年人工作机构应当建立敬老、养老和保护老年人合法权益奖励制度，
同一记录办理事项核对
-/
def check_cfb3ec064d78_19 : Rule :=
  ⟨"各级人民政府和老年人工作机构应当", false, .actBuild, "敬老、养老和保护老年人合法权益奖励制度"⟩
theorem rule_cfb3ec064d78_19 (e : Evidence) :
    review check_cfb3ec064d78_19 e = .matched ↔ backed check_cfb3ec064d78_19 e :=
  matched_iff check_cfb3ec064d78_19 e
example : tests check_cfb3ec064d78_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第四条（节选）　公民行使集会、游行、示威的权利，必须遵守宪法、法律和法规，
同一记录办理事项核对
-/
def check_630fae7820ff_4 : Rule :=
  ⟨"公民行使集会、游行、示威的权利，必须", false, .actObserve, "宪法、法律和法规"⟩
theorem rule_630fae7820ff_4 (e : Evidence) :
    review check_630fae7820ff_4 e = .matched ↔ backed check_630fae7820ff_4 e :=
  matched_iff check_630fae7820ff_4 e
example : tests check_630fae7820ff_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第二十六条（节选）　达到一定记录积分的客运出租汽车驾驶员，应当参加交通运输管理部门组织的集中培训。
同一记录办理事项核对
-/
def check_1dfc1a041c05_26 : Rule :=
  ⟨"达到一定记录积分的客运出租汽车驾驶员，应当", false, .actAttend, "交通运输管理部门组织的集中培训"⟩
theorem rule_1dfc1a041c05_26 (e : Evidence) :
    review check_1dfc1a041c05_26 e = .matched ↔ backed check_1dfc1a041c05_26 e :=
  matched_iff check_1dfc1a041c05_26 e
example : tests check_1dfc1a041c05_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十四条（节选）　学校应当落实家访制度，
同一记录办理事项核对
-/
def check_c3fd5a83cc88_34 : Rule :=
  ⟨"学校应当", false, .actImplement, "家访制度"⟩
theorem rule_c3fd5a83cc88_34 (e : Evidence) :
    review check_c3fd5a83cc88_34 e = .matched ↔ backed check_c3fd5a83cc88_34 e :=
  matched_iff check_c3fd5a83cc88_34 e
example : tests check_c3fd5a83cc88_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第四条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_b53dc4842997_4 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_b53dc4842997_4 (e : Evidence) :
    review check_b53dc4842997_4 e = .matched ↔ backed check_b53dc4842997_4 e :=
  matched_iff check_b53dc4842997_4 e
example : tests check_b53dc4842997_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第四十条（节选）　公共文化设施、交通枢纽场站、旅游景区等志愿者经常服务的单位，应当设置相关设施，
同一记录办理事项核对
-/
def check_b53dc4842997_40 : Rule :=
  ⟨"公共文化设施、交通枢纽场站、旅游景区等志愿者经常服务的单位，应当", false, .actSetUp, "相关设施"⟩
theorem rule_b53dc4842997_40 (e : Evidence) :
    review check_b53dc4842997_40 e = .matched ↔ backed check_b53dc4842997_40 e :=
  matched_iff check_b53dc4842997_40 e
example : tests check_b53dc4842997_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第十五条（节选）　招标代理机构、有形市场等组织，应当遵循自愿平等的原则为招标投标活动提供服务，
同一记录办理事项核对
-/
def check_ace1addfd1ec_15 : Rule :=
  ⟨"招标代理机构、有形市场等组织，应当", false, .actFollow, "自愿平等的原则为招标投标活动提供服务"⟩
theorem rule_ace1addfd1ec_15 (e : Evidence) :
    review check_ace1addfd1ec_15 e = .matched ↔ backed check_ace1addfd1ec_15 e :=
  matched_iff check_ace1addfd1ec_15 e
example : tests check_ace1addfd1ec_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四十二条（节选）　引航机构应当完善引航服务规范，
同一记录办理事项核对
-/
def check_72f30b0c0fa3_42 : Rule :=
  ⟨"引航机构应当", false, .actImprove, "引航服务规范"⟩
theorem rule_72f30b0c0fa3_42 (e : Evidence) :
    review check_72f30b0c0fa3_42 e = .matched ↔ backed check_72f30b0c0fa3_42 e :=
  matched_iff check_72f30b0c0fa3_42 e
example : tests check_72f30b0c0fa3_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第十九条（节选）　修缮、保养、迁移、重建不可移动文物，应当遵守不改变文物原状的原则。
同一记录办理事项核对
-/
def check_1168d93fa383_19 : Rule :=
  ⟨"修缮、保养、迁移、重建不可移动文物，应当", false, .actObserve, "不改变文物原状的原则"⟩
theorem rule_1168d93fa383_19 (e : Evidence) :
    review check_1168d93fa383_19 e = .matched ↔ backed check_1168d93fa383_19 e :=
  matched_iff check_1168d93fa383_19 e
example : tests check_1168d93fa383_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第七条（节选）　旅游者、旅游经营者和旅游从业人员应当遵守文明旅游公约，
同一记录办理事项核对
-/
def check_5945dc7423fb_7 : Rule :=
  ⟨"旅游者、旅游经营者和旅游从业人员应当", false, .actObserve, "文明旅游公约"⟩
theorem rule_5945dc7423fb_7 (e : Evidence) :
    review check_5945dc7423fb_7 e = .matched ↔ backed check_5945dc7423fb_7 e :=
  matched_iff check_5945dc7423fb_7 e
example : tests check_5945dc7423fb_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第六十二条（节选）　网络产品和服务提供者、个人信息处理者、智能终端产品制造者和销售者应当接受政府和社会的监督，
同一记录办理事项核对
-/
def check_e3984df81cb9_62 : Rule :=
  ⟨"网络产品和服务提供者、个人信息处理者、智能终端产品制造者和销售者应当", false, .actUndergo, "政府和社会的监督"⟩
theorem rule_e3984df81cb9_62 (e : Evidence) :
    review check_e3984df81cb9_62 e = .matched ↔ backed check_e3984df81cb9_62 e :=
  matched_iff check_e3984df81cb9_62 e
example : tests check_e3984df81cb9_62 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第十一条（节选）　村民选举委员会的成员应当遵守法律、法规和政策，
同一记录办理事项核对
-/
def check_86e101a0c174_11 : Rule :=
  ⟨"村民选举委员会的成员应当", false, .actObserve, "法律、法规和政策"⟩
theorem rule_86e101a0c174_11 (e : Evidence) :
    review check_86e101a0c174_11 e = .matched ↔ backed check_86e101a0c174_11 e :=
  matched_iff check_86e101a0c174_11 e
example : tests check_86e101a0c174_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十一条（节选）　机关、团体、企业事业单位和其他组织应当采取技术手段和管理措施保证电子档案来源可靠、程序规范、要素合规。
同一记录办理事项核对
-/
def check_a01d2347a516_41 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当", false, .actTake, "技术手段和管理措施保证电子档案来源可靠、程序规范、要素合规"⟩
theorem rule_a01d2347a516_41 (e : Evidence) :
    review check_a01d2347a516_41 e = .matched ↔ backed check_a01d2347a516_41 e :=
  matched_iff check_a01d2347a516_41 e
example : tests check_a01d2347a516_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十五条（节选）　市和区、县公共图书馆应当设立盲文读物、盲人有声读物图书室。
同一记录办理事项核对
-/
def check_f1feda06fcc4_35 : Rule :=
  ⟨"市和区、县公共图书馆应当", false, .actCreate, "盲文读物、盲人有声读物图书室"⟩
theorem rule_f1feda06fcc4_35 (e : Evidence) :
    review check_f1feda06fcc4_35 e = .matched ↔ backed check_f1feda06fcc4_35 e :=
  matched_iff check_f1feda06fcc4_35 e
example : tests check_f1feda06fcc4_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第四十七条（节选）　尚未实现雨污分流的区域，市和区人民政府应当制定雨污分流改造计划，
同一记录办理事项核对
-/
def check_6796228f520e_47 : Rule :=
  ⟨"尚未实现雨污分流的区域，市和区人民政府应当", false, .actMake, "雨污分流改造计划"⟩
theorem rule_6796228f520e_47 (e : Evidence) :
    review check_6796228f520e_47 e = .matched ↔ backed check_6796228f520e_47 e :=
  matched_iff check_6796228f520e_47 e
example : tests check_6796228f520e_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第三十一条（节选）　本市制定涉及消费者权益的地方性法规、政府规章，有关部门应当采取适当形式听取消费者和消费者协会等组织的意见。
同一记录办理事项核对
-/
def check_25aa9dd86caf_31 : Rule :=
  ⟨"本市制定涉及消费者权益的地方性法规、政府规章，有关部门应当", false, .actTake, "适当形式听取消费者和消费者协会等组织的意见"⟩
theorem rule_25aa9dd86caf_31 (e : Evidence) :
    review check_25aa9dd86caf_31 e = .matched ↔ backed check_25aa9dd86caf_31 e :=
  matched_iff check_25aa9dd86caf_31 e
example : tests check_25aa9dd86caf_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第四十六条（节选）　双方对质量有特别约定的，经营者应当提供证据证明符合特别约定。
同一记录办理事项核对
-/
def check_25aa9dd86caf_46 : Rule :=
  ⟨"双方对质量有特别约定的，经营者应当", false, .actSupply, "证据证明符合特别约定"⟩
theorem rule_25aa9dd86caf_46 (e : Evidence) :
    review check_25aa9dd86caf_46 e = .matched ↔ backed check_25aa9dd86caf_46 e :=
  matched_iff check_25aa9dd86caf_46 e
example : tests check_25aa9dd86caf_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第二十五条（节选）　燃气经营企业应当遵守安全生产法律、法规，
同一记录办理事项核对
-/
def check_df29656f29ec_25 : Rule :=
  ⟨"燃气经营企业应当", false, .actObserve, "安全生产法律、法规"⟩
theorem rule_df29656f29ec_25 (e : Evidence) :
    review check_df29656f29ec_25 e = .matched ↔ backed check_df29656f29ec_25 e :=
  matched_iff check_df29656f29ec_25 e
example : tests check_df29656f29ec_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十条（节选）　风景名胜区和旅游景点的经营管理单位，应当完善景区和景点内的公共卫生设施，
同一记录办理事项核对
-/
def check_cdf1fbc5e57d_30 : Rule :=
  ⟨"风景名胜区和旅游景点的经营管理单位，应当", false, .actImprove, "景区和景点内的公共卫生设施"⟩
theorem rule_cdf1fbc5e57d_30 (e : Evidence) :
    review check_cdf1fbc5e57d_30 e = .matched ↔ backed check_cdf1fbc5e57d_30 e :=
  matched_iff check_cdf1fbc5e57d_30 e
example : tests check_cdf1fbc5e57d_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十一条（节选）　各类市场的经营管理单位，应当设置符合卫生要求的公厕、废弃物收集和给排水等设施，
同一记录办理事项核对
-/
def check_cdf1fbc5e57d_31 : Rule :=
  ⟨"各类市场的经营管理单位，应当", false, .actSetUp, "符合卫生要求的公厕、废弃物收集和给排水等设施"⟩
theorem rule_cdf1fbc5e57d_31 (e : Evidence) :
    review check_cdf1fbc5e57d_31 e = .matched ↔ backed check_cdf1fbc5e57d_31 e :=
  matched_iff check_cdf1fbc5e57d_31 e
example : tests check_cdf1fbc5e57d_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十六条（节选）　单位和个人应当接受爱国卫生监督检查，
同一记录办理事项核对
-/
def check_cdf1fbc5e57d_36 : Rule :=
  ⟨"单位和个人应当", false, .actUndergo, "爱国卫生监督检查"⟩
theorem rule_cdf1fbc5e57d_36 (e : Evidence) :
    review check_cdf1fbc5e57d_36 e = .matched ↔ backed check_cdf1fbc5e57d_36 e :=
  matched_iff check_cdf1fbc5e57d_36 e
example : tests check_cdf1fbc5e57d_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第二十七条（节选）　城市管理部门应当组织对生活垃圾进行分类收集、运输、处理，
同一记录办理事项核对
-/
def check_97e8557f0368_27 : Rule :=
  ⟨"城市管理部门应当", false, .actOrganize, "对生活垃圾进行分类收集、运输、处理"⟩
theorem rule_97e8557f0368_27 (e : Evidence) :
    review check_97e8557f0368_27 e = .matched ↔ backed check_97e8557f0368_27 e :=
  matched_iff check_97e8557f0368_27 e
example : tests check_97e8557f0368_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第七条（节选）　电力企业及其他电力设施所有人或者管理人应当建立健全内部安全管理和责任追究制度，
同一记录办理事项核对
-/
def check_42d4e63e4bc2_7 : Rule :=
  ⟨"电力企业及其他电力设施所有人或者管理人应当", false, .actBuildAndImprove, "内部安全管理和责任追究制度"⟩
theorem rule_42d4e63e4bc2_7 (e : Evidence) :
    review check_42d4e63e4bc2_7 e = .matched ↔ backed check_42d4e63e4bc2_7 e :=
  matched_iff check_42d4e63e4bc2_7 e
example : tests check_42d4e63e4bc2_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第二十八条（节选）　参展产品、作品、技术或者宣传材料上标注知识产权信息的，参展方应当提供合法有效的知识产权证明文件，
同一记录办理事项核对
-/
def check_9845eba9a994_28 : Rule :=
  ⟨"参展产品、作品、技术或者宣传材料上标注知识产权信息的，参展方应当", false, .actSupply, "合法有效的知识产权证明文件"⟩
theorem rule_9845eba9a994_28 (e : Evidence) :
    review check_9845eba9a994_28 e = .matched ↔ backed check_9845eba9a994_28 e :=
  matched_iff check_9845eba9a994_28 e
example : tests check_9845eba9a994_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十条（节选）　履行统一领导职责或者组织处置突发事件的人民政府，应当建立协调机制，
同一记录办理事项核对
-/
def check_17aebc376d83_50 : Rule :=
  ⟨"履行统一领导职责或者组织处置突发事件的人民政府，应当", false, .actBuild, "协调机制"⟩
theorem rule_17aebc376d83_50 (e : Evidence) :
    review check_17aebc376d83_50 e = .matched ↔ backed check_17aebc376d83_50 e :=
  matched_iff check_17aebc376d83_50 e
example : tests check_17aebc376d83_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十一条（节选）　突发事件发生后，履行统一领导职责或者组织处置突发事件的人民政府应当组织有关部门，
同一记录办理事项核对
-/
def check_17aebc376d83_51 : Rule :=
  ⟨"突发事件发生后，履行统一领导职责或者组织处置突发事件的人民政府应当", false, .actOrganize, "有关部门"⟩
theorem rule_17aebc376d83_51 (e : Evidence) :
    review check_17aebc376d83_51 e = .matched ↔ backed check_17aebc376d83_51 e :=
  matched_iff check_17aebc376d83_51 e
example : tests check_17aebc376d83_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二十一条（节选）　年实际用水总量超过年计划用水总量百分之三十以上的非生活用水户，应当开展水平衡测试并进行整改，
同一记录办理事项核对
-/
def check_4d01c3ceb63c_21 : Rule :=
  ⟨"年实际用水总量超过年计划用水总量百分之三十以上的非生活用水户，应当", false, .actCarryOut, "水平衡测试并进行整改"⟩
theorem rule_4d01c3ceb63c_21 (e : Evidence) :
    review check_4d01c3ceb63c_21 e = .matched ↔ backed check_4d01c3ceb63c_21 e :=
  matched_iff check_4d01c3ceb63c_21 e
example : tests check_4d01c3ceb63c_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二十三条（节选）　新建、扩建、改建的建设项目，应当制订节水措施方案，
同一记录办理事项核对
-/
def check_4d01c3ceb63c_23 : Rule :=
  ⟨"新建、扩建、改建的建设项目，应当", false, .actMake, "节水措施方案"⟩
theorem rule_4d01c3ceb63c_23 (e : Evidence) :
    review check_4d01c3ceb63c_23 e = .matched ↔ backed check_4d01c3ceb63c_23 e :=
  matched_iff check_4d01c3ceb63c_23 e
example : tests check_4d01c3ceb63c_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第四十三条（节选）　公共机构应当制定年度节能目标和实施方案，
同一记录办理事项核对
-/
def check_bd5974a5473a_43 : Rule :=
  ⟨"公共机构应当", false, .actMake, "年度节能目标和实施方案"⟩
theorem rule_bd5974a5473a_43 (e : Evidence) :
    review check_bd5974a5473a_43 e = .matched ↔ backed check_bd5974a5473a_43 e :=
  matched_iff check_bd5974a5473a_43 e
example : tests check_bd5974a5473a_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第三十一条（节选）　在旱情发生时，市和区防汛抗旱指挥机构应当组织有关部门，
同一记录办理事项核对
-/
def check_9a1738c56eb8_31 : Rule :=
  ⟨"在旱情发生时，市和区防汛抗旱指挥机构应当", false, .actOrganize, "有关部门"⟩
theorem rule_9a1738c56eb8_31 (e : Evidence) :
    review check_9a1738c56eb8_31 e = .matched ↔ backed check_9a1738c56eb8_31 e :=
  matched_iff check_9a1738c56eb8_31 e
example : tests check_9a1738c56eb8_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十一条（节选）　广播、电视、报刊、网络等媒体应当开展急救知识公益宣传，
同一记录办理事项核对
-/
def check_846e66bfed8a_41 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "急救知识公益宣传"⟩
theorem rule_846e66bfed8a_41 (e : Evidence) :
    review check_846e66bfed8a_41 e = .matched ↔ backed check_846e66bfed8a_41 e :=
  matched_iff check_846e66bfed8a_41 e
example : tests check_846e66bfed8a_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十四条（节选）　市、区人大财经委员会在本级人民代表大会举行会议的十五日前，应当召开会议，
同一记录办理事项核对
-/
def check_83d7a4b95db2_14 : Rule :=
  ⟨"市、区人大财经委员会在本级人民代表大会举行会议的十五日前，应当", false, .actConvene, "会议"⟩
theorem rule_83d7a4b95db2_14 (e : Evidence) :
    review check_83d7a4b95db2_14 e = .matched ↔ backed check_83d7a4b95db2_14 e :=
  matched_iff check_83d7a4b95db2_14 e
example : tests check_83d7a4b95db2_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第六条（节选）　市和区预防未成年人犯罪专项工作组，应当健全成员单位间常态化联络、协调和议事机制，
同一记录办理事项核对
-/
def check_7748fcb17c58_6 : Rule :=
  ⟨"市和区预防未成年人犯罪专项工作组，应当", false, .actStrengthen, "成员单位间常态化联络、协调和议事机制"⟩
theorem rule_7748fcb17c58_6 (e : Evidence) :
    review check_7748fcb17c58_6 e = .matched ↔ backed check_7748fcb17c58_6 e :=
  matched_iff check_7748fcb17c58_6 e
example : tests check_7748fcb17c58_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第四条（节选）　食品生产经营企业应当落实食品安全责任制，
同一记录办理事项核对
-/
def check_19272fb95564_4 : Rule :=
  ⟨"食品生产经营企业应当", false, .actImplement, "食品安全责任制"⟩
theorem rule_19272fb95564_4 (e : Evidence) :
    review check_19272fb95564_4 e = .matched ↔ backed check_19272fb95564_4 e :=
  matched_iff check_19272fb95564_4 e
example : tests check_19272fb95564_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十条（节选）　园区内的高新技术企业、其他组织和个人必须遵守中华人民共和国的法律、法规和本条例，
同一记录办理事项核对
-/
def check_680d457bf860_10 : Rule :=
  ⟨"园区内的高新技术企业、其他组织和个人必须", false, .actObserve, "中华人民共和国的法律、法规和本条例"⟩
theorem rule_680d457bf860_10 (e : Evidence) :
    review check_680d457bf860_10 e = .matched ↔ backed check_680d457bf860_10 e :=
  matched_iff check_680d457bf860_10 e
example : tests check_680d457bf860_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十九条（节选）　港口经营人、港口理货业务经营人等应当遵守有关安全生产的法律、法规、规章和国务院交通运输主管部门有关港口安全作业规则，
同一记录办理事项核对
-/
def check_82fe368a224f_29 : Rule :=
  ⟨"港口经营人、港口理货业务经营人等应当", false, .actObserve, "有关安全生产的法律、法规、规章和国务院交通运输主管部门有关港口安全作业规则"⟩
theorem rule_82fe368a224f_29 (e : Evidence) :
    review check_82fe368a224f_29 e = .matched ↔ backed check_82fe368a224f_29 e :=
  matched_iff check_82fe368a224f_29 e
example : tests check_82fe368a224f_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
