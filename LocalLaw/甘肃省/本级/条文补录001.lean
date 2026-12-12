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

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文
第三十四条　在敦煌莫高窟保护范围和建设控制地带内，有下列行为之一的，由省文物行政部门或者由敦煌市人民政府文物行政部门根据省文物行政部门的意见，依照《中华人民共和国文物保护法》的有关规定予以处罚：
（一）未经批准，进行建设工程或者爆破、钻探、挖掘等作业；
（二）进行建设工程，其工程设计方案未经依法批准，对敦煌莫高窟的历史风貌造成破坏的；
（三）擅自修缮文物，明显改变文物原状的；
（四）施工单位未取得文物保护工程资质证书，擅自从事文物修缮工程的；
（五）擅自进行文物考古发掘、调查、勘探的；
（六）发现文物未及时上报，造成文物损毁的。
任一情形 · 「在敦煌莫高窟保护范围和建设控制地带内，有下列行为之一的，由省文物行政部门或者由敦煌市人民政府文物行政部门根据省文物行政部门的意见，依照《中华人民共和国文物保护法》的有关规定予以处罚：」
-/
def check_5c4892e7d977_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5c4892e7d977_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5c4892e7d977_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5c4892e7d977_34, and_assoc]
example : (check_5c4892e7d977_34 false false false false false false, check_5c4892e7d977_34 false false false false false true, check_5c4892e7d977_34 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文
第二十四条　违反本条例第十三条第二、三、四、五项规定或者在炳灵寺石窟重点保护区内露营、攀岩、野炊的，由炳灵寺石窟所在地公安机关依照《中华人民共和国治安管理处罚法》的相关规定予以处罚；构成犯罪的，依法追究刑事责任。
违反本条例第十三条第六项规定，在炳灵寺石窟重点保护区内焚烧树叶、荒草、垃圾的，由县级人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例第十三条第七项规定的，由炳灵寺石窟保护管理机构给予警告，可以并处二百元以下罚款；情节较重的，由炳灵寺石窟所在地公安机关依照《中华人民共和国治安管理处罚法》的相关规定予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7e3216d586dd_24 := inBand 1000000 10000000
theorem rule_7e3216d586dd_24 (fen : Nat) :
    check_7e3216d586dd_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7e3216d586dd_24 999999, check_7e3216d586dd_24 1000000, check_7e3216d586dd_24 10000000, check_7e3216d586dd_24 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文
第二十八条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_7e3216d586dd_28 := reached 20211101
theorem rule_7e3216d586dd_28 (d : Nat) (h : check_7e3216d586dd_28 d) (later : Nat) (le : d ≤ later) :
    check_7e3216d586dd_28 later := reached_later h le
example : ¬ check_7e3216d586dd_28 20211031 ∧ check_7e3216d586dd_28 20211101 := by
  unfold check_7e3216d586dd_28 reached
  decide

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文
第二十九条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_01d800fe30f9_29 := reached 20221101
theorem rule_01d800fe30f9_29 (d : Nat) (h : check_01d800fe30f9_29 d) (later : Nat) (le : d ≤ later) :
    check_01d800fe30f9_29 later := reached_later h le
example : ¬ check_01d800fe30f9_29 20221031 ∧ check_01d800fe30f9_29 20221101 := by
  unfold check_01d800fe30f9_29 reached
  decide

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文
第四十条　国有企业事业单位应当按照规定建立专利管理制度，健全专利管理体系。有下列情形之一的，应当按照有关规定进行专利资产评估：
（一）以专利作价出资设立企业的；
（二）许可境外企业、其他组织或者个人使用专利权的；
（三）改制、上市、投资、转让、置换、拍卖、偿还债务等涉及专利的；
（四）合并、分立、解散、收购、清算等涉及专利的；
（五）以专利权在金融机构进行质押的；
（六）非上市公司国有股东股权比例变动涉及专利的；
（七）专利涉讼的；
（八）接受非国有单位以专利出资、抵债的；
（九）其他需要评估的。
任一情形 · 「有下列情形之一的，应当按照有关规定进行专利资产评估：」
-/
def check_a8fc664d59d5_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a8fc664d59d5_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a8fc664d59d5_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a8fc664d59d5_40, and_assoc]
example : (check_a8fc664d59d5_40 false false false false false false false false false, check_a8fc664d59d5_40 false false false false false false false false true, check_a8fc664d59d5_40 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文
第四十六条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_a8fc664d59d5_46 := reached 20230101
theorem rule_a8fc664d59d5_46 (d : Nat) (h : check_a8fc664d59d5_46 d) (later : Nat) (le : d ≤ later) :
    check_a8fc664d59d5_46 later := reached_later h le
example : ¬ check_a8fc664d59d5_46 20221231 ∧ check_a8fc664d59d5_46 20230101 := by
  unfold check_a8fc664d59d5_46 reached
  decide

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文
第五十六条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_a5c6ea98f137_56 := reached 20210301
theorem rule_a5c6ea98f137_56 (d : Nat) (h : check_a5c6ea98f137_56 d) (later : Nat) (le : d ≤ later) :
    check_a5c6ea98f137_56 later := reached_later h le
example : ¬ check_a5c6ea98f137_56 20210228 ∧ check_a5c6ea98f137_56 20210301 := by
  unfold check_a5c6ea98f137_56 reached
  decide

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文
第六十六条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_94d3dd12bdde_66 := reached 20230101
theorem rule_94d3dd12bdde_66 (d : Nat) (h : check_94d3dd12bdde_66 d) (later : Nat) (le : d ≤ later) :
    check_94d3dd12bdde_66 later := reached_later h le
example : ¬ check_94d3dd12bdde_66 20221231 ∧ check_94d3dd12bdde_66 20230101 := by
  unfold check_94d3dd12bdde_66 reached
  decide

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文
第六十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_27fb002d2d23_64 := reached 20230101
theorem rule_27fb002d2d23_64 (d : Nat) (h : check_27fb002d2d23_64 d) (later : Nat) (le : d ≤ later) :
    check_27fb002d2d23_64 later := reached_later h le
example : ¬ check_27fb002d2d23_64 20221231 ∧ check_27fb002d2d23_64 20230101 := by
  unfold check_27fb002d2d23_64 reached
  decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第六十一条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_1c91a4cc3275_61 := reached 20260701
theorem rule_1c91a4cc3275_61 (d : Nat) (h : check_1c91a4cc3275_61 d) (later : Nat) (le : d ≤ later) :
    check_1c91a4cc3275_61 later := reached_later h le
example : ¬ check_1c91a4cc3275_61 20260630 ∧ check_1c91a4cc3275_61 20260701 := by
  unfold check_1c91a4cc3275_61 reached
  decide

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文
第十三条　交通运输综合行政执法机构和执法人员在执法过程中，不得有下列行为：
（一）违法设卡检查、罚款；
（二）滥用自由裁量权；
（三）粗暴、野蛮等不文明执法；
（四）其他违法执法行为。
禁止行为 · 「交通运输综合行政执法机构和执法人员在执法过程中，不得有下列行为：」
-/
def check_62c94517d1d2_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_62c94517d1d2_13 (x1 x2 x3 x4 : Bool) :
    check_62c94517d1d2_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_62c94517d1d2_13, and_assoc]
