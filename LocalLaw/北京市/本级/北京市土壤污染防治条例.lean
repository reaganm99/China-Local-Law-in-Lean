import Std

/- 《北京市土壤污染防治条例》
国家库镜像公布日 2022-09-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市土壤污染防治条例»

/- 原文 · 第四十七条
第四十七条　违反本条例第十七条第一款规定，将污泥及相关产品、厨余垃圾用于种植食用农产品的，由区农业农村、园林绿化部门依据职责责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 999999, amount47 1 1000000, amount47 1 10000000, amount47 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十八条
第四十八条　违反本条例第二十三条第二款、第二十六条第二款、第二十七条第三款规定，有下列行为之一的，由生态环境部门责令改正，处以罚款；拒不改正的，责令停产整治：
（一）土壤污染重点监管单位未建立土壤和地下水污染防治制度的；
（二）土壤和地下水存在污染迹象或者污染物含量呈现上升趋势，土壤污染重点监管单位未采取移除污染源、防止污染扩散等措施，或者相关处置情况未及时报区生态环境部门的；
（三）埋地储罐的所有者或者运营者未向区生态环境部门报告或者更新储存含有毒有害物质埋地储罐的基本信息的；
（四）埋地储罐的所有者或者运营者发现物料泄漏或者地下水受到污染，未及时妥善处置的；
（五）金矿等尾矿库运营、管理单位未按照规定开展环境风险评估，并将评估报告报区生态环境部门的。
有前款规定行为之一的，处二万元以上二十万元以下罚款；有前款第二项、第四项规定行为之一，造成严重后果的，处二十万元以上二百万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」、2 号「二十万元以上二百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 2000000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount48 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 1999999, amount48 1 2000000, amount48 1 20000000, amount48 1 20000001) =
    (false, true, true, false) := by decide
example : (amount48 2 19999999, amount48 2 20000000, amount48 2 200000000, amount48 2 200000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十九条
第四十九条　违反本条例第二十四条第二款规定，未按照国家有关技术规范完成土壤环境现状调查的，由区生态环境部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，处二十万元以上一百万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」、2 号「二十万元以上一百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount49 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 1999999, amount49 1 2000000, amount49 1 20000000, amount49 1 20000001) =
    (false, true, true, false) := by decide
example : (amount49 2 19999999, amount49 2 20000000, amount49 2 100000000, amount49 2 100000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十条
第五十条　违反本条例第三十四条规定，未对污染物含量超过建设用地土壤污染风险管控标准筛选值的土壤采取风险防范措施的，由生态环境部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 999999, amount50 1 1000000, amount50 1 5000000, amount50 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十一条
第五十一条　违反本条例第三十六条第一款规定，土地使用权人未按照规定进行土壤污染状况调查的，由生态环境部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，处二十万元以上一百万元以下罚款，并委托他人代为履行，所需费用由土地使用权人承担；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」、2 号「二十万元以上一百万元以下罚款」、3 号「五千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount51 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount51 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 1999999, amount51 1 2000000, amount51 1 20000000, amount51 1 20000001) =
    (false, true, true, false) := by decide
example : (amount51 2 19999999, amount51 2 20000000, amount51 2 100000000, amount51 2 100000001) =
    (false, true, true, false) := by decide
