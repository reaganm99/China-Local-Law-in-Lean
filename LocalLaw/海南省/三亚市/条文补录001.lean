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

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文
第三十五条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_b5a4d57e07a4_35 := reached 20250601
theorem rule_b5a4d57e07a4_35 (d : Nat) (h : check_b5a4d57e07a4_35 d) (later : Nat) (le : d ≤ later) :
    check_b5a4d57e07a4_35 later := reached_later h le
example : ¬ check_b5a4d57e07a4_35 20250531 ∧ check_b5a4d57e07a4_35 20250601 := by
  unfold check_b5a4d57e07a4_35 reached
  decide

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文
第二十五条　乡村民宿工作人员发现住客有下列情形之一的，应当立即报告公安机关：
（一）冒用他人身份证件或者使用伪造、变造的身份证件的；
（二）携带危险物品、违禁物品、公安机关通报寻查的赃物或者其他可疑物品的；
（三）具有违法犯罪嫌疑或者被公安机关通缉的；
（四）法律、法规规定的其他情形。
任一情形 · 「乡村民宿工作人员发现住客有下列情形之一的，应当立即报告公安机关：」
-/
def check_c97512fdbe0e_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c97512fdbe0e_25 (x1 x2 x3 x4 : Bool) :
    check_c97512fdbe0e_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c97512fdbe0e_25, and_assoc]
example : (check_c97512fdbe0e_25 false false false false, check_c97512fdbe0e_25 false false false true, check_c97512fdbe0e_25 true false false false) =
    (false, true, true) := by decide

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文
第三十八条　市、区人民政府及有关部门在乡村民宿工作中有下列情形之一的，依法依规追究直接负责的主管人员和其他直接责任人员的责任：
（一）发现乡村民宿存在违法经营行为不予查处或者予以包庇的；
（二）对乡村民宿进行没有合法依据的检查、收费或者处罚的；
（三）负有化解纠纷职责，无正当理由拒不受理、化解乡村民宿消费纠纷的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、区人民政府及有关部门在乡村民宿工作中有下列情形之一的，依法依规追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_c97512fdbe0e_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c97512fdbe0e_38 (x1 x2 x3 x4 : Bool) :
    check_c97512fdbe0e_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c97512fdbe0e_38, and_assoc]
example : (check_c97512fdbe0e_38 false false false false, check_c97512fdbe0e_38 false false false true, check_c97512fdbe0e_38 true false false false) =
    (false, true, true) := by decide

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文
第四十一条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_c97512fdbe0e_41 := reached 20210801
theorem rule_c97512fdbe0e_41 (d : Nat) (h : check_c97512fdbe0e_41 d) (later : Nat) (le : d ≤ later) :
    check_c97512fdbe0e_41 later := reached_later h le
example : ¬ check_c97512fdbe0e_41 20210731 ∧ check_c97512fdbe0e_41 20210801 := by
  unfold check_c97512fdbe0e_41 reached
  decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文
第三十一条　违反本条例第十条第二款、第三款规定，侵占公园用地、擅自改变公园用地性质或者临时占用公园用地逾期不还的，由园林绿化主管部门责令限期退出、恢复原状，并按照占用公园用地面积处每日每平方米五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_e0227a6c11db_31 := inBand 5000 10000
theorem rule_e0227a6c11db_31 (fen : Nat) :
    check_e0227a6c11db_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_e0227a6c11db_31 4999, check_e0227a6c11db_31 5000, check_e0227a6c11db_31 10000, check_e0227a6c11db_31 10001) =
    (false, true, true, false) := by decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文
第三十三条　违反本条例第二十三条规定，产生噪声超过规定限值，干扰周围生活环境的，由公园管理服务机构（单位）进行劝阻。不听劝阻的，由公安机关处警告；警告后不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_e0227a6c11db_33 := inBand 20000 50000
theorem rule_e0227a6c11db_33 (fen : Nat) :
    check_e0227a6c11db_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_e0227a6c11db_33 19999, check_e0227a6c11db_33 20000, check_e0227a6c11db_33 50000, check_e0227a6c11db_33 50001) =
    (false, true, true, false) := by decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文
第三十四条　违反本条例第二十五条规定，违反规划设置商业服务摊点，或者擅自搭建经营设施、扩大经营面积的，由园林绿化主管部门责令迁出或者拆除、恢复原状，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_e0227a6c11db_34 := inBand 50000 500000
theorem rule_e0227a6c11db_34 (fen : Nat) :
    check_e0227a6c11db_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e0227a6c11db_34 49999, check_e0227a6c11db_34 50000, check_e0227a6c11db_34 500000, check_e0227a6c11db_34 500001) =
    (false, true, true, false) := by decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文
第三十六条　违反本条例第二十八条规定，携带禁止入园的动物进入公园，或者携带准入动物进入公园未以牵引等方式有效管护、未及时清理排泄物的，由公园管理服务机构（单位）要求其改正；拒不改正的，由园林绿化主管部门处五十元以上二百元以下罚款。
携带动物进入公园妨碍、危害他人，构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e0227a6c11db_36 := inBand 5000 20000
theorem rule_e0227a6c11db_36 (fen : Nat) :
    check_e0227a6c11db_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e0227a6c11db_36 4999, check_e0227a6c11db_36 5000, check_e0227a6c11db_36 20000, check_e0227a6c11db_36 20001) =
    (false, true, true, false) := by decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文
第三十七条　违反本条例第二十九条第二款第一至八项规定，有下列行为之一的，由园林绿化主管部门责令停止侵害、恢复原状，并处以罚款：
（一）偷盗、践踏、损毁树木花草，损坏设施设备的，处该物价值三倍罚款；
（二）非法捕捞水生动植物，伤害、捕捉园内动物，擅自放生野生动物的，处五十元以上二百元以下罚款；违反野生动植物保护有关法律、法规规定的，依照有关规定处罚；
（三）在公园禁止区域内游泳、垂钓、宿营的，处五十元以上二百元以下罚款；
（四）擅自流动兜售物品的，处五十元以上五百元以下罚款；
（五）擅自在建（构）筑物、公共设施、路面、树木上涂写、喷涂、张贴、吊挂物品的，每处处五十元以上一百元以下罚款；
（六）随地吐痰、吐槟榔汁、吐口香糖、便溺，乱扔果皮、纸屑等废弃物的，处五十元罚款；
（七）翻越围墙、栏杆、绿篱，擅自攀登、移动围栏、亭、廊、雕塑、标牌及其他公园设施的，处五十元以上二百元以下罚款；
（八）在公园内采石、取土或者焚烧的，处一千元以上二千元以下罚款。
违反本条例第二十九条第二款第九至十一项规定的，依照有关法律、法规的规定处罚。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_e0227a6c11db_37 := inBand 5000 50000
theorem rule_e0227a6c11db_37 (fen : Nat) :
    check_e0227a6c11db_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_e0227a6c11db_37 4999, check_e0227a6c11db_37 5000, check_e0227a6c11db_37 50000, check_e0227a6c11db_37 50001) =
    (false, true, true, false) := by decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文