example : (check_62c94517d1d2_13 false false false false, check_62c94517d1d2_13 false false false true, check_62c94517d1d2_13 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文
第三十六条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_62c94517d1d2_36 := reached 20241001
theorem rule_62c94517d1d2_36 (d : Nat) (h : check_62c94517d1d2_36 d) (later : Nat) (le : d ≤ later) :
    check_62c94517d1d2_36 later := reached_later h le
example : ¬ check_62c94517d1d2_36 20240930 ∧ check_62c94517d1d2_36 20241001 := by
  unfold check_62c94517d1d2_36 reached
  decide

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文
第二十七条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_23e5babcda3f_27 := reached 20230901
theorem rule_23e5babcda3f_27 (d : Nat) (h : check_23e5babcda3f_27 d) (later : Nat) (le : d ≤ later) :
    check_23e5babcda3f_27 later := reached_later h le
example : ¬ check_23e5babcda3f_27 20230831 ∧ check_23e5babcda3f_27 20230901 := by
  unfold check_23e5babcda3f_27 reached
  decide

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文
第十二条　经省人大常委会任命的国家机关工作人员，除决定代理职务的人员外，均颁发任命书。任命书由省人大常委会署名，委托提请任命的机关在任命之日起十日内发出。
日数余量 · 「十日内」
-/
def check_ca15c11ff6fa_12 := remaining .day 10
theorem rule_ca15c11ff6fa_12 (used : Nat) :
    (∃ r : Int, check_ca15c11ff6fa_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ca15c11ff6fa_12 .day 9, check_ca15c11ff6fa_12 .day 10, check_ca15c11ff6fa_12 .day 11, check_ca15c11ff6fa_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文
第五十四条　本规则自2023年7月1日起施行。
施行日 · 「本规则自2023年7月1日起施行。」
-/
def check_98e040e8498d_54 := reached 20230701
theorem rule_98e040e8498d_54 (d : Nat) (h : check_98e040e8498d_54 d) (later : Nat) (le : d ≤ later) :
    check_98e040e8498d_54 later := reached_later h le
example : ¬ check_98e040e8498d_54 20230630 ∧ check_98e040e8498d_54 20230701 := by
  unfold check_98e040e8498d_54 reached
  decide

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文
第二十二条　行政事业性收费活动中，不得有下列行为：
（一）高于或者低于国家规定标准收费；
（二）提前或者推迟执行国家规定的收费标准；
（三）自立收费项目、自定标准收费；
（四）对已明令取消或者停止执行的收费，不停止执行或者变更名称继续收费；
（五）不执行收费减免优惠政策收费；
（六）采取扩大收费范围、增加收费频次、分解收费项目、重复收费、改变收费环节、延长收费期限等方式收费；
（七）违反规定以保证金、抵押金、滞纳金、储蓄金、集资、赞助以及其他形式变相收费；
（八）未履行管理职责、不提供服务或者降低服务标准收费；
（九）无合法依据，强制要求管理对象参加培训、学术研讨、技术考核、检查排序评比、公告等活动，或者强制要求管理对象加入学会、协会等社团组织，并收取费用；
（十）无合法依据，利用职权为他人代收费用；
（十一）法律、法规禁止的其他乱收费行为。
禁止行为 · 「行政事业性收费活动中，不得有下列行为：」
-/
def check_1773282985a8_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1773282985a8_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1773282985a8_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1773282985a8_22, and_assoc]
example : (check_1773282985a8_22 false false false false false false false false false false false, check_1773282985a8_22 false false false false false false false false false false true, check_1773282985a8_22 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文
第四十六条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_1773282985a8_46 := reached 20200801
theorem rule_1773282985a8_46 (d : Nat) (h : check_1773282985a8_46 d) (later : Nat) (le : d ≤ later) :
    check_1773282985a8_46 later := reached_later h le
example : ¬ check_1773282985a8_46 20200731 ∧ check_1773282985a8_46 20200801 := by
  unfold check_1773282985a8_46 reached
  decide

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文
第五十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_b04f1925291a_56 := reached 20250101
theorem rule_b04f1925291a_56 (d : Nat) (h : check_b04f1925291a_56 d) (later : Nat) (le : d ≤ later) :
    check_b04f1925291a_56 later := reached_later h le
example : ¬ check_b04f1925291a_56 20241231 ∧ check_b04f1925291a_56 20250101 := by
  unfold check_b04f1925291a_56 reached
  decide

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文
第三十条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_e3ba323f7c05_30 := reached 20221201
theorem rule_e3ba323f7c05_30 (d : Nat) (h : check_e3ba323f7c05_30 d) (later : Nat) (le : d ≤ later) :
    check_e3ba323f7c05_30 later := reached_later h le
example : ¬ check_e3ba323f7c05_30 20221130 ∧ check_e3ba323f7c05_30 20221201 := by
  unfold check_e3ba323f7c05_30 reached
  decide

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文
第二十六条　供电企业向电力用户供电时，不得有下列行为：
（一）违法分摊应当由供电企业承担的相关费用；
（二）擅自改变收费项目、提高收费标准；
（三）为电力用户指定电力工程设计、施工和设备材料供应单位；
（四）违法设定履约项目、供电条件或者违反行业规范，变相增加电力用户负担；
（五）其他损害电力用户合法利益的行为。
禁止行为 · 「供电企业向电力用户供电时，不得有下列行为：」
-/
def check_ceb74e470c72_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ceb74e470c72_26 (x1 x2 x3 x4 x5 : Bool) :
    check_ceb74e470c72_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ceb74e470c72_26, and_assoc]
example : (check_ceb74e470c72_26 false false false false false, check_ceb74e470c72_26 false false false false true, check_ceb74e470c72_26 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文
第五十条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_ceb74e470c72_50 := reached 20230501
theorem rule_ceb74e470c72_50 (d : Nat) (h : check_ceb74e470c72_50 d) (later : Nat) (le : d ≤ later) :
    check_ceb74e470c72_50 later := reached_later h le
example : ¬ check_ceb74e470c72_50 20230430 ∧ check_ceb74e470c72_50 20230501 := by
  unfold check_ceb74e470c72_50 reached
  decide

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文
第六十三条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_8feb23118829_63 := reached 20211101
theorem rule_8feb23118829_63 (d : Nat) (h : check_8feb23118829_63 d) (later : Nat) (le : d ≤ later) :
    check_8feb23118829_63 later := reached_later h le
example : ¬ check_8feb23118829_63 20211031 ∧ check_8feb23118829_63 20211101 := by
  unfold check_8feb23118829_63 reached
  decide

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文
第四十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_646e60b1800d_47 := reached 20240101
theorem rule_646e60b1800d_47 (d : Nat) (h : check_646e60b1800d_47 d) (later : Nat) (le : d ≤ later) :
    check_646e60b1800d_47 later := reached_later h le
example : ¬ check_646e60b1800d_47 20231231 ∧ check_646e60b1800d_47 20240101 := by
  unfold check_646e60b1800d_47 reached
  decide

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文
第二十二条　本办法自2022年12月1日起施行。
施行日 · 「本办法自2022年12月1日起施行。」
-/
def check_cd1a8c50214a_22 := reached 20221201
theorem rule_cd1a8c50214a_22 (d : Nat) (h : check_cd1a8c50214a_22 d) (later : Nat) (le : d ≤ later) :
    check_cd1a8c50214a_22 later := reached_later h le
example : ¬ check_cd1a8c50214a_22 20221130 ∧ check_cd1a8c50214a_22 20221201 := by
  unfold check_cd1a8c50214a_22 reached
  decide

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文
第四十六条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_096982c4a34c_46 := reached 20231001
theorem rule_096982c4a34c_46 (d : Nat) (h : check_096982c4a34c_46 d) (later : Nat) (le : d ≤ later) :
    check_096982c4a34c_46 later := reached_later h le
example : ¬ check_096982c4a34c_46 20230930 ∧ check_096982c4a34c_46 20231001 := by
  unfold check_096982c4a34c_46 reached
  decide

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文
第四十九条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_099eb5788a1e_49 := reached 20220801
theorem rule_099eb5788a1e_49 (d : Nat) (h : check_099eb5788a1e_49 d) (later : Nat) (le : d ≤ later) :
    check_099eb5788a1e_49 later := reached_later h le
example : ¬ check_099eb5788a1e_49 20220731 ∧ check_099eb5788a1e_49 20220801 := by
  unfold check_099eb5788a1e_49 reached
  decide

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文
第四十一条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_0038ef84349d_41 := reached 20210701
theorem rule_0038ef84349d_41 (d : Nat) (h : check_0038ef84349d_41 d) (later : Nat) (le : d ≤ later) :
    check_0038ef84349d_41 later := reached_later h le
example : ¬ check_0038ef84349d_41 20210630 ∧ check_0038ef84349d_41 20210701 := by
  unfold check_0038ef84349d_41 reached
  decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文
第四十七条　在公路及公路用地范围内禁止实施下列行为：
（一）摆摊设点、打场晒粮、种植作物、放养牲畜、集市贸易；
（二）倾倒、堆积、抛撒、焚烧物品和垃圾；
（三）设置棚屋、维修、洗车、加水、加油场点等地面建筑物、构筑物或者场所，以及电杆、变压器等与公路保护管理无关的设施；
（四）填埋、堵塞、损坏公路排水系统或者利用公路桥涵、排水沟等设施引水灌溉、排放污水、筑坝蓄水、设置闸门；
（五）采矿、采石、取土、挖砂、采空作业；
（六）在公路桥梁下、公路隧道、涵洞内堆放物品、搭建设施，以及埋设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道；
（七）盗窃、移动、损坏、涂改公路标志、标线及测桩、界桩、护栏、花草树木等公路附属设施；
（八）法律、行政法规禁止的其他行为。
禁止行为 · 「在公路及公路用地范围内禁止实施下列行为：」
-/
def check_85b302223cfa_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_85b302223cfa_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_85b302223cfa_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_85b302223cfa_47, and_assoc]
example : (check_85b302223cfa_47 false false false false false false false false, check_85b302223cfa_47 false false false false false false false true, check_85b302223cfa_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文
第六十一条　收费公路经营管理单位及其工作人员在收费活动中不得有下列行为：
（一）擅自设立收费站（卡）、收费项目、提高收费标准、延长收费期限、扩大收费范围和转让收费公路权益；
（二）在车辆通行费之外加收或者代收其他费用；
（三）收费不开具票据或者不开具合法、有效、足额票据；
（四）违规操作收费系统或者擅自减免车辆通行费；
（五）刁难、勒索驾乘人员；
（六）擅离职守，影响车辆正常通行；
（七）挪用、截留、侵占车辆通行费；
（八）其他违反收费规范的行为。
禁止行为 · 「收费公路经营管理单位及其工作人员在收费活动中不得有下列行为：」
-/
def check_85b302223cfa_61 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_85b302223cfa_61 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_85b302223cfa_61 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_85b302223cfa_61, and_assoc]
example : (check_85b302223cfa_61 false false false false false false false false, check_85b302223cfa_61 false false false false false false false true, check_85b302223cfa_61 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文
第五十一条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_32685eeb93e6_51 := reached 20221101
theorem rule_32685eeb93e6_51 (d : Nat) (h : check_32685eeb93e6_51 d) (later : Nat) (le : d ≤ later) :
    check_32685eeb93e6_51 later := reached_later h le
example : ¬ check_32685eeb93e6_51 20221031 ∧ check_32685eeb93e6_51 20221101 := by
  unfold check_32685eeb93e6_51 reached
  decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文
第六十二条　县级以上人民政府民政部门应当建立举报投诉制度，公开举报投诉的电话、信箱、电子邮箱等，依法受理对养老服务有关问题的举报和投诉。
对接到的举报、投诉，应当在二十个工作日内核实处理，并将结果告知举报人、投诉人。
工作日数余量 · 「二十个工作日内」
-/
def check_cc23b9ca1c1b_62 := remaining .workday 20
theorem rule_cc23b9ca1c1b_62 (used : Nat) :
    (∃ r : Int, check_cc23b9ca1c1b_62 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_cc23b9ca1c1b_62 .workday 19, check_cc23b9ca1c1b_62 .workday 20, check_cc23b9ca1c1b_62 .workday 21, check_cc23b9ca1c1b_62 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文
第六十九条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_cc23b9ca1c1b_69 := reached 20200701
theorem rule_cc23b9ca1c1b_69 (d : Nat) (h : check_cc23b9ca1c1b_69 d) (later : Nat) (le : d ≤ later) :
    check_cc23b9ca1c1b_69 later := reached_later h le
example : ¬ check_cc23b9ca1c1b_69 20200630 ∧ check_cc23b9ca1c1b_69 20200701 := by
  unfold check_cc23b9ca1c1b_69 reached
  decide

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文
第十七条　农业机械维修经营者应当遵守国家有关维修质量安全技术规范和维修质量保证期的规定，确保维修质量。
从事农业机械维修不得有下列行为：
（一）使用不符合农业机械安全技术标准的零配件；
（二）拼装、改装农业机械整机；
（三）承揽维修已经达到报废条件的农业机械；
（四）法律法规和国务院农业农村主管部门规定的其他禁止性行为。
禁止行为 · 「从事农业机械维修不得有下列行为：」
-/
def check_34baffc9cf3a_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_34baffc9cf3a_17 (x1 x2 x3 x4 : Bool) :
    check_34baffc9cf3a_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_34baffc9cf3a_17, and_assoc]
example : (check_34baffc9cf3a_17 false false false false, check_34baffc9cf3a_17 false false false true, check_34baffc9cf3a_17 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文
第三十二条　拖拉机、联合收割机有下列情形之一的，应当按照规定办理相应的登记：
（一）所有权发生转移的，办理转移登记；
（二）登记内容变更的，办理变更登记；
（三）用作抵押的，办理抵押登记；
（四）报废的，办理注销登记。
任一情形 · 「拖拉机、联合收割机有下列情形之一的，应当按照规定办理相应的登记：」
-/
def check_34baffc9cf3a_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_34baffc9cf3a_32 (x1 x2 x3 x4 : Bool) :
    check_34baffc9cf3a_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_34baffc9cf3a_32, and_assoc]
example : (check_34baffc9cf3a_32 false false false false, check_34baffc9cf3a_32 false false false true, check_34baffc9cf3a_32 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文
第三十九条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_34baffc9cf3a_39 := reached 20221201
theorem rule_34baffc9cf3a_39 (d : Nat) (h : check_34baffc9cf3a_39 d) (later : Nat) (le : d ≤ later) :
    check_34baffc9cf3a_39 later := reached_later h le
example : ¬ check_34baffc9cf3a_39 20221130 ∧ check_34baffc9cf3a_39 20221201 := by
  unfold check_34baffc9cf3a_39 reached
  decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第二十三条　在农产品生产过程中禁止下列行为：
(一)使用国家明令禁止使用的农业投入品；
(二)超范围超标准使用国家限制使用的农业投入品；
(三)使用有毒有害物质处理农产品；
(四)使用农药捕捞、捕猎；
(五)收获、捕捞或者屠宰未达到安全间隔期、休药期的农产品；
(六)在禁止生产区生产禁止品种的农产品；
(七)法律法规禁止的其他行为。
禁止行为 · 「在农产品生产过程中禁止下列行为：」
-/
def check_f553e5b81196_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f553e5b81196_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f553e5b81196_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f553e5b81196_23, and_assoc]
example : (check_f553e5b81196_23 false false false false false false false, check_f553e5b81196_23 false false false false false false true, check_f553e5b81196_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第三十六条　有下列情形之一的农产品，不得销售：
(一)含有国家禁止使用的农药、兽药、渔药或者其他化学物质的；
(二)农药、兽药、渔药等化学物质残留或者重金属等有毒有害物质超标的；
(三)含有的致病性寄生虫、微生物或者生物毒素不符合农产品质量安全标准的；
(四)使用的包装材料、保鲜剂、防腐剂、添加剂等不符合国家有关强制性技术规范的；
(五)未经检疫检验或者经检疫检验不合格的动植物及其产品；
(六)病害、病死、死因不明动物及其制品；
(七)其他不符合农产品质量安全标准的。
任一情形 · 「有下列情形之一的农产品，不得销售：」
-/
def check_f553e5b81196_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f553e5b81196_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f553e5b81196_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f553e5b81196_36, and_assoc]
example : (check_f553e5b81196_36 false false false false false false false, check_f553e5b81196_36 false false false false false false true, check_f553e5b81196_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第四十三条　违反本条例规定，有下列情形之一的，由县级以上人民政府农业农村行政主管部门责令停止违法行为，处二千元以上二万元以下罚款：
(一)擅自变更无公害农产品产地认定标示牌内容的；
(二)冒用无公害农产品产地认定标示牌的；
(三)冒用无公害农产品产地生产农产品的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府农业农村行政主管部门责令停止违法行为，处二千元以上二万元以下罚款：」
-/
def check_f553e5b81196_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f553e5b81196_43 (x1 x2 x3 : Bool) :
    check_f553e5b81196_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f553e5b81196_43, and_assoc]
example : (check_f553e5b81196_43 false false false, check_f553e5b81196_43 false false true, check_f553e5b81196_43 true false false) =
    (false, true, true) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第四十四条　违反本条例规定，农产品生产经营者假冒、伪造、转让、买卖农产品检测合格证明或者无公害农产品认定证书或者标志、标识的，由县级以上人民政府农业农村行政主管部门责令停止违法行为，没收违法所得，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_f553e5b81196_44 := inBand 200000 2000000
theorem rule_f553e5b81196_44 (fen : Nat) :
    check_f553e5b81196_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f553e5b81196_44 199999, check_f553e5b81196_44 200000, check_f553e5b81196_44 2000000, check_f553e5b81196_44 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第四十六条　违反本条例规定，农产品生产企业、农民专业合作经济组织销售的农产品有本条例第三十六条第一项至第三项、第七项规定情形的，由县级以上人民政府农业农村行政主管部门责令停止销售，追回已经销售的农产品，对违法销售的农产品进行无害化处理或者予以监督销毁；没收违法所得，并处二千元以上二万元以下罚款。
农产品销售企业、农产品批发市场销售的农产品有前款所列情形的，由当地市场监督管理部门依照前款规定处理、处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_f553e5b81196_46 := inBand 200000 2000000
theorem rule_f553e5b81196_46 (fen : Nat) :
    check_f553e5b81196_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f553e5b81196_46 199999, check_f553e5b81196_46 200000, check_f553e5b81196_46 2000000, check_f553e5b81196_46 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第四十七条　违反本条例第三十六条第四项规定，使用的保鲜剂、防腐剂、添加剂等材料不符合国家有关强制性技术规范的，由县级以上人民政府农业农村行政主管部门责令停止销售，对被污染的农产品进行无害化处理，对不能进行无害化处理的予以监督销毁;没收违法所得，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_f553e5b81196_47 := inBand 200000 2000000
theorem rule_f553e5b81196_47 (fen : Nat) :
    check_f553e5b81196_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f553e5b81196_47 199999, check_f553e5b81196_47 200000, check_f553e5b81196_47 2000000, check_f553e5b81196_47 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第四十八条　违反本条例规定，农产品生产企业、农民专业合作经济组织销售的用于食用农产品有本条例第三十六条第五项、第六项规定情形
，尚不构成犯罪的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证，并可以由公安机关对其直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_f553e5b81196_48 := inBand 10000000 15000000
theorem rule_f553e5b81196_48 (fen : Nat) :
    check_f553e5b81196_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_f553e5b81196_48 9999999, check_f553e5b81196_48 10000000, check_f553e5b81196_48 15000000, check_f553e5b81196_48 15000001) =
    (false, true, true, false) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第四十九条　违反本条例规定，农产品批发市场发现进场销售的农产品不符合质量安全标准，隐瞒不报并允许其继续销售的，由县级以上人民政府市场监督管理部门责令改正，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_f553e5b81196_49 := inBand 200000 2000000
theorem rule_f553e5b81196_49 (fen : Nat) :
    check_f553e5b81196_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f553e5b81196_49 199999, check_f553e5b81196_49 200000, check_f553e5b81196_49 2000000, check_f553e5b81196_49 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第五十三条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_f553e5b81196_53 := reached 20190501
theorem rule_f553e5b81196_53 (d : Nat) (h : check_f553e5b81196_53 d) (later : Nat) (le : d ≤ later) :
    check_f553e5b81196_53 later := reached_later h le
example : ¬ check_f553e5b81196_53 20190430 ∧ check_f553e5b81196_53 20190501 := by
  unfold check_f553e5b81196_53 reached
  decide

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文
第三十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_3f8c023d0159_35 := reached 20240101
theorem rule_3f8c023d0159_35 (d : Nat) (h : check_3f8c023d0159_35 d) (later : Nat) (le : d ≤ later) :
    check_3f8c023d0159_35 later := reached_later h le
example : ¬ check_3f8c023d0159_35 20231231 ∧ check_3f8c023d0159_35 20240101 := by
  unfold check_3f8c023d0159_35 reached
  decide

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文
第三十二条　县级以上人民政府有关部门违反本条例规定，有下列行为之一，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未履行监督管理职责的；
（二）对违法行为进行包庇的；
（三）发现违法行为或者接到对违法行为的举报后未予查处的；
（四）有其他滥用职权、玩忽职守、徇私舞弊等违法行为的。
任一情形 · 「县级以上人民政府有关部门违反本条例规定，有下列行为之一，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_fb350007d8fa_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fb350007d8fa_32 (x1 x2 x3 x4 : Bool) :
    check_fb350007d8fa_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fb350007d8fa_32, and_assoc]
