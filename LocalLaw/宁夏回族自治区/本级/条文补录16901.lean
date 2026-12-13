import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第十一条（节选）　有下列情形之一的，不得招聘为辅警：（一）受过刑事处罚或者涉嫌违法犯罪正在接受调查的；（二）曾被行政拘留、收容教养或者有吸毒史的；
按共同前提逐项核对前两项归属
-/
def check_d35b3c504bec_11 : Rule :=
  ⟨"有下列情形之一的，不得招聘为辅警", .member, "受过刑事处罚或者涉嫌违法犯罪正在接受调查的", "曾被行政拘留、收容教养或者有吸毒史的"⟩
theorem rule_d35b3c504bec_11 (e : Evidence) (i : Position) :
    review check_d35b3c504bec_11 e i = .listed ↔
    e.applies check_d35b3c504bec_11 i (words check_d35b3c504bec_11 i) = .yes ∧
    e.fact check_d35b3c504bec_11 i (words check_d35b3c504bec_11 i) = .yes :=
  positive_iff check_d35b3c504bec_11 e i
example : tests check_d35b3c504bec_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十九条（节选）　本条例所称城市绿地，包括以下六类：（一）公共绿地：指市级、区级、居住区级公园和动物园、植物园、陵园、小游园及街道、广场绿地；（二）居住区绿地：指居住区内除居住区级公园以外的其他绿地；
按共同前提逐项核对前两项归属
-/
def check_b31bf001f97b_39 : Rule :=
  ⟨"本条例所称城市绿地，包括以下六类", .member, "公共绿地：指市级、区级、居住区级公园和动物园、植物园、陵园、小游园及街道、广场绿地", "居住区绿地：指居住区内除居住区级公园以外的其他绿地"⟩
theorem rule_b31bf001f97b_39 (e : Evidence) (i : Position) :
    review check_b31bf001f97b_39 e i = .listed ↔
    e.applies check_b31bf001f97b_39 i (words check_b31bf001f97b_39 i) = .yes ∧
    e.fact check_b31bf001f97b_39 i (words check_b31bf001f97b_39 i) = .yes :=
  positive_iff check_b31bf001f97b_39 e i
example : tests check_b31bf001f97b_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二十一条（节选）　国家机关、村（居）民委员会、密切接触未成年人的单位及其工作人员发现未成年人有下列情形的，应当立即向公安、民政、教育等有关部门报告：（一）未成年人的生殖器官、其他隐私部位遭受或者疑似遭受非正常损伤的；（二）未成年人遭受或者疑似遭受性侵害、性骚扰，或者女性未成年人怀孕、流产的；
按共同前提逐项核对前两项归属
-/
def check_8c3e7e9b926d_21 : Rule :=
  ⟨"国家机关、村（居）民委员会、密切接触未成年人的单位及其工作人员发现未成年人有下列情形的，应当立即向公安、民政、教育等有关部门报告", .member, "未成年人的生殖器官、其他隐私部位遭受或者疑似遭受非正常损伤的", "未成年人遭受或者疑似遭受性侵害、性骚扰，或者女性未成年人怀孕、流产的"⟩
theorem rule_8c3e7e9b926d_21 (e : Evidence) (i : Position) :
    review check_8c3e7e9b926d_21 e i = .listed ↔
    e.applies check_8c3e7e9b926d_21 i (words check_8c3e7e9b926d_21 i) = .yes ∧
    e.fact check_8c3e7e9b926d_21 i (words check_8c3e7e9b926d_21 i) = .yes :=
  positive_iff check_8c3e7e9b926d_21 e i
example : tests check_8c3e7e9b926d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十八条（节选）　矿山事故调查处理实行分级负责制：（一）轻伤、一次重伤１至２人的事故或者直接经济损失１０万元以下的事故，由矿山企业负责调查和处理，并将调查和处理情况报告上一级矿山企业主管部门和当地矿山安全行政主管部门；（二）一次死亡１至２人，一次重伤３至９人或者直接经济损失３０万元以下的事故，一次造成２０人以下的急性中毒事故，由矿山企业主管部门会同企业所在地的市、县矿山安全、公安、监察部门和工会组成事故调查组，进行调查；
按共同前提逐项核对前两项归属
-/
def check_0e915245e41b_38 : Rule :=
  ⟨"矿山事故调查处理实行分级负责制", .member, "轻伤、一次重伤１至２人的事故或者直接经济损失１０万元以下的事故，由矿山企业负责调查和处理，并将调查和处理情况报告上一级矿山企业主管部门和当地矿山安全行政主管部门", "一次死亡１至２人，一次重伤３至９人或者直接经济损失３０万元以下的事故，一次造成２０人以下的急性中毒事故，由矿山企业主管部门会同企业所在地的市、县矿山安全、公安、监察部门和工会组成事故调查组，进行调查"⟩