第四十一条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_e0227a6c11db_41 := reached 20200601
theorem rule_e0227a6c11db_41 (d : Nat) (h : check_e0227a6c11db_41 d) (later : Nat) (le : d ≤ later) :
    check_e0227a6c11db_41 later := reached_later h le
example : ¬ check_e0227a6c11db_41 20200531 ∧ check_e0227a6c11db_41 20200601 := by
  unfold check_e0227a6c11db_41 reached
  decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文
第四十九条　地方性法规通过之日起十五日内，市人民代表大会常务委员会应当将报请批准地方性法规的书面报告、地方性法规文本以及草案的说明和必要的参阅资料报送省人民代表大会常务委员会。
省人民代表大会常务委员会批准决定对地方性法规作出修改的，市人民代表大会常务委员会应当依照批准决定进行修改。
日数余量 · 「十五日内」
-/
def check_f499fe853f4c_49 := remaining .day 15
theorem rule_f499fe853f4c_49 (used : Nat) :
    (∃ r : Int, check_f499fe853f4c_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f499fe853f4c_49 .day 14, check_f499fe853f4c_49 .day 15, check_f499fe853f4c_49 .day 16, check_f499fe853f4c_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文
第五十七条　地方性法规有下列情形之一的，市人民代表大会常务委员会应当根据维护法制统一的原则和改革发展的需要组织清理：
（一）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会或者法律、行政法规、本省省级地方性法规要求进行清理；
（二）因法律、行政法规、本省省级地方性法规制定、修改或者废止，需要进行清理；
（三）不适应经济社会发展需要；
（四）其他需要进行清理的情形。
任一情形 · 「地方性法规有下列情形之一的，市人民代表大会常务委员会应当根据维护法制统一的原则和改革发展的需要组织清理：」
-/
def check_f499fe853f4c_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f499fe853f4c_57 (x1 x2 x3 x4 : Bool) :
    check_f499fe853f4c_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f499fe853f4c_57, and_assoc]
example : (check_f499fe853f4c_57 false false false false, check_f499fe853f4c_57 false false false true, check_f499fe853f4c_57 true false false false) =
    (false, true, true) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文
