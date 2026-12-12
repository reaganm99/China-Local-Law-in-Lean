import Std

/- 《昌吉回族自治州居家养老服务条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2025-06-30，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居家养老服务条例»

/- 原文
第十二条　州、县（市）人民政府应当落实新建居住区人均用地不少于0.1平方米的标准配套建设养老服务设施，并保障同步规划、同步建设、同步验收、同步交付。
州、县（市）自然资源、住房和城乡建设部门在并联审查建设方案、联合验收时应当通知民政部门参与。
-/

/- 新建居住区养老设施配建。按人均不少于0.1平方米配建，并同步规划、建设、验收、交付。面积以十分之一平方米计。 -/
def facilityProvision (residents areaTenths : Nat)
    (plan build inspect handover : Bool) : Bool :=
  decide (residents ≤ areaTenths) && plan && build && inspect && handover

theorem minimumAreaWithAllMilestones (residents : Nat) :
    facilityProvision residents residents true true true true = true := by
  simp [facilityProvision]

example : facilityProvision 100 99 true true true true = false := by decide
example : facilityProvision 100 110 true true true false = false := by decide

/- 原文
第十五条　州、县（市）人民政府应当将居家养老服务事业所需经费列入本级财政预算，建立与老年人口增长和居家养老服务发展需求相适应的财政投入机制。州级留成的福利彩票公益金用于养老服务的占比不得低于55%。
居家养老服务机构依法享受税收优惠政策，用电、用水、用气、用热以及电视、电话、宽带网络等按照国家和自治区有关居民生活类价格执行。
-/

/- 州级留成福利彩票公益金用途比例。用于养老服务的占比不得低于55%。以同一单位的金额交叉相乘。 -/
def meetsLotteryShare (retained elderServices : Nat) : Bool :=
  decide (55 * retained ≤ 100 * elderServices)

theorem lotteryShareInclusiveThreshold (units : Nat) :
    meetsLotteryShare (100 * units) (55 * units) = true := by
  simp [meetsLotteryShare, Nat.mul_left_comm]

example : meetsLotteryShare 100 54 = false := by decide
example : meetsLotteryShare 200 111 = true := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居家养老服务条例»
