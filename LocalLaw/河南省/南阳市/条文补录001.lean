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

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文
第三十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_2c20fe55a4cf_34 := reached 20260101
theorem rule_2c20fe55a4cf_34 (d : Nat) (h : check_2c20fe55a4cf_34 d) (later : Nat) (le : d ≤ later) :
    check_2c20fe55a4cf_34 later := reached_later h le
example : ¬ check_2c20fe55a4cf_34 20251231 ∧ check_2c20fe55a4cf_34 20260101 := by
  unfold check_2c20fe55a4cf_34 reached
  decide

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文
第十二条　中小学校、幼儿园布局规划自批准后三十日内应当在政府网站上向社会公布，公布的内容应当包括规划批准文件、规划文本、图纸和相关说明等。
日数余量 · 「三十日内」
-/
def check_190ef75e96d2_12 := remaining .day 30
theorem rule_190ef75e96d2_12 (used : Nat) :
    (∃ r : Int, check_190ef75e96d2_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_190ef75e96d2_12 .day 29, check_190ef75e96d2_12 .day 30, check_190ef75e96d2_12 .day 31, check_190ef75e96d2_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文
第三十七条　违反本条例第二十四条规定，有下列行为之一的，由市、县（市、区）城市综合执法部门责令停止建设、限期拆除，逾期不拆除的，由本级人民政府责成有关部门强制拆除：
（一）毗邻现有中小学校、幼儿园或者中小学校、幼儿园预留用地新建、改建、扩建建筑物、构筑物和其他设施，影响中小学校、幼儿园规划建设实施的；
（二）擅自在中小学校、幼儿园围墙上倚建建筑物、构筑物及其他设施的。
任一情形 · 「违反本条例第二十四条规定，有下列行为之一的，由市、县（市、区）城市综合执法部门责令停止建设、限期拆除，逾期不拆除的，由本级人民政府责成有关部门强制拆除：」
-/
def check_190ef75e96d2_37 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_190ef75e96d2_37 (x1 x2 : Bool) :
    check_190ef75e96d2_37 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_190ef75e96d2_37]
example : (check_190ef75e96d2_37 false false, check_190ef75e96d2_37 false true, check_190ef75e96d2_37 true false) =
    (false, true, true) := by decide

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文
第四十一条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_190ef75e96d2_41 := reached 20210101
theorem rule_190ef75e96d2_41 (d : Nat) (h : check_190ef75e96d2_41 d) (later : Nat) (le : d ≤ later) :
    check_190ef75e96d2_41 later := reached_later h le
example : ¬ check_190ef75e96d2_41 20201231 ∧ check_190ef75e96d2_41 20210101 := by
  unfold check_190ef75e96d2_41 reached
  decide

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文
第十七条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_e2f170ec8502_17 := reached 20250101
theorem rule_e2f170ec8502_17 (d : Nat) (h : check_e2f170ec8502_17 d) (later : Nat) (le : d ≤ later) :
    check_e2f170ec8502_17 later := reached_later h le
example : ¬ check_e2f170ec8502_17 20241231 ∧ check_e2f170ec8502_17 20250101 := by
  unfold check_e2f170ec8502_17 reached
  decide

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文
第十二条　国家机关、国有企事业单位应当依法主动、及时向市场主体支付账款，大型企业不得利用优势地位拖欠中小微企业账款。
市、县(市）、区人民政府及其有关部门应当加大对国家机关、国有企事业单位拖欠市场主体账款的清理力度，并通过加强预算管理、严格责任追究等措施，建立防范和治理国家机关、国有企事业单位拖欠市场主体账款的长效机制。
市、县(市）、区人民政府及其有关部门从中小企业采购货物、工程、服务的，应当自交付之日起三十日内支付款项；合同另有约定的，付款期限不得超过六十日。合同约定采取履行进度结算、定期结算等结算方式的，付款期限应当自双方确认结算金额之日起算。
日数余量 · 「自交付之日起三十日内」
-/
def check_17ce3eecf48b_12 := remaining .day 30
theorem rule_17ce3eecf48b_12 (used : Nat) :
    (∃ r : Int, check_17ce3eecf48b_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_17ce3eecf48b_12 .day 29, check_17ce3eecf48b_12 .day 30, check_17ce3eecf48b_12 .day 31, check_17ce3eecf48b_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文
第四十七条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_17ce3eecf48b_47 := reached 20221001
theorem rule_17ce3eecf48b_47 (d : Nat) (h : check_17ce3eecf48b_47 d) (later : Nat) (le : d ≤ later) :
    check_17ce3eecf48b_47 later := reached_later h le
example : ¬ check_17ce3eecf48b_47 20220930 ∧ check_17ce3eecf48b_47 20221001 := by
  unfold check_17ce3eecf48b_47 reached
  decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第三十一条　违反本条例第十八条第一项、第二十三条第二款第四项规定的，由公安机关责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_076b07001083_31 := inBand 100000 500000
theorem rule_076b07001083_31 (fen : Nat) :
    check_076b07001083_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_076b07001083_31 99999, check_076b07001083_31 100000, check_076b07001083_31 500000, check_076b07001083_31 500001) =
    (false, true, true, false) := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第三十二条　违反本条例第十八条第四项、第二十六条第五项、第二十七条第三款规定，不按照规定或者擅自收取停车费用的，由公安机关责令改正，没收违法所得，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_076b07001083_32 := inBand 300000 3000000
theorem rule_076b07001083_32 (fen : Nat) :
    check_076b07001083_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_076b07001083_32 299999, check_076b07001083_32 300000, check_076b07001083_32 3000000, check_076b07001083_32 3000001) =
    (false, true, true, false) := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第三十三条　违反本条例第二十六条第三项规定的，由公安机关责令限期改正，处二百元以上二千元以下罚款。
违反本条例第二十六条第四项规定的，由公安机关责令限期改正，处五百元罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_076b07001083_33 := inBand 20000 200000
theorem rule_076b07001083_33 (fen : Nat) :
    check_076b07001083_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_076b07001083_33 19999, check_076b07001083_33 20000, check_076b07001083_33 200000, check_076b07001083_33 200001) =
    (false, true, true, false) := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第三十四条　违反本条例第二十九条第二款规定的，由公安机关责令限期改正；逾期不改正的，公安机关可以将违法停放的互联网租赁非机动车搬离现场，对经营企业处二千元以上一万元以下罚款。
