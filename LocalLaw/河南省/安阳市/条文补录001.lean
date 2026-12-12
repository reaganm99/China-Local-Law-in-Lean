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

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文
第三十七条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_1854fdbb75aa_37 := reached 20220301
theorem rule_1854fdbb75aa_37 (d : Nat) (h : check_1854fdbb75aa_37 d) (later : Nat) (le : d ≤ later) :
    check_1854fdbb75aa_37 later := reached_later h le
example : ¬ check_1854fdbb75aa_37 20220228 ∧ check_1854fdbb75aa_37 20220301 := by
  unfold check_1854fdbb75aa_37 reached
  decide

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文
第十四条　南海泉域水资源三级保护区内禁止下列行为：
（一）新建、改建、扩建采石场、粘土砖厂；
（二）建设污染水源的工业废物和其它废物回收、加工场；
（三）建设储存剧毒物品的仓库或者堆栈；
（四）堆放、填埋、倾倒危险废弃物；
（五）法律、法规禁止的其他行为。
禁止行为 · 「南海泉域水资源三级保护区内禁止下列行为：」
-/
def check_fb2c2dd231f7_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fb2c2dd231f7_14 (x1 x2 x3 x4 x5 : Bool) :
    check_fb2c2dd231f7_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fb2c2dd231f7_14, and_assoc]
example : (check_fb2c2dd231f7_14 false false false false false, check_fb2c2dd231f7_14 false false false false true, check_fb2c2dd231f7_14 true false false false false) =
    (false, true, true) := by decide

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文
第十五条　南海泉域水资源二级保护区内，除三级保护区禁止的行为以外，还应当禁止下列行为：
（一）未经批准修建围堤，筑土拦坝；
（二）新修建墓地；
（三）丢弃、掩埋动物尸体；
（四）水生生物放生；
（五）法律、法规禁止的其他行为。
禁止行为 · 「南海泉域水资源二级保护区内，除三级保护区禁止的行为以外，还应当禁止下列行为：」
-/
def check_fb2c2dd231f7_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fb2c2dd231f7_15 (x1 x2 x3 x4 x5 : Bool) :
    check_fb2c2dd231f7_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fb2c2dd231f7_15, and_assoc]
example : (check_fb2c2dd231f7_15 false false false false false, check_fb2c2dd231f7_15 false false false false true, check_fb2c2dd231f7_15 true false false false false) =
    (false, true, true) := by decide

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文
第十六条　南海泉域水资源一级保护区内，除二级保护区和三级保护区禁止的行为以外，还应当禁止下列行为：
（一）新建、改建、扩建不符合南海泉域水资源保护规划、发展规划且与供水设施、保护水源无关的建设项目；
（二）围网、网箱和库汊拦坝养殖；
（三）不符合南海泉域水资源保护规划、发展规划且与水利工程管理、水资源保护无关的船舶通行；
（四）法律、法规禁止的其他行为。
禁止行为 · 「南海泉域水资源一级保护区内，除二级保护区和三级保护区禁止的行为以外，还应当禁止下列行为：」
-/
def check_fb2c2dd231f7_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fb2c2dd231f7_16 (x1 x2 x3 x4 : Bool) :
    check_fb2c2dd231f7_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fb2c2dd231f7_16, and_assoc]
example : (check_fb2c2dd231f7_16 false false false false, check_fb2c2dd231f7_16 false false false true, check_fb2c2dd231f7_16 true false false false) =
    (false, true, true) := by decide

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文
第二十三条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_fb2c2dd231f7_23 := reached 20231001
theorem rule_fb2c2dd231f7_23 (d : Nat) (h : check_fb2c2dd231f7_23 d) (later : Nat) (le : d ≤ later) :
    check_fb2c2dd231f7_23 later := reached_later h le
example : ¬ check_fb2c2dd231f7_23 20230930 ∧ check_fb2c2dd231f7_23 20231001 := by
  unfold check_fb2c2dd231f7_23 reached
  decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第十七条　有下列行为之一的，应当经城市市容和环境卫生主管部门同意后，依法办理审批手续：
（一）在城市道路两侧或者公共场地临时堆放物料的；
（二）在临街建筑物、构筑物外立面增设步梯、户外电梯或者封闭临街一楼敞开式走廊的；
（三）在城市道路两侧或者公共场地搭建临时建筑物、构筑物或者其他设施的。
任一情形 · 「有下列行为之一的，应当经城市市容和环境卫生主管部门同意后，依法办理审批手续：」
-/
def check_9c84fe52b9f0_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9c84fe52b9f0_17 (x1 x2 x3 : Bool) :
    check_9c84fe52b9f0_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9c84fe52b9f0_17, and_assoc]
example : (check_9c84fe52b9f0_17 false false false, check_9c84fe52b9f0_17 false false true, check_9c84fe52b9f0_17 true false false) =
    (false, true, true) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第三十九条　禁止下列影响公共环境卫生的行为：
（一）不按规定投放电池、荧光灯管、显示器等有害垃圾；
（二）向城市绿地、排水设施倾倒废弃物；
（三）其他影响公共环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_9c84fe52b9f0_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9c84fe52b9f0_39 (x1 x2 x3 : Bool) :
    check_9c84fe52b9f0_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9c84fe52b9f0_39, and_assoc]
example : (check_9c84fe52b9f0_39 false false false, check_9c84fe52b9f0_39 false false true, check_9c84fe52b9f0_39 true false false) =
    (false, true, true) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第四十二条　违反本条例第十条规定，责任人不履行责任，责任区环境卫生不符合有关标准的，责令限期改正；逾期不改正的，对责任人处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9c84fe52b9f0_42 := inBand 20000 200000
