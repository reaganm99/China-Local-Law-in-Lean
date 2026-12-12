import Std

/- 《北京市查处非法客运若干规定》
国家库镜像公布日 2018-05-31，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市查处非法客运若干规定»

/- 原文 · 第三条
第三条　禁止巡游出租汽车以外的其他车辆喷涂巡游出租汽车专用车身配色和图案标识，安装专用号牌、营运标识和设施，假冒巡游出租汽车。
违反前款规定，假冒巡游出租汽车的，由交通行政执法部门责令停止经营，没收车辆和专用营运标识、设施，有违法所得的，没收违法所得；没有违法所得或者违法所得不足2万元的，处3万元以上10万元以下罚款；违法所得2万元以上的，处违法所得2倍以上10倍以下罚款。
-/

/-- 1 号「3万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount3 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset3 (fen : Nat) :
    (amount3 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount3, decide_eq_true_eq] <;> omega

example : (amount3 1 2999999, amount3 1 3000000, amount3 1 10000000, amount3 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四条
第四条　未经许可擅自从事或者组织从事巡游出租汽车客运经营的，由交通行政执法部门、城市管理综合行政执法机关（以下统称执法部门）依照职责分工责令停止经营，扣押车辆，有违法所得的，没收违法所得；没有违法所得或者违法所得不足2万元的，处1万元以上5万元以下罚款；违法所得2万元以上的，处违法所得2倍以上10倍以下罚款；对非法安装的专用营运标识、设施，予以没收。
-/

/-- 1 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount4 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset4 (fen : Nat) :
    (amount4 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount4, decide_eq_true_eq] <;> omega

example : (amount4 1 999999, amount4 1 1000000, amount4 1 5000000, amount4 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七条
第七条　未经许可擅自从事道路运输班车客运、包车客运、旅游客运经营的，由交通行政执法部门责令停止经营，有违法所得的，没收违法所得；没有违法所得或者违法所得不足2万元的，处3万元以上10万元以下罚款；违法所得2万元以上的，处违法所得2倍以上10倍以下罚款。
-/

/-- 1 号「3万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount7 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset7 (fen : Nat) :
    (amount7 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount7, decide_eq_true_eq] <;> omega

example : (amount7 1 2999999, amount7 1 3000000, amount7 1 10000000, amount7 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八条
第八条　禁止利用摩托车、三轮车、残疾人机动轮椅车等车辆从事客运经营。具体车辆类型由市交通行政主管部门会同公安机关交通管理部门和城市管理综合行政执法机关确定，并向社会公示。
违反前款规定的，由城市管理综合行政执法机关没收车辆，没收违法所得，并可处500元以上2000元以下罚款。
-/

/-- 1 号「500元以上2000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount8 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset8 (fen : Nat) :
    (amount8 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) := by
  all_goals simp only [amount8, decide_eq_true_eq] <;> omega

example : (amount8 1 49999, amount8 1 50000, amount8 1 200000, amount8 1 200001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市查处非法客运若干规定»
