import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十九条（节选）　非国有不可移动文物有损毁危险，所有人不具备修缮能力的，自治州、县（市）人民政府应当给予帮助；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af0ef165764b_19 : Rule :=
  ⟨"非国有不可移动文物有损毁危险，所有人不具备修缮能力的", "自治州、县（市）人民政府", "", "给予帮助", .duty⟩
theorem rule_af0ef165764b_19 (e : Evidence) :
    review check_af0ef165764b_19 e = outcome check_af0ef165764b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0ef165764b_19.context = .yes ∧ e.party check_af0ef165764b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0ef165764b_19.action = .yes ∧ qualification check_af0ef165764b_19 e = .yes :=
  review_iff check_af0ef165764b_19 e
example : tests check_af0ef165764b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第二十八条（节选）　自治州人民政府应当加强红军长征遗址遗迹、纪念设施、文物藏品和其他实物资料的保护、普查和统筹管理，挖掘传承红色文化，推进红军长征遗址遗迹保护性开发，弘扬长征精神。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af0ef165764b_28 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "加强红军长征遗址遗迹、纪念设施、文物藏品和其他实物资料的保护、普查和统筹管理，挖掘传承红色文化，推进红军长征遗址遗迹保护性开发，弘扬长征精神", .duty⟩
theorem rule_af0ef165764b_28 (e : Evidence) :
    review check_af0ef165764b_28 e = outcome check_af0ef165764b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0ef165764b_28.context = .yes ∧ e.party check_af0ef165764b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0ef165764b_28.action = .yes ∧ qualification check_af0ef165764b_28 e = .yes :=
  review_iff check_af0ef165764b_28 e
example : tests check_af0ef165764b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第六条（节选）　县（市）人民政府应当建立森林草原防灭火有奖举报制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_6 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "建立森林草原防灭火有奖举报制度", .duty⟩
theorem rule_16a9b8ecc40f_6 (e : Evidence) :
    review check_16a9b8ecc40f_6 e = outcome check_16a9b8ecc40f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_6.context = .yes ∧ e.party check_16a9b8ecc40f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_6.action = .yes ∧ qualification check_16a9b8ecc40f_6 e = .yes :=
  review_iff check_16a9b8ecc40f_6 e
example : tests check_16a9b8ecc40f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第八条（节选）　森林草原防灭火指挥机构应当建立专职指挥制度，设置指挥长、专职副指挥长。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_8 : Rule :=
  ⟨"森林草原防灭火指挥机构", "森林草原防灭火指挥机构", "", "建立专职指挥制度，设置指挥长、专职副指挥长", .duty⟩
theorem rule_16a9b8ecc40f_8 (e : Evidence) :
    review check_16a9b8ecc40f_8 e = outcome check_16a9b8ecc40f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_8.context = .yes ∧ e.party check_16a9b8ecc40f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_8.action = .yes ∧ qualification check_16a9b8ecc40f_8 e = .yes :=
  review_iff check_16a9b8ecc40f_8 e
example : tests check_16a9b8ecc40f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十三条（节选）　森林草原防火规划应当包括森林草原防火现状分析、防火目标、火险期、火险等级、火险区划、隐患排查、防灭火经费、基础设施、物资储备、扑救队伍、人员培训、宣传教育、预警监测、科技支撑、防灭火保障措施等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_13 : Rule :=
  ⟨"森林草原防火规划", "森林草原防火规划", "", "包括森林草原防火现状分析、防火目标、火险期、火险等级、火险区划、隐患排查、防灭火经费、基础设施、物资储备、扑救队伍、人员培训、宣传教育、预警监测、科技支撑、防灭火保障措施等内容", .duty⟩
theorem rule_16a9b8ecc40f_13 (e : Evidence) :
    review check_16a9b8ecc40f_13 e = outcome check_16a9b8ecc40f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_13.context = .yes ∧ e.party check_16a9b8ecc40f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_13.action = .yes ∧ qualification check_16a9b8ecc40f_13 e = .yes :=
  review_iff check_16a9b8ecc40f_13 e
