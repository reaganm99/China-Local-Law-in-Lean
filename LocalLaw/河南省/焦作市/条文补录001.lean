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

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文
第四十五条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_f3cca04da104_45 := reached 20231001
theorem rule_f3cca04da104_45 (d : Nat) (h : check_f3cca04da104_45 d) (later : Nat) (le : d ≤ later) :
    check_f3cca04da104_45 later := reached_later h le
example : ¬ check_f3cca04da104_45 20230930 ∧ check_f3cca04da104_45 20231001 := by
  unfold check_f3cca04da104_45 reached
  decide

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文
第二十三条　在中小学校、幼儿园周边禁止下列行为：
（一）周边五十米范围内，新建废弃物分类、收集、转运场所；
（二）正门两侧一百米范围内，新建商场、集贸市场，摆摊设点；
（三）周边二百米范围内，设立网吧、娱乐游艺、彩票销售等影响正常教学秩序和中小学生、学龄前儿童身心健康的经营性场所；
（四）周边五百米范围内，建设畜禽养殖场所和高噪音企业；
（五）其他可能影响中小学校、幼儿园教学秩序和安全的规划建设活动。
禁止行为 · 「在中小学校、幼儿园周边禁止下列行为：」
-/
def check_ac034c418a84_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ac034c418a84_23 (x1 x2 x3 x4 x5 : Bool) :
    check_ac034c418a84_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ac034c418a84_23, and_assoc]
example : (check_ac034c418a84_23 false false false false false, check_ac034c418a84_23 false false false false true, check_ac034c418a84_23 true false false false false) =
    (false, true, true) := by decide

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文
第三十九条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_ac034c418a84_39 := reached 20190901
theorem rule_ac034c418a84_39 (d : Nat) (h : check_ac034c418a84_39 d) (later : Nat) (le : d ≤ later) :
    check_ac034c418a84_39 later := reached_later h le
example : ¬ check_ac034c418a84_39 20190831 ∧ check_ac034c418a84_39 20190901 := by
  unfold check_ac034c418a84_39 reached
  decide

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文
第六十一条　任何单位和个人不得有下列行为：
（一）未取得旅行社业务经营许可，以户外俱乐部、微信公众号、QQ群、户外论坛、协会组织、保健品销售企业、物业公司等名义从事经营性旅游业务；
（二）以尾随、阻拦、言语反复纠缠等方式招揽旅游者乘车、住宿、购物或者推销其他旅游项目；
（三）组织游客逃票；
（四）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_0c77b42616b3_61 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0c77b42616b3_61 (x1 x2 x3 x4 : Bool) :
    check_0c77b42616b3_61 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0c77b42616b3_61, and_assoc]
example : (check_0c77b42616b3_61 false false false false, check_0c77b42616b3_61 false false false true, check_0c77b42616b3_61 true false false false) =
    (false, true, true) := by decide

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文
第六十五条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_0c77b42616b3_65 := reached 20210101
theorem rule_0c77b42616b3_65 (d : Nat) (h : check_0c77b42616b3_65 d) (later : Nat) (le : d ≤ later) :
    check_0c77b42616b3_65 later := reached_later h le
example : ¬ check_0c77b42616b3_65 20201231 ∧ check_0c77b42616b3_65 20210101 := by
  unfold check_0c77b42616b3_65 reached
  decide

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文
第三十六条　违反本条例第二十八条第二款规定，经营者未按照规定的地点或者经营范围经营的，给予警告，可以并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d5c8356ed507_36 := inBand 50000 100000
theorem rule_d5c8356ed507_36 (fen : Nat) :
    check_d5c8356ed507_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d5c8356ed507_36 49999, check_d5c8356ed507_36 50000, check_d5c8356ed507_36 100000, check_d5c8356ed507_36 100001) =
    (false, true, true, false) := by decide

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文
第三十七条　违反本条例第二十九条规定，车辆未经允许进入公园，或者允许进入公园的车辆未按规定行驶、停放的，责令立即改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d5c8356ed507_37 := inBand 5000 20000
theorem rule_d5c8356ed507_37 (fen : Nat) :
    check_d5c8356ed507_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d5c8356ed507_37 4999, check_d5c8356ed507_37 5000, check_d5c8356ed507_37 20000, check_d5c8356ed507_37 20001) =
    (false, true, true, false) := by decide

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文
第三十八条　违反本条例第三十二条第二款第二项、第五项至第七项规定的，责令立即改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d5c8356ed507_38 := inBand 5000 20000
theorem rule_d5c8356ed507_38 (fen : Nat) :
    check_d5c8356ed507_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d5c8356ed507_38 4999, check_d5c8356ed507_38 5000, check_d5c8356ed507_38 20000, check_d5c8356ed507_38 20001) =
    (false, true, true, false) := by decide

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文
第四十条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_d5c8356ed507_40 := reached 20220101
theorem rule_d5c8356ed507_40 (d : Nat) (h : check_d5c8356ed507_40 d) (later : Nat) (le : d ≤ later) :
    check_d5c8356ed507_40 later := reached_later h le
