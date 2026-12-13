import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第二十三条（节选）　农村能源利用工程未达到设计、施工标准或者质量要求的，承担设计、施工的单位应当采取补救措施，给用户造成损失的，应予赔偿。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_81c1f7a66fad_23 : Rule :=
  ⟨"农村能源利用工程未达到设计、施工标准或者质量要求的，承担设计、施工的单位应当采取补救措施，给用户造成损失的", "应予赔偿", .compensate⟩
theorem rule_81c1f7a66fad_23 (e : Evidence) :
    inspectCase check_81c1f7a66fad_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81c1f7a66fad_23.situation = .yes ∧ e.responseScope check_81c1f7a66fad_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81c1f7a66fad_23.branch e = .yes ∧
    e.record check_81c1f7a66fad_23.branch check_81c1f7a66fad_23.response = .yes :=
  documented_iff check_81c1f7a66fad_23 e
example : tests check_81c1f7a66fad_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第四十条（节选）　逾期不改正的，处一千元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_3e6731c08208_40 : Rule :=
  ⟨"逾期不改正的", "处一千元以下罚款", .impose⟩
theorem rule_3e6731c08208_40 (e : Evidence) :
    inspectCase check_3e6731c08208_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e6731c08208_40.situation = .yes ∧ e.responseScope check_3e6731c08208_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e6731c08208_40.branch e = .yes ∧
    e.record check_3e6731c08208_40.branch check_3e6731c08208_40.response = .yes :=
  documented_iff check_3e6731c08208_40 e
example : tests check_3e6731c08208_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十一条（节选）　经营者违反本条例第十四条规定，违背购买者意愿搭售商品或者附加其他不合理条件的，监督检查部门应当责令其改正，可以根据情节处以1000元以上10000元以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_1249672d3bd7_31 : Rule :=
  ⟨"经营者违反本条例第十四条规定，违背购买者意愿搭售商品或者附加其他不合理条件的", "监督检查部门应当责令其改正，可以根据情节处以1000元以上10000元以下的罚款", .impose⟩
theorem rule_1249672d3bd7_31 (e : Evidence) :
    inspectCase check_1249672d3bd7_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1249672d3bd7_31.situation = .yes ∧ e.responseScope check_1249672d3bd7_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1249672d3bd7_31.branch e = .yes ∧
    e.record check_1249672d3bd7_31.branch check_1249672d3bd7_31.response = .yes :=
  documented_iff check_1249672d3bd7_31 e
example : tests check_1249672d3bd7_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十二条（节选）　经营者违反本条例第十七条规定，捏造、散布虚假事实，损害竞争对手的商业信誉、商品声誉的，监督检查部门应当责令其停止违法行为，消除影响，恢复名誉，可以根据情节处以10000元以上200000元以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_1249672d3bd7_32 : Rule :=
  ⟨"经营者违反本条例第十七条规定，捏造、散布虚假事实，损害竞争对手的商业信誉、商品声誉的，监督检查部门应当责令其停止违法行为", "消除影响，恢复名誉，可以根据情节处以10000元以上200000元以下的罚款", .impose⟩
theorem rule_1249672d3bd7_32 (e : Evidence) :
    inspectCase check_1249672d3bd7_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1249672d3bd7_32.situation = .yes ∧ e.responseScope check_1249672d3bd7_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1249672d3bd7_32.branch e = .yes ∧
    e.record check_1249672d3bd7_32.branch check_1249672d3bd7_32.response = .yes :=
  documented_iff check_1249672d3bd7_32 e
example : tests check_1249672d3bd7_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十三条（节选）　经营者违反本条例第二十条规定，采取联合方式进行不正当竞争的，监督检查部门应当责令其改正，可以根据情节对联合各方分别处以10000元以上200000元以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_1249672d3bd7_33 : Rule :=
  ⟨"经营者违反本条例第二十条规定，采取联合方式进行不正当竞争的", "监督检查部门应当责令其改正，可以根据情节对联合各方分别处以10000元以上200000元以下的罚款", .impose⟩
theorem rule_1249672d3bd7_33 (e : Evidence) :
    inspectCase check_1249672d3bd7_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1249672d3bd7_33.situation = .yes ∧ e.responseScope check_1249672d3bd7_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1249672d3bd7_33.branch e = .yes ∧
    e.record check_1249672d3bd7_33.branch check_1249672d3bd7_33.response = .yes :=
  documented_iff check_1249672d3bd7_33 e
