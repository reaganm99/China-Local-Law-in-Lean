import Std

/- 《北京市禁毒条例》
国家库镜像公布日 2021-07-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市禁毒条例»

/- 原文 · 第四十五条
第四十五条　违反本条例第十八条第一款规定，在食品和食品添加剂中添加毒品原植物、种子、幼苗或者其他含有毒品成分的物质的，依照《中华人民共和国食品安全法》相关规定给予行政处罚。
违反本条例第十八条第二款规定，在商业广告中使用含有毒品、毒品原植物的文字、图案等元素的，由市场监督管理部门责令停止发布广告，对广告主处二十万元以上一百万元以下的罚款，情节严重的，由广告审查机关撤销广告审查批准文件、一年内不受理其广告审查申请；对广告经营者、广告发布者，由市场监督管理部门没收广告费用，处二十万元以上一百万元以下的罚款。在商标中使用含有毒品、毒品原植物的文字、图案等元素的，由市场监督管理部门予以制止，限期改正，并可以予以通报，违法经营额五万元以上的，可以处违法经营额百分之二十以下的罚款，没有违法经营额或者违法经营额不足五万元的，可以处一万元以下的罚款。
-/

/-- 1 号「二十万元以上一百万元以下的罚款」、2 号「二十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount45 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 19999999, amount45 1 20000000, amount45 1 100000000, amount45 1 100000001) =
    (false, true, true, false) := by decide
example : (amount45 2 19999999, amount45 2 20000000, amount45 2 100000000, amount45 2 100000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十六条
第四十六条　违反本条例第二十条规定，有关单位未按照国家要求建立可用于制造毒品或者鉴定毒品的重点仪器设备信息登记制度，或者未如实记录仪器设备的购置、销售、租赁、使用等情况的，由公安机关责令改正，给予警告；造成严重后果的，处一万元以上五万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 999999, amount46 1 1000000, amount46 1 5000000, amount46 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十八条
第四十八条　违反本条例第二十五条第一款规定，有关场所的经营者、管理者未落实禁毒防范措施、建立巡查制度的，由公安机关责令改正，给予警告；发现场所内有毒品违法犯罪活动未向公安机关报告的，由公安机关给予警告，并处一万元以上五万元以下罚款，情节严重的，责令停业整顿三至六个月。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 999999, amount48 1 1000000, amount48 1 5000000, amount48 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十九条
第四十九条　违反本条例第二十七条规定，有关单位未建立驾驶人员、教练员涉毒筛查制度的，由公安机关责令改正，给予警告；发现驾驶人员、教练员有吸食、注射毒品行为未采取停止驾驶措施并向相关部门报告的，由公安机关给予警告，并处一万元以上五万元以下罚款，情节严重的，责令停业整顿三至六个月。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 999999, amount49 1 1000000, amount49 1 5000000, amount49 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市禁毒条例»


/- 《北京市禁毒条例》
北京市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
-/

namespace LocalLaw.«北京市».«本级».«北京市禁毒条例».Extra3

/- 原文
第三条　本市禁毒工作贯彻预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，实行党委领导、政府负责、社会协同、公众参与、科技支撑的工作机制。
本市将禁毒工作纳入平安建设和精神文明建设内容。
-/

/- 治理机制及平安文明建设。实行党委领导、政府负责、社会协同、公众参与和科技支撑并纳入平安建设和精神文明建设 -/
def drugControlGovernanceFramework (partyLeadership governmentResponsibility socialCoordination publicParticipation scientificSupport includedInSafetyAndCivilizationPrograms : Bool) : Bool :=
  partyLeadership && governmentResponsibility && socialCoordination && publicParticipation && scientificSupport && includedInSafetyAndCivilizationPrograms

theorem drugControlGovernanceFrameworkBoundary :
    drugControlGovernanceFramework true true true true true true = true ∧ drugControlGovernanceFramework true true true true true false = false := by decide

example : drugControlGovernanceFramework true true true true true true = true := by decide
example : drugControlGovernanceFramework true true true true true false = false := by decide

/- 原文
第九条　本市加强与天津市、河北省等周边省市以及其他省、自治区、直辖市的禁毒信息交流和共享，依法开展禁毒执法合作。
-/

/- 跨省信息交流和执法合作。北京与天津河北及其他省区市交流共享禁毒信息，依法开展执法合作 -/
def interregionalDrugControlCooperation (coveredProvincialPartner informationExchangeAndSharing lawfulEnforcementCooperation : Bool) : Bool :=
  coveredProvincialPartner && informationExchangeAndSharing && lawfulEnforcementCooperation

theorem interregionalDrugControlCooperationBoundary :
    interregionalDrugControlCooperation true true true = true ∧ interregionalDrugControlCooperation true true false = false := by decide

example : interregionalDrugControlCooperation true true true = true := by decide
example : interregionalDrugControlCooperation true true false = false := by decide

/- 原文
第十八条　禁止在食品和食品添加剂中添加《中华人民共和国禁毒法》规定的毒品原植物及其种子、幼苗或者其他含有毒品成分的物质。
禁止在商业广告和商标中使用含有毒品、毒品原植物的文字、图案等元素。
-/

/- 食品及商业标识的禁止范围。食品和食品添加剂不得添加条列受管制物质，商业广告商标不得使用条示文字图案元素 -/
def controlledElementsProhibited (food foodAdditive addsControlledSubstance commercialAdvertisement trademark usesProhibitedElement : Bool) : Bool :=
  ((food || foodAdditive) && addsControlledSubstance) || ((commercialAdvertisement || trademark) && usesProhibitedElement)

theorem controlledElementsProhibitedBoundary :
    controlledElementsProhibited true true true true true true = true ∧ controlledElementsProhibited true true false true true false = false := by decide

example : controlledElementsProhibited true true true true true true = true := by decide
example : controlledElementsProhibited true true false true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市禁毒条例».Extra3