theorem rule_9c84fe52b9f0_42 (fen : Nat) :
    check_9c84fe52b9f0_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9c84fe52b9f0_42 19999, check_9c84fe52b9f0_42 20000, check_9c84fe52b9f0_42 200000, check_9c84fe52b9f0_42 200001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第四十三条　违反本条例第十一条第二款第一项规定，责令限期改正，逾期不改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款；违反第二款第二项、第三项规定，责令立即改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9c84fe52b9f0_43 := inBand 100000 500000
theorem rule_9c84fe52b9f0_43 (fen : Nat) :
    check_9c84fe52b9f0_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9c84fe52b9f0_43 99999, check_9c84fe52b9f0_43 100000, check_9c84fe52b9f0_43 500000, check_9c84fe52b9f0_43 500001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第四十四条　违反本条例第十四条规定，擅自挖掘城市道路、未按照批准内容进行挖掘或者经批准挖掘城市道路竣工后不及时清理现场、恢复原状的，责令限期改正，处二千元以上二万元以下罚款；擅自在城市道路设置斜坡、台阶等影响城市市容的，责令限期改正，拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_9c84fe52b9f0_44 := inBand 200000 2000000
theorem rule_9c84fe52b9f0_44 (fen : Nat) :
    check_9c84fe52b9f0_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9c84fe52b9f0_44 199999, check_9c84fe52b9f0_44 200000, check_9c84fe52b9f0_44 2000000, check_9c84fe52b9f0_44 2000001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第四十五条　违反本条例第十六条第一款、第三款规定，责令立即改正，拒不改正的，处二百元以上二千元以下罚款；违反第四款规定，责令立即改正，拒不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9c84fe52b9f0_45 := inBand 20000 200000
theorem rule_9c84fe52b9f0_45 (fen : Nat) :
    check_9c84fe52b9f0_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9c84fe52b9f0_45 19999, check_9c84fe52b9f0_45 20000, check_9c84fe52b9f0_45 200000, check_9c84fe52b9f0_45 200001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第四十六条　违反本条例第十七条第一项规定，责令停止违法行为，限期改正，逾期不改正的，处五百元以上一千元以下罚款；违反第二项、第三项规定，责令停止违法行为，限期改正，逾期未改正的，依法强制拆除，处五千元以上二万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9c84fe52b9f0_46 := inBand 50000 100000
theorem rule_9c84fe52b9f0_46 (fen : Nat) :
    check_9c84fe52b9f0_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9c84fe52b9f0_46 49999, check_9c84fe52b9f0_46 50000, check_9c84fe52b9f0_46 100000, check_9c84fe52b9f0_46 100001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第四十七条　违反本条例第十八条规定，未经批准临时占用城市道路及其他公共场所举办大型活动的，处二千元以上五千元以下罚款；未及时拆除临时设施，清理废弃物的，责令立即改正，拒不改正的，处一千元以上二千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_9c84fe52b9f0_47 := inBand 200000 500000
theorem rule_9c84fe52b9f0_47 (fen : Nat) :
    check_9c84fe52b9f0_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_9c84fe52b9f0_47 199999, check_9c84fe52b9f0_47 200000, check_9c84fe52b9f0_47 500000, check_9c84fe52b9f0_47 500001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第四十九条　违反本条例第二十条第二款规定，对已废弃的杆、管、箱、井、线等设施，所有权人或者管理人不及时清除的，责令限期改正；拒不改正的，依法强制清除，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9c84fe52b9f0_49 := inBand 100000 500000
theorem rule_9c84fe52b9f0_49 (fen : Nat) :
    check_9c84fe52b9f0_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9c84fe52b9f0_49 99999, check_9c84fe52b9f0_49 100000, check_9c84fe52b9f0_49 500000, check_9c84fe52b9f0_49 500001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第五十条　违反本条例第二十一条第二款规定，擅自施划、涂改停车泊位的，责令限期改正，处每泊位五百元罚款；擅自设置地桩、地锁等障碍物的，责令限期改正，处一百元以上五百元以下罚款；擅自改变、移动地桩等市政设施的，责令限期改正，处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_9c84fe52b9f0_50 := inBand 10000 50000
theorem rule_9c84fe52b9f0_50 (fen : Nat) :
    check_9c84fe52b9f0_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9c84fe52b9f0_50 9999, check_9c84fe52b9f0_50 10000, check_9c84fe52b9f0_50 50000, check_9c84fe52b9f0_50 50001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第五十二条　违反本条例第二十五条规定，户外广告门店牌匾等出现污损、破损、残缺等情况，不符合城市容貌标准，设置人未及时清洗、维修、更换或者拆除的，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9c84fe52b9f0_52 := inBand 20000 100000
theorem rule_9c84fe52b9f0_52 (fen : Nat) :
    check_9c84fe52b9f0_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9c84fe52b9f0_52 19999, check_9c84fe52b9f0_52 20000, check_9c84fe52b9f0_52 100000, check_9c84fe52b9f0_52 100001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第五十三条　违反本条例第三十一条规定，擅自拆除环境卫生收集、转运设施的，责令恢复原状或者采取其他补救措施，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9c84fe52b9f0_53 := inBand 1000000 5000000
