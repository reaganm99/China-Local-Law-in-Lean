import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四十六条（节选）　股权转让时，按照相关规定计算缴纳个人所得税。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_4624ad00a18e_46 : Rule :=
  ⟨"股权转让时", "按照相关规定计算缴纳个人所得税", .referral⟩
theorem rule_4624ad00a18e_46 (e : Evidence) :
    applyRule check_4624ad00a18e_46 e = result check_4624ad00a18e_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4624ad00a18e_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4624ad00a18e_46.response = .yes :=
  triggered_iff check_4624ad00a18e_46 e
example : tests check_4624ad00a18e_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第四十一条（节选）　国家机关工作人员在保健用品监督管理工作中滥用职权、玩忽职守、徇私舞弊的，尚不构成犯罪的，由行政主管部门或者行政监察部门依法给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ab354f853351_41 : Rule :=
  ⟨"国家机关工作人员在保健用品监督管理工作中滥用职权、玩忽职守、徇私舞弊的，尚不构成犯罪的", "由行政主管部门或者行政监察部门依法给予处分", .assignment⟩
theorem rule_ab354f853351_41 (e : Evidence) :
    applyRule check_ab354f853351_41 e = result check_ab354f853351_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ab354f853351_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ab354f853351_41.response = .yes :=
  triggered_iff check_ab354f853351_41 e
example : tests check_ab354f853351_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三十八条（节选）　双方都有过错的，由双方分别承担各自应负的违约责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4d9ebb1a4ac5_38 : Rule :=
  ⟨"双方都有过错的", "由双方分别承担各自应负的违约责任", .assignment⟩
theorem rule_4d9ebb1a4ac5_38 (e : Evidence) :
    applyRule check_4d9ebb1a4ac5_38 e = result check_4d9ebb1a4ac5_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d9ebb1a4ac5_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d9ebb1a4ac5_38.response = .yes :=
  triggered_iff check_4d9ebb1a4ac5_38 e
example : tests check_4d9ebb1a4ac5_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十六条（节选）　归侨、侨眷合法权益受到侵害时，被侵害人有权要求主管部门依法处理，或者依法向人民法院提起诉讼。
条件或办理时点对应的完整前件与行权分支
-/
def check_76896c41a232_26 : Rule :=
  ⟨"归侨、侨眷合法权益受到侵害时", "被侵害人有权要求主管部门依法处理，或者依法向人民法院提起诉讼", .right⟩
theorem rule_76896c41a232_26 (e : Evidence) :
    applyRule check_76896c41a232_26 e = result check_76896c41a232_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76896c41a232_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76896c41a232_26.response = .yes :=
  triggered_iff check_76896c41a232_26 e
example : tests check_76896c41a232_26 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第四十四条（节选）　矿山建设工程安全设施的设计未经劳动行政部门审查或者审查后依据规定提出的意见被采纳之前擅自施工的，或已经批准的矿山建设工程安全设施设计，经过修改未报劳动行政部门重新审查就施工的，由劳动行政部门会同有关部门责令停止施工。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6661b50fcd3a_44 : Rule :=
  ⟨"矿山建设工程安全设施的设计未经劳动行政部门审查或者审查后依据规定提出的意见被采纳之前擅自施工的，或已经批准的矿山建设工程安全设施设计，经过修改未报劳动行政部门重新审查就施工的", "由劳动行政部门会同有关部门责令停止施工", .assignment⟩
theorem rule_6661b50fcd3a_44 (e : Evidence) :
    applyRule check_6661b50fcd3a_44 e = result check_6661b50fcd3a_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6661b50fcd3a_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6661b50fcd3a_44.response = .yes :=
  triggered_iff check_6661b50fcd3a_44 e
example : tests check_6661b50fcd3a_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十二条（节选）　拒不服从的，由公安机关协助执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_788e56ce49a4_32 : Rule :=
  ⟨"拒不服从的", "由公安机关协助执行", .assignment⟩
theorem rule_788e56ce49a4_32 (e : Evidence) :
    applyRule check_788e56ce49a4_32 e = result check_788e56ce49a4_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_788e56ce49a4_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_788e56ce49a4_32.response = .yes :=
  triggered_iff check_788e56ce49a4_32 e
example : tests check_788e56ce49a4_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第四十九条（节选）　构成违反治安管理行为的，由公安机关依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7844bf58a150_49 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_7844bf58a150_49 (e : Evidence) :
    applyRule check_7844bf58a150_49 e = result check_7844bf58a150_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7844bf58a150_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7844bf58a150_49.response = .yes :=
  triggered_iff check_7844bf58a150_49 e
example : tests check_7844bf58a150_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十九条（节选）　乡（镇）村公共设施、公益事业等建设，须经乡（镇）人民政府审核、县级人民政府建设行政主管部门审查同意并出具村镇规划选址意见书后，建设单位方可依法向县级人民政府土地管理部门申请用地，经县级以上人民政府批准后，由土地管理部门划拨土地。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_19385eb33238_19 : Rule :=
  ⟨"乡（镇）村公共设施、公益事业等建设，须经乡（镇）人民政府审核、县级人民政府建设行政主管部门审查同意并出具村镇规划选址意见书后，建设单位方可依法向县级人民政府土地管理部门申请用地，经县级以上人民政府批准后", "由土地管理部门划拨土地", .assignment⟩
theorem rule_19385eb33238_19 (e : Evidence) :
    applyRule check_19385eb33238_19 e = result check_19385eb33238_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_19385eb33238_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_19385eb33238_19.response = .yes :=
  triggered_iff check_19385eb33238_19 e