公安机关将违法停放的互联网租赁非机动车搬离现场后，应当书面告知经营企业于六十日内领取其被搬离的互联网租赁非机动车；逾期不领取的，由公安机关依法予以处理。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_076b07001083_34 := inBand 200000 1000000
theorem rule_076b07001083_34 (fen : Nat) :
    check_076b07001083_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_076b07001083_34 199999, check_076b07001083_34 200000, check_076b07001083_34 1000000, check_076b07001083_34 1000001) =
    (false, true, true, false) := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第三十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_076b07001083_37 := reached 20240101
theorem rule_076b07001083_37 (d : Nat) (h : check_076b07001083_37 d) (later : Nat) (le : d ≤ later) :
    check_076b07001083_37 later := reached_later h le
example : ¬ check_076b07001083_37 20231231 ∧ check_076b07001083_37 20240101 := by
  unfold check_076b07001083_37 reached
  decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第二十三条　禁止下列影响市容的行为：
（一）擅自在道路路缘设置接坡、在道路红线内设置门店踏步；
（二）在道路上散发经营性宣传品；
（三）在建筑物、构筑物的外立面、公共楼道、电梯轿厢、道路、护栏、路牌、电线杆、路灯杆、绿篱等设施以及树木上喷涂、刻画、粘贴小广告；
（四）在非禁止游泳的城市水域裸体游泳；
（五）法律、法规规定的其他影响市容的行为。
禁止行为 · 「禁止下列影响市容的行为：」
-/
def check_3e99cd823179_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3e99cd823179_23 (x1 x2 x3 x4 x5 : Bool) :
    check_3e99cd823179_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3e99cd823179_23, and_assoc]
example : (check_3e99cd823179_23 false false false false false, check_3e99cd823179_23 false false false false true, check_3e99cd823179_23 true false false false false) =
    (false, true, true) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第三十四条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺，乱扔瓜果皮核、纸屑、烟蒂、饮料罐、饭盒、口香糖、塑料袋等废弃物；
（二）从建筑物内向外抛掷废弃物；
（三）随意丢弃废电池、荧光灯管、显示屏等有毒有害物品，乱扔废旧家具、家电或者动物尸体等特殊废弃物；
（四）在道路或者公共场所屠宰家禽、家畜；
（五）在道路或者公共场所倾倒、排放、遗撒污水、废水或者其他污物；
（六）在道路或者公共场所抛撒丧葬物品；
（七）法律、法规规定的其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_3e99cd823179_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3e99cd823179_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3e99cd823179_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3e99cd823179_34, and_assoc]
example : (check_3e99cd823179_34 false false false false false false false, check_3e99cd823179_34 false false false false false false true, check_3e99cd823179_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第三十六条　城市市容和环境卫生责任区的责任人违反本条例第十条规定，不履行相应责任的，责令限期改正；逾期未改正的，对单位并处五百元以上二千元以下罚款，对个人并处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3e99cd823179_36 := inBand 50000 200000
theorem rule_3e99cd823179_36 (fen : Nat) :
    check_3e99cd823179_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3e99cd823179_36 49999, check_3e99cd823179_36 50000, check_3e99cd823179_36 200000, check_3e99cd823179_36 200001) =
    (false, true, true, false) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第三十七条　违反本条例第十一条规定的，按照下列规定予以处罚：
（一）违反第一项规定的，责令限期改正；逾期不改正的，对单位并处一千元以上五千元以下罚款，对个人并处二百元以上一千元以下罚款。
（二）违反第二项规定的，责令改正；拒不改正的，并处五十元以上二百元以下罚款。
（三）违反第三项规定的，责令限期拆除；逾期不拆除的，并处二百元以上一千元以下罚款。
（四）违反第五项规定的，责令改正；拒不改正的，并处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3e99cd823179_37 := inBand 100000 500000
theorem rule_3e99cd823179_37 (fen : Nat) :
    check_3e99cd823179_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3e99cd823179_37 99999, check_3e99cd823179_37 100000, check_3e99cd823179_37 500000, check_3e99cd823179_37 500001) =
    (false, true, true, false) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第三十八条　违反本条例第十三条第一款规定，擅自堆放物料的，责令限期改正；逾期未改正的，并处二百元以上一千元以下罚款。擅自搭建建筑物、构筑物或者其他设施的，责令限期改正；逾期未改正的，依法强制拆除，并处一千元以上一万元以下罚款。
违反本条例第十三条第二款规定的，责令限期改正；逾期未改正的，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3e99cd823179_38 := inBand 20000 100000
theorem rule_3e99cd823179_38 (fen : Nat) :
    check_3e99cd823179_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3e99cd823179_38 19999, check_3e99cd823179_38 20000, check_3e99cd823179_38 100000, check_3e99cd823179_38 100001) =
    (false, true, true, false) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第三十九条　违反本条例第十四条第二款规定的，责令改正；拒不改正的，并处一百元以上一千元以下罚款。
违反本条例第十四条第三款规定的，责令立即改正；拒不改正的，并处五百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_3e99cd823179_39 := inBand 10000 100000
theorem rule_3e99cd823179_39 (fen : Nat) :
    check_3e99cd823179_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3e99cd823179_39 9999, check_3e99cd823179_39 10000, check_3e99cd823179_39 100000, check_3e99cd823179_39 100001) =
    (false, true, true, false) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第四十条　违反本条例第十六条第二款规定的，责令限期改正；逾期未改正的，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3e99cd823179_40 := inBand 50000 200000
