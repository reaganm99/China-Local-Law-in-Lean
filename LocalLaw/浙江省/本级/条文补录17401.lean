import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第三十五条（节选）　利用本单位的物质技术条件完成的科技成果，项目完成单位与科技成果完成人以协议形式对科技成果的有关权益归属作出约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_5ba7229fe39b_35 : Rule :=
  ⟨"利用本单位的物质技术条件完成的科技成果，项目完成单位与科技成果完成人以协议形式对科技成果的有关权益归属作出约定的", "从其约定", .referral⟩
theorem rule_5ba7229fe39b_35 (e : Evidence) :
    applyRule check_5ba7229fe39b_35 e = result check_5ba7229fe39b_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ba7229fe39b_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ba7229fe39b_35.response = .yes :=
  triggered_iff check_5ba7229fe39b_35 e
example : tests check_5ba7229fe39b_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第四十八条（节选）　公共数据主管部门及其工作人员在公共数据发展和管理工作中，不履行或者不正确履行本条例规定的职责，造成危害后果或者不良影响的，或者存在其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_45e0a4ea979f_48 : Rule :=
  ⟨"公共数据主管部门及其工作人员在公共数据发展和管理工作中，不履行或者不正确履行本条例规定的职责，造成危害后果或者不良影响的，或者存在其他玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关对负有责任的领导人员和直接责任人员依法给予处理", .assignment⟩
theorem rule_45e0a4ea979f_48 (e : Evidence) :
    applyRule check_45e0a4ea979f_48 e = result check_45e0a4ea979f_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45e0a4ea979f_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45e0a4ea979f_48.response = .yes :=
  triggered_iff check_45e0a4ea979f_48 e
example : tests check_45e0a4ea979f_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第三十四条（节选）　违反本条例规定，侵占或者无偿调拨农业技术推广机构的试验基地、生产资料和其他财产的，由上一级人民政府或者农业技术推广部门责令退还或者赔偿，并可对有关责任人员给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f05d2daff2d5_34 : Rule :=
  ⟨"违反本条例规定，侵占或者无偿调拨农业技术推广机构的试验基地、生产资料和其他财产的", "由上一级人民政府或者农业技术推广部门责令退还或者赔偿，并可对有关责任人员给予处分", .assignment⟩
theorem rule_f05d2daff2d5_34 (e : Evidence) :
    applyRule check_f05d2daff2d5_34 e = result check_f05d2daff2d5_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f05d2daff2d5_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f05d2daff2d5_34.response = .yes :=
  triggered_iff check_f05d2daff2d5_34 e
example : tests check_f05d2daff2d5_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第三十九条（节选）　未参加工伤保险的，由企业依照国家和省有关规定，对矿山事故中伤亡的职工给予抚恤、补偿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_faaa796157c7_39 : Rule :=
  ⟨"未参加工伤保险的", "由企业依照国家和省有关规定，对矿山事故中伤亡的职工给予抚恤、补偿", .assignment⟩
theorem rule_faaa796157c7_39 (e : Evidence) :
    applyRule check_faaa796157c7_39 e = result check_faaa796157c7_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_faaa796157c7_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_faaa796157c7_39.response = .yes :=
  triggered_iff check_faaa796157c7_39 e
example : tests check_faaa796157c7_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第三十七条（节选）　保修期满后，按照国家和省有关规定在物业专项维修资金中列支。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3c86310b273e_37 : Rule :=
  ⟨"保修期满后", "按照国家和省有关规定在物业专项维修资金中列支", .referral⟩
theorem rule_3c86310b273e_37 (e : Evidence) :
    applyRule check_3c86310b273e_37 e = result check_3c86310b273e_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3c86310b273e_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3c86310b273e_37.response = .yes :=
  triggered_iff check_3c86310b273e_37 e
example : tests check_3c86310b273e_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三十九条（节选）　非居民燃气用户与管道燃气经营企业另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_f8c3d578aea2_39 : Rule :=
  ⟨"非居民燃气用户与管道燃气经营企业另有约定的", "从其约定", .referral⟩
theorem rule_f8c3d578aea2_39 (e : Evidence) :
    applyRule check_f8c3d578aea2_39 e = result check_f8c3d578aea2_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8c3d578aea2_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8c3d578aea2_39.response = .yes :=
  triggered_iff check_f8c3d578aea2_39 e
example : tests check_f8c3d578aea2_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第二十九条（节选）　吸毒成瘾人员符合强制隔离戒毒法定情形的，由查处违法行为的公安机关作出强制隔离戒毒决定，并送交强制隔离戒毒场所执行；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_45cded9256a2_29 : Rule :=
  ⟨"吸毒成瘾人员符合强制隔离戒毒法定情形的", "由查处违法行为的公安机关作出强制隔离戒毒决定，并送交强制隔离戒毒场所执行", .assignment⟩
theorem rule_45cded9256a2_29 (e : Evidence) :
    applyRule check_45cded9256a2_29 e = result check_45cded9256a2_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45cded9256a2_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45cded9256a2_29.response = .yes :=
  triggered_iff check_45cded9256a2_29 e
example : tests check_45cded9256a2_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第三十条（节选）　设区的市、县（市、区）综合行政执法部门经法定程序被赋予城镇规划管理相关行政处罚职责的，由其具体负责城镇违法建筑处置工作。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_da4b94333363_30 : Rule :=
  ⟨"设区的市、县（市、区）综合行政执法部门经法定程序被赋予城镇规划管理相关行政处罚职责的", "由其具体负责城镇违法建筑处置工作", .assignment⟩
theorem rule_da4b94333363_30 (e : Evidence) :
    applyRule check_da4b94333363_30 e = result check_da4b94333363_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da4b94333363_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da4b94333363_30.response = .yes :=
  triggered_iff check_da4b94333363_30 e
example : tests check_da4b94333363_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第二十七条（节选）　有效期届满后，按照本规定进行登记管理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e8f2963ffbec_27 : Rule :=
  ⟨"有效期届满后", "按照本规定进行登记管理", .referral⟩
theorem rule_e8f2963ffbec_27 (e : Evidence) :
    applyRule check_e8f2963ffbec_27 e = result check_e8f2963ffbec_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8f2963ffbec_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8f2963ffbec_27.response = .yes :=
  triggered_iff check_e8f2963ffbec_27 e
example : tests check_e8f2963ffbec_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
