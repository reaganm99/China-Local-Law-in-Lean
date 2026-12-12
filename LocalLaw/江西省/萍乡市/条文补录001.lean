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

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第二十一条　户外广告设施应当符合国家城市容貌标准。
设置大型户外广告应当经市容环境卫生主管部门同意，并依法办理相关审批手续。市容环境卫生主管部门在受理申请后五个工作日内，作出是否同意设置城市大型户外广告的书面意见。
有下列情形之一的，不得设置户外广告： 
（一）影响桥梁、人行天桥、市政公用设施、交通安全设施、交通标志、消防设施、消防安全标志、残疾人通道和盲道使用的；
（二）遮挡绿化景观或者损毁绿地的；
（三）影响地上管线、高压电力架空线等设施设备安全的；
（四）在国家机关、文物保护单位和风景名胜区的建筑控制地带内的；
（五）利用危险建（构）筑物及其他危险设施的；
（六）其他妨碍居民正常生活、损害城市市容的。
户外广告设施、店铺招牌和标识应当按照户外广告设施专项规划设置；出现安全隐患、标识残缺污损以及含有不健康内容的，使用人或者管理者应当及时维修、更换或者拆除。
工作日数余量 · 「五个工作日内」
-/
def check_8af785fc3947_21 := remaining .workday 5
theorem rule_8af785fc3947_21 (used : Nat) :
    (∃ r : Int, check_8af785fc3947_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8af785fc3947_21 .workday 4, check_8af785fc3947_21 .workday 5, check_8af785fc3947_21 .workday 6, check_8af785fc3947_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第二十二条　城市绿化管理单位应当保持城市公共绿地的整洁、美观，及时修剪、更换、补植树木、花草，清除绿地内的垃圾杂物。
禁止下列破坏城市绿化的行为：
（一）擅自占用城市绿地或者改变其用途；
（二）擅自在城市绿地采石取土；
（三）擅自砍伐、迁移城市树木；
（四）攀、摘树枝、花果，剥取树皮；
（五）损坏护树桩架，踩踏损坏绿篱、花坛和草坪；
（六）其他破坏城市绿地和园林设施的行为。
禁止行为 · 「禁止下列破坏城市绿化的行为：」
-/
def check_8af785fc3947_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8af785fc3947_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8af785fc3947_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8af785fc3947_22, and_assoc]
example : (check_8af785fc3947_22 false false false false false false, check_8af785fc3947_22 false false false false false true, check_8af785fc3947_22 true false false false false false) =
    (false, true, true) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第二十八条　禁止下列有碍城市公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）随意丢弃食物残渣、饮料罐、塑料袋、纸屑、烟蒂等废弃物；
（三）不及时清除饲养宠物产生的粪便；
（四）从建筑物、车内向外抛物；
（五）其他有碍城市公共环境卫生的行为。
禁止行为 · 「禁止下列有碍城市公共环境卫生的行为：」
-/
def check_8af785fc3947_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8af785fc3947_28 (x1 x2 x3 x4 x5 : Bool) :
    check_8af785fc3947_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8af785fc3947_28, and_assoc]
example : (check_8af785fc3947_28 false false false false false, check_8af785fc3947_28 false false false false true, check_8af785fc3947_28 true false false false false) =
    (false, true, true) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第三十四条　违反本条例第十三条第一款规定的，由市容环境卫生主管部门责令限期改正；拒不改正的,可以处二百元以上一千元以下罚款。
违反本条例第十三条第二款规定的，由市容环境卫生主管部门责令限期改正；拒不改正的，处五十元以上一百元以下罚款。
违反本条例第十三条第三款规定新建架空管线设施的，由市容环境卫生主管部门责令限期改正；拒不改正的，可以处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8af785fc3947_34 := inBand 20000 100000
theorem rule_8af785fc3947_34 (fen : Nat) :
    check_8af785fc3947_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8af785fc3947_34 19999, check_8af785fc3947_34 20000, check_8af785fc3947_34 100000, check_8af785fc3947_34 100001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第三十五条　违反本条例第十四条第二款规定的，由市容环境卫生主管部门责令限期清理或者拆除，并可以对单位处五百元以上二千元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8af785fc3947_35 := inBand 50000 200000
theorem rule_8af785fc3947_35 (fen : Nat) :
    check_8af785fc3947_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8af785fc3947_35 49999, check_8af785fc3947_35 50000, check_8af785fc3947_35 200000, check_8af785fc3947_35 200001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第三十六条　违反本条例第十五条第二款规定，经营者未在规定区域、时间从事经营活动的，由市容环境卫生主管部门责令改正；拒不改正的，处二百元以上五百元以下罚款。
