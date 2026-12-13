import Std

/- 《北京市院前医疗急救服务条例》
国家库镜像公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市院前医疗急救服务条例»

/- 原文 · 第五十二条
第五十二条　院前医疗急救机构违反本条例第十八条第一款，拒不配合日常监督检查和定期考核的，由市或者区卫生健康部门责令改正，处三万元以上五万元以下罚款，并根据情节对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/-- 1 号「三万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount52 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset52 (fen : Nat) :
    (amount52 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) := by
  all_goals simp only [amount52, decide_eq_true_eq] <;> omega

example : (amount52 1 2999999, amount52 1 3000000, amount52 1 5000000, amount52 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十四条
第五十四条　急救人员违反本条例第二十一条、第二十三条，提供服务不符合规定的，由市或者区卫生健康部门责令改正，并可对院前医疗急救机构处一万元以上三万元以下罚款；造成严重后果的，并对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 999999, amount54 1 1000000, amount54 1 3000000, amount54 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十五条
第五十五条　院前医疗急救机构违反本条例第二十二条，不按照规定转运患者的，由市或者区卫生健康部门责令改正，并处一万元以上三万元以下罚款；造成严重后果的，处三万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/-- 1 号「一万元以上三万元以下罚款」、2 号「三万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount55 2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 999999, amount55 1 1000000, amount55 1 3000000, amount55 1 3000001) =
    (false, true, true, false) := by decide
example : (amount55 2 2999999, amount55 2 3000000, amount55 2 10000000, amount55 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十六条
第五十六条　院内医疗急救机构违反本条例第二十三条、第二十四条，不按照规定与院前医疗急救机构交接急、危、重患者信息或者拒不接收院前医疗急救机构转运的急、危、重患者的，由市或者区卫生健康部门处一万元以上五万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 999999, amount56 1 1000000, amount56 1 5000000, amount56 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十七条
第五十七条　院前医疗急救机构违反本条例第二十五条第二款，停业、中断服务前未按照规定报告的，由市或者区卫生健康部门处一万元以上五万元以下罚款；造成严重后果的，并对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 999999, amount57 1 1000000, amount57 1 5000000, amount57 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十八条
第五十八条　院前医疗急救机构及其工作人员违反本条例第二十八条第一款规定，使用院前救护车从事院前医疗急救服务以外其他活动的，由市或者区卫生健康部门责令改正，并可处五千元以上三万元以下罚款；造成严重后果的，并对直接负责的主管人员和其他直接责任人员依法给予处分。
任何单位或者个人违反本条例第二十八条第二款规定，擅自配置、使用院前救护车或者使用假院前救护车提供院前医疗急救服务的，由区卫生健康部门予以取缔，没收违法所得及其药品、器械，并处五万元以上十万元以下罚款；非法安装警报器、标志灯具的，由公安机关交通管理部门依法强制拆除、收缴，并处罚款。
-/

/-- 1 号「五千元以上三万元以下罚款」、2 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000) ∧
    (amount58 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 499999, amount58 1 500000, amount58 1 3000000, amount58 1 3000001) =
    (false, true, true, false) := by decide
example : (amount58 2 4999999, amount58 2 5000000, amount58 2 10000000, amount58 2 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市院前医疗急救服务条例»


/- 《北京市院前医疗急救服务条例》
北京市人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
-/

namespace LocalLaw.«北京市».«本级».«北京市院前医疗急救服务条例».Extra29

/- 原文
第二十九条　院前医疗急救机构应当为有需要的急、危、重患者提供搬抬服务，患者家属和现场相关人员应当予以配合。
-/

/- 搬抬服务与协助义务。院前急救机构应为需要搬抬的急危重患者提供服务，家属及现场相关人员配合 -/
def prehospitalPatientMovementService (prehospitalService urgentCriticalOrSeverePatient movementAssistanceNeeded : Bool) : Bool :=
  prehospitalService && urgentCriticalOrSeverePatient && movementAssistanceNeeded

theorem prehospitalPatientMovementServiceBoundary :
    prehospitalPatientMovementService true true true = true ∧ prehospitalPatientMovementService true true false = false := by decide

example : prehospitalPatientMovementService true true true = true := by decide
example : prehospitalPatientMovementService true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市院前医疗急救服务条例».Extra29