example : ¬ check_d5c8356ed507_40 20211231 ∧ check_d5c8356ed507_40 20220101 := by
  unfold check_d5c8356ed507_40 reached
  decide

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文
第三十六条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_fcbba564cc12_36 := reached 20230101
theorem rule_fcbba564cc12_36 (d : Nat) (h : check_fcbba564cc12_36 d) (later : Nat) (le : d ≤ later) :
    check_fcbba564cc12_36 later := reached_later h le
example : ¬ check_fcbba564cc12_36 20221231 ∧ check_fcbba564cc12_36 20230101 := by
  unfold check_fcbba564cc12_36 reached
  decide

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文
第十三条　禁止下列影响农村公路交通安全设施功能的行为：
（一）故意损毁、移动、涂改交通信号灯、交通标志、交通标线等交通安全设施；
（二）在农村公路上设置与交通信号灯类似的红、黄、绿三色光源，或者干扰驾驶员视觉的眩光光源；
（三）在交通安全设施上晾晒、放置杂物，擅自张贴条幅或者宣传标识等；
（四）种植树木、其他植物或者设置广告牌、管线等妨碍交通安全设施正常使用；
（五）其他影响农村公路交通安全设施功能的行为。
禁止行为 · 「禁止下列影响农村公路交通安全设施功能的行为：」
-/
def check_80e786fd73f1_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_80e786fd73f1_13 (x1 x2 x3 x4 x5 : Bool) :
    check_80e786fd73f1_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_80e786fd73f1_13, and_assoc]
example : (check_80e786fd73f1_13 false false false false false, check_80e786fd73f1_13 false false false false true, check_80e786fd73f1_13 true false false false false) =
    (false, true, true) := by decide

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文
第十七条　违反本条例第十三条第一项规定，造成危害后果，尚不构成犯罪的，由公安机关交通管理部门处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_80e786fd73f1_17 := inBand 20000 200000
theorem rule_80e786fd73f1_17 (fen : Nat) :
    check_80e786fd73f1_17 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_80e786fd73f1_17 19999, check_80e786fd73f1_17 20000, check_80e786fd73f1_17 200000, check_80e786fd73f1_17 200001) =
    (false, true, true, false) := by decide

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文
第二十六条　北山范围内禁止下列行为：
（一）非法开采矿产资源；
（二）非法挖掘、运输树根，非法采割、运输灌木条；
（三）擅自将林地改变为非林地，或者毁林开垦和毁林采石、采砂、取土、造墓、修筑工程设施及其他毁坏林地的行为；
（四）森林高火险期内，在林区及其边缘吸烟、野炊、烧荒、燃放烟花爆竹、销售燃放孔明灯、上坟烧纸、祭祀送灯、使用明火照明取暖等；
（五）非法猎捕、杀害国家和省重点保护的野生动物，或者破坏其生息繁衍场所；
（六）运入未经检疫的动植物；
（七）乡村规划区内使用集体建设用地，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设；
（八）在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物，倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（九）其他人为破坏生态环境的行为。
禁止行为 · 「北山范围内禁止下列行为：」
-/
def check_1083206f7556_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1083206f7556_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1083206f7556_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1083206f7556_26, and_assoc]
example : (check_1083206f7556_26 false false false false false false false false false, check_1083206f7556_26 false false false false false false false false true, check_1083206f7556_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文
第四十条　违反本条例第十五条规定，未经批准进入自然保护区或者在自然保护区内不服从管理机构管理的，由自然保护区管理机构责令其改正，并可以根据不同情节处五百元以上五千元以下的罚款。在自然保护区进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动的单位和个人，除可以依照有关法律、行政法规规定给予处罚的以外，由自然保护区管理机构没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，可以处一千元以上一万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_1083206f7556_40 := inBand 50000 500000
theorem rule_1083206f7556_40 (fen : Nat) :
    check_1083206f7556_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1083206f7556_40 49999, check_1083206f7556_40 50000, check_1083206f7556_40 500000, check_1083206f7556_40 500001) =
    (false, true, true, false) := by decide

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文
第四十二条　违反本条例第二十六条第二项规定，非法挖掘、运输树根或者采割、运输灌木条的，由林业主管部门视其具体情节，按照违法采伐、违法运输木材行为的有关规定进行处罚。
违反本条例第二十六条第六项规定，运入未经检疫的动植物的，由动植物检疫机关处二千元以上五千元以下的罚款。
违反本条例第二十六条第七项规定，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡镇人民政府责令停止建设，限期改正；逾期不改正的，可以拆除。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_1083206f7556_42 := inBand 200000 500000
theorem rule_1083206f7556_42 (fen : Nat) :
    check_1083206f7556_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_1083206f7556_42 199999, check_1083206f7556_42 200000, check_1083206f7556_42 500000, check_1083206f7556_42 500001) =
    (false, true, true, false) := by decide

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文
第四十三条　违反本条例第二十八条第一项、第二项规定，生产、建设等场地未采取喷淋、密闭、围挡等防尘措施，或者堆放物料、垃圾未采取喷淋、封闭、遮盖等防尘措施的，由生态环境、住房城乡建设等主管部门按照职责分工责令改正，处二万元以上十万元以下的罚款；拒不改正的，责令停工整治；作出处罚决定的部门可以依法按日连续处罚。
违反本条例第二十八条第三项规定，运输散装、流体物料的车辆未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由公安、交通运输、生态环境等主管部门按照职责分工责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_1083206f7556_43 := inBand 2000000 10000000
theorem rule_1083206f7556_43 (fen : Nat) :
    check_1083206f7556_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1083206f7556_43 1999999, check_1083206f7556_43 2000000, check_1083206f7556_43 10000000, check_1083206f7556_43 10000001) =
    (false, true, true, false) := by decide

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文
第十八条　怀药生产经营者应当恪守社会公德，诚信经营，保障消费者的合法权益，不得有下列行为：
（一）在其他山药、地黄、牛膝、菊花产品的包装、宣传上使用易产生误解和混淆的名称、地名或者标识以及可能误导消费者的文字或者图案标志，使消费者将该产品误认为怀药产品；
（二）对怀药产品质量、性能、功能、销售状况、用户评价、曾获荣誉等作虚假宣传或者引人误解的商业宣传；
（三）编造、传播虚假信息或者误导性信息，贬低其他怀药生产经营者的产品或者服务。
禁止行为 · 「怀药生产经营者应当恪守社会公德，诚信经营，保障消费者的合法权益，不得有下列行为：」
-/
def check_5e700f32e097_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5e700f32e097_18 (x1 x2 x3 : Bool) :
    check_5e700f32e097_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5e700f32e097_18, and_assoc]
