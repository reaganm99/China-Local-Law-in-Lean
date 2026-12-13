import Std

/- 《晋城市电梯安全管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市电梯安全管理条例»

/- 原文
第十七条　电梯使用单位是指实际行使电梯使用管理权的单位。符合下列情形之一的为电梯使用单位：
（一）新安装未移交所有权人的，项目建设单位是使用单位；
（二）单一产权且自行管理的，电梯所有权人是使用单位；
（三）委托物业服务企业等市场主体管理的，受委托方是使用单位；
（四）出租房屋内安装的电梯或者出租电梯的，出租单位是使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定；
（五）属于共有产权的，共有人须委托物业服务企业、维护保养单位或者专业公司等市场主体管理电梯，受委托方是使用单位。
除上述情形之外无法确定使用单位的，由电梯所在地乡镇人民政府、街道办事处协调确定使用单位，或者由电梯所在地乡镇人民政府、街道办事处承担使用单位责任。
-/

/- 出租情形的使用单位。出租房屋内安装电梯或出租电梯，且无法律另行规定及当事人另行约定时，适用出租单位规则 -/
def DefaultLessorAsUser (inLeasedPremises elevatorLeased otherLaw otherAgreement : Bool) : Prop :=
  (inLeasedPremises = true ∨ elevatorLeased = true) ∧ otherLaw = false ∧ otherAgreement = false

theorem rentalDefaultYieldsToAgreement (premises elevator law : Bool) :
    ¬ DefaultLessorAsUser premises elevator law true := by
  intro h
  cases h.2.2

example : DefaultLessorAsUser false true false false := by
  unfold DefaultLessorAsUser
  decide
example : ¬ (DefaultLessorAsUser true false true false) := by
  unfold DefaultLessorAsUser
  decide

/- 原文
第二十一条　电梯所有权人应当承担电梯日常管理、维护保养、改造、修理、更新等费用；另有约定的除外。
电梯所有权人已缴纳住宅专项维修资金的，电梯改造、修理、更新费用可以按照规定申请使用住宅专项维修资金。未建立住宅专项维修资金或者资金余额不足的，应当由所在地乡（镇）人民政府、街道办事处组织相关业主按照其专有部分占建筑物单元总面积的比例承担费用。
经电梯所有权人共同决定，住宅小区电梯投放商业广告的收入可以优先用于电梯修理、维护保养和保险等支出。
-/

/- 住宅专项维修资金缺位或不足的业主费用分担。未设立住宅专项维修资金或余额不足时，由属地乡镇政府或街道办事处组织按专有面积比例分担相关费用 -/
def OrganizedOwnerAllocation (fundEstablished : Bool) (fundBalance coveredExpense : Nat) : Prop :=
  fundEstablished = false ∨ fundBalance < coveredExpense

theorem absenceOfFundTriggersAllocation (balance expense : Nat) :
    OrganizedOwnerAllocation false balance expense := Or.inl rfl

example : OrganizedOwnerAllocation true 99 100 := by
  unfold OrganizedOwnerAllocation
  decide
example : ¬ (OrganizedOwnerAllocation true 100 100) := by
  unfold OrganizedOwnerAllocation
  decide

end LocalLaw.«山西省».«晋城市».«晋城市电梯安全管理条例»