theorem rule_3e99cd823179_40 (fen : Nat) :
    check_3e99cd823179_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3e99cd823179_40 49999, check_3e99cd823179_40 50000, check_3e99cd823179_40 200000, check_3e99cd823179_40 200001) =
    (false, true, true, false) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第四十二条　违反本条例第二十一条第二款规定的，责令限期改正；逾期未改正的，并处二百元以上二千元以下罚款。
违反本条例第二十一条第三款规定的，责令限期改正；逾期未改正的，依法强制拆除，并处一万元以上十万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3e99cd823179_42 := inBand 20000 200000
theorem rule_3e99cd823179_42 (fen : Nat) :
    check_3e99cd823179_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3e99cd823179_42 19999, check_3e99cd823179_42 20000, check_3e99cd823179_42 200000, check_3e99cd823179_42 200001) =
    (false, true, true, false) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第四十三条　违反本条例第二十三条规定的，按照下列规定予以处罚：
（一）违反第一项规定的，责令限期改正；逾期未改正的，并处二百元以上二千元以下罚款。
（二）违反第二项规定的，责令立即改正；拒不改正的，对经营者并处一千元以上五千元以下罚款。
（三）违反第三项规定的，责令改正，并处每处五十元以上二百元以下罚款，罚款总额最高不得超过五千元。
（四）违反第四项规定的，责令立即改正；拒不改正的，并处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3e99cd823179_43 := inBand 20000 200000
theorem rule_3e99cd823179_43 (fen : Nat) :
    check_3e99cd823179_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3e99cd823179_43 19999, check_3e99cd823179_43 20000, check_3e99cd823179_43 200000, check_3e99cd823179_43 200001) =
    (false, true, true, false) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第四十四条　违反本条例第二十五条规定，擅自关闭、闲置、拆除生活垃圾处理设施的，责令改正，没收违法所得，并处以十万元以上一百万元以下罚款；对生活垃圾处置设施以外的其他环境卫生设施，处以三千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_3e99cd823179_44 := inBand 10000000 100000000
theorem rule_3e99cd823179_44 (fen : Nat) :
    check_3e99cd823179_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_3e99cd823179_44 9999999, check_3e99cd823179_44 10000000, check_3e99cd823179_44 100000000, check_3e99cd823179_44 100000001) =
    (false, true, true, false) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第四十六条　违反本条例第三十四条规定的，按照下列规定予以处罚：
（一）违反第一项、第三项、第四项规定的，责令改正，处一百元以上一千元以下的罚款。
（二）违反第六项规定的，处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_3e99cd823179_46 := inBand 10000 100000
theorem rule_3e99cd823179_46 (fen : Nat) :
    check_3e99cd823179_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3e99cd823179_46 9999, check_3e99cd823179_46 10000, check_3e99cd823179_46 100000, check_3e99cd823179_46 100001) =
    (false, true, true, false) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文