example : (check_5e700f32e097_18 false false false, check_5e700f32e097_18 false false true, check_5e700f32e097_18 true false false) =
    (false, true, true) := by decide

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文
第三十条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_5e700f32e097_30 := reached 20251001
theorem rule_5e700f32e097_30 (d : Nat) (h : check_5e700f32e097_30 d) (later : Nat) (le : d ≤ later) :
    check_5e700f32e097_30 later := reached_later h le
example : ¬ check_5e700f32e097_30 20250930 ∧ check_5e700f32e097_30 20251001 := by
  unfold check_5e700f32e097_30 reached
  decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文
第十六条　国土空间规划报送审批前，组织编制机关应当依法将国土空间规划草案予以公示，并采取论证会、听证会或者其他方式征求有关部门、专家和公众的意见。公示时间不得少于三十日。
经依法批准的国土空间规划，应当及时通过固定场所或者公共媒体向社会公布，法律、法规规定不得公开的除外。
市、县（市）国土空间总体规划应当自批准之日起三十日内，报本级人民代表大会常务委员会备案。
日数余量 · 「自批准之日起三十日内」
-/
def check_ad3f4c51018f_16 := remaining .day 30
theorem rule_ad3f4c51018f_16 (used : Nat) :
    (∃ r : Int, check_ad3f4c51018f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ad3f4c51018f_16 .day 29, check_ad3f4c51018f_16 .day 30, check_ad3f4c51018f_16 .day 31, check_ad3f4c51018f_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文
第三十五条　建设工程施工前，建设单位或者个人应当委托具有相应测绘资质的单位按照规划许可内容放线。
建筑工程施工至正负零或者地下管线工程覆土前，建设单位或者个人应当向自然资源和规划主管部门提出书面验线申请。自然资源和规划主管部门应当在五个工作日内进行验线。验线合格的，方可继续施工或者覆土；不合格的，责令停止施工并限期改正。
工作日数余量 · 「五个工作日内」
-/
def check_ad3f4c51018f_35 := remaining .workday 5
theorem rule_ad3f4c51018f_35 (used : Nat) :
    (∃ r : Int, check_ad3f4c51018f_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ad3f4c51018f_35 .workday 4, check_ad3f4c51018f_35 .workday 5, check_ad3f4c51018f_35 .workday 6, check_ad3f4c51018f_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文
第六十五条　市人民政府制定的规章应当在公布后三十日内，报国务院和省人民代表大会常务委员会、省人民政府、市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_2171a2ca3155_65 := remaining .day 30
theorem rule_2171a2ca3155_65 (used : Nat) :
    (∃ r : Int, check_2171a2ca3155_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2171a2ca3155_65 .day 29, check_2171a2ca3155_65 .day 30, check_2171a2ca3155_65 .day 31, check_2171a2ca3155_65 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文
第四十条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_0adaa575d7d1_40 := reached 20241001
theorem rule_0adaa575d7d1_40 (d : Nat) (h : check_0adaa575d7d1_40 d) (later : Nat) (le : d ≤ later) :
    check_0adaa575d7d1_40 later := reached_later h le
example : ¬ check_0adaa575d7d1_40 20240930 ∧ check_0adaa575d7d1_40 20241001 := by
  unfold check_0adaa575d7d1_40 reached
  decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第十六条　禁止下列损害、侵占城市道路的行为：
（一）擅自挖掘城市道路；
（二）擅自在城市道路范围内设置斜坡、台阶、减速带；
（三）擅自在城市道路范围内设置地桩、地锁等障碍设施。
禁止行为 · 「禁止下列损害、侵占城市道路的行为：」
-/
def check_207f9aafe634_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_207f9aafe634_16 (x1 x2 x3 : Bool) :
    check_207f9aafe634_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_207f9aafe634_16, and_assoc]
example : (check_207f9aafe634_16 false false false, check_207f9aafe634_16 false false true, check_207f9aafe634_16 true false false) =
    (false, true, true) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第二十三条　城市道路及公共场所范围内，禁止下列行为：
（一）在店外搭建各类大棚、围挡等；
（二）擅自摆摊设点、兜售物品等；
（三）擅自超出店铺门窗、外墙摆卖商品或者从事其他经营活动。
禁止行为 · 「城市道路及公共场所范围内，禁止下列行为：」
-/
def check_207f9aafe634_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_207f9aafe634_23 (x1 x2 x3 : Bool) :
    check_207f9aafe634_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_207f9aafe634_23, and_assoc]
example : (check_207f9aafe634_23 false false false, check_207f9aafe634_23 false false true, check_207f9aafe634_23 true false false) =
    (false, true, true) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第四十条　禁止下列损害公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）随意丢弃果皮（核）、纸屑、烟蒂、包装纸（袋、盒）、饮料罐（瓶）等废弃物；
（三）随意丢弃电池、荧光管、显示屏等有毒有害物品；
（四）随意倾倒污水、泔水；
（五）在人口集中地区、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（六）其他损害公共场所环境卫生的行为。
禁止行为 · 「禁止下列损害公共场所环境卫生的行为：」
-/
def check_207f9aafe634_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_207f9aafe634_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_207f9aafe634_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_207f9aafe634_40, and_assoc]
example : (check_207f9aafe634_40 false false false false false false, check_207f9aafe634_40 false false false false false true, check_207f9aafe634_40 true false false false false false) =
    (false, true, true) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第四十三条　违反本条例规定，有下列行为的，由市容环境卫生行政主管部门责令立即改正，拒不改正的，按照下列规定处罚：
