import Std

/-
《北京市实施《中华人民共和国农民专业合作社法》办法》 · 2009年11月20日通过，2025年5月30日修正
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
-/

namespace LocalLaw.«北京市».«农民专业合作社»

/- 原文
第十条　农民专业合作社的成员中，农民至少应当占成员总数的百分之八十。

农民专业合作社的成员为农民的，成员身份证明为本市农业人口户口簿；拥有本市农村土地承包经营权证的非农业户籍人员，凭本人居民身份证和本市农村土地承包经营权证或者村民委员会、居民委员会出具的身份证明，可以以农民成员身份申请办理入社登记。
-/

/- 调用方已确认成员总数为正，且农民成员计数不超过成员总数。 -/
def farmerShareMeetsThreshold (farmers members : Nat) : Prop :=
  4 * members ≤ 5 * farmers

theorem exactlyFourFifthsMeetsThreshold (groups : Nat) :
    farmerShareMeetsThreshold (4 * groups) (5 * groups) := by
  unfold farmerShareMeetsThreshold
  omega

example : farmerShareMeetsThreshold 8 10 := by
  unfold farmerShareMeetsThreshold
  decide
example : ¬ farmerShareMeetsThreshold 79 100 := by
  unfold farmerShareMeetsThreshold
  decide

/- 原文
第十一条　三个以上的农民专业合作社在自愿的基础上，可以出资设立农民专业合作社联合社。

设立农民专业合作社联合社，应当依法向市场监督管理部门申请登记，取得法人资格，领取营业执照，登记类型为农民专业合作社联合社。
-/

/- 计数对象为出资设立联合社的农民专业合作社。登记适用第二款。 -/
def canFundFederation (cooperatives : Nat) (voluntary : Bool) : Prop :=
  3 ≤ cooperatives ∧ voluntary = true

theorem federationFoundingConditions (cooperatives : Nat) (voluntary : Bool) :
    canFundFederation cooperatives voluntary ↔ 3 ≤ cooperatives ∧ voluntary = true := Iff.rfl

example : canFundFederation 3 true := by
  unfold canFundFederation
  decide
example : ¬ canFundFederation 2 true := by
  unfold canFundFederation
  decide
example : ¬ canFundFederation 3 false := by
  unfold canFundFederation
  decide

/- 原文
第十五条　农民专业合作社成员大会由全体成员组成，是本社的权力机构，依法行使职权。

农民专业合作社成员超过一百五十人的，可以按照章程规定设立成员代表大会。成员代表大会按照章程规定可以行使成员大会的部分或者全部职权。

依法设立成员代表大会的，成员代表人数一般为成员总人数的百分之十，最低人数为五十一人。成员代表大会代表的选举办法由章程规定。
-/

def canEstablishRepresentativeAssembly (members : Nat) (authorizedByCharter : Bool) : Prop :=
  150 < members ∧ authorizedByCharter = true

/- 已依法设立的代表大会。本定义只检查绝对最低人数。 -/
def representativeCountMeetsMinimum (representatives : Nat) : Prop :=
  51 ≤ representatives

/- 单列“一般为百分之十”的精确比例。它不代替最低人数，也不推断取整规则。 -/
def exactUsualShare (members representatives : Nat) : Prop :=
  10 * representatives = members

example : exactUsualShare 500 50 ∧ ¬ representativeCountMeetsMinimum 50 := by
  unfold exactUsualShare representativeCountMeetsMinimum
  decide

example : exactUsualShare 510 51 ∧ representativeCountMeetsMinimum 51 := by
  unfold exactUsualShare representativeCountMeetsMinimum
  decide

theorem representativeCountAtLeastFiftyOne (representatives : Nat)
    (h : representativeCountMeetsMinimum representatives) : 50 < representatives := by
  exact h

example : canEstablishRepresentativeAssembly 151 true := by
  unfold canEstablishRepresentativeAssembly
  decide
example : ¬ canEstablishRepresentativeAssembly 150 true := by
  unfold canEstablishRepresentativeAssembly
  decide
example : representativeCountMeetsMinimum 51 := by
  unfold representativeCountMeetsMinimum
  decide
example : ¬ representativeCountMeetsMinimum 50 := by
  unfold representativeCountMeetsMinimum
  decide

/- 原文
第十九条　在弥补亏损、提取公积金后的当年盈余，为农民专业合作社的可分配盈余。

