import Std

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2016-12-10
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区防范和惩治网络传播虚假信息条例»

/- 原文
第四条　自治区从事互联网站、应用程序、即时通讯工具和手机短信息等业务的信息网络服务提供者及信息网络使用者，应当遵守宪法法律，遵守公共秩序，尊重社会公德，不得危害网络安全，不得利用网络从事危害国家安全，编造、传播虚假信息扰乱社会秩序，以及侵害他人名誉、隐私和其他合法权益等活动。
-/

/- 人格权益。涵盖条例所列的名誉、隐私及其他合法权益。 -/
def protectedInterestInfringement (reputation privacy otherLawfulInterest : Bool) : Bool :=
  reputation || privacy || otherLawfulInterest

theorem privacyInfringementCovered (reputation otherLawfulInterest : Bool) :
    protectedInterestInfringement reputation true otherLawfulInterest = true := by
  cases reputation <;> rfl

example : protectedInterestInfringement true false false = true := rfl
example : protectedInterestInfringement false false false = false := rfl

/- 原文
第十六条　信息网络服务提供者，未取得相应许可，擅自从事经营性互联网信息服务，或者超出许可的项目提供服务的，由自治区通信主管部门责令限期改正，有违法所得的，没收违法所得，处违法所得三倍以上五倍以下的罚款；情节严重的，责令关闭网站。
违反本条例规定，未履行备案手续或者超出备案的项目提供服务的，由自治区通信主管部门责令限期改正；拒不改正的，责令关闭网站。
-/

/- 违法所得罚款。对第一款所列违法行为，仅刻画有违法所得时三倍至五倍的罚款数额。 -/
def unlawfulProceedsFineInRange (proceeds fine : Nat) : Prop :=
  0 < proceeds ∧ 3 * proceeds ≤ fine ∧ fine ≤ 5 * proceeds

theorem fivefoldFineAllowed (proceeds : Nat) (positive : 0 < proceeds) :
    unlawfulProceedsFineInRange proceeds (5 * proceeds) := by
  unfold unlawfulProceedsFineInRange
  omega

example : unlawfulProceedsFineInRange 100 300 := by unfold unlawfulProceedsFineInRange; decide
example : ¬ unlawfulProceedsFineInRange 100 501 := by unfold unlawfulProceedsFineInRange; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区防范和惩治网络传播虚假信息条例»
