import Std

/- 《百色市扬尘污染防治条例》
百色市人民代表大会常务委员会 · 索引公布日 2022-04-11，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市扬尘污染防治条例»

/- 原文
第十一条　房屋或者其他建（构）筑物拆除施工，除遵守本条例第九条规定外，还应当采取下列防尘措施：
（一）配备并使用防风抑尘设备；
（二）采取持续加压喷淋措施；
（三）人口密集区、临街区拆除作业设置防护排架，并外挂密目式防尘安全网；
（四）采用爆破方式拆除的，在爆破作业区外围洒水喷淋，爆破后立即采取相应防尘措施；
（五）拆除工程完成后不能及时开工建设的，采取覆盖、洒水等防尘措施。
-/

/- 拆除工程完工后待建期防尘。完成拆除后不能及时开工建设时，采取覆盖、洒水等防尘措施。 -/
def demolitionWaitingDustRule (demolitionComplete constructionDelayed covered watered otherDustControl : Bool) : Bool := !(demolitionComplete && constructionDelayed) || covered || watered || otherDustControl

theorem demolitionWaitingDust (demolitionComplete constructionDelayed covered watered otherDustControl : Bool) (h : covered = true) : demolitionWaitingDustRule demolitionComplete constructionDelayed covered watered otherDustControl = true := by
  simp [demolitionWaitingDustRule, h]

example : demolitionWaitingDustRule true true true false false = true := by decide
example : demolitionWaitingDustRule true true false false false = false := by decide

/- 原文
第十八条　开矿采石及其加工作业，应当采取下列防尘措施：
（一）开采作业采用自带收尘器的钻孔设备，在爆破环节采取水泡泥除尘、湿式喷淋除尘等措施；
（二）产生粉尘的生产设备、生产环节采取封闭负压除尘措施或者其他有效除尘措施；
（三）矿石输送应当采用封闭输送带，并对上、下料口进行密闭；矿石装卸应当采取密闭措施，并采取喷淋等降尘措施。
-/

/- 矿石输送环节防尘。矿石输送采用封闭输送带，上料口和下料口密闭。 -/
def oreConveyanceDustRule (enclosedConveyor sealedLoadingInlet sealedDischargeOutlet : Bool) : Bool := enclosedConveyor && sealedLoadingInlet && sealedDischargeOutlet

theorem oreConveyanceDust (enclosedConveyor sealedLoadingInlet sealedDischargeOutlet : Bool) (h : oreConveyanceDustRule enclosedConveyor sealedLoadingInlet sealedDischargeOutlet = true) : sealedDischargeOutlet = true := by
  cases sealedDischargeOutlet <;> simp_all [oreConveyanceDustRule]

example : oreConveyanceDustRule true true true = true := by decide
example : oreConveyanceDustRule true true false = false := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市扬尘污染防治条例»