经营者未按规定清扫、保洁的，处五十元以上一百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_8af785fc3947_36 := inBand 20000 50000
theorem rule_8af785fc3947_36 (fen : Nat) :
    check_8af785fc3947_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_8af785fc3947_36 19999, check_8af785fc3947_36 20000, check_8af785fc3947_36 50000, check_8af785fc3947_36 50001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第三十八条　违反本条例第十七条第二款规定的，由市容环境卫生主管部门责令限期清除，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8af785fc3947_38 := inBand 5000 20000
theorem rule_8af785fc3947_38 (fen : Nat) :
    check_8af785fc3947_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8af785fc3947_38 4999, check_8af785fc3947_38 5000, check_8af785fc3947_38 20000, check_8af785fc3947_38 20001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第三十九条　违反本条例第十八条第二款规定的，由市容环境卫生主管部门责令改正；拒不改正的，可以对单位处二千元以上二万元以下罚款，对个人处二百元以上二千元以下罚款。有违法所得的，没收违法所得。
违反本条例第十八条第三款规定的，由市容环境卫生主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_8af785fc3947_39 := inBand 200000 2000000
theorem rule_8af785fc3947_39 (fen : Nat) :
    check_8af785fc3947_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8af785fc3947_39 199999, check_8af785fc3947_39 200000, check_8af785fc3947_39 2000000, check_8af785fc3947_39 2000001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第四十条　违反本条例第二十条规定的，由市容环境卫生主管部门责令限期改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8af785fc3947_40 := inBand 50000 200000
theorem rule_8af785fc3947_40 (fen : Nat) :
    check_8af785fc3947_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8af785fc3947_40 49999, check_8af785fc3947_40 50000, check_8af785fc3947_40 200000, check_8af785fc3947_40 200001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第四十一条　违反本条例第二十一条第二款规定的，由市容环境卫生主管部门责令限期改正或者拆除；拒不改正或者拆除的，处五百元以上二千元以下罚款。
违反本条例第二十一条第三款规定设置户外广告的，由市容环境卫生主管部门责令限期改正或者拆除；拒不改正或者拆除的，处五百元以上二千元以下罚款。
违反本条例第二十一条第四款规定的，由市容环境卫生主管部门责令限期改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8af785fc3947_41 := inBand 20000 100000
theorem rule_8af785fc3947_41 (fen : Nat) :
    check_8af785fc3947_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8af785fc3947_41 19999, check_8af785fc3947_41 20000, check_8af785fc3947_41 100000, check_8af785fc3947_41 100001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第四十二条　违反本条例第二十二条第二款第一项至第三项规定的，由市容环境卫生主管部门责令改正、恢复原状；拒不改正的，处五百元以上二千元以下罚款。
违反本条例第二十二条第二款第四项、第五项规定的，由市容环境卫生主管部门处二十元以上一百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8af785fc3947_42 := inBand 50000 200000
theorem rule_8af785fc3947_42 (fen : Nat) :
    check_8af785fc3947_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8af785fc3947_42 49999, check_8af785fc3947_42 50000, check_8af785fc3947_42 200000, check_8af785fc3947_42 200001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第四十三条　违反本条例第二十三条第二款规定的，由市容环境卫生主管部门责令限期改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8af785fc3947_43 := inBand 20000 100000
theorem rule_8af785fc3947_43 (fen : Nat) :
    check_8af785fc3947_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8af785fc3947_43 19999, check_8af785fc3947_43 20000, check_8af785fc3947_43 100000, check_8af785fc3947_43 100001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第四十五条　违反本条例第二十八条第一项至第三项规定的，由市容环境卫生主管部门责令改正，可以处二十元罚款。
违反本条例第二十八条第四项规定的，由市容环境卫生主管部门责令改正，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_8af785fc3947_45 := inBand 5000 50000
theorem rule_8af785fc3947_45 (fen : Nat) :
    check_8af785fc3947_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_8af785fc3947_45 4999, check_8af785fc3947_45 5000, check_8af785fc3947_45 50000, check_8af785fc3947_45 50001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第四十六条　违反本条例第三十条第二款、第三款规定的，由市容环境卫生主管部门责令清除，并可以对单位处二百元以上二千元以下罚款，对个人处五十元以上五百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8af785fc3947_46 := inBand 20000 200000