example : tests check_1249672d3bd7_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第四十二条（节选）　国家机关工作人员违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_9a7551d8aa07_42 : Rule :=
  ⟨"国家机关工作人员违反本条例规定，有下列行为之一的", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_9a7551d8aa07_42 (e : Evidence) :
    inspectCase check_9a7551d8aa07_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a7551d8aa07_42.situation = .yes ∧ e.responseScope check_9a7551d8aa07_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a7551d8aa07_42.branch e = .yes ∧
    e.record check_9a7551d8aa07_42.branch check_9a7551d8aa07_42.response = .yes :=
  documented_iff check_9a7551d8aa07_42 e
example : tests check_9a7551d8aa07_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二十二条（节选）　违法生产经营的货值金额不足一万元的，并处三千元以上三万元以下罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_869e5ca53212_22 : Rule :=
  ⟨"违法生产经营的货值金额不足一万元的", "并处三千元以上三万元以下罚款", .impose⟩
theorem rule_869e5ca53212_22 (e : Evidence) :
    inspectCase check_869e5ca53212_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_869e5ca53212_22.situation = .yes ∧ e.responseScope check_869e5ca53212_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_869e5ca53212_22.branch e = .yes ∧
    e.record check_869e5ca53212_22.branch check_869e5ca53212_22.response = .yes :=
  documented_iff check_869e5ca53212_22 e
example : tests check_869e5ca53212_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第三十一条（节选）　违反本条例规定，擅自发布气象预报或者灾害性天气警报的，由有关气象主管机构给予警告，责令改正，可以并处五千元以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_9444dac13ef7_31 : Rule :=
  ⟨"违反本条例规定，擅自发布气象预报或者灾害性天气警报的", "由有关气象主管机构给予警告，责令改正，可以并处五千元以下的罚款", .impose⟩
theorem rule_9444dac13ef7_31 (e : Evidence) :
    inspectCase check_9444dac13ef7_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9444dac13ef7_31.situation = .yes ∧ e.responseScope check_9444dac13ef7_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9444dac13ef7_31.branch e = .yes ∧
    e.record check_9444dac13ef7_31.branch check_9444dac13ef7_31.response = .yes :=
  documented_iff check_9444dac13ef7_31 e
example : tests check_9444dac13ef7_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第三十三条（节选）　违反本条例项目建设和运行管理规定，未经验收或者验收不合格即投入生产运行的，由县级以上人民政府水行政主管部门依据管理权限责令停止生产运行，限期改正，有违法所得的，并处没收违法所得；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_dcc5af0d7460_33 : Rule :=
  ⟨"违反本条例项目建设和运行管理规定，未经验收或者验收不合格即投入生产运行的，由县级以上人民政府水行政主管部门依据管理权限责令停止生产运行，限期改正，有违法所得的", "并处没收违法所得", .impose⟩
theorem rule_dcc5af0d7460_33 (e : Evidence) :
    inspectCase check_dcc5af0d7460_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcc5af0d7460_33.situation = .yes ∧ e.responseScope check_dcc5af0d7460_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcc5af0d7460_33.branch e = .yes ∧
    e.record check_dcc5af0d7460_33.branch check_dcc5af0d7460_33.response = .yes :=
  documented_iff check_dcc5af0d7460_33 e
example : tests check_dcc5af0d7460_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十九条（节选）　逾期未清除的，处一万元以上十万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ef0837f3a3ad_39 : Rule :=
  ⟨"逾期未清除的", "处一万元以上十万元以下罚款", .impose⟩
theorem rule_ef0837f3a3ad_39 (e : Evidence) :
    inspectCase check_ef0837f3a3ad_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef0837f3a3ad_39.situation = .yes ∧ e.responseScope check_ef0837f3a3ad_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef0837f3a3ad_39.branch e = .yes ∧
    e.record check_ef0837f3a3ad_39.branch check_ef0837f3a3ad_39.response = .yes :=
  documented_iff check_ef0837f3a3ad_39 e
example : tests check_ef0837f3a3ad_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第四十一条（节选）　情节严重的，处二万元以上十万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_14f0bb271a82_41 : Rule :=
  ⟨"情节严重的", "处二万元以上十万元以下罚款", .impose⟩
theorem rule_14f0bb271a82_41 (e : Evidence) :
    inspectCase check_14f0bb271a82_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14f0bb271a82_41.situation = .yes ∧ e.responseScope check_14f0bb271a82_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14f0bb271a82_41.branch e = .yes ∧
    e.record check_14f0bb271a82_41.branch check_14f0bb271a82_41.response = .yes :=
  documented_iff check_14f0bb271a82_41 e
