import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二条（节选）　本条例适用于国务院批准设立的中国（新疆）自由贸易试验区（以下简称自贸试验区），包括乌鲁木齐片区、喀什片区、霍尔果斯片区（以下统称各片区）以及报经国务院批准的自贸试验区扩展区域。
独立分句的直接适用与事项核对
-/
def check_c8ed213a6287_2 : Rule :=
  ⟨none, "国务院批准设立的中国（新疆）自由贸易试验区（以下简称自贸试验区），包括乌鲁木齐片区、喀什片区、霍尔果斯片区（以下统称各片区）以及报经国务院批准的自贸试验区扩展区域", .direct, "本条例", false⟩
theorem rule_c8ed213a6287_2 (e : Evidence) :
    review check_c8ed213a6287_2 e = expected check_c8ed213a6287_2 ↔ applies check_c8ed213a6287_2 e :=
  conclusion_iff check_c8ed213a6287_2 e
example : tests check_c8ed213a6287_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第六十一条（节选）　自贸试验区新疆生产建设兵团区域的有关管理工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c8ed213a6287_61 : Rule :=
  ⟨none, "自贸试验区新疆生产建设兵团区域的有关管理工作", .direct, "本条例", false⟩
theorem rule_c8ed213a6287_61 (e : Evidence) :
    review check_c8ed213a6287_61 e = expected check_c8ed213a6287_61 ↔ applies check_c8ed213a6287_61 e :=
  conclusion_iff check_c8ed213a6287_61 e
example : tests check_c8ed213a6287_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二条（节选）　在喀什经济开发区(以下简称开发区)开展服务管理、开发建设、产业发展、投资促进及其相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_71aceb39468a_2 : Rule :=
  ⟨none, "在喀什经济开发区(以下简称开发区)开展服务管理、开发建设、产业发展、投资促进及其相关活动", .direct, "本条例", false⟩
theorem rule_71aceb39468a_2 (e : Evidence) :
    review check_71aceb39468a_2 e = expected check_71aceb39468a_2 ↔ applies check_71aceb39468a_2 e :=
  conclusion_iff check_71aceb39468a_2 e
example : tests check_71aceb39468a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三条（节选）　新疆塔城重点开发开放试验区（以下简称试验区）的规划、开发、建设、管理和服务及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8f1bbb8eef54_3 : Rule :=
  ⟨none, "新疆塔城重点开发开放试验区（以下简称试验区）的规划、开发、建设、管理和服务及相关活动", .direct, "本条例", false⟩
theorem rule_8f1bbb8eef54_3 (e : Evidence) :
    review check_8f1bbb8eef54_3 e = expected check_8f1bbb8eef54_3 ↔ applies check_8f1bbb8eef54_3 e :=
  conclusion_iff check_8f1bbb8eef54_3 e
example : tests check_8f1bbb8eef54_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二条（节选）　自治区行政区域内中医药事业发展及相关监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_731d4972a73f_2 : Rule :=
  ⟨some "自治区行政区域内", "中医药事业发展及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_731d4972a73f_2 (e : Evidence) :
    review check_731d4972a73f_2 e = expected check_731d4972a73f_2 ↔ applies check_731d4972a73f_2 e :=
  conclusion_iff check_731d4972a73f_2 e
example : tests check_731d4972a73f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二条（节选）　自治区人民代表大会及其常务委员会制定、修改、废止、解释地方性法规、自治条例和单行条例，编制立法规划和年度立法计划、专项立法计划，自治区人民代表大会常务委员会（以下简称常务委员会）批准地方性法规、自治条例和单行条例（以下简称自治区级立法），适用本条例。
独立分句的直接适用与事项核对
-/
def check_a43a4efdddf9_2 : Rule :=
  ⟨none, "自治区人民代表大会及其常务委员会制定、修改、废止、解释地方性法规、自治条例和单行条例，编制立法规划和年度立法计划、专项立法计划，自治区人民代表大会常务委员会（以下简称常务委员会）批准地方性法规、自治条例和单行条例（以下简称自治区级立法）", .direct, "本条例", false⟩
