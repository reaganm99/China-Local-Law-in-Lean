import Std

/- 《阳泉市电梯安全管理条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市电梯安全管理条例»

/- 原文
第十五条　电梯使用单位是指实际行使电梯使用管理权的单位，符合下列情形之一的为电梯使用单位：
（一）新安装未移交所有权人的，项目建设单位是使用单位；
（二）单一产权且自行管理的，电梯所有权人是使用单位；
（三）委托物业服务企业等市场主体管理的，受委托方是使用单位；
（四）出租房屋内安装的电梯或者出租电梯的，出租单位是使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定；
（五）属于共有产权的，共有人须委托物业服务企业、维护保养单位或者专业公司等市场主体管理电梯，受委托方是使用单位。
除上述情形之外无法确定使用单位的，由电梯所在地乡（镇）人民政府、街道办事处协调确定使用单位，或者由电梯所在地乡（镇）人民政府、街道办事处承担使用单位责任。
未明确电梯使用单位的，电梯不得投入使用。
-/

/- 出租情形的使用单位认定。出租房屋内安装的电梯或出租电梯，适用出租单位的默认认定须无法律另定且无当事人另约 -/
def LessorDefaultApplies (inRentedPremises elevatorRented otherLaw otherAgreement : Bool) : Bool :=
  (inRentedPremises || elevatorRented) && !otherLaw && !otherAgreement

theorem lessorIsDefaultUser (inRentedPremises elevatorRented otherLaw otherAgreement : Bool) :
    LessorDefaultApplies inRentedPremises elevatorRented otherLaw otherAgreement = true ↔
      (inRentedPremises = true ∨ elevatorRented = true) ∧
        otherLaw = false ∧ otherAgreement = false := by
  cases inRentedPremises <;> cases elevatorRented <;> cases otherLaw <;>
    cases otherAgreement <;> decide

example : LessorDefaultApplies true false false false = true := by decide
example : LessorDefaultApplies false true false true = false := by decide
example : LessorDefaultApplies true false true false = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市电梯安全管理条例»