theorem rule_9c84fe52b9f0_53 (fen : Nat) :
    check_9c84fe52b9f0_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9c84fe52b9f0_53 999999, check_9c84fe52b9f0_53 1000000, check_9c84fe52b9f0_53 5000000, check_9c84fe52b9f0_53 5000001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第五十四条　违反本条例第三十八条规定，在城市化管理区域的公共区域饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜的，责令限期处理，拒不处理的，处禽类每只十元以上五十元以下的罚款，畜类每头五十元以上一百元以下的罚款；在居民住宅楼房的阳台外、窗外以及楼顶等公共区域搭建鸽舍的，责令拆除鸽舍，处五百元以下罚款。
罚款区间 · 「十元以上五十元以下的罚款」
-/
def check_9c84fe52b9f0_54 := inBand 1000 5000
theorem rule_9c84fe52b9f0_54 (fen : Nat) :
    check_9c84fe52b9f0_54 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_9c84fe52b9f0_54 999, check_9c84fe52b9f0_54 1000, check_9c84fe52b9f0_54 5000, check_9c84fe52b9f0_54 5001) =
    (false, true, true, false) := by decide

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文
第四十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_5c2b80da91fe_41 := reached 20260101
theorem rule_5c2b80da91fe_41 (d : Nat) (h : check_5c2b80da91fe_41 d) (later : Nat) (le : d ≤ later) :
    check_5c2b80da91fe_41 later := reached_later h le
example : ¬ check_5c2b80da91fe_41 20251231 ∧ check_5c2b80da91fe_41 20260101 := by
  unfold check_5c2b80da91fe_41 reached
  decide

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文
第三十五条　有下列情形之一的，城管执法部门可以书面请求有关行政管理部门协助：
（一）独立行使执法权不能实现城市管理目的的；
（二）不能通过自行调查取得所需资料的；
（三）所需要的文书、资料、信息为其他行政管理部门所掌握，自行收集难以取得的；
（四）可以请求执法协助的其他情形。
被请求协助的行政管理部门应当履行协助义务，不得推诿或者拒绝。向有关行政管理部门调取文书、资料、信息，有关行政管理部门应当在五个工作日内予以提供；情况复杂的，经有关行政管理部门负责人批准，可以延长五个工作日。不能提供协助的，应当以书面形式及时告知城管执法部门并说明理由。
工作日数余量 · 「五个工作日内」
-/
def check_075d1a84ec31_35 := remaining .workday 5
theorem rule_075d1a84ec31_35 (used : Nat) :
    (∃ r : Int, check_075d1a84ec31_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_075d1a84ec31_35 .workday 4, check_075d1a84ec31_35 .workday 5, check_075d1a84ec31_35 .workday 6, check_075d1a84ec31_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文
第四十七条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_075d1a84ec31_47 := reached 20180101
theorem rule_075d1a84ec31_47 (d : Nat) (h : check_075d1a84ec31_47 d) (later : Nat) (le : d ≤ later) :
    check_075d1a84ec31_47 later := reached_later h le
example : ¬ check_075d1a84ec31_47 20171231 ∧ check_075d1a84ec31_47 20180101 := by
  unfold check_075d1a84ec31_47 reached
  decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文
第十九条　园林绿化行政主管部门应当加强对附属绿化工程建设质量的监督检查，并给予技术指导。
建设工程项目竣工验收后三十日内，建设单位应当将附属绿化工程的竣工资料报园林绿化行政主管部门备案。
日数余量 · 「三十日内」
-/
def check_8fc54c951ed8_19 := remaining .day 30
theorem rule_8fc54c951ed8_19 (used : Nat) :
    (∃ r : Int, check_8fc54c951ed8_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fc54c951ed8_19 .day 29, check_8fc54c951ed8_19 .day 30, check_8fc54c951ed8_19 .day 31, check_8fc54c951ed8_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文
第二十九条　为保证管线、交通设施安全使用确需修剪城市树木的，应当按照兼顾安全使用和树木正常生长的原则进行修剪，相关费用由管线、交通设施管理单位承担。
发生自然灾害，需要修剪、移植和砍伐城市树木的，相关部门可以先行处理，但应当在险情过后三个工作日内报告园林绿化行政主管部门和绿地管理单位。
工作日数余量 · 「三个工作日内」
-/
def check_8fc54c951ed8_29 := remaining .workday 3
theorem rule_8fc54c951ed8_29 (used : Nat) :
    (∃ r : Int, check_8fc54c951ed8_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_8fc54c951ed8_29 .workday 2, check_8fc54c951ed8_29 .workday 3, check_8fc54c951ed8_29 .workday 4, check_8fc54c951ed8_29 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文
第三十二条　禁止下列损害城市古树名木的行为：
（一）砍伐、损伤或者擅自迁移古树名木；
（二）损坏古树名木的标牌及保护设施；
（三）在古树名木树冠五米范围内新建、改建、扩建建筑物、构筑物，挖坑、取土、倾倒污水污物；
（四）其他损害古树名木的行为。
禁止行为 · 「禁止下列损害城市古树名木的行为：」
-/
def check_8fc54c951ed8_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8fc54c951ed8_32 (x1 x2 x3 x4 : Bool) :
    check_8fc54c951ed8_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8fc54c951ed8_32, and_assoc]
example : (check_8fc54c951ed8_32 false false false false, check_8fc54c951ed8_32 false false false true, check_8fc54c951ed8_32 true false false false) =
    (false, true, true) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文
第三十七条　违反本条例规定，有下列行为之一的，由园林绿化行政主管部门予以处罚；造成损失的，依法承担赔偿责任：
（一）违反本条例第十六条规定，建设工程项目竣工后绿地率未达到国家和地方标准的，责令限期改正；逾期不改正的，按照缺失绿地面积处以每平方米一万元以上三万元以下罚款；
（二）违反本条例第十八条规定，未达到覆土厚度要求，影响乔木正常生长的，责令限期改正；逾期不改正的，处以二万元以上十万元以下罚款；
（三）违反本条例第二十六条规定，擅自占用城市绿地的，责令恢复原状，并处以所占绿地面积每平方米一千元以上五千元以下罚款；临时占用城市绿地期满后，未按照规定期限恢复绿地的，从逾期之日起，处以每日每平方米五十元以上一百元以下罚款；
（四）违反本条例第二十七条规定，擅自砍伐、移植城市树木的，处以每株一千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8fc54c951ed8_37 := inBand 1000000 3000000
theorem rule_8fc54c951ed8_37 (fen : Nat) :
    check_8fc54c951ed8_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8fc54c951ed8_37 999999, check_8fc54c951ed8_37 1000000, check_8fc54c951ed8_37 3000000, check_8fc54c951ed8_37 3000001) =
    (false, true, true, false) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文
第三十九条　违反本条例第三十二条规定，有下列行为之一的，由园林绿化行政主管部门按照下列规定予以处罚；造成损失的，依法承担赔偿责任；情节严重构成犯罪的，由司法机关依法追究刑事责任：
（一）违反第一项规定，砍伐、损伤或者擅自迁移城市古树名木的，处以每株十万元以上五十万元以下罚款；
（二）违反第二项规定，损坏城市古树名木标牌的，处以五十元以上二百元以下罚款，损坏城市古树名木保护设施的，处以一千元以上五千元以下罚款；
（三）违反第三项、第四项规定之一的，责令限期改正或者拆除，并处以二千元以上一万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_8fc54c951ed8_39 := inBand 10000000 50000000
theorem rule_8fc54c951ed8_39 (fen : Nat) :
    check_8fc54c951ed8_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8fc54c951ed8_39 9999999, check_8fc54c951ed8_39 10000000, check_8fc54c951ed8_39 50000000, check_8fc54c951ed8_39 50000001) =
    (false, true, true, false) := by decide

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文
第二十七条　城镇居民二次供水设施运行管理单位违反本条例，有下列行为之一的，由城市综合执法部门给予警告，并处以五千元以上五万元以下的罚款：
（一）未按照规定对各类储水设备进行清洗消毒的； 
（二）未按照规定进行水质检测的； 
（三）未制定突发事件应急预案并定期组织演练的；
（四）缓报、瞒报、谎报水质突发事件或者水质信息的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_2d399d8d95c9_27 := inBand 500000 5000000
theorem rule_2d399d8d95c9_27 (fen : Nat) :
    check_2d399d8d95c9_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2d399d8d95c9_27 499999, check_2d399d8d95c9_27 500000, check_2d399d8d95c9_27 5000000, check_2d399d8d95c9_27 5000001) =
    (false, true, true, false) := by decide

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文
第三十三条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_2d399d8d95c9_33 := reached 20190601
theorem rule_2d399d8d95c9_33 (d : Nat) (h : check_2d399d8d95c9_33 d) (later : Nat) (le : d ≤ later) :
    check_2d399d8d95c9_33 later := reached_later h le
