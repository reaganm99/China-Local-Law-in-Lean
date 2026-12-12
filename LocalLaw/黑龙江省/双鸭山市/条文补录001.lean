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

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第十五条　任何单位和个人不得擅自在建（构）筑物、道路、树木或者其他设施上张贴、设置横幅、标语等宣传品或者刻画、涂写。
因重大活动或者公益性活动等需要临时张贴、设置横幅、标语等宣传品的，设置人应当向城市管理部门提出申请，城市管理部门应当在受理之日起三日内批复，不予批准的应当书面通知申请人，并说明理由。
市、县（区）人民政府或者乡（镇）人民政府、街道办事处应当根据规划设置公共招贴栏，满足公众发布信息需要，并负责日常管理工作。
日数余量 · 「三日内」
-/
def check_b51ae05c5074_15 := remaining .day 3
theorem rule_b51ae05c5074_15 (used : Nat) :
    (∃ r : Int, check_b51ae05c5074_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b51ae05c5074_15 .day 2, check_b51ae05c5074_15 .day 3, check_b51ae05c5074_15 .day 4, check_b51ae05c5074_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第十九条　公民应当爱护市容环境卫生环境，不得有下列行为：
（一）随地吐痰、便溺；
（二）散发小广告，乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料包装袋等废弃物；
（三）乱倒垃圾、污水、污油、粪便等废弃物；
（四）在露天场所和垃圾收集容器内焚烧树叶、垃圾、塑料制品或者其他废弃物；
（五）未按规定的时间、地点从事露天烧烤经营；
（六）在河道范围内存放物料，倾倒垃圾、矿渣、煤灰、废弃土石料和其他废弃物；
（七）其他影响市容环境卫生的行为。
禁止行为 · 「公民应当爱护市容环境卫生环境，不得有下列行为：」
-/
def check_b51ae05c5074_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b51ae05c5074_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b51ae05c5074_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b51ae05c5074_19, and_assoc]
example : (check_b51ae05c5074_19 false false false false false false false, check_b51ae05c5074_19 false false false false false false true, check_b51ae05c5074_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第三十五条　违反本条例第十一条规定，市容环境卫生责任人未按要求履行义务的，由城市管理行政主管部门责令限期履行。逾期未履行的，处以二百元以上一千元以下罚款。
责任人为城市管理行政主管部门、街道办事处、镇人民政府的，由所在单位或者上级主管部门对直接负责的主管人员给予行政处分。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b51ae05c5074_35 := inBand 20000 100000
theorem rule_b51ae05c5074_35 (fen : Nat) :
    check_b51ae05c5074_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b51ae05c5074_35 19999, check_b51ae05c5074_35 20000, check_b51ae05c5074_35 100000, check_b51ae05c5074_35 100001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第三十六条　违反本条例第十二条第一款第一项、第二项规定，建（构）筑物不符合城市市容规划和容貌标准的，由城市管理部门会同规划主管部门，责令有关单位或个人限期改正或者拆除。逾期未改正或者未拆除的，经市或者县（区）人民政府批准，由城市管理部门组织强制拆除，对非经营性行为的，可以并处以一百元以上一千元以下罚款；对经营性行为的，可以并处以一千元以上一万元以下罚款。
违反本条例第十二条第一款第三项规定，由城市管理部门责令限期改正；逾期不改正的，处以一百元以上二百元以下罚款。
违反本条例第十二条第一款第四项规定，擅自对主要街道两侧的建筑物进行门窗改建、外部装修、搭建或者封闭阳台的，由城市管理部门责令停止违法行为、恢复原状，并处以一千元以上五千元以下的罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_b51ae05c5074_36 := inBand 10000 100000
theorem rule_b51ae05c5074_36 (fen : Nat) :
    check_b51ae05c5074_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b51ae05c5074_36 9999, check_b51ae05c5074_36 10000, check_b51ae05c5074_36 100000, check_b51ae05c5074_36 100001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第三十七条　违反第十三条规定，未经城市管理部门同意，擅自设置户外广告，影响市容的，由城市管理部门责令改正，限期拆除，可以处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b51ae05c5074_37 := inBand 50000 200000
theorem rule_b51ae05c5074_37 (fen : Nat) :
    check_b51ae05c5074_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b51ae05c5074_37 49999, check_b51ae05c5074_37 50000, check_b51ae05c5074_37 200000, check_b51ae05c5074_37 200001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第三十八条　违反第十四条第一款第一项规定的，由城市管理部门责令限期改正；逾期不改正的，处以五千元以上二万元以下罚款。
违反第十四条第一款第二项、第三项、第四项规定的，由城市管理部门责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b51ae05c5074_38 := inBand 500000 2000000
theorem rule_b51ae05c5074_38 (fen : Nat) :
    check_b51ae05c5074_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b51ae05c5074_38 499999, check_b51ae05c5074_38 500000, check_b51ae05c5074_38 2000000, check_b51ae05c5074_38 2000001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第三十九条　违反本条例第十五条第一款规定的，由城市管理部门责令清除，并处以每处二百元以上五百元以下罚款。在喷涂、刻画、张贴、标语、设置横幅的内容中公布通信工具号码的，通知通信部门按照有关规定处理。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b51ae05c5074_39 := inBand 20000 50000
theorem rule_b51ae05c5074_39 (fen : Nat) :
    check_b51ae05c5074_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b51ae05c5074_39 19999, check_b51ae05c5074_39 20000, check_b51ae05c5074_39 50000, check_b51ae05c5074_39 50001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十条　违反第十七条规定，由城市管理部门责令改正，可以处以五百元以上两千元以下的罚款；造成市政设施损害的，依法承担赔偿责任。
罚款区间 · 「五百元以上两千元以下的罚款」
-/
def check_b51ae05c5074_40 := inBand 50000 200000
theorem rule_b51ae05c5074_40 (fen : Nat) :
    check_b51ae05c5074_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b51ae05c5074_40 49999, check_b51ae05c5074_40 50000, check_b51ae05c5074_40 200000, check_b51ae05c5074_40 200001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十一条　违反第十八条规定，在市人民政府划定区域内焚烧冥币、纸元宝等迷信殡葬用品，由城市管理部门责令改正，拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b51ae05c5074_41 := inBand 5000 20000
theorem rule_b51ae05c5074_41 (fen : Nat) :
    check_b51ae05c5074_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b51ae05c5074_41 4999, check_b51ae05c5074_41 5000, check_b51ae05c5074_41 20000, check_b51ae05c5074_41 20001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十二条　违反第十九条第一款第一项、第二项规定的，由城市管理部门责令自行清除。拒不清除的，处以二十元以上一百元以下罚款。
违反第十九条第一款第三项规定，由城市管理部门责令自行清除，并处以五十元以上二百元以下罚款；情节严重的，处以二百元以上一千元以下罚款。
违反第十九条第一款第四项规定，由城市管理部门，处以五十元以上二百元以下罚款。对垃圾容器造成损毁的，责令按价赔偿。
违反第十九条第一款第五项规定，未按规定的时间、地点从事露天烧烤经营的，由城市管理部门处以二百元以上一千元以下罚款。造成地面等处环境卫生污染的，责令恢复原状，并可以暂扣其烧烤设备。
违反第十九条第一款第六项规定的，由城市管理部门责令其纠正违法行为、采取补救措施外，可以并处警告、罚款、没收违法所得；对有关责任人员，由其所在单位或者上级主管机关给予行政处分。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_b51ae05c5074_42 := inBand 2000 10000
theorem rule_b51ae05c5074_42 (fen : Nat) :
    check_b51ae05c5074_42 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_b51ae05c5074_42 1999, check_b51ae05c5074_42 2000, check_b51ae05c5074_42 10000, check_b51ae05c5074_42 10001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十四条　违反第二十二条规定第一款规定，对城市树木、花草进行擅自修剪、破坏的，由城市管理部门和林业主管部门根据市人民政府确定的职责分工，责令停止侵害，恢复原状，并处以五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_b51ae05c5074_44 := inBand 50000 100000
theorem rule_b51ae05c5074_44 (fen : Nat) :
    check_b51ae05c5074_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b51ae05c5074_44 49999, check_b51ae05c5074_44 50000, check_b51ae05c5074_44 100000, check_b51ae05c5074_44 100001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十六条　违反第二十四条第一款第一项的，由城市管理部门责令清除，并处以每处二百元以上五百元以下罚款。
违反第二十四条第一款第二项、第三项的，由城市管理部门责令改正，对单位处以一千元以上一万元以下的罚款，对个人处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b51ae05c5074_46 := inBand 20000 50000
theorem rule_b51ae05c5074_46 (fen : Nat) :
    check_b51ae05c5074_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b51ae05c5074_46 19999, check_b51ae05c5074_46 20000, check_b51ae05c5074_46 50000, check_b51ae05c5074_46 50001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十七条　违反第二十六条规定的，由城市管理部门、公安机关和生态环境主管部门根据市人民政府确定的职责分工，按照下列规定予以处罚：
（一）在商业经营活动中使用空调器、排风扇、冷却塔等可能产生环境噪声污染的设备、设施的，其边界噪声超过国家规定的环境噪声排放标准，责令改正,可以并处一百元以上一千元以下罚款；
（二）在噪声敏感建筑物集中区域使用干扰周围生活环境的音响器材的，予以警告，可以并处一百元以上五百元以下罚款；
（三）未按照本规定时间作业，干扰周围生活环境的，予以警告，可以并处三百元以上三千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_b51ae05c5074_47 := inBand 10000 100000
theorem rule_b51ae05c5074_47 (fen : Nat) :
    check_b51ae05c5074_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b51ae05c5074_47 9999, check_b51ae05c5074_47 10000, check_b51ae05c5074_47 100000, check_b51ae05c5074_47 100001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十八条　违反第二十七条第一款规定的，由城市管理部门责令改正，处以五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反第二十七条第二款规定的，由城市管理部门责令改正；拒不改正的，予以关闭，并处以一万元以上十万元以下的罚款。
违反第二十七条第三款规定的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处以五百元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b51ae05c5074_48 := inBand 500000 5000000
theorem rule_b51ae05c5074_48 (fen : Nat) :
    check_b51ae05c5074_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b51ae05c5074_48 499999, check_b51ae05c5074_48 500000, check_b51ae05c5074_48 5000000, check_b51ae05c5074_48 5000001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十九条　违反第二十八条规定的，由城市管理部门责令改正，对单位处以一万元以上十万元以下的罚款，对个人处以五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b51ae05c5074_49 := inBand 1000000 10000000
theorem rule_b51ae05c5074_49 (fen : Nat) :
    check_b51ae05c5074_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b51ae05c5074_49 999999, check_b51ae05c5074_49 1000000, check_b51ae05c5074_49 10000000, check_b51ae05c5074_49 10000001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第五十条　违反第三十条第一款第一项、第二项规定的，由城市管理部门责令改正，可以对单位处以二千元以上二万元以下的罚款，对个人处以二百元以上一千元以下的罚款。
违反第三十条第一款第三项、第四项规定的，由城市管理部门责令改正，处以二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b51ae05c5074_50 := inBand 20000 100000
theorem rule_b51ae05c5074_50 (fen : Nat) :
    check_b51ae05c5074_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b51ae05c5074_50 19999, check_b51ae05c5074_50 20000, check_b51ae05c5074_50 100000, check_b51ae05c5074_50 100001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第五十一条　违反第三十一条第二款规定的，由城市管理部门责令限期改正；逾期不改正的，责令停业，对市场管理者处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b51ae05c5074_51 := inBand 100000 1000000
theorem rule_b51ae05c5074_51 (fen : Nat) :
    check_b51ae05c5074_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b51ae05c5074_51 99999, check_b51ae05c5074_51 100000, check_b51ae05c5074_51 1000000, check_b51ae05c5074_51 1000001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第五十三条　违反第三十三条第一款第一项、第二项、第三项规定，由公安机关责令改正，对个人处以二百元罚款，对单位处以一千元罚款。
违反第三十三条第一款第四项规定，养犬人违反本条例规定未及时清理犬只排泄物的，由城市管理部门责令清除，并处以一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_b51ae05c5074_53 := inBand 10000 20000
theorem rule_b51ae05c5074_53 (fen : Nat) :
    check_b51ae05c5074_53 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b51ae05c5074_53 9999, check_b51ae05c5074_53 10000, check_b51ae05c5074_53 20000, check_b51ae05c5074_53 20001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第五十四条　违反第三十四条规定的，由城市管理部门给予警告，责令改正；拒不改正的，没收陀螺、鞭具等器具，可以并处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_b51ae05c5074_54 := inBand 5000 20000
theorem rule_b51ae05c5074_54 (fen : Nat) :
    check_b51ae05c5074_54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b51ae05c5074_54 4999, check_b51ae05c5074_54 5000, check_b51ae05c5074_54 20000, check_b51ae05c5074_54 20001) =
    (false, true, true, false) := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第五十五条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_b51ae05c5074_55 := reached 20191001
