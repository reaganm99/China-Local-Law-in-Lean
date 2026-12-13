import Std

/- 《北京市优化营商环境条例》
国家库镜像公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市优化营商环境条例»

/- 原文 · 第四十七条
第四十七条　供电企业应当保障供电设施的正常、稳定运行，确保供电质量符合国家规定。市城市管理部门应当加强对供电企业年供电可靠率的监督，对年供电可靠率低于国家规定的，责令改正；拒不改正的，处五万元以上五十万元以下罚款。
-/

/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 4999999, amount47 1 5000000, amount47 1 50000000, amount47 1 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市优化营商环境条例»


/- 《北京市优化营商环境条例》
北京市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
-/

namespace LocalLaw.«北京市».«本级».«北京市优化营商环境条例».Extra9

/- 原文
第九条　本市与天津市、河北省协同推进优化营商环境工作，实现政务服务标准统一、资质互认、区域通办，促进区域内生产要素自由流动和优化配置。
-/

/- 区域政务服务合作要求。京津冀推动政务标准统一、资质互认、区域通办 -/
def beijingTianjinHebeiBusinessCooperation (beijingTianjinHebeiCooperation commonStandards credentialRecognition crossRegionProcessing : Bool) : Bool :=
  beijingTianjinHebeiCooperation && commonStandards && credentialRecognition && crossRegionProcessing

theorem beijingTianjinHebeiBusinessCooperationBoundary :
    beijingTianjinHebeiBusinessCooperation true true true true = true ∧ beijingTianjinHebeiBusinessCooperation true true true false = false := by decide

example : beijingTianjinHebeiBusinessCooperation true true true true = true := by decide
example : beijingTianjinHebeiBusinessCooperation true true true false = false := by decide

/- 原文
第十条　本市以经营主体需求为导向，创新体制机制，为经营主体从事生产经营活动创造国际领先的发展条件。
-/

/- 经营主体需求导向。以经营主体需求为导向改革体制机制，创造生产经营发展条件 -/
def operatorNeedsBusinessReform (businessOperatorNeeds institutionalInnovation supportsBusinessActivity : Bool) : Bool :=
  businessOperatorNeeds && institutionalInnovation && supportsBusinessActivity

theorem operatorNeedsBusinessReformBoundary :
    operatorNeedsBusinessReform true true true = true ∧ operatorNeedsBusinessReform true true false = false := by decide

example : operatorNeedsBusinessReform true true true = true := by decide
example : operatorNeedsBusinessReform true true false = false := by decide

/- 原文
第七十一条　本市推行综合执法，减少执法主体和执法层级，分别在农业农村、文化旅游、生态环境、交通运输、市场监督管理等领域组建综合执法队伍，在街乡层面整合执法力量，按照有关法律规定相对集中行使行政处罚权。
-/

/- 综合执法和处罚权集中。规定领域组建综合执法队伍并在街乡整合力量，依法相对集中处罚权 -/
def integratedAdministrationAuthority (coveredSectorOrStreetTownship integratesEnforcementStaff statutoryPenaltyConcentration : Bool) : Bool :=
  coveredSectorOrStreetTownship && integratesEnforcementStaff && statutoryPenaltyConcentration

theorem integratedAdministrationAuthorityBoundary :
    integratedAdministrationAuthority true true true = true ∧ integratedAdministrationAuthority true true false = false := by decide

example : integratedAdministrationAuthority true true true = true := by decide
example : integratedAdministrationAuthority true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市优化营商环境条例».Extra9