农民专业合作社的可分配盈余按成员与本社交易量（额）比例返还，返还总额不得低于可分配盈余的百分之六十；剩余部分以成员的出资额、公积金份额及本社接受国家财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给成员。可分配盈余的具体分配办法，按照章程规定或者经成员大会决议确定。

年度盈余分配方案，应当经成员大会批准后实施。
-/

/- 两个金额以同一非负整数计量单位表示。这里只检查交易比例返还总额的下限。 -/
def patronageReturnMeetsMinimum (returned distributable : Nat) : Prop :=
  3 * distributable ≤ 5 * returned

theorem exactlyThreeFifthsMeetsMinimum (units : Nat) :
    patronageReturnMeetsMinimum (3 * units) (5 * units) := by
  unfold patronageReturnMeetsMinimum
  omega

example : patronageReturnMeetsMinimum 60 100 := by
  unfold patronageReturnMeetsMinimum
  decide
example : ¬ patronageReturnMeetsMinimum 59 100 := by
  unfold patronageReturnMeetsMinimum
  decide

/- 原文
第三十四条　农民专业合作社有下列情形之一的，不列入国家和本市财政资金扶持范围：

（一）与本社成员的交易量（额）不足全部交易量（额）百分之五十的；

（二）可分配盈余未依法按成员与本社的交易量（额）返还给成员的；

（三）未依法实行民主管理造成不良影响的。
-/

/- 交易量或交易额须使用同一单位。第三项的最后一个参数只在该项违法造成不良影响时成立，无关的影响不计入。 -/
def excludedFromFiscalSupport (memberTrade totalTrade : Nat)
    (returnViolation democraticManagementViolation violationCausedAdverseImpact : Prop) : Prop :=
  2 * memberTrade < totalTrade ∨ returnViolation ∨
    (democraticManagementViolation ∧ violationCausedAdverseImpact)

theorem atHalfOnlyOtherGroundsExclude (memberTrade : Nat)
    (returnViolation managementViolation violationCausedAdverseImpact : Prop) :
    excludedFromFiscalSupport memberTrade (2 * memberTrade)
        returnViolation managementViolation violationCausedAdverseImpact ↔
      returnViolation ∨ (managementViolation ∧ violationCausedAdverseImpact) := by
  simp [excludedFromFiscalSupport]

example : excludedFromFiscalSupport 49 100 False False False := by
  unfold excludedFromFiscalSupport
  decide
example : ¬ excludedFromFiscalSupport 50 100 False True False := by
  unfold excludedFromFiscalSupport
  decide
example : excludedFromFiscalSupport 50 100 False True True := by
  unfold excludedFromFiscalSupport
  decide

end LocalLaw.«北京市».«农民专业合作社»


/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国农民专业合作社法》办法».Extra30

/- 原文
第三十条　本市将农民专业合作社纳入企业信用信息系统，对农民专业合作社实施信用监管。
-/

/- 纳入信用系统的主体范围。将农民专业合作社纳入企业信用信息系统并实施信用监管 -/
def farmersCooperativeCreditOversight (farmersProfessionalCooperative municipalEnterpriseCreditSystem creditOversight : Bool) : Bool :=
  farmersProfessionalCooperative && municipalEnterpriseCreditSystem && creditOversight

theorem farmersCooperativeCreditOversightBoundary :
    farmersCooperativeCreditOversight true true true = true ∧ farmersCooperativeCreditOversight true true false = false := by decide

example : farmersCooperativeCreditOversight true true true = true := by decide
example : farmersCooperativeCreditOversight true true false = false := by decide

/- 原文
第四十六条　本市将农民专业合作社信息平台建设纳入全市信息化体系，通过信息化手段为农民专业合作社及其成员提供相关生产经营信息服务。
-/

/- 农民专业合作社经营信息服务。市级信息化纳入合作社信息平台，并向合作社和成员提供生产经营信息 -/
def cooperativeInformationService (municipalInformationSystem cooperativePlatform farmersCooperative cooperativeMember businessInformationService : Bool) : Bool :=
  municipalInformationSystem && cooperativePlatform && (farmersCooperative || cooperativeMember) && businessInformationService

theorem cooperativeInformationServiceBoundary :
    cooperativeInformationService true true true true true = true ∧ cooperativeInformationService true true true true false = false := by decide

example : cooperativeInformationService true true true true true = true := by decide
example : cooperativeInformationService true true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国农民专业合作社法》办法».Extra30
