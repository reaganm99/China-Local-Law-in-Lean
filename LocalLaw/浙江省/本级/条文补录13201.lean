import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第五十七条（节选）　对实施“千万工程”的相关活动，本条例没有规定的，依照《浙江省乡村振兴促进条例》和其他相关法律、法规的规定执行。
完整前件与适用依据分支
-/
def check_d8a1775960fc_57 : Rule :=
  ⟨"对实施“千万工程”的相关活动，本条例没有规定的", "依照《浙江省乡村振兴促进条例》和其他相关法律、法规的规定执行", .referral⟩
theorem rule_d8a1775960fc_57 (e : Evidence) :
    applyRule check_d8a1775960fc_57 e = result check_d8a1775960fc_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d8a1775960fc_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d8a1775960fc_57.response = .yes :=
  triggered_iff check_d8a1775960fc_57 e
example : tests check_d8a1775960fc_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第五十九条（节选）　街道办事处履行乡村振兴促进相关职责的，适用本条例关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_5ed8b659626d_59 : Rule :=
  ⟨"街道办事处履行乡村振兴促进相关职责的", "适用本条例关于乡镇人民政府的规定", .referral⟩
theorem rule_5ed8b659626d_59 (e : Evidence) :
    applyRule check_5ed8b659626d_59 e = result check_5ed8b659626d_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ed8b659626d_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ed8b659626d_59.response = .yes :=
  triggered_iff check_5ed8b659626d_59 e
example : tests check_5ed8b659626d_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第三十三条（节选）　获得《独生子女父母光荣证》的夫妻再生育子女的，不再享受独生子女父母奖励优惠。
完整前件与排除分支
-/
def check_d62b7261030a_33 : Rule :=
  ⟨"获得《独生子女父母光荣证》的夫妻再生育子女的", "不再享受独生子女父母奖励优惠", .exclusion⟩
theorem rule_d62b7261030a_33 (e : Evidence) :
    applyRule check_d62b7261030a_33 e = result check_d62b7261030a_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d62b7261030a_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d62b7261030a_33.response = .yes :=
  triggered_iff check_d62b7261030a_33 e
example : tests check_d62b7261030a_33 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第十一条（节选）　经营者能够证明所达成的协议属于《中华人民共和国反垄断法》规定的豁免情形的，不适用本条例第九条、第十条的规定。
完整前件与排除分支
-/
def check_f86e7cb33047_11 : Rule :=
  ⟨"经营者能够证明所达成的协议属于《中华人民共和国反垄断法》规定的豁免情形的", "不适用本条例第九条、第十条的规定", .exclusion⟩
theorem rule_f86e7cb33047_11 (e : Evidence) :
    applyRule check_f86e7cb33047_11 e = result check_f86e7cb33047_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f86e7cb33047_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f86e7cb33047_11.response = .yes :=
  triggered_iff check_f86e7cb33047_11 e
example : tests check_f86e7cb33047_11 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十一条（节选）　有关平等协商事项，本条例未作规定的，适用《浙江省集体合同条例》。
完整前件与适用依据分支
-/
def check_4bce3ffa604a_31 : Rule :=
  ⟨"有关平等协商事项，本条例未作规定的", "适用《浙江省集体合同条例》", .referral⟩
theorem rule_4bce3ffa604a_31 (e : Evidence) :
    applyRule check_4bce3ffa604a_31 e = result check_4bce3ffa604a_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4bce3ffa604a_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4bce3ffa604a_31.response = .yes :=
  triggered_iff check_4bce3ffa604a_31 e
example : tests check_4bce3ffa604a_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第九十四条（节选）　各级人民政府和有关部门及其工作人员违反本条例规定，不履行优化营商环境职责或者损害营商环境的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_fd3f4ddfd8a6_94 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员违反本条例规定，不履行优化营商环境职责或者损害营商环境的", "由有权机关对负有责任的领导人员和直接责任人员依法给予处理", .assignment⟩
theorem rule_fd3f4ddfd8a6_94 (e : Evidence) :
    applyRule check_fd3f4ddfd8a6_94 e = result check_fd3f4ddfd8a6_94.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd3f4ddfd8a6_94.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd3f4ddfd8a6_94.response = .yes :=
  triggered_iff check_fd3f4ddfd8a6_94 e
example : tests check_fd3f4ddfd8a6_94 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第九十五条（节选）　对优化营商环境相关工作，本条例未作规定的，依照相关法律、法规的已有规定执行。
完整前件与适用依据分支
-/
def check_fd3f4ddfd8a6_95 : Rule :=
  ⟨"对优化营商环境相关工作，本条例未作规定的", "依照相关法律、法规的已有规定执行", .referral⟩
theorem rule_fd3f4ddfd8a6_95 (e : Evidence) :
    applyRule check_fd3f4ddfd8a6_95 e = result check_fd3f4ddfd8a6_95.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd3f4ddfd8a6_95.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd3f4ddfd8a6_95.response = .yes :=
  triggered_iff check_fd3f4ddfd8a6_95 e