第六十二条　市人民代表大会常务委员会法制工作机构应当自地方性法规公布之日起十日内，将有关备案材料送省人民代表大会常务委员会法制工作机构。
日数余量 · 「自地方性法规公布之日起十日内」
-/
def check_f499fe853f4c_62 := remaining .day 10
theorem rule_f499fe853f4c_62 (used : Nat) :
    (∃ r : Int, check_f499fe853f4c_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f499fe853f4c_62 .day 9, check_f499fe853f4c_62 .day 10, check_f499fe853f4c_62 .day 11, check_f499fe853f4c_62 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文
第六十六条　地方性法规规定明确要求有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自地方性法规施行之日起一年内作出规定，地方性法规对配套的具体规定制定期限另有规定的，从其规定。有关国家机关未能在期限内作出配套的具体规定的，应当在期限届满后十日内向市人民代表大会常务委员会书面说明情况。
日数余量 · 「十日内」
-/
def check_f499fe853f4c_66 := remaining .day 10
theorem rule_f499fe853f4c_66 (used : Nat) :
    (∃ r : Int, check_f499fe853f4c_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f499fe853f4c_66 .day 9, check_f499fe853f4c_66 .day 10, check_f499fe853f4c_66 .day 11, check_f499fe853f4c_66 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文
第三十五条　国家机关工作人员违反本条例，有下列行为之一的，依法给予处分：
（一）未依法组织编制或者擅自修改保护规划的；
（二）违反保护规划审批建设项目的；
（三）对历史建筑保护、修缮不及时，造成严重后果的；
（四）发现违法行为不予查处或者予以包庇的；
（五）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「国家机关工作人员违反本条例，有下列行为之一的，依法给予处分：」
-/
def check_f3a2a7d50f39_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f3a2a7d50f39_35 (x1 x2 x3 x4 x5 : Bool) :
    check_f3a2a7d50f39_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f3a2a7d50f39_35, and_assoc]
example : (check_f3a2a7d50f39_35 false false false false false, check_f3a2a7d50f39_35 false false false false true, check_f3a2a7d50f39_35 true false false false false) =
    (false, true, true) := by decide

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文
第三十七条　违反本条例规定，未经市自然资源和规划主管部门会同市旅游文化主管部门批准，有下列行为之一的，由综合行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，综合行政执法部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款：
（一）在历史文化名镇、名村核心保护范围内拆除历史建筑以外的建筑物、构筑物或者其他设施的；
（二）对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f3a2a7d50f39_37 := inBand 5000000 10000000
theorem rule_f3a2a7d50f39_37 (fen : Nat) :
    check_f3a2a7d50f39_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f3a2a7d50f39_37 4999999, check_f3a2a7d50f39_37 5000000, check_f3a2a7d50f39_37 10000000, check_f3a2a7d50f39_37 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文
第四十条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_f3a2a7d50f39_40 := reached 20210601
theorem rule_f3a2a7d50f39_40 (d : Nat) (h : check_f3a2a7d50f39_40 d) (later : Nat) (le : d ≤ later) :
    check_f3a2a7d50f39_40 later := reached_later h le
example : ¬ check_f3a2a7d50f39_40 20210531 ∧ check_f3a2a7d50f39_40 20210601 := by
  unfold check_f3a2a7d50f39_40 reached
  decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第二十六条　违反本办法第八条规定的，由住房和城乡建设等主管部门责令限期改正；拒不改正的，责令停工整治，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b054d8ec9ad5_26 := inBand 1000000 10000000
theorem rule_b054d8ec9ad5_26 (fen : Nat) :
    check_b054d8ec9ad5_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b054d8ec9ad5_26 999999, check_b054d8ec9ad5_26 1000000, check_b054d8ec9ad5_26 10000000, check_b054d8ec9ad5_26 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第二十七条　违反本办法第九条规定的，由住房和城乡建设等主管部门责令限期改正；拒不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b054d8ec9ad5_27 := inBand 1000000 10000000
theorem rule_b054d8ec9ad5_27 (fen : Nat) :
    check_b054d8ec9ad5_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b054d8ec9ad5_27 999999, check_b054d8ec9ad5_27 1000000, check_b054d8ec9ad5_27 10000000, check_b054d8ec9ad5_27 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第二十八条　违反本办法第十条、第十一条规定的，由住房和城乡建设等主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b054d8ec9ad5_28 := inBand 1000000 10000000
theorem rule_b054d8ec9ad5_28 (fen : Nat) :
    check_b054d8ec9ad5_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b054d8ec9ad5_28 999999, check_b054d8ec9ad5_28 1000000, check_b054d8ec9ad5_28 10000000, check_b054d8ec9ad5_28 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第二十九条　违反本办法第十二条规定的，由交通运输、住房和城乡建设主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b054d8ec9ad5_29 := inBand 1000000 10000000
theorem rule_b054d8ec9ad5_29 (fen : Nat) :
    check_b054d8ec9ad5_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b054d8ec9ad5_29 999999, check_b054d8ec9ad5_29 1000000, check_b054d8ec9ad5_29 10000000, check_b054d8ec9ad5_29 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第三十条　违反本办法第十五条第二项规定，运输车辆未采取密闭或者其他措施防止物料遗撒的，由公安机关责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
违反本办法第十五条第三项规定的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b054d8ec9ad5_30 := inBand 200000 2000000
theorem rule_b054d8ec9ad5_30 (fen : Nat) :
    check_b054d8ec9ad5_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b054d8ec9ad5_30 199999, check_b054d8ec9ad5_30 200000, check_b054d8ec9ad5_30 2000000, check_b054d8ec9ad5_30 2000001) =
    (false, true, true, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第三十二条　违反本办法第十八条第一款第二项至第六项规定的，由生态环境、住房和城乡建设、交通运输等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b054d8ec9ad5_32 := inBand 1000000 10000000
theorem rule_b054d8ec9ad5_32 (fen : Nat) :
    check_b054d8ec9ad5_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b054d8ec9ad5_32 999999, check_b054d8ec9ad5_32 1000000, check_b054d8ec9ad5_32 10000000, check_b054d8ec9ad5_32 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第三十三条　违反本办法第十九条第二款规定，矿产资源开采和加工企业未采取有效扬尘防治措施的，由自然资源和规划主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b054d8ec9ad5_33 := inBand 1000000 10000000
theorem rule_b054d8ec9ad5_33 (fen : Nat) :
    check_b054d8ec9ad5_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b054d8ec9ad5_33 999999, check_b054d8ec9ad5_33 1000000, check_b054d8ec9ad5_33 10000000, check_b054d8ec9ad5_33 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第三十八条　本办法自2020年1月1日起施行。
施行日 · 「本办法自2020年1月1日起施行。」
-/
def check_b054d8ec9ad5_38 := reached 20200101
theorem rule_b054d8ec9ad5_38 (d : Nat) (h : check_b054d8ec9ad5_38 d) (later : Nat) (le : d ≤ later) :
    check_b054d8ec9ad5_38 later := reached_later h le
example : ¬ check_b054d8ec9ad5_38 20191231 ∧ check_b054d8ec9ad5_38 20200101 := by
  unfold check_b054d8ec9ad5_38 reached
  decide

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文
第十八条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_0dba877a5a9f_18 := reached 20230701
theorem rule_0dba877a5a9f_18 (d : Nat) (h : check_0dba877a5a9f_18 d) (later : Nat) (le : d ≤ later) :
    check_0dba877a5a9f_18 later := reached_later h le
example : ¬ check_0dba877a5a9f_18 20230630 ∧ check_0dba877a5a9f_18 20230701 := by
  unfold check_0dba877a5a9f_18 reached
  decide

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文
第七条　旅游市场有关主管部门应当自列入旅游市场严重失信主体名单决定书送达之日起三个工作日内，将相关信息推送至社会信用主管部门。社会信用主管部门应当自收到相关信息之日起三个工作日内，在信用中国（海南）网站上公示旅游市场严重失信主体名单信息，并在公示期届满时自动停止公示。
旅游市场严重失信主体名单信息公示期最短为一年，最长为三年。法律、法规和国家有关规定另有规定的，从其规定。
工作日数余量 · 「自列入旅游市场严重失信主体名单决定书送达之日起三个工作日内」
-/
def check_d585718991e0_7 := remaining .workday 3
theorem rule_d585718991e0_7 (used : Nat) :
    (∃ r : Int, check_d585718991e0_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d585718991e0_7 .workday 2, check_d585718991e0_7 .workday 3, check_d585718991e0_7 .workday 4, check_d585718991e0_7 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文
第十条　因列入旅游市场严重失信主体名单的依据被撤销、变更等情形导致旅游经营者及其从业人员不再符合旅游市场严重失信主体名单认定要求的，旅游市场有关主管部门应当在作出撤销、变更等决定或者收到人民法院推送的法律文书后三个工作日内，作出并送达将其移出旅游市场严重失信主体名单的决定，同时将信用修复结果推送至社会信用主管部门。
工作日数余量 · 「三个工作日内」
-/
def check_d585718991e0_10 := remaining .workday 3
theorem rule_d585718991e0_10 (used : Nat) :
    (∃ r : Int, check_d585718991e0_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d585718991e0_10 .workday 2, check_d585718991e0_10 .workday 3, check_d585718991e0_10 .workday 4, check_d585718991e0_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文
第十一条　列入旅游市场严重失信主体名单的旅游经营者及其从业人员同时符合下列条件的，可以申请信用修复：
（一）公示满一年且决定书载明的公示期未届满；
（二）已经自觉履行生效的司法裁判文书、行政决定文书等法律文书中规定的义务；
（三）已经主动通过作出信用承诺、接受专题培训、参加公益慈善等方式进行信用修复，消除危害后果和不良影响；
（四）未再因违反旅游经营服务有关规定受到较重的行政处罚、被处以刑罚或者免予刑事处罚；
（五）不存在按照法律、法规和国家有关规定不予信用修复的情形。
旅游经营者及其从业人员申请信用修复的，可以向作出列入旅游市场严重失信主体名单决定的旅游市场有关主管部门提出申请。通过信用中国（海南）网站提出申请的，社会信用主管部门应当按照“谁认定、谁修复”原则，将信用修复申请及时推送至旅游市场有关主管部门。
旅游市场有关主管部门应当自收到信用修复申请之日起三个工作日内作出是否受理的决定。决定受理并准予信用修复的，应当自受理信用修复申请之日起七个工作日内作出并送达准予信用修复的决定，同时将信用修复结果推送至社会信用主管部门。因案情复杂或者需要进行核查，不能在规定期限内作出是否准予信用修复决定的，可以延长十个工作日。延长办理信用修复决定的，应当在期限届满前三个工作日书面告知申请人延长理由及预计办结时间。决定不予受理或者不准予信用修复的，应当书面告知申请人并说明理由。
工作日数余量 · 「自收到信用修复申请之日起三个工作日内」
-/
def check_d585718991e0_11 := remaining .workday 3
theorem rule_d585718991e0_11 (used : Nat) :
    (∃ r : Int, check_d585718991e0_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d585718991e0_11 .workday 2, check_d585718991e0_11 .workday 3, check_d585718991e0_11 .workday 4, check_d585718991e0_11 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文
第十三条　旅游经营者及其从业人员认为旅游市场严重失信主体名单信息存在错误、遗漏或者侵犯其合法权益的，可以向社会信用主管部门、旅游市场有关主管部门提出书面异议申请。社会信用主管部门、旅游市场有关主管部门应当自收到异议材料之日起一个工作日内作出异议标注，并在七个工作日内将核查及处理结果反馈申请人。情况复杂的，异议处理机构可以申请延期，经该机构负责人批准可延长核查期限，但整个异议处理期限累计不得超过十五个工作日。对于核查确实有误的，应当予以更正或者删除，并告知申请人；作出不予变更决定的，应当说明理由。
旅游经营者及其从业人员认为旅游市场严重失信主体名单信息管理活动中的行政行为侵犯其合法权益的，可以依法申请行政复议或提起行政诉讼。
工作日数余量 · 「自收到异议材料之日起一个工作日内」
-/
def check_d585718991e0_13 := remaining .workday 1
theorem rule_d585718991e0_13 (used : Nat) :
    (∃ r : Int, check_d585718991e0_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_d585718991e0_13 .workday 0, check_d585718991e0_13 .workday 1, check_d585718991e0_13 .workday 2, check_d585718991e0_13 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第二十四条　公安机关交通管理部门应当根据城市道路通行、停车供需变化等情况，每年对道路临时停车泊位进行评估，并根据评估结果进行调整。实施调整前，应当制定调整方案，公开征求社会公众的意见，并听取施划泊位周边公共停车场的经营者和有关单位、居民的意见。
有下列情形之一的，公安机关交通管理部门应当及时调整或者撤销道路临时停车泊位：
（一）道路交通状况发生变化，使用道路临时停车泊位已经影响车辆、行人正常通行的；
（二）道路周边停车场已经能够满足车辆停放需求的；
（三）因城市基础设施或者其他公共设施建设需要的；
（四）其他需要调整或者撤销的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当及时调整或者撤销道路临时停车泊位：」
-/
def check_1c2267857186_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c2267857186_24 (x1 x2 x3 x4 : Bool) :
    check_1c2267857186_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c2267857186_24, and_assoc]
example : (check_1c2267857186_24 false false false false, check_1c2267857186_24 false false false true, check_1c2267857186_24 true false false false) =
    (false, true, true) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第四十条　有下列情形之一的，免收车辆停放服务费：
（一）因办理业务而进入机关、事业单位专用停车场的社会车辆；
（二）执行任务的军车、警车、消防车、救灾抢险车、医疗救护车、市政设施维护维修车和殡葬车；
（三）残疾人专用车辆；
（四）肢体残疾人使用无障碍停车泊位的；
（五）在公共停车场、专用停车场、临时停车场停放不超过三十分钟或者在道路临时停车泊位停放不超过十五分钟的；
（六）国家和省、市规定应当免收车辆停放服务费的其他情形。
任一情形 · 「有下列情形之一的，免收车辆停放服务费：」
-/
def check_1c2267857186_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1c2267857186_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1c2267857186_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1c2267857186_40, and_assoc]
example : (check_1c2267857186_40 false false false false false false, check_1c2267857186_40 false false false false false true, check_1c2267857186_40 true false false false false false) =
    (false, true, true) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第四十三条　车辆停放者违反本条例第三十四条规定的，停车场经营者或者管理者应当予以劝阻；对不听劝阻的，由综合行政执法部门按照下列规定进行处罚：
（一）违反第二项规定，未按照允许停放的车辆类型停放车辆的，责令改正，处一百元的罚款；
（二）违反第五项规定，占用人行通道、消防通道或者无障碍通道的，分别依照《海南省实施<中华人民共和国道路交通安全法>办法》《海南自由贸易港消防条例》《海南省无障碍环境建设管理条例》的规定进行处罚；
（三）违反第六项规定，占用无障碍停车泊位的，依照《海南省无障碍环境建设管理条例》的规定进行处罚；
（四）违反第七项规定，停放载有危险物品的车辆的，责令立即驶离；拒不驶离的，可以将车辆拖离停放地，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_1c2267857186_43 := inBand 50000 100000
theorem rule_1c2267857186_43 (fen : Nat) :
    check_1c2267857186_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1c2267857186_43 49999, check_1c2267857186_43 50000, check_1c2267857186_43 100000, check_1c2267857186_43 100001) =
    (false, true, true, false) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第四十四条　车辆停放者违反本条例第三十五条第二项至第七项规定的，道路临时停车泊位经营者应当予以劝阻；不听劝阻的，由公安机关交通管理部门、综合行政执法部门按照职责指出违法行为，并予以口头警告，令其立即驶离。车辆停放者不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处一百元的罚款，并可以将车辆拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
车辆停放者违反本条例第三十五条第八项规定，停放载有危险物品的车辆的，道路临时停车泊位经营者应当予以劝阻；不听劝阻的，由公安机关交通管理部门、综合行政执法部门按照职责责令立即驶离；拒不驶离的，可以将车辆拖离停放地，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_1c2267857186_44 := inBand 50000 100000
theorem rule_1c2267857186_44 (fen : Nat) :
    check_1c2267857186_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1c2267857186_44 49999, check_1c2267857186_44 50000, check_1c2267857186_44 100000, check_1c2267857186_44 100001) =
    (false, true, true, false) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第四十六条　市、区人民政府及其有关部门在停车场规划、建设、管理过程中有下列情形之一的，由其所在单位、上级机关、主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行或者不正确履行职责的；
（二）截留、挪用、侵占停车场扶持资金或者车辆停放服务费的；
（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、区人民政府及其有关部门在停车场规划、建设、管理过程中有下列情形之一的，由其所在单位、上级机关、主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1c2267857186_46 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1c2267857186_46 (x1 x2 x3 : Bool) :
    check_1c2267857186_46 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1c2267857186_46, and_assoc]
