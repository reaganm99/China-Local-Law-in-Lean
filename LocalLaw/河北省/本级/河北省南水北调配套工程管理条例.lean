import Std

/- 《河北省南水北调配套工程管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
-/

namespace LocalLaw.«河北省».«本级».«河北省南水北调配套工程管理条例»

/- 原文
第二十九条　受水区设区的市人民政府授权的部门或者单位应当与配套工程运行机构签订供水协议。供水协议应当包括年度供水量、计量方式、供水水质、交水断面、交水方式、水价、水费缴纳时间和方式、违约责任等。
配套工程运行机构应当按照协议约定供水，受水单位应当及时、足额缴纳水费。
-/

/- 受水单位缴费义务。签订供水协议后，受水单位应按约及时且足额缴纳水费 -/
def waterFeeCompliant (timely : Bool) (paid due : Nat) : Prop :=
  timely = true ∧ due ≤ paid

theorem timelyUnderpaymentInsufficient (paid due : Nat) (short : paid < due) :
    ¬ waterFeeCompliant true paid due := by
  intro compliant
  exact (Nat.not_le_of_gt short) compliant.2

example : waterFeeCompliant true 100 100 := by unfold waterFeeCompliant; decide
example : ¬ waterFeeCompliant true 99 100 := by unfold waterFeeCompliant; decide
example : ¬ waterFeeCompliant false 100 100 := by unfold waterFeeCompliant; decide

/- 原文
第三十三条　配套工程供水水质、补充和备用水源水质应当稳定达到或者优于国家规定的地表水环境质量Ⅲ类水质标准。
-/

/- 供水及补充和备用水源的水质门槛。三类水质均须稳定达到Ⅰ、Ⅱ或Ⅲ类 -/
inductive WaterClass where
  | one | two | three | four | five | belowFive

def reachesClassThree : WaterClass → Bool
  | .one | .two | .three => true
  | _ => false

def stableWaterStandard (stable : Bool) (waterClass : WaterClass) : Bool :=
  stable && reachesClassThree waterClass

def allWaterSourcesComply (supplied supplemental reserve : Bool) : Bool :=
  supplied && supplemental && reserve

theorem noncompliantReserveDefeatsCombinedStandard (supplied supplemental stable : Bool)
    (reserveClass : WaterClass) (fails : stableWaterStandard stable reserveClass = false) :
    allWaterSourcesComply supplied supplemental (stableWaterStandard stable reserveClass) =
      false := by
  simp [allWaterSourcesComply, fails]

example : allWaterSourcesComply (stableWaterStandard true .one)
    (stableWaterStandard true .two) (stableWaterStandard true .three) = true := by decide
example : allWaterSourcesComply true true (stableWaterStandard true .four) = false := by decide
example : allWaterSourcesComply true true (stableWaterStandard false .three) = false := by decide

end LocalLaw.«河北省».«本级».«河北省南水北调配套工程管理条例»