theorem rule_b51ae05c5074_55 (d : Nat) (h : check_b51ae05c5074_55 d) (later : Nat) (le : d ≤ later) :
    check_b51ae05c5074_55 later := reached_later h le
example : ¬ check_b51ae05c5074_55 20190930 ∧ check_b51ae05c5074_55 20191001 := by
  unfold check_b51ae05c5074_55 reached
  decide

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文
第十八条　有下列情形之一的，应当及时撤除道路停车泊位：
（一）道路停车影响交通安全或者妨碍行人、车辆正常通行的；
（二）妨碍市政设施安全运行的；
（三）道路周边公共停车设施已能满足停车需要的；
（四）道路停车泊位使用率过低的；
（五）因其他情形需要撤除的。
任一情形 · 「有下列情形之一的，应当及时撤除道路停车泊位：」
-/
def check_f8e95ad0b481_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f8e95ad0b481_18 (x1 x2 x3 x4 x5 : Bool) :
    check_f8e95ad0b481_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f8e95ad0b481_18, and_assoc]
example : (check_f8e95ad0b481_18 false false false false false, check_f8e95ad0b481_18 false false false false true, check_f8e95ad0b481_18 true false false false false) =
    (false, true, true) := by decide

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文
第二十八条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_f8e95ad0b481_28 := reached 20220701
theorem rule_f8e95ad0b481_28 (d : Nat) (h : check_f8e95ad0b481_28 d) (later : Nat) (le : d ≤ later) :
    check_f8e95ad0b481_28 later := reached_later h le