example : (check_1c2267857186_46 false false false, check_1c2267857186_46 false false true, check_1c2267857186_46 true false false) =
    (false, true, true) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第四十九条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_1c2267857186_49 := reached 20220201
theorem rule_1c2267857186_49 (d : Nat) (h : check_1c2267857186_49 d) (later : Nat) (le : d ≤ later) :
    check_1c2267857186_49 later := reached_later h le
example : ¬ check_1c2267857186_49 20220131 ∧ check_1c2267857186_49 20220201 := by
  unfold check_1c2267857186_49 reached
  decide

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文
第十一条　违反本规定第四条第一款、第五条、第八条规定，在禁止燃放烟花爆竹的时间、地点燃放烟花爆竹或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_138ff6dea0f9_11 := inBand 10000 50000
theorem rule_138ff6dea0f9_11 (fen : Nat) :
    check_138ff6dea0f9_11 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_138ff6dea0f9_11 9999, check_138ff6dea0f9_11 10000, check_138ff6dea0f9_11 50000, check_138ff6dea0f9_11 50001) =
    (false, true, true, false) := by decide

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文
第十三条　违反本规定第七条规定，在禁止燃放烟花爆竹的区域内，销售烟花爆竹的，由安全生产监督管理部门责令停止违法行为，处二万元以上十万元以下的罚款，并没收非法经营的物品及违法所得。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_138ff6dea0f9_13 := inBand 2000000 10000000
theorem rule_138ff6dea0f9_13 (fen : Nat) :
    check_138ff6dea0f9_13 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_138ff6dea0f9_13 1999999, check_138ff6dea0f9_13 2000000, check_138ff6dea0f9_13 10000000, check_138ff6dea0f9_13 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文