example : (check_fb350007d8fa_32 false false false false, check_fb350007d8fa_32 false false false true, check_fb350007d8fa_32 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文
第三十条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_81a17cc5c82d_30 := reached 20220801
theorem rule_81a17cc5c82d_30 (d : Nat) (h : check_81a17cc5c82d_30 d) (later : Nat) (le : d ≤ later) :
    check_81a17cc5c82d_30 later := reached_later h le
example : ¬ check_81a17cc5c82d_30 20220731 ∧ check_81a17cc5c82d_30 20220801 := by
  unfold check_81a17cc5c82d_30 reached
  decide

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文
第十七条　有下列情形之一，需要确定农村集体资产价值的，应当进行价值评估：
（一）以入股、合作、联营等方式经营农村集体资产的；
（二）以招投标方式承包、租赁农村集体资产的；
（三）转让农村集体资产的；
（四）因农村集体经济组织合并、分立需要调整农村集体资产权属的；
（五）因农村集体经济组织终止需要处置农村集体资产的；
（六）法律、法规规定需要进行农村集体资产价值评估的其他情形。
任一情形 · 「有下列情形之一，需要确定农村集体资产价值的，应当进行价值评估：」
-/
def check_2af2d57af4c8_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2af2d57af4c8_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2af2d57af4c8_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2af2d57af4c8_17, and_assoc]
example : (check_2af2d57af4c8_17 false false false false false false, check_2af2d57af4c8_17 false false false false false true, check_2af2d57af4c8_17 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文
第三十四条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_5eb2087f7e16_34 := reached 20221101
theorem rule_5eb2087f7e16_34 (d : Nat) (h : check_5eb2087f7e16_34 d) (later : Nat) (le : d ≤ later) :
    check_5eb2087f7e16_34 later := reached_later h le
example : ¬ check_5eb2087f7e16_34 20221031 ∧ check_5eb2087f7e16_34 20221101 := by
  unfold check_5eb2087f7e16_34 reached
  decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文
第五十七条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_d2738782f38e_57 := reached 20220101
theorem rule_d2738782f38e_57 (d : Nat) (h : check_d2738782f38e_57 d) (later : Nat) (le : d ≤ later) :
    check_d2738782f38e_57 later := reached_later h le
example : ¬ check_d2738782f38e_57 20211231 ∧ check_d2738782f38e_57 20220101 := by
  unfold check_d2738782f38e_57 reached
  decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第十六条　经营者有下列情形之一的，不得发行单用途预付消费卡或者为消费者办理续卡：
（一）被列为失信被执行人的；
（二）被列入经营异常名录的；
（三）申请注销或者正在办理注销手续的；
（四）一年内受到二次以上相关行政处罚的；
（五）非法吸收公众存款或者集资诈骗受到刑事追究的；
（六）法律、法规规定的其他情形。
任一情形 · 「经营者有下列情形之一的，不得发行单用途预付消费卡或者为消费者办理续卡：」
-/
def check_15dd48d27e6a_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_15dd48d27e6a_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_15dd48d27e6a_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_15dd48d27e6a_16, and_assoc]
example : (check_15dd48d27e6a_16 false false false false false false, check_15dd48d27e6a_16 false false false false false true, check_15dd48d27e6a_16 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第二十四条　有下列情形之一的，消费者可以要求经营者退回预收款余额，经营者应当自消费者要求退款之日起十五日内退回：
（一）经营者未按照合同或者约定提供商品或者服务的；
（二）双方协商一致的；
（三）经营者因停业、歇业或者经营场所迁移等原因影响单用途预付消费卡兑付的；
（四）法律规定可以解除合同的其他情形。
任一情形 · 「有下列情形之一的，消费者可以要求经营者退回预收款余额，经营者应当自消费者要求退款之日起十五日内退回：」
-/
def check_15dd48d27e6a_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_15dd48d27e6a_24 (x1 x2 x3 x4 : Bool) :
    check_15dd48d27e6a_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_15dd48d27e6a_24, and_assoc]
example : (check_15dd48d27e6a_24 false false false false, check_15dd48d27e6a_24 false false false true, check_15dd48d27e6a_24 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第二十九条　经营者违反本条例第十六条规定发行单用途预付消费卡或者为消费者办理续卡的，责令立即停止发卡、续卡，处两万元以上十万元以下罚款；情节严重的，责令停业。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def check_15dd48d27e6a_29 := inBand 2000000 10000000
theorem rule_15dd48d27e6a_29 (fen : Nat) :
    check_15dd48d27e6a_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_15dd48d27e6a_29 1999999, check_15dd48d27e6a_29 2000000, check_15dd48d27e6a_29 10000000, check_15dd48d27e6a_29 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第三十条　经营者违反本条例规定，有下列情形之一的，责令限期改正；逾期不改的，责令暂时停止发行单用途预付消费卡，可以并处二千元以上一万元以下罚款：
(一)违反第十九条规定，未向消费者出具载明规定内容的凭据的；
(二)违反第二十二条规定，未向消费者履行告知义务的；
(三)违反第二十五条规定，未按照要求向消费者提供查询或者保存交易记录的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_15dd48d27e6a_30 := inBand 200000 1000000
theorem rule_15dd48d27e6a_30 (fen : Nat) :
    check_15dd48d27e6a_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_15dd48d27e6a_30 199999, check_15dd48d27e6a_30 200000, check_15dd48d27e6a_30 1000000, check_15dd48d27e6a_30 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第三十一条　经营者违反本条例第二十三条、第二十四条规定，故意拖延或者拒绝退回预收款的，责令限期改正；逾期不改的，责令暂时停止发行单用途预付消费卡，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_15dd48d27e6a_31 := inBand 1000000 5000000
theorem rule_15dd48d27e6a_31 (fen : Nat) :
    check_15dd48d27e6a_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_15dd48d27e6a_31 999999, check_15dd48d27e6a_31 1000000, check_15dd48d27e6a_31 5000000, check_15dd48d27e6a_31 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第三十五条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_15dd48d27e6a_35 := reached 20220801
theorem rule_15dd48d27e6a_35 (d : Nat) (h : check_15dd48d27e6a_35 d) (later : Nat) (le : d ≤ later) :
    check_15dd48d27e6a_35 later := reached_later h le
example : ¬ check_15dd48d27e6a_35 20220731 ∧ check_15dd48d27e6a_35 20220801 := by
  unfold check_15dd48d27e6a_35 reached
  decide

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文
第十五条　县级以上厂务公开领导机构及其工作人员，县级以上人民政府及其相关部门、行业组织和工作人员，在厂务公开监督、检查工作中有下列行为之一的，由同级人民政府监察机关对部门负责人及直接责任人按照有关规定予以处理：
（一）拒不受理举报、投诉的；
（二）未在法定期限内，对举报、投诉内容调查、核实，作出处理决定的；
（三）其他失职渎职、徇私舞弊、滥用职权的。
任一情形 · 「县级以上厂务公开领导机构及其工作人员，县级以上人民政府及其相关部门、行业组织和工作人员，在厂务公开监督、检查工作中有下列行为之一的，由同级人民政府监察机关对部门负责人及直接责任人按照有关规定予以处理：」
-/
def check_f0ab8200a442_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f0ab8200a442_15 (x1 x2 x3 : Bool) :
    check_f0ab8200a442_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f0ab8200a442_15, and_assoc]
example : (check_f0ab8200a442_15 false false false, check_f0ab8200a442_15 false false true, check_f0ab8200a442_15 true false false) =
    (false, true, true) := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文
第二十八条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育。具有下列情形之一的，应当出具告诫书：
（一）未取得受害人谅解的；
（二）因实施家庭暴力曾被公安机关或者其他相关组织给予批评教育的；
（三）对未成年人、老年人、残疾人、重病患者、孕期产期哺乳期的妇女实施家庭暴力的；
（四）家庭暴力事实清楚，而加害人拒不接受批评教育的；
（五）受害人要求出具，公安机关认为必要的；
（六）在公共场合实施家庭暴力的；
（七）其他依法应当出具告诫书的情形。
任一情形 · 「具有下列情形之一的，应当出具告诫书：」
-/
def check_861fa29a8974_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_861fa29a8974_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_861fa29a8974_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_861fa29a8974_28, and_assoc]
example : (check_861fa29a8974_28 false false false false false false false, check_861fa29a8974_28 false false false false false false true, check_861fa29a8974_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文
第四十四条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_861fa29a8974_44 := reached 20240801
theorem rule_861fa29a8974_44 (d : Nat) (h : check_861fa29a8974_44 d) (later : Nat) (le : d ≤ later) :
    check_861fa29a8974_44 later := reached_later h le
example : ¬ check_861fa29a8974_44 20240731 ∧ check_861fa29a8974_44 20240801 := by
  unfold check_861fa29a8974_44 reached
  decide

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文
第三十条　违反本条例规定，广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的，由广播电视、网信等部门按照各自职责责令改正，给予警告；拒不改正或者情节严重的，处一万元以上十万元以下罚款，并可以责令暂停相关业务、停业整顿，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6576b4bf35c6_30 := inBand 1000000 10000000
theorem rule_6576b4bf35c6_30 (fen : Nat) :
    check_6576b4bf35c6_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6576b4bf35c6_30 999999, check_6576b4bf35c6_30 1000000, check_6576b4bf35c6_30 10000000, check_6576b4bf35c6_30 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文
第三十四条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_6576b4bf35c6_34 := reached 20211101
theorem rule_6576b4bf35c6_34 (d : Nat) (h : check_6576b4bf35c6_34 d) (later : Nat) (le : d ≤ later) :
    check_6576b4bf35c6_34 later := reached_later h le
example : ¬ check_6576b4bf35c6_34 20211031 ∧ check_6576b4bf35c6_34 20211101 := by
  unfold check_6576b4bf35c6_34 reached
  decide

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文
第十六条　被审计部门、单位有下列情形之一的，县级以上各级人大常委会可以依法组织开展质询或者特定问题调查，对违纪违法问题，移送相关部门依法依规处理：
（一）对审计查出问题拒不整改的；
（二）整改中弄虚作假的；
（三）不如实报告整改情况的；
（四）整改不力、屡审屡犯的；
（五）应当追责而未追究的。
任一情形 · 「被审计部门、单位有下列情形之一的，县级以上各级人大常委会可以依法组织开展质询或者特定问题调查，对违纪违法问题，移送相关部门依法依规处理：」
-/
def check_703e67c27460_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_703e67c27460_16 (x1 x2 x3 x4 x5 : Bool) :
    check_703e67c27460_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_703e67c27460_16, and_assoc]