example : tests check_14f0bb271a82_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十七条（节选）　情节严重的，并扣留船长职务证书6个月以下或者吊销船长职务证书。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ea0fab5e7bb2_27 : Rule :=
  ⟨"情节严重的", "并扣留船长职务证书6个月以下或者吊销船长职务证书", .impose⟩
theorem rule_ea0fab5e7bb2_27 (e : Evidence) :
    inspectCase check_ea0fab5e7bb2_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea0fab5e7bb2_27.situation = .yes ∧ e.responseScope check_ea0fab5e7bb2_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea0fab5e7bb2_27.branch e = .yes ∧
    e.record check_ea0fab5e7bb2_27.branch check_ea0fab5e7bb2_27.response = .yes :=
  documented_iff check_ea0fab5e7bb2_27 e
example : tests check_ea0fab5e7bb2_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十八条（节选）　未经渔政渔港监督管理机构批准，在渔港内新建、改建、扩建、设置各种设施或者进行其他水上、水下施工作业的，责令停止施工或者作业，限期拆除，可以并处1000元以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ea0fab5e7bb2_28 : Rule :=
  ⟨"未经渔政渔港监督管理机构批准，在渔港内新建、改建、扩建、设置各种设施或者进行其他水上、水下施工作业的", "责令停止施工或者作业，限期拆除，可以并处1000元以下的罚款", .impose⟩
theorem rule_ea0fab5e7bb2_28 (e : Evidence) :
    inspectCase check_ea0fab5e7bb2_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea0fab5e7bb2_28.situation = .yes ∧ e.responseScope check_ea0fab5e7bb2_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea0fab5e7bb2_28.branch e = .yes ∧
    e.record check_ea0fab5e7bb2_28.branch check_ea0fab5e7bb2_28.response = .yes :=
  documented_iff check_ea0fab5e7bb2_28 e
example : tests check_ea0fab5e7bb2_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十九条（节选）　未经渔政渔港监督管理机构批准或者未按照批准文件规定，在渔港内装卸易燃、易爆、有毒等危险货物的，责令改正，可以并处1000元以上10000元以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ea0fab5e7bb2_29 : Rule :=
  ⟨"未经渔政渔港监督管理机构批准或者未按照批准文件规定，在渔港内装卸易燃、易爆、有毒等危险货物的", "责令改正，可以并处1000元以上10000元以下的罚款", .impose⟩
theorem rule_ea0fab5e7bb2_29 (e : Evidence) :
    inspectCase check_ea0fab5e7bb2_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea0fab5e7bb2_29.situation = .yes ∧ e.responseScope check_ea0fab5e7bb2_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea0fab5e7bb2_29.branch e = .yes ∧
    e.record check_ea0fab5e7bb2_29.branch check_ea0fab5e7bb2_29.response = .yes :=
  documented_iff check_ea0fab5e7bb2_29 e
example : tests check_ea0fab5e7bb2_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三十条（节选）　对渔港水域交通安全造成严重妨碍的，处1000元以上10000元以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ea0fab5e7bb2_30 : Rule :=
  ⟨"对渔港水域交通安全造成严重妨碍的", "处1000元以上10000元以下的罚款", .impose⟩
theorem rule_ea0fab5e7bb2_30 (e : Evidence) :
    inspectCase check_ea0fab5e7bb2_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea0fab5e7bb2_30.situation = .yes ∧ e.responseScope check_ea0fab5e7bb2_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea0fab5e7bb2_30.branch e = .yes ∧
    e.record check_ea0fab5e7bb2_30.branch check_ea0fab5e7bb2_30.response = .yes :=
  documented_iff check_ea0fab5e7bb2_30 e
example : tests check_ea0fab5e7bb2_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三十一条（节选）　不执行渔政渔港监督管理机构依照本条例第二十条规定作出的禁止离港、停航、改航、停止作业的决定，或者在执行中违反上述决定的，责令改正，可以并处200元以上10000元以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ea0fab5e7bb2_31 : Rule :=
  ⟨"不执行渔政渔港监督管理机构依照本条例第二十条规定作出的禁止离港、停航、改航、停止作业的决定，或者在执行中违反上述决定的", "责令改正，可以并处200元以上10000元以下的罚款", .impose⟩