第十八条　本规定自2019年 1月1日起施行。
施行日 · 「本规定自2019年1月1日起施行。」
-/
def check_138ff6dea0f9_18 := reached 20190101
theorem rule_138ff6dea0f9_18 (d : Nat) (h : check_138ff6dea0f9_18 d) (later : Nat) (le : d ≤ later) :
    check_138ff6dea0f9_18 later := reached_later h le
example : ¬ check_138ff6dea0f9_18 20181231 ∧ check_138ff6dea0f9_18 20190101 := by
  unfold check_138ff6dea0f9_18 reached
  decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第三十条　个人应当遵守社会卫生行为规范，维护环境卫生，在公共场所不得有下列行为：
（一）随地吐痰、吐槟榔渣汁、吐口香糖、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、塑料袋等废弃物；
（二）乱倒污水、粪便；
（三）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（四）在城市道路、建筑物、构筑物以及设施上乱涂写、乱刻画、乱张贴；
（五）在指定地点范围外堆放装修房屋产生的建筑垃圾；
（六）不及时清除所饲养宠物的排泄物；
（七）其他影响公共场所环境卫生的行为。
禁止行为 · 「个人应当遵守社会卫生行为规范，维护环境卫生，在公共场所不得有下列行为：」
-/
def check_d457c7ee24ad_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d457c7ee24ad_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d457c7ee24ad_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d457c7ee24ad_30, and_assoc]
example : (check_d457c7ee24ad_30 false false false false false false false, check_d457c7ee24ad_30 false false false false false false true, check_d457c7ee24ad_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第三十九条　违反本办法第二十二条第二款规定，不履行闲置空地卫生管理工作职责，导致该闲置空地环境卫生达不到国家和省卫生标准的，由综合行政执法部门责令限期改正；逾期不改正的，由综合行政执法部门对单位处五百元以上二千元以下的罚款；对个人处五十元以上五百元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_d457c7ee24ad_39 := inBand 50000 200000
theorem rule_d457c7ee24ad_39 (fen : Nat) :
    check_d457c7ee24ad_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d457c7ee24ad_39 49999, check_d457c7ee24ad_39 50000, check_d457c7ee24ad_39 200000, check_d457c7ee24ad_39 200001) =
    (false, true, true, false) := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第四十一条　违反本办法第二十六条第二项至第四项规定，单位和住宅小区严重缺乏环卫设施、不履行公共厕所保洁义务、有暴露垃圾或者卫生死角的，由综合行政执法部门责令限期改正；逾期不改正的，处二千元以上一万元以下的罚款；情节严重，对居民日常生活和身体健康造成严重不良影响的，处一万元以上二万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_d457c7ee24ad_41 := inBand 200000 1000000
theorem rule_d457c7ee24ad_41 (fen : Nat) :
    check_d457c7ee24ad_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d457c7ee24ad_41 199999, check_d457c7ee24ad_41 200000, check_d457c7ee24ad_41 1000000, check_d457c7ee24ad_41 1000001) =
    (false, true, true, false) := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第四十三条　违反本办法第二十九条第三款规定，在禁止吸烟场所吸烟（含电子烟）的，由综合行政执法部门给予批评教育，责令改正，并处五十元罚款；拒不改正的，处二百元以上五百元以下的罚款。
违反本办法第二十九条第四款规定，单位在禁止吸烟场所未设置醒目的禁止吸烟警语和标志、未对吸烟者进行劝阻的或者违规放置吸烟器具和附有烟草广告的标志和物品的，由综合行政执法部门给予警告，责令限期改正，对单位处一千元以上一万五千元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_d457c7ee24ad_43 := inBand 20000 50000
theorem rule_d457c7ee24ad_43 (fen : Nat) :
    check_d457c7ee24ad_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d457c7ee24ad_43 19999, check_d457c7ee24ad_43 20000, check_d457c7ee24ad_43 50000, check_d457c7ee24ad_43 50001) =
    (false, true, true, false) := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第四十四条　个人违反本办法第三十条第一项、第二项规定的，由综合行政执法部门责令立即清除，处五十元罚款。
个人违反本办法第三十条第三项规定，随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由综合行政执法部门责令改正，处一百元以上五百元以下的罚款，有违法所得的，没收违法所得。
个人违反本办法第三十条第四项规定，在城市道路、建筑物、构筑物以及设施上乱涂写、乱刻画、乱张贴的，由综合行政执法部门责令清除，处二百元以上一千元以下的罚款；情节严重的，处一千元以上二千元以下的罚款。
个人违反本办法第三十条第五项规定，在指定地点范围外堆放装修房屋产生的建筑垃圾的，由综合行政执法部门责令立即清除，处二百元以上五百元以下的罚款。
个人违反本办法第三十条第六项规定，不及时清除所饲养宠物在公共场所的排泄物的，由综合行政执法部门责令改正；拒不改正的，处五十元以上三百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_d457c7ee24ad_44 := inBand 10000 50000
theorem rule_d457c7ee24ad_44 (fen : Nat) :
    check_d457c7ee24ad_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d457c7ee24ad_44 9999, check_d457c7ee24ad_44 10000, check_d457c7ee24ad_44 50000, check_d457c7ee24ad_44 50001) =
    (false, true, true, false) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第十三条　电梯安装、改造、修理的施工单位应当遵守下列规定：