example : (amount51 3 499999, amount51 3 500000, amount51 3 2000000, amount51 3 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十二条
第五十二条　违反本条例第三十七条规定，开工建设与土壤污染风险管控和修复无关的项目的，由生态环境部门责令改正，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。
-/

/-- 1 号「十万元以上五十万元以下罚款」、2 号「五十万元以上一百万元以下罚款」、3 号「五千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount52 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (500000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset52 (fen : Nat) :
    (amount52 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) ∧
    (amount52 2 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000) ∧
    (amount52 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount52, decide_eq_true_eq] <;> omega

example : (amount52 1 9999999, amount52 1 10000000, amount52 1 50000000, amount52 1 50000001) =
    (false, true, true, false) := by decide
example : (amount52 2 49999999, amount52 2 50000000, amount52 2 100000000, amount52 2 100000001) =
    (false, true, true, false) := by decide
example : (amount52 3 499999, amount52 3 500000, amount52 3 2000000, amount52 3 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十三条
第五十三条　违反本条例第三十九条规定，土壤污染责任人未按照规定将风险管控、修复方案向区生态环境部门备案的，由区生态环境部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 999999, amount53 1 1000000, amount53 1 5000000, amount53 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十四条
第五十四条　违反本条例第四十一条第一款规定，修复实施单位未遵守有关规定转运污染土壤的，由生态环境部门责令改正，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。
-/

/-- 1 号「十万元以上五十万元以下罚款」、2 号「五十万元以上一百万元以下罚款」、3 号「五千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (500000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) ∧
    (amount54 2 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000) ∧
    (amount54 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 9999999, amount54 1 10000000, amount54 1 50000000, amount54 1 50000001) =
    (false, true, true, false) := by decide
example : (amount54 2 49999999, amount54 2 50000000, amount54 2 100000000, amount54 2 100000001) =
    (false, true, true, false) := by decide
example : (amount54 3 499999, amount54 3 500000, amount54 3 2000000, amount54 3 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十五条
第五十五条　违反本条例第四十二条第三款规定，土壤污染责任人、土地使用权人未按照承诺的时限和措施完成转运污染土壤处置的，由生态环境部门责令改正，处未完成处置污染土壤所需费用三倍以上五倍以下罚款；未在承诺时限内完成效果评估的，由生态环境部门责令改正，处二万元以上二十万元以下罚款；未按照要求将效果评估报告备案的，由生态环境部门责令改正，拒不改正的，处一万元以上五万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」、2 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount55 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 1999999, amount55 1 2000000, amount55 1 20000000, amount55 1 20000001) =
    (false, true, true, false) := by decide
example : (amount55 2 999999, amount55 2 1000000, amount55 2 5000000, amount55 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十六条
第五十六条　违反本条例第四十五条规定，未如实记录从业单位和个人相关信息，未规范档案管理的，由生态环境部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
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

end LocalLaw.«北京市».«本级».«北京市土壤污染防治条例»


/- 《北京市土壤污染防治条例》
北京市人民代表大会常务委员会 · 索引公布日 2022-09-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
-/

namespace LocalLaw.«北京市».«本级».«北京市土壤污染防治条例».Extra35

/- 原文
第三十五条　土壤污染状况普查、详查和监测、现场检查、用地筛查等发现的可能存在较高土壤污染风险的地块，未进行土壤污染状况调查的，不宜规划为住宅用地、商业服务用地以及中小学、医疗卫生社会福利设施等公共管理与公共服务用地。
-/

/- 未调查高风险土地的规划限制。筛查发现可能较高污染风险且未调查地块，不宜规划为条列住宅商业或公共服务用途 -/
def higherSoilRiskPlanningUnsuitable (identifiedPotentialHighRisk completedSoilInvestigation residentialUse commercialUse listedPublicServiceUse : Bool) : Bool :=
  identifiedPotentialHighRisk && !completedSoilInvestigation && (residentialUse || commercialUse || listedPublicServiceUse)

theorem higherSoilRiskPlanningUnsuitableBoundary :
    higherSoilRiskPlanningUnsuitable true false true true true = true ∧ higherSoilRiskPlanningUnsuitable true true true true true = false := by decide

example : higherSoilRiskPlanningUnsuitable true false true true true = true := by decide
example : higherSoilRiskPlanningUnsuitable true true true true true = false := by decide

/- 原文
第三十七条　应当完成但未完成土壤污染状况调查的，或者土壤中污染物含量超过建设用地土壤污染风险管控标准筛选值且尚未完成土壤污染风险评估的，禁止开工建设任何与土壤污染风险管控和修复无关的项目。
-/

/- 未完成调查评估时的开工禁止。依法应调查未完成或超过筛选值且尚未评估的，禁止与土壤污染风险管控和修复无关的项目开工 -/
def commencingSoilProjectProhibited
    (requiredInvestigation completedInvestigation exceedsScreeningThreshold completedRiskAssessment
      riskControlProject remediationProject : Bool) : Bool :=
  ((requiredInvestigation && !completedInvestigation) ||
    (exceedsScreeningThreshold && !completedRiskAssessment)) &&
    !(riskControlProject || remediationProject)

theorem soilRemediationCommencementException :
    commencingSoilProjectProhibited true false false false true false = false ∧
    commencingSoilProjectProhibited true false false false false true = false := by decide

example : commencingSoilProjectProhibited false false true false false false = true := by decide
example : commencingSoilProjectProhibited false false true true false false = false := by decide

end LocalLaw.«北京市».«本级».«北京市土壤污染防治条例».Extra35