example : ¬ check_2d399d8d95c9_33 20190531 ∧ check_2d399d8d95c9_33 20190601 := by
  unfold check_2d399d8d95c9_33 reached
  decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第四十三条　违反本条例第十一条规定，排放大气污染物的企业事业单位未建立大气环境保护责任制度的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正；拒不改正的，处五万元以上二十万元以下罚款；情节严重的，可以责令限制生产、停产整治。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_69e1f0ff1adc_43 := inBand 5000000 20000000
theorem rule_69e1f0ff1adc_43 (fen : Nat) :
    check_69e1f0ff1adc_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_69e1f0ff1adc_43 4999999, check_69e1f0ff1adc_43 5000000, check_69e1f0ff1adc_43 20000000, check_69e1f0ff1adc_43 20000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第四十四条　违反本条例第十二条规定，实行排污许可重点管理和其他法定的应当披露生态环境信息的企业事业单位和其他生产经营者未按照规定公开生态环境信息的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令限制生产、停产整治，并公告上述生态环境信息。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_69e1f0ff1adc_44 := inBand 2000000 20000000
theorem rule_69e1f0ff1adc_44 (fen : Nat) :
    check_69e1f0ff1adc_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_69e1f0ff1adc_44 1999999, check_69e1f0ff1adc_44 2000000, check_69e1f0ff1adc_44 20000000, check_69e1f0ff1adc_44 20000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第四十五条　违反本条例第十五条第一款规定，煤矿未建设配套煤炭洗选设施的，由工业和信息化主管部门责令改正，处二十万元以上一百万元以下罚款；拒不改正的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十五条第二款规定，销售不符合质量标准的煤炭的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下罚款；单位燃用不符合质量标准的煤炭的，由生态环境主管部门责令改正，处货值金额一倍以上五倍以下罚款。
违反本条例第十五条第三款规定，燃用煤炭的企业未留存供煤单位提供的煤质检测报告的，由市场监督管理部门责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def check_69e1f0ff1adc_45 := inBand 20000000 100000000
theorem rule_69e1f0ff1adc_45 (fen : Nat) :
    check_69e1f0ff1adc_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_69e1f0ff1adc_45 19999999, check_69e1f0ff1adc_45 20000000, check_69e1f0ff1adc_45 100000000, check_69e1f0ff1adc_45 100000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第四十六条　违反本条例第十六条第二款规定，在禁燃区内销售国家规定的高污染燃料的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下罚款；在禁燃区内燃用国家规定的高污染燃料或者在禁燃区内新建、扩建燃用高污染燃料设施的，由生态环境主管部门没收燃用高污染燃料的设施并组织拆除，并处三万元以上二十万元以下罚款。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_69e1f0ff1adc_46 := inBand 3000000 20000000
