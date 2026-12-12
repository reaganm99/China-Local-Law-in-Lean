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

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文
第十六条　承担政务服务事项的公共服务主体应当公布证明事项清单，列明设定依据、索要单位、开具单位、办理指南等，并在新证明事项实施或者原有证明事项取消之日起五个工作日内完成清单更新。全面压缩证明事项的设定范围，未纳入清单的证明事项，不得要求市场主体提供。
各级人民政府及其有关部门应当加强证明的互认共享，不得重复向市场主体索要证明。
工作日数余量 · 「五个工作日内」
-/
def check_5f37970b3d5d_16 := remaining .workday 5
theorem rule_5f37970b3d5d_16 (used : Nat) :
    (∃ r : Int, check_5f37970b3d5d_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5f37970b3d5d_16 .workday 4, check_5f37970b3d5d_16 .workday 5, check_5f37970b3d5d_16 .workday 6, check_5f37970b3d5d_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文
第六十条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_5f37970b3d5d_60 := reached 20220501
theorem rule_5f37970b3d5d_60 (d : Nat) (h : check_5f37970b3d5d_60 d) (later : Nat) (le : d ≤ later) :
    check_5f37970b3d5d_60 later := reached_later h le
example : ¬ check_5f37970b3d5d_60 20220430 ∧ check_5f37970b3d5d_60 20220501 := by
  unfold check_5f37970b3d5d_60 reached
  decide

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文
第三十一条　公园内禁止下列行为：
（一）在树木和公共设施上涂、写、刻、画和悬挂重物；
（二）攀、折、钉、栓树木，采摘花草，践踏地被；
（三）乱扔果皮、果核、纸屑、烟蒂、玻璃瓶（渣）、饮料罐、口香糖、包装袋（盒）等废弃物；
（四）擅自在公共场所、绿地或者林地上搭建各类设施、建（构）筑物；
（五）损坏树木支架、栏杆、花基、座椅、园灯、建筑小品、垃圾箱等设施；
（六）在非指定区域游泳、垂钓、烧烤、露宿；
（七）圈占公园内亭、台、廊、榭等公共场所、绿地或者林地；
（八）放生动物或者擅自种植植物；
（九）在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动；
（十）从事其他违反法律、法规和社会公序良俗的活动。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_ef5102b19337_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ef5102b19337_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ef5102b19337_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ef5102b19337_31, and_assoc]
example : (check_ef5102b19337_31 false false false false false false false false false false, check_ef5102b19337_31 false false false false false false false false false true, check_ef5102b19337_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文
第三十三条　违反本条例第十二条规定，公园内设置水、电、燃气、通信等管线和其他市政设施，不符合公园景观及相关安全规范要求的，由园林行政主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_ef5102b19337_33 := inBand 3000000 10000000
theorem rule_ef5102b19337_33 (fen : Nat) :
    check_ef5102b19337_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_ef5102b19337_33 2999999, check_ef5102b19337_33 3000000, check_ef5102b19337_33 10000000, check_ef5102b19337_33 10000001) =
    (false, true, true, false) := by decide

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文
第三十四条　违反本条例第二十七条第一款规定超过环境噪声限值开展各类活动的，违反第三款规定在公园内使用高音广播喇叭的，由园林行政主管部门予以警告，责令改正，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ef5102b19337_34 := inBand 20000 100000
theorem rule_ef5102b19337_34 (fen : Nat) :
    check_ef5102b19337_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ef5102b19337_34 19999, check_ef5102b19337_34 20000, check_ef5102b19337_34 100000, check_ef5102b19337_34 100001) =
    (false, true, true, false) := by decide

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文
第三十六条　违反本条例第三十一条规定的，由园林行政主管部门按照下列规定予以处罚：
（一）违反第一项至第三项规定的，责令停止侵害、恢复原状，并处一百元以上五百元以下罚款。
（二）违反第四项规定的，责令停止侵害、恢复原状，并处五百元以上一千元以下罚款。
（三）违反第五项规定的，责令停止侵害、恢复原状，并处设施造价的二倍罚款。
（四）违反第六项规定的，予以警告，责令改正，并处五十元以下罚款。
（五）违反第七项、第八项规定的，予以警告，责令改正，并处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ef5102b19337_36 := inBand 10000 50000
theorem rule_ef5102b19337_36 (fen : Nat) :
    check_ef5102b19337_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ef5102b19337_36 9999, check_ef5102b19337_36 10000, check_ef5102b19337_36 50000, check_ef5102b19337_36 50001) =
    (false, true, true, false) := by decide

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文
第四十条　本条例自2019年4月10日起施行。
施行日 · 「本条例自2019年4月10日起施行。」
-/
def check_ef5102b19337_40 := reached 20190410
theorem rule_ef5102b19337_40 (d : Nat) (h : check_ef5102b19337_40 d) (later : Nat) (le : d ≤ later) :
    check_ef5102b19337_40 later := reached_later h le
