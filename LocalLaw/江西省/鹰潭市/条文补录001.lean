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

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文
第十五条　在信江水域及两岸防洪堤内禁止下列行为：
（一）向水体排放油类、酸液、碱液及其他污染水体的废液；
（二）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（三）向水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水；
（四）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（五）向水体排放船舶的残油、废油或者倾倒船舶垃圾；
（六）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（七）在最高水位线以下的滩地和半坡堆放、存贮固体废弃物和其他污染物；
（八）电鱼、毒鱼、炸鱼；
（九）法律、法规禁止的其他行为。
禁止行为 · 「在信江水域及两岸防洪堤内禁止下列行为：」
-/
def check_b61346a612a5_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_b61346a612a5_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_b61346a612a5_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_b61346a612a5_15, and_assoc]
example : (check_b61346a612a5_15 false false false false false false false false false, check_b61346a612a5_15 false false false false false false false false true, check_b61346a612a5_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文
第三十五条　违反本条例规定，在信江饮用水水源保护区、准保护区分散养殖或者放养畜禽的，由农业主管部门责令停止违法行为，情节严重的，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b61346a612a5_35 := inBand 10000 100000
theorem rule_b61346a612a5_35 (fen : Nat) :
    check_b61346a612a5_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b61346a612a5_35 9999, check_b61346a612a5_35 10000, check_b61346a612a5_35 100000, check_b61346a612a5_35 100001) =
    (false, true, true, false) := by decide

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文
第三十七条　违反本条例规定，在信江饮用水水源保护区、准保护区丢弃或者掩埋动物尸体的，由农业主管部门责令违法行为人进行无害化处理，处二百元以上一千元以下的罚款；情节严重的，处一千元以上三千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b61346a612a5_37 := inBand 20000 100000
theorem rule_b61346a612a5_37 (fen : Nat) :
    check_b61346a612a5_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b61346a612a5_37 19999, check_b61346a612a5_37 20000, check_b61346a612a5_37 100000, check_b61346a612a5_37 100001) =
    (false, true, true, false) := by decide

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文
第三十八条　违反本条例规定，在信江饮用水水源保护区开垦种植蔬菜等农作物的，由市、区（市）人民政府指定的监督管理部门责令停止违法行为，采取退耕等恢复措施，可以处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_b61346a612a5_38 := inBand 10000 50000
theorem rule_b61346a612a5_38 (fen : Nat) :
    check_b61346a612a5_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b61346a612a5_38 9999, check_b61346a612a5_38 10000, check_b61346a612a5_38 50000, check_b61346a612a5_38 50001) =
    (false, true, true, false) := by decide

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文
第三十九条　违反本条例规定，在信江饮用水水源一级保护区内停靠船舶的，由交通主管部门、海事管理机构按照各自职责责令立即驶离，情节严重的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b61346a612a5_39 := inBand 100000 1000000
theorem rule_b61346a612a5_39 (fen : Nat) :
    check_b61346a612a5_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b61346a612a5_39 99999, check_b61346a612a5_39 100000, check_b61346a612a5_39 1000000, check_b61346a612a5_39 1000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文
第四十条　违反本条例规定，在信江饮用水水源保护区经营水上餐饮，组织水上娱乐、洲滩野炊、露营的，或者在一级保护区从事网箱养殖，组织旅游、游泳、垂钓的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。
个人在信江饮用水水源保护区从事水上娱乐、洲滩野炊、露营，或者在一级保护区旅游、游泳、垂钓、洗涤的，由生态环境主管部门责令停止违法行为，情节严重的，处五十元以上五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_b61346a612a5_40 := inBand 2000000 10000000
theorem rule_b61346a612a5_40 (fen : Nat) :
    check_b61346a612a5_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b61346a612a5_40 1999999, check_b61346a612a5_40 2000000, check_b61346a612a5_40 10000000, check_b61346a612a5_40 10000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文
第四十三条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_b61346a612a5_43 := reached 20190601
theorem rule_b61346a612a5_43 (d : Nat) (h : check_b61346a612a5_43 d) (later : Nat) (le : d ≤ later) :
    check_b61346a612a5_43 later := reached_later h le