第二十三条　城市管理综合执法部门应当妥善保管查封、扣押的物品，不得使用或者损毁；涉案物品依法应当移送其他部门处理的，应当及时移送。
被查封、扣押的物品易腐烂、变质的，城市管理综合执法部门应当通知当事人在二日内到指定地点接受处理；逾期不接受处理的，可以在登记后拍卖、变卖；无法拍卖、变卖的，可以在留存证据后销毁。
解除查封、扣押后，城市管理综合执法部门应当通知当事人及时认领；当事人逾期不认领或者当事人难以查明的，城市管理综合执法部门应当及时在政务网站、报刊发布认领公告；自公告发布之日起六十日内无人认领的，可以依法采取拍卖、变卖等方式妥善处置，拍卖、变卖所得款项应当依照规定上缴国库。
日数余量 · 「自公告发布之日起六十日内」
-/
def check_510eb21a9bfa_23 := remaining .day 60
theorem rule_510eb21a9bfa_23 (used : Nat) :
    (∃ r : Int, check_510eb21a9bfa_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_510eb21a9bfa_23 .day 59, check_510eb21a9bfa_23 .day 60, check_510eb21a9bfa_23 .day 61, check_510eb21a9bfa_23 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文
第二十七条　住房城乡建设、自然资源和规划、生态环境、交通运输、水行政、市场监管等相关部门应当依法履行监督管理职责，对其审批或者主管事项实施全过程监督管理，发现部门职责范围内违法行为的，应当予以制止，依法下达责令停止违法行为通知书，并通知当事人限期改正或者补办相关手续；需要由城市管理综合执法部门进行行政处罚或者采取相关行政强制措施的，应当在十五日内移送以下材料；情况紧急的，应当在二十四小时内移送：
（一）违法行为实施主体的相关材料；
（二）涉嫌违法行为的初步证据材料和依据的法律、法规、规章条款；
（三）实施监督检查等管理过程中形成与涉嫌违法线索相关的材料；
（四）其他应当移送的材料。
日数余量 · 「十五日内」
-/
def check_510eb21a9bfa_27 := remaining .day 15
theorem rule_510eb21a9bfa_27 (used : Nat) :
    (∃ r : Int, check_510eb21a9bfa_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_510eb21a9bfa_27 .day 14, check_510eb21a9bfa_27 .day 15, check_510eb21a9bfa_27 .day 16, check_510eb21a9bfa_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文
第二十八条　城市管理综合执法部门收到其他行政主管部门移送的有关材料后，应当予以登记、复核，并对违法事实调查核实，相关行政主管部门应当予以配合。城市管理综合执法部门依法作出行政处罚或者不予行政处罚的决定后，应当在五个工作日内将处理结果函告相关行政主管部门。
工作日数余量 · 「五个工作日内」
-/
def check_510eb21a9bfa_28 := remaining .workday 5
theorem rule_510eb21a9bfa_28 (used : Nat) :
    (∃ r : Int, check_510eb21a9bfa_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_510eb21a9bfa_28 .workday 4, check_510eb21a9bfa_28 .workday 5, check_510eb21a9bfa_28 .workday 6, check_510eb21a9bfa_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文
第二十九条　有下列情形之一的，城市管理综合执法部门可以书面请求有关行政主管部门协助：
（一）独立行使执法权不能实现城市管理目的的；
（二）不能通过自行调查取得所需资料的；
（三）所需要的文书、资料、信息为其他行政主管部门所掌握，自行收集难以取得的；
（四）可以请求执法协助的其他情形。
协助事项属于被请求机关职权范围内的，被请求协助的行政主管部门应当履行协助义务，不得推诿或者拒绝。向有关行政主管部门调取文书、资料、信息，有关行政主管部门应当在五个工作日内予以提供；情况复杂的，经有关行政主管部门负责人批准，可以延长五个工作日；不能提供协助的，应当以书面形式及时告知城市管理综合执法部门并说明理由。
工作日数余量 · 「五个工作日内」
-/
def check_510eb21a9bfa_29 := remaining .workday 5
theorem rule_510eb21a9bfa_29 (used : Nat) :
    (∃ r : Int, check_510eb21a9bfa_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_510eb21a9bfa_29 .workday 4, check_510eb21a9bfa_29 .workday 5, check_510eb21a9bfa_29 .workday 6, check_510eb21a9bfa_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文
第四十条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_510eb21a9bfa_40 := reached 20220701
theorem rule_510eb21a9bfa_40 (d : Nat) (h : check_510eb21a9bfa_40 d) (later : Nat) (le : d ≤ later) :
    check_510eb21a9bfa_40 later := reached_later h le
example : ¬ check_510eb21a9bfa_40 20220630 ∧ check_510eb21a9bfa_40 20220701 := by
  unfold check_510eb21a9bfa_40 reached
  decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第十五条　城市绿化行政主管部门或者园林绿化管理机构应当加强对附属绿化工程建设质量的监督检查，并给予技术指导。
建设工程项目竣工验收后三十日内，建设单位应当将附属绿化工程的竣工资料报城市绿化行政主管部门或者园林绿化管理机构备案。
日数余量 · 「三十日内」
-/
def check_2aa627e0ad32_15 := remaining .day 30
theorem rule_2aa627e0ad32_15 (used : Nat) :
    (∃ r : Int, check_2aa627e0ad32_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2aa627e0ad32_15 .day 29, check_2aa627e0ad32_15 .day 30, check_2aa627e0ad32_15 .day 31, check_2aa627e0ad32_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第二十八条　城市树木严重影响交通、房屋安全，或者影响电力、交通、照明、通信线路等公共设施正常使用的，由树木养护管理单位或者个人按照有关技术规范组织修剪；因建设工程施工确需修剪城市树木的，应当经树木养护管理单位或者个人同意后，由城市绿化专业单位修剪，修剪的费用由建设单位承担。
因抢险、救灾、突发事故等紧急情况需砍伐、扶正城市树木的，可以先行处理。险情消除后五个工作日内，砍伐单位应当向市、县（市）城市绿化行政主管部门备案。
工作日数余量 · 「五个工作日内」
-/
def check_2aa627e0ad32_28 := remaining .workday 5
theorem rule_2aa627e0ad32_28 (used : Nat) :
    (∃ r : Int, check_2aa627e0ad32_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2aa627e0ad32_28 .workday 4, check_2aa627e0ad32_28 .workday 5, check_2aa627e0ad32_28 .workday 6, check_2aa627e0ad32_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第二十九条　禁止下列损害城市绿化及其设施的行为：
（一）在公共绿地内采摘植物花果枝叶、剥损树皮、折采种条等损害绿化的行为；
（二）利用树木作为支撑物或者固定物、在树木上悬挂广告牌、钉钉、结绳晾晒、架设电线、包裹树木等损害城市树木的行为；
（三）在树旁和绿地内倾倒垃圾、污水，堆放杂物，种植其他作物或者取土等危害行为；
（四）在公园绿地内擅自驶入或者停放非作业机动车辆；
（五）污染、损坏建筑小品及游艺、休息、浇灌、照明等设施；
（六）损毁绿篱、花坛、草坪；
（七）在绿地内擅自设置户外广告、搭建构筑物；
（八）在公园绿地内擅自设置商业、服务摊点等经营性设施及项目；
（九）其他损害城市绿化的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_2aa627e0ad32_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2aa627e0ad32_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2aa627e0ad32_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2aa627e0ad32_29, and_assoc]
example : (check_2aa627e0ad32_29 false false false false false false false false false, check_2aa627e0ad32_29 false false false false false false false false true, check_2aa627e0ad32_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第三十一条　禁止下列损害古树名木的行为：
（一）砍伐、损伤或者擅自迁移古树名木；
（二）损坏古树名木的标牌及保护设施；
（三）在古树名木树冠五米范围内新建、改建、扩建建筑物、构筑物，建设道路，铺设管线，挖坑、取土、倾倒污水污物；
（四）在距树干三米范围内硬化地面；
（五）其他损害古树名木的行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_2aa627e0ad32_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2aa627e0ad32_31 (x1 x2 x3 x4 x5 : Bool) :
    check_2aa627e0ad32_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2aa627e0ad32_31, and_assoc]
example : (check_2aa627e0ad32_31 false false false false false, check_2aa627e0ad32_31 false false false false true, check_2aa627e0ad32_31 true false false false false) =
    (false, true, true) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第三十二条　违反本条例规定，有下列行为之一的，由城市管理综合执法部门按照下列规定予以处罚：
（一）违反第十条、第十一条规定，未按照批准的绿地率建设附属绿地的，责令限期改正，逾期不改正的，按照所缺绿地面积，并处以每平方米五千元以上三万元以下罚款；
（二）违反第十三条规定，附属绿化工程未按期完成的，责令限期完成，逾期未完成的，按照未完成的绿地面积，并处以每日每平方米十元以上三十元以下罚款；
（三）违反第十五条规定，建设单位未及时备案的，责令限期改正，逾期不改正的，并处以一千元以上五千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理综合执法部门按照下列规定予以处罚：」
-/
def check_2aa627e0ad32_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2aa627e0ad32_32 (x1 x2 x3 : Bool) :
    check_2aa627e0ad32_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2aa627e0ad32_32, and_assoc]
example : (check_2aa627e0ad32_32 false false false, check_2aa627e0ad32_32 false false true, check_2aa627e0ad32_32 true false false) =
    (false, true, true) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第三十四条　违反本条例第二十二条规定，绿地养护责任人未履行养护责任或者养护不当造成绿地严重损害的，由城市管理综合执法部门责令限期改正；逾期不改正的，按照被损害绿地面积，并处以每平方米五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_2aa627e0ad32_34 := inBand 5000 20000
theorem rule_2aa627e0ad32_34 (fen : Nat) :
    check_2aa627e0ad32_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2aa627e0ad32_34 4999, check_2aa627e0ad32_34 5000, check_2aa627e0ad32_34 20000, check_2aa627e0ad32_34 20001) =
    (false, true, true, false) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第三十五条　违反本条例规定，有下列行为之一的，由城市管理综合执法部门予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第二十三条、第二十四条规定，擅自占用城市绿地或者改变城市绿地使用性质的，责令限期恢复原状，逾期不恢复的，并处以每平方米一千元以上五千元以下罚款；
（二）违反第二十四条规定，临时占用城市绿地期满后，未按照规定期限恢复绿地的，从逾期之日起，处以每日每平方米五十元以上一百元以下罚款；
（三）违反第二十六条规定，擅自砍伐、移植城市树木的，处以每株一千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2aa627e0ad32_35 := inBand 100000 500000
theorem rule_2aa627e0ad32_35 (fen : Nat) :
    check_2aa627e0ad32_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2aa627e0ad32_35 99999, check_2aa627e0ad32_35 100000, check_2aa627e0ad32_35 500000, check_2aa627e0ad32_35 500001) =
    (false, true, true, false) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第三十六条　违反本条例第二十九条规定，有下列行为之一的，由城市管理综合执法部门责令停止侵害，并按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项、第二项、第四项、第五项、第九项规定的，责令改正，处以一百元以上一千元以下罚款；
（二）违反第六项规定的，责令限期恢复原状，并处以每平方米五百元以上一千元以下罚款；
（三）违反第七项规定的，责令限期拆除，并处以每处五千元以上一万元以下罚款；
（四）违反第八项规定的，处以每处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_2aa627e0ad32_36 := inBand 10000 100000
theorem rule_2aa627e0ad32_36 (fen : Nat) :
    check_2aa627e0ad32_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_2aa627e0ad32_36 9999, check_2aa627e0ad32_36 10000, check_2aa627e0ad32_36 100000, check_2aa627e0ad32_36 100001) =
    (false, true, true, false) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第三十七条　违反本条例第三十一条规定，有下列行为之一的，由城市管理综合执法部门按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项规定，砍伐、损伤或者擅自迁移古树名木的，处以每株五万元以上五十万元以下罚款；
（二）违反第二项规定，损坏古树名木标牌的，处以五十元以上二百元以下罚款，损坏古树名木保护设施的，处以一千元以上五千元以下罚款；
（三）违反第三项、第四项、第五项规定之一的，责令限期改正或者拆除，并处以二千元以上一万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_2aa627e0ad32_37 := inBand 5000000 50000000
theorem rule_2aa627e0ad32_37 (fen : Nat) :
    check_2aa627e0ad32_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_2aa627e0ad32_37 4999999, check_2aa627e0ad32_37 5000000, check_2aa627e0ad32_37 50000000, check_2aa627e0ad32_37 50000001) =
    (false, true, true, false) := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文