example : ¬ check_ef5102b19337_40 20190409 ∧ check_ef5102b19337_40 20190410 := by
  unfold check_ef5102b19337_40 reached
  decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文
第七十一条　市人民代表大会及其常务委员会制定的地方性法规，应当于通过之日起三十日内报请省人民代表大会常务委员会批准。
报请批准地方性法规的报告应当同时提交法规文本及其说明。
日数余量 · 「三十日内」
-/
def check_8f14e4ea4198_71 := remaining .day 30
theorem rule_8f14e4ea4198_71 (used : Nat) :
    (∃ r : Int, check_8f14e4ea4198_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8f14e4ea4198_71 .day 29, check_8f14e4ea4198_71 .day 30, check_8f14e4ea4198_71 .day 31, check_8f14e4ea4198_71 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文
第七十三条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内将常务委员会发布的公告、法规文本及其说明的纸质版本和电子版本报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_8f14e4ea4198_73 := remaining .day 15
theorem rule_8f14e4ea4198_73 (used : Nat) :
    (∃ r : Int, check_8f14e4ea4198_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8f14e4ea4198_73 .day 14, check_8f14e4ea4198_73 .day 15, check_8f14e4ea4198_73 .day 16, check_8f14e4ea4198_73 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文
第八十一条　地方性法规解释，应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_8f14e4ea4198_81 := remaining .day 15
theorem rule_8f14e4ea4198_81 (used : Nat) :
    (∃ r : Int, check_8f14e4ea4198_81 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8f14e4ea4198_81 .day 14, check_8f14e4ea4198_81 .day 15, check_8f14e4ea4198_81 .day 16, check_8f14e4ea4198_81 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文
第二十九条　市、县（市、区）人民政府及其有关主管部门违反本条例规定，有下列行为之一的，由上级行政机关或者其他有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定进行普查调查、申报、名录管理等工作的；
（二）未按照规定组织编制、公布保护规划、建立历史建筑档案的；
（三）未按照规定设置保护标志的；
（四）不履行监督管理职责或者发现违法行为不予处理的；
（五）其他违反法律法规规定行为的。
任一情形 · 「市、县（市、区）人民政府及其有关主管部门违反本条例规定，有下列行为之一的，由上级行政机关或者其他有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_80df0ed8ef3c_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_80df0ed8ef3c_29 (x1 x2 x3 x4 x5 : Bool) :
    check_80df0ed8ef3c_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_80df0ed8ef3c_29, and_assoc]
example : (check_80df0ed8ef3c_29 false false false false false, check_80df0ed8ef3c_29 false false false false true, check_80df0ed8ef3c_29 true false false false false) =
    (false, true, true) := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文
第三十一条　违反本条例第十九条规定，损坏或者擅自迁移、拆除历史建筑的，由自然资源主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，自然资源主管部门依法可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_80df0ed8ef3c_31 := inBand 20000000 50000000
theorem rule_80df0ed8ef3c_31 (fen : Nat) :
    check_80df0ed8ef3c_31 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_80df0ed8ef3c_31 19999999, check_80df0ed8ef3c_31 20000000, check_80df0ed8ef3c_31 50000000, check_80df0ed8ef3c_31 50000001) =
    (false, true, true, false) := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文
第三十二条　违反本条例第二十一条规定，未经批准，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由自然资源主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，自然资源主管部门依法可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_80df0ed8ef3c_32 := inBand 5000000 10000000
theorem rule_80df0ed8ef3c_32 (fen : Nat) :
    check_80df0ed8ef3c_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_80df0ed8ef3c_32 4999999, check_80df0ed8ef3c_32 5000000, check_80df0ed8ef3c_32 10000000, check_80df0ed8ef3c_32 10000001) =
    (false, true, true, false) := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文
第二十三条　在城市绿地内，禁止下列行为：
（一）堆放、焚烧物料；
（二）攀摘公共树木的枝叶花果，践踏地被，丢弃废弃物；
（三）损坏绿化的商业、娱乐活动；
（四）法律法规规定的其他损坏城市绿化及其设施的行为。
禁止行为 · 「在城市绿地内，禁止下列行为：」
-/
def check_da9342de2aa1_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_da9342de2aa1_23 (x1 x2 x3 x4 : Bool) :
    check_da9342de2aa1_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_da9342de2aa1_23, and_assoc]
example : (check_da9342de2aa1_23 false false false false, check_da9342de2aa1_23 false false false true, check_da9342de2aa1_23 true false false false) =
    (false, true, true) := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文
