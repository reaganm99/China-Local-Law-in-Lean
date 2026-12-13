import Std

/- 《太原市城市供热管理条例》
太原市人民代表大会常务委员会 · 施行日 2009-05-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市供热管理条例»

/- 原文
第二十七条　因下列情况之一，室内温度达不到规定标准的，由热用户承担责任：
（一）室内供热设施不能正常使用的；
（二）人为造成门窗等保温设施不保温的；
（三）擅自改变房屋结构或者室内供热设施的；
（四）擅自在供热设施上安装使用热交换器、散热器、取水装置的；
（五）室内装修或者其他设施严重遮挡散热器，影响供热效果的；
（六）其他由热用户自身原因造成室内温度达不到规定标准的。
因上述原因给其他热用户造成损失的，由责任人负责赔偿。
-/

/- 第二款。第一款所列原因给其他热用户造成损失时，由责任人负责赔偿 -/
def compensationRequired (listedCause lossToOtherUsers : Bool) : Bool :=
  listedCause && lossToOtherUsers

theorem compensationWhenOtherUsersSufferLoss :
    compensationRequired true true = true := by decide

example : compensationRequired true false = false := by decide
example : compensationRequired false true = false := by decide

/- 原文
第四十三条　违反本条例规定，擅自建设供热工程的，由供热行政主管部门会同有关部门，责令停止建设，并处以工程总造价的百分之三以上百分之五以下的罚款。
-/

/- 罚款额度。对擅自建设供热工程，罚款上下界为工程总造价的百分之三及百分之五，均含本数 -/
def fineWithinRange (cost fine : Nat) : Prop :=
  3 * cost ≤ 100 * fine ∧ 100 * fine ≤ 5 * cost

theorem fineAcceptsBothEndpoints (units : Nat) :
    fineWithinRange (100 * units) (3 * units) ∧
    fineWithinRange (100 * units) (5 * units) := by
  unfold fineWithinRange
  omega

example : fineWithinRange 1000 40 := by unfold fineWithinRange; decide
example : ¬ fineWithinRange 1000 29 := by unfold fineWithinRange; decide
example : ¬ fineWithinRange 1000 51 := by unfold fineWithinRange; decide

end LocalLaw.«山西省».«太原市».«太原市城市供热管理条例»