theorem rule_69e1f0ff1adc_46 (fen : Nat) :
    check_69e1f0ff1adc_46 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_69e1f0ff1adc_46 2999999, check_69e1f0ff1adc_46 3000000, check_69e1f0ff1adc_46 20000000, check_69e1f0ff1adc_46 20000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第四十八条　违反本条例第二十二条规定，煤化工、重点有机化工等企业对无组织排放的挥发性有机物废气未进行收集和有效处理，对有组织排放的挥发性有机物废气未进行回收利用或者催化燃烧、热力焚烧的，由生态环境主管部门责令改正，处三万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_69e1f0ff1adc_48 := inBand 3000000 20000000
theorem rule_69e1f0ff1adc_48 (fen : Nat) :
    check_69e1f0ff1adc_48 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_69e1f0ff1adc_48 2999999, check_69e1f0ff1adc_48 3000000, check_69e1f0ff1adc_48 20000000, check_69e1f0ff1adc_48 20000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第四十九条　违反本条例第二十三条规定的，由生态环境主管部门、城市管理综合执法部门按照职责责令改正，处三万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_69e1f0ff1adc_49 := inBand 3000000 10000000
theorem rule_69e1f0ff1adc_49 (fen : Nat) :
    check_69e1f0ff1adc_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_69e1f0ff1adc_49 2999999, check_69e1f0ff1adc_49 3000000, check_69e1f0ff1adc_49 10000000, check_69e1f0ff1adc_49 10000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第五十条　违反本条例第二十五条第一款第一项、第三项至第五项规定的，由城市管理综合执法、水行政、交通运输或者房屋征收等主管部门按照职责责令改正，处三万元以上十万元以下罚款；拒不改正的，责令停工整治；作出处罚决定的部门可以依法按日连续处罚。
违反本条例第二十五条第二款规定的，由城市管理综合执法、水行政、交通运输或者房屋征收等主管部门按照职责分工，责令限期改正，处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_69e1f0ff1adc_50 := inBand 3000000 10000000
theorem rule_69e1f0ff1adc_50 (fen : Nat) :
    check_69e1f0ff1adc_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_69e1f0ff1adc_50 2999999, check_69e1f0ff1adc_50 3000000, check_69e1f0ff1adc_50 10000000, check_69e1f0ff1adc_50 10000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第五十一条　违反本条例第二十六条第二款规定，矿产资源勘探、开采企业未按照规定处置矿产勘探、开采废弃物，或者未整治、修复矿山及其周边自然生态环境的，由自然资源和规划主管部门责令改正，处三万元以上十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_69e1f0ff1adc_51 := inBand 3000000 10000000
theorem rule_69e1f0ff1adc_51 (fen : Nat) :
    check_69e1f0ff1adc_51 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_69e1f0ff1adc_51 2999999, check_69e1f0ff1adc_51 3000000, check_69e1f0ff1adc_51 10000000, check_69e1f0ff1adc_51 10000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第五十三条　违反本条例第三十三条第三款规定的，由城市管理综合执法部门批评教育，责令改正；拒不改正的，处五百元以上一千元以下罚款。
违反本条例第三十三条第四款规定的，由城市管理综合执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_69e1f0ff1adc_53 := inBand 50000 100000
theorem rule_69e1f0ff1adc_53 (fen : Nat) :
    check_69e1f0ff1adc_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_69e1f0ff1adc_53 49999, check_69e1f0ff1adc_53 50000, check_69e1f0ff1adc_53 100000, check_69e1f0ff1adc_53 100001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第五十四条　违反本条例第三十五条第一款规定的，由生态环境主管部门责令改正，处三千元以上二万元以下罚款；拒不改正的，责令停业整治。
违反本条例第三十五条第二款规定的，由生态环境主管部门、城市管理综合执法部门按照职责责令改正，处一万元以上五万元以下罚款；拒不改正的，责令停业整治。
违反本条例第三十五条第三款第一项、第二项、第三项规定的，由城市管理综合执法部门责令改正；拒不改正的，责令关闭，并处二万元以上十万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_69e1f0ff1adc_54 := inBand 300000 2000000
theorem rule_69e1f0ff1adc_54 (fen : Nat) :
    check_69e1f0ff1adc_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_69e1f0ff1adc_54 299999, check_69e1f0ff1adc_54 300000, check_69e1f0ff1adc_54 2000000, check_69e1f0ff1adc_54 2000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第五十五条　违反本条例第三十八条第二款规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应对措施的，由城市管理综合执法、交通运输、水行政或者其他负有大气环境保护监督管理职责的主管部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_69e1f0ff1adc_55 := inBand 2000000 10000000
theorem rule_69e1f0ff1adc_55 (fen : Nat) :
    check_69e1f0ff1adc_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_69e1f0ff1adc_55 1999999, check_69e1f0ff1adc_55 2000000, check_69e1f0ff1adc_55 10000000, check_69e1f0ff1adc_55 10000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第五十六条　违反本条例第三十九条规定，未按照规定制定重污染天气应对响应操作方案并备案的，由生态环境主管部门责令改正，处一千元以上五千元以下罚款；未按照规定及时启动重污染天气应对响应操作方案的，由生态环境主管部门责令立即改正，处一万元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_69e1f0ff1adc_56 := inBand 100000 500000