第三十五条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、果核、纸屑、烟蒂、玻璃瓶（渣）、饮料罐、口香糖、包装袋（盒）等废弃物；
（三）占用道路、广场从事车辆清洗活动；
（四）乱扔动物尸体；
（五）临街商铺、摊档不及时清理其经营产生的废弃物；
（六）在露天场所或者垃圾收集容器内焚烧树叶、枯草、垃圾或者其他废弃物；
（七）法律法规规定的其他影响城市环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_da9342de2aa1_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_da9342de2aa1_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_da9342de2aa1_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_da9342de2aa1_35, and_assoc]
example : (check_da9342de2aa1_35 false false false false false false false, check_da9342de2aa1_35 false false false false false false true, check_da9342de2aa1_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文
第四十九条　违反市容管理的行为，按照下列规定予以处罚：
（一）违反本条例第十七条第三款规定的，责令改正，限期清理、拆除，并可处五十元以上五百元以下罚款。
（二）违反本条例第十八条第二款规定，未按照规定设置围栏和警示标志的，责令限期改正，并可处二万元以下罚款。
（三）违反本条例第二十四条第二款规定，对图案、文字、灯光显示不全或者污浊、腐蚀、陈旧、破损的户外广告设施没有及时维修或者更换的，责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
（四）违反本条例第二十五条第一款规定的，责令限期纠正违法行为、采取补救措施，并可处五十元以上五百元以下罚款。
（五）违反本条例第二十六条规定的，责令改正；拒不改正的，处二十元以上二百元以下罚款。
（六）违反本条例第二十八条第一款规定，在公共场所摆摊设点的，责令改正；拒不改正的，处二十元以上二百元以下罚款。擅自占用城市道路、人行天桥、人行地下通道以及其他公共场所堆放物料、搭建建（构）筑物或者其他设施的，责令停止违法行为，限期清理、拆除或者采取补救措施，并可处五百元以上五千元以下罚款。违反第二款规定，使用结束后没有及时清除产生的垃圾等废弃物的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
（七）违反本条例第二十九条规定的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_da9342de2aa1_49 := inBand 500000 3000000
theorem rule_da9342de2aa1_49 (fen : Nat) :
    check_da9342de2aa1_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_da9342de2aa1_49 499999, check_da9342de2aa1_49 500000, check_da9342de2aa1_49 3000000, check_da9342de2aa1_49 3000001) =
    (false, true, true, false) := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文
第五十条　违反环境卫生管理的行为，按照下列规定予以处罚：
（一）违反本条例第三十四条第二款规定，损坏环境卫生设施的，责令恢复原状，并可处重建价二倍以上十倍以下罚款，罚款数额最高不得超过三万元。
（二）违反本条例第四十条第一项、第二项规定的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。违反第三项、第四项规定的，责令限期改正，并处二千元以上五千元以下罚款。
（三）违反本条例第四十三条规定，未即时清理宠物在公共场所的排泄物，污染市容环境卫生的，责令改正，清除污物，处五十元以上二百元以下罚款。
（四）违反本条例第四十四条规定，没有采取围挡、遮盖等措施，影响市容环境的，责令限期改正，并可处五百元以上二千元以下罚款。
（五）违反本条例第四十五条规定，场内乱扔垃圾、积存的污渍污水严重、有鼠蝇蚊蟑等病媒生物孳生地、乱堆放杂物，影响环境卫生整洁的，责令改正；拒不改正的，对开办者、经营管理者处一千元以上五千元以下罚款。
（六）违反本条例第四十六条规定，未将厕所粪便排入化粪池直接进入城区污水系统，或者未倾倒在指定场所容器内的；未将清掏的粪便运至指定地点处置，或者未及时疏通、清除的，责令限期改正，并可处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_da9342de2aa1_50 := inBand 1000000 10000000
theorem rule_da9342de2aa1_50 (fen : Nat) :
    check_da9342de2aa1_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_da9342de2aa1_50 999999, check_da9342de2aa1_50 1000000, check_da9342de2aa1_50 10000000, check_da9342de2aa1_50 10000001) =
    (false, true, true, false) := by decide

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文
第二十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_ac42e859a8df_22 := reached 20230101
theorem rule_ac42e859a8df_22 (d : Nat) (h : check_ac42e859a8df_22 d) (later : Nat) (le : d ≤ later) :
    check_ac42e859a8df_22 later := reached_later h le
example : ¬ check_ac42e859a8df_22 20221231 ∧ check_ac42e859a8df_22 20230101 := by
  unfold check_ac42e859a8df_22 reached
  decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第十三条　一级保护区为核心景区，包括镜湖、环湖路内侧和火山地质遗迹剖面。
除在二级、三级保护区内禁止的行为外，一级保护区内还禁止下列行为：
（一）在镜湖游泳；
（二）投食喂鱼、捕鱼、放生；
（三）向水体排放污水、废水或者倾倒废弃物。
禁止行为 · 「除在二级、三级保护区内禁止的行为外，一级保护区内还禁止下列行为：」
-/
def check_d16a7ba4c34c_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d16a7ba4c34c_13 (x1 x2 x3 : Bool) :
    check_d16a7ba4c34c_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d16a7ba4c34c_13, and_assoc]