theorem rule_ea0fab5e7bb2_31 (e : Evidence) :
    inspectCase check_ea0fab5e7bb2_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea0fab5e7bb2_31.situation = .yes ∧ e.responseScope check_ea0fab5e7bb2_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea0fab5e7bb2_31.branch e = .yes ∧
    e.record check_ea0fab5e7bb2_31.branch check_ea0fab5e7bb2_31.response = .yes :=
  documented_iff check_ea0fab5e7bb2_31 e
example : tests check_ea0fab5e7bb2_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三十一条（节选）　逾期不改正的，处一千元以上五千元以下罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_a57812cb04a6_31 : Rule :=
  ⟨"逾期不改正的", "处一千元以上五千元以下罚款", .impose⟩
theorem rule_a57812cb04a6_31 (e : Evidence) :
    inspectCase check_a57812cb04a6_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a57812cb04a6_31.situation = .yes ∧ e.responseScope check_a57812cb04a6_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a57812cb04a6_31.branch e = .yes ∧
    e.record check_a57812cb04a6_31.branch check_a57812cb04a6_31.response = .yes :=
  documented_iff check_a57812cb04a6_31 e
example : tests check_a57812cb04a6_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十九条（节选）　逾期未改正的，处三千元以上一万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_fc4f32a08667_69 : Rule :=
  ⟨"逾期未改正的", "处三千元以上一万元以下罚款", .impose⟩
theorem rule_fc4f32a08667_69 (e : Evidence) :
    inspectCase check_fc4f32a08667_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc4f32a08667_69.situation = .yes ∧ e.responseScope check_fc4f32a08667_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc4f32a08667_69.branch e = .yes ∧
    e.record check_fc4f32a08667_69.branch check_fc4f32a08667_69.response = .yes :=
  documented_iff check_fc4f32a08667_69 e
example : tests check_fc4f32a08667_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十二条（节选）　没有违法所得或者违法所得不足五万元的，并处五千元以上五万元以下罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_8917d8171631_32 : Rule :=
  ⟨"没有违法所得或者违法所得不足五万元的", "并处五千元以上五万元以下罚款", .impose⟩
theorem rule_8917d8171631_32 (e : Evidence) :
    inspectCase check_8917d8171631_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8917d8171631_32.situation = .yes ∧ e.responseScope check_8917d8171631_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8917d8171631_32.branch e = .yes ∧
    e.record check_8917d8171631_32.branch check_8917d8171631_32.response = .yes :=
  documented_iff check_8917d8171631_32 e
example : tests check_8917d8171631_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十六条（节选）　违反本条例，有下列行为之一的，由县级以上卫生行政部门责令限期改正，可以并处500元以上5000元以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_bb4dc76cee02_16 : Rule :=
  ⟨"违反本条例，有下列行为之一的", "由县级以上卫生行政部门责令限期改正，可以并处500元以上5000元以下的罚款", .impose⟩
theorem rule_bb4dc76cee02_16 (e : Evidence) :
    inspectCase check_bb4dc76cee02_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb4dc76cee02_16.situation = .yes ∧ e.responseScope check_bb4dc76cee02_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb4dc76cee02_16.branch e = .yes ∧
    e.record check_bb4dc76cee02_16.branch check_bb4dc76cee02_16.response = .yes :=
  documented_iff check_bb4dc76cee02_16 e
example : tests check_bb4dc76cee02_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第三十二条（节选）　逾期不改正的，处二千元以上二万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_f0b12360e673_32 : Rule :=
  ⟨"逾期不改正的", "处二千元以上二万元以下罚款", .impose⟩
theorem rule_f0b12360e673_32 (e : Evidence) :
    inspectCase check_f0b12360e673_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0b12360e673_32.situation = .yes ∧ e.responseScope check_f0b12360e673_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0b12360e673_32.branch e = .yes ∧
    e.record check_f0b12360e673_32.branch check_f0b12360e673_32.response = .yes :=
  documented_iff check_f0b12360e673_32 e
example : tests check_f0b12360e673_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第五十一条（节选）　有下列行为之一的，依法给予行政处罚；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_7fb4ee274020_51 : Rule :=
  ⟨"有下列行为之一的", "依法给予行政处罚", .impose⟩
theorem rule_7fb4ee274020_51 (e : Evidence) :
    inspectCase check_7fb4ee274020_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fb4ee274020_51.situation = .yes ∧ e.responseScope check_7fb4ee274020_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fb4ee274020_51.branch e = .yes ∧
    e.record check_7fb4ee274020_51.branch check_7fb4ee274020_51.response = .yes :=
  documented_iff check_7fb4ee274020_51 e
example : tests check_7fb4ee274020_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