theorem rule_8af785fc3947_46 (fen : Nat) :
    check_8af785fc3947_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8af785fc3947_46 19999, check_8af785fc3947_46 20000, check_8af785fc3947_46 200000, check_8af785fc3947_46 200001) =
    (false, true, true, false) := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第四十七条　违反本条例第三十二条第二款第二项至第七项、第三款扬尘污染防治规定的，由市容环境卫生主管部门责令改正，并处一万元以上五万元以下罚款；拒不改正的，责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8af785fc3947_47 := inBand 1000000 5000000
theorem rule_8af785fc3947_47 (fen : Nat) :
    check_8af785fc3947_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8af785fc3947_47 999999, check_8af785fc3947_47 1000000, check_8af785fc3947_47 5000000, check_8af785fc3947_47 5000001) =
    (false, true, true, false) := by decide

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文
第二十条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_a1b2cdf143f9_20 := reached 20250301
theorem rule_a1b2cdf143f9_20 (d : Nat) (h : check_a1b2cdf143f9_20 d) (later : Nat) (le : d ≤ later) :
    check_a1b2cdf143f9_20 later := reached_later h le
example : ¬ check_a1b2cdf143f9_20 20250228 ∧ check_a1b2cdf143f9_20 20250301 := by
  unfold check_a1b2cdf143f9_20 reached
  decide

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文
第十八条　在饮用水水源一级保护区内，禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、野炊、烧烤、露营或者其他可能污染饮用水水体的活动；
（三）法律、法规规定的其他禁止行为。
禁止行为 · 「在饮用水水源一级保护区内，禁止下列行为：」
-/
def check_14375d131758_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_14375d131758_18 (x1 x2 x3 : Bool) :
    check_14375d131758_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_14375d131758_18, and_assoc]
example : (check_14375d131758_18 false false false, check_14375d131758_18 false false true, check_14375d131758_18 true false false) =
    (false, true, true) := by decide

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文
第二十七条　在饮用水水源一级保护区、二级保护区和准保护区违反本条例第十六条有关规定的，按照下列规定予以处罚：
（一）违反第三项规定的，由县级以上人民政府农业农村主管部门没收渔获物和违法所得，处三万元以下罚款；情节严重的，没收渔具、吊销捕捞许可证；情节特别严重的，可以没收渔船。
（二）违反第四项规定的，由县级以上人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下罚款；逾期不采取治理措施的，县级以上人民政府生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
（三）违反第六项规定的，由县级以上人民政府农业农村主管部门处一千元以上五千元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_14375d131758_27 := inBand 2000000 20000000
theorem rule_14375d131758_27 (fen : Nat) :
    check_14375d131758_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_14375d131758_27 1999999, check_14375d131758_27 2000000, check_14375d131758_27 20000000, check_14375d131758_27 20000001) =
    (false, true, true, false) := by decide

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文
第二十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_14375d131758_29 := reached 20250101
theorem rule_14375d131758_29 (d : Nat) (h : check_14375d131758_29 d) (later : Nat) (le : d ≤ later) :
    check_14375d131758_29 later := reached_later h le
example : ¬ check_14375d131758_29 20241231 ∧ check_14375d131758_29 20250101 := by
  unfold check_14375d131758_29 reached
  decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文
第三十二条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_2555d66fe92e_32 := reached 20200901
theorem rule_2555d66fe92e_32 (d : Nat) (h : check_2555d66fe92e_32 d) (later : Nat) (le : d ≤ later) :
    check_2555d66fe92e_32 later := reached_later h le
example : ¬ check_2555d66fe92e_32 20200831 ∧ check_2555d66fe92e_32 20200901 := by
  unfold check_2555d66fe92e_32 reached
  decide

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
原文
第十一条　燃放烟花爆竹应当按照燃放说明进行，不得有下列行为：
（一）向人群、建筑物、构筑物、窨井投射、抛掷；
（二）妨碍行人、车辆安全和影响交通秩序；
（三）在建筑物内燃放；
（四）其他危害公共安全和人身、财产安全的方式燃放。
禁止行为 · 「燃放烟花爆竹应当按照燃放说明进行，不得有下列行为：」
-/
def check_ffe1cc57d4f3_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ffe1cc57d4f3_11 (x1 x2 x3 x4 : Bool) :
    check_ffe1cc57d4f3_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ffe1cc57d4f3_11, and_assoc]