example : ¬ check_f8e95ad0b481_28 20220630 ∧ check_f8e95ad0b481_28 20220701 := by
  unfold check_f8e95ad0b481_28 reached
  decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文
第五十五条　常务委员会制定、修改、废止、解释的地方性法规，应当在批准后七个工作日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会备案，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
工作日数余量 · 「七个工作日内」
-/
def check_51f6c3c38542_55 := remaining .workday 7
theorem rule_51f6c3c38542_55 (used : Nat) :
    (∃ r : Int, check_51f6c3c38542_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_51f6c3c38542_55 .workday 6, check_51f6c3c38542_55 .workday 7, check_51f6c3c38542_55 .workday 8, check_51f6c3c38542_55 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第十六条　业主委员会应当在物业管理区域的显著位置向全体业主公布下列信息：
（一）业主委员会的委员、候补委员和专职工作人员的姓名、职务、联系方式等信息；
（二）管理规约、业主大会议事规则；
（三）业主大会、业主委员会的决定；
（四）物业服务合同；
（五）业主委员会工作经费、工作补贴的预算和结算情况；
（六）维修资金或者共有资金的筹集、使用、管理等情况；
（七）按照法律、法规等规定以及管理规约、业主大会议事规则的约定，应当向业主公布的其他信息。
本条第一款规定的信息有变更的，业主委员会应当自变更之日起5日内重新公布。
业主委员会应当在本市物业管理信息平台填报、更新本条第一款规定的信息，物业行政主管部门应当向业主公开相关信息。
业主委员会未按照本条规定公布相关信息的，由乡镇人民政府、街道办事处责令其限期公布，并通告全体业主。
日数余量 · 「自变更之日起5日内」
-/
def check_a18a1f7e6601_16 := remaining .day 5
theorem rule_a18a1f7e6601_16 (used : Nat) :
    (∃ r : Int, check_a18a1f7e6601_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a18a1f7e6601_16 .day 4, check_a18a1f7e6601_16 .day 5, check_a18a1f7e6601_16 .day 6, check_a18a1f7e6601_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第十七条　业主委员会任期届满30日前，应当在住宅物业所在地街道办事处、乡镇人民政府、社区居（村）民委员会的指导和监督下，由原业主委员会组织召开业主大会会议进行换届选举。
新一届业主委员会产生后5日内，原业主委员会应当将其保管的属于业主委员会和全体业主的档案资料、印章及其他财物等移交新一届业主委员会，并办理书面交接手续。不按时移交的，新一届业主委员会应当申请街道办事处、乡镇人民政府督促其移交。任期届满但未成立新一届业主委员会的，上述资料由社区居（村）民委员会就地封存、保管，待新一届业主委员会成立后，及时移交。
日数余量 · 「5日内」
-/
def check_a18a1f7e6601_17 := remaining .day 5
theorem rule_a18a1f7e6601_17 (used : Nat) :
    (∃ r : Int, check_a18a1f7e6601_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a18a1f7e6601_17 .day 4, check_a18a1f7e6601_17 .day 5, check_a18a1f7e6601_17 .day 6, check_a18a1f7e6601_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第二十二条　物业管理用房属于全体业主共有，对物业管理用房进行处分、重大修缮、变更性质或者用途的，应当经业主共同决定。
在办理房屋所有权首次登记时，建设单位应当将建筑区划内依法属于业主共有的道路、绿地、其他公共场所、共用设施和物业服务用房及其占用范围内的建设用地使用权一并申请登记为业主共有。
建设单位应当在登记后六十日内，在物业服务区域内显著位置长期公开物业服务区域的建设工程总平面图，并在图上标明或者文字辅助说明业主共有的道路、绿地、其他公共场所、共用设施和物业服务用房的位置与建筑面积。物业服务人应当对长期公开的建设工程总平面图做好相应维护管理工作。
日数余量 · 「六十日内」
-/
def check_a18a1f7e6601_22 := remaining .day 60
theorem rule_a18a1f7e6601_22 (used : Nat) :
    (∃ r : Int, check_a18a1f7e6601_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a18a1f7e6601_22 .day 59, check_a18a1f7e6601_22 .day 60, check_a18a1f7e6601_22 .day 61, check_a18a1f7e6601_22 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第三十四条　物业服务人及其工作人员在装饰装修活动中不得有下列行为：
（一）指派装饰装修企业或者强行推销装饰装修材料；
（二）索取不正当利益；
（三）无正当理由以断水、断电等方式阻止装饰装修施工；
（四）无正当理由阻止装饰装修企业人员和材料进出物业服务区域；
（五）法律、法规规定的其他禁止性行为。
禁止行为 · 「物业服务人及其工作人员在装饰装修活动中不得有下列行为：」
-/
def check_a18a1f7e6601_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a18a1f7e6601_34 (x1 x2 x3 x4 x5 : Bool) :
    check_a18a1f7e6601_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a18a1f7e6601_34, and_assoc]
example : (check_a18a1f7e6601_34 false false false false false, check_a18a1f7e6601_34 false false false false true, check_a18a1f7e6601_34 true false false false false) =
    (false, true, true) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第四十条　建设单位未按照规定向物业服务人移交物业共用部位、共用设施设备和物业建设档案资料的，由县级以上物业行政主管部门责令限期改正；逾期不改正的，予以通报，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a18a1f7e6601_40 := inBand 1000000 5000000
theorem rule_a18a1f7e6601_40 (fen : Nat) :
    check_a18a1f7e6601_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a18a1f7e6601_40 999999, check_a18a1f7e6601_40 1000000, check_a18a1f7e6601_40 5000000, check_a18a1f7e6601_40 5000001) =
    (false, true, true, false) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第四十一条　违反本条例规定，物业服务人有下列行为之一的，由县级以上物业行政主管部门按照以下规定予以处罚：
（一）未与建设单位进行前期物业承接查验的，责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；
（二）未按照规定在物业管理区域内公示物业服务相关信息或者公示信息失实的，责令限期改正；逾期不改正的，处五千元以上二万元以下罚款；
（三）违反本条例第三十条第八项规定的，责令限期改正，给予警告，并处五万元以上二十万元以下罚款；
（四）违反本条例第三十条第十一项规定的，责令限期改正，逾期不改正的，处一万元以上十万元以下罚款。
任一情形 · 「违反本条例规定，物业服务人有下列行为之一的，由县级以上物业行政主管部门按照以下规定予以处罚：」
-/
def check_a18a1f7e6601_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a18a1f7e6601_41 (x1 x2 x3 x4 : Bool) :
    check_a18a1f7e6601_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a18a1f7e6601_41, and_assoc]
example : (check_a18a1f7e6601_41 false false false false, check_a18a1f7e6601_41 false false false true, check_a18a1f7e6601_41 true false false false) =
    (false, true, true) := by decide

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文
第三十四条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_bfd708fa97c9_34 := reached 20231001
theorem rule_bfd708fa97c9_34 (d : Nat) (h : check_bfd708fa97c9_34 d) (later : Nat) (le : d ≤ later) :
    check_bfd708fa97c9_34 later := reached_later h le
example : ¬ check_bfd708fa97c9_34 20230930 ∧ check_bfd708fa97c9_34 20231001 := by
  unfold check_bfd708fa97c9_34 reached
  decide

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文
第二十五条　违反本条例规定，有下列行为之一，由县级以上生态环境主管部门责令改正，处以罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭：
（一）擅自倾倒、堆放、丢弃、遗撒煤矸石，或者未采取相应防范措施，造成煤矸石扬散、流失、渗漏或者其他环境污染的；
（二）未建立煤矸石管理台账并如实记录和提供的；
（三）贮存煤矸石未采取符合国家环境保护标准的防护措施，或者临时堆放场（库）堆放超过其储存量造成环境污染的；
（四）委托他人运输、利用、处置煤矸石，未履行本条例第十五条第一款或第二款规定的；
（五）露天筛分、焙烧煤矸石污染环境、破坏生态的。
有前款第一项行为，处所需处置费用一倍以上三倍以下的罚款，所需处置费用不足十万元的，按十万元计算；有前款第二项行为的，处五万以上二十万以下的罚款；有前款第三项、第四项、第五项行为之一，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_b9de4df9ca9e_25 := inBand 10000000 100000000
theorem rule_b9de4df9ca9e_25 (fen : Nat) :
    check_b9de4df9ca9e_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_b9de4df9ca9e_25 9999999, check_b9de4df9ca9e_25 10000000, check_b9de4df9ca9e_25 100000000, check_b9de4df9ca9e_25 100000001) =
    (false, true, true, false) := by decide

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文
第二十六条　违反本条例规定，存放煤矸石未采取防燃措施的，由生态环境等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b9de4df9ca9e_26 := inBand 1000000 10000000
theorem rule_b9de4df9ca9e_26 (fen : Nat) :
    check_b9de4df9ca9e_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b9de4df9ca9e_26 999999, check_b9de4df9ca9e_26 1000000, check_b9de4df9ca9e_26 10000000, check_b9de4df9ca9e_26 10000001) =
    (false, true, true, false) := by decide

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文
第二十四条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_deaf38dfb11d_24 := reached 20251101
theorem rule_deaf38dfb11d_24 (d : Nat) (h : check_deaf38dfb11d_24 d) (later : Nat) (le : d ≤ later) :
    check_deaf38dfb11d_24 later := reached_later h le