theorem rule_a43a4efdddf9_2 (e : Evidence) :
    review check_a43a4efdddf9_2 e = expected check_a43a4efdddf9_2 ↔ applies check_a43a4efdddf9_2 e :=
  conclusion_iff check_a43a4efdddf9_2 e
example : tests check_a43a4efdddf9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第二条（节选）　本条例适用于自治区行政区域内便民警务站设置、运行、保障和监督管理相关工作。
独立分句的直接适用与事项核对
-/
def check_9b4a4ddc488d_2 : Rule :=
  ⟨some "自治区行政区域内", "便民警务站设置、运行、保障和监督管理相关工作", .direct, "本条例", false⟩
theorem rule_9b4a4ddc488d_2 (e : Evidence) :
    review check_9b4a4ddc488d_2 e = expected check_9b4a4ddc488d_2 ↔ applies check_9b4a4ddc488d_2 e :=
  conclusion_iff check_9b4a4ddc488d_2 e
example : tests check_9b4a4ddc488d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二条（节选）　自治区行政区域内保守国家秘密（以下简称保密）工作适用本条例。
独立分句的直接适用与事项核对
-/
def check_9e7a6b658a8c_2 : Rule :=
  ⟨some "自治区行政区域内", "保守国家秘密（以下简称保密）工作", .direct, "本条例", false⟩
theorem rule_9e7a6b658a8c_2 (e : Evidence) :
    review check_9e7a6b658a8c_2 e = expected check_9e7a6b658a8c_2 ↔ applies check_9e7a6b658a8c_2 e :=
  conclusion_iff check_9e7a6b658a8c_2 e
example : tests check_9e7a6b658a8c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二条（节选）　自治区各级人民代表大会常务委员会（以下简称人大常委会）开展规范性文件备案审查工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b10fe4d451d5_2 : Rule :=
  ⟨none, "自治区各级人民代表大会常务委员会（以下简称人大常委会）开展规范性文件备案审查工作", .direct, "本条例", false⟩
theorem rule_b10fe4d451d5_2 (e : Evidence) :
    review check_b10fe4d451d5_2 e = expected check_b10fe4d451d5_2 ↔ applies check_b10fe4d451d5_2 e :=
  conclusion_iff check_b10fe4d451d5_2 e
example : tests check_b10fe4d451d5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第三条（节选）　本条例适用于自治区行政区域内地质灾害的预防、应急、治理及相关活动。
独立分句的直接适用与事项核对
-/
def check_0f91cdb3f4e2_3 : Rule :=
  ⟨some "自治区行政区域内", "地质灾害的预防、应急、治理及相关活动", .direct, "本条例", false⟩
theorem rule_0f91cdb3f4e2_3 (e : Evidence) :
    review check_0f91cdb3f4e2_3 e = expected check_0f91cdb3f4e2_3 ↔ applies check_0f91cdb3f4e2_3 e :=
  conclusion_iff check_0f91cdb3f4e2_3 e
example : tests check_0f91cdb3f4e2_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二条（节选）　在自治区行政区域内从事农作物、林木、草品种选育，种子生产经营和管理等活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_4d2536d2ddb1_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事农作物、林木、草品种选育，种子生产经营和管理等活动", .direct, "本办法", false⟩
theorem rule_4d2536d2ddb1_2 (e : Evidence) :
    review check_4d2536d2ddb1_2 e = expected check_4d2536d2ddb1_2 ↔ applies check_4d2536d2ddb1_2 e :=
  conclusion_iff check_4d2536d2ddb1_2 e
example : tests check_4d2536d2ddb1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二条（节选）　在自治区行政区域内从事野生动物保护及相关活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_305ee87dcfeb_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事野生动物保护及相关活动", .direct, "本办法", false⟩
theorem rule_305ee87dcfeb_2 (e : Evidence) :
    review check_305ee87dcfeb_2 e = expected check_305ee87dcfeb_2 ↔ applies check_305ee87dcfeb_2 e :=
  conclusion_iff check_305ee87dcfeb_2 e
