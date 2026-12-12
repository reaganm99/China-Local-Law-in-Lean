import Std

/- 《北京市地方金融监督管理条例》
国家库镜像公布日 2021-04-16，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市地方金融监督管理条例»

/- 原文 · 第四十六条
第四十六条　违反本条例第十一条第三款规定，未经批准设立地方金融组织，或者从事、变相从事地方金融组织业务活动的，由市地方金融监督管理部门予以取缔或者责令停止经营，没收违法所得，违法所得五十万元以上的，处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五十万元的，处五十万元以上三百万元以下的罚款。
-/

/-- 1 号「五十万元以上三百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500000 * 100 ≤ fen ∧ fen ≤ 3000000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 250000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 49999999, amount46 1 50000000, amount46 1 300000000, amount46 1 300000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十七条
第四十七条　违反本条例第十三条规定，地方金融组织对相关事项未按照规定报经审批的，由市地方金融监督管理部门责令限期改正，处十万元以上五十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，吊销其经营许可证或者其他审批文件。
-/

/-- 1 号「十万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 9999999, amount47 1 10000000, amount47 1 50000000, amount47 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十八条
第四十八条　违反本条例第十四条规定，地方金融组织对相关事项未按照规定报经备案的，由市地方金融监督管理部门责令限期改正；逾期不改正的，处五万元以上二十万元以下的罚款；情节严重的，责令停业整顿。
-/

/-- 1 号「五万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 4999999, amount48 1 5000000, amount48 1 20000000, amount48 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十九条
第四十九条　违反本条例第十五条第二款规定，未经登记在名称或者经营范围中使用金融业务活动特征字样的，由市地方金融监督管理部门责令限期改正，没收违法所得，违法所得五万元以上的，处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五万元的，处五万元以上二十万元以下的罚款。
-/

/-- 1 号「五万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 4999999, amount49 1 5000000, amount49 1 20000000, amount49 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十条
第五十条　违反本条例第十六条第一款规定，地方金融组织未遵守国家规定的业务经营和监督管理规则的，由市地方金融监督管理部门责令限期改正；逾期不改正的，处十万元以上一百万元以下的罚款，并可以责令停业整顿；情节严重的，吊销其经营许可证或者其他审批文件。
-/

/-- 1 号「十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 9999999, amount50 1 10000000, amount50 1 100000000, amount50 1 100000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十一条
第五十一条　违反本条例规定，地方金融组织有下列行为之一的，由市地方金融监督管理部门责令限期改正，没收违法所得，违法所得十万元以上的，处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足十万元的，处十万元以上五十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，吊销其经营许可证或者其他审批文件：
（一）违反本条例第十二条第二款规定，超越经营范围从事金融业务活动，出租、出借或者变相出租、出借金融业务活动经营许可证或者其他审批文件的；
（二）违反本条例第二十条第一款规定，未依法保障金融消费者知情、自主选择等权益的；
（三）违反本条例第二十一条规定开展营销宣传的。
-/

/-- 1 号「十万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 9999999, amount51 1 10000000, amount51 1 50000000, amount51 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十二条
第五十二条　违反本条例第十七条第二款规定，地方金融组织未及时报告其发生重大风险事件的，或者违反本条例第二十八条规定，地方金融组织未按照要求报送有关材料或者有关材料不真实、准确、完整的，由市地方金融监督管理部门责令限期改正，处五万元以上二十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，吊销其经营许可证或者其他审批文件。
-/

/-- 1 号「五万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount52 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset52 (fen : Nat) :
    (amount52 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount52, decide_eq_true_eq] <;> omega

example : (amount52 1 4999999, amount52 1 5000000, amount52 1 20000000, amount52 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十三条
第五十三条　违反本条例第三十条第二款规定，相关人员拒绝或者拖延监管谈话，或者未如实回答监管谈话事项，由市地方金融监督管理部门责令限期改正，可以处一万元以上五万元以下的罚款；情节严重的，可以处一定期限的市场禁入。
-/

/-- 1 号「一万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 999999, amount53 1 1000000, amount53 1 5000000, amount53 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十五条
第五十五条　市地方金融监督管理部门依据本条例对地方金融组织给予行政处罚的，根据具体情形，可以同时对负有直接责任的法定代表人、董事、监事、高级管理人员和其他直接责任人员处以罚款，没收违法所得，违法所得五万元以上的，处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足五万元的，处一万元以上五万元以下的罚款；情节严重的，可以处一定期限的市场禁入。
-/

/-- 1 号「一万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 999999, amount55 1 1000000, amount55 1 5000000, amount55 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市地方金融监督管理条例»