example : (check_703e67c27460_16 false false false false false, check_703e67c27460_16 false false false false true, check_703e67c27460_16 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文
第十八条　本办法自2017年9月1日起施行。
施行日 · 「本办法自2017年9月1日起施行。」
-/
def check_703e67c27460_18 := reached 20170901
theorem rule_703e67c27460_18 (d : Nat) (h : check_703e67c27460_18 d) (later : Nat) (le : d ≤ later) :
    check_703e67c27460_18 later := reached_later h le
example : ¬ check_703e67c27460_18 20170831 ∧ check_703e67c27460_18 20170901 := by
  unfold check_703e67c27460_18 reached
  decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第十三条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料包括：备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他有关参考资料等。有公布该规范性文件公告的，应当同时报送公告或者政府令。
规范性文件报送备案，制定机关应当同时报送纸质文本和电子文本。纸质文本按照规定的格式装订成册，一式五份。电子文本应当符合格式标准和要求，通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_d8449a05defa_13 := remaining .day 30
theorem rule_d8449a05defa_13 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d8449a05defa_13 .day 29, check_d8449a05defa_13 .day 30, check_d8449a05defa_13 .day 31, check_d8449a05defa_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第十四条　备案审查工作机构应当自收到备案材料之日起十五日内进行形式审查，对备案材料形式要件齐全、符合格式标准和备案要求的，予以接收、登记、存档，并通过备案审查信息平台反馈电子回执。
对不属于本条例规定的备案范围的，备案审查工作机构以电子指令形式予以退回并说明理由。对不符合备案材料格式标准和其他备案要求的，备案审查工作机构暂缓办理备案登记，并通知制定机关自收到通知之日起十五日内按照要求补充报送备案材料或者重新报送备案。
日数余量 · 「自收到备案材料之日起十五日内」
-/
def check_d8449a05defa_14 := remaining .day 15
theorem rule_d8449a05defa_14 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d8449a05defa_14 .day 14, check_d8449a05defa_14 .day 15, check_d8449a05defa_14 .day 16, check_d8449a05defa_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第十九条　有下列情形之一的，人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整的；
（二）涉及法律、法规重要修改和重要法律、法规实施的；
（三）涉及人民群众切身利益和引发社会普遍关注的重大问题的；
（四）上级人民代表大会及其常务委员会要求开展专项审查的；
（五）特定领域或者相关类别的规范性文件存在共性问题的；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_d8449a05defa_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d8449a05defa_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d8449a05defa_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d8449a05defa_19, and_assoc]
example : (check_d8449a05defa_19 false false false false false false, check_d8449a05defa_19 false false false false false true, check_d8449a05defa_19 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第二十一条　有关国家机关发现规范性文件可能存在第二十三条所列情形之一，移送本级人民代表大会常务委员会进行处理的，或者其他备案审查机关移送应当由人民代表大会常务委员会审查处理的审查要求、审查建议的，由备案审查工作机构接收、登记和处理。
人民代表大会常务委员会收到对本级人民政府工作部门、派出机构制定的规范性文件提出的审查要求、审查建议的，移送本级人民政府审查。
对不属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，备案审查工作机构应当自收到之日起十日内移送有关备案审查机关处理，或者告知审查要求、审查建议提起人向有审查权的备案审查机关提出。备案审查工作机构在移送审查要求、审查建议时，可以向有关机关提出意见和建议。
日数余量 · 「自收到之日起十日内」
-/
def check_d8449a05defa_21 := remaining .day 10
theorem rule_d8449a05defa_21 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d8449a05defa_21 .day 9, check_d8449a05defa_21 .day 10, check_d8449a05defa_21 .day 11, check_d8449a05defa_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第二十五条　对备案登记的规范性文件，备案审查工作机构应当自备案登记之日起五个工作日内，按照内容和职责分工，分送相关专工委开展审查研究。
开展依申请审查、专项审查、联合审查、移送审查，备案审查工作机构可以将规范性文件分送相关专工委开展审查研究。
报送备案的规范性文件内容涉及两个或者两个以上相关专工委职责范围的，由各相关专工委共同开展审查研究。
工作日数余量 · 「自备案登记之日起五个工作日内」
-/
def check_d8449a05defa_25 := remaining .workday 5
theorem rule_d8449a05defa_25 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d8449a05defa_25 .workday 4, check_d8449a05defa_25 .workday 5, check_d8449a05defa_25 .workday 6, check_d8449a05defa_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第二十六条　人民代表大会常务委员会对规范性文件开展主动审查，一般应当自备案登记之日起九十日内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人同意，延长期限一般不得超过九十日。
相关专工委对分送的规范性文件一般应当在三十日内提出书面审查意见并将审查研究意见书面反馈备案审查工作机构；有特殊情况需要延长的，应当经相关专工委负责人同意并及时告知备案审查工作机构，延长期限不得超过三十日。相关专工委审查结束后，将书面审查意见反馈备案审查工作机构。
日数余量 · 「自备案登记之日起九十日内」
-/
def check_d8449a05defa_26 := remaining .day 90
theorem rule_d8449a05defa_26 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_d8449a05defa_26 .day 89, check_d8449a05defa_26 .day 90, check_d8449a05defa_26 .day 91, check_d8449a05defa_26 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第二十七条　对提出的审查要求、审查建议，由备案审查工作机构负责接收、登记。
审查要求、审查建议内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五个工作日内告知审查要求、审查建议提起人予以补充完善。对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_d8449a05defa_27 := remaining .workday 5
theorem rule_d8449a05defa_27 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d8449a05defa_27 .workday 4, check_d8449a05defa_27 .workday 5, check_d8449a05defa_27 .workday 6, check_d8449a05defa_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第二十八条　审查要求由相关专工委会同备案审查工作机构进行审查研究并提出意见。
审查建议由备案审查工作机构进行审查研究，必要时送相关专工委研究并提出意见。
相关专工委收到审查要求或者审查建议之日起六十日内，应当提出书面审查研究意见；对情况复杂的可以适当延长审查时间，但最长审查期限不得超过九十日。审查结果由备案审查工作机构告知审查要求或者审查建议提起人。
日数余量 · 「六十日内」
-/
def check_d8449a05defa_28 := remaining .day 60
theorem rule_d8449a05defa_28 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_d8449a05defa_28 .day 59, check_d8449a05defa_28 .day 60, check_d8449a05defa_28 .day 61, check_d8449a05defa_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第二十九条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）建议审查的同一事项已经进行过审查，且已有审查结论；
（三）建议审查的规范性文件的相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划的；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内书面告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_d8449a05defa_29 := remaining .day 10
theorem rule_d8449a05defa_29 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d8449a05defa_29 .day 9, check_d8449a05defa_29 .day 10, check_d8449a05defa_29 .day 11, check_d8449a05defa_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第三十四条　备案审查工作机构、相关专工委经审查认为规范性文件有本条例第二十三条所列情形之一的，可以与制定机关沟通，提出要求制定机关及时修改或者废止的建议。
制定机关同意对规范性文件予以修改或者废止的，应当自收到纠正要求之日起六十日内研究提出书面处理意见或者书面处理计划，审查中止。书面处理意见或者计划应当包括处置方式、完成时限、责任单位等内容。
制定机关一般应当在六个月内完成规范性文件处置工作并向备案审查工作机构反馈纠正处理情况。规范性文件处置最长期限不得超过一年。
规范性文件明显违反法律、法规规定的，应当立即停止执行该规范性文件，或者立即停止执行其中明显违反法律、法规的规定。
日数余量 · 「自收到纠正要求之日起六十日内」
-/
def check_d8449a05defa_34 := remaining .day 60
theorem rule_d8449a05defa_34 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_d8449a05defa_34 .day 59, check_d8449a05defa_34 .day 60, check_d8449a05defa_34 .day 61, check_d8449a05defa_34 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第三十六条　制定机关根据备案审查工作机构的书面审查意见修改或者废止规范性文件的，应当自规范性文件完成修改或者废止之日起三十日内向人民代表大会常务委员会书面报告有关情况，审查终止。
对修改的规范性文件，制定机关应当重新公布；对废止的规范性文件，制定机关应当予以公告。
对修改或者废止的规范性文件，应当按照本条例第十三条规定报送备案。
日数余量 · 「自规范性文件完成修改或者废止之日起三十日内」
-/
def check_d8449a05defa_36 := remaining .day 30
theorem rule_d8449a05defa_36 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d8449a05defa_36 .day 29, check_d8449a05defa_36 .day 30, check_d8449a05defa_36 .day 31, check_d8449a05defa_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第三十九条　经人民代表大会常务委员会会议审议，认为规范性文件存在本条例第二十三条所列情形之一，予以撤销的，人民代表大会常务委员会应当作出撤销决定并向社会公布；人民代表大会常务委员会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，有关制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_d8449a05defa_39 := remaining .day 30
theorem rule_d8449a05defa_39 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d8449a05defa_39 .day 29, check_d8449a05defa_39 .day 30, check_d8449a05defa_39 .day 31, check_d8449a05defa_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第五十条　省人民代表大会常务委员会建设本省统一的法规规章规范性文件数据库，完善数据库建设技术标准和规范性文件格式标准，建立健全规范性文件入库管理工作机制。
制定机关应当加强备案审查信息化建设，按照各自职责和信息数据共享、开放、利用的需要，在备案完成之日起十日内，在法规规章规范性文件数据库中对规范性文件文本进行确认，并确保入库文件及时、准确、完整、可用，共同参与法规规章规范性文件数据库的建设和维护。
法规规章规范性文件数据库应当依法向社会公开，免费为社会公众使用提供查询、下载等服务。
日数余量 · 「十日内」
-/
def check_d8449a05defa_50 := remaining .day 10
theorem rule_d8449a05defa_50 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d8449a05defa_50 .day 9, check_d8449a05defa_50 .day 10, check_d8449a05defa_50 .day 11, check_d8449a05defa_50 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第五十二条　人民代表大会常务委员会应当建立健全听取和审议本级规范性文件备案审查工作情况报告制度。
备案审查工作机构应当在每年三月底前向本级人民代表大会常务委员会报告上一年度备案审查工作情况，由人民代表大会常务委员会会议审议。
备案审查工作情况报告应当包括规范性文件报送备案的情况、开展审查的情况、审查中发现的主要问题、备案审查制度和能力建设情况以及上一年度发现的主要问题的纠正处理和工作改进情况等内容。
备案审查工作情况报告根据人民代表大会常务委员会组成人员的审议意见修改后在本级人民代表大会常务委员会公报和门户网站上公开。规范性文件备案审查的典型案例应当一并向社会公开。
备案审查工作机构应当自备案审查工作情况报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会。
日数余量 · 「自备案审查工作情况报告审议结束之日起三十日内」
-/
def check_d8449a05defa_52 := remaining .day 30
theorem rule_d8449a05defa_52 (used : Nat) :
    (∃ r : Int, check_d8449a05defa_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d8449a05defa_52 .day 29, check_d8449a05defa_52 .day 30, check_d8449a05defa_52 .day 31, check_d8449a05defa_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文
第十一条　县级以上城市主城区和建设用地面积超过十平方千米的规划区，有下列情形之一的，当地人民政府应当组织开展地震小区划：
（一）跨地震动参数区划分界线的；
（二）跨活动断层的；
（三）跨不同工程地质单元的。
任一情形 · 「县级以上城市主城区和建设用地面积超过十平方千米的规划区，有下列情形之一的，当地人民政府应当组织开展地震小区划：」
-/
def check_d934c067feff_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d934c067feff_11 (x1 x2 x3 : Bool) :
    check_d934c067feff_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d934c067feff_11, and_assoc]
example : (check_d934c067feff_11 false false false, check_d934c067feff_11 false false true, check_d934c067feff_11 true false false) =
    (false, true, true) := by decide

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文
第十四条　从事地震安全性评价的单位应当具备下列条件：
（一）有与从事地震安全性评价相适应的地震学、地震地质学、工程地震学方面的专业技术人员；
（二）有从事地震安全性评价的技术条件。
全部条件 · 「从事地震安全性评价的单位应当具备下列条件：」
-/
def check_d934c067feff_14 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_d934c067feff_14 (x1 x2 : Bool) :
    check_d934c067feff_14 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_d934c067feff_14]
example : (check_d934c067feff_14 true true, check_d934c067feff_14 true false, check_d934c067feff_14 false true) =
    (true, false, false) := by decide

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文
第十七条　预售商品房的，应当符合下列条件：
（一）已经交纳全部土地使用权出让金，取得不动产权证书；
（二）取得建设工程规划许可证和施工许可证；
（三）按照提供的预售商品房计算，投入开发建设的资金达到工程建设总投资的百分之二十五以上，并已经确定施工进度和竣工交付日期；
（四）已经办理预售登记，取得商品房预售许可证明。
全部条件 · 「预售商品房的，应当符合下列条件：」
-/
def check_bd49e22160c2_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_bd49e22160c2_17 (x1 x2 x3 x4 : Bool) :
    check_bd49e22160c2_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_bd49e22160c2_17, and_assoc]
example : (check_bd49e22160c2_17 true true true true, check_bd49e22160c2_17 true true true false, check_bd49e22160c2_17 false true true true) =
    (true, false, false) := by decide

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文
第二十九条　违反本条例规定，房地产开发企业超越资质等级从事房地产开发经营的，由县级以上人民政府房地产主管部门责令限期改正，处五万元以上十万元以下罚款；逾期不改正，依法应当吊销营业执照的，由原资质审批部门提请市场监督管理部门吊销营业执照，并依法注销资质证书。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_bd49e22160c2_29 := inBand 5000000 10000000
theorem rule_bd49e22160c2_29 (fen : Nat) :
    check_bd49e22160c2_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bd49e22160c2_29 4999999, check_bd49e22160c2_29 5000000, check_bd49e22160c2_29 10000000, check_bd49e22160c2_29 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文
第三十六条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_bd49e22160c2_36 := reached 20221201
theorem rule_bd49e22160c2_36 (d : Nat) (h : check_bd49e22160c2_36 d) (later : Nat) (le : d ≤ later) :
    check_bd49e22160c2_36 later := reached_later h le
example : ¬ check_bd49e22160c2_36 20221130 ∧ check_bd49e22160c2_36 20221201 := by
  unfold check_bd49e22160c2_36 reached
  decide

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文
第十条　具有下列行为之一，事迹突出的，应当认定为见义勇为人员：
（一）制止正在实施的违法犯罪行为；
（二）协助公安、司法机关抓捕犯罪嫌疑人或者在逃罪犯；
（三）在抢险、救灾、救人过程中挺身而出；
（四）其他见义勇为的行为。
任一情形 · 「具有下列行为之一，事迹突出的，应当认定为见义勇为人员：」
-/
def check_17d1838a5481_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_17d1838a5481_10 (x1 x2 x3 x4 : Bool) :
    check_17d1838a5481_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_17d1838a5481_10, and_assoc]
example : (check_17d1838a5481_10 false false false false, check_17d1838a5481_10 false false false true, check_17d1838a5481_10 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文
第四十二条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_17d1838a5481_42 := reached 20221201
theorem rule_17d1838a5481_42 (d : Nat) (h : check_17d1838a5481_42 d) (later : Nat) (le : d ≤ later) :
    check_17d1838a5481_42 later := reached_later h le
example : ¬ check_17d1838a5481_42 20221130 ∧ check_17d1838a5481_42 20221201 := by
  unfold check_17d1838a5481_42 reached
  decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文
第十六条　生产经营单位及其主要负责人、安全生产管理机构以及安全生产管理人员应当履行有关法律法规规定的安全生产职责，不得有下列行为：
（一）指挥、强令或者放任从业人员违章、冒险作业；
（二）超过核定的生产能力、生产强度或者生产定员组织生产；
（三）违反操作规程、生产工艺、技术标准、专项安全方案或者安全管理规定组织作业；
（四）不按照规定足额提取和使用安全生产费用；
（五）不建立安全隐患登记档案监控制度；
（六）不建立劳动防护用品管理制度；
（七）对非本单位原因造成的重大安全隐患，不向负有安全生产监督管理职责的有关部门报告；
（八）法律、行政法规规定的其他禁止从事的行为。
禁止行为 · 「生产经营单位及其主要负责人、安全生产管理机构以及安全生产管理人员应当履行有关法律法规规定的安全生产职责，不得有下列行为：」
-/
def check_2c9bd9d35166_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2c9bd9d35166_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2c9bd9d35166_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2c9bd9d35166_16, and_assoc]
example : (check_2c9bd9d35166_16 false false false false false false false false, check_2c9bd9d35166_16 false false false false false false false true, check_2c9bd9d35166_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文
第四十条　地下生产经营场所内禁止下列行为：
（一）生产、经营、存放、携带危险化学品、烟花爆竹等有毒有害、易燃易爆物品；
（二）挤占、堵塞疏散通道、通风口、消防通道；
（三）采用液化石油气和汽油、煤油、甲醇、乙醇等易燃液体作为燃料；
（四）违规安装、使用电器产品和敷设用电线路；
（五）违规拆除、损毁各类安全设施设备；
（六）法律、行政法规禁止的其他行为。
禁止行为 · 「地下生产经营场所内禁止下列行为：」
-/
def check_2c9bd9d35166_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2c9bd9d35166_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2c9bd9d35166_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2c9bd9d35166_40, and_assoc]
example : (check_2c9bd9d35166_40 false false false false false false, check_2c9bd9d35166_40 false false false false false true, check_2c9bd9d35166_40 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文
第七十一条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_2c9bd9d35166_71 := reached 20230101
theorem rule_2c9bd9d35166_71 (d : Nat) (h : check_2c9bd9d35166_71 d) (later : Nat) (le : d ≤ later) :
    check_2c9bd9d35166_71 later := reached_later h le
example : ¬ check_2c9bd9d35166_71 20221231 ∧ check_2c9bd9d35166_71 20230101 := by
  unfold check_2c9bd9d35166_71 reached
  decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第八条　申请成立宗教团体，除应当具备国家社会团体管理规定的条件外，还应当具备下列条件：
（一）有成立宗教团体的需要；
（二）有可考证的、符合我国现存宗教历史沿革的、不违背本团体章程的经典、教义、教规；
（三）组成人员有广泛的代表性；
（四）在同一行政区域内没有业务范围相同或者类似的宗教团体。
全部条件 · 「申请成立宗教团体，除应当具备国家社会团体管理规定的条件外，还应当具备下列条件：」
-/
def check_4bc68c1b298e_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_4bc68c1b298e_8 (x1 x2 x3 x4 : Bool) :
    check_4bc68c1b298e_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_4bc68c1b298e_8, and_assoc]