example : tests check_305ee87dcfeb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6ce997516185
原文节选
第四条（节选）　本规定适用于具有新疆户籍的少数民族收养人收养子女和夫妻一方是具有新疆户籍的少数民族收养人共同收养子女的。
独立分句的直接适用与事项核对
-/
def check_2fe2bf4773a2_4 : Rule :=
  ⟨none, "具有新疆户籍的少数民族收养人收养子女和夫妻一方是具有新疆户籍的少数民族收养人共同收养子女的", .direct, "本规定", false⟩
theorem rule_2fe2bf4773a2_4 (e : Evidence) :
    review check_2fe2bf4773a2_4 e = expected check_2fe2bf4773a2_4 ↔ applies check_2fe2bf4773a2_4 e :=
  conclusion_iff check_2fe2bf4773a2_4 e
example : tests check_2fe2bf4773a2_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二条（节选）　本条例适用于自治区行政区域内的消防工作和相关应急救援工作。
独立分句的直接适用与事项核对
-/
def check_a2e0db76f97d_2 : Rule :=
  ⟨some "自治区行政区域内", "的消防工作和相关应急救援工作", .direct, "本条例", false⟩
theorem rule_a2e0db76f97d_2 (e : Evidence) :
    review check_a2e0db76f97d_2 e = expected check_a2e0db76f97d_2 ↔ applies check_a2e0db76f97d_2 e :=
  conclusion_iff check_a2e0db76f97d_2 e
example : tests check_a2e0db76f97d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二条（节选）　在自治区行政区域内从事湿地保护、利用、修复以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a8a0ffc29d56_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事湿地保护、利用、修复以及相关管理活动", .direct, "本条例", false⟩
theorem rule_a8a0ffc29d56_2 (e : Evidence) :
    review check_a8a0ffc29d56_2 e = expected check_a8a0ffc29d56_2 ↔ applies check_a8a0ffc29d56_2 e :=
  conclusion_iff check_a8a0ffc29d56_2 e
example : tests check_a8a0ffc29d56_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二条（节选）　自治区行政区域内畜禽屠宰活动及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_fa1568400a61_2 : Rule :=
  ⟨some "自治区行政区域内", "畜禽屠宰活动及其监督管理", .direct, "本条例", false⟩
theorem rule_fa1568400a61_2 (e : Evidence) :
    review check_fa1568400a61_2 e = expected check_fa1568400a61_2 ↔ applies check_fa1568400a61_2 e :=
  conclusion_iff check_fa1568400a61_2 e
example : tests check_fa1568400a61_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二条（节选）　自治区行政区域内从事粮食生产、储备、流通、监管、应急等粮食安全保障活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_66cf3fe83bc4_2 : Rule :=
  ⟨some "自治区行政区域内", "从事粮食生产、储备、流通、监管、应急等粮食安全保障活动", .direct, "本条例", false⟩
theorem rule_66cf3fe83bc4_2 (e : Evidence) :
    review check_66cf3fe83bc4_2 e = expected check_66cf3fe83bc4_2 ↔ applies check_66cf3fe83bc4_2 e :=
  conclusion_iff check_66cf3fe83bc4_2 e
example : tests check_66cf3fe83bc4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二条（节选）　自治区行政区域内公安机关警务辅助人员的招聘、使用、保障、管理和监督适用本条例。
独立分句的直接适用与事项核对
-/
def check_9287342dd5f6_2 : Rule :=
  ⟨some "自治区行政区域内", "公安机关警务辅助人员的招聘、使用、保障、管理和监督", .direct, "本条例", false⟩
theorem rule_9287342dd5f6_2 (e : Evidence) :
    review check_9287342dd5f6_2 e = expected check_9287342dd5f6_2 ↔ applies check_9287342dd5f6_2 e :=
  conclusion_iff check_9287342dd5f6_2 e
example : tests check_9287342dd5f6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
