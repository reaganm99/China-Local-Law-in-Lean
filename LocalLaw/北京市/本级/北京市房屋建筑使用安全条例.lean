import Std

/- 《北京市房屋建筑使用安全条例》
国家库镜像公布日 2025-11-28，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市房屋建筑使用安全条例»

/- 原文 · 第四十五条
第四十五条　违反本条例第十七条第三款规定，未配备房屋建筑安全管理人员或者未将安全检查情况如实记录的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
-/

/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 999999, amount45 1 1000000, amount45 1 3000000, amount45 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十六条
第四十六条　违反本条例第二十条第一款规定，超过设计荷载使用房屋建筑的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
违反本条例第二十条第二款规定，涉及建筑主体或者承重结构变动的装修工程，没有设计方案擅自施工的，由区住房城乡建设或者房屋主管部门责令改正，处五十万元以上一百万元以下罚款；房屋建筑使用者在装修过程中擅自变动房屋建筑主体和承重结构的，由区住房城乡建设或者房屋主管部门责令改正，处五万元以上十万元以下罚款。
违反本条例第二十条第四款规定，房屋建筑使用安全责任人出租危险房屋的，由区住房城乡建设或者房屋主管部门责令限期改正，对个人可处二千元以上一万元以下罚款，对单位可处二万元以上十万元以下罚款；逾期不改正的，改正前停止出租，对个人处一万元以上五万元以下罚款，对单位处十万元以上五十万元以下罚款。
擅自变动建筑主体和承重结构导致房屋建筑危及公共安全，构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「一万元以上三万元以下罚款」、2 号「五十万元以上一百万元以下罚款」、3 号「五万元以上十万元以下罚款」、4 号「二千元以上一万元以下罚款」、5 号「二万元以上十万元以下罚款」、6 号「一万元以上五万元以下罚款」、7 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (500000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 4 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 5 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 6 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 7 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount46 2 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000) ∧
    (amount46 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount46 4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount46 5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount46 6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount46 7 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 999999, amount46 1 1000000, amount46 1 3000000, amount46 1 3000001) =
    (false, true, true, false) := by decide
example : (amount46 2 49999999, amount46 2 50000000, amount46 2 100000000, amount46 2 100000001) =
    (false, true, true, false) := by decide
example : (amount46 3 4999999, amount46 3 5000000, amount46 3 10000000, amount46 3 10000001) =
    (false, true, true, false) := by decide
example : (amount46 4 199999, amount46 4 200000, amount46 4 1000000, amount46 4 1000001) =
    (false, true, true, false) := by decide
example : (amount46 5 1999999, amount46 5 2000000, amount46 5 10000000, amount46 5 10000001) =
    (false, true, true, false) := by decide
example : (amount46 6 999999, amount46 6 1000000, amount46 6 5000000, amount46 6 5000001) =
    (false, true, true, false) := by decide
example : (amount46 7 9999999, amount46 7 10000000, amount46 7 50000000, amount46 7 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十七条
第四十七条　违反本条例第二十八条第二款、第二十九条规定，房屋建筑使用安全责任人未按照规定进行安全评估或者安全鉴定的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
-/

/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 4999999, amount47 1 5000000, amount47 1 10000000, amount47 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十八条
第四十八条　违反本条例第三十一条规定，从事房屋建筑安全评估、安全鉴定活动的单位未按照规定备案的，由住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
-/

/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 4999999, amount48 1 5000000, amount48 1 10000000, amount48 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十九条
第四十九条　违反本条例第三十二条第一款规定，房屋安全鉴定机构未按照法律法规以及国家和本市规定的技术要求开展房屋安全评估、安全鉴定活动的，由区住房城乡建设或者房屋主管部门责令限期改正，处一万元以上三万元以下罚款，暂停承接相关业务三个月至九个月。出具虚假、结论错误的安全评估、安全鉴定报告的，由区住房城乡建设或者房屋主管部门责令限期改正，处五万元以上十万元以下罚款，暂停承接相关业务十二个月。
违反本条例第三十二条第二款规定，房屋安全鉴定机构未按照规定上传安全评估、安全鉴定报告的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款，暂停承接相关业务三个月至六个月。
-/

/-- 1 号「一万元以上三万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount49 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount49 3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 999999, amount49 1 1000000, amount49 1 3000000, amount49 1 3000001) =
    (false, true, true, false) := by decide
example : (amount49 2 4999999, amount49 2 5000000, amount49 2 10000000, amount49 2 10000001) =
    (false, true, true, false) := by decide
example : (amount49 3 999999, amount49 3 1000000, amount49 3 5000000, amount49 3 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十条
第五十条　违反本条例第三十三条规定，房屋安全鉴定机构未及时将危险房屋鉴定结论通知或者报告的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；导致房屋建筑使用安全责任人未及时履责发生事故的，处五万元以上十万元以下罚款，暂停承接相关业务十二个月。
-/

/-- 1 号「一万元以上五万元以下罚款」、2 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount50 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 999999, amount50 1 1000000, amount50 1 5000000, amount50 1 5000001) =
    (false, true, true, false) := by decide
example : (amount50 2 4999999, amount50 2 5000000, amount50 2 10000000, amount50 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十一条
第五十一条　违反本条例第三十四条第二款规定，使用危险房屋用于生产经营、公益事业等活动的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。安全生产相关法律法规另有规定的，从其规定。
-/

/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 4999999, amount51 1 5000000, amount51 1 10000000, amount51 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十五条
第三十五条　区住房城乡建设或者房屋主管部门应当自收到房屋安全鉴定机构报送的危险房屋信息之日起三日内，向房屋建筑使用安全责任人制发危险房屋解危提示函，提示其按照房屋建筑安全鉴定报告的处理建议进行解危，并及时将危险房屋信息告知房屋建筑所在地乡镇人民政府、街道办事处，用于生产经营、公益事业等活动的，同时告知有关行业主管部门。
乡镇人民政府、街道办事处应当协助有关部门督促、协调房屋建筑使用安全责任人采取解危治理措施；有关行业主管部门应当督促、协调房屋建筑使用安全责任人采取解危治理措施。
-/

/-- 1 号「自收到房屋安全鉴定机构报送的危险房屋信息之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft35 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue35 (elapsed : Nat) :
    ((∃ r : Int, daysLeft35 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  all_goals simp [daysLeft35] <;> omega

example : (daysLeft35 1 false 2, daysLeft35 1 false 3, daysLeft35 1 false 4, daysLeft35 1 true 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市房屋建筑使用安全条例»


/- 《北京市房屋建筑使用安全条例》
北京市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
-/

namespace LocalLaw.«北京市».«本级».«北京市房屋建筑使用安全条例».Extra11

/- 原文
第十一条　本市加强与国家机关、中央在京单位、军队的协同对接，强化服务保障，配合做好相关房屋建筑使用安全管理工作。
-/

/- 房屋使用安全行政协作。北京市与国家机关、中央在京单位及军队协同，配合房屋建筑安全管理 -/
def beijingHousingSafetyCoordination (beijingMunicipalAuthority stateOrgan centralBeijingUnit militaryPartner buildingUseSafety : Bool) : Bool :=
  beijingMunicipalAuthority && (stateOrgan || centralBeijingUnit || militaryPartner) && buildingUseSafety

theorem beijingHousingSafetyCoordinationBoundary :
    beijingHousingSafetyCoordination true true true true true = true ∧ beijingHousingSafetyCoordination true true true true false = false := by decide

example : beijingHousingSafetyCoordination true true true true true = true := by decide
example : beijingHousingSafetyCoordination true true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市房屋建筑使用安全条例».Extra11