example : (check_4bc68c1b298e_8 true true true true, check_4bc68c1b298e_8 true true true false, check_4bc68c1b298e_8 false true true true) =
    (true, false, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第十五条　设立宗教院校，应当具备下列条件：
（一）有明确的培养目标、办学章程和课程设置计划；
（二）有符合培养条件的生源；
（三）有必要的办学资金和稳定的经费来源；
（四）有教学任务和办学规模所必需的教学场所、设施设备；
（五）有专职的院校负责人、合格的专职教师和内部管理组织；
（六）布局合理。
全部条件 · 「设立宗教院校，应当具备下列条件：」
-/
def check_4bc68c1b298e_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_4bc68c1b298e_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4bc68c1b298e_15 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_4bc68c1b298e_15, and_assoc]
example : (check_4bc68c1b298e_15 true true true true true true, check_4bc68c1b298e_15 true true true true true false, check_4bc68c1b298e_15 false true true true true true) =
    (true, false, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第二十一条　宗教院校聘用外籍专业人员，应当征得本宗教的省宗教团体同意后，向省宗教事务部门提出申请。
省宗教事务部门应当自收到申请材料之日起二十日内提出审核意见，报国家宗教事务部门审批。国家宗教事务部门同意后，到所在地外国人工作管理部门办理相关手续。
日数余量 · 「自收到申请材料之日起二十日内」
-/
def check_4bc68c1b298e_21 := remaining .day 20
theorem rule_4bc68c1b298e_21 (used : Nat) :
    (∃ r : Int, check_4bc68c1b298e_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4bc68c1b298e_21 .day 19, check_4bc68c1b298e_21 .day 20, check_4bc68c1b298e_21 .day 21, check_4bc68c1b298e_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第二十二条　宗教团体和寺院、宫观、清真寺、教堂（以下称寺观教堂）开展培养宗教教职人员的宗教教育培训，按照以下规定办理：
（一）省宗教团体学习时间在三个月以上的，应当报省宗教事务部门审批；
（二）省内其他宗教团体和寺观教堂学习时间在三个月以上的，应当报市（州）宗教事务部门审批。市（州）宗教事务部门作出批准决定的，应当在批准之日起十日内报省宗教事务部门备案。
日数余量 · 「十日内」
-/
def check_4bc68c1b298e_22 := remaining .day 10
theorem rule_4bc68c1b298e_22 (used : Nat) :
    (∃ r : Int, check_4bc68c1b298e_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4bc68c1b298e_22 .day 9, check_4bc68c1b298e_22 .day 10, check_4bc68c1b298e_22 .day 11, check_4bc68c1b298e_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第二十三条　宗教团体、寺观教堂申请开展宗教教育培训，应当符合下列条件：
（一）有举办宗教教育培训的传统和正确的教育培训宗旨；
（二）有固定的能够满足教育培训要求的场地；
（三）有合格的授课人员；
（四）有必要的资金，资金来源渠道合法；
（五）有管理组织和负责人，有健全的管理制度。
全部条件 · 「宗教团体、寺观教堂申请开展宗教教育培训，应当符合下列条件：」
-/
def check_4bc68c1b298e_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_4bc68c1b298e_23 (x1 x2 x3 x4 x5 : Bool) :
    check_4bc68c1b298e_23 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_4bc68c1b298e_23, and_assoc]
example : (check_4bc68c1b298e_23 true true true true true, check_4bc68c1b298e_23 true true true true false, check_4bc68c1b298e_23 false true true true true) =
    (true, false, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第二十六条　设立宗教活动场所，应当具备下列条件：
（一）设立宗旨不违背本条例第五条、第六条的规定；
（二）当地信教公民有经常进行集体宗教活动的需要；
（三）有拟主持宗教活动的宗教教职人员或者符合本宗教规定的其他人员；
（四）有必要的资金，资金来源渠道合法；
（五）布局合理，符合城乡规划要求，不妨碍周围单位和居民的正常生产、生活；
（六）建设规模符合规定，建筑物样式体现中国风格。
全部条件 · 「设立宗教活动场所，应当具备下列条件：」
-/
def check_4bc68c1b298e_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_4bc68c1b298e_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4bc68c1b298e_26 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_4bc68c1b298e_26, and_assoc]
example : (check_4bc68c1b298e_26 true true true true true true, check_4bc68c1b298e_26 true true true true true false, check_4bc68c1b298e_26 false true true true true true) =
    (true, false, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第二十七条　筹备设立宗教活动场所，由宗教团体向拟设立的宗教活动场所所在地的县级宗教事务部门提出申请。
县级宗教事务部门应当自收到申请之日起三十日内提出审核意见，报市（州）宗教事务部门。
市（州）宗教事务部门应当自收到县级宗教事务部门报送的材料之日起三十日内，对申请设立其他固定宗教活动处所的，作出批准或者不予批准的决定；对申请设立寺观教堂的，提出审核意见，报省宗教事务部门审批。
省宗教事务部门应当自收到市（州）宗教事务部门报送的材料之日起三十日内，作出批准或者不予批准的决定。
宗教活动场所的设立申请获批准后，方可办理该宗教活动场所的筹建事项。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_4bc68c1b298e_27 := remaining .day 30
theorem rule_4bc68c1b298e_27 (used : Nat) :
    (∃ r : Int, check_4bc68c1b298e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4bc68c1b298e_27 .day 29, check_4bc68c1b298e_27 .day 30, check_4bc68c1b298e_27 .day 31, check_4bc68c1b298e_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第三十条　宗教活动场所经批准筹备并建设完工后，应当向所在地的县级宗教事务部门申请登记。
县级宗教事务部门应当自收到申请之日起三十日内对该宗教活动场所的管理组织、规章制度建设等情况进行审核，对规划建设手续完备、符合条件的予以登记，发给《宗教活动场所登记证》。
前款所指的规划建设手续包括建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、建设工程施工许可证、消防验收或者消防竣工验收备案文件、建筑质量验收合格资料和不动产权证书等。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_4bc68c1b298e_30 := remaining .day 30
theorem rule_4bc68c1b298e_30 (used : Nat) :
    (∃ r : Int, check_4bc68c1b298e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4bc68c1b298e_30 .day 29, check_4bc68c1b298e_30 .day 30, check_4bc68c1b298e_30 .day 31, check_4bc68c1b298e_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第三十九条　宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像，应当由省宗教团体向省宗教事务部门提出申请。省宗教事务部门应当自收到申请之日起三十日内提出意见，报国家宗教事务部门审批。
宗教团体、寺观教堂以外的组织以及个人不得修建大型露天宗教造像。
禁止在寺观教堂外修建大型露天宗教造像。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_4bc68c1b298e_39 := remaining .day 30
theorem rule_4bc68c1b298e_39 (used : Nat) :
    (∃ r : Int, check_4bc68c1b298e_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4bc68c1b298e_39 .day 29, check_4bc68c1b298e_39 .day 30, check_4bc68c1b298e_39 .day 31, check_4bc68c1b298e_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第四十八条　宗教教职人员担任或者离任宗教活动场所主要教职，经所在地宗教团体同意之日起十日内，由该宗教活动场所报所在地县级以上宗教事务部门备案。
宗教教职人员跨省、自治区、直辖市担任宗教活动场所主要教职，应当由拟任用该宗教教职人员的宗教活动场所征得该场所所在地宗教团体同意后，报县级宗教事务部门。县级宗教事务部门逐级报省宗教事务部门，省宗教事务部门征求该宗教教职人员所在地省宗教事务部门意见后，予以备案。
宗教教职人员跨市（州）担任宗教活动场所主要教职，应当由拟任用该宗教教职人员的宗教活动场所征得该场所所在地宗教团体同意后，报县级宗教事务部门。县级宗教事务部门报市（州）宗教事务部门，市（州）宗教事务部门征求该宗教教职人员所在地市（州）宗教事务部门意见后，予以备案。
日数余量 · 「十日内」
-/
def check_4bc68c1b298e_48 := remaining .day 10
theorem rule_4bc68c1b298e_48 (used : Nat) :
    (∃ r : Int, check_4bc68c1b298e_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4bc68c1b298e_48 .day 9, check_4bc68c1b298e_48 .day 10, check_4bc68c1b298e_48 .day 11, check_4bc68c1b298e_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第五十六条　大型宗教活动应当由主办的宗教团体或者寺观教堂在拟举行日的三十日前，向大型宗教活动举办地的市（州）宗教事务部门提出申请。市（州）宗教事务部门应当自受理之日起十五日内，在征求同级公安机关和县级宗教事务部门意见后，作出批准或者不予批准的决定。作出批准决定的，应当在批准之日起五日内报省宗教事务部门备案。
大型宗教活动应当按照批准通知书载明的要求依宗教仪轨进行，并不得违反本条例第五条、第六条的有关规定，主办的宗教团体、寺观教堂应当采取有效措施防止意外事故的发生。大型宗教活动举办地的乡级人民政府和县级以上有关部门应当依据各自职责实施必要的管理和指导，保证大型宗教活动安全、有序进行。
日数余量 · 「自受理之日起十五日内」
-/
def check_4bc68c1b298e_56 := remaining .day 15
theorem rule_4bc68c1b298e_56 (used : Nat) :
    (∃ r : Int, check_4bc68c1b298e_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4bc68c1b298e_56 .day 14, check_4bc68c1b298e_56 .day 15, check_4bc68c1b298e_56 .day 16, check_4bc68c1b298e_56 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第七十一条　宗教团体、宗教院校、宗教活动场所申请接受境外组织和个人捐赠，应当符合下列条件：
（一）捐赠不附带条件；
（二）捐赠用于与提出申请的宗教团体、宗教院校、宗教活动场所宗旨相符的活动。
全部条件 · 「宗教团体、宗教院校、宗教活动场所申请接受境外组织和个人捐赠，应当符合下列条件：」
-/
def check_4bc68c1b298e_71 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_4bc68c1b298e_71 (x1 x2 : Bool) :
    check_4bc68c1b298e_71 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_4bc68c1b298e_71]
example : (check_4bc68c1b298e_71 true true, check_4bc68c1b298e_71 true false, check_4bc68c1b298e_71 false true) =
    (true, false, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第八十九条　为违法宗教活动提供条件的，由宗教事务部门给予警告，有违法所得、非法财物的，没收违法所得和非法财物，情节严重的，并处二万元以上二十万元以下的罚款；有违法房屋、构筑物的，由规划、建设等部门依法处理；有违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_4bc68c1b298e_89 := inBand 2000000 20000000
theorem rule_4bc68c1b298e_89 (fen : Nat) :
    check_4bc68c1b298e_89 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4bc68c1b298e_89 1999999, check_4bc68c1b298e_89 2000000, check_4bc68c1b298e_89 20000000, check_4bc68c1b298e_89 20000001) =
    (false, true, true, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第九十条　大型宗教活动过程中发生危害国家安全、公共安全或者严重破坏社会秩序情况的，由有关部门依照法律、法规进行处置和处罚；主办的宗教团体、寺观教堂负有责任的，由登记管理机关责令其撤换主要负责人，情节严重的，由登记管理机关吊销其登记证书。
擅自举行大型宗教活动的，由宗教事务部门会同有关部门责令停止活动，可以并处十万元以上三十万元以下的罚款；有违法所得、非法财物的，没收违法所得和非法财物。其中，大型宗教活动是宗教团体、宗教活动场所擅自举办的，登记管理机关还可以责令该宗教团体、宗教活动场所撤换直接负责的主管人员。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_4bc68c1b298e_90 := inBand 10000000 30000000
theorem rule_4bc68c1b298e_90 (fen : Nat) :
    check_4bc68c1b298e_90 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_4bc68c1b298e_90 9999999, check_4bc68c1b298e_90 10000000, check_4bc68c1b298e_90 30000000, check_4bc68c1b298e_90 30000001) =
    (false, true, true, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第九十一条　擅自组织公民出境参加宗教方面的培训、会议、朝觐等活动的，或者擅自开展宗教教育培训的，由宗教事务部门会同有关部门责令停止活动，可以并处二万元以上二十万元以下的罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所的，由其审批机关或者其他有关部门责令限期改正并予以警告；有违法所得的，没收违法所得；情节严重的，责令停止招生、吊销办学许可；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_4bc68c1b298e_91 := inBand 2000000 20000000
theorem rule_4bc68c1b298e_91 (fen : Nat) :
    check_4bc68c1b298e_91 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4bc68c1b298e_91 1999999, check_4bc68c1b298e_91 2000000, check_4bc68c1b298e_91 20000000, check_4bc68c1b298e_91 20000001) =
    (false, true, true, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第九十五条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_4bc68c1b298e_95 := reached 20190701
theorem rule_4bc68c1b298e_95 (d : Nat) (h : check_4bc68c1b298e_95 d) (later : Nat) (le : d ≤ later) :
    check_4bc68c1b298e_95 later := reached_later h le
example : ¬ check_4bc68c1b298e_95 20190630 ∧ check_4bc68c1b298e_95 20190701 := by
  unfold check_4bc68c1b298e_95 reached
  decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文
第三十四条　违反本办法规定，有下列行为之一的，由县级以上人民政府人民防空主管部门依法给予警告，责令限期改正，对个人处以一千元以上五千元以下的罚款；对单位处以一万元以上五万元以下的罚款；造成损失的，应当赔偿损失：
(一)侵占人民防空工程的；
(二)擅自拆除、报废人民防空工程和通信警报设施的；
(三)拆除人民防空工程后拒不补建的；
(四)不按国家规定的防护标准和质量标准修建人民防空工程的；
(五)违反国家有关规定，改变人民防空工程主体结构或者采取其他方法危害人民防空工程安全和使用效能的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_02d3bc83e797_34 := inBand 100000 500000
theorem rule_02d3bc83e797_34 (fen : Nat) :
    check_02d3bc83e797_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_02d3bc83e797_34 99999, check_02d3bc83e797_34 100000, check_02d3bc83e797_34 500000, check_02d3bc83e797_34 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文
第三十五条　违反本办法规定，向人民防空工程内排放废水、废气或者倾倒废弃物的，由县级以上人民政府人民防空主管部门依法给予警告，责令限期改正，对个人处以二百元以上一千元以下罚款，对单位处以一万元以上三万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_02d3bc83e797_35 := inBand 20000 100000
theorem rule_02d3bc83e797_35 (fen : Nat) :
    check_02d3bc83e797_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_02d3bc83e797_35 19999, check_02d3bc83e797_35 20000, check_02d3bc83e797_35 100000, check_02d3bc83e797_35 100001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文
第三十六条　违反本办法规定，擅自占用人民防空专用频率，使用与防空警报相同的音响信号的，由县级以上人民政府人民防空主管部门依法给予警告，责令限期改正，对个人处以一千元以上四千元以下的罚款，对单位处以一万元以上四万元以下的罚款。
罚款区间 · 「一千元以上四千元以下的罚款」
-/
def check_02d3bc83e797_36 := inBand 100000 400000
theorem rule_02d3bc83e797_36 (fen : Nat) :
    check_02d3bc83e797_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 300000 :=
  offset_iff 100000 400000 fen (by decide)
example : (check_02d3bc83e797_36 99999, check_02d3bc83e797_36 100000, check_02d3bc83e797_36 400000, check_02d3bc83e797_36 400001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文
第三十八条　人民防空主管部门和其他有关行政主管部门的工作人员，有下列情形之一，尚未构成犯罪的，对主要负责人和直接责任人员依法给予行政处分：
(一)违反规定批准免建防空地下室的；
(二)违反规定批准减少应建的防空地下室面积或者批准减免易地建设费的；
(三)未按规定组织易地修建人民防空工程的；
(四)截留、挪用人民防空经费的；
(五)隐瞒人民防空工程安全隐患的；
(六)无人民防空工程报建核准文件而核发建设工程规划许可证或者施工许可证的；
(七)对违反人民防空法律、法规行为不查处、不追究的；
(八)其他玩忽职守、滥用职权、徇私舞弊或者违法、失职行为。
任一情形 · 「人民防空主管部门和其他有关行政主管部门的工作人员，有下列情形之一，尚未构成犯罪的，对主要负责人和直接责任人员依法给予行政处分：」
-/
def check_02d3bc83e797_38 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_02d3bc83e797_38 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_02d3bc83e797_38 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_02d3bc83e797_38, and_assoc]
example : (check_02d3bc83e797_38 false false false false false false false false, check_02d3bc83e797_38 false false false false false false false true, check_02d3bc83e797_38 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文
第四十三条　本办法自2022年12月1日起施行。
施行日 · 「本办法自2022年12月1日起施行。」
-/
def check_a6347e270ec6_43 := reached 20221201
theorem rule_a6347e270ec6_43 (d : Nat) (h : check_a6347e270ec6_43 d) (later : Nat) (le : d ≤ later) :
    check_a6347e270ec6_43 later := reached_later h le
example : ¬ check_a6347e270ec6_43 20221130 ∧ check_a6347e270ec6_43 20221201 := by
  unfold check_a6347e270ec6_43 reached
  decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文
第四十二条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_261e897a005c_42 := reached 20260901
theorem rule_261e897a005c_42 (d : Nat) (h : check_261e897a005c_42 d) (later : Nat) (le : d ≤ later) :
    check_261e897a005c_42 later := reached_later h le
example : ¬ check_261e897a005c_42 20260831 ∧ check_261e897a005c_42 20260901 := by
  unfold check_261e897a005c_42 reached
  decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第三十条　选民登记和选民资格审查结束后，由选举委员会在选举日的二十日以前，按选区或者选民小组张榜公布选民的姓名、性别、年龄，并发给选民证。
对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应在选举日前作出判决。人民法院的判决为最后决定。
日数余量 · 「五日内」
-/
def check_c41837ddbaee_30 := remaining .day 5
theorem rule_c41837ddbaee_30 (used : Nat) :
    (∃ r : Int, check_c41837ddbaee_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c41837ddbaee_30 .day 4, check_c41837ddbaee_30 .day 5, check_c41837ddbaee_30 .day 6, check_c41837ddbaee_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第三十七条　由选民直接选举人民代表大会代表时，各选区应当按照选举委员会确定的选举日进行选举，并在投票选举结束的三日内公布选举结果。因特殊情况在选举日未能进行选举的，或者因选举无效需要另行选举的，应当在选举日后七日内完成选举工作。
每个选区根据选民的分布情况，本着有利于生产、方便选民参加选举的原则，可以召开选举大会，也可以设立一个或者几个投票站，进行投票选举。
日数余量 · 「七日内」
-/
def check_c41837ddbaee_37 := remaining .day 7
theorem rule_c41837ddbaee_37 (used : Nat) :
    (∃ r : Int, check_c41837ddbaee_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c41837ddbaee_37 .day 6, check_c41837ddbaee_37 .day 7, check_c41837ddbaee_37 .day 8, check_c41837ddbaee_37 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文
第十四条　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议二十日前，由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见，专门委员会或者常务委员会有关工作机构应当在五日内将意见回复报告机关。
人民政府、监察委员会、人民法院或者人民检察院对专项工作报告进行修改后，在常务委员会举行会议十日前送交常务委员会。
常务委员会办事机构应当在常务委员会举行会议七日前，将专项工作报告印发常务委员会组成人员。
临时召集的常务委员会会议不适用前三款时限规定。
日数余量 · 「五日内」
-/
def check_e774851a4655_14 := remaining .day 5
theorem rule_e774851a4655_14 (used : Nat) :
    (∃ r : Int, check_e774851a4655_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e774851a4655_14 .day 4, check_e774851a4655_14 .day 5, check_e774851a4655_14 .day 6, check_e774851a4655_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文
第三十九条　常务委员会组成人员对本章规定的有关报告的审议意见和建议，在常务委员会会议结束后十日内，交由本级人民政府研究处理。人民政府应当在三个月内将研究处理情况由其办事机构送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见后，向常务委员会提出书面报告。常务委员会认为必要时，可以对有关报告作出决议；本级人民政府应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。必要时，常务委员会可以组织开展跟踪监督。
常务委员会听取的本章规定的有关报告及审议意见，人民政府对审议意见研究处理情况或者执行决议情况的报告，向本级人民代表大会代表通报并向社会公布。
日数余量 · 「十日内」
-/
def check_e774851a4655_39 := remaining .day 10
theorem rule_e774851a4655_39 (used : Nat) :
    (∃ r : Int, check_e774851a4655_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e774851a4655_39 .day 9, check_e774851a4655_39 .day 10, check_e774851a4655_39 .day 11, check_e774851a4655_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文
第五十八条　省人民代表大会常务委员会建设本省统一的法规规章规范性文件数据库，完善数据库建设技术标准和规范性文件格式标准，建立健全规范性文件入库管理工作机制。
制定机关应当加强备案审查信息化建设，按照各自职责和信息数据共享、开放、利用的需要，在备案完成之日起十日内，在法规规章规范性文件数据库中对规范性文件文本进行确认，并确保入库文件及时、准确、完整、可用，共同参与法规规章规范性文件数据库的建设和维护。
法规规章规范性文件数据库应当依法向社会公开，免费为社会公众提供查询、下载等服务。
日数余量 · 「十日内」
-/
def check_e774851a4655_58 := remaining .day 10
theorem rule_e774851a4655_58 (used : Nat) :
    (∃ r : Int, check_e774851a4655_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e774851a4655_58 .day 9, check_e774851a4655_58 .day 10, check_e774851a4655_58 .day 11, check_e774851a4655_58 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文
第八十一条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_e774851a4655_81 := reached 20260101
theorem rule_e774851a4655_81 (d : Nat) (h : check_e774851a4655_81 d) (later : Nat) (le : d ≤ later) :
    check_e774851a4655_81 later := reached_later h le
example : ¬ check_e774851a4655_81 20251231 ∧ check_e774851a4655_81 20260101 := by
  unfold check_e774851a4655_81 reached
  decide

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文
第四十九条　本办法自2022年1月1日起施行。
施行日 · 「本办法自2022年1月1日起施行。」
-/
def check_b31370d62281_49 := reached 20220101
theorem rule_b31370d62281_49 (d : Nat) (h : check_b31370d62281_49 d) (later : Nat) (le : d ≤ later) :
    check_b31370d62281_49 later := reached_later h le
example : ¬ check_b31370d62281_49 20211231 ∧ check_b31370d62281_49 20220101 := by
  unfold check_b31370d62281_49 reached
  decide

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文
第二十四条　本办法自2026年5月1日起施行。
施行日 · 「本办法自2026年5月1日起施行。」
-/
def check_2a0cb65e55dd_24 := reached 20260501
theorem rule_2a0cb65e55dd_24 (d : Nat) (h : check_2a0cb65e55dd_24 d) (later : Nat) (le : d ≤ later) :
    check_2a0cb65e55dd_24 later := reached_later h le
example : ¬ check_2a0cb65e55dd_24 20260430 ∧ check_2a0cb65e55dd_24 20260501 := by
  unfold check_2a0cb65e55dd_24 reached
  decide

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文
第四十四条　本办法自2022年12月1日起施行。
施行日 · 「本办法自2022年12月1日起施行。」
-/
def check_78619d819541_44 := reached 20221201
theorem rule_78619d819541_44 (d : Nat) (h : check_78619d819541_44 d) (later : Nat) (le : d ≤ later) :
    check_78619d819541_44 later := reached_later h le
example : ¬ check_78619d819541_44 20221130 ∧ check_78619d819541_44 20221201 := by
  unfold check_78619d819541_44 reached
  decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文
第二十四条　学校、幼儿园及其教职员工不得有下列行为：
（一）对未成年人实施体罚、变相体罚或者其他侮辱人格尊严的行为；
（二）因家庭、身体、心理、学习能力等情况歧视未成年人；
（三）安排未成年人参加商业性活动；
（四）向未成年人及其父母或者其他监护人推销或者要求其购买指定的商品和服务；
（五）与校外培训机构合作为未成年人提供有偿课程辅导；
（六）强迫或者变相强迫未成年人捐款捐物；
（七）法律、行政法规禁止的其他侵害未成年人权益的行为。
禁止行为 · 「学校、幼儿园及其教职员工不得有下列行为：」
-/
def check_48f5db816f89_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_48f5db816f89_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_48f5db816f89_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_48f5db816f89_24, and_assoc]
example : (check_48f5db816f89_24 false false false false false false false, check_48f5db816f89_24 false false false false false false true, check_48f5db816f89_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文
第八十三条　本办法自2022年1月1日起施行。
施行日 · 「本办法自2022年1月1日起施行。」
-/
def check_48f5db816f89_83 := reached 20220101
theorem rule_48f5db816f89_83 (d : Nat) (h : check_48f5db816f89_83 d) (later : Nat) (le : d ≤ later) :
    check_48f5db816f89_83 later := reached_later h le
example : ¬ check_48f5db816f89_83 20211231 ∧ check_48f5db816f89_83 20220101 := by
  unfold check_48f5db816f89_83 reached
  decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第十八条　村民委员会成员的任期和离任经济责任审计，由县（市、区）人民政府农业农村部门、财政部门或者乡镇人民政府负责组织。
村民委员会成员因辞职、罢免、职务终止等原因进行经济责任审计的，审计结果应当在辞职、罢免、职务终止正式生效前公布；因任期届满进行离任经济责任审计的，审计结果应当在下一届村民选举委员会推选产生三日前公布。村民对审计结果有异议的，可以通过村务监督委员会要求审计单位作出解释说明。
村民小组组长被提出罢免或者辞职的，由村民委员会决定是否对其经济责任进行审计，需要审计的，应当自受理之日起三十日内组织审计，并公布审计结果。
日数余量 · 「自受理之日起三十日内」
-/
def check_1363eea8ec3d_18 := remaining .day 30
theorem rule_1363eea8ec3d_18 (used : Nat) :
    (∃ r : Int, check_1363eea8ec3d_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1363eea8ec3d_18 .day 29, check_1363eea8ec3d_18 .day 30, check_1363eea8ec3d_18 .day 31, check_1363eea8ec3d_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第二十五条　本办法自2026年5月1日起施行。
施行日 · 「本办法自2026年5月1日起施行。」
-/
def check_1363eea8ec3d_25 := reached 20260501
theorem rule_1363eea8ec3d_25 (d : Nat) (h : check_1363eea8ec3d_25 d) (later : Nat) (le : d ≤ later) :
    check_1363eea8ec3d_25 later := reached_later h le
example : ¬ check_1363eea8ec3d_25 20260430 ∧ check_1363eea8ec3d_25 20260501 := by
  unfold check_1363eea8ec3d_25 reached
  decide

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文
第四十九条　有下列情形之一的，不得核发采伐许可证：
（一）采伐封山育林期、封山育林区内的林木；
（二）上年度采伐后未按照规定完成更新造林任务；
（三）上年度发生重大滥伐案件、森林火灾或者林业有害生物灾害，未采取预防和改进措施；
（四）法律法规和国务院林业主管部门规定的禁止采伐的其他情形。
任一情形 · 「有下列情形之一的，不得核发采伐许可证：」
-/
def check_f705b04fed9c_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f705b04fed9c_49 (x1 x2 x3 x4 : Bool) :
    check_f705b04fed9c_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f705b04fed9c_49, and_assoc]
example : (check_f705b04fed9c_49 false false false false, check_f705b04fed9c_49 false false false true, check_f705b04fed9c_49 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文
第五十六条　设立国家级森林公园，按照国家有关规定申报。
设立省级森林公园，由申请人提出申请，经省林业主管部门审批，并应当具备下列条件：
（一）森林、林木、林地权属清楚，林地界线明确；
（二）面积一百公顷以上，森林覆盖率百分之五十以上；
（三）森林风景资源质量等级达到国家标准三级以上，森林公园质量等级评定分值在四十分以上；
（四）有相应的管理机构和技术、管理人员。
全部条件 · 「设立省级森林公园，由申请人提出申请，经省林业主管部门审批，并应当具备下列条件：」
-/
def check_f705b04fed9c_56 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_f705b04fed9c_56 (x1 x2 x3 x4 : Bool) :
    check_f705b04fed9c_56 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_f705b04fed9c_56, and_assoc]
example : (check_f705b04fed9c_56 true true true true, check_f705b04fed9c_56 true true true false, check_f705b04fed9c_56 false true true true) =
    (true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文
第六十七条　本办法自2021年5月1日起施行。
施行日 · 「本办法自2021年5月1日起施行。」
-/
def check_f705b04fed9c_67 := reached 20210501
theorem rule_f705b04fed9c_67 (d : Nat) (h : check_f705b04fed9c_67 d) (later : Nat) (le : d ≤ later) :
    check_f705b04fed9c_67 later := reached_later h le
example : ¬ check_f705b04fed9c_67 20210430 ∧ check_f705b04fed9c_67 20210501 := by
  unfold check_f705b04fed9c_67 reached
  decide

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文
第二十二条　当事人对医疗保健机构出具的婚前医学检查、遗传病诊断、产前诊断的结果有异议的，可以在接到医学诊断证明之日起15日内，向所在地母婴保健医学技术鉴定委员会提交书面技术鉴定申请。母婴保健技术鉴定委员会从接到鉴定申请之日起，一般应在30日内作出医学技术鉴定结论。当事人对鉴定结论有异议的，可以在接到鉴定结论书之日起15日内向上一级母婴保健医学技术鉴定委员会申请复鉴。
省级母婴保健医学技术鉴定委员会的鉴定为最终鉴定。
日数余量 · 「30日内」
-/
def check_27584b7c4922_22 := remaining .day 30
theorem rule_27584b7c4922_22 (used : Nat) :
    (∃ r : Int, check_27584b7c4922_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27584b7c4922_22 .day 29, check_27584b7c4922_22 .day 30, check_27584b7c4922_22 .day 31, check_27584b7c4922_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文
第二十四条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_81029a0064d7_24 := reached 20260101
theorem rule_81029a0064d7_24 (d : Nat) (h : check_81029a0064d7_24 d) (later : Nat) (le : d ≤ later) :
    check_81029a0064d7_24 later := reached_later h le
example : ¬ check_81029a0064d7_24 20251231 ∧ check_81029a0064d7_24 20260101 := by
  unfold check_81029a0064d7_24 reached
  decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文
第五十二条　取用水单位和个人不得有下列行为：
（一）超越水表设旁通管或者以其他方式窃水；
（二）未及时修复用水设施，造成水漏失；
（三）其他造成水资源浪费的行为。
禁止行为 · 「取用水单位和个人不得有下列行为：」
-/
def check_0c3c655e3f95_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0c3c655e3f95_52 (x1 x2 x3 : Bool) :
    check_0c3c655e3f95_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0c3c655e3f95_52, and_assoc]
example : (check_0c3c655e3f95_52 false false false, check_0c3c655e3f95_52 false false true, check_0c3c655e3f95_52 true false false) =
    (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文
第五十四条　违反本办法规定，有下列行为之一，构成犯罪的，依法追究刑事责任；尚不够刑事处罚，且《中华人民共和国防洪法》未作规定的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任：
（一）在依法划定的水工程保护范围内，从事影响水工程运行和危害水工程安全的爆破、打井、采石、取土活动的；
（二）侵占、毁坏水工程及堤防、护岸等有关设施，毁坏防汛、水文监测、水文地质监测设施的。
违反本办法规定，在依法划定的水工程保护范围内，从事影响水工程运行和危害水工程安全的采砂、淘金、建房、建窑、建坟等活动的，依照有关法律、法规的规定予以处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0c3c655e3f95_54 := inBand 1000000 5000000
theorem rule_0c3c655e3f95_54 (fen : Nat) :
    check_0c3c655e3f95_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0c3c655e3f95_54 999999, check_0c3c655e3f95_54 1000000, check_0c3c655e3f95_54 5000000, check_0c3c655e3f95_54 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文
第五十五条　违反本办法规定，在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪活动的，由县级以上人民政府水行政主管部门依据职权，责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
在黄河流域有前款违法行为的，依照《中华人民共和国黄河保护法》的处罚规定执行。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0c3c655e3f95_55 := inBand 1000000 10000000
theorem rule_0c3c655e3f95_55 (fen : Nat) :
    check_0c3c655e3f95_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0c3c655e3f95_55 999999, check_0c3c655e3f95_55 1000000, check_0c3c655e3f95_55 10000000, check_0c3c655e3f95_55 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文
第五十六条　违反本办法规定，在江河、湖泊、水库、渠道内弃置、堆放阻碍行洪的物体和种植阻碍行洪的林木及高秆作物的，由县级以上人民政府水行政主管部门依据职权，责令停止违法行为，限期清除障碍或者采取其他补救措施，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0c3c655e3f95_56 := inBand 1000000 5000000
theorem rule_0c3c655e3f95_56 (fen : Nat) :
    check_0c3c655e3f95_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0c3c655e3f95_56 999999, check_0c3c655e3f95_56 1000000, check_0c3c655e3f95_56 5000000, check_0c3c655e3f95_56 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文
第五十七条　违反本办法规定，未经批准擅自取水的、未依照批准的取水许可规定条件取水的，由县级以上人民政府水行政主管部门依据职权，责令停止违法行为，限期采取补救措施，处二万元以上二十万元以下的罚款；其中，在地下水禁止开采区、限制开采区范围内擅自取用地下水的，处五万元以上五十万元以下的罚款；情节严重的，依法吊销其取水许可证。
在黄河流域有前款违法行为的，依照《中华人民共和国黄河保护法》的处罚规定执行。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0c3c655e3f95_57 := inBand 2000000 20000000
theorem rule_0c3c655e3f95_57 (fen : Nat) :
    check_0c3c655e3f95_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0c3c655e3f95_57 1999999, check_0c3c655e3f95_57 2000000, check_0c3c655e3f95_57 20000000, check_0c3c655e3f95_57 20000001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文
第十三条　在本省行政区域内养殖水生外来物种、杂交种等物种的，应当具备下列条件：
（一）具备与养殖外来物种、杂交种等物种相适应的人员、技术、隔离养殖场所和必要设施设备；
（二）具有安全可靠的防止逃逸、扩散、外泄管理措施；
（三）具有相应的紧急事件处置方案。
全部条件 · 「在本省行政区域内养殖水生外来物种、杂交种等物种的，应当具备下列条件：」
-/
def check_390c586843c6_13 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_390c586843c6_13 (x1 x2 x3 : Bool) :
    check_390c586843c6_13 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_390c586843c6_13, and_assoc]
example : (check_390c586843c6_13 true true true, check_390c586843c6_13 true true false, check_390c586843c6_13 false true true) =
    (true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文
第二十五条　本办法自2026年11月1日起施行。
施行日 · 「本办法自2026年11月1日起施行。」
-/
def check_32cd9c7b7453_25 := reached 20261101
theorem rule_32cd9c7b7453_25 (d : Nat) (h : check_32cd9c7b7453_25 d) (later : Nat) (le : d ≤ later) :
    check_32cd9c7b7453_25 later := reached_later h le
example : ¬ check_32cd9c7b7453_25 20261031 ∧ check_32cd9c7b7453_25 20261101 := by
  unfold check_32cd9c7b7453_25 reached
  decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文
第四十六条　本办法自2021年11月1日起施行。
施行日 · 「本办法自2021年11月1日起施行。」
-/
def check_1f2c3ed51a00_46 := reached 20211101
theorem rule_1f2c3ed51a00_46 (d : Nat) (h : check_1f2c3ed51a00_46 d) (later : Nat) (le : d ≤ later) :
    check_1f2c3ed51a00_46 later := reached_later h le
example : ¬ check_1f2c3ed51a00_46 20211031 ∧ check_1f2c3ed51a00_46 20211101 := by
  unfold check_1f2c3ed51a00_46 reached
  decide

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文
第十条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_2076942d25df_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2076942d25df_10 (x1 x2 x3 x4 : Bool) :
    check_2076942d25df_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2076942d25df_10, and_assoc]
example : (check_2076942d25df_10 false false false false, check_2076942d25df_10 false false false true, check_2076942d25df_10 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文
第十六条　游行队伍在行进中前方路段遇有下列情形之一时，人民警察现场负责人有权改变游行队伍的行进路线：
（一）发生重大交通事故或其他原因致使交通堵塞的；
（二）发生自然灾害事故的；
（三）发生其他治安灾害事故的；
（四）发生重大治安、刑事案件的；
（五）遇有其他不可预料情况的。
任一情形 · 「游行队伍在行进中前方路段遇有下列情形之一时，人民警察现场负责人有权改变游行队伍的行进路线：」
-/
def check_2076942d25df_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2076942d25df_16 (x1 x2 x3 x4 x5 : Bool) :
    check_2076942d25df_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2076942d25df_16, and_assoc]
example : (check_2076942d25df_16 false false false false false, check_2076942d25df_16 false false false false true, check_2076942d25df_16 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文
第二十五条　职业中介机构不得有下列行为：
（一）提供虚假就业信息；
（二）发布包含歧视性内容的就业信息；
（三）伪造、涂改、转让职业中介许可证；
（四）为无合法证照的用人单位提供职业中介服务；
（五）介绍未满十六周岁的未成年人就业；
（六）为无合法身份证件的劳动者提供职业中介服务；
（七）介绍劳动者从事法律、法规禁止从事的职业；
（八）扣押劳动者的居民身份证和其他证件，或者向劳动者收取押金；
（九）以暴力、胁迫、欺诈等方式进行职业中介活动；
（十）超出核准的业务范围经营；
（十一）其他违反法律、法规规定的行为。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_dfe0c77d9a1e_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_dfe0c77d9a1e_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_dfe0c77d9a1e_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_dfe0c77d9a1e_25, and_assoc]
example : (check_dfe0c77d9a1e_25 false false false false false false false false false false false, check_dfe0c77d9a1e_25 false false false false false false false false false false true, check_dfe0c77d9a1e_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文
第五十五条　违反本条例规定，职业中介机构提供虚假就业信息，为无合法证照的用人单位提供职业中介服务，伪造、涂改、转让职业中介许可证的，由人力资源和社会保障部门或者其他主管部门责令改正；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，吊销职业中介许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_dfe0c77d9a1e_55 := inBand 1000000 5000000
theorem rule_dfe0c77d9a1e_55 (fen : Nat) :
    check_dfe0c77d9a1e_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dfe0c77d9a1e_55 999999, check_dfe0c77d9a1e_55 1000000, check_dfe0c77d9a1e_55 5000000, check_dfe0c77d9a1e_55 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文
第五十八条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_dfe0c77d9a1e_58 := reached 20211001
theorem rule_dfe0c77d9a1e_58 (d : Nat) (h : check_dfe0c77d9a1e_58 d) (later : Nat) (le : d ≤ later) :
    check_dfe0c77d9a1e_58 later := reached_later h le
example : ¬ check_dfe0c77d9a1e_58 20210930 ∧ check_dfe0c77d9a1e_58 20211001 := by
  unfold check_dfe0c77d9a1e_58 reached
  decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第十九条　经登记的选民名单应当在选举日的二十日前公布；采取每户派代表或者居民代表选举方式的，应当同时公布户的代表或者新一届居民代表名单。
对名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉，居民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
选民名单、户的代表或者居民代表名单出现变动的，居民选举委员会应当及时公布。
日数余量 · 「自名单公布之日起五日内」
-/
def check_844369fb9bf6_19 := remaining .day 5
theorem rule_844369fb9bf6_19 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_844369fb9bf6_19 .day 4, check_844369fb9bf6_19 .day 5, check_844369fb9bf6_19 .day 6, check_844369fb9bf6_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第二十一条　居民选举委员会应当在选举日的五日前按照姓名笔画顺序公布候选人名单，并报街道换届选举指导机构备案。
候选人不愿意接受提名的，应当自名单公布之日起二日内向居民选举委员会书面提出，居民选举委员会应当及时确认并公告。
候选人缺额时，应当按照提名得票多少的顺序依次递补并经过资格审查后公告；递补名额不足的，应当就不足名额另行提名并公告。
候选人一经确定，非经法定程序，任何组织或者个人不得擅自调整或者变更。
日数余量 · 「自名单公布之日起二日内」
-/
def check_844369fb9bf6_21 := remaining .day 2
theorem rule_844369fb9bf6_21 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_844369fb9bf6_21 .day 1, check_844369fb9bf6_21 .day 2, check_844369fb9bf6_21 .day 3, check_844369fb9bf6_21 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第二十九条　居民委员会成员候选人或者其他选民，获得参加投票的人员过半数的选票，始得当选。
获得过半数选票的候选人人数超过应选名额时，当选人按照得票多少的顺序确定，其中应当有妇女成员；获得过半数选票的人员中没有妇女的，应当从得票多的妇女中确定一个名额另行选举。
得票数相等不能确定当选人的，应当当场对得票数相等的人员再次投票，以得票多的当选。
当选人数不足应选名额的，应当在十日内就不足的名额另行选举。
日数余量 · 「十日内」
-/
def check_844369fb9bf6_29 := remaining .day 10
theorem rule_844369fb9bf6_29 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_844369fb9bf6_29 .day 9, check_844369fb9bf6_29 .day 10, check_844369fb9bf6_29 .day 11, check_844369fb9bf6_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第三十三条　居民对选举程序或者选举结果有异议的，应当在选举结果公布后六十日内向街道办事处、县（市、区）人民政府及其有关主管部门或者县（市、区）基层群众自治指导监督部门提出书面意见。受理的部门和单位应当自受理之日起三十日内依法认定并作出书面答复。
日数余量 · 「六十日内」
-/
def check_844369fb9bf6_33 := remaining .day 60
theorem rule_844369fb9bf6_33 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_844369fb9bf6_33 .day 59, check_844369fb9bf6_33 .day 60, check_844369fb9bf6_33 .day 61, check_844369fb9bf6_33 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第三十四条　有下列情形之一的，选举无效：
（一）居民选举委员会未按照法定程序产生的；
（二）候选人的产生不符合法律、法规规定的；
（三）参加投票的选民人数未达到法定人数的；
（四）违反法定差额选举原则的；
（五）收回选票多于发出选票的；
（六）没有公开唱票、计票的；
（七）没有当场公布选举结果的；
（八）其他违反法律、法规有关选举程序规定的。
任一情形 · 「有下列情形之一的，选举无效：」
-/
def check_844369fb9bf6_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_844369fb9bf6_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_844369fb9bf6_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_844369fb9bf6_34, and_assoc]
example : (check_844369fb9bf6_34 false false false false false false false false, check_844369fb9bf6_34 false false false false false false false true, check_844369fb9bf6_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第三十五条　因居民选举委员会未按照法定程序产生而造成选举无效的，街道换届选举指导机构应当指导重新选举。因其他原因认定选举无效的，由居民选举委员会组织重新选举，时间由居民代表会议确定。
重新选举应当在三十日内进行。
日数余量 · 「三十日内」
-/
def check_844369fb9bf6_35 := remaining .day 30
theorem rule_844369fb9bf6_35 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_844369fb9bf6_35 .day 29, check_844369fb9bf6_35 .day 30, check_844369fb9bf6_35 .day 31, check_844369fb9bf6_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第三十六条　新一届居民委员会产生后，上一届居民委员会应当在十日内将印章、办公场所、集体资产、财务账册、工作档案以及其他相关资料和资产一并移交给新一届居民委员会。
工作移交由居民选举委员会主持，街道办事处应当派员监督。
日数余量 · 「十日内」
-/
def check_844369fb9bf6_36 := remaining .day 10
theorem rule_844369fb9bf6_36 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_844369fb9bf6_36 .day 9, check_844369fb9bf6_36 .day 10, check_844369fb9bf6_36 .day 11, check_844369fb9bf6_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第三十八条　居民委员会成员有下列情形之一的，街道办事处可以提出罢免建议：
（一）违反法律、法规或者政策，不适合继续担任居民委员会成员的；
（二）失职、渎职造成重大损失或者严重后果的；
（三）未经居民委员会同意，连续三十日以上无正当理由不参加居民委员会工作的。
任一情形 · 「居民委员会成员有下列情形之一的，街道办事处可以提出罢免建议：」
-/
def check_844369fb9bf6_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_844369fb9bf6_38 (x1 x2 x3 : Bool) :
    check_844369fb9bf6_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_844369fb9bf6_38, and_assoc]
example : (check_844369fb9bf6_38 false false false, check_844369fb9bf6_38 false false true, check_844369fb9bf6_38 true false false) =
    (false, true, true) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第三十九条　居民委员会应当在接到罢免要求或者罢免建议之日起三十日内，按照居民委员会产生时的选举方式组织投票。
居民委员会组织投票时，提出罢免要求的居民或者户的代表、居民代表，以及提出罢免建议的街道办事处，应当推选代表或者指派人员到会作出说明并回答有关询问，被提出罢免的居民委员会成员有权出席会议并提出申辩意见。
罢免居民委员会成员，应当有选民或者户的代表过半数或者超过三分之二的居民代表投票，并须经投票人员的过半数通过。罢免结果应当予以公告。罢免未获通过的，一年内不得以同一理由再次提出罢免要求或者罢免建议。
罢免居民委员会主任或者全体居民委员会成员时，应当由重新推选产生的居民选举委员会主持，街道办事处派员参加。
日数余量 · 「三十日内」
-/
def check_844369fb9bf6_39 := remaining .day 30
theorem rule_844369fb9bf6_39 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_844369fb9bf6_39 .day 29, check_844369fb9bf6_39 .day 30, check_844369fb9bf6_39 .day 31, check_844369fb9bf6_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第四十条　居民委员会成员有下列情形之一的，其职务自行终止：
（一）被判处刑罚的；
（二）居民会议或者居民代表会议民主评议连续两次不称职的；
（三）丧失行为能力的；
（四）死亡或者被宣告失踪的；
（五）法律、法规规定的其他情形。
任一情形 · 「居民委员会成员有下列情形之一的，其职务自行终止：」
-/
def check_844369fb9bf6_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_844369fb9bf6_40 (x1 x2 x3 x4 x5 : Bool) :
    check_844369fb9bf6_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_844369fb9bf6_40, and_assoc]
example : (check_844369fb9bf6_40 false false false false false, check_844369fb9bf6_40 false false false false true, check_844369fb9bf6_40 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第四十二条　居民委员会成员出缺，且本届居民委员会任期尚有一年以上的，可以通过居民会议或者居民代表会议补选。
居民委员会成员不足五人时，应当在三十日内进行补选；已足五人但仍缺额的，是否补选，由居民委员会提出意见，经居民会议或者居民代表会议决定。补选居民委员会个别成员的，由居民委员会主持；补选居民委员会全体成员的，由重新推选产生的居民选举委员会主持。补选程序参照居民委员会选举程序。
补选的居民委员会成员的任期至本届居民委员会任期届满时止。
日数余量 · 「三十日内」
-/
def check_844369fb9bf6_42 := remaining .day 30
theorem rule_844369fb9bf6_42 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_844369fb9bf6_42 .day 29, check_844369fb9bf6_42 .day 30, check_844369fb9bf6_42 .day 31, check_844369fb9bf6_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第四十三条　罢免、补选居民委员会成员或者居民委员会成员职务自行终止、辞职，居民委员会应当及时向全体居民公告，并在五日内报街道办事处，由街道办事处向县（市、区）基层群众自治指导监督部门备案。
日数余量 · 「五日内」
-/
def check_844369fb9bf6_43 := remaining .day 5
theorem rule_844369fb9bf6_43 (used : Nat) :
    (∃ r : Int, check_844369fb9bf6_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_844369fb9bf6_43 .day 4, check_844369fb9bf6_43 .day 5, check_844369fb9bf6_43 .day 6, check_844369fb9bf6_43 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第四十四条　违反本办法规定，有下列行为之一的，由县（市、区）人民政府或者街道办事处责令改正：
（一）未经法定程序，调整、变更居民委员会成员候选人的；
（二）未经依法选举，指定、委派或者撤换居民委员会成员的；
（三）未经法定程序，罢免居民委员会成员的；
（四）无正当理由不组织或者拖延居民委员会选举的；
（五）以不正当手段妨碍居民委员会成员履行职责的。
任一情形 · 「违反本办法规定，有下列行为之一的，由县（市、区）人民政府或者街道办事处责令改正：」
-/
def check_844369fb9bf6_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_844369fb9bf6_44 (x1 x2 x3 x4 x5 : Bool) :
    check_844369fb9bf6_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_844369fb9bf6_44, and_assoc]
example : (check_844369fb9bf6_44 false false false false false, check_844369fb9bf6_44 false false false false true, check_844369fb9bf6_44 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第四十九条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_844369fb9bf6_49 := reached 20260101
theorem rule_844369fb9bf6_49 (d : Nat) (h : check_844369fb9bf6_49 d) (later : Nat) (le : d ≤ later) :
    check_844369fb9bf6_49 later := reached_later h le
example : ¬ check_844369fb9bf6_49 20251231 ∧ check_844369fb9bf6_49 20260101 := by
  unfold check_844369fb9bf6_49 reached
  decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文
第二十五条　利用互联网发布、发送广告，不得影响用户正常使用网络。在互联网页面以弹出等形式发布的广告，应当显著标明关闭标志，确保一键关闭。
互联网广告不得有下列行为：
（一）以欺骗方式诱使用户点击广告内容；
（二）未经允许，在用户发送的电子邮件中附加广告或者广告链接；
（三）提供或者利用应用程序、硬件等，对他人正当经营的广告采取拦截、过滤、覆盖、快进等限制措施；
（四）利用网络通路、网络设备、应用程序等，破坏正常广告数据传输，篡改或者遮挡他人正当经营的广告，擅自加载广告；
（五）利用虚假的统计数据、传播效果或者互联网媒介价值，诱导错误报价，谋取不正当利益或者损害他人利益。
禁止行为 · 「互联网广告不得有下列行为：」
-/
def check_78669e779933_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_78669e779933_25 (x1 x2 x3 x4 x5 : Bool) :
    check_78669e779933_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_78669e779933_25, and_assoc]
example : (check_78669e779933_25 false false false false false, check_78669e779933_25 false false false false true, check_78669e779933_25 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文
第三十八条　违反本条例规定，有下列情形之一的，由市场监督管理部门给予警告，责令改正，可以并处三千元以上三万元以下罚款：
（一）药品广告含有医疗机构的名称、地址、联系方式、诊疗项目、诊疗方法以及有关义诊、医疗咨询、开设特约门诊等医疗服务的；
（二）医疗机构的人物专访、专题报道等宣传内容出现医疗机构地址、联系方式等医疗广告内容的，或者在同一媒介的同一时间段、版面发布该医疗机构广告的；
（三）广告参与者未满三年销毁书面合同档案材料的；
（四）网络游戏广告含有诱发未成年人模仿违反社会公德和违法犯罪行为、妨害未成年人身心健康内容的；含有将游戏装备、道具、积分等虚拟财产兑换或者变相兑换成现金、财物内容的。
任一情形 · 「违反本条例规定，有下列情形之一的，由市场监督管理部门给予警告，责令改正，可以并处三千元以上三万元以下罚款：」
-/
def check_78669e779933_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_78669e779933_38 (x1 x2 x3 x4 : Bool) :
    check_78669e779933_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_78669e779933_38, and_assoc]
example : (check_78669e779933_38 false false false false, check_78669e779933_38 false false false true, check_78669e779933_38 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文
第十五条　有下列情形之一的广播电视节目，广播电台、电视台不得播放：
（一）含有国家法律法规禁止内容的；
（二）未取得广播电视节目制作经营许可的单位制作的；
（三）侵犯著作权的；
（四）未取得制作许可和发行许可的电视剧、动画片。
任一情形 · 「有下列情形之一的广播电视节目，广播电台、电视台不得播放：」
-/
def check_f2d1f22e0c42_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f2d1f22e0c42_15 (x1 x2 x3 x4 : Bool) :
    check_f2d1f22e0c42_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f2d1f22e0c42_15, and_assoc]
example : (check_f2d1f22e0c42_15 false false false false, check_f2d1f22e0c42_15 false false false true, check_f2d1f22e0c42_15 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上广播电视行政部门给予警告，责令改正，没收非法所得，可以并处5000元以上2万元以下罚款，情节严重的，由原批准机关吊销其许可证：
（一）擅自增加节目套数或者变更名称、呼号、频率、频道、技术参数和地址的；
（二）出租、转让频道、频率或者播出时段的；
（三）未按照许可证载明的标识、传播方式、传播载体、传播范围和节目类别从事利用互联网等信息网络传播广播电视节目业务的；
（四）未经批准擅自开办视频点播业务的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上广播电视行政部门给予警告，责令改正，没收非法所得，可以并处5000元以上2万元以下罚款，情节严重的，由原批准机关吊销其许可证：」
-/
def check_f2d1f22e0c42_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f2d1f22e0c42_33 (x1 x2 x3 x4 : Bool) :
    check_f2d1f22e0c42_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f2d1f22e0c42_33, and_assoc]
example : (check_f2d1f22e0c42_33 false false false false, check_f2d1f22e0c42_33 false false false true, check_f2d1f22e0c42_33 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文
第三十四条　违反本条例规定，有下列行为之一的，由县级以上广播电视行政部门给予警告，责令改正，没收非法所得，可以并处5000元以上2万元以下罚款，对其单位负责人和直接责任人由上级主管部门给予行政处分：
（一）播放含有国家法律法规禁止内容节目的；
（二）播放未取得广播电视节目制作经营许可的单位制作的节目的；
（三）播放未取得制作许可和发行许可的电视剧、动画片的；
（四）超过规定的时间和比例播放商业广告的；
（五）在车站、码头、广场、街道、楼宇等公共场所和公共交通工具内进行电视播放未向县级以上广播电视行政部门备案的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上广播电视行政部门给予警告，责令改正，没收非法所得，可以并处5000元以上2万元以下罚款，对其单位负责人和直接责任人由上级主管部门给予行政处分：」
-/
def check_f2d1f22e0c42_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f2d1f22e0c42_34 (x1 x2 x3 x4 x5 : Bool) :
    check_f2d1f22e0c42_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f2d1f22e0c42_34, and_assoc]
example : (check_f2d1f22e0c42_34 false false false false false, check_f2d1f22e0c42_34 false false false false true, check_f2d1f22e0c42_34 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第十四条　有下列情形之一的，属于违法发包：
（一）建设单位将工程发包给个人的；
（二）建设单位将工程发包给不具有相应资质的单位的；
（三）依法应当招标未招标或者未按照法定招标程序发包的；
（四）建设单位设置不合理的招标投标条件，限制、排斥潜在投标人或者投标人的；
（五）建设单位将一个单位工程的施工分解成若干部分发包给不同的施工总承包或者专业承包单位的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，属于违法发包：」
-/
def check_29f5b95a65f5_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_29f5b95a65f5_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_29f5b95a65f5_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_29f5b95a65f5_14, and_assoc]
example : (check_29f5b95a65f5_14 false false false false false false, check_29f5b95a65f5_14 false false false false false true, check_29f5b95a65f5_14 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第十五条　发包单位不得有下列行为：
（一）违反工程建设程序；
（二）对勘察、设计、施工、工程监理等单位提出不符合安全生产法律、法规和工程建设强制性标准要求；
（三）迫使承包单位以低于成本的价格竞标；
（四）任意压缩合理工期；
（五）要求承包单位购入其指定的建筑材料、构配件和设备或者指定生产厂、供应商；
（六）要求承包单位将建筑工程转包或者违法分包给指定单位；
（七）自行或者授意工程造价咨询企业提高或者降低计价标准编制造价成果文件；
（八）法律、法规规定的其他行为。
禁止行为 · 「发包单位不得有下列行为：」
-/
def check_29f5b95a65f5_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_29f5b95a65f5_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_29f5b95a65f5_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_29f5b95a65f5_15, and_assoc]
example : (check_29f5b95a65f5_15 false false false false false false false false, check_29f5b95a65f5_15 false false false false false false false true, check_29f5b95a65f5_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第二十二条　承包单位不得有下列行为：
（一）违反工程建设程序和工程建设强制性标准；
（二）与其他投标人或者发包单位相互串通投标，低于成本价竞标或者以不正当手段排斥其他投标人；
（三）未取得施工许可证擅自施工；
（四）提供虚假证明材料投标承包建筑工程；
（五）不按合同约定支付劳务人员工资；
（六）未办清工程款结算即交付使用；
（七）聘用不具备相应资格人员从事建筑活动；
（八）法律、法规规定的其他行为。
禁止行为 · 「承包单位不得有下列行为：」
-/
def check_29f5b95a65f5_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_29f5b95a65f5_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_29f5b95a65f5_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_29f5b95a65f5_22, and_assoc]
example : (check_29f5b95a65f5_22 false false false false false false false false, check_29f5b95a65f5_22 false false false false false false false true, check_29f5b95a65f5_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第二十六条　中介服务企业和从业人员不得有下列行为：
（一）违反工程建设程序和工程建设强制性标准；
（二）无资质或者超越资质等级范围承揽业务；
（三）允许其他单位、个人以本单位名义承揽业务；
（四）同时接受发包单位和承包单位或者两个以上承包单位在同一项目中的招标代理、造价咨询中介服务委托；
（五）用回扣等不正当竞争手段承揽业务；
（六）转让所承揽的业务；
（七）使用非本单位的注册执业人员；
（八）不按规定计取服务费用，扰乱建筑市场；
（九）出具虚假证明；
（十）擅自修改成果文件；
（十一）法律、法规规定的其他行为。
禁止行为 · 「中介服务企业和从业人员不得有下列行为：」
-/
def check_29f5b95a65f5_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_29f5b95a65f5_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_29f5b95a65f5_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_29f5b95a65f5_26, and_assoc]
example : (check_29f5b95a65f5_26 false false false false false false false false false false false, check_29f5b95a65f5_26 false false false false false false false false false false true, check_29f5b95a65f5_26 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第三十四条　发包单位应当在工程竣工验收合格之日起十五日内，到建设行政主管部门办理竣工验收备案。
办理竣工验收备案应当提交下列资料：
（一）工程竣工验收备案表；
（二）工程竣工验收报告及其附属文件；
（三）施工单位签署的工程质量保修书；
（四）法律、法规规定的其他有关资料。
日数余量 · 「十五日内」
-/
def check_29f5b95a65f5_34 := remaining .day 15
theorem rule_29f5b95a65f5_34 (used : Nat) :
    (∃ r : Int, check_29f5b95a65f5_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_29f5b95a65f5_34 .day 14, check_29f5b95a65f5_34 .day 15, check_29f5b95a65f5_34 .day 16, check_29f5b95a65f5_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第四十一条　发包单位违反本条例规定，有下列行为之一的，由建设行政主管部门责令改正，并处以下处罚：
（一）自行或者授意工程造价企业提高或者降低计价标准编制造价成果文件的，处以五万元以上十万元以下罚款；
（二）未将竣工结算文件报当地工程造价管理机构备案的，处以一万元以上三万元以下罚款。
任一情形 · 「发包单位违反本条例规定，有下列行为之一的，由建设行政主管部门责令改正，并处以下处罚：」
-/
def check_29f5b95a65f5_41 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_29f5b95a65f5_41 (x1 x2 : Bool) :
    check_29f5b95a65f5_41 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_29f5b95a65f5_41]
example : (check_29f5b95a65f5_41 false false, check_29f5b95a65f5_41 false true, check_29f5b95a65f5_41 true false) =
    (false, true, true) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第四十二条　承包单位违反本条例规定，未在施工现场成立以项目经理为核心的项目管理机构，配备投标文件中承诺的项目、技术、安全负责人的，由建设行政主管部门责令改正，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_29f5b95a65f5_42 := inBand 5000000 10000000
theorem rule_29f5b95a65f5_42 (fen : Nat) :
    check_29f5b95a65f5_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_29f5b95a65f5_42 4999999, check_29f5b95a65f5_42 5000000, check_29f5b95a65f5_42 10000000, check_29f5b95a65f5_42 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第四十三条　用人单位违反本条例规定，未对从事建筑活动岗位工作的劳务作业人员进行岗前技术和安全生产培训，或者人员考核不合格上岗的，由建设行政主管部门责令改正，并可处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_29f5b95a65f5_43 := inBand 3000000 5000000
theorem rule_29f5b95a65f5_43 (fen : Nat) :
    check_29f5b95a65f5_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_29f5b95a65f5_43 2999999, check_29f5b95a65f5_43 3000000, check_29f5b95a65f5_43 5000000, check_29f5b95a65f5_43 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第四十六条　本条例自2020年8 月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_29f5b95a65f5_46 := reached 20200801
theorem rule_29f5b95a65f5_46 (d : Nat) (h : check_29f5b95a65f5_46 d) (later : Nat) (le : d ≤ later) :
    check_29f5b95a65f5_46 later := reached_later h le
example : ¬ check_29f5b95a65f5_46 20200731 ∧ check_29f5b95a65f5_46 20200801 := by
  unfold check_29f5b95a65f5_46 reached
  decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第六条　建设工程勘察、设计单位合并、分立、终止的，应当按照有关规定到原发证机关注销、申领资质证书。
建设工程勘察、设计单位在资质证书有效期内变更名称、地址、注册资本、法定代表人等，应当在市场监督管理部门办理变更手续后三十日内，按照相关规定办理资质证书变更手续。
日数余量 · 「三十日内」
-/
def check_87475d177329_6 := remaining .day 30
theorem rule_87475d177329_6 (used : Nat) :
    (∃ r : Int, check_87475d177329_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_87475d177329_6 .day 29, check_87475d177329_6 .day 30, check_87475d177329_6 .day 31, check_87475d177329_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第八条　建设工程勘察、设计单位不得有下列行为：
（一）超越资质等级许可范围承揽建设工程勘察、设计业务；
（二）以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计业务；
（三）允许其他单位或者个人以本单位的名义承揽建设工程勘察、设计业务；
（四）涂改、倒卖、出租、出借或者以其他形式非法转让资质证书；
（五）法律、法规禁止的其他行为。
禁止行为 · 「建设工程勘察、设计单位不得有下列行为：」
-/
def check_87475d177329_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_87475d177329_8 (x1 x2 x3 x4 x5 : Bool) :
    check_87475d177329_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_87475d177329_8, and_assoc]
example : (check_87475d177329_8 false false false false false, check_87475d177329_8 false false false false true, check_87475d177329_8 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