example : ¬ check_deaf38dfb11d_24 20251031 ∧ check_deaf38dfb11d_24 20251101 := by
  unfold check_deaf38dfb11d_24 reached
  decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文
第六条　市市容环境卫生行政主管部门应当建立投诉举报制度，接受公众对违反本条例行为的投诉和举报，依法及时处理，并在十五个工作日内将调查处理结果告知举报人或投诉人。
工作日数余量 · 「十五个工作日内」
-/
def check_0a4ac5aa7591_6 := remaining .workday 15
theorem rule_0a4ac5aa7591_6 (used : Nat) :
    (∃ r : Int, check_0a4ac5aa7591_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0a4ac5aa7591_6 .workday 14, check_0a4ac5aa7591_6 .workday 15, check_0a4ac5aa7591_6 .workday 16, check_0a4ac5aa7591_6 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文
第十六条　违反本条例规定,餐厨垃圾收集、运输、处置单位未经批准擅自停业、歇业的，由市市容环境卫生行政主管部门责令改正，对餐厨垃圾收集、运输单位可以处一万元以上三万元以下罚款；对餐厨垃圾处置单位没收违法所得，处十万元以上一百万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0a4ac5aa7591_16 := inBand 1000000 3000000
theorem rule_0a4ac5aa7591_16 (fen : Nat) :
    check_0a4ac5aa7591_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0a4ac5aa7591_16 999999, check_0a4ac5aa7591_16 1000000, check_0a4ac5aa7591_16 3000000, check_0a4ac5aa7591_16 3000001) =
    (false, true, true, false) := by decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文
第二十条　本条例自2023 年 5月1 日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_0a4ac5aa7591_20 := reached 20230501
theorem rule_0a4ac5aa7591_20 (d : Nat) (h : check_0a4ac5aa7591_20 d) (later : Nat) (le : d ≤ later) :
    check_0a4ac5aa7591_20 later := reached_later h le
example : ¬ check_0a4ac5aa7591_20 20230430 ∧ check_0a4ac5aa7591_20 20230501 := by
  unfold check_0a4ac5aa7591_20 reached
  decide

end LocalLaw.Supplement