example : (check_d16a7ba4c34c_13 false false false, check_d16a7ba4c34c_13 false false true, check_d16a7ba4c34c_13 true false false) =
    (false, true, true) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第十四条　二级保护区包括镜湖周边、楞严寺、白衣庵、负氧离子富集区。
除在三级保护区内禁止的行为外，二级保护区内还禁止下列行为：
（一）燃放烟花爆竹；
（二）烧烤、自带炊具煮食；
（三）销售投食喂鱼的饵料、销售用于放生的动物；
（四）非工作需要的机动车辆驶入环湖路。
禁止行为 · 「除在三级保护区内禁止的行为外，二级保护区内还禁止下列行为：」
-/
def check_d16a7ba4c34c_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d16a7ba4c34c_14 (x1 x2 x3 x4 : Bool) :
    check_d16a7ba4c34c_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d16a7ba4c34c_14, and_assoc]
example : (check_d16a7ba4c34c_14 false false false false, check_d16a7ba4c34c_14 false false false true, check_d16a7ba4c34c_14 true false false false) =
    (false, true, true) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第三十三条　景区管理机构应当向社会公开电话、邮箱等举报投诉方式。
景区管理机构接到破坏湖光岩景区风景名胜资源行为的举报后，应当依法核查处理举报事项，并在处理完毕后五个工作日内回复举报人。
景区管理机构应当对举报人的相关信息予以保密。
工作日数余量 · 「五个工作日内」
-/
def check_d16a7ba4c34c_33 := remaining .workday 5
theorem rule_d16a7ba4c34c_33 (used : Nat) :
    (∃ r : Int, check_d16a7ba4c34c_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d16a7ba4c34c_33 .workday 4, check_d16a7ba4c34c_33 .workday 5, check_d16a7ba4c34c_33 .workday 6, check_d16a7ba4c34c_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第三十六条　违反本条例第十四条第二款第一项规定的，由公安部门责令停止违法行为，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_d16a7ba4c34c_36 := inBand 10000 50000
theorem rule_d16a7ba4c34c_36 (fen : Nat) :
    check_d16a7ba4c34c_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d16a7ba4c34c_36 9999, check_d16a7ba4c34c_36 10000, check_d16a7ba4c34c_36 50000, check_d16a7ba4c34c_36 50001) =
    (false, true, true, false) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第三十七条　违反本条例第十五条第二款、第二十二条第二款规定的，责令停止违法行为，并给予以下处罚：
（一）违反第十五条第二款第一项规定的，由自然资源部门责令恢复原状或者限期拆除，没收违法所得，处五十万元以上一百万元以下罚款。
（二）违反第十五条第二款第二项、第三项规定的，由自然资源部门责令限期恢复原状或者采取其他补救措施，没收违法所得，处一千元以上一万元以下罚款。
（三）违反第十五条第二款第六项、第二十二条第二款规定的，由自然资源部门责令赔偿损失，可以处一千元以上三千元以下罚款。法律、法规另有规定的，从其规定。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_d16a7ba4c34c_37 := inBand 50000000 100000000
theorem rule_d16a7ba4c34c_37 (fen : Nat) :
    check_d16a7ba4c34c_37 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_d16a7ba4c34c_37 49999999, check_d16a7ba4c34c_37 50000000, check_d16a7ba4c34c_37 100000000, check_d16a7ba4c34c_37 100000001) =
    (false, true, true, false) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第三十八条　违反本条例第十六条规定的，由城市管理和综合执法部门责令停止违法行为、恢复原状或者限期拆除，没收违法所得，处五十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_d16a7ba4c34c_38 := inBand 50000000 100000000
theorem rule_d16a7ba4c34c_38 (fen : Nat) :
    check_d16a7ba4c34c_38 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_d16a7ba4c34c_38 49999999, check_d16a7ba4c34c_38 50000000, check_d16a7ba4c34c_38 100000000, check_d16a7ba4c34c_38 100000001) =
    (false, true, true, false) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第三十九条　违反本条例第十九条第二款规定的，由城市管理和综合执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施，处二万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d16a7ba4c34c_39 := inBand 2000000 10000000
theorem rule_d16a7ba4c34c_39 (fen : Nat) :
    check_d16a7ba4c34c_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d16a7ba4c34c_39 1999999, check_d16a7ba4c34c_39 2000000, check_d16a7ba4c34c_39 10000000, check_d16a7ba4c34c_39 10000001) =
    (false, true, true, false) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第四十一条　违反本条例第二十三条第二款规定的，由景区管理机构责令停止违法行为、赔偿损失，可以处五百元以上一千元以下罚款。法律、法规另有规定的，从其规定。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d16a7ba4c34c_41 := inBand 50000 100000