（一）施工前，编制安全施工方案，将施工的时间、地点和内容等情况，书面告知市场监督管理部门；
（二）施工时，检查电梯机房、井道、底坑、通道等土建工程是否符合电梯安全要求，落实安全防护措施，依照法律、法规的规定并按照安全技术规范的要求进行施工，如实记录施工过程；
（三）竣工验收后三十日内，将监督检验报告、质量证明文件等技术资料移交给电梯所有权人或者其委托的电梯使用单位；
（四）安装、改造、重大修理过程，经电梯检验机构按照安全技术规定进行监督检验，未经监督检验或者监督检验不合格的，不得交付使用；
（五）实施电梯改造的，更换电梯产品标牌，标明电梯改造单位名称、改造日期和改造资质证件编号等信息；
（六）法律、法规和安全技术规范规定的其他要求。
日数余量 · 「三十日内」
-/
def check_c81e1785719e_13 := remaining .day 30
theorem rule_c81e1785719e_13 (used : Nat) :
    (∃ r : Int, check_c81e1785719e_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c81e1785719e_13 .day 29, check_c81e1785719e_13 .day 30, check_c81e1785719e_13 .day 31, check_c81e1785719e_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第二十三条　从事监督检验、定期检验的电梯检验机构和提供自行检测服务的电梯检验、检测机构，应当经市场监督管理部门核准，并建立健全检验、检测管理和责任制度，配备相应的检验、检测人员和仪器设备。
电梯自行检测可以由具备相应条件的电梯使用单位自行开展或者由电梯使用单位委托向其提供电梯维护保养服务的单位开展，也可以由电梯使用单位委托经核准的电梯检验、检测机构实施。
提供自行检测服务的电梯检验、检测机构和开展自行检测的电梯使用单位、维护保养单位，应当在本市首次开展电梯自行检测工作前，将单位类型、办公场所、从业人员等信息书面告知市场监督管理部门。相关信息发生变更的，应当自变更之日起十日内书面告知市场监督管理部门。
电梯检验机构不得在本市同时承担电梯检验任务和电梯自行检测服务。
日数余量 · 「自变更之日起十日内」
-/
def check_c81e1785719e_23 := remaining .day 10
theorem rule_c81e1785719e_23 (used : Nat) :
    (∃ r : Int, check_c81e1785719e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c81e1785719e_23 .day 9, check_c81e1785719e_23 .day 10, check_c81e1785719e_23 .day 11, check_c81e1785719e_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第三十一条　建设单位违反本规定第九条第二款规定，选用的电梯不符合选型配置有关要求的，责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
受委托单位违反本规定第十二条第三款规定，违法转委托或者变相转委托电梯安装、改造、修理业务，或者设置技术障碍影响电梯正常运行的，责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
电梯安装、改造、修理的施工单位违反本规定第十三条第四项规定，安装、改造、重大修理过程未经监督检验的，责令限期改正；逾期未改正的，处五万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销生产许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_c81e1785719e_31 := inBand 5000000 20000000
theorem rule_c81e1785719e_31 (fen : Nat) :
    check_c81e1785719e_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c81e1785719e_31 4999999, check_c81e1785719e_31 5000000, check_c81e1785719e_31 20000000, check_c81e1785719e_31 20000001) =
    (false, true, true, false) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第三十二条　电梯使用单位违反本规定第十七条规定，依照下列规定予以处罚：
（一）违反第一款第一项规定，未按规定建立安全管理制度的，责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。法律、行政法规另有规定的，依照其规定执行；
（二）违反第一款第二项规定，未制定电梯事故应急专项预案的，责令限期改正；逾期未改正的，责令停止使用电梯，处一万元以上十万元以下罚款；
（三）违反第一款第三项规定，未在电梯显著位置张贴特种设备使用标志的，责令限期改正，逾期未改正的，责令停止使用电梯，处一万元以上十万元以下罚款；未在电梯显著位置张贴安全使用说明、安全注意事项和安全警示标志的，责令限期改正，逾期未改正的，责令停止使用电梯，处二万元以上十万元以下罚款；
（四）违反第一款第五项规定，未确保电梯应急照明、紧急报警、通话、视频监控等装置有效的，责令限期改正；逾期未改正的，责令停止使用电梯，处一万元以上五万元以下罚款；
（五）违反第一款第八项规定，电梯轿厢装修或者安装广告设施影响电梯安全性能或者改变轿厢、层门结构的，责令限期改正；逾期未改正的，责令停止使用电梯，处一万元以上五万元以下罚款；
（六）违反第一款第九项规定，电梯出现故障或者发生异常情况，停止使用电梯时未在电梯口显著位置设置停用标志和围挡的，责令限期改正，逾期未改正的，处二万元以上十万元以下罚款；未对其进行全面检查、消除事故隐患，继续使用的，责令停止使用电梯，处三万元以上三十万元以下罚款；
（七）违反第二款规定，未依法配备电梯安全总监和电梯安全员，或者未按规定对电梯安全总监和电梯安全员进行培训、考核的，责令限期改正；逾期未改正的，责令停止使用电梯，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c81e1785719e_32 := inBand 500000 5000000
theorem rule_c81e1785719e_32 (fen : Nat) :
    check_c81e1785719e_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c81e1785719e_32 499999, check_c81e1785719e_32 500000, check_c81e1785719e_32 5000000, check_c81e1785719e_32 5000001) =
    (false, true, true, false) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第三十七条　本规定自2024年5月1日起施行。
施行日 · 「本规定自2024年5月1日起施行。」
-/
def check_c81e1785719e_37 := reached 20240501
theorem rule_c81e1785719e_37 (d : Nat) (h : check_c81e1785719e_37 d) (later : Nat) (le : d ≤ later) :
    check_c81e1785719e_37 later := reached_later h le