example : tests check_fd3f4ddfd8a6_95 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第四十三条（节选）　国家机关及其工作人员在公共法律服务工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对负有责任的领导人员和直接责任人员依法予以处分。
完整前件与指定办理分支
-/
def check_27f7e175cdb4_43 : Rule :=
  ⟨"国家机关及其工作人员在公共法律服务工作中滥用职权、玩忽职守、徇私舞弊的", "由有权机关对负有责任的领导人员和直接责任人员依法予以处分", .assignment⟩
theorem rule_27f7e175cdb4_43 (e : Evidence) :
    applyRule check_27f7e175cdb4_43 e = result check_27f7e175cdb4_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27f7e175cdb4_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27f7e175cdb4_43.response = .yes :=
  triggered_iff check_27f7e175cdb4_43 e
example : tests check_27f7e175cdb4_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第二十九条（节选）　统筹地区关于灵活就业人员补缴保险费并享受保险待遇的规定更有利于灵活就业人员的，从其规定。
完整前件与适用依据分支
-/
def check_52971fd3a364_29 : Rule :=
  ⟨"统筹地区关于灵活就业人员补缴保险费并享受保险待遇的规定更有利于灵活就业人员的", "从其规定", .referral⟩
theorem rule_52971fd3a364_29 (e : Evidence) :
    applyRule check_52971fd3a364_29 e = result check_52971fd3a364_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52971fd3a364_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52971fd3a364_29.response = .yes :=
  triggered_iff check_52971fd3a364_29 e
example : tests check_52971fd3a364_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十条（节选）　夫妻双方原户籍所在地均在本省的华侨，在中国境内生育的，适用本省的生育规定。
完整前件与适用依据分支
-/
def check_eeb3a9097f59_20 : Rule :=
  ⟨"夫妻双方原户籍所在地均在本省的华侨，在中国境内生育的", "适用本省的生育规定", .referral⟩
theorem rule_eeb3a9097f59_20 (e : Evidence) :
    applyRule check_eeb3a9097f59_20 e = result check_eeb3a9097f59_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eeb3a9097f59_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eeb3a9097f59_20.response = .yes :=
  triggered_iff check_eeb3a9097f59_20 e
example : tests check_eeb3a9097f59_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第四十六条（节选）　妇女的合法权益受到侵害的，可以通过“12338”妇女权益保护服务热线等方式向妇女联合会等妇女组织求助。
完整前件与可选分支
-/
def check_a5c2b52a8d2a_46 : Rule :=
  ⟨"妇女的合法权益受到侵害的", "可以通过“12338”妇女权益保护服务热线等方式向妇女联合会等妇女组织求助", .option⟩
theorem rule_a5c2b52a8d2a_46 (e : Evidence) :
    applyRule check_a5c2b52a8d2a_46 e = result check_a5c2b52a8d2a_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5c2b52a8d2a_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5c2b52a8d2a_46.response = .yes :=
  triggered_iff check_a5c2b52a8d2a_46 e
example : tests check_a5c2b52a8d2a_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第三十五条（节选）　违反本条例规定，截留、挪用农业技术推广专项资金或者技术改进费的，由财政、审计部门按有关法律、法规的规定处理。
完整前件与指定办理分支
-/
def check_f05d2daff2d5_35 : Rule :=
  ⟨"违反本条例规定，截留、挪用农业技术推广专项资金或者技术改进费的", "由财政、审计部门按有关法律、法规的规定处理", .assignment⟩
theorem rule_f05d2daff2d5_35 (e : Evidence) :
    applyRule check_f05d2daff2d5_35 e = result check_f05d2daff2d5_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f05d2daff2d5_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f05d2daff2d5_35.response = .yes :=
  triggered_iff check_f05d2daff2d5_35 e
example : tests check_f05d2daff2d5_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第四十六条（节选）　本办法对仲裁庭人员组成、仲裁案件的受理、开庭、裁决、执行等未作规定的，依照有关法律、法规规定执行。
完整前件与适用依据分支
-/
def check_368ae3638870_46 : Rule :=
  ⟨"本办法对仲裁庭人员组成、仲裁案件的受理、开庭、裁决、执行等未作规定的", "依照有关法律、法规规定执行", .referral⟩
theorem rule_368ae3638870_46 (e : Evidence) :
    applyRule check_368ae3638870_46 e = result check_368ae3638870_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_368ae3638870_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_368ae3638870_46.response = .yes :=
  triggered_iff check_368ae3638870_46 e
example : tests check_368ae3638870_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第十九条（节选）　客户不配合进行身份识别的，银行业金融机构、非银行支付机构有权按照规定拒绝办理开户业务。
完整前件与行权分支
-/
def check_45d0e196758b_19 : Rule :=
  ⟨"客户不配合进行身份识别的", "银行业金融机构、非银行支付机构有权按照规定拒绝办理开户业务", .right⟩