theorem rule_d16a7ba4c34c_41 (fen : Nat) :
    check_d16a7ba4c34c_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d16a7ba4c34c_41 49999, check_d16a7ba4c34c_41 50000, check_d16a7ba4c34c_41 100000, check_d16a7ba4c34c_41 100001) =
    (false, true, true, false) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第十二条　业主大会成立前，共有资金由物业服务人代为管理的，物业服务人应当开设业主共有资金专门账户，代为单独列账管理，并应每年定期不少于一次将共有资金使用、管理情况向全体业主公布，不得挪用、侵占。
业主大会成立后，业主委员会应当持备案回执向银行等金融机构申请以业主委员会名义开立共有资金账户，金融机构应当协助办理。物业服务人应当在共有资金账户开立后十五日内向业主委员会移交代为管理的业主共有资金及账目明细等相关资料。
建筑物及其附属设施的维修资金归业主共有，按照相关法律法规、规章规定实行专户管理。
日数余量 · 「十五日内」
-/
def check_fe565ba2ea69_12 := remaining .day 15
theorem rule_fe565ba2ea69_12 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fe565ba2ea69_12 .day 14, check_fe565ba2ea69_12 .day 15, check_fe565ba2ea69_12 .day 16, check_fe565ba2ea69_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第十四条　乡镇人民政府、街道办事处应当在接到成立业主大会书面要求后对提出要求的业主身份进行核实。对符合业主大会成立条件的，应当自收到要求之日起三十日内会同物业所在地的县（市、区）人民政府住房城乡建设主管部门，指导、协助业主推荐产生业主大会筹备组。不符合业主大会成立条件的，应当书面告知理由，并给予指导和协助。
筹备组成员人数为七人至十五人，由乡镇人民政府、街道办事处、村（居）民委员会等代表，建设单位以及业主代表组成，其中业主代表应当不少于百分之六十，具体人数由乡镇人民政府、街道办事处确定。建设单位经通知未派员参加的，不影响筹备组成立。
筹备组业主代表由十名以上业主联名或者村（居）民委员会推荐。推荐的业主代表人数多于规定人数时，由乡镇人民政府、街道办事处确定代表人选。筹备组组长由乡镇人民政府、街道办事处代表担任。筹备组成员名单应当自成立之日起七日内在物业管理区域的显著位置公告。
日数余量 · 「自收到要求之日起三十日内」
-/
def check_fe565ba2ea69_14 := remaining .day 30
theorem rule_fe565ba2ea69_14 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fe565ba2ea69_14 .day 29, check_fe565ba2ea69_14 .day 30, check_fe565ba2ea69_14 .day 31, check_fe565ba2ea69_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第十六条　建设单位和物业服务人应当在接到业主大会筹备组通知之日起十日内，依法向业主大会筹备组提供包含全部业主名称、不动产位置、专有部分面积和手机联系方式等业主大会成立必要信息的业主清册，不得隐匿、篡改、伪造，不得以任何理由阻挠业主大会筹备组的正常工作。
因建设单位注销或有关单位不配合提供业主清册等文件资料的，经业主大会筹备组申请，由物业所在地的县（市、区）人民政府住房城乡建设主管部门或者乡镇人民政府、街道办事处协调不动产登记机构依法提供。
业主大会筹备组应当对业主资料保密，不得将业主资料用于与业主大会筹备无关的活动，不得泄露业主信息。业主大会筹备组解散时，应当将业主资料移交乡镇人民政府、街道办事处妥善保存。
日数余量 · 「十日内」
-/
def check_fe565ba2ea69_16 := remaining .day 10
theorem rule_fe565ba2ea69_16 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fe565ba2ea69_16 .day 9, check_fe565ba2ea69_16 .day 10, check_fe565ba2ea69_16 .day 11, check_fe565ba2ea69_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第十八条　业主大会会议可以采用书面形式或者电子投票的方式表决。采用电子投票方式的，应当在市人民政府住房城乡建设主管部门建立的电子投票平台进行。
业主可以自行投票，也可以书面委托他人代为投票，每一受托人接受委托的数量不得超过三人，受托人不得转委托他人。
业主委员会应当在投票结束后十日内公示投票结果。业主委员会应当妥善保管选票、表决票和委托书，保管期限不少于五年。采用电子投票的，电子投票平台应当保存业主投票结果不少于五年。
日数余量 · 「十日内」
-/
def check_fe565ba2ea69_18 := remaining .day 10
theorem rule_fe565ba2ea69_18 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fe565ba2ea69_18 .day 9, check_fe565ba2ea69_18 .day 10, check_fe565ba2ea69_18 .day 11, check_fe565ba2ea69_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第二十一条　业主委员会应当自选举产生之日起三十日内，同时向物业所在地的县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府、街道办事处递交备案申请材料。报送资料齐全、符合法定条件的，县（市、区）人民政府住房城乡建设主管部门应当在收到上述材料后五日内发出备案回执，并将备案回执抄送物业所在地的乡镇人民政府、街道办事处。备案材料不符合要求的，应当书面告知理由，并给予指导和协助。
业主委员会持备案回执和业主委员会负责人或者临时负责人身份证向公安机关申请刻制业主委员会印章。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_fe565ba2ea69_21 := remaining .day 30
theorem rule_fe565ba2ea69_21 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fe565ba2ea69_21 .day 29, check_fe565ba2ea69_21 .day 30, check_fe565ba2ea69_21 .day 31, check_fe565ba2ea69_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第二十三条　有下列情形之一的，占物业管理区域业主总人数百分之十以上的业主可以联名向乡镇人民政府、街道办事处提出书面要求，由乡镇人民政府、街道办事处组织成立物业管理委员会：
（一）具备成立业主大会条件，经筹备组组织仍不能产生业主委员会的；
（二）因业主委员会换届或者自动解散等原因需要产生新一届业主委员会，但未能产生的。
物业管理委员会负责组织业主依法决定有关共有和共同管理权利的重大事项；推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
物业管理委员会自新一届业主委员会备案完成之日起停止履行职责，并应当在十日内与业主委员会办理移交手续后解散。两年内未选举产生业主委员会的，或者经物业管理委员会会议充分讨论并决定解散的，物业管理委员会解散。
日数余量 · 「十日内」
-/
def check_fe565ba2ea69_23 := remaining .day 10
theorem rule_fe565ba2ea69_23 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fe565ba2ea69_23 .day 9, check_fe565ba2ea69_23 .day 10, check_fe565ba2ea69_23 .day 11, check_fe565ba2ea69_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第二十五条　物业管理委员会应当定期召开会议，会议应当有过半数成员出席，作出决定应当经物业管理委员会全体成员过半数同意并签字确认。会议结束后七日内，物业管理委员会应当将会议决定在物业管理区域内显著位置公示十日。业主对公示内容有异议的，应当书面提出，物业管理委员会应当研究处理并作出书面答复。
日数余量 · 「七日内」
-/
def check_fe565ba2ea69_25 := remaining .day 7
theorem rule_fe565ba2ea69_25 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fe565ba2ea69_25 .day 6, check_fe565ba2ea69_25 .day 7, check_fe565ba2ea69_25 .day 8, check_fe565ba2ea69_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第二十八条　物业服务人及其工作人员不得有下列行为：
（一）骗取、挪用或者侵占建筑物及其附属设施的维修资金或者业主其他共有资金；
（二）擅自改变业主共有部分用途；
（三）擅自决定占用、挖掘业主共有道路、场地；
（四）擅自利用业主共有部分进行经营；
（五）泄露业主信息或者将业主信息用于与物业服务无关的活动；
（六）法律法规规定的其他侵害业主权益的行为。
禁止行为 · 「物业服务人及其工作人员不得有下列行为：」
-/
def check_fe565ba2ea69_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fe565ba2ea69_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fe565ba2ea69_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fe565ba2ea69_28, and_assoc]
example : (check_fe565ba2ea69_28 false false false false false false, check_fe565ba2ea69_28 false false false false false true, check_fe565ba2ea69_28 true false false false false false) =
    (false, true, true) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第三十条　除合同另有约定外，原物业服务人应当在物业服务合同终止之日起十五日内退出物业管理区域，不得以业主欠交物业服务费用、部分物业权属存在争议或者对业主大会、业主委员会以及行政主管部门的决定有异议等任何理由拒绝退出，不得以任何理由阻挠新物业服务人进场服务。