example : ¬ check_b61346a612a5_43 20190531 ∧ check_b61346a612a5_43 20190601 := by
  unfold check_b61346a612a5_43 reached
  decide

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文
第十六条　本规定自2022年6月1日起施行。
施行日 · 「本规定自2022年6月1日起施行。」
-/
def check_af2cd6381c2d_16 := reached 20220601
theorem rule_af2cd6381c2d_16 (d : Nat) (h : check_af2cd6381c2d_16 d) (later : Nat) (le : d ≤ later) :
    check_af2cd6381c2d_16 later := reached_later h le
example : ¬ check_af2cd6381c2d_16 20220531 ∧ check_af2cd6381c2d_16 20220601 := by
  unfold check_af2cd6381c2d_16 reached
  decide

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文
第十六条　违反本办法规定,建设单位有下列行为的，由建设工地扬尘污染防治监督管理部门按照职责分工给予处罚：
1.  未将防治扬尘污染的费用列入工程造价即开工建设的，责令停止施工。
2.  未建立项目扬尘污染防治检查制度，并定期组织检查的，责令改正；拒不改正的，处二千元以上一万元以下罚款。
3.  未对暂时不能开工的建设用地的裸露地面进行覆盖；或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_344396f4155e_16 := inBand 200000 1000000
theorem rule_344396f4155e_16 (fen : Nat) :
    check_344396f4155e_16 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_344396f4155e_16 199999, check_344396f4155e_16 200000, check_344396f4155e_16 1000000, check_344396f4155e_16 1000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文
第十七条　违反本办法规定，施工单位有下列行为之一的，由建设工地扬尘污染防治监督管理部门按照职责分工责令改正，处一万元以上五万元以下罚款;情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的；
2.  建筑土方、工程渣土、建筑垃圾未及时清运，或者未采用密闭式防尘网遮盖的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_344396f4155e_17 := inBand 1000000 5000000
theorem rule_344396f4155e_17 (fen : Nat) :
    check_344396f4155e_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_344396f4155e_17 999999, check_344396f4155e_17 1000000, check_344396f4155e_17 5000000, check_344396f4155e_17 5000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文
第十八条　违反本办法规定，拆除建（构）筑物时未设置围挡，未采取持续加压喷淋等措施抑制扬尘产生的；爆破作业时，未在爆破作业区外围洒水喷湿的，由建设工地扬尘污染防治监督管理部门责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_344396f4155e_18 := inBand 1000000 5000000
theorem rule_344396f4155e_18 (fen : Nat) :
    check_344396f4155e_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_344396f4155e_18 999999, check_344396f4155e_18 1000000, check_344396f4155e_18 5000000, check_344396f4155e_18 5000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文
第十九条　违反本办法规定，监理单位未将扬尘污染防治纳入工程监理细则；对发现的扬尘污染行为未及时要求施工单位改正，并报告建设单位及有关主管部门的，由建设工地扬尘污染防治监督管理部门按照职责分工责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_344396f4155e_19 := inBand 1000000 5000000
theorem rule_344396f4155e_19 (fen : Nat) :
    check_344396f4155e_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_344396f4155e_19 999999, check_344396f4155e_19 1000000, check_344396f4155e_19 5000000, check_344396f4155e_19 5000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文
第二十二条　本办法自2021年6月1日起施行。
施行日 · 「本办法自2021年6月1日起施行。」
-/
def check_344396f4155e_22 := reached 20210601
theorem rule_344396f4155e_22 (d : Nat) (h : check_344396f4155e_22 d) (later : Nat) (le : d ≤ later) :
    check_344396f4155e_22 later := reached_later h le
example : ¬ check_344396f4155e_22 20210531 ∧ check_344396f4155e_22 20210601 := by
  unfold check_344396f4155e_22 reached
  decide

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文
第三十一条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_5847a1d72e0f_31 := reached 20220301
theorem rule_5847a1d72e0f_31 (d : Nat) (h : check_5847a1d72e0f_31 d) (later : Nat) (le : d ≤ later) :
    check_5847a1d72e0f_31 later := reached_later h le
example : ¬ check_5847a1d72e0f_31 20220228 ∧ check_5847a1d72e0f_31 20220301 := by
  unfold check_5847a1d72e0f_31 reached
  decide

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文
第五十一条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_bc6261e59dc5_51 := reached 20200901
theorem rule_bc6261e59dc5_51 (d : Nat) (h : check_bc6261e59dc5_51 d) (later : Nat) (le : d ≤ later) :
    check_bc6261e59dc5_51 later := reached_later h le