theorem rule_69e1f0ff1adc_56 (fen : Nat) :
    check_69e1f0ff1adc_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_69e1f0ff1adc_56 99999, check_69e1f0ff1adc_56 100000, check_69e1f0ff1adc_56 500000, check_69e1f0ff1adc_56 500001) =
    (false, true, true, false) := by decide

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文
第十九条　小型生产经营场所应当保障疏散通道、安全出口、消防车通道畅通。禁止下列行为：
（一）占用、堵塞、封闭疏散通道、消防车通道；
（二）在安全出口或者疏散通道上安装栅栏、广告牌等影响疏散的障碍物；
（三）在生产经营期间将安全出口上锁、遮挡；
（四）遮挡、覆盖消防安全疏散指示标志；
（五）其他影响安全疏散、妨碍消防车通行的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_ed58b16a7439_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ed58b16a7439_19 (x1 x2 x3 x4 x5 : Bool) :
    check_ed58b16a7439_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ed58b16a7439_19, and_assoc]
example : (check_ed58b16a7439_19 false false false false false, check_ed58b16a7439_19 false false false false true, check_ed58b16a7439_19 true false false false false) =
    (false, true, true) := by decide

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文
第二十七条　违反本条例第十四条第二款规定的，由住房城乡建设部门、消防救援机构按照各自职权责令限期改正；逾期不改正的，由城市管理部门或者消防救援机构处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_ed58b16a7439_27 := inBand 500000 5000000
theorem rule_ed58b16a7439_27 (fen : Nat) :
    check_ed58b16a7439_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ed58b16a7439_27 499999, check_ed58b16a7439_27 500000, check_ed58b16a7439_27 5000000, check_ed58b16a7439_27 5000001) =
    (false, true, true, false) := by decide

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文
第三十二条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_ed58b16a7439_32 := reached 20240801
theorem rule_ed58b16a7439_32 (d : Nat) (h : check_ed58b16a7439_32 d) (later : Nat) (le : d ≤ later) :
    check_ed58b16a7439_32 later := reached_later h le
example : ¬ check_ed58b16a7439_32 20240731 ∧ check_ed58b16a7439_32 20240801 := by
  unfold check_ed58b16a7439_32 reached
  decide

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文
第三十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_0f3e22b9d0dd_34 := reached 20251001
theorem rule_0f3e22b9d0dd_34 (d : Nat) (h : check_0f3e22b9d0dd_34 d) (later : Nat) (le : d ≤ later) :
    check_0f3e22b9d0dd_34 later := reached_later h le
example : ¬ check_0f3e22b9d0dd_34 20250930 ∧ check_0f3e22b9d0dd_34 20251001 := by
  unfold check_0f3e22b9d0dd_34 reached
  decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文