第三十八条　违反本条例第十六条、第十七条、第十八条规定的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_3c1549533e0f_38 := inBand 2000000 20000000
theorem rule_3c1549533e0f_38 (fen : Nat) :
    check_3c1549533e0f_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_3c1549533e0f_38 1999999, check_3c1549533e0f_38 2000000, check_3c1549533e0f_38 20000000, check_3c1549533e0f_38 20000001) =
    (false, true, true, false) := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文
第三十九条　违反本条例第二十四条第一项、第三项至第五项、第七项规定的，由市、县（市、区）人民政府住房城乡建设部门或者其他负有监督管理职责的部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治，作出处罚决定的部门可以依法按日连续处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3c1549533e0f_39 := inBand 2000000 10000000
theorem rule_3c1549533e0f_39 (fen : Nat) :
    check_3c1549533e0f_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3c1549533e0f_39 1999999, check_3c1549533e0f_39 2000000, check_3c1549533e0f_39 10000000, check_3c1549533e0f_39 10000001) =
    (false, true, true, false) := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文
第四十条　违反本条例第二十五条第二款规定的，由生态环境主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3c1549533e0f_40 := inBand 1000000 10000000
theorem rule_3c1549533e0f_40 (fen : Nat) :
    check_3c1549533e0f_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3c1549533e0f_40 999999, check_3c1549533e0f_40 1000000, check_3c1549533e0f_40 10000000, check_3c1549533e0f_40 10000001) =
    (false, true, true, false) := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文
第四十一条　违反本条例第二十九条第二款规定，未采取密闭措施和除尘设施的，由市、县（市、区）农业农村部门责令限期改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_3c1549533e0f_41 := inBand 100000 300000
theorem rule_3c1549533e0f_41 (fen : Nat) :
    check_3c1549533e0f_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_3c1549533e0f_41 99999, check_3c1549533e0f_41 100000, check_3c1549533e0f_41 300000, check_3c1549533e0f_41 300001) =
    (false, true, true, false) := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文
第四十二条　违反本条例第三十二条第四款规定的，由城市管理综合执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_3c1549533e0f_42 := inBand 50000 500000
theorem rule_3c1549533e0f_42 (fen : Nat) :
    check_3c1549533e0f_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3c1549533e0f_42 49999, check_3c1549533e0f_42 50000, check_3c1549533e0f_42 500000, check_3c1549533e0f_42 500001) =
    (false, true, true, false) := by decide

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文
第二十四条　本规定自2025年9月1日起施行。
施行日 · 「本规定自2025年9月1日起施行。」
-/
def check_8770546c87ce_24 := reached 20250901
theorem rule_8770546c87ce_24 (d : Nat) (h : check_8770546c87ce_24 d) (later : Nat) (le : d ≤ later) :
    check_8770546c87ce_24 later := reached_later h le
