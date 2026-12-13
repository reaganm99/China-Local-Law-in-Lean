import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第四十六条（节选）　违反本条例规定，广告经营者、发布者为没有专利权有效证明的单位和个人提供广告服务的，按广告法的有关规定依法查处。
完整前件与适用依据分支
-/
def check_8ba98cc32898_46 : Rule :=
  ⟨"违反本条例规定，广告经营者、发布者为没有专利权有效证明的单位和个人提供广告服务的", "按广告法的有关规定依法查处", .referral⟩
theorem rule_8ba98cc32898_46 (e : Evidence) :
    applyRule check_8ba98cc32898_46 e = result check_8ba98cc32898_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ba98cc32898_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ba98cc32898_46.response = .yes :=
  triggered_iff check_8ba98cc32898_46 e
example : tests check_8ba98cc32898_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第六十八条（节选）　地方性法规对失信惩戒措施有特殊规定的，从其规定。
完整前件与适用依据分支
-/
def check_f3f86511181f_68 : Rule :=
  ⟨"地方性法规对失信惩戒措施有特殊规定的", "从其规定", .referral⟩
theorem rule_f3f86511181f_68 (e : Evidence) :
    applyRule check_f3f86511181f_68 e = result check_f3f86511181f_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3f86511181f_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3f86511181f_68.response = .yes :=
  triggered_iff check_f3f86511181f_68 e
example : tests check_f3f86511181f_68 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十六条（节选）　在国土空间规划确定的城市和村庄、集镇建设用地范围内，为实施规划而将永久基本农田以外的农用地转为建设用地的，由市（州）、县（市）人民政府组织自然资源等部门拟定农用地转用方案，分批次报原批准国土空间规划的机关或者其授权的机关批准。
完整前件与指定办理分支
-/
def check_818527fe48c0_26 : Rule :=
  ⟨"在国土空间规划确定的城市和村庄、集镇建设用地范围内，为实施规划而将永久基本农田以外的农用地转为建设用地的", "由市（州）、县（市）人民政府组织自然资源等部门拟定农用地转用方案，分批次报原批准国土空间规划的机关或者其授权的机关批准", .assignment⟩
theorem rule_818527fe48c0_26 (e : Evidence) :
    applyRule check_818527fe48c0_26 e = result check_818527fe48c0_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_818527fe48c0_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_818527fe48c0_26.response = .yes :=
  triggered_iff check_818527fe48c0_26 e
example : tests check_818527fe48c0_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第四十一条（节选）　违反本办法第二十三条第二款，企业未依法缴纳生育保险费的，按照有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_f642563e0525_41 : Rule :=
  ⟨"违反本办法第二十三条第二款，企业未依法缴纳生育保险费的", "按照有关法律、法规的规定处理", .referral⟩
theorem rule_f642563e0525_41 (e : Evidence) :
    applyRule check_f642563e0525_41 e = result check_f642563e0525_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f642563e0525_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f642563e0525_41.response = .yes :=
  triggered_iff check_f642563e0525_41 e
example : tests check_f642563e0525_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十八条（节选）　对违反《中华人民共和国集会游行示威法》和本实施办法的，依照《中华人民共和国集会游行示威法》第二十八条、第二十九条、第三十条、第三十一条、第三十二条、第三十三条规定处理。
完整前件与适用依据分支
-/
def check_2a25dc7ad2b1_28 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》和本实施办法的", "依照《中华人民共和国集会游行示威法》第二十八条、第二十九条、第三十条、第三十一条、第三十二条、第三十三条规定处理", .referral⟩
theorem rule_2a25dc7ad2b1_28 (e : Evidence) :
    applyRule check_2a25dc7ad2b1_28 e = result check_2a25dc7ad2b1_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a25dc7ad2b1_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a25dc7ad2b1_28.response = .yes :=
  triggered_iff check_2a25dc7ad2b1_28 e
example : tests check_2a25dc7ad2b1_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十条（节选）　民政部门对男女一方患有性病未经治愈的，不予办理结婚登记。
完整前件与排除分支
-/
def check_6af593f55ae3_10 : Rule :=
  ⟨"民政部门对男女一方患有性病未经治愈的", "不予办理结婚登记", .exclusion⟩
theorem rule_6af593f55ae3_10 (e : Evidence) :
    applyRule check_6af593f55ae3_10 e = result check_6af593f55ae3_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6af593f55ae3_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6af593f55ae3_10.response = .yes :=
  triggered_iff check_6af593f55ae3_10 e
example : tests check_6af593f55ae3_10 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十八条（节选）　过去省内有关规定与本条例相抵触的，按本条例规定执行。
完整前件与适用依据分支
-/
def check_bed2be018281_38 : Rule :=
  ⟨"过去省内有关规定与本条例相抵触的", "按本条例规定执行", .referral⟩
theorem rule_bed2be018281_38 (e : Evidence) :
    applyRule check_bed2be018281_38 e = result check_bed2be018281_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bed2be018281_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bed2be018281_38.response = .yes :=
  triggered_iff check_bed2be018281_38 e
example : tests check_bed2be018281_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第四十七条（节选）　违反本条例规定的情形，法律、法规已规定法律责任的，按照有关规定执行。
完整前件与适用依据分支
-/
def check_5ef15016643f_47 : Rule :=
  ⟨"违反本条例规定的情形，法律、法规已规定法律责任的", "按照有关规定执行", .referral⟩
theorem rule_5ef15016643f_47 (e : Evidence) :
    applyRule check_5ef15016643f_47 e = result check_5ef15016643f_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ef15016643f_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ef15016643f_47.response = .yes :=
  triggered_iff check_5ef15016643f_47 e
