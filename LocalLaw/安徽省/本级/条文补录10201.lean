import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第二十六条（节选）　违反本条例第十四条规定，经营者不执行政府定价或者政府指导价的，由价格行政主管部门依据《中华人民共和国价格法》的有关规定进行处罚。
同版引条前件
-/
def check_638c84fa5d80_26 : Rule :=
  ⟨⟨"638c84fa5d80", 14, 0, 0⟩, "经营者不执行政府定价或者政府指导价的，由价格行政主管部门依据《中华人民共和国价格法》的有关规定进行处罚"⟩
theorem rule_638c84fa5d80_26 (e : Evidence) :
    review check_638c84fa5d80_26 e = .triggerMatched ↔
      e.basis = check_638c84fa5d80_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_638c84fa5d80_26.remainder = .yes :=
  trigger_iff check_638c84fa5d80_26 e
example : tests check_638c84fa5d80_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第三十五条（节选）　违反本条例第二十一条规定，水泥、预拌混凝土、预拌砂浆生产企业以不合格产品冒充合格产品的，依照有关法律、法规规定予以处罚。
同版引条前件
-/
def check_ac211aa3058c_35 : Rule :=
  ⟨⟨"ac211aa3058c", 21, 0, 0⟩, "水泥、预拌混凝土、预拌砂浆生产企业以不合格产品冒充合格产品的，依照有关法律、法规规定予以处罚"⟩
theorem rule_ac211aa3058c_35 (e : Evidence) :
    review check_ac211aa3058c_35 e = .triggerMatched ↔
      e.basis = check_ac211aa3058c_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ac211aa3058c_35.remainder = .yes :=
  trigger_iff check_ac211aa3058c_35 e
example : tests check_ac211aa3058c_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第二十八条（节选）　违反本办法第十七条第二款规定的，由烟草专卖行政主管部门没收无烟草专卖防伪标识的卷烟、雪茄烟，并没收违法所得。
同版引款前件
-/
def check_88171c16cdfe_28 : Rule :=
  ⟨⟨"88171c16cdfe", 17, 2, 0⟩, "由烟草专卖行政主管部门没收无烟草专卖防伪标识的卷烟、雪茄烟，并没收违法所得"⟩
theorem rule_88171c16cdfe_28 (e : Evidence) :
    review check_88171c16cdfe_28 e = .triggerMatched ↔
      e.basis = check_88171c16cdfe_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_88171c16cdfe_28.remainder = .yes :=
  trigger_iff check_88171c16cdfe_28 e
example : tests check_88171c16cdfe_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十八条（节选）　违反本条例第二十七条第四款规定，建设单位未取得施工许可证，擅自施工的，责令停止施工，限期改正，处以工程合同价款百分之一以上百分之二以下的罚款。
同版引款前件
-/
def check_7e4076edc1b0_48 : Rule :=
  ⟨⟨"7e4076edc1b0", 27, 4, 0⟩, "建设单位未取得施工许可证，擅自施工的，责令停止施工，限期改正，处以工程合同价款百分之一以上百分之二以下的罚款"⟩
theorem rule_7e4076edc1b0_48 (e : Evidence) :
    review check_7e4076edc1b0_48 e = .triggerMatched ↔
      e.basis = check_7e4076edc1b0_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7e4076edc1b0_48.remainder = .yes :=
  trigger_iff check_7e4076edc1b0_48 e
example : tests check_7e4076edc1b0_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第二十条（节选）　违反本条例第十四条第三款规定，擅自移动或者损坏林长公示牌的，由县级以上人民政府林业主管部门恢复公示牌，所需费用由违法者承担。
同版引款前件
-/
def check_9cdf638a6ef6_20 : Rule :=
  ⟨⟨"9cdf638a6ef6", 14, 3, 0⟩, "擅自移动或者损坏林长公示牌的，由县级以上人民政府林业主管部门恢复公示牌，所需费用由违法者承担"⟩
theorem rule_9cdf638a6ef6_20 (e : Evidence) :
    review check_9cdf638a6ef6_20 e = .triggerMatched ↔
      e.basis = check_9cdf638a6ef6_20.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9cdf638a6ef6_20.remainder = .yes :=
  trigger_iff check_9cdf638a6ef6_20 e
example : tests check_9cdf638a6ef6_20 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第二十八条（节选）　违反本条例第十八条第一款规定，拒绝称重检测的，处三万元罚款。
同版引款前件
-/
def check_63873c4e4175_28 : Rule :=
  ⟨⟨"63873c4e4175", 18, 1, 0⟩, "拒绝称重检测的，处三万元罚款"⟩
theorem rule_63873c4e4175_28 (e : Evidence) :
    review check_63873c4e4175_28 e = .triggerMatched ↔
      e.basis = check_63873c4e4175_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_63873c4e4175_28.remainder = .yes :=
  trigger_iff check_63873c4e4175_28 e
example : tests check_63873c4e4175_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三十七条（节选）　违反本条例第十一条规定，在电力设施保护区内修建建筑物、构筑物或者堆放物品、种植植物，危及电力设施安全的，由电力行政主管部门提请本级人民政府责令强制拆除、清除或者砍伐。
同版引条前件
-/
def check_d623e5a040e0_37 : Rule :=
  ⟨⟨"d623e5a040e0", 11, 0, 0⟩, "在电力设施保护区内修建建筑物、构筑物或者堆放物品、种植植物，危及电力设施安全的，由电力行政主管部门提请本级人民政府责令强制拆除、清除或者砍伐"⟩
theorem rule_d623e5a040e0_37 (e : Evidence) :
    review check_d623e5a040e0_37 e = .triggerMatched ↔
      e.basis = check_d623e5a040e0_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d623e5a040e0_37.remainder = .yes :=
  trigger_iff check_d623e5a040e0_37 e
example : tests check_d623e5a040e0_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第四十二条（节选）　违反本条例第十九条规定，弄虚作假、采取欺骗手段，骗取表彰和奖励的，由授予单位取消其表彰和奖励，并依法给予处分。
同版引条前件
-/
def check_253f3f6f4997_42 : Rule :=
  ⟨⟨"253f3f6f4997", 19, 0, 0⟩, "弄虚作假、采取欺骗手段，骗取表彰和奖励的，由授予单位取消其表彰和奖励，并依法给予处分"⟩
theorem rule_253f3f6f4997_42 (e : Evidence) :
    review check_253f3f6f4997_42 e = .triggerMatched ↔
      e.basis = check_253f3f6f4997_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_253f3f6f4997_42.remainder = .yes :=
  trigger_iff check_253f3f6f4997_42 e
example : tests check_253f3f6f4997_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