example : (check_ffe1cc57d4f3_11 false false false false, check_ffe1cc57d4f3_11 false false false true, check_ffe1cc57d4f3_11 true false false false) =
    (false, true, true) := by decide

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
原文
第十七条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_ffe1cc57d4f3_17 := reached 20210901
theorem rule_ffe1cc57d4f3_17 (d : Nat) (h : check_ffe1cc57d4f3_17 d) (later : Nat) (le : d ≤ later) :
    check_ffe1cc57d4f3_17 later := reached_later h le
example : ¬ check_ffe1cc57d4f3_17 20210831 ∧ check_ffe1cc57d4f3_17 20210901 := by
  unfold check_ffe1cc57d4f3_17 reached
  decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第四十四条　违反本条例第十一条第一款规定，建设单位新建、扩建、改建燃气设施建设工程未按照规定进行安全评价的，由燃气主管部门责令停止建设或者停产停业整顿，限期改正；逾期未改正的，处五十万元以上一百万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_481862debaf4_44 := inBand 50000000 100000000
theorem rule_481862debaf4_44 (fen : Nat) :
    check_481862debaf4_44 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_481862debaf4_44 49999999, check_481862debaf4_44 50000000, check_481862debaf4_44 100000000, check_481862debaf4_44 100000001) =
    (false, true, true, false) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第四十五条　违反本条例第十三条规定，建设单位有下列行为之一的，由住房和城乡建设主管部门责令改正，处工程合同价款百分之二以上百分之四以下罚款；造成损失的，依法承担赔偿责任：
（一）未组织竣工验收，擅自交付使用的；
（二）竣工验收不合格，擅自交付使用的；
（三）对不合格的燃气设施建设工程按照合格工程验收的。
未按照规定向城建档案管理机构移交建设项目档案的，由住房和城乡建设主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_481862debaf4_45 := inBand 1000000 5000000
theorem rule_481862debaf4_45 (fen : Nat) :
    check_481862debaf4_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_481862debaf4_45 999999, check_481862debaf4_45 1000000, check_481862debaf4_45 5000000, check_481862debaf4_45 5000001) =
    (false, true, true, false) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第四十六条　违反本条例第十四条规定，未取得燃气经营许可证从事燃气经营活动的，由燃气主管部门责令停止违法行为，处五万元以上二十万元以下罚款；有违法所得的，没收违法所得。
不按照燃气经营许可证的规定从事燃气经营活动的，由燃气主管部门责令限期改正，处三万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_481862debaf4_46 := inBand 5000000 20000000
theorem rule_481862debaf4_46 (fen : Nat) :
    check_481862debaf4_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_481862debaf4_46 4999999, check_481862debaf4_46 5000000, check_481862debaf4_46 20000000, check_481862debaf4_46 20000001) =
    (false, true, true, false) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第四十七条　有下列行为之一的，由燃气主管部门责令限期改正，处一万元以上五万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任：
（一）违反本条例第十七条第二项规定，未对燃气用户的燃气设施定期进行安全检查的；
（二）违反本条例第十七条第三项规定，未向用户供应符合国家质量标准的燃气的；
（三）违反本条例第十七条第五项规定，向未取得燃气经营许可证的经营者提供用于经营的燃气的；
（四）违反本条例第十七条第六项规定，强制用户购买其指定的产品或者接受其提供的服务的；
（五）违反本条例第十八条第三项规定，拒绝向供气区域内具备用气条件的单位和个人提供供气服务的；
（六）违反本条例第十八条第五项、第六项规定，未履行必要告知义务擅自调整供气量或者暂停供气的；
（七）违反本条例第十八条第八项规定，未经审批擅自停业或者歇业的；
（八）违反本条例第十九条第五项规定，在不具备安全条件的场所储存燃气的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_481862debaf4_47 := inBand 1000000 5000000
theorem rule_481862debaf4_47 (fen : Nat) :
    check_481862debaf4_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_481862debaf4_47 999999, check_481862debaf4_47 1000000, check_481862debaf4_47 5000000, check_481862debaf4_47 5000001) =
    (false, true, true, false) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第五十一条　违反本条例第三十二条第二项至第四项和第三十三条第一款规定，由燃气主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十二条第一项规定，在燃气设施保护范围内建设占压地下燃气管道线路的建筑物、构筑物或者其他设施的，依照有关城乡规划的法律、行政法规的规定进行处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_481862debaf4_51 := inBand 5000000 10000000