example : tests check_5ef15016643f_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第四十九条（节选）　违反本条例规定，法律服务机构和法律援助人员无正当理由不履行法律援助义务的，由司法行政部门或者有关行业组织依据有关规定进行处理。
完整前件与指定办理分支
-/
def check_b04da6b8ebff_49 : Rule :=
  ⟨"违反本条例规定，法律服务机构和法律援助人员无正当理由不履行法律援助义务的", "由司法行政部门或者有关行业组织依据有关规定进行处理", .assignment⟩
theorem rule_b04da6b8ebff_49 (e : Evidence) :
    applyRule check_b04da6b8ebff_49 e = result check_b04da6b8ebff_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b04da6b8ebff_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b04da6b8ebff_49.response = .yes :=
  triggered_iff check_b04da6b8ebff_49 e
example : tests check_b04da6b8ebff_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第十四条（节选）　对于违反流动人口计划生育工作管理规定的，依据国家《流动人口计划生育工作管理办法》和《吉林省计划生育条例》等有关法律法规的规定处理。
完整前件与适用依据分支
-/
def check_8531d98ee642_14 : Rule :=
  ⟨"对于违反流动人口计划生育工作管理规定的", "依据国家《流动人口计划生育工作管理办法》和《吉林省计划生育条例》等有关法律法规的规定处理", .referral⟩
theorem rule_8531d98ee642_14 (e : Evidence) :
    applyRule check_8531d98ee642_14 e = result check_8531d98ee642_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8531d98ee642_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8531d98ee642_14.response = .yes :=
  triggered_iff check_8531d98ee642_14 e
example : tests check_8531d98ee642_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第二十条（节选）　违反本条例第十一条、第十二条第一款规定的，由民族事务管理部门暂扣或者收回清真标识。
完整前件与指定办理分支
-/
def check_218f4dce1bfa_20 : Rule :=
  ⟨"违反本条例第十一条、第十二条第一款规定的", "由民族事务管理部门暂扣或者收回清真标识", .assignment⟩
theorem rule_218f4dce1bfa_20 (e : Evidence) :
    applyRule check_218f4dce1bfa_20 e = result check_218f4dce1bfa_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_218f4dce1bfa_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_218f4dce1bfa_20.response = .yes :=
  triggered_iff check_218f4dce1bfa_20 e
example : tests check_218f4dce1bfa_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第四十四条（节选）　违反本条例有关勘查管理规定的，按国家有关规定处理。
完整前件与适用依据分支
-/
def check_14d6367da2ce_44 : Rule :=
  ⟨"违反本条例有关勘查管理规定的", "按国家有关规定处理", .referral⟩
theorem rule_14d6367da2ce_44 (e : Evidence) :
    applyRule check_14d6367da2ce_44 e = result check_14d6367da2ce_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14d6367da2ce_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14d6367da2ce_44.response = .yes :=
  triggered_iff check_14d6367da2ce_44 e
example : tests check_14d6367da2ce_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第三十条（节选）　行政复议机关责令被申请人重新作出具体行政行为，被申请人违反行政复议法的规定，以同一事实和理由作出与原具体行政行为相同或者基本相同的具体行政行为的，行政复议机关可以直接作出撤销决定。
完整前件与可选分支
-/
def check_f7e7571aa064_30 : Rule :=
  ⟨"行政复议机关责令被申请人重新作出具体行政行为，被申请人违反行政复议法的规定，以同一事实和理由作出与原具体行政行为相同或者基本相同的具体行政行为的", "行政复议机关可以直接作出撤销决定", .option⟩
theorem rule_f7e7571aa064_30 (e : Evidence) :
    applyRule check_f7e7571aa064_30 e = result check_f7e7571aa064_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7e7571aa064_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7e7571aa064_30.response = .yes :=
  triggered_iff check_f7e7571aa064_30 e
example : tests check_f7e7571aa064_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第四十六条（节选）　违反本条例，未经许可或者没有车辆营运证从事道路运输的，交通运输主管部门可以暂扣违法经营的车辆。
完整前件与可选分支
-/
def check_116a26f32e0c_46 : Rule :=
  ⟨"违反本条例，未经许可或者没有车辆营运证从事道路运输的", "交通运输主管部门可以暂扣违法经营的车辆", .option⟩
theorem rule_116a26f32e0c_46 (e : Evidence) :
    applyRule check_116a26f32e0c_46 e = result check_116a26f32e0c_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_116a26f32e0c_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_116a26f32e0c_46.response = .yes :=
  triggered_iff check_116a26f32e0c_46 e
example : tests check_116a26f32e0c_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十六条（节选）　违反河道和水库大坝的安全管理的，依照国家和省有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_b7f3355d82a7_46 : Rule :=
  ⟨"违反河道和水库大坝的安全管理的", "依照国家和省有关法律、法规的规定处理", .referral⟩
theorem rule_b7f3355d82a7_46 (e : Evidence) :
    applyRule check_b7f3355d82a7_46 e = result check_b7f3355d82a7_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7f3355d82a7_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7f3355d82a7_46.response = .yes :=
  triggered_iff check_b7f3355d82a7_46 e
example : tests check_b7f3355d82a7_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第二十八条（节选）　违反本条例第九条、第十八条规定，申报材料弄虚作假的，不予评审、认定，或者予以撤销。
完整前件与排除分支
-/
def check_fbe185460fad_28 : Rule :=
  ⟨"违反本条例第九条、第十八条规定，申报材料弄虚作假的", "不予评审、认定，或者予以撤销", .exclusion⟩
theorem rule_fbe185460fad_28 (e : Evidence) :
    applyRule check_fbe185460fad_28 e = result check_fbe185460fad_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbe185460fad_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbe185460fad_28.response = .yes :=
  triggered_iff check_fbe185460fad_28 e
example : tests check_fbe185460fad_28 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
