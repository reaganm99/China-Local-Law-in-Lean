import Std

/- 《北京市机动车和非道路移动机械排放污染防治条例》
国家库镜像公布日 2020-01-17，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市机动车和非道路移动机械排放污染防治条例»

/- 原文 · 第三十六条
第三十六条　违反本条例第十二条第一款规定的，由生态环境部门责令改正，处五千元以上一万元以下罚款。
违反本条例第十二条第二款规定的，由市生态环境部门责令改正，处每辆车或者每台非道路移动机械一万元罚款。
-/

/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 499999, amount36 1 500000, amount36 1 1000000, amount36 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十八条
第三十八条　违反本条例第十五条第一款规定，驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚，并责令在十个工作日内对机动车进行维修并复检。
违反本条例第十六条第一款规定，逾期未按照规定进行维修并复检合格，又驾驶机动车上道路行驶的，由公安机关交通管理部门对机动车所有人或者驾驶人处三千元以上五千元以下罚款，可以暂扣机动车行驶证；经维修复检合格的，及时发还机动车行驶证。
-/

/-- 1 号「三千元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 299999, amount38 1 300000, amount38 1 500000, amount38 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十九条
第三十九条　违反本条例第十七条规定，城市公交、道路运输、环卫、邮政、快递、出租车等企业事业单位和其他生产经营者有下列情形之一的，生态环境部门对其直接负责的主管人员和其他直接责任人员分别处一万元以上五万元以下罚款：
（一）本单位注册车辆二十辆以上，在一个自然年内经排放检验不合格的车辆数量超过注册车辆数量百分之十的；
（二）同一辆车因不符合排放标准在一个自然年内受到罚款处罚五次以上的。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 999999, amount39 1 1000000, amount39 1 5000000, amount39 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十一条
第四十一条　违反本条例第二十条第一项、第二项规定的，由市场监督管理部门责令改正，处五万元以上二十万元以下罚款；违反第三项至第七项规定的，由生态环境部门责令停止违法行为，限期改正，处五万元以上十万元以下罚款；情节严重的，由市场监督管理部门取消其检验资格。
-/

/-- 1 号「五万元以上二十万元以下罚款」、2 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) ∧
    (amount41 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 4999999, amount41 1 5000000, amount41 1 20000000, amount41 1 20000001) =
    (false, true, true, false) := by decide
example : (amount41 2 4999999, amount41 2 5000000, amount41 2 10000000, amount41 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十四条
第四十四条　违反本条例第二十四条第一项、第二项规定的，由交通部门责令改正，处一万元以上十万元以下罚款；情节严重的，责令停业整顿。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 999999, amount44 1 1000000, amount44 1 10000000, amount44 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十六条
第四十六条　违反本条例第二十八条规定，在监督检查中，当事人以拒绝执法人员进入现场或者拖延、围堵、滞留执法人员等方式阻扰监督检查的，由生态环境部门或者其他负有监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
-/

/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 1999999, amount46 1 2000000, amount46 1 20000000, amount46 1 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市机动车和非道路移动机械排放污染防治条例»