theorem rule_0e915245e41b_38 (e : Evidence) (i : Position) :
    review check_0e915245e41b_38 e i = .listed ↔
    e.applies check_0e915245e41b_38 i (words check_0e915245e41b_38 i) = .yes ∧
    e.fact check_0e915245e41b_38 i (words check_0e915245e41b_38 i) = .yes :=
  positive_iff check_0e915245e41b_38 e i
example : tests check_0e915245e41b_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十五条（节选）　有下列情形之一的，给予行政处罚：（一）在公共场所随地吐痰、擤鼻涕、便溺，给予警告，可以并处五元至五十元的罚款；（二）单位或者个人违反本条例规定，在市区内饲养家畜家禽的，责令限期改正；逾期拒不改正的，处二百元至一千元的罚款。
按共同前提逐项核对前两项归属
-/
def check_788d88d6087e_45 : Rule :=
  ⟨"有下列情形之一的，给予行政处罚", .member, "在公共场所随地吐痰、擤鼻涕、便溺，给予警告，可以并处五元至五十元的罚款", "单位或者个人违反本条例规定，在市区内饲养家畜家禽的，责令限期改正；逾期拒不改正的，处二百元至一千元的罚款"⟩
theorem rule_788d88d6087e_45 (e : Evidence) (i : Position) :
    review check_788d88d6087e_45 e i = .listed ↔
    e.applies check_788d88d6087e_45 i (words check_788d88d6087e_45 i) = .yes ∧
    e.fact check_788d88d6087e_45 i (words check_788d88d6087e_45 i) = .yes :=
  positive_iff check_788d88d6087e_45 e i
example : tests check_788d88d6087e_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十七条（节选）　单位或者个人有下列行为之一，由县级以上档案主管部门、有关机关责令限期改正；导致档案安全事故发生的，依法对直接负责的主管人员和其他责任人员给予处分：（一）未配备安全保管档案的必要设施、设备的；（二）未建立档案安全管理规章制度的；
按共同前提逐项核对前两项归属
-/
def check_ebb54f093d10_47 : Rule :=
  ⟨"单位或者个人有下列行为之一，由县级以上档案主管部门、有关机关责令限期改正；导致档案安全事故发生的，依法对直接负责的主管人员和其他责任人员给予处分", .member, "未配备安全保管档案的必要设施、设备的", "未建立档案安全管理规章制度的"⟩
theorem rule_ebb54f093d10_47 (e : Evidence) (i : Position) :
    review check_ebb54f093d10_47 e i = .listed ↔
    e.applies check_ebb54f093d10_47 i (words check_ebb54f093d10_47 i) = .yes ∧
    e.fact check_ebb54f093d10_47 i (words check_ebb54f093d10_47 i) = .yes :=
  positive_iff check_ebb54f093d10_47 e i
example : tests check_ebb54f093d10_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十条（节选）　电力线路设施的保护范围：（一）架空电力线路：杆塔、铁塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、登杆塔的爬梯和脚钉、导线跨越河道的保护设施、巡（保）线站、巡线检修专用道路、桥梁、标志牌及其有关辅助设施；（二）电力电缆线路：架空、地下、水底电力电缆和电缆联结装置、电缆管道、电缆隧道、电缆沟、电缆桥、电缆井、盖板、人孔、标石、标志牌、水线标志牌、电力线路防洪坝及其有关辅助设施；
按共同前提逐项核对前两项归属
-/
def check_cde6c0e0527e_20 : Rule :=
  ⟨"电力线路设施的保护范围", .member, "架空电力线路：杆塔、铁塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、登杆塔的爬梯和脚钉、导线跨越河道的保护设施、巡（保）线站、巡线检修专用道路、桥梁、标志牌及其有关辅助设施", "电力电缆线路：架空、地下、水底电力电缆和电缆联结装置、电缆管道、电缆隧道、电缆沟、电缆桥、电缆井、盖板、人孔、标石、标志牌、水线标志牌、电力线路防洪坝及其有关辅助设施"⟩