theorem rule_481862debaf4_51 (fen : Nat) :
    check_481862debaf4_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_481862debaf4_51 4999999, check_481862debaf4_51 5000000, check_481862debaf4_51 10000000, check_481862debaf4_51 10000001) =
    (false, true, true, false) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第五十二条　违反本条例第三十六条规定，建设单位未会同施工单位与管道燃气经营者共同制定燃气设施保护方案，或者建设单位、施工单位未采取相应的安全保护措施的，由燃气主管部门责令改正，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_481862debaf4_52 := inBand 1000000 5000000
theorem rule_481862debaf4_52 (fen : Nat) :
    check_481862debaf4_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_481862debaf4_52 999999, check_481862debaf4_52 1000000, check_481862debaf4_52 5000000, check_481862debaf4_52 5000001) =
    (false, true, true, false) := by decide

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文
第二十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_76e8e76704ba_22 := reached 20240501
theorem rule_76e8e76704ba_22 (d : Nat) (h : check_76e8e76704ba_22 d) (later : Nat) (le : d ≤ later) :
    check_76e8e76704ba_22 later := reached_later h le
example : ¬ check_76e8e76704ba_22 20240430 ∧ check_76e8e76704ba_22 20240501 := by
  unfold check_76e8e76704ba_22 reached
  decide

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文
第六条　任何单位和个人不得有下列行为：
（一）拼装电动车；
（二）在电动车上加装、改装动力装置或者拆除、改动电动车限速装置，改变电动车型号、电机型号、车架号或者车辆识别代号以及技术参数；
（三）擅自在电动车上加装车篷、晴雨伞、座位等影响行驶安全的装置；
（四）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4128eb28702e_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4128eb28702e_6 (x1 x2 x3 x4 : Bool) :
    check_4128eb28702e_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4128eb28702e_6, and_assoc]