example : ¬ check_c81e1785719e_37 20240430 ∧ check_c81e1785719e_37 20240501 := by
  unfold check_c81e1785719e_37 reached
  decide

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文
第七条　市园林行政管理部门应当会同市规划、土地等有关行政管理部门，根据城市总体规划、土地利用总体规划、绿地系统规划，组织编制白鹭公园规划，报市人民政府批准后实施，并在批准后的30个工作日内报市人民代表大会常务委员会备案。
经批准的白鹭公园规划不得擅自变更。确需变更的，应当依照法定程序报批和备案。
工作日数余量 · 「30个工作日内」
-/
def check_0ceddbb4cf84_7 := remaining .workday 30
theorem rule_0ceddbb4cf84_7 (used : Nat) :
    (∃ r : Int, check_0ceddbb4cf84_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_0ceddbb4cf84_7 .workday 29, check_0ceddbb4cf84_7 .workday 30, check_0ceddbb4cf84_7 .workday 31, check_0ceddbb4cf84_7 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文
第二十条　违反本规定第九条第一款规定或者第三款规定，侵占白鹭公园用地或者临时占用白鹭公园用地逾期不还的，由市园林行政管理部门责令限期退出，恢复原状，并按照临时占用绿地面积处每日每平方米50元以上100元以下的罚款；造成相关设施损坏的，应当承担赔偿责任。
罚款区间 · 「50元以上100元以下的罚款」
-/
def check_0ceddbb4cf84_20 := inBand 5000 10000
theorem rule_0ceddbb4cf84_20 (fen : Nat) :
    check_0ceddbb4cf84_20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_0ceddbb4cf84_20 4999, check_0ceddbb4cf84_20 5000, check_0ceddbb4cf84_20 10000, check_0ceddbb4cf84_20 10001) =
    (false, true, true, false) := by decide

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文
第二十四条　违反本规定第十五条第一款规定，在白鹭公园内开展文化、体育、娱乐等活动不服从白鹭公园管理机构管理的，由市园林行政管理部门处100元以上500元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def check_0ceddbb4cf84_24 := inBand 10000 50000
theorem rule_0ceddbb4cf84_24 (fen : Nat) :
    check_0ceddbb4cf84_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0ceddbb4cf84_24 9999, check_0ceddbb4cf84_24 10000, check_0ceddbb4cf84_24 50000, check_0ceddbb4cf84_24 50001) =
    (false, true, true, false) := by decide

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文
第二十五条　违反本规定第十七条规定，擅自将机动车辆、电动自行车驶入白鹭公园内的，由市园林行政管理部门处200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_0ceddbb4cf84_25 := inBand 20000 100000
theorem rule_0ceddbb4cf84_25 (fen : Nat) :
    check_0ceddbb4cf84_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0ceddbb4cf84_25 19999, check_0ceddbb4cf84_25 20000, check_0ceddbb4cf84_25 100000, check_0ceddbb4cf84_25 100001) =
    (false, true, true, false) := by decide

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文
第二十六条　违反本规定第十九条规定，有下列行为之一的，由市园林行政管理部门责令改正；拒不改正的，按照下列规定予以处罚；构成治安管理行为的，依照《中华人民共和国治安管理处罚法》的有关规定处罚：
（一）偷盗、践踏、损毁树木花草，损坏设备设施的，处以该树木花草或者设备设施价值3倍的罚款；有违法所得的，没收违法所得；
（二）倾倒垃圾、废渣、油类或者堆放杂物的，处500元以上5000元以下的罚款；
（三）挖坑取土或者焚烧垃圾的，处1000元以上2000元以下的罚款；
（四）游泳、捕鱼、垂钓、宿营、烧烤，燃放孔明灯和烟花爆竹，擅自在自然景物、园林建筑、雕塑及各类设施上攀爬、涂写、刻划的，处50元以上200元以下的罚款；
（五）兜售物品的，处100元以上500元以下的罚款；
（六）散发广告、随地吐痰、吐槟榔汁、吐口香糖、便溺，乱扔烟头、果皮（果核）等废弃物的，处50元以上100元以下的罚款。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_0ceddbb4cf84_26 := inBand 50000 500000
theorem rule_0ceddbb4cf84_26 (fen : Nat) :
    check_0ceddbb4cf84_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_0ceddbb4cf84_26 49999, check_0ceddbb4cf84_26 50000, check_0ceddbb4cf84_26 500000, check_0ceddbb4cf84_26 500001) =
    (false, true, true, false) := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第十六条　在餐厨垃圾产生、收运、处置过程中禁止下列行为：
（一）未依照本规定取得餐厨垃圾收运特许经营权擅自收运餐厨垃圾；
（二）未依照本规定取得餐厨垃圾处置特许经营权并取得餐厨垃圾处置服务行政许可擅自处置餐厨垃圾；
（三）随意倾倒、抛撒、堆放或者焚烧餐厨垃圾；
（四）在运输过程中沿途丢弃、遗撒餐厨垃圾；
（五）畜禽养殖场、养殖小区利用未经无害化处理的餐厨垃圾饲喂畜禽；
（六）将餐厨垃圾及其加工物用于食品生产加工和销售；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在餐厨垃圾产生、收运、处置过程中禁止下列行为：」
-/
def check_fcd175a53953_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fcd175a53953_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fcd175a53953_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fcd175a53953_16, and_assoc]
example : (check_fcd175a53953_16 false false false false false false false, check_fcd175a53953_16 false false false false false false true, check_fcd175a53953_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第十八条　餐厨垃圾收运、处置服务企业在特许经营期间有下列情形之一的，市环境卫生主管部门应当依法终止特许经营协议，取消其特许经营权，并可以实施临时接管：
（一）擅自转让、出租特许经营权，或者将所经营的财产进行处置、抵押的；
（二）采用的技术、工艺不符合国家标准，或者明显落后且拒不改进的；
（三）收运、处置能力不足且拒不改进的；
（四）收运、处置失当导致所负责区域范围内出现重大环境污染事故的；
（五）擅自停业、歇业，严重影响到社会公共利益和安全的；
（六）非法销售废弃食用油脂的；
（七）法律、法规规定的其他情形。
任一情形 · 「餐厨垃圾收运、处置服务企业在特许经营期间有下列情形之一的，市环境卫生主管部门应当依法终止特许经营协议，取消其特许经营权，并可以实施临时接管：」
-/
def check_fcd175a53953_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fcd175a53953_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fcd175a53953_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fcd175a53953_18, and_assoc]
example : (check_fcd175a53953_18 false false false false false false false, check_fcd175a53953_18 false false false false false false true, check_fcd175a53953_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第二十四条　违反本规定第十二条，餐厨垃圾产生者和收运、处置服务企业未执行台账或者联单管理制度的，由综合行政执法部门责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_fcd175a53953_24 := inBand 100000 1000000
theorem rule_fcd175a53953_24 (fen : Nat) :
    check_fcd175a53953_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_fcd175a53953_24 99999, check_fcd175a53953_24 100000, check_fcd175a53953_24 1000000, check_fcd175a53953_24 1000001) =
    (false, true, true, false) := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第二十五条　违反本规定第十三条第一项至第四项，餐厨垃圾产生者未按照规定单独投放、分类存放、密闭存储餐厨垃圾，未使用符合标准的餐厨垃圾专用收集容器，未按照有关规定安装油水分离设施，或者未保持收集容器、设施完好、封闭、整洁的，由综合行政执法部门责令限期改正；逾期不改正的，处以一千元以上五千元以下的罚款。
