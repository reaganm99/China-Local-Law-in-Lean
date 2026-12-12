import Std

/- 《北京市道路运输条例》
国家库镜像公布日 2021-09-24，施行日 2021-09-24
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市道路运输条例»

/- 原文 · 第五十五条
第五十五条　违反本条例的规定，未经许可擅自从事客运经营或者货运经营的，由道路运输管理机构责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足二万元的，处三万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「三万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 2999999, amount55 1 3000000, amount55 1 10000000, amount55 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十六条
第五十六条　违反本条例的规定，未经许可擅自从事道路运输场站经营的，由道路运输管理机构责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足一万元的，处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 1999999, amount56 1 2000000, amount56 1 5000000, amount56 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十九条
第五十九条　违反本条例的规定，客运经营者有下列情形之一的，由道路运输管理机构责令改正，处一千元以上三千元以下的罚款；严重影响客运市场秩序的，由原许可机关吊销道路运输经营许可证：
（一）强迫旅客乘车、甩客或者转由他人运送的；
（二）班线客运经营者违反统一售票制度擅自在站外组织客源的；
（三）班线客运经营者不按照许可的线路、场站或者核准的经营范围、班次和时间运营的；
（四）班线客运经营者站外上客或者沿途揽客的；
（五）班线客运经营者未经批准擅自停业或者歇业的；
（六）包车客运经营者承运包车合同之外的旅客的；
（七）跨省市客运的运营线路一端不在车籍所在地的。
-/

/-- 1 号「一千元以上三千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) := by
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 99999, amount59 1 100000, amount59 1 300000, amount59 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十条
第六十条　违反本条例的规定，道路运输场站经营者允许非法的道路运输经营者或者车辆进站从事经营活动的，由道路运输管理机构责令改正，处一万元以上三万元以下的罚款。
-/

/-- 1 号「一万元以上三万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 999999, amount60 1 1000000, amount60 1 3000000, amount60 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十二条
第六十二条　违反本条例的规定，道路运输货运代理经营者将受理的货物运输业务交给不具有相应合法资格的货运经营者承运的，由道路运输管理机构责令改正，处一千元以上三千元以下的罚款。
-/

/-- 1 号「一千元以上三千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount62 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset62 (fen : Nat) :
    (amount62 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) := by
  all_goals simp only [amount62, decide_eq_true_eq] <;> omega

example : (amount62 1 99999, amount62 1 100000, amount62 1 300000, amount62 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十三条
第六十三条　违反本条例的规定，机动车维修经营者有下列情形之一的，由道路运输管理机构责令改正；逾期未改正的，处二千元以上五千元以下的罚款；严重侵犯消费者合法权益的，由道路运输管理机构处五日以上十五日以下的停业整顿：
（一）未按照规定执行机动车配件采购、检验、使用和公示制度的；
（二）未按照规定分项计算工时费、材料费或者将结算清单交付托修方的；
（三）使用的机动车维修设备不符合国家和本市相关标准的。
-/

/-- 1 号「二千元以上五千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 199999, amount63 1 200000, amount63 1 500000, amount63 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十四条
第三十四条　道路运输货运代理经营者和机动车综合性能检测机构，应当依法办理工商、税务登记手续；自取得营业执照之日起十五日内持相关登记证件向所在地的道路运输管理机构备案，并接受备案机构的监督管理；备案信息发生变更的，应当自变更之日起十五日内向原备案机构办理变更备案手续。
国家另有规定的，按照国家规定执行。
-/

/-- 1 号「自取得营业执照之日起十五日内」、2 号「自变更之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft34 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | 2, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue34 (elapsed : Nat) :
    ((∃ r : Int, daysLeft34 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) ∧
    ((∃ r : Int, daysLeft34 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft34] <;> omega

example : (daysLeft34 1 false 14, daysLeft34 1 false 15, daysLeft34 1 false 16, daysLeft34 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft34 2 false 14, daysLeft34 2 false 15, daysLeft34 2 false 16, daysLeft34 2 true 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市道路运输条例»