（一）违反本条例第十三条第一款第二项、第二十六条第三款、第四十条第一项规定的，处五十元以上二百元以下罚款；
（二）违反本条例第二十三条第三项规定的，处五百元以上一千元以下罚款；
（三）违反本条例第二十六条第一款规定的，对实施者个人处五十元以上二百元以下罚款，对组织者处一千元以上五千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_207f9aafe634_43 := inBand 50000 100000
theorem rule_207f9aafe634_43 (fen : Nat) :
    check_207f9aafe634_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_207f9aafe634_43 49999, check_207f9aafe634_43 50000, check_207f9aafe634_43 100000, check_207f9aafe634_43 100001) =
    (false, true, true, false) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第四十四条　违反本条例规定，有下列行为的，由市容环境卫生行政主管部门责令限期改正，逾期未改正的，按照下列规定处罚：
（一）违反本条例第十三条第一款第三项规定的，处二百元以上一千元以下罚款；
（二）违反本条例第十四条第一款规定的，处二千元以上二万元以下罚款；
（三）违反本条例第十六条第二项、第三项规定的，处一百元以上五百元以下罚款；
（四）违反本条例第二十三条第一项规定的，处五百元以上一千元以下罚款；
（五）违反本条例第二十五条第二款规定的，处二百元以上一千元以下罚款；
（六）违反本条例第三十五条规定的，处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_207f9aafe634_44 := inBand 200000 2000000
theorem rule_207f9aafe634_44 (fen : Nat) :
    check_207f9aafe634_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_207f9aafe634_44 199999, check_207f9aafe634_44 200000, check_207f9aafe634_44 2000000, check_207f9aafe634_44 2000001) =
    (false, true, true, false) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第四十五条　违反本条例第十八条第一款规定，擅自堆放物料的，由市容环境卫生行政主管部门责令限期改正，逾期未改正的，处二百元以上一千元以下罚款；擅自搭建建（构）筑物或者其他设施的，由市容环境卫生行政主管部门责令限期拆除，逾期未拆除的，依法强制拆除，并处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_207f9aafe634_45 := inBand 20000 100000
