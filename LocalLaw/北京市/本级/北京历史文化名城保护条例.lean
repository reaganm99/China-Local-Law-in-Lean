import Std

/- 《北京历史文化名城保护条例》
国家库镜像公布日 2021-01-27，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京历史文化名城保护条例»

/- 原文 · 第七十条
第七十条　违反本条例第三十八条第一款规定，未履行历史建筑保护责任的，由规划和自然资源主管部门责令改正；逾期不改正的，对单位处五万元以上二十万元以下罚款，对个人处一万元以上十万元以下罚款；造成历史建筑损毁的，对单位处二十万元以上五十万元以下罚款，对个人处十万元以上二十万元以下罚款，并责令限期恢复原状，逾期不恢复原状的，指定有能力的单位代为恢复原状，所需费用由历史建筑保护责任人承担。
-/

/-- 1 号「五万元以上二十万元以下罚款」、2 号「一万元以上十万元以下罚款」、3 号「二十万元以上五十万元以下罚款」、4 号「十万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount70 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (200000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 4 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset70 (fen : Nat) :
    (amount70 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) ∧
    (amount70 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount70 3 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000) ∧
    (amount70 4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount70, decide_eq_true_eq] <;> omega

example : (amount70 1 4999999, amount70 1 5000000, amount70 1 20000000, amount70 1 20000001) =
    (false, true, true, false) := by decide
example : (amount70 2 999999, amount70 2 1000000, amount70 2 10000000, amount70 2 10000001) =
    (false, true, true, false) := by decide
example : (amount70 3 19999999, amount70 3 20000000, amount70 3 50000000, amount70 3 50000001) =
    (false, true, true, false) := by decide
example : (amount70 4 9999999, amount70 4 10000000, amount70 4 20000000, amount70 4 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十一条
第七十一条　违反本条例第三十九条第（一）项至第（四）项规定的，由规划和自然资源主管部门依照国务院《历史文化名城名镇名村保护条例》的规定处罚。
违反本条例第三十九条第（五）项规定的，依照《北京市城乡规划条例》的规定处罚。
违反本条例第三十九条第（六）项、第（七）项规定的，由规划和自然资源主管部门责令限期恢复原状；逾期不恢复原状的，可以指定有能力的单位代为恢复原状，所需费用由违法者承担；造成不利后果的，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款。
-/

/-- 1 号「五万元以上十万元以下罚款」、2 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount71 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset71 (fen : Nat) :
    (amount71 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount71 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount71, decide_eq_true_eq] <;> omega

example : (amount71 1 4999999, amount71 1 5000000, amount71 1 10000000, amount71 1 10000001) =
    (false, true, true, false) := by decide
example : (amount71 2 999999, amount71 2 1000000, amount71 2 5000000, amount71 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十二条
第七十二条　违反本条例第四十七条规定，未报批保护设计方案或者未按照批准的保护设计方案对历史建筑进行修缮的，由规划和自然资源主管部门对单位处一万元以上五万元以下罚款，对个人处五千元以上一万元以下罚款；造成不利后果的，责令限期恢复原状，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款；逾期不恢复原状的，指定有能力的单位代为恢复原状，所需费用由违法者承担。
违反本条例第四十七条规定，施工方案未经批准擅自施工或者未按照批准的施工方案施工的，由住房和城乡建设主管部门依照前款规定对施工单位进行处罚。
-/

/-- 1 号「一万元以上五万元以下罚款」、2 号「五千元以上一万元以下罚款」、3 号「五万元以上十万元以下罚款」、4 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount72 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 4 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset72 (fen : Nat) :
    (amount72 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount72 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount72 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount72 4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount72, decide_eq_true_eq] <;> omega

example : (amount72 1 999999, amount72 1 1000000, amount72 1 5000000, amount72 1 5000001) =
    (false, true, true, false) := by decide
example : (amount72 2 499999, amount72 2 500000, amount72 2 1000000, amount72 2 1000001) =
    (false, true, true, false) := by decide
example : (amount72 3 4999999, amount72 3 5000000, amount72 3 10000000, amount72 3 10000001) =
    (false, true, true, false) := by decide
example : (amount72 4 999999, amount72 4 1000000, amount72 4 5000000, amount72 4 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十三条
第七十三条　违反本条例第二十四条第二款、第四十九条第一款规定，损坏、擅自迁移、拆除历史建筑或者预先保护对象的，由规划和自然资源主管部门责令限期恢复原状，对单位处十万元以上二十万元以下罚款，对个人处五万元以上十万元以下罚款；逾期不恢复原状的，指定有能力的单位代为恢复原状，所需费用由违法者承担，对单位处二十万元以上五十万元以下罚款，对个人处十万元以上二十万元以下罚款；无法恢复原状的，处历史建筑或者预先保护对象重置价三倍至五倍罚款。
损坏、擅自迁移、拆除历史建筑造成损失的，依法承担赔偿责任；损害公共利益的，法律规定的机关和有关组织可以依法对当事人提起民事公益诉讼，追究其损害赔偿责任。
-/

/-- 1 号「十万元以上二十万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「二十万元以上五十万元以下罚款」、4 号「十万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount73 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (200000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 4 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset73 (fen : Nat) :
    (amount73 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) ∧
    (amount73 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount73 3 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000) ∧
    (amount73 4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount73, decide_eq_true_eq] <;> omega

example : (amount73 1 9999999, amount73 1 10000000, amount73 1 20000000, amount73 1 20000001) =
    (false, true, true, false) := by decide
example : (amount73 2 4999999, amount73 2 5000000, amount73 2 10000000, amount73 2 10000001) =
    (false, true, true, false) := by decide
example : (amount73 3 19999999, amount73 3 20000000, amount73 3 50000000, amount73 3 50000001) =
    (false, true, true, false) := by decide
example : (amount73 4 9999999, amount73 4 10000000, amount73 4 20000000, amount73 4 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十四条
第七十四条　违反本条例第五十二条第二款规定，擅自设置、移动、拆除或者损毁、涂改、遮挡保护标志的，由所在地的街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」、2 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount74 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset74 (fen : Nat) :
    (amount74 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount74 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount74, decide_eq_true_eq] <;> omega

example : (amount74 1 999999, amount74 1 1000000, amount74 1 5000000, amount74 1 5000001) =
    (false, true, true, false) := by decide
example : (amount74 2 99999, amount74 2 100000, amount74 2 1000000, amount74 2 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十四条
第二十四条　尚未纳入保护名录，区人民政府初步确认具有保护价值的，应当确定为预先保护对象，并自确定之日起七个工作日内向所有权人、使用人发出预先保护通知，告知其应当采取的保护措施。
任何单位和个人不得损坏、擅自迁移、拆除预先保护对象。确定为预先保护对象的，所在地的区人民政府应当在预先保护通知发出之日起两个月内向北京历史文化名城保护委员会提出将预先保护对象纳入保护名录的建议；北京历史文化名城保护委员会应当在收到建议之日起两个月内报市人民政府批准、公布。逾期未纳入的，预先保护通知自然失效。
-/

/-- 1 号「自确定之日起七个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft24 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (7 - (elapsed : Int))
  | _, _ => none

theorem notOverdue24 (elapsed : Nat) :
    ((∃ r : Int, daysLeft24 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 7) := by
  all_goals simp [daysLeft24] <;> omega

example : (daysLeft24 1 true 6, daysLeft24 1 true 7, daysLeft24 1 true 8, daysLeft24 1 false 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第二十九条
第二十九条　保护规划按照下列规定审批和备案：
（一）北京历史文化名城、老城和三山五园地区的保护规划经北京历史文化名城保护委员会审议，由市人民政府批准，报市人民代表大会常务委员会备案，北京历史文化名城保护规划还应当依法报国务院有关主管部门备案；
（二）历史文化街区、名镇、名村的保护规划经市规划和自然资源、文物主管部门组织审查，由市人民政府批准；
（三）传统村落的保护发展规划经市规划和自然资源、农业农村主管部门组织审查，由区人民政府批准，报区人民代表大会常务委员会以及市规划和自然资源、农业农村主管部门备案。
上述规划应当自批准之日起三十日内通过公共媒体向社会公布。
-/

/-- 1 号「自批准之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft29 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue29 (elapsed : Nat) :
    ((∃ r : Int, daysLeft29 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft29] <;> omega

example : (daysLeft29 1 false 29, daysLeft29 1 false 30, daysLeft29 1 false 31, daysLeft29 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京历史文化名城保护条例»


/- 《北京历史文化名城保护条例》
北京市人民代表大会 · 索引公布日 2021-01-27，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
-/

namespace LocalLaw.«北京市».«本级».«北京历史文化名城保护条例».Extra15

/- 原文
第十五条　本市以连线、成片方式对保护对象实施整体保护，对保护对象周边传统风貌、空间环境的建筑高度和建筑形态、景观视廊、生态景观以及其他相关要素实施管控。
-/

/- 历史风貌周边保护的空间和对象范围。以连线、成片方式整体保护，对周边传统风貌和空间环境的建筑高度形态、景观视廊生态景观等管控 -/
def historicSurroundingsControlled
    (aroundProtectedObject buildingHeightOrForm landscapeSightline ecologicalLandscape relatedElement : Bool) : Bool :=
  aroundProtectedObject && (buildingHeightOrForm || landscapeSightline || ecologicalLandscape || relatedElement)

theorem historicSettingIndividualElementCoverage :
    historicSurroundingsControlled true true false false false = true ∧
    historicSurroundingsControlled true false true false false = true := by decide

example : historicSurroundingsControlled true false false true false = true := by decide
example : historicSurroundingsControlled false true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京历史文化名城保护条例».Extra15