example : ¬ check_bc6261e59dc5_51 20200831 ∧ check_bc6261e59dc5_51 20200901 := by
  unfold check_bc6261e59dc5_51 reached
  decide

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文
第二十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_d0f5bd8db979_24 := reached 20240101
theorem rule_d0f5bd8db979_24 (d : Nat) (h : check_d0f5bd8db979_24 d) (later : Nat) (le : d ≤ later) :
    check_d0f5bd8db979_24 later := reached_later h le
example : ¬ check_d0f5bd8db979_24 20231231 ∧ check_d0f5bd8db979_24 20240101 := by
  unfold check_d0f5bd8db979_24 reached
  decide

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文
第十条　遇有重大庆典和节日等，确需举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，依法向公安机关提出申请，取得《焰火燃放许可证》。
公安机关作出准予许可决定的，应当在作出许可决定后三日内，将许可燃放的时间、地点、种类、规格、数量向社会公告。
焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员，应当按照焰火燃放安全规程和经许可的燃放作业方案进行燃放作业。
日数余量 · 「三日内」
-/
def check_da7cffb11d15_10 := remaining .day 3
theorem rule_da7cffb11d15_10 (used : Nat) :
    (∃ r : Int, check_da7cffb11d15_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_da7cffb11d15_10 .day 2, check_da7cffb11d15_10 .day 3, check_da7cffb11d15_10 .day 4, check_da7cffb11d15_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文
第十五条　违反本条例规定，在禁止燃放的区域、地点或者时间内燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_da7cffb11d15_15 := inBand 10000 50000
theorem rule_da7cffb11d15_15 (fen : Nat) :
    check_da7cffb11d15_15 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_da7cffb11d15_15 9999, check_da7cffb11d15_15 10000, check_da7cffb11d15_15 50000, check_da7cffb11d15_15 50001) =
    (false, true, true, false) := by decide

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文
第十七条　违反本条例规定，宾馆、酒店、物业服务、婚庆服务、殡葬服务等行业的经营管理者未履行告知、劝阻义务，发生违法燃放烟花爆竹行为，或者发生违法燃放烟花爆竹行为未履行报告义务的，由公安机关处一百元以上五百元以下的罚款；提供燃放烟花爆竹有关服务的，由公安机关责令改正，处二百元以上一千元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_da7cffb11d15_17 := inBand 10000 50000
theorem rule_da7cffb11d15_17 (fen : Nat) :
    check_da7cffb11d15_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_da7cffb11d15_17 9999, check_da7cffb11d15_17 10000, check_da7cffb11d15_17 50000, check_da7cffb11d15_17 50001) =
    (false, true, true, false) := by decide

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文
第十八条　违反本条例规定，未经许可举办焰火晚会以及其他大型焰火燃放活动，或者焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员违反焰火燃放安全规程、燃放作业方案进行焰火燃放的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_da7cffb11d15_18 := inBand 1000000 5000000
theorem rule_da7cffb11d15_18 (fen : Nat) :
    check_da7cffb11d15_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_da7cffb11d15_18 999999, check_da7cffb11d15_18 1000000, check_da7cffb11d15_18 5000000, check_da7cffb11d15_18 5000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文
第二十一条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_da7cffb11d15_21 := reached 20210601
theorem rule_da7cffb11d15_21 (d : Nat) (h : check_da7cffb11d15_21 d) (later : Nat) (le : d ≤ later) :
    check_da7cffb11d15_21 later := reached_later h le
example : ¬ check_da7cffb11d15_21 20210531 ∧ check_da7cffb11d15_21 20210601 := by
  unfold check_da7cffb11d15_21 reached
  decide

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文
第二十三条　本办法自2025年7月1日起施行。
施行日 · 「本办法自2025年7月1日起施行。」
-/
def check_b9c1d544fdb0_23 := reached 20250701
theorem rule_b9c1d544fdb0_23 (d : Nat) (h : check_b9c1d544fdb0_23 d) (later : Nat) (le : d ≤ later) :
    check_b9c1d544fdb0_23 later := reached_later h le
example : ¬ check_b9c1d544fdb0_23 20250630 ∧ check_b9c1d544fdb0_23 20250701 := by
  unfold check_b9c1d544fdb0_23 reached
  decide

end LocalLaw.Supplement