theorem rule_207f9aafe634_45 (fen : Nat) :
    check_207f9aafe634_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_207f9aafe634_45 19999, check_207f9aafe634_45 20000, check_207f9aafe634_45 100000, check_207f9aafe634_45 100001) =
    (false, true, true, false) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第四十六条　违反本条例第二十一条第一款规定，擅自设置停车场的，由市容环境卫生行政主管部门责令限期改正，逾期未改正的，处五千元以上二万元以下罚款；擅自施划停车泊位的，由市容环境卫生行政主管部门责令限期改正，逾期未改正的，按每泊位处五百元罚款。
违反本条例第二十一条第二款规定，阻碍或者设置障碍影响停车泊位使用的，由市容环境卫生行政主管部门责令立即改正，拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_207f9aafe634_46 := inBand 500000 2000000
theorem rule_207f9aafe634_46 (fen : Nat) :
    check_207f9aafe634_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_207f9aafe634_46 499999, check_207f9aafe634_46 500000, check_207f9aafe634_46 2000000, check_207f9aafe634_46 2000001) =
    (false, true, true, false) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第四十七条　违反本条例第二十五条第三款规定，擅自设置大型户外广告的，由市容环境卫生行政主管部门责令限期拆除，逾期未拆除的，依法强制拆除，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_207f9aafe634_47 := inBand 1000000 10000000
theorem rule_207f9aafe634_47 (fen : Nat) :
    check_207f9aafe634_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_207f9aafe634_47 999999, check_207f9aafe634_47 1000000, check_207f9aafe634_47 10000000, check_207f9aafe634_47 10000001) =
    (false, true, true, false) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第四十八条　违反本条例第二十六条第二款规定的，由市容环境卫生行政主管部门责令清除，按每处处五十元以上二百元以下罚款，最高不得超过五千元。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_207f9aafe634_48 := inBand 5000 20000
theorem rule_207f9aafe634_48 (fen : Nat) :
    check_207f9aafe634_48 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_207f9aafe634_48 4999, check_207f9aafe634_48 5000, check_207f9aafe634_48 20000, check_207f9aafe634_48 20001) =
    (false, true, true, false) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第五十条　违反本条例第四十一条规定的，由市容环境卫生行政主管部门责令限期处理，逾期未处理的，予以没收，并处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_207f9aafe634_50 := inBand 5000 50000
theorem rule_207f9aafe634_50 (fen : Nat) :
    check_207f9aafe634_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_207f9aafe634_50 4999, check_207f9aafe634_50 5000, check_207f9aafe634_50 50000, check_207f9aafe634_50 50001) =
    (false, true, true, false) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第五十一条　城市市容和环境卫生管理执法人员有下列行为之一的，由其所在单位或者上级主管机关责令改正，对负有责任的领导人员和直接责任人员，依法给予处分：
（一）违法实施行政许可、行政处罚或者行政强制措施的；
（二）粗暴执法的；
（三）发现违法行为未依法制止、处罚的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「城市市容和环境卫生管理执法人员有下列行为之一的，由其所在单位或者上级主管机关责令改正，对负有责任的领导人员和直接责任人员，依法给予处分：」
-/
def check_207f9aafe634_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_207f9aafe634_51 (x1 x2 x3 x4 : Bool) :
    check_207f9aafe634_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_207f9aafe634_51, and_assoc]
example : (check_207f9aafe634_51 false false false false, check_207f9aafe634_51 false false false true, check_207f9aafe634_51 true false false false) =
    (false, true, true) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第二十六条　禁止下列损害城市绿地及其设施的行为：