第三十九条　企业登记、公章刻制、首次发票申领、社会保险登记、银行开户等实行一窗受理、并行办理。对一般经营项目的企业开办，申请人提交材料齐全的，应当即时办结；不能即时办结的，应当在一个工作日内办结。
工作日数余量 · 「一个工作日内」
-/
def check_d835a1b409e5_39 := remaining .workday 1
theorem rule_d835a1b409e5_39 (used : Nat) :
    (∃ r : Int, check_d835a1b409e5_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_d835a1b409e5_39 .workday 0, check_d835a1b409e5_39 .workday 1, check_d835a1b409e5_39 .workday 2, check_d835a1b409e5_39 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文
第四十二条　通过在线政务服务平台提出申请的，政务服务有关部门或者综合政务服务机构应当在一个工作日内对申请材料进行审查，一次性告知申请人审查结果，并出具电子凭证。
推行在线联合办理机制，对依法由两个以上政务服务有关部门办理的政务服务事项，可以由综合政务服务机构或者牵头单位统一接受网上申请，其他单位网上分别办理，统一反馈办理结果。
工作日数余量 · 「一个工作日内」
-/
def check_d835a1b409e5_42 := remaining .workday 1
theorem rule_d835a1b409e5_42 (used : Nat) :
    (∃ r : Int, check_d835a1b409e5_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_d835a1b409e5_42 .workday 0, check_d835a1b409e5_42 .workday 1, check_d835a1b409e5_42 .workday 2, check_d835a1b409e5_42 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文
第五十二条　实施政务服务好差评制度，提高政务服务水平。好差评制度覆盖本市全部政务服务事项、被评价对象、服务渠道。评价和回复应当公开。
各级人民政府及其政务服务有关部门应当建立差评和投诉问题调查核实、督促整改和反馈机制。对实名差评事项，政务服务有关部门应当在一个工作日内联系核实。对于情况清楚、诉求合理的事项，立即整改；对于情况复杂、一时难以解决的事项，限期整改。整改情况及时向申请人反馈。政务服务有关部门应当对实名差评整改情况进行跟踪回访。
工作日数余量 · 「一个工作日内」
-/
def check_d835a1b409e5_52 := remaining .workday 1
theorem rule_d835a1b409e5_52 (used : Nat) :
    (∃ r : Int, check_d835a1b409e5_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_d835a1b409e5_52 .workday 0, check_d835a1b409e5_52 .workday 1, check_d835a1b409e5_52 .workday 2, check_d835a1b409e5_52 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文
第五十八条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_d835a1b409e5_58 := reached 20211201
theorem rule_d835a1b409e5_58 (d : Nat) (h : check_d835a1b409e5_58 d) (later : Nat) (le : d ≤ later) :
    check_d835a1b409e5_58 later := reached_later h le
example : ¬ check_d835a1b409e5_58 20211130 ∧ check_d835a1b409e5_58 20211201 := by
  unfold check_d835a1b409e5_58 reached
  decide

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文
第二十七条　违反本条例第十二条第二项至第四项规定，随地吐痰、便溺，乱扔塑料袋、烟蒂、纸屑、口香糖、果皮等废弃物，随意张贴、涂写、刻画，由城市管理综合执法部门处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_72fe52c6eb0c_27 := inBand 10000 100000
theorem rule_72fe52c6eb0c_27 (fen : Nat) :
    check_72fe52c6eb0c_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_72fe52c6eb0c_27 9999, check_72fe52c6eb0c_27 10000, check_72fe52c6eb0c_27 100000, check_72fe52c6eb0c_27 100001) =
    (false, true, true, false) := by decide

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文
第二十八条　违反本条例第十三条第四项、第六项规定，机动车驾驶人不按照规定礼让行人、向车辆外抛洒物品的，由公安机关交通管理部门处五十元以上二百元以下罚款。违反本条例第十三条第十一项规定，行人闯红灯、跨越道路隔离设施的，由公安机关交通管理部门处五十元罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_72fe52c6eb0c_28 := inBand 5000 20000
theorem rule_72fe52c6eb0c_28 (fen : Nat) :
    check_72fe52c6eb0c_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_72fe52c6eb0c_28 4999, check_72fe52c6eb0c_28 5000, check_72fe52c6eb0c_28 20000, check_72fe52c6eb0c_28 20001) =
    (false, true, true, false) := by decide

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文
第二十九条　违反本条例第十六条第三项规定，携犬出户未使用束犬绳（链）等安全措施的，由城市管理综合执法部门责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只。犬只伤害他人的，养犬人应当依法承担相应的法律责任。
违反本条例第十六条第四项规定，干扰他人正常生活的，由公安机关依法给予治安管理处罚；未即时清理犬只在公共场所排泄的粪便的，由城市管理综合执法部门处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_72fe52c6eb0c_29 := inBand 50000 100000
theorem rule_72fe52c6eb0c_29 (fen : Nat) :
    check_72fe52c6eb0c_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_72fe52c6eb0c_29 49999, check_72fe52c6eb0c_29 50000, check_72fe52c6eb0c_29 100000, check_72fe52c6eb0c_29 100001) =
    (false, true, true, false) := by decide

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文
第十九条　红旗渠保护范围内禁止下列行为：
（一）刻划、涂污红旗渠题词、碑刻；
（二）擅自移动、损毁保护标志或者界桩；
（三）损毁红旗渠基础设施、沿渠重点建筑物、构筑物等附属设施；
（四）向红旗渠内倾倒生活垃圾、废渣或者其他废弃物；
（五）向红旗渠内排放污水、废水；
（六）在渠体采石、取土、打桩、凿孔；
（七）开荒种地，擅自砍伐树木、破坏植被；
（八）生产、存放和擅自使用易燃易爆、放射性、腐蚀性物品；
（九）其他危害红旗渠安全的行为。
禁止行为 · 「红旗渠保护范围内禁止下列行为：」
-/
def check_b7491f1d1ecf_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_b7491f1d1ecf_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_b7491f1d1ecf_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_b7491f1d1ecf_19, and_assoc]
example : (check_b7491f1d1ecf_19 false false false false false false false false false, check_b7491f1d1ecf_19 false false false false false false false false true, check_b7491f1d1ecf_19 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文
第二十三条　违反本条例第十四条规定，擅自在红旗渠保护范围内进行建设工程或者爆破、钻探、挖掘等作业，尚不构成犯罪的，由县级以上人民政府文物主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_b7491f1d1ecf_23 := inBand 5000000 50000000
theorem rule_b7491f1d1ecf_23 (fen : Nat) :
    check_b7491f1d1ecf_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b7491f1d1ecf_23 4999999, check_b7491f1d1ecf_23 5000000, check_b7491f1d1ecf_23 50000000, check_b7491f1d1ecf_23 50000001) =
    (false, true, true, false) := by decide

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文
第二十五条　违反本条例第十七条规定，擅自变更红旗渠施工保护方案的，由文物行政部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；造成严重后果的，处二十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b7491f1d1ecf_25 := inBand 5000000 20000000
theorem rule_b7491f1d1ecf_25 (fen : Nat) :
    check_b7491f1d1ecf_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b7491f1d1ecf_25 4999999, check_b7491f1d1ecf_25 5000000, check_b7491f1d1ecf_25 20000000, check_b7491f1d1ecf_25 20000001) =
    (false, true, true, false) := by decide

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文
第二十六条　违反本条例第十八条规定，擅自利用红旗渠拍摄电影、电视、广告和其他音像资料或者举办大型活动的，由文物行政部门责令停止违法行为，可以处一万元以上五万元以下罚款；造成红旗渠损毁或者周边环境破坏的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b7491f1d1ecf_26 := inBand 1000000 5000000
theorem rule_b7491f1d1ecf_26 (fen : Nat) :
    check_b7491f1d1ecf_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b7491f1d1ecf_26 999999, check_b7491f1d1ecf_26 1000000, check_b7491f1d1ecf_26 5000000, check_b7491f1d1ecf_26 5000001) =
    (false, true, true, false) := by decide

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文
第二十七条　违反本条例第十九条规定的，按照下列规定处罚：
（一）违反第一项、第二项规定，未造成严重后果的，由文物行政部门给予警告，可以并处一百元以上二百元以下罚款；
（二）违反第三项规定的，由文物行政部门责令改正，情节较轻的，对个人可处以警告或者一百元以上一千元以下罚款；对单位可处以警告或者一千元以上一万元以下罚款；情节较重的，可处以一万元以上三万元以下罚款；造成红旗渠损毁的，依法承担民事责任；构成犯罪的，依法追究刑事责任；
（三）违反第六项规定的，由文物行政部门责令限期改正或者恢复原状，并处五百元以上一千元以下罚款；
（四）违反第七项规定的，由文物行政部门或者相关行政部门责令改正；情节严重的，处一千元以上一万元以下罚款；
（五）违反第八项规定的，由相关行政部门责令改正，拒不改正的，依法给予处罚。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_b7491f1d1ecf_27 := inBand 10000 20000
theorem rule_b7491f1d1ecf_27 (fen : Nat) :
    check_b7491f1d1ecf_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b7491f1d1ecf_27 9999, check_b7491f1d1ecf_27 10000, check_b7491f1d1ecf_27 20000, check_b7491f1d1ecf_27 20001) =
    (false, true, true, false) := by decide

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文
第二十五条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_91f45789c93e_25 := reached 20241101
theorem rule_91f45789c93e_25 (d : Nat) (h : check_91f45789c93e_25 d) (later : Nat) (le : d ≤ later) :
    check_91f45789c93e_25 later := reached_later h le