theorem rule_cde6c0e0527e_20 (e : Evidence) (i : Position) :
    review check_cde6c0e0527e_20 e i = .listed ↔
    e.applies check_cde6c0e0527e_20 i (words check_cde6c0e0527e_20 i) = .yes ∧
    e.fact check_cde6c0e0527e_20 i (words check_cde6c0e0527e_20 i) = .yes :=
  positive_iff check_cde6c0e0527e_20 e i
example : tests check_cde6c0e0527e_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十四条（节选）　禁止实施下列危害电缆线路安全的行为：（一）在地下电缆保护区内堆放垃圾、矿渣和易燃、易爆物品，兴建建筑物、构筑物，种植树木，倾倒酸、碱、盐以及其他有害化学物品；（二）在河道电缆保护区内抛锚、拖锚、炸鱼、挖砂。
按共同前提逐项核对前两项归属
-/
def check_cde6c0e0527e_34 : Rule :=
  ⟨"禁止实施下列危害电缆线路安全的行为", .member, "在地下电缆保护区内堆放垃圾、矿渣和易燃、易爆物品，兴建建筑物、构筑物，种植树木，倾倒酸、碱、盐以及其他有害化学物品", "在河道电缆保护区内抛锚、拖锚、炸鱼、挖砂"⟩
theorem rule_cde6c0e0527e_34 (e : Evidence) (i : Position) :
    review check_cde6c0e0527e_34 e i = .listed ↔
    e.applies check_cde6c0e0527e_34 i (words check_cde6c0e0527e_34 i) = .yes ∧
    e.fact check_cde6c0e0527e_34 i (words check_cde6c0e0527e_34 i) = .yes :=
  positive_iff check_cde6c0e0527e_34 e i
example : tests check_cde6c0e0527e_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四条（节选）　县级以上人民政府禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，具体履行下列职责：（一）制定禁毒工作规划、计划，并组织实施；（二）督促成员单位落实禁毒工作责任并组织开展考核；
按共同前提逐项核对前两项归属
-/
def check_031f7a523a6c_4 : Rule :=
  ⟨"县级以上人民政府禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，具体履行下列职责", .member, "制定禁毒工作规划、计划，并组织实施", "督促成员单位落实禁毒工作责任并组织开展考核"⟩
theorem rule_031f7a523a6c_4 (e : Evidence) (i : Position) :
    review check_031f7a523a6c_4 e i = .listed ↔
    e.applies check_031f7a523a6c_4 i (words check_031f7a523a6c_4 i) = .yes ∧
    e.fact check_031f7a523a6c_4 i (words check_031f7a523a6c_4 i) = .yes :=
  positive_iff check_031f7a523a6c_4 e i
example : tests check_031f7a523a6c_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十七条（节选）　食品小销售店经营者从事经营活动，应当具备下列条件：（一）具有与所销售的食品品种、数量相适应的场所，保持该场所环境整洁；（二）食品销售场所、食品贮存场所与生活区有效分隔，避免食品接触有毒、有害、不洁物品；
按共同前提逐项核对前两项归属
-/
def check_a1ca83c44c25_17 : Rule :=
  ⟨"食品小销售店经营者从事经营活动，应当具备下列条件", .member, "具有与所销售的食品品种、数量相适应的场所，保持该场所环境整洁", "食品销售场所、食品贮存场所与生活区有效分隔，避免食品接触有毒、有害、不洁物品"⟩
theorem rule_a1ca83c44c25_17 (e : Evidence) (i : Position) :
    review check_a1ca83c44c25_17 e i = .listed ↔
    e.applies check_a1ca83c44c25_17 i (words check_a1ca83c44c25_17 i) = .yes ∧
    e.fact check_a1ca83c44c25_17 i (words check_a1ca83c44c25_17 i) = .yes :=
  positive_iff check_a1ca83c44c25_17 e i
example : tests check_a1ca83c44c25_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