原物业服务人应当在退出物业管理区域前三十日内在物业管理区域显著位置公示，并向业主委员会移交相关资料和财物。没有业主委员会的，应当移交给决定自行管理的业主或者其指定的人。
原物业服务人应当配合新物业服务人做好交接工作，新物业服务人不得强行接管物业。
日数余量 · 「十五日内」
-/
def check_fe565ba2ea69_30 := remaining .day 15
theorem rule_fe565ba2ea69_30 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fe565ba2ea69_30 .day 14, check_fe565ba2ea69_30 .day 15, check_fe565ba2ea69_30 .day 16, check_fe565ba2ea69_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第三十五条　业主自行管理本物业管理区域的，自行管理的执行机构、管理方案、收费标准、管理期限等应当经业主大会表决同意。业主委员会应当自业主大会决定自行管理之日起三十日内向物业所在地的乡镇人民政府、街道办事处报告。
业主大会、业主委员会应当组织全体业主自行对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序，并接受乡镇人民政府、街道办事处和相关行政管理部门的指导和监督。
业主委员会应当在业主自行管理期限届满前，组织召开业主大会会议，对是否继续业主自行管理进行表决。
日数余量 · 「自业主大会决定自行管理之日起三十日内」
-/
def check_fe565ba2ea69_35 := remaining .day 30
theorem rule_fe565ba2ea69_35 (used : Nat) :
    (∃ r : Int, check_fe565ba2ea69_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fe565ba2ea69_35 .day 29, check_fe565ba2ea69_35 .day 30, check_fe565ba2ea69_35 .day 31, check_fe565ba2ea69_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第四十七条　物业服务合同依法解除或者终止后，原物业服务人违反本条例第三十条的规定，无正当理由拒不退出物业管理区域并移交物业服务用房和有关资料的，由县（市、区）人民政府住房城乡建设主管部门责令限期退出并移交；逾期拒不履行的，处五万元以上十五万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_fe565ba2ea69_47 := inBand 5000000 15000000
theorem rule_fe565ba2ea69_47 (fen : Nat) :
    check_fe565ba2ea69_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_fe565ba2ea69_47 4999999, check_fe565ba2ea69_47 5000000, check_fe565ba2ea69_47 15000000, check_fe565ba2ea69_47 15000001) =
    (false, true, true, false) := by decide

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文
第三十四条　任何单位和个人违反本条例第十二条第一款、第二款和第十三条第一款的规定，未按照分类规定投放生活垃圾的，或者未按规定投放体积较大的废弃物品的，由市、县（市、区）城市管理和综合执法部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_2c29fa8beeac_34 := inBand 5000000 50000000
theorem rule_2c29fa8beeac_34 (fen : Nat) :
    check_2c29fa8beeac_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_2c29fa8beeac_34 4999999, check_2c29fa8beeac_34 5000000, check_2c29fa8beeac_34 50000000, check_2c29fa8beeac_34 50000001) =
    (false, true, true, false) := by decide

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文
第三十六条　违反本条例第十六条规定，收集、运输单位有下列情形之一的，由市、县（市、区）城市管理和综合执法部门责令改正，按照下列规定处理：
（一）未按照规定的时间、地点、线路收集、运输或者未按照规定运输至指定场所的，处三千元以上三万元以下的罚款；
（二）未使用密闭化车辆的，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶；
（三）在运输过程中丢弃、遗撒垃圾，滴漏污水，或者混合收集、运输已分类的生活垃圾的，处五万元以上五十万元以下的罚款；
（四）未建立生活垃圾管理台账，或者已建立生活垃圾管理台账，但未如实记录收集的生活垃圾类别、数量和运输去向的，处五百元以上三千元以下的罚款。
任一情形 · 「违反本条例第十六条规定，收集、运输单位有下列情形之一的，由市、县（市、区）城市管理和综合执法部门责令改正，按照下列规定处理：」
-/
def check_2c29fa8beeac_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2c29fa8beeac_36 (x1 x2 x3 x4 : Bool) :
    check_2c29fa8beeac_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2c29fa8beeac_36, and_assoc]