example : ¬ check_8770546c87ce_24 20250831 ∧ check_8770546c87ce_24 20250901 := by
  unfold check_8770546c87ce_24 reached
  decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文
第四十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_70fb1203820c_42 := reached 20220101
theorem rule_70fb1203820c_42 (d : Nat) (h : check_70fb1203820c_42 d) (later : Nat) (le : d ≤ later) :
    check_70fb1203820c_42 later := reached_later h le
example : ¬ check_70fb1203820c_42 20211231 ∧ check_70fb1203820c_42 20220101 := by
  unfold check_70fb1203820c_42 reached
  decide

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文
第四十四条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_8f3d0a0a6e65_44 := reached 20210701
theorem rule_8f3d0a0a6e65_44 (d : Nat) (h : check_8f3d0a0a6e65_44 d) (later : Nat) (le : d ≤ later) :
    check_8f3d0a0a6e65_44 later := reached_later h le
example : ¬ check_8f3d0a0a6e65_44 20210630 ∧ check_8f3d0a0a6e65_44 20210701 := by
  unfold check_8f3d0a0a6e65_44 reached
  decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文
第二十一条　在工程建设和生产活动中，任何单位或者个人发现文物，应当保护现场，并立即报告市、县（市、区）文物行政主管部门，不得哄抢、私分、藏匿、损毁文物。文物行政主管部门接到发现文物的报告后，应当及时赶赴现场，最长时间不得超过十二小时，并在七日内提出处理意见。文物行政主管部门或者公安机关接到哄抢、私分、藏匿、损毁文物报告的，应当立即赶赴现场进行处理。
日数余量 · 「七日内」
-/
def check_c1b4f83ac9bc_21 := remaining .day 7
theorem rule_c1b4f83ac9bc_21 (used : Nat) :
    (∃ r : Int, check_c1b4f83ac9bc_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c1b4f83ac9bc_21 .day 6, check_c1b4f83ac9bc_21 .day 7, check_c1b4f83ac9bc_21 .day 8, check_c1b4f83ac9bc_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文
第二十七条　违反本条例第十二条第二款规定,国有不可移动文物保护管理责任人无正当理由拒不与文物行政主管部门签订文物保护责任书的,由文物行政主管部门责令限期改正；逾期未改正的,处五千元以上二万元以下罚款；情节严重的,处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c1b4f83ac9bc_27 := inBand 500000 2000000
theorem rule_c1b4f83ac9bc_27 (fen : Nat) :
    check_c1b4f83ac9bc_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c1b4f83ac9bc_27 499999, check_c1b4f83ac9bc_27 500000, check_c1b4f83ac9bc_27 2000000, check_c1b4f83ac9bc_27 2000001) =
    (false, true, true, false) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文
第二十八条　违反本条例第十三条第二项规定,擅自改变不可移动文物的建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰,未造成文物损坏的,由市、县（市、区）文物行政主管部门责令恢复原状,处二千元以上二万元以下罚款；造成文物损坏的,处五万元以上二十万元以下罚款；造成文物严重损坏的,处二十万元以上五十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c1b4f83ac9bc_28 := inBand 200000 2000000
theorem rule_c1b4f83ac9bc_28 (fen : Nat) :
    check_c1b4f83ac9bc_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c1b4f83ac9bc_28 199999, check_c1b4f83ac9bc_28 200000, check_c1b4f83ac9bc_28 2000000, check_c1b4f83ac9bc_28 2000001) =
    (false, true, true, false) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文
第二十九条　违反本条例第十九条第一款规定,未经考古调查、勘探，擅自进行工程建设的，由文物行政主管部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_c1b4f83ac9bc_29 := inBand 5000000 50000000
theorem rule_c1b4f83ac9bc_29 (fen : Nat) :
    check_c1b4f83ac9bc_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c1b4f83ac9bc_29 4999999, check_c1b4f83ac9bc_29 5000000, check_c1b4f83ac9bc_29 50000000, check_c1b4f83ac9bc_29 50000001) =
    (false, true, true, false) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文
第三十条　违反本条例第二十一条规定，哄抢、私分、藏匿、损毁文物的，由市、县（市、区）文物行政主管部门会同公安机关追缴文物；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c1b4f83ac9bc_30 := inBand 1000000 5000000
theorem rule_c1b4f83ac9bc_30 (fen : Nat) :
    check_c1b4f83ac9bc_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c1b4f83ac9bc_30 999999, check_c1b4f83ac9bc_30 1000000, check_c1b4f83ac9bc_30 5000000, check_c1b4f83ac9bc_30 5000001) =
    (false, true, true, false) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文
第三十三条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_c1b4f83ac9bc_33 := reached 20200101
theorem rule_c1b4f83ac9bc_33 (d : Nat) (h : check_c1b4f83ac9bc_33 d) (later : Nat) (le : d ≤ later) :
    check_c1b4f83ac9bc_33 later := reached_later h le
example : ¬ check_c1b4f83ac9bc_33 20191231 ∧ check_c1b4f83ac9bc_33 20200101 := by
  unfold check_c1b4f83ac9bc_33 reached
  decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文