example : tests check_19385eb33238_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第二十条（节选）　无法进行彻底除害处理的，应当停止调运、责令改变用途、控制使用或者就地销毁，所需费用由调入单位或者个人承担。
条件或办理时点对应的完整前件与应办分支
-/
def check_49e360636412_20 : Rule :=
  ⟨"无法进行彻底除害处理的", "应当停止调运、责令改变用途、控制使用或者就地销毁，所需费用由调入单位或者个人承担", .duty⟩
theorem rule_49e360636412_20 (e : Evidence) :
    applyRule check_49e360636412_20 e = result check_49e360636412_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49e360636412_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49e360636412_20.response = .yes :=
  triggered_iff check_49e360636412_20 e
example : tests check_49e360636412_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第二十五条（节选）　农民个人自繁自用的常规种子有剩余的，可以在当地集贸市场上出售、串换，不需要办理林木种子生产经营许可证。
条件或办理时点对应的完整前件与可选分支
-/
def check_5ef15016643f_25 : Rule :=
  ⟨"农民个人自繁自用的常规种子有剩余的", "可以在当地集贸市场上出售、串换，不需要办理林木种子生产经营许可证", .option⟩
theorem rule_5ef15016643f_25 (e : Evidence) :
    applyRule check_5ef15016643f_25 e = result check_5ef15016643f_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ef15016643f_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ef15016643f_25.response = .yes :=
  triggered_iff check_5ef15016643f_25 e
example : tests check_5ef15016643f_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十七条（节选）　确实无力负担的，由当地县级人民政府承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_016e878c4211_47 : Rule :=
  ⟨"确实无力负担的", "由当地县级人民政府承担", .assignment⟩
theorem rule_016e878c4211_47 (e : Evidence) :
    applyRule check_016e878c4211_47 e = result check_016e878c4211_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_016e878c4211_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_016e878c4211_47.response = .yes :=
  triggered_iff check_016e878c4211_47 e
example : tests check_016e878c4211_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第三十五条（节选）　县级以上人民政府水行政主管部门设立水电管理机构的，由水电管理机构决定和执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a85a2dc4d327_35 : Rule :=
  ⟨"县级以上人民政府水行政主管部门设立水电管理机构的", "由水电管理机构决定和执行", .assignment⟩
theorem rule_a85a2dc4d327_35 (e : Evidence) :
    applyRule check_a85a2dc4d327_35 e = result check_a85a2dc4d327_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a85a2dc4d327_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a85a2dc4d327_35.response = .yes :=
  triggered_iff check_a85a2dc4d327_35 e
example : tests check_a85a2dc4d327_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第三十六条（节选）　拒不清理的，由当地人民政府渔业行政主管部门组织清理，清理费用由建设单位承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_cd30c5ab4628_36 : Rule :=
  ⟨"拒不清理的", "由当地人民政府渔业行政主管部门组织清理，清理费用由建设单位承担", .assignment⟩
theorem rule_cd30c5ab4628_36 (e : Evidence) :
    applyRule check_cd30c5ab4628_36 e = result check_cd30c5ab4628_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd30c5ab4628_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd30c5ab4628_36.response = .yes :=
  triggered_iff check_cd30c5ab4628_36 e
example : tests check_cd30c5ab4628_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第五十二条（节选）　违反本条例规定，生猪定点屠宰厂被吊销生猪定点屠宰证书的，设区的市级人民政府应当收回生猪定点屠宰标志牌。
条件或办理时点对应的完整前件与应办分支
-/
def check_4345d502c9a6_52 : Rule :=
  ⟨"违反本条例规定，生猪定点屠宰厂被吊销生猪定点屠宰证书的", "设区的市级人民政府应当收回生猪定点屠宰标志牌", .duty⟩
theorem rule_4345d502c9a6_52 (e : Evidence) :
    applyRule check_4345d502c9a6_52 e = result check_4345d502c9a6_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4345d502c9a6_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4345d502c9a6_52.response = .yes :=
  triggered_iff check_4345d502c9a6_52 e
example : tests check_4345d502c9a6_52 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十七条（节选）　吸毒成瘾人员被依法决定强制隔离戒毒的，由作出决定的公安机关送交强制隔离戒毒所执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d544f69c1a05_27 : Rule :=
  ⟨"吸毒成瘾人员被依法决定强制隔离戒毒的", "由作出决定的公安机关送交强制隔离戒毒所执行", .assignment⟩
theorem rule_d544f69c1a05_27 (e : Evidence) :
    applyRule check_d544f69c1a05_27 e = result check_d544f69c1a05_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d544f69c1a05_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d544f69c1a05_27.response = .yes :=
  triggered_iff check_d544f69c1a05_27 e
example : tests check_d544f69c1a05_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第三十六条（节选）　违反本条例第七条第四款规定，公路、铁路、水上、航空、城市轨道交通和邮政、快递、物流等经营单位以及娱乐场所和旅馆、洗浴、会所、茶馆、酒吧、网吧等场所，未在显著位置设立禁毒警示标识，公布举报方式的，由公安机关责令改正，给予警告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d544f69c1a05_36 : Rule :=
  ⟨"违反本条例第七条第四款规定，公路、铁路、水上、航空、城市轨道交通和邮政、快递、物流等经营单位以及娱乐场所和旅馆、洗浴、会所、茶馆、酒吧、网吧等场所，未在显著位置设立禁毒警示标识，公布举报方式的", "由公安机关责令改正，给予警告", .assignment⟩
theorem rule_d544f69c1a05_36 (e : Evidence) :
    applyRule check_d544f69c1a05_36 e = result check_d544f69c1a05_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d544f69c1a05_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d544f69c1a05_36.response = .yes :=
  triggered_iff check_d544f69c1a05_36 e
example : tests check_d544f69c1a05_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