违反本规定第十三条第五项，餐厨垃圾产生者未在指定的接收点分类交付餐厨垃圾的，由综合行政执法部门责令改正；情节严重的，对单位处以五万元以上五十万元以下的罚款，对个人处以一百元以上五百元以下的罚款。
违反本规定第十三条第六项，餐厨垃圾产生者未将餐厨垃圾交付给依照本规定取得餐厨垃圾收运特许经营权的企业收运，造成餐厨垃圾未按照规定进行无害化处理后果的，由综合行政执法部门责令改正，对单位处以十万元以上一百万元以下的罚款，对个人处以三百元以上五百元以下的罚款，有违法所得的，没收违法所得。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_fcd175a53953_25 := inBand 100000 500000
theorem rule_fcd175a53953_25 (fen : Nat) :
    check_fcd175a53953_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fcd175a53953_25 99999, check_fcd175a53953_25 100000, check_fcd175a53953_25 500000, check_fcd175a53953_25 500001) =
    (false, true, true, false) := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第二十六条　违反本规定第十四条第一项，餐厨垃圾收运服务企业未按时在指定的接收点分类收运餐厨垃圾的，由综合行政执法部门责令停止违法行为，限期改正，处以一万元以上五万元以下的罚款。
违反本规定第十四条第二项，餐厨垃圾收运服务企业未保持餐厨垃圾收运车辆密闭、完好、整洁的，由综合行政执法部门责令改正，处以二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
违反本规定第十四条第三项，餐厨垃圾收运服务企业未将收运的餐厨垃圾交付给依照本规定取得餐厨垃圾处置特许经营权并取得餐厨垃圾处置服务行政许可的企业进行无害化处理的，由综合行政执法部门责令改正，处以十万元以上一百万元以下的罚款，有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_fcd175a53953_26 := inBand 1000000 5000000
theorem rule_fcd175a53953_26 (fen : Nat) :
    check_fcd175a53953_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fcd175a53953_26 999999, check_fcd175a53953_26 1000000, check_fcd175a53953_26 5000000, check_fcd175a53953_26 5000001) =
    (false, true, true, false) := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第二十八条　违反本规定第十六条第一项，未依照本规定取得餐厨垃圾收运特许经营权擅自收运餐厨垃圾的，由综合行政执法部门责令改正，对单位处以五千元以上五万元以下的罚款，对个人处以一百元以上三百元以下的罚款；造成餐厨垃圾未按照规定进行无害化处理后果的，由综合行政执法部门责令改正，对单位处以十万元以上一百万元以下的罚款，对个人处以三百元以上五百元以下的罚款，有违法所得的，没收违法所得。
违反本规定第十六条第二项，未依照本规定取得餐厨垃圾处置特许经营权并取得餐厨垃圾处置服务行政许可擅自处置餐厨垃圾的，由综合行政执法部门责令改正，对单位处以五千元以上五万元以下的罚款，对个人处以一百元以上三百元以下的罚款；未按照规定对餐厨垃圾进行无害化处理的，由综合行政执法部门责令改正，对单位处以十万元以上一百万元以下的罚款，对个人处以三百元以上五百元以下的罚款，有违法所得的，没收违法所得。
违反本规定第十六条第三项、第四项，随意倾倒、抛撒、堆放或者焚烧餐厨垃圾，或者在运输过程中沿途丢弃、遗撒餐厨垃圾的，由综合行政执法部门责令改正，对单位处以五万元以上五十万元以下的罚款，对个人处以一百元以上五百元以下的罚款，有违法所得的，没收违法所得。
违反本规定第十六条第五项，畜禽养殖场、养殖小区利用未经无害化处理的餐厨垃圾饲喂畜禽的，由综合行政执法部门责令改正，处以十万元以上一百万元以下的罚款，有违法所得的，没收违法所得。
违反本规定第十六条第六项，将餐厨垃圾及其加工物用于食品生产加工和销售的，由综合行政执法部门依照《中华人民共和国食品安全法》等法律、法规的规定处罚。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_fcd175a53953_28 := inBand 5000000 50000000
theorem rule_fcd175a53953_28 (fen : Nat) :
    check_fcd175a53953_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_fcd175a53953_28 4999999, check_fcd175a53953_28 5000000, check_fcd175a53953_28 50000000, check_fcd175a53953_28 50000001) =
    (false, true, true, false) := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文
第二十四条　违反本办法第十二条规定，未安装油烟净化设施或者已安装油烟净化设施但未正常使用的，由综合行政执法等部门责令改正，处五千元以上二万元以下罚款，造成超标排放油烟等严重后果的，处二万元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_314e030b4cd6_24 := inBand 500000 2000000
theorem rule_314e030b4cd6_24 (fen : Nat) :
    check_314e030b4cd6_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_314e030b4cd6_24 499999, check_314e030b4cd6_24 500000, check_314e030b4cd6_24 2000000, check_314e030b4cd6_24 2000001) =
    (false, true, true, false) := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文
第二十六条　违反本办法第十五条规定，除市、区人民政府划定区域外，在城市建成区内从事露天烧烤、骑墙（窗）烧烤，或者为露天烧烤、骑墙（窗）烧烤提供场地的，由综合行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_314e030b4cd6_26 := inBand 50000 2000000
theorem rule_314e030b4cd6_26 (fen : Nat) :
    check_314e030b4cd6_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_314e030b4cd6_26 49999, check_314e030b4cd6_26 50000, check_314e030b4cd6_26 2000000, check_314e030b4cd6_26 2000001) =
    (false, true, true, false) := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文
第三十三条　本办法自2020年1月1日起施行。
施行日 · 「本办法自2020年1月1日起施行。」
-/
def check_314e030b4cd6_33 := reached 20200101
theorem rule_314e030b4cd6_33 (d : Nat) (h : check_314e030b4cd6_33 d) (later : Nat) (le : d ≤ later) :
    check_314e030b4cd6_33 later := reached_later h le
example : ¬ check_314e030b4cd6_33 20191231 ∧ check_314e030b4cd6_33 20200101 := by
  unfold check_314e030b4cd6_33 reached
  decide

end LocalLaw.Supplement