example : (check_4128eb28702e_6 false false false false, check_4128eb28702e_6 false false false true, check_4128eb28702e_6 true false false false) =
    (false, true, true) := by decide

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文
第八条　申请电动自行车登记的，应当自购车之日起三十日内向公安机关交通管理部门交验车辆，并提交下列材料：
（一）车辆所有人身份证明；
（二）购车发票等车辆来历证明；
（三）车辆整车出厂合格证明。
应当登记的电动自行车在前款规定的申请办理登记期限届满前，可以凭购车发票等车辆来历证明和车辆整车出厂合格证明，临时上道路行驶。
未获得强制性产品认证证书的电动自行车不予登记。
日数余量 · 「自购车之日起三十日内」
-/
def check_4128eb28702e_8 := remaining .day 30
theorem rule_4128eb28702e_8 (used : Nat) :
    (∃ r : Int, check_4128eb28702e_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4128eb28702e_8 .day 29, check_4128eb28702e_8 .day 30, check_4128eb28702e_8 .day 31, check_4128eb28702e_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文
第十九条　驾驶人应当在确保消防安全的情形下为电动车充电。禁止有下列行为：
（一）占用建筑物公共门厅、楼梯间、疏散通道、安全出口、消防通道等影响消防安全的区域充电；
（二）违反安全用电要求，私拉电线和插座充电；
（三）在没有防火墙的群租屋和人员密集场所内充电；
（四）圈占、遮挡消火栓或者占用防火间距充电；
（五）在非集中充电的室内场所充电；
（六）使用老化、破损的蓄电池、充电器、插座充电；
（七）其他违反消防安全规定的行为。
禁止行为 · 「禁止有下列行为：」
-/
def check_4128eb28702e_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4128eb28702e_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4128eb28702e_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4128eb28702e_19, and_assoc]
example : (check_4128eb28702e_19 false false false false false false false, check_4128eb28702e_19 false false false false false false true, check_4128eb28702e_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文
第二十七条　违反本条例第十三条规定，驾驶电动自行车上道路行驶有下列行为之一的，由公安机关交通管理部门责令改正，并按照下列规定处罚：
（一）不按照交通信号灯、交通标志、交通标线指示通行的，处三十元罚款；
（二）超车时妨碍被超越车辆正常行驶的，处二十元罚款；
（三）超速行驶、逆向行驶的，处五十元罚款；
（四）进入高速公路、城市快速路或者其他封闭的机动车专用道的，处五十元罚款；
（五）扶身并行、互相追逐、曲折竞驶等妨碍交通安全的，处三十元罚款；
（六）以手持方式拨打接听电话或者收发信息、观看手机视频、操作手机软件的，处二十元罚款；
（七）牵引动物的，处二十元罚款；
（八）向道路上抛洒物品的，处五十元罚款。
任一情形 · 「违反本条例第十三条规定，驾驶电动自行车上道路行驶有下列行为之一的，由公安机关交通管理部门责令改正，并按照下列规定处罚：」
-/
def check_4128eb28702e_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4128eb28702e_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4128eb28702e_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4128eb28702e_27, and_assoc]
example : (check_4128eb28702e_27 false false false false false false false false, check_4128eb28702e_27 false false false false false false false true, check_4128eb28702e_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文
第三十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_4128eb28702e_32 := reached 20230101
theorem rule_4128eb28702e_32 (d : Nat) (h : check_4128eb28702e_32 d) (later : Nat) (le : d ≤ later) :
    check_4128eb28702e_32 later := reached_later h le
example : ¬ check_4128eb28702e_32 20221231 ∧ check_4128eb28702e_32 20230101 := by
  unfold check_4128eb28702e_32 reached
  decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文
第五十一条　市人民代表大会及其常务委员会制定、修改和废止的地方性法规报经批准后，由市人民代表大会常务委员会自收到批准通知之日起五日内发布公告予以公布；附修改意见批准的，市人民代表大会常务委员会法制工作机构根据修改意见进行修改后，由市人民代表大会常务委员会发布公告予以公布。
省人民代表大会常务委员会不予批准的地方性法规，根据本市实际情况，必须制定、修改和废止该法规的，依据本条例规定的程序重新提出、审议通过后，再报请省人民代表大会常务委员会批准。
日数余量 · 「自收到批准通知之日起五日内」
-/
def check_918c4982f5e0_51 := remaining .day 5
theorem rule_918c4982f5e0_51 (used : Nat) :
    (∃ r : Int, check_918c4982f5e0_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_918c4982f5e0_51 .day 4, check_918c4982f5e0_51 .day 5, check_918c4982f5e0_51 .day 6, check_918c4982f5e0_51 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文
第十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_b17670554fed_16 := reached 20240101
theorem rule_b17670554fed_16 (d : Nat) (h : check_b17670554fed_16 d) (later : Nat) (le : d ≤ later) :
    check_b17670554fed_16 later := reached_later h le
example : ¬ check_b17670554fed_16 20231231 ∧ check_b17670554fed_16 20240101 := by
  unfold check_b17670554fed_16 reached
  decide

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文
第十八条　雷电防护装置检测单位开展检测活动应当遵守有关法律法规和执行技术规范标准，并对检测数据和检测报告的合法性、真实性和准确性负责，同时接受雷电防护装置所在地气象主管机构的监督管理。
雷电防护装置检测单位不得有下列行为：
（一）无资质或者超出资质许可范围从事检测活动；
（二）伪造、涂改、出租、出借、挂靠、转让资质证书；
（三）伪造、篡改检测数据，出具虚假检测报告；
（四）转包或者违法分包检测项目；
（五）其他违反法律、法规的行为。
禁止行为 · 「雷电防护装置检测单位不得有下列行为：」
-/
def check_b44bc086ec0b_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b44bc086ec0b_18 (x1 x2 x3 x4 x5 : Bool) :
    check_b44bc086ec0b_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b44bc086ec0b_18, and_assoc]
example : (check_b44bc086ec0b_18 false false false false false, check_b44bc086ec0b_18 false false false false true, check_b44bc086ec0b_18 true false false false false) =
    (false, true, true) := by decide

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文
第二十六条　违反本条例第十二条第二款规定，雷电防护装置未经设计审核或者设计审核不合格施工的；未经竣工验收或者竣工验收不合格交付使用的，由县级以上气象主管机构或者其他有关部门按照权限责令停止违法行为，处五万元以上十万元以下罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b44bc086ec0b_26 := inBand 5000000 10000000
theorem rule_b44bc086ec0b_26 (fen : Nat) :
    check_b44bc086ec0b_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b44bc086ec0b_26 4999999, check_b44bc086ec0b_26 5000000, check_b44bc086ec0b_26 10000000, check_b44bc086ec0b_26 10000001) =
    (false, true, true, false) := by decide

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文
第三十条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_b44bc086ec0b_30 := reached 20231001
theorem rule_b44bc086ec0b_30 (d : Nat) (h : check_b44bc086ec0b_30 d) (later : Nat) (le : d ≤ later) :
    check_b44bc086ec0b_30 later := reached_later h le
example : ¬ check_b44bc086ec0b_30 20230930 ∧ check_b44bc086ec0b_30 20231001 := by
  unfold check_b44bc086ec0b_30 reached
  decide

end LocalLaw.Supplement