example : tests check_16a9b8ecc40f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十八条（节选）　自治州、县（市）人民政府林业和草原、应急管理等部门应当对森林草原防火区内的机关、学校、乡村、企业、景区、墓区、寺庙等开展森林草原防灭火法律法规和森林草原防火及火灾扑救安全常识宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_18 : Rule :=
  ⟨"自治州、县（市）人民政府林业和草原、应急管理等部门", "自治州、县（市）人民政府林业和草原、应急管理等部门", "", "对森林草原防火区内的机关、学校、乡村、企业、景区、墓区、寺庙等开展森林草原防灭火法律法规和森林草原防火及火灾扑救安全常识宣传", .duty⟩
theorem rule_16a9b8ecc40f_18 (e : Evidence) :
    review check_16a9b8ecc40f_18 e = outcome check_16a9b8ecc40f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_18.context = .yes ∧ e.party check_16a9b8ecc40f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_18.action = .yes ∧ qualification check_16a9b8ecc40f_18 e = .yes :=
  review_iff check_16a9b8ecc40f_18 e
example : tests check_16a9b8ecc40f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十九条（节选）　县（市）、乡（镇）人民政府、森林草原经营管理单位应当排查林区牧区、城镇、村落、厂矿、景区、寺庙、重要设施等周边的火灾隐患，定期清理林边、坟边、地边、路边等区域的枯枝落叶，消除林缘边、煨桑点、垃圾池周边等火灾隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_19 : Rule :=
  ⟨"县（市）、乡（镇）人民政府、森林草原经营管理单位", "县（市）、乡（镇）人民政府、森林草原经营管理单位", "", "排查林区牧区、城镇、村落、厂矿、景区、寺庙、重要设施等周边的火灾隐患，定期清理林边、坟边、地边、路边等区域的枯枝落叶，消除林缘边、煨桑点、垃圾池周边等火灾隐患", .duty⟩
theorem rule_16a9b8ecc40f_19 (e : Evidence) :
    review check_16a9b8ecc40f_19 e = outcome check_16a9b8ecc40f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_19.context = .yes ∧ e.party check_16a9b8ecc40f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_19.action = .yes ∧ qualification check_16a9b8ecc40f_19 e = .yes :=
  review_iff check_16a9b8ecc40f_19 e
example : tests check_16a9b8ecc40f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十二条（节选）　管线权属单位应当定期排查，清理消除火灾隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_22 : Rule :=
  ⟨"管线权属单位", "管线权属单位", "定期", "排查，清理消除火灾隐患", .duty⟩
theorem rule_16a9b8ecc40f_22 (e : Evidence) :
    review check_16a9b8ecc40f_22 e = outcome check_16a9b8ecc40f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_22.context = .yes ∧ e.party check_16a9b8ecc40f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_22.action = .yes ∧ qualification check_16a9b8ecc40f_22 e = .yes :=
  review_iff check_16a9b8ecc40f_22 e
example : tests check_16a9b8ecc40f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十七条（节选）　任何单位和个人发现森林草原火情、火灾应当立即报警。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_27 : Rule :=
  ⟨"任何单位和个人发现森林草原火情、火灾", "本分句依上下文确定的适用主体", "", "立即报警", .duty⟩
theorem rule_16a9b8ecc40f_27 (e : Evidence) :
    review check_16a9b8ecc40f_27 e = outcome check_16a9b8ecc40f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_27.context = .yes ∧ e.party check_16a9b8ecc40f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_27.action = .yes ∧ qualification check_16a9b8ecc40f_27 e = .yes :=
  review_iff check_16a9b8ecc40f_27 e
example : tests check_16a9b8ecc40f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十一条（节选）　火灾扑灭后，应当及时返还被征用的物资、设备和交通运输工具，产生的费用和损坏的物品依法给予补偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_31 : Rule :=
  ⟨"火灾扑灭后，", "本分句依上下文确定的适用主体", "及时", "返还被征用的物资、设备和交通运输工具，产生的费用和损坏的物品依法给予补偿", .duty⟩
theorem rule_16a9b8ecc40f_31 (e : Evidence) :
    review check_16a9b8ecc40f_31 e = outcome check_16a9b8ecc40f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_31.context = .yes ∧ e.party check_16a9b8ecc40f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_31.action = .yes ∧ qualification check_16a9b8ecc40f_31 e = .yes :=
  review_iff check_16a9b8ecc40f_31 e
example : tests check_16a9b8ecc40f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十四条（节选）　森林草原火灾调查报告等相关资料应当建立档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_34 : Rule :=
  ⟨"森林草原火灾调查报告等相关资料", "森林草原火灾调查报告等相关资料", "", "建立档案", .duty⟩
