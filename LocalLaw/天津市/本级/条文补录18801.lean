import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十八条（节选）　具体办法由市药监部门和市中医药主管部门共同制定。
事项与原文指定办理方
-/
def check_fe8bfe3d2452_28 : Rule :=
  ⟨"具体办法", "由市药监部门和市中医药主管部门共同制定", .assignment⟩
theorem rule_fe8bfe3d2452_28 (e : Evidence) :
    applyRule check_fe8bfe3d2452_28 e = result check_fe8bfe3d2452_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe8bfe3d2452_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe8bfe3d2452_28.response = .yes :=
  triggered_iff check_fe8bfe3d2452_28 e
example : tests check_fe8bfe3d2452_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十三条（节选）　使用高射炮、火箭发射装置等从事人工影响天气作业人员的名单，由所在地的气象主管机构抄送同级公安机关备案。
事项与原文指定办理方
-/
def check_f6cb13ad1e55_13 : Rule :=
  ⟨"使用高射炮、火箭发射装置等从事人工影响天气作业人员的名单，", "由所在地的气象主管机构抄送同级公安机关备案", .assignment⟩
theorem rule_f6cb13ad1e55_13 (e : Evidence) :
    applyRule check_f6cb13ad1e55_13 e = result check_f6cb13ad1e55_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f6cb13ad1e55_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f6cb13ad1e55_13.response = .yes :=
  triggered_iff check_f6cb13ad1e55_13 e
example : tests check_f6cb13ad1e55_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第四十八条（节选）　区公路管理部门负责制定乡道、村道的建设、养护年度计划，由乡镇人民政府、街道办事处组织实施。
事项与原文指定办理方
-/
def check_14204e7dde11_48 : Rule :=
  ⟨"区公路管理部门负责制定乡道、村道的建设、养护年度计划，", "由乡镇人民政府、街道办事处组织实施", .assignment⟩
theorem rule_14204e7dde11_48 (e : Evidence) :
    applyRule check_14204e7dde11_48 e = result check_14204e7dde11_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14204e7dde11_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14204e7dde11_48.response = .yes :=
  triggered_iff check_14204e7dde11_48 e
example : tests check_14204e7dde11_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第三条（节选）　区人民代表大会代表和乡、民族乡、镇人民代表大会代表，由选民直接选举。
事项与原文指定办理方
-/
def check_6c08b68ed8d9_3 : Rule :=
  ⟨"区人民代表大会代表和乡、民族乡、镇人民代表大会代表，", "由选民直接选举", .assignment⟩
theorem rule_6c08b68ed8d9_3 (e : Evidence) :
    applyRule check_6c08b68ed8d9_3 e = result check_6c08b68ed8d9_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c08b68ed8d9_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c08b68ed8d9_3.response = .yes :=
  triggered_iff check_6c08b68ed8d9_3 e
example : tests check_6c08b68ed8d9_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第七十条（节选）　本条例规定的行政处罚由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。
事项与原文指定办理方
-/
def check_7628bfb9f148_70 : Rule :=
  ⟨"本条例规定的行政处罚", "由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定", .assignment⟩
theorem rule_7628bfb9f148_70 (e : Evidence) :
    applyRule check_7628bfb9f148_70 e = result check_7628bfb9f148_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7628bfb9f148_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7628bfb9f148_70.response = .yes :=
  triggered_iff check_7628bfb9f148_70 e
example : tests check_7628bfb9f148_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五十八条（节选）　违反本条例规定，在筹备设立期内或者经批准的延长期内未完成筹备设立事项的宗教活动场所，由批准机关撤销其设立许可。
事项与原文指定办理方
-/
def check_8b3b780d39d7_58 : Rule :=
  ⟨"违反本条例规定，在筹备设立期内或者经批准的延长期内未完成筹备设立事项的宗教活动场所，", "由批准机关撤销其设立许可", .assignment⟩
theorem rule_8b3b780d39d7_58 (e : Evidence) :
    applyRule check_8b3b780d39d7_58 e = result check_8b3b780d39d7_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b3b780d39d7_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b3b780d39d7_58.response = .yes :=
  triggered_iff check_8b3b780d39d7_58 e