example : (check_2c29fa8beeac_36 false false false false, check_2c29fa8beeac_36 false false false true, check_2c29fa8beeac_36 true false false false) =
    (false, true, true) := by decide

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文
第三十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_2c29fa8beeac_39 := reached 20240101
theorem rule_2c29fa8beeac_39 (d : Nat) (h : check_2c29fa8beeac_39 d) (later : Nat) (le : d ≤ later) :
    check_2c29fa8beeac_39 later := reached_later h le
example : ¬ check_2c29fa8beeac_39 20231231 ∧ check_2c29fa8beeac_39 20240101 := by
  unfold check_2c29fa8beeac_39 reached
  decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第十四条　公安机关交通管理部门应当查验办理登记的电动自行车，审查提交的证明、凭证，符合规定条件的，应当在受理申请之日起三个工作日内予以登记并发放号牌和行驶证；不符合规定条件的，不予登记并说明理由。
工作日数余量 · 「三个工作日内」
-/
def check_78d00f07eaef_14 := remaining .workday 3
theorem rule_78d00f07eaef_14 (used : Nat) :
    (∃ r : Int, check_78d00f07eaef_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_78d00f07eaef_14 .workday 2, check_78d00f07eaef_14 .workday 3, check_78d00f07eaef_14 .workday 4, check_78d00f07eaef_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第二十条　禁止对出厂后的电动自行车实施下列行为：
（一）加装、改装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置；
（二）拆除或者改动限速处理装置；
（三）加装车篷、遮阳伞；
（四）法律法规规定的其他影响通行安全的拼装、加装、改装行为。
禁止行为 · 「禁止对出厂后的电动自行车实施下列行为：」
-/
def check_78d00f07eaef_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_78d00f07eaef_20 (x1 x2 x3 x4 : Bool) :
    check_78d00f07eaef_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_78d00f07eaef_20, and_assoc]