第十四条　在河湖管理范围内，禁止下列行为：
（一）侵占或者破坏堤防、护岸、闸坝等水工程建（构）筑物和防汛工程、水文监测、河岸地质监测、通信等设施；
（二）非管理人员开启、关闭河湖工程设备与设施；
（三）建设妨碍行洪、排涝的建（构）筑物；
（四）种植阻碍行洪的林木或者高秆植物；
（五）弃置、倾倒或者填埋矿渣、石渣、煤灰、渣土、秸秆、垃圾等固体废弃物；
（六）违规捕捞；
（七）未经批准擅自放生外来物种；
（八）未经批准擅自开展水上经营活动；
（九）其他危害河湖保护管理的行为。
禁止行为 · 「在河湖管理范围内，禁止下列行为：」
-/
def check_3ecf2e2ebba4_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_3ecf2e2ebba4_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_3ecf2e2ebba4_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_3ecf2e2ebba4_14, and_assoc]
example : (check_3ecf2e2ebba4_14 false false false false false false false false false, check_3ecf2e2ebba4_14 false false false false false false false false true, check_3ecf2e2ebba4_14 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文
第十五条　在堤防和护堤地内，禁止下列行为：
（一）种植非护堤植物、铲草、放牧、晒粮等；
（二）建房、开渠、打井、挖窖、建窑、葬坟、堆放物料等；
（三）开采地下资源、进行考古发掘、开展集市贸易活动等；
（四）其他危害堤防和护堤地安全的行为。
禁止行为 · 「在堤防和护堤地内，禁止下列行为：」
-/
def check_3ecf2e2ebba4_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3ecf2e2ebba4_15 (x1 x2 x3 x4 : Bool) :
    check_3ecf2e2ebba4_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3ecf2e2ebba4_15, and_assoc]
example : (check_3ecf2e2ebba4_15 false false false false, check_3ecf2e2ebba4_15 false false false true, check_3ecf2e2ebba4_15 true false false false) =
    (false, true, true) := by decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文
第三十二条　违反本条例第十四条第一项规定的，由市、县（市）、区水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款。
违反本条例第十四条第四项规定的，由市、县（市）、区水行政主管部门责令限期改正，每亩处二百元以上二千元以下罚款，罚款总额最高不超过五万元。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3ecf2e2ebba4_32 := inBand 1000000 5000000
theorem rule_3ecf2e2ebba4_32 (fen : Nat) :
    check_3ecf2e2ebba4_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3ecf2e2ebba4_32 999999, check_3ecf2e2ebba4_32 1000000, check_3ecf2e2ebba4_32 5000000, check_3ecf2e2ebba4_32 5000001) =
    (false, true, true, false) := by decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文
第三十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_3ecf2e2ebba4_36 := reached 20250101
theorem rule_3ecf2e2ebba4_36 (d : Nat) (h : check_3ecf2e2ebba4_36 d) (later : Nat) (le : d ≤ later) :
    check_3ecf2e2ebba4_36 later := reached_later h le
example : ¬ check_3ecf2e2ebba4_36 20241231 ∧ check_3ecf2e2ebba4_36 20250101 := by
  unfold check_3ecf2e2ebba4_36 reached
  decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第十七条　电梯使用单位应当遵守下列规定：
（一）按照规定设置电梯安全管理机构或者配备专职的电梯安全管理人员；
（二）在电梯显著位置标明维护保养单位的名称和救援电话、电梯安全使用注意事项、警示标志、登记标志、应急救援标识、投诉电话等；
（三）电梯停用的，应当及时公示停用原因；
（四）电梯使用单位发生变更的，原电梯使用单位应当在三十日内将电梯安全技术档案主动移交现电梯使用单位，并配合现电梯使用单位办理使用登记变更手续；
（五）法律、法规和安全技术规范的其他规定。
日数余量 · 「三十日内」
-/
def check_21708708c562_17 := remaining .day 30
theorem rule_21708708c562_17 (used : Nat) :
    (∃ r : Int, check_21708708c562_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_21708708c562_17 .day 29, check_21708708c562_17 .day 30, check_21708708c562_17 .day 31, check_21708708c562_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第二十一条　电梯维护保养单位在本市开展电梯日常维护保养业务的，应当将资质证书、驻本市办公地点及负责人联系电话、作业人员证书、仪器设备、应急救援电话等内容书面告知特种设备安全监督主管部门；上述信息发生变化的，应当自变更之日起十个工作日内书面告知特种设备安全监督主管部门。
工作日数余量 · 「自变更之日起十个工作日内」
-/
def check_21708708c562_21 := remaining .workday 10
theorem rule_21708708c562_21 (used : Nat) :
    (∃ r : Int, check_21708708c562_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_21708708c562_21 .workday 9, check_21708708c562_21 .workday 10, check_21708708c562_21 .workday 11, check_21708708c562_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第二十四条　电梯维护保养单位发现有下列情形之一的，应当书面通知电梯使用单位暂停使用电梯，配合电梯使用单位采取有效安全措施，并向县（市）、区特种设备安全监督主管部门报告：
（一）使用未经检验或者检验不合格电梯的；
（二）使用存在事故隐患或者已经报停、报废电梯的；
（三）违规进行电梯改造、修理的；
（四）其他危及电梯使用安全的情形。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当书面通知电梯使用单位暂停使用电梯，配合电梯使用单位采取有效安全措施，并向县（市）、区特种设备安全监督主管部门报告：」
-/
def check_21708708c562_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_21708708c562_24 (x1 x2 x3 x4 : Bool) :
    check_21708708c562_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_21708708c562_24, and_assoc]
example : (check_21708708c562_24 false false false false, check_21708708c562_24 false false false true, check_21708708c562_24 true false false false) =
    (false, true, true) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第二十七条　电梯有下列情形之一的，电梯使用单位应当委托具有相应资质的机构进行电梯检验或者安全评估，并按照检验结果或者评估意见确定继续使用电梯、报废或者对电梯进行改造、修理、更新：
（一）使用年限超过十五年的；
（二）故障频率高、影响正常使用的；
（三）遭遇水浸、火灾、雷击、地震等灾害影响的；
（四）因人为因素造成电梯严重损坏的；
（五）其他需要进行安全评估的情形。
任一情形 · 「电梯有下列情形之一的，电梯使用单位应当委托具有相应资质的机构进行电梯检验或者安全评估，并按照检验结果或者评估意见确定继续使用电梯、报废或者对电梯进行改造、修理、更新：」
-/
def check_21708708c562_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_21708708c562_27 (x1 x2 x3 x4 x5 : Bool) :
    check_21708708c562_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_21708708c562_27, and_assoc]
