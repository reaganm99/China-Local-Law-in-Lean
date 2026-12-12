import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文
第二十七条　法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草责任单位应当向有关的专门委员会报送第十六条第一款所列材料。有关的专门委员会应当在收到之日起十日内，对法规草案进行审议。
自治州人民代表大会有关的专门委员会认为法规草案符合本条例规定的，应当建议主任会议决定列入常务委员会会议议程。
自治州人民代表大会有关的专门委员会认为法规草案存在与上位法相抵触、基本重复上位法、不符合本州实际、可操作性不强、重大问题争议未解决等问题的，应当向起草责任单位提出修改、补充完善的意见，起草责任单位应当及时修改、补充完善。
法规草案经修改、补充完善后仍存在本条第三款规定情形的，由有关的专门委员会报主任会议决定建议提案人进一步修改、补充完善后再向常务委员会提出。
日数余量 · 「十日内」
-/
def check_a74a7de74706_27 := remaining .day 10
theorem rule_a74a7de74706_27 (used : Nat) :
    (∃ r : Int, check_a74a7de74706_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a74a7de74706_27 .day 9, check_a74a7de74706_27 .day 10, check_a74a7de74706_27 .day 11, check_a74a7de74706_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文
第九条　申请从事河道采砂的单位或者个人应当符合下列条件：
（一）有符合要求的采砂设备和采砂技术人员；
（二）三年内无违法采砂记录；
（三）有符合规定的作业方式；
（四）用采砂船采砂的，其船舶、船员证书齐全有效；
（五）符合采砂船只、机具的数量及其采砂能力的控制要求；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「申请从事河道采砂的单位或者个人应当符合下列条件：」
-/
def check_6a4b5f84a57c_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_6a4b5f84a57c_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6a4b5f84a57c_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_6a4b5f84a57c_9, and_assoc]
example : (check_6a4b5f84a57c_9 true true true true true true, check_6a4b5f84a57c_9 true true true true true false, check_6a4b5f84a57c_9 false true true true true true) =
    (true, false, false) := by decide

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文
第十一条　从事河道采砂的单位或者个人不得有下列行为：
（一）未取得许可证擅自采砂的；
（二）超越许可证规定的开采范围采砂的；
（三）以采砂名义实施非法采矿、探矿的；
（四）未落实环保、水保、行洪安全措施的；
（五）违反相关法律法规的禁止性规定的。
禁止行为 · 「从事河道采砂的单位或者个人不得有下列行为：」
-/
def check_6a4b5f84a57c_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6a4b5f84a57c_11 (x1 x2 x3 x4 x5 : Bool) :
    check_6a4b5f84a57c_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6a4b5f84a57c_11, and_assoc]
example : (check_6a4b5f84a57c_11 false false false false false, check_6a4b5f84a57c_11 false false false false true, check_6a4b5f84a57c_11 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