example : ¬ check_91f45789c93e_25 20241031 ∧ check_91f45789c93e_25 20241101 := by
  unfold check_91f45789c93e_25 reached
  decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第二十八条　燃气事故发生后，燃气经营者应当立即采取必要的应急处置措施，组织抢险、抢修。需要履行审批手续的，应当在险情发生后三日内向有关主管部门补办手续。
鼓励燃气经营者投保燃气安全生产责任保险。鼓励燃气用户投保燃气意外保险。
日数余量 · 「三日内」
-/
def check_d80167cab51c_28 := remaining .day 3
theorem rule_d80167cab51c_28 (used : Nat) :
    (∃ r : Int, check_d80167cab51c_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d80167cab51c_28 .day 2, check_d80167cab51c_28 .day 3, check_d80167cab51c_28 .day 4, check_d80167cab51c_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第三十二条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_d80167cab51c_32 := reached 20231001
theorem rule_d80167cab51c_32 (d : Nat) (h : check_d80167cab51c_32 d) (later : Nat) (le : d ≤ later) :
    check_d80167cab51c_32 later := reached_later h le
example : ¬ check_d80167cab51c_32 20230930 ∧ check_d80167cab51c_32 20231001 := by
  unfold check_d80167cab51c_32 reached
  decide

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文
第三十四条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_04113739a785_34 := reached 20221001
theorem rule_04113739a785_34 (d : Nat) (h : check_04113739a785_34 d) (later : Nat) (le : d ≤ later) :
    check_04113739a785_34 later := reached_later h le
example : ¬ check_04113739a785_34 20220930 ∧ check_04113739a785_34 20221001 := by
  unfold check_04113739a785_34 reached
  decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文
第十六条　在餐厨垃圾产生、投放、收集、运输、处理活动中禁止下列行为：
（一）随意倾倒、堆放、丢弃、抛撒、遗撒餐厨垃圾；
（二）使用未经无害化处理的餐厨垃圾饲喂畜禽；
（三）以餐厨垃圾为原料生产、经营食品；
（四）将餐厨垃圾排入水体、雨水管网或者污水管网；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「在餐厨垃圾产生、投放、收集、运输、处理活动中禁止下列行为：」
-/
def check_e2ec6d5a174b_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e2ec6d5a174b_16 (x1 x2 x3 x4 x5 : Bool) :
    check_e2ec6d5a174b_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e2ec6d5a174b_16, and_assoc]
example : (check_e2ec6d5a174b_16 false false false false false, check_e2ec6d5a174b_16 false false false false true, check_e2ec6d5a174b_16 true false false false false) =
    (false, true, true) := by decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文
第二十一条　违反本条例的规定，未取得服务许可，擅自从事餐厨垃圾收集、运输、处理活动的，由城市管理部门责令停止违法行为，没收违法所得，对单位处一万元以上三万元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_e2ec6d5a174b_21 := inBand 1000000 3000000
theorem rule_e2ec6d5a174b_21 (fen : Nat) :
    check_e2ec6d5a174b_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e2ec6d5a174b_21 999999, check_e2ec6d5a174b_21 1000000, check_e2ec6d5a174b_21 3000000, check_e2ec6d5a174b_21 3000001) =
    (false, true, true, false) := by decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文
第二十二条　违反本条例的规定，餐厨垃圾产生者和收集、运输、处理者未落实台账或者联单管理有关要求的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_e2ec6d5a174b_22 := inBand 100000 500000
theorem rule_e2ec6d5a174b_22 (fen : Nat) :
    check_e2ec6d5a174b_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e2ec6d5a174b_22 99999, check_e2ec6d5a174b_22 100000, check_e2ec6d5a174b_22 500000, check_e2ec6d5a174b_22 500001) =
    (false, true, true, false) := by decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文
第二十三条　违反本条例的规定，餐厨垃圾产生、收集、运输者未将餐厨垃圾交由具备资质条件的处理者进行无害化处理的，由城市管理部门责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_e2ec6d5a174b_23 := inBand 10000000 100000000
theorem rule_e2ec6d5a174b_23 (fen : Nat) :
    check_e2ec6d5a174b_23 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_e2ec6d5a174b_23 9999999, check_e2ec6d5a174b_23 10000000, check_e2ec6d5a174b_23 100000000, check_e2ec6d5a174b_23 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
