import Std

/- 《佳木斯市电梯安全条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市电梯安全条例»

/- 原文
第十二条　电梯使用管理单位按照下列规定确定:
（一）电梯安装后尚未移交的，项目建设单位为使用管理单位；
（二）委托物业服务企业或者其他单位管理的，受委托人为使用管理单位；
（三）自行管理电梯的，所有权人为使用管理单位；多个所有权人共有的，应当书面约定其中一个为使用管理单位，其他共有人承担连带安全管理责任；
（四）出租、出借配有电梯场所的，合同中应约定使用管理单位;未约定或者约定不明的，出租、出借单位为使用管理单位。
无法确定使用管理单位的，由电梯所在地的县（市、区）人民政府组织有关部门协调相关单位和个人落实使用管理单位。
未明确使用管理单位的电梯不得投入使用。
-/

/- 第四项出租、出借场所的管理单位。合同约定明确时从约定，未约定或约定不明时由出租、出借单位负责 -/
inductive ManagementAgreement (UnitId : Type) where
  | unstated
  | unclear
  | specified (manager : UnitId)

def leasedElevatorManager {UnitId : Type} (provider : UnitId)
    (agreement : ManagementAgreement UnitId) : UnitId :=
  match agreement with
  | .unstated | .unclear => provider
  | .specified manager => manager

theorem lessorManagesWithoutClearAgreement {UnitId : Type} (provider : UnitId)
    (agreement : ManagementAgreement UnitId)
    (h : agreement = .unstated ∨ agreement = .unclear) :
    leasedElevatorManager provider agreement = provider := by
  rcases h with h | h <;> subst agreement <;> rfl

example : leasedElevatorManager 4 .unclear = 4 := rfl
example : leasedElevatorManager 4 (.specified 7) ≠ 4 := by decide

/- 原文
第二十二条　检验检测机构发现下列情形之一的，应当立即报告特种设备安全监督管理部门：
（一）电梯存在严重事故隐患的；
（二）电梯经监督检验或者定期检验不合格，在规定期限内没有整改继续使用的；
（三）超过电梯安全检验合格有效期，使用管理单位未申请定期检验继续使用的；
（四）从事电梯安装、改造、修理、维护保养的施工作业人员未依法取得相应资格的。
-/

/- 第二、三项检验检测机构的报告义务。检验检测机构发现检验不合格、限期未整改且继续使用，或者发现合格有效期已过、未申请定期检验且继续使用，应立即报告主管部门 -/
def immediateInspectionReport (continuedUse failedInspection notRectifiedInTime
    validityExpired noApplication : Prop) : Prop :=
  continuedUse ∧ ((failedInspection ∧ notRectifiedInTime) ∨
    (validityExpired ∧ noApplication))

theorem continuingUseUnderInspectionConditionsRequiresReport
    (continuedUse failedInspection notRectifiedInTime validityExpired noApplication : Prop)
    (hUse : continuedUse)
    (hFailure : failedInspection → notRectifiedInTime)
    (hExpired : validityExpired → noApplication)
    (hInspection : failedInspection ∨ validityExpired) :
    immediateInspectionReport continuedUse failedInspection notRectifiedInTime
      validityExpired noApplication := by
  refine ⟨hUse, ?_⟩
  rcases hInspection with hFailed | hPast
  · exact Or.inl ⟨hFailed, hFailure hFailed⟩
  · exact Or.inr ⟨hPast, hExpired hPast⟩

example : immediateInspectionReport True False False True True :=
  ⟨trivial, Or.inr ⟨trivial, trivial⟩⟩
example : ¬ immediateInspectionReport True True False True False := by
  unfold immediateInspectionReport
  decide

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市电梯安全条例»