（一）剥刮树皮，包裹树木，在树上刻划、钉钉、架线、拴
铁丝等；
（二）硬化树穴、树池，向树穴、树池内倾倒热水、酸液、
机油、泔水等妨害树木正常生长的物质；
（三）擅自采摘花果、采收种条、采挖种苗；
（四）损毁或者擅自挖掘花木、绿篱、草坪；
（五）损坏树木支架、栏杆、花坛、座椅、建筑小品、给排
水等设施；
（六）在城市绿地内取土、填埋，倾倒垃圾、污水，堆放杂
物等；
（七）在城市绿地内放牧、种植蔬菜等农作物；
（八）在草坪内停放车辆；
（九）擅自在城市绿地内设置商业摊点、服务摊点；
（十）其他损害城市绿地及其设施的行为。
禁止行为 · 「禁止下列损害城市绿地及其设施的行为：」
-/
def check_49d37d16ddd2_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_49d37d16ddd2_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_49d37d16ddd2_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_49d37d16ddd2_26, and_assoc]
example : (check_49d37d16ddd2_26 false false false false false false false false false false, check_49d37d16ddd2_26 false false false false false false false false false true, check_49d37d16ddd2_26 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第二十七条　任何单位和个人不得擅自砍伐、移植城市树木。
因建设或者其他特殊需要砍伐、移植城市树木的，由城市绿化行政主管部门审批，并按照国家有关规定补植树木或者采取其
他补救措施。
因抢险、处置突发事故等紧急情况需要砍伐城市树木的，可以先行处理，并及时通知管理单位和城市绿化行政主管部门；在
险情消除后三日内，到城市绿化行政主管部门备案。
因交通、生产等事故损坏花草树木或者绿化设施的，应当承
担赔偿责任。
日数余量 · 「三日内」
-/
def check_49d37d16ddd2_27 := remaining .day 3
theorem rule_49d37d16ddd2_27 (used : Nat) :
    (∃ r : Int, check_49d37d16ddd2_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_49d37d16ddd2_27 .day 2, check_49d37d16ddd2_27 .day 3, check_49d37d16ddd2_27 .day 4, check_49d37d16ddd2_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第三十六条　违反本条例第二十五条第一款规定的，责令限期退还、恢复原状，并处每平方米一千元以上五千元以下罚款；违反第三款规定，未按照规定期限恢复原状的，从逾期之日起，
处每日每平方米五十元以上一百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_49d37d16ddd2_36 := inBand 100000 500000
theorem rule_49d37d16ddd2_36 (fen : Nat) :
    check_49d37d16ddd2_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_49d37d16ddd2_36 99999, check_49d37d16ddd2_36 100000, check_49d37d16ddd2_36 500000, check_49d37d16ddd2_36 500001) =
    (false, true, true, false) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第三十七条　违反本条例第二十六条规定，损害城市绿地及其设施的，责令立即改正，停止侵害，可以并处一百元以上一千元以下罚款。造成城市绿地及其设施损坏的，应当承担赔偿责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_49d37d16ddd2_37 := inBand 10000 100000
theorem rule_49d37d16ddd2_37 (fen : Nat) :
    check_49d37d16ddd2_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_49d37d16ddd2_37 9999, check_49d37d16ddd2_37 10000, check_49d37d16ddd2_37 100000, check_49d37d16ddd2_37 100001) =
    (false, true, true, false) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第三十八条　违反本条例规定，有下列行为之一的，责令停止侵害、赔偿损失，并按照下列规定予以处罚；构成犯罪的，依
法追究刑事责任：
（一）违反第二十七条第一款规定，擅自砍伐、移植城市树
木的，处每株二千元以上二万元以下罚款；
（二）违反第二十八条第一款规定，擅自修剪行道树的，处
每株五百元以上一千元以下罚款；
（三）违反第三十条第一款规定，砍伐、擅自迁移古树名木
的，处每株十万元以上五十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_49d37d16ddd2_38 := inBand 200000 2000000
theorem rule_49d37d16ddd2_38 (fen : Nat) :
    check_49d37d16ddd2_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_49d37d16ddd2_38 199999, check_49d37d16ddd2_38 200000, check_49d37d16ddd2_38 2000000, check_49d37d16ddd2_38 2000001) =
    (false, true, true, false) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第四十二条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_49d37d16ddd2_42 := reached 20190101
theorem rule_49d37d16ddd2_42 (d : Nat) (h : check_49d37d16ddd2_42 d) (later : Nat) (le : d ≤ later) :
    check_49d37d16ddd2_42 later := reached_later h le
example : ¬ check_49d37d16ddd2_42 20181231 ∧ check_49d37d16ddd2_42 20190101 := by
  unfold check_49d37d16ddd2_42 reached
  decide

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文
第三十八条　违反本条例第二十四条、第二十五条规定的，由住房城乡建设等部门按照职责分工责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治；作出处罚决定的部门可以依法按日连续处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0abe56a7124d_38 := inBand 2000000 10000000
theorem rule_0abe56a7124d_38 (fen : Nat) :
    check_0abe56a7124d_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0abe56a7124d_38 1999999, check_0abe56a7124d_38 2000000, check_0abe56a7124d_38 10000000, check_0abe56a7124d_38 10000001) =
    (false, true, true, false) := by decide

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文
第三十九条　违反本条例第三十五条规定，未根据重污染天气应对预案制定重污染天气应对响应操作方案或者重污染天气应对响应操作方案未按照规定备案的，由生态环境主管部门责令改正，处一千元以上五千元以下罚款；未按照规定及时启动重污染天气应对响应操作方案的，由生态环境主管部门责令立即改正，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0abe56a7124d_39 := inBand 100000 500000
theorem rule_0abe56a7124d_39 (fen : Nat) :
    check_0abe56a7124d_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0abe56a7124d_39 99999, check_0abe56a7124d_39 100000, check_0abe56a7124d_39 500000, check_0abe56a7124d_39 500001) =
    (false, true, true, false) := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第三十条　在大沙河保护管理区内禁止下列行为：
