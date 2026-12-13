import Std

/- 《辽宁省城市供热条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省城市供热条例»

/- 原文
第四十二条　建设单位违反本条例规定，由供热行政主管部门按照下列规定予以处罚：
（一）未按照确定的供热方案进行建设的，责令限期改正；逾期不改正的，处二十万元罚款；
（二）未经验收或者验收不合格的供热工程投入使用的，责令改正，处供热工程合同价款的百分之二以上百分之四以下罚款；
（三）新建建筑未按照规定安装符合国家相关标准的供热计量和室温调控装置的，责令限期改正；逾期不改正的，住宅建筑按照建筑面积处每平方米二十五元罚款，非住宅建筑处安装供热计量和室温调控装置所需价款两倍的罚款。
-/

/- 第二项。未经验收或者验收不合格的供热工程投入使用时，由供热行政主管部门责令改正并处合同价款百分之二至百分之四的罚款 -/
inductive HeatingAcceptance where
  | uninspected
  | failed
  | passed
  deriving DecidableEq

def heatingConstructionCorrectionRequired (status : HeatingAcceptance) (inUse : Bool) : Prop :=
  inUse = true ∧ (status = .uninspected ∨ status = .failed)

def heatingConstructionFine (status : HeatingAcceptance) (inUse : Bool)
    (contractPrice fine : Nat) : Prop :=
  heatingConstructionCorrectionRequired status inUse ∧
    2 * contractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * contractPrice

theorem heatingConstructionFineIncludesEndpoints (unit : Nat) :
    heatingConstructionFine .uninspected true (100 * unit) (2 * unit) ∧
      heatingConstructionFine .uninspected true (100 * unit) (4 * unit) := by
  simp [heatingConstructionFine, heatingConstructionCorrectionRequired]
  omega

example : heatingConstructionFine .failed true 10000 400 := by unfold heatingConstructionFine heatingConstructionCorrectionRequired; decide
example : ¬ heatingConstructionFine .failed true 10000 401 := by unfold heatingConstructionFine heatingConstructionCorrectionRequired; decide
example : ¬ heatingConstructionFine .uninspected false 10000 200 := by unfold heatingConstructionFine heatingConstructionCorrectionRequired; decide
example : ¬ heatingConstructionFine .passed true 10000 200 := by unfold heatingConstructionFine heatingConstructionCorrectionRequired; decide

/- 原文
第四十三条　供热单位或者热源单位违反本条例规定，由供热行政主管部门按照下列规定予以处罚，造成损失的，依法承担赔偿责任：
（一）未按照供热专项规划确定的管网布局，擅自为建设单位接入供热管网的，没收其违法所得，并处十万元罚款；
（二）未取得供热经营许可证擅自从事供热经营活动的，责令停止违法活动，没收违法所得，并处十万元罚款；
（三）擅自转让供热经营许可证的，责令限期改正；逾期不改正的，处五万元罚款；情节严重的，吊销供热经营许可证；
（四）未经批准擅自停业、歇业的，责令限期改正，处十万元罚款；严重影响社会公共利益和安全的，吊销供热经营许可证；
（五）擅自推迟供热或者提前停止供热的，责令按照推迟供热或者提前停止供热日数向用户退还日标准热费两倍的热费，并处以等额罚款；
（六）对具备热计量收费条件而未实行基本热价和计量热价相结合的两部制热价的，责令限期改正；逾期不改正的，处十万元罚款；
（七）违反第二十一条第二款规定收取热费的，责令限期改正；逾期不改正的，处十万元罚款；
（八）在供热期内擅自停止供热的，责令限期改正，处十万元罚款；
（九）分散锅炉间歇式供热每天运行时间少于十六小时的，责令限期改正，处一万元罚款；
（十）在供热期内供热设施发生故障，需要停热八小时以上但未及时通知用户的，处五千元罚款；未立即组织抢修恢复供热的，责令限期改正，处二万元罚款；逾期不改正的，处十万元罚款；
（十一）未按照规定对用户予以退赔的，责令限期退赔；逾期不退赔的，处十万元罚款；
（十二）供热单位弃管的，吊销供热经营许可证；
（十三）连续两个供热期供热质量综合评价不合格的，责令限期改正；逾期不改正的，吊销供热经营许可证。
-/

/- 第五项。擅自推迟供热或者提前停止供热的，供热行政主管部门责令按受影响日数退还两倍日标准热费，并处等额罚款 -/
def heatingPeriodRefundAndFine (unauthorized : Bool) (days dailyRate : Nat) :
    Option (Nat × Nat) :=
  if unauthorized then
    let refund := days * (2 * dailyRate)
    some (refund, refund)
  else none

theorem unauthorizedHeatingPeriodRefundAndFine (days dailyRate : Nat) :
    heatingPeriodRefundAndFine true days dailyRate =
      some (days * (2 * dailyRate), days * (2 * dailyRate)) := rfl

example : heatingPeriodRefundAndFine true 3 20 = some (120, 120) := by decide
example : heatingPeriodRefundAndFine true 3 20 ≠ some (60, 60) := by decide
example : heatingPeriodRefundAndFine false 3 20 = none := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省城市供热条例»
