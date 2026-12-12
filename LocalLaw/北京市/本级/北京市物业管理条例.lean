import Std

/- 《北京市物业管理条例》
国家库镜像公布日 2024-03-29，施行日 2024-03-29
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市物业管理条例»

/- 原文 · 第九十条
第九十条　违反本条例第二十一条规定，建设单位不移交或者补齐资料的，由区住房和城乡建设或者房屋主管部门责令限期改正；逾期不改的，处五万元以上十万元以下的罚款。
-/

/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount90 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset90 (fen : Nat) :
    (amount90 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount90, decide_eq_true_eq] <;> omega

example : (amount90 1 4999999, amount90 1 5000000, amount90 1 10000000, amount90 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十一条
第九十一条　违反本条例第六十三条规定，物业服务人未按规定将物业服务合同报街道办事处、乡镇人民政府、区住房和城乡建设或者房屋主管部门备案的，由街道办事处、乡镇人民政府责令限期改正，给予警告；逾期不改的，处五千元以上一万元以下的罚款。
-/

/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount91 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset91 (fen : Nat) :
    (amount91 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount91, decide_eq_true_eq] <;> omega

example : (amount91 1 499999, amount91 1 500000, amount91 1 1000000, amount91 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十二条
第九十二条　违反本条例第六十五条第（一）项至第（六）项规定，物业服务人提供服务未遵守相关规定的，由区住房和城乡建设或者房屋主管部门给予警告，处五千元以上一万元以下的罚款；违反第（七）项规定，物业服务人泄露业主个人信息的，由公安机关依法处理；违反第（八）项规定，物业服务人未履行生活垃圾分类管理责任人责任的，由城市管理综合行政执法部门依照生活垃圾管理法律法规予以处理。
-/

/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount92 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset92 (fen : Nat) :
    (amount92 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount92, decide_eq_true_eq] <;> omega

example : (amount92 1 499999, amount92 1 500000, amount92 1 1000000, amount92 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十三条
第九十三条　违反本条例第六十六条规定，物业服务企业项目负责人未按时报到的，由街道办事处、乡镇人民政府责令限期改正；逾期不改的，处五千元以上一万元以下的罚款。
-/

/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount93 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset93 (fen : Nat) :
    (amount93 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount93, decide_eq_true_eq] <;> omega

example : (amount93 1 499999, amount93 1 500000, amount93 1 1000000, amount93 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十四条
第九十四条　违反本条例第七十条规定，物业服务人未按照规定如实公示有关信息的，由区住房和城乡建设或者房屋主管部门责令限期改正，给予警告；逾期不改的，处一千元以上五千元以下的罚款。
-/

/-- 1 号「一千元以上五千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount94 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset94 (fen : Nat) :
    (amount94 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) := by
  all_goals simp only [amount94, decide_eq_true_eq] <;> omega

example : (amount94 1 99999, amount94 1 100000, amount94 1 500000, amount94 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十五条
第九十五条　违反本条例第七十一条规定，物业服务人未建立、保存相关档案和资料的，由区住房和城乡建设或者房屋主管部门责令限期改正，处二万元以上五万元以下的罚款。
-/

/-- 1 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount95 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset95 (fen : Nat) :
    (amount95 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  all_goals simp only [amount95, decide_eq_true_eq] <;> omega

example : (amount95 1 1999999, amount95 1 2000000, amount95 1 5000000, amount95 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十七条
第九十七条　物业服务人违反本条例第七十六条第一款规定的，由区住房和城乡建设或者房屋主管部门责令限期改正；逾期不改的，对物业服务人予以通报，对拒不移交有关资料或者财物的，处一万元以上十万元以下的罚款；拒不退出物业管理区域的，自规定时间届满次日起处每日一万元的罚款。物业服务人有违反治安管理行为的，由公安机关依法给予治安管理处罚。
-/

/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount97 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset97 (fen : Nat) :
    (amount97 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount97, decide_eq_true_eq] <;> omega

example : (amount97 1 999999, amount97 1 1000000, amount97 1 10000000, amount97 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十八条
第九十八条　物业管理区域内有下列行为之一的，由有关主管部门按照下列规定予以查处：
（一）违反本条例第七十八条第二款第（一）项规定的，由区住房和城乡建设或者房屋主管部门责令限期改正，处五万元以上十万元以下的罚款；
（二）违反本条例第七十八条第二款第（二）项规定的，由区住房和城乡建设或者房屋主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下的罚款；对个人处一千元以上一万元以下的罚款；有违法所得的，责令退还违法所得；
（三）违反本条例第七十八条第二款第（三）项规定的，由城市管理综合行政执法部门依照城乡规划法律法规给予责令拆除或者回填、罚款等处罚；
（四）违反本条例第七十八条第二款第（四）项规定的，由公安机关依照治安管理处罚法律法规予以处罚；
（五）违反本条例第七十八条第二款第（五）项规定的，由消防救援机构责令改正，拒不改正的，处五百元以上五千元以下的罚款；
（六）违反本条例第七十八条第二款第（六）项规定的，由水主管部门责令限期改正，处一万元以上三万元以下的罚款；
（七）违反本条例第七十八条第二款第（七）项规定的，由公安机关给予警告，处五百元以上五千元以下的罚款；
（八）违反本条例第七十八条第二款第（八）项规定的，由公安机关责令改正，拒不改正的，处二百元以上五百元以下的罚款；
（九）违反本条例第七十八条第二款第（九）项规定的，由城市管理综合行政执法部门责令改正，拒不改正的，处五百元以上五千元以下的罚款；
（十）违反本条例第七十八条第二款第（十）项规定，占用、堵塞、封闭消防通道、疏散通道，或者损坏消防设施的，由消防救援机构责令改正，对单位处五千元以上五万元以下的罚款，对个人处五百元的罚款；占用、堵塞、封闭其他共用部位，或者损坏其他共用设施设备的，由城市管理综合行政执法部门责令改正，给予警告，对单位处二千元以上二万元以下的罚款，对个人处二百元以上五百元以下的罚款；
（十一）违反本条例第七十八条第二款第（十一）项规定的，由规划自然资源主管部门责令当事人限期改正、按照实际使用用途类型应当缴纳的土地使用权地价款数额的二倍处以罚款；情节严重的，依法无偿收回土地使用权；
（十二）违反本条例第七十八条第二款第（十二）项、第（十三）项规定的，由公安机关依照治安管理处罚法律法规予以处罚。
-/

/-- 1 号「五万元以上十万元以下的罚款」、2 号「五万元以上二十万元以下的罚款」、3 号「一千元以上一万元以下的罚款」、4 号「五百元以上五千元以下的罚款」、5 号「一万元以上三万元以下的罚款」、6 号「五百元以上五千元以下的罚款」、7 号「二百元以上五百元以下的罚款」、8 号「五百元以上五千元以下的罚款」、9 号「五千元以上五万元以下的罚款」、10 号「二千元以上二万元以下的罚款」、11 号「二百元以上五百元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount98 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 4 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 5 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 6 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 7 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | 8 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 9 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 10 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 11 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset98 (fen : Nat) :
    (amount98 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount98 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) ∧
    (amount98 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount98 4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount98 5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount98 6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount98 7 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) ∧
    (amount98 8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount98 9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount98 10 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) ∧
    (amount98 11 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp only [amount98, decide_eq_true_eq] <;> omega

example : (amount98 1 4999999, amount98 1 5000000, amount98 1 10000000, amount98 1 10000001) =
    (false, true, true, false) := by decide
example : (amount98 2 4999999, amount98 2 5000000, amount98 2 20000000, amount98 2 20000001) =
    (false, true, true, false) := by decide
example : (amount98 3 99999, amount98 3 100000, amount98 3 1000000, amount98 3 1000001) =
    (false, true, true, false) := by decide
example : (amount98 4 49999, amount98 4 50000, amount98 4 500000, amount98 4 500001) =
    (false, true, true, false) := by decide
example : (amount98 5 999999, amount98 5 1000000, amount98 5 3000000, amount98 5 3000001) =
    (false, true, true, false) := by decide
example : (amount98 6 49999, amount98 6 50000, amount98 6 500000, amount98 6 500001) =
    (false, true, true, false) := by decide
example : (amount98 7 19999, amount98 7 20000, amount98 7 50000, amount98 7 50001) =
    (false, true, true, false) := by decide
example : (amount98 8 49999, amount98 8 50000, amount98 8 500000, amount98 8 500001) =
    (false, true, true, false) := by decide
example : (amount98 9 499999, amount98 9 500000, amount98 9 5000000, amount98 9 5000001) =
    (false, true, true, false) := by decide
example : (amount98 10 199999, amount98 10 200000, amount98 10 2000000, amount98 10 2000001) =
    (false, true, true, false) := by decide
example : (amount98 11 19999, amount98 11 20000, amount98 11 50000, amount98 11 50001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十九条
第九十九条　违反本条例第八十条规定，将车位、车库提供给业主以外的其他人的，由区住房和城乡建设或者房屋主管部门责令限期改正，有违法出租所得的，责令退还违法所得，按每个违法出租车位处五千元以上一万元以下的罚款；拒不改正的，按每个违法出租车位处每月二千元的罚款。
-/

/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount99 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset99 (fen : Nat) :
    (amount99 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount99, decide_eq_true_eq] <;> omega

example : (amount99 1 499999, amount99 1 500000, amount99 1 1000000, amount99 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百条
第一百条　物业服务人违反本条例第八十八条第一款规定的，由区住房和城乡建设或者房屋主管部门责令限期改正，处二万元以上五万元以下的罚款。
-/

/-- 1 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount100 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset100 (fen : Nat) :
    (amount100 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  all_goals simp only [amount100, decide_eq_true_eq] <;> omega

example : (amount100 1 1999999, amount100 1 2000000, amount100 1 5000000, amount100 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市物业管理条例»