theorem rule_16a9b8ecc40f_34 (e : Evidence) :
    review check_16a9b8ecc40f_34 e = outcome check_16a9b8ecc40f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_34.context = .yes ∧ e.party check_16a9b8ecc40f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_34.action = .yes ∧ qualification check_16a9b8ecc40f_34 e = .yes :=
  review_iff check_16a9b8ecc40f_34 e
example : tests check_16a9b8ecc40f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十六条（节选）　对因参加扑救森林草原火灾受伤、致残或死亡的人员，县（市）人民政府应当按照国家有关规定给予医疗保障、抚恤；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_36 : Rule :=
  ⟨"对因参加扑救森林草原火灾受伤、致残或死亡的人员", "县（市）人民政府", "", "按照国家有关规定给予医疗保障、抚恤", .duty⟩
theorem rule_16a9b8ecc40f_36 (e : Evidence) :
    review check_16a9b8ecc40f_36 e = outcome check_16a9b8ecc40f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_36.context = .yes ∧ e.party check_16a9b8ecc40f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_36.action = .yes ∧ qualification check_16a9b8ecc40f_36 e = .yes :=
  review_iff check_16a9b8ecc40f_36 e
example : tests check_16a9b8ecc40f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十七条（节选）　乡（镇）人民政府、村（居）民委员会应当建立森林草原群众扑火队伍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_37 : Rule :=
  ⟨"乡（镇）人民政府、村（居）民委员会", "乡（镇）人民政府、村（居）民委员会", "", "建立森林草原群众扑火队伍", .duty⟩
theorem rule_16a9b8ecc40f_37 (e : Evidence) :
    review check_16a9b8ecc40f_37 e = outcome check_16a9b8ecc40f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_37.context = .yes ∧ e.party check_16a9b8ecc40f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_37.action = .yes ∧ qualification check_16a9b8ecc40f_37 e = .yes :=
  review_iff check_16a9b8ecc40f_37 e
example : tests check_16a9b8ecc40f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十四条（节选）　自治州、县（市）人民政府应当适时开展森林草原防灭火督导检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a9b8ecc40f_44 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "适时", "开展森林草原防灭火督导检查", .duty⟩
theorem rule_16a9b8ecc40f_44 (e : Evidence) :
    review check_16a9b8ecc40f_44 e = outcome check_16a9b8ecc40f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_44.context = .yes ∧ e.party check_16a9b8ecc40f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_44.action = .yes ∧ qualification check_16a9b8ecc40f_44 e = .yes :=
  review_iff check_16a9b8ecc40f_44 e
example : tests check_16a9b8ecc40f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十一条（节选）　批准机关应当书面征求承担红色资源保护传承指导工作机构的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f393b72f51d_21 : Rule :=
  ⟨"批准机关", "批准机关", "", "书面征求承担红色资源保护传承指导工作机构的意见", .duty⟩
theorem rule_2f393b72f51d_21 (e : Evidence) :
    review check_2f393b72f51d_21 e = outcome check_2f393b72f51d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f393b72f51d_21.context = .yes ∧ e.party check_2f393b72f51d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f393b72f51d_21.action = .yes ∧ qualification check_2f393b72f51d_21 e = .yes :=
  review_iff check_2f393b72f51d_21 e
example : tests check_2f393b72f51d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十二条（节选）　自治州辖区内的矿山、工厂、建筑工程、重大项目等施工场所的安全生产警示、标识标牌、指南，应当同时使用藏文和国家通用文字。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13bff76714e9_22 : Rule :=
  ⟨"自治州辖区内的矿山、工厂、建筑工程、重大项目等施工场所的安全生产警示、标识标牌、指南，", "本分句依上下文确定的适用主体", "", "同时使用藏文和国家通用文字", .duty⟩
theorem rule_13bff76714e9_22 (e : Evidence) :
    review check_13bff76714e9_22 e = outcome check_13bff76714e9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_13bff76714e9_22.context = .yes ∧ e.party check_13bff76714e9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13bff76714e9_22.action = .yes ∧ qualification check_13bff76714e9_22 e = .yes :=
  review_iff check_13bff76714e9_22 e
example : tests check_13bff76714e9_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