（一）非法砍伐林木，毁损或者擅自挖掘花木、绿篱、草坪等；
（二）倾倒、堆放、填埋、焚烧生活垃圾、建筑垃圾、工业固体废物、医疗废物等；
（三）猎捕国家重点保护野生动物，破坏野生动物栖息地等；
（四）建设畜禽养殖场或者擅自开挖鱼塘等；
（五）炸鱼、毒鱼、电鱼或者使用禁用的渔具、网具进行捕捞；
（六）清洗车辆、动物或者其他物品；
（七）损坏堤防、护岸、闸坝等各类水工程建筑物以及防汛、水文、通讯、供电、观测等设施；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在大沙河保护管理区内禁止下列行为：」
-/
def check_dbc64dfbe1ad_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_dbc64dfbe1ad_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_dbc64dfbe1ad_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_dbc64dfbe1ad_30, and_assoc]
example : (check_dbc64dfbe1ad_30 false false false false false false false false, check_dbc64dfbe1ad_30 false false false false false false false true, check_dbc64dfbe1ad_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第三十一条　为了维护河道防洪效能，禁止下列行为：
（一）在河道管理范围内建设妨碍行洪的建筑物、构筑物，或者擅自采砂等破坏河床的行为；
（二）在堤防、护堤地保护范围内爆破、打井、采石、取土、挖筑坑塘等危害工程安全的行为；
（三）在河道内弃置、堆放阻碍行洪的物体，或者种植阻碍行洪的林木及高秆作物；
（四）其他影响河势稳定、危害防洪工程安全、妨碍河道行洪的行为。
禁止行为 · 「为了维护河道防洪效能，禁止下列行为：」
-/
def check_dbc64dfbe1ad_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dbc64dfbe1ad_31 (x1 x2 x3 x4 : Bool) :
    check_dbc64dfbe1ad_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dbc64dfbe1ad_31, and_assoc]
example : (check_dbc64dfbe1ad_31 false false false false, check_dbc64dfbe1ad_31 false false false true, check_dbc64dfbe1ad_31 true false false false) =
    (false, true, true) := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第四十二条　违反本条例第二十七条第二款规定，未经生态环境主管部门审查同意，新设、改设、扩大入河排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_dbc64dfbe1ad_42 := inBand 2000000 10000000
theorem rule_dbc64dfbe1ad_42 (fen : Nat) :
    check_dbc64dfbe1ad_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_dbc64dfbe1ad_42 1999999, check_dbc64dfbe1ad_42 2000000, check_dbc64dfbe1ad_42 10000000, check_dbc64dfbe1ad_42 10000001) =
    (false, true, true, false) := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第四十三条　违反本条例第三十条第四项规定，擅自开挖鱼塘的，由水行政主管部门责令停止违法行为，限期恢复原状，处五千元以上三万元以下罚款。
违反本条例第三十条第六项规定，清洗车辆、动物或者其他物品的，由水行政主管部门责令停止违法行为；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_dbc64dfbe1ad_43 := inBand 500000 3000000
theorem rule_dbc64dfbe1ad_43 (fen : Nat) :
    check_dbc64dfbe1ad_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_dbc64dfbe1ad_43 499999, check_dbc64dfbe1ad_43 500000, check_dbc64dfbe1ad_43 3000000, check_dbc64dfbe1ad_43 3000001) =
    (false, true, true, false) := by decide

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文
第十九条　太极拳代表性传承人有下列情形之一的，由市、温县人民政府文化和旅游主管部门依法取消其代表性传承人资格：
（一）丧失中华人民共和国国籍的；
（二）采取弄虚作假等不正当手段取得资格的；
（三）无正当理由不履行义务，累计两次评估不合格的；
（四）违反法律、法规或者违背社会公德，造成重大不良社会影响的；
（五）自愿放弃代表性传承人资格的；
（六）其他应当取消的情形。
任一情形 · 「太极拳代表性传承人有下列情形之一的，由市、温县人民政府文化和旅游主管部门依法取消其代表性传承人资格：」
-/
def check_39c6edf11b33_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_39c6edf11b33_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_39c6edf11b33_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_39c6edf11b33_19, and_assoc]
example : (check_39c6edf11b33_19 false false false false false false, check_39c6edf11b33_19 false false false false false true, check_39c6edf11b33_19 true false false false false false) =
    (false, true, true) := by decide

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文
第三十三条　本条例自2023年12月17日起施行。
施行日 · 「本条例自2023年12月17日起施行。」
-/
def check_39c6edf11b33_33 := reached 20231217
theorem rule_39c6edf11b33_33 (d : Nat) (h : check_39c6edf11b33_33 d) (later : Nat) (le : d ≤ later) :
    check_39c6edf11b33_33 later := reached_later h le
