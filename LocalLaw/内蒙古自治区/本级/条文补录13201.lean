import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第二十一条（节选）　适龄公民和义务植树的组织实施单位没有按照规定完成义务植树任务的，依照国家和自治区的有关规定办理。
完整前件与适用依据分支
-/
def check_8070c128766c_21 : Rule :=
  ⟨"适龄公民和义务植树的组织实施单位没有按照规定完成义务植树任务的", "依照国家和自治区的有关规定办理", .referral⟩
theorem rule_8070c128766c_21 (e : Evidence) :
    applyRule check_8070c128766c_21 e = result check_8070c128766c_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8070c128766c_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8070c128766c_21.response = .yes :=
  triggered_iff check_8070c128766c_21 e
example : tests check_8070c128766c_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三十七条（节选）　实行登记管理的农牧业机械，达到国家规定的报废标准的，由农机监理机构注销其牌证。
完整前件与指定办理分支
-/
def check_f030eb92fbd2_37 : Rule :=
  ⟨"实行登记管理的农牧业机械，达到国家规定的报废标准的", "由农机监理机构注销其牌证", .assignment⟩
theorem rule_f030eb92fbd2_37 (e : Evidence) :
    applyRule check_f030eb92fbd2_37 e = result check_f030eb92fbd2_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f030eb92fbd2_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f030eb92fbd2_37.response = .yes :=
  triggered_iff check_f030eb92fbd2_37 e
example : tests check_f030eb92fbd2_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第十九条（节选）　苏木乡镇人民政府、街道办事处和基层综合行政执法机构及其工作人员违反本条例规定的，按照《内蒙古自治区行政执法监督条例》的有关规定处理。
完整前件与适用依据分支
-/
def check_498c1b783817_19 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处和基层综合行政执法机构及其工作人员违反本条例规定的", "按照《内蒙古自治区行政执法监督条例》的有关规定处理", .referral⟩
theorem rule_498c1b783817_19 (e : Evidence) :
    applyRule check_498c1b783817_19 e = result check_498c1b783817_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_498c1b783817_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_498c1b783817_19.response = .yes :=
  triggered_iff check_498c1b783817_19 e
example : tests check_498c1b783817_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第三十八条（节选）　青苗能够如期收获的，不予补偿。
完整前件与排除分支
-/
def check_6e04ed47fe64_38 : Rule :=
  ⟨"青苗能够如期收获的", "不予补偿", .exclusion⟩
theorem rule_6e04ed47fe64_38 (e : Evidence) :
    applyRule check_6e04ed47fe64_38 e = result check_6e04ed47fe64_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6e04ed47fe64_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6e04ed47fe64_38.response = .yes :=
  triggered_iff check_6e04ed47fe64_38 e
example : tests check_6e04ed47fe64_38 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第四十条（节选）　被征收土地所有权人、使用权人拒不交地、搬迁的，旗县级以上人民政府应当作出限期交地决定或者限期搬迁决定。
完整前件与应办分支
-/
def check_6e04ed47fe64_40 : Rule :=
  ⟨"被征收土地所有权人、使用权人拒不交地、搬迁的", "旗县级以上人民政府应当作出限期交地决定或者限期搬迁决定", .duty⟩
theorem rule_6e04ed47fe64_40 (e : Evidence) :
    applyRule check_6e04ed47fe64_40 e = result check_6e04ed47fe64_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6e04ed47fe64_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6e04ed47fe64_40.response = .yes :=
  triggered_iff check_6e04ed47fe64_40 e
example : tests check_6e04ed47fe64_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第十九条（节选）　登记参加选举的嘎查村民在选举期间不在本嘎查村，嘎查村民选举委员会依法告知后，在规定期限内未表示参加选举的，不列入参加选举的嘎查村民名单。
完整前件与排除分支
-/
def check_701d4899eb57_19 : Rule :=
  ⟨"登记参加选举的嘎查村民在选举期间不在本嘎查村，嘎查村民选举委员会依法告知后，在规定期限内未表示参加选举的", "不列入参加选举的嘎查村民名单", .exclusion⟩
theorem rule_701d4899eb57_19 (e : Evidence) :
    applyRule check_701d4899eb57_19 e = result check_701d4899eb57_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_701d4899eb57_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_701d4899eb57_19.response = .yes :=
  triggered_iff check_701d4899eb57_19 e
example : tests check_701d4899eb57_19 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第四十五条（节选）　违反本条例规定，国家法律、法规已做出规定的，从其规定。
完整前件与适用依据分支
-/
def check_4b2772e0d3f8_45 : Rule :=
  ⟨"违反本条例规定，国家法律、法规已做出规定的", "从其规定", .referral⟩
theorem rule_4b2772e0d3f8_45 (e : Evidence) :
    applyRule check_4b2772e0d3f8_45 e = result check_4b2772e0d3f8_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b2772e0d3f8_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b2772e0d3f8_45.response = .yes :=
  triggered_iff check_4b2772e0d3f8_45 e
example : tests check_4b2772e0d3f8_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用《中华人民共和国文物保护法》和《内蒙古自治区文物保护条例》的有关规定。
完整前件与适用依据分支
-/
def check_6aff1fe5dfaf_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用《中华人民共和国文物保护法》和《内蒙古自治区文物保护条例》的有关规定", .referral⟩
theorem rule_6aff1fe5dfaf_3 (e : Evidence) :
    applyRule check_6aff1fe5dfaf_3 e = result check_6aff1fe5dfaf_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6aff1fe5dfaf_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6aff1fe5dfaf_3.response = .yes :=
  triggered_iff check_6aff1fe5dfaf_3 e
example : tests check_6aff1fe5dfaf_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第六条（节选）　未设立人民代表大会财政经济委员会的，由人民代表大会常务委员会财政经济工作机构或者其他负责预算审查监督工作的机构提出意见。
完整前件与指定办理分支
-/
def check_2d1d29bf5950_6 : Rule :=
  ⟨"未设立人民代表大会财政经济委员会的", "由人民代表大会常务委员会财政经济工作机构或者其他负责预算审查监督工作的机构提出意见", .assignment⟩
theorem rule_2d1d29bf5950_6 (e : Evidence) :
    applyRule check_2d1d29bf5950_6 e = result check_2d1d29bf5950_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d1d29bf5950_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d1d29bf5950_6.response = .yes :=
  triggered_iff check_2d1d29bf5950_6 e
example : tests check_2d1d29bf5950_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