example : (check_21708708c562_27 false false false false false, check_21708708c562_27 false false false false true, check_21708708c562_27 true false false false false) =
    (false, true, true) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第三十一条　特种设备安全监督主管部门应当建立电梯安全投诉和举报制度，公布投诉、举报电话。
任何单位和个人发现电梯安全违法行为或者电梯存在事故隐患的，可以向特种设备安全监督主管部门投诉或者举报。特种设备安全监督主管部门对接到的投诉、举报，应当在五个工作日内给予答复。
工作日数余量 · 「五个工作日内」
-/
def check_21708708c562_31 := remaining .workday 5
theorem rule_21708708c562_31 (used : Nat) :
    (∃ r : Int, check_21708708c562_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_21708708c562_31 .workday 4, check_21708708c562_31 .workday 5, check_21708708c562_31 .workday 6, check_21708708c562_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第三十三条　违反本条例第九条第二款规定的，责令停止违法行为，没收违法使用的零部件，处三万元以上三十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_21708708c562_33 := inBand 3000000 30000000
theorem rule_21708708c562_33 (fen : Nat) :
    check_21708708c562_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_21708708c562_33 2999999, check_21708708c562_33 3000000, check_21708708c562_33 30000000, check_21708708c562_33 30000001) =
    (false, true, true, false) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第三十四条　违反本条例第十条第四项规定的，责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_21708708c562_34 := inBand 1000000 10000000
theorem rule_21708708c562_34 (fen : Nat) :
    check_21708708c562_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_21708708c562_34 999999, check_21708708c562_34 1000000, check_21708708c562_34 10000000, check_21708708c562_34 10000001) =
    (false, true, true, false) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第三十五条　违反本条例第十二条第一款规定，受委托单位转委托或者变相转委托电梯安装、改造、修理业务的，责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_21708708c562_35 := inBand 1000000 10000000
theorem rule_21708708c562_35 (fen : Nat) :
    check_21708708c562_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_21708708c562_35 999999, check_21708708c562_35 1000000, check_21708708c562_35 10000000, check_21708708c562_35 10000001) =
    (false, true, true, false) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第三十六条　违反本条例第十七条第二项规定的，责令限期改正；逾期未改正的，责令停止使用电梯，处一万元以上十万元以下罚款。
违反本条例第十七条第四项规定的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_21708708c562_36 := inBand 1000000 10000000
theorem rule_21708708c562_36 (fen : Nat) :
    check_21708708c562_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_21708708c562_36 999999, check_21708708c562_36 1000000, check_21708708c562_36 10000000, check_21708708c562_36 10000001) =
    (false, true, true, false) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第三十七条　违反本条例第二十二条规定的，按照下列规定予以处罚：
（一）违反第一项规定的，责令限期改正，处五千元以上二万元以下罚款；
（二）违反第二项规定，进行现场作业时，持证作业人员少于二人的，责令改正；拒不改正的，处一万元罚款；
（三）违反第五项、第六项规定的，处二千元以上二万元以下罚款；有违法所得的，没收违法所得；
（四）违反第七项规定的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_21708708c562_37 := inBand 500000 2000000
theorem rule_21708708c562_37 (fen : Nat) :
    check_21708708c562_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_21708708c562_37 499999, check_21708708c562_37 500000, check_21708708c562_37 2000000, check_21708708c562_37 2000001) =
    (false, true, true, false) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第三十八条　违反本条例第二十五条规定，未按照规定时限到达现场实施救援的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_21708708c562_38 := inBand 1000000 10000000
theorem rule_21708708c562_38 (fen : Nat) :
    check_21708708c562_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_21708708c562_38 999999, check_21708708c562_38 1000000, check_21708708c562_38 10000000, check_21708708c562_38 10000001) =
    (false, true, true, false) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第四十一条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_21708708c562_41 := reached 20230801
theorem rule_21708708c562_41 (d : Nat) (h : check_21708708c562_41 d) (later : Nat) (le : d ≤ later) :
    check_21708708c562_41 later := reached_later h le
example : ¬ check_21708708c562_41 20230731 ∧ check_21708708c562_41 20230801 := by
  unfold check_21708708c562_41 reached
  decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文
第十四条　在白河水系范围内禁止下列行为：
（一）违规从事采砂、取土、打井、采石、围库造地、填河造地等活动；
（二）擅自引进、释放或者丢弃外来物种；
（三）从事电鱼、炸鱼、毒鱼、地笼网鱼等破坏水生生物资源的活动；
（四）法律、法规规定的其他禁止行为。
禁止行为 · 「在白河水系范围内禁止下列行为：」
-/
def check_041fa2996583_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_041fa2996583_14 (x1 x2 x3 x4 : Bool) :
    check_041fa2996583_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_041fa2996583_14, and_assoc]
example : (check_041fa2996583_14 false false false false, check_041fa2996583_14 false false false true, check_041fa2996583_14 true false false false) =
    (false, true, true) := by decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文
第三十七条　在饮用水水源一级保护区内从事网箱养殖、围汊养殖、餐饮或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
在饮用水水源二级保护区内从事餐饮等活动不按照规定采取防污染措施，造成水体污染的，由生态环境主管部门责令停止违法行为，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_041fa2996583_37 := inBand 2000000 10000000
theorem rule_041fa2996583_37 (fen : Nat) :
    check_041fa2996583_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_041fa2996583_37 1999999, check_041fa2996583_37 2000000, check_041fa2996583_37 10000000, check_041fa2996583_37 10000001) =
    (false, true, true, false) := by decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文
第三十九条　不依法履行强制性清洁生产审核，或者清洁生产审核时弄虚作假的，由生态环境主管部门责令限期改正；拒不改正的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_041fa2996583_39 := inBand 5000000 50000000
theorem rule_041fa2996583_39 (fen : Nat) :
    check_041fa2996583_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_041fa2996583_39 4999999, check_041fa2996583_39 5000000, check_041fa2996583_39 50000000, check_041fa2996583_39 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