example : ¬ check_39c6edf11b33_33 20231216 ∧ check_39c6edf11b33_33 20231217 := by
  unfold check_39c6edf11b33_33 reached
  decide

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文
第二十八条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_9d349b93e0eb_28 := reached 20221001
theorem rule_9d349b93e0eb_28 (d : Nat) (h : check_9d349b93e0eb_28 d) (later : Nat) (le : d ≤ later) :
    check_9d349b93e0eb_28 later := reached_later h le
example : ¬ check_9d349b93e0eb_28 20220930 ∧ check_9d349b93e0eb_28 20221001 := by
  unfold check_9d349b93e0eb_28 reached
  decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文
第五十二条　违反本条例第二十一条规定，未按照规定的地点或者方式分类投放生活垃圾的，由环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_a155eacb85eb_52 := inBand 5000000 50000000
theorem rule_a155eacb85eb_52 (fen : Nat) :
    check_a155eacb85eb_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a155eacb85eb_52 4999999, check_a155eacb85eb_52 5000000, check_a155eacb85eb_52 50000000, check_a155eacb85eb_52 50000001) =
    (false, true, true, false) := by decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文
第五十三条　违反本条例第二十三条规定，生活垃圾分类投放管理责任人有下列行为之一的，由环境卫生主管部门责令限期改正；逾期未改正的，按照下列规定处罚：
（一）未按照规定设置生活垃圾分类收集容器的，处五百元以上二千元以下罚款；
（二）将分类后的生活垃圾移交给不符合要求的单位收集、运输的，处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_a155eacb85eb_53 := inBand 50000 200000
theorem rule_a155eacb85eb_53 (fen : Nat) :
    check_a155eacb85eb_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a155eacb85eb_53 49999, check_a155eacb85eb_53 50000, check_a155eacb85eb_53 200000, check_a155eacb85eb_53 200001) =
    (false, true, true, false) := by decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文
第五十四条　违反本条例第二十九条规定，生活垃圾收集、运输单位有下列行为之一的，由环境卫生主管部门责令改正，并按照下列规定处罚：
（一）运输车辆未做到密闭、完好和整洁的，处二千元以上二万元以下罚款；无明显生活垃圾分类标志、标识的，处一千元以上五千元以下罚款；
（二）未按照规定的时间、地点、线路分类收集、运输生活垃圾的，处二千元以上二万元以下罚款；
（三）将已经分类投放的生活垃圾混合收集、运输的，处五千元以上五万元以下罚款；
（四）擅自停业、歇业的，处一万元以上十万元以下罚款。
任一情形 · 「违反本条例第二十九条规定，生活垃圾收集、运输单位有下列行为之一的，由环境卫生主管部门责令改正，并按照下列规定处罚：」
-/
def check_a155eacb85eb_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a155eacb85eb_54 (x1 x2 x3 x4 : Bool) :
    check_a155eacb85eb_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a155eacb85eb_54, and_assoc]
example : (check_a155eacb85eb_54 false false false false, check_a155eacb85eb_54 false false false true, check_a155eacb85eb_54 true false false false) =
    (false, true, true) := by decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文
第五十六条　违反本条例第三十三条规定，生活垃圾处理单位有下列行为之一的，由环境卫生主管部门责令改正，处十万元以上一百万元以下罚款，没收违法所得：
（一）未配备处理设施设备，或者未保证其正常运行和使用的；
（二）将已经分类收集、运输的生活垃圾混合处理的；
（三）擅自停业、歇业的。
任一情形 · 「违反本条例第三十三条规定，生活垃圾处理单位有下列行为之一的，由环境卫生主管部门责令改正，处十万元以上一百万元以下罚款，没收违法所得：」
-/
def check_a155eacb85eb_56 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a155eacb85eb_56 (x1 x2 x3 : Bool) :
    check_a155eacb85eb_56 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a155eacb85eb_56, and_assoc]
example : (check_a155eacb85eb_56 false false false, check_a155eacb85eb_56 false false true, check_a155eacb85eb_56 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