example : (check_78d00f07eaef_20 false false false false, check_78d00f07eaef_20 false false false true, check_78d00f07eaef_20 true false false false) =
    (false, true, true) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第三十六条　违反本条例第二十一条第一项至第十项关于道路通行规则规定的，由公安机关交通管理部门对符合国家标准电动自行车的驾驶人处警告或者五十元罚款；电动自行车驾驶人拒绝接受罚款处罚的，可以扣留其电动自行车。
违反第二十一条第十一项规定，使用伪造、变造的电动自行车号牌、行驶证的，由公安机关交通管理部门收缴伪造、变造的号牌、行驶证，并处二百元以上五百元以下罚款。
违反第二十一条第十二项规定，驾驶拼装、加装、改装的电动自行车上道路行驶的，由公安机关交通管理部门责令驾驶人拆除非法拼装、加装、改装的装置，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_78d00f07eaef_36 := inBand 20000 50000
theorem rule_78d00f07eaef_36 (fen : Nat) :
    check_78d00f07eaef_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_78d00f07eaef_36 19999, check_78d00f07eaef_36 20000, check_78d00f07eaef_36 50000, check_78d00f07eaef_36 50001) =
    (false, true, true, false) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第三十九条　违反本条例第二十五条第一款规定，在建筑物楼梯间、楼道、疏散通道、安全出口、消防车通道等区域停放电动自行车或者为电动自行车充电的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款；对个人处警告或者五百元以下罚款。
违反第二十五条第二款规定为电动自行车充电的，由消防救援机构责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_78d00f07eaef_39 := inBand 500000 5000000
theorem rule_78d00f07eaef_39 (fen : Nat) :
    check_78d00f07eaef_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_78d00f07eaef_39 499999, check_78d00f07eaef_39 500000, check_78d00f07eaef_39 5000000, check_78d00f07eaef_39 5000001) =
    (false, true, true, false) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第四十四条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_78d00f07eaef_44 := reached 20200801
theorem rule_78d00f07eaef_44 (d : Nat) (h : check_78d00f07eaef_44 d) (later : Nat) (le : d ≤ later) :
    check_78d00f07eaef_44 later := reached_later h le
example : ¬ check_78d00f07eaef_44 20200731 ∧ check_78d00f07eaef_44 20200801 := by
  unfold check_78d00f07eaef_44 reached
  decide

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文
第二十条　本条例自2024年1月10日起施行。
施行日 · 「本条例自2024年1月10日起施行。」
-/
def check_40ff8699c5b7_20 := reached 20240110
theorem rule_40ff8699c5b7_20 (d : Nat) (h : check_40ff8699c5b7_20 d) (later : Nat) (le : d ≤ later) :
    check_40ff8699c5b7_20 later := reached_later h le
example : ¬ check_40ff8699c5b7_20 20240109 ∧ check_40ff8699c5b7_20 20240110 := by
  unfold check_40ff8699c5b7_20 reached
  decide

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文
第三十二条　违反本条例第十九条第一款规定，有下列行为之一的，由相关行政主管部门给予处罚：
（一）驾驶与保护水源无关机动船舶的，由鹤地水库管理机构责令改正，可以处一千元以上一万元以下罚款；
（二）种植速生桉树的，由林业主管部门责令限期改正，并予以处罚。种植面积不满十亩的，对单位处五千元罚款，对个人处五百元罚款；种植面积十亩以上不满一百亩的，对单位处每亩五百元罚款，对个人处每亩五十元罚款；种植面积一百亩以上的，对单位处五万元罚款，对个人处五千元罚款；
（三）围库筑塘、造田、筑坝的，由水行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，处一万元以上五万元以下罚款；
（四）网箱养殖的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；
（五）在鱼塘使用动物尸体、内脏、粪便等可能污染水体的饲料进行水产养殖的，由鹤地水库管理机构责令改正，对单位处二万元以上五万元以下罚款；对个人处一千元以上五千元以下罚款；
（六）采矿、采石、采砂的，由自然资源或者水行政主管部门依照《中华人民共和国矿产资源法》《中华人民共和国水法》等法律法规予以处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ee0619a55864_32 := inBand 100000 1000000
theorem rule_ee0619a55864_32 (fen : Nat) :
    check_ee0619a55864_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ee0619a55864_32 99999, check_ee0619a55864_32 100000, check_ee0619a55864_32 1000000, check_ee0619a55864_32 1000001) =
    (false, true, true, false) := by decide

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文
第三十七条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_ee0619a55864_37 := reached 20210501
theorem rule_ee0619a55864_37 (d : Nat) (h : check_ee0619a55864_37 d) (later : Nat) (le : d ≤ later) :
    check_ee0619a55864_37 later := reached_later h le
example : ¬ check_ee0619a55864_37 20210430 ∧ check_ee0619a55864_37 20210501 := by
  unfold check_ee0619a55864_37 reached
  decide

end LocalLaw.Supplement