theorem rule_45d0e196758b_19 (e : Evidence) :
    applyRule check_45d0e196758b_19 e = result check_45d0e196758b_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45d0e196758b_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45d0e196758b_19.response = .yes :=
  triggered_iff check_45d0e196758b_19 e
example : tests check_45d0e196758b_19 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第十五条（节选）　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见。
完整前件与行权分支
-/
def check_685ed0246023_15 : Rule :=
  ⟨"企业、事业单位、社会组织处分职工，工会认为不适当的", "有权提出意见", .right⟩
theorem rule_685ed0246023_15 (e : Evidence) :
    applyRule check_685ed0246023_15 e = result check_685ed0246023_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_685ed0246023_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_685ed0246023_15.response = .yes :=
  triggered_iff check_685ed0246023_15 e
example : tests check_685ed0246023_15 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第三十八条（节选）　商务、市场监督管理、人力资源社会保障等部门及其工作人员在家政服务管理和促进家政服务业发展工作中，滥用职权、玩忽职守、徇私舞弊的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_78ffd45f68da_38 : Rule :=
  ⟨"商务、市场监督管理、人力资源社会保障等部门及其工作人员在家政服务管理和促进家政服务业发展工作中，滥用职权、玩忽职守、徇私舞弊的", "由有权机关对负有责任的领导人员和直接责任人员依法给予处理", .assignment⟩
theorem rule_78ffd45f68da_38 (e : Evidence) :
    applyRule check_78ffd45f68da_38 e = result check_78ffd45f68da_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78ffd45f68da_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78ffd45f68da_38.response = .yes :=
  triggered_iff check_78ffd45f68da_38 e
example : tests check_78ffd45f68da_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第四十六条（节选）　银行业金融机构违反本条例第二十一条第二款规定要求提供保证担保的，由县级以上人民政府经济和信息化主管部门根据相关民营企业的申请，向所在地国家金融监督管理部门派出机构提出督促金融机构整改的建议。
完整前件与指定办理分支
-/
def check_e1daa62f07b2_46 : Rule :=
  ⟨"银行业金融机构违反本条例第二十一条第二款规定要求提供保证担保的", "由县级以上人民政府经济和信息化主管部门根据相关民营企业的申请，向所在地国家金融监督管理部门派出机构提出督促金融机构整改的建议", .assignment⟩
theorem rule_e1daa62f07b2_46 (e : Evidence) :
    applyRule check_e1daa62f07b2_46 e = result check_e1daa62f07b2_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1daa62f07b2_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1daa62f07b2_46.response = .yes :=
  triggered_iff check_e1daa62f07b2_46 e
example : tests check_e1daa62f07b2_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第四十七条（节选）　有关金融机构违反本条例第二十九条规定，将重整前债务未予清偿部分的信息作为企业征信信息予以使用的，由县级以上人民政府经济和信息化主管部门根据相关民营企业的申请，向国家征信业监督管理部门派出机构提出督促金融机构整改的建议。
完整前件与指定办理分支
-/
def check_e1daa62f07b2_47 : Rule :=
  ⟨"有关金融机构违反本条例第二十九条规定，将重整前债务未予清偿部分的信息作为企业征信信息予以使用的", "由县级以上人民政府经济和信息化主管部门根据相关民营企业的申请，向国家征信业监督管理部门派出机构提出督促金融机构整改的建议", .assignment⟩
theorem rule_e1daa62f07b2_47 (e : Evidence) :
    applyRule check_e1daa62f07b2_47 e = result check_e1daa62f07b2_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1daa62f07b2_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1daa62f07b2_47.response = .yes :=
  triggered_iff check_e1daa62f07b2_47 e
example : tests check_e1daa62f07b2_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第五十五条（节选）　《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等有关法律、行政法规对粮食的质量安全另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_eb63b04da706_55 : Rule :=
  ⟨"《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等有关法律、行政法规对粮食的质量安全另有规定的", "从其规定", .referral⟩
theorem rule_eb63b04da706_55 (e : Evidence) :
    applyRule check_eb63b04da706_55 e = result check_eb63b04da706_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb63b04da706_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb63b04da706_55.response = .yes :=
  triggered_iff check_eb63b04da706_55 e
example : tests check_eb63b04da706_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第二十七条（节选）　各级人民政府、街道办事处、有关部门及其工作人员在食品安全数字化追溯工作中存在滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_d3d79a263e8a_27 : Rule :=
  ⟨"各级人民政府、街道办事处、有关部门及其工作人员在食品安全数字化追溯工作中存在滥用职权、玩忽职守、徇私舞弊行为的", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理", .assignment⟩
theorem rule_d3d79a263e8a_27 (e : Evidence) :
    applyRule check_d3d79a263e8a_27 e = result check_d3d79a263e8a_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3d79a263e8a_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3d79a263e8a_27.response = .yes :=
  triggered_iff check_d3d79a263e8a_27 e
example : tests check_d3d79a263e8a_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