example : tests check_8b3b780d39d7_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第六条（节选）　市和区农业、林业行政主管部门分别主管本行政区域内农业、林业植物保护工作，具体监督管理工作由其所属的植物保护机构负责。
事项与原文指定办理方
-/
def check_ecb1b01eda90_6 : Rule :=
  ⟨"市和区农业、林业行政主管部门分别主管本行政区域内农业、林业植物保护工作，具体监督管理工作", "由其所属的植物保护机构负责", .assignment⟩
theorem rule_ecb1b01eda90_6 (e : Evidence) :
    applyRule check_ecb1b01eda90_6 e = result check_ecb1b01eda90_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ecb1b01eda90_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ecb1b01eda90_6.response = .yes :=
  triggered_iff check_ecb1b01eda90_6 e
example : tests check_ecb1b01eda90_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第四十四条（节选）　已建成的不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼油、电镀、农药等生产项目，由区人民政府按照国务院有关规定责令关闭。
事项与原文指定办理方
-/
def check_6796228f520e_44 : Rule :=
  ⟨"已建成的不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼油、电镀、农药等生产项目，", "由区人民政府按照国务院有关规定责令关闭", .assignment⟩
theorem rule_6796228f520e_44 (e : Evidence) :
    applyRule check_6796228f520e_44 e = result check_6796228f520e_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6796228f520e_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6796228f520e_44.response = .yes :=
  triggered_iff check_6796228f520e_44 e
example : tests check_6796228f520e_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第六十七条（节选）　本章规定的行政处罚，由负责特种设备安全监督管理的部门依照规定职权和法定程序实施。
事项与原文指定办理方
-/
def check_d171608ee244_67 : Rule :=
  ⟨"本章规定的行政处罚，", "由负责特种设备安全监督管理的部门依照规定职权和法定程序实施", .assignment⟩
theorem rule_d171608ee244_67 (e : Evidence) :
    applyRule check_d171608ee244_67 e = result check_d171608ee244_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d171608ee244_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d171608ee244_67.response = .yes :=
  triggered_iff check_d171608ee244_67 e
example : tests check_d171608ee244_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第九条（节选）　驻津部队的献血工作，由市人民政府会同有关驻津部队依据《献血法》提出具体办法。
事项与原文指定办理方
-/
def check_56e5d664e1ad_9 : Rule :=
  ⟨"驻津部队的献血工作，", "由市人民政府会同有关驻津部队依据《献血法》提出具体办法", .assignment⟩
theorem rule_56e5d664e1ad_9 (e : Evidence) :
    applyRule check_56e5d664e1ad_9 e = result check_56e5d664e1ad_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56e5d664e1ad_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56e5d664e1ad_9.response = .yes :=
  triggered_iff check_56e5d664e1ad_9 e
example : tests check_56e5d664e1ad_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第四十六条（节选）　违反本条例规定，受到行政处罚的组织和个人，由有关部门按照规定，将相关信息纳入信用信息共享平台和市场主体信用信息公示系统，依法实施惩戒。
事项与原文指定办理方
-/
def check_73ae437a02ae_46 : Rule :=
  ⟨"违反本条例规定，受到行政处罚的组织和个人，", "由有关部门按照规定，将相关信息纳入信用信息共享平台和市场主体信用信息公示系统，依法实施惩戒", .assignment⟩
theorem rule_73ae437a02ae_46 (e : Evidence) :
    applyRule check_73ae437a02ae_46 e = result check_73ae437a02ae_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73ae437a02ae_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73ae437a02ae_46.response = .yes :=
  triggered_iff check_73ae437a02ae_46 e
example : tests check_73ae437a02ae_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第六十五条（节选）　本条例第五十五条、第五十七条至第六十四条规定的行政处罚，由城市管理主管部门、林业行政主管部门依照职权分别实施。
事项与原文指定办理方
-/
def check_99faa2112e8c_65 : Rule :=
  ⟨"本条例第五十五条、第五十七条至第六十四条规定的行政处罚，", "由城市管理主管部门、林业行政主管部门依照职权分别实施", .assignment⟩
theorem rule_99faa2112e8c_65 (e : Evidence) :
    applyRule check_99faa2112e8c_65 e = result check_99faa2112e8c_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99faa2112e8c_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99faa2112e8c_65.response = .yes :=
  triggered_iff check_99faa2112e8c_65 e
example : tests check_99faa2112e8c_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
