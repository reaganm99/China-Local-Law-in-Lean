import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第九条（节选）　人力资源和社会保障主管部门依法履行下列劳动保障监察职责：（一）宣传劳动保障法律、法规，督促用人单位和劳动者贯彻执行；（二）对用人单位遵守劳动保障法律、法规情况进行监督检查，依法纠正和查处违反劳动保障法律、法规行为；（三）受理对违反劳动保障法律、法规行为的申诉、检举和控告；（四）负责劳动保障年度检查工作；（五）会同有关部门处理因违反劳动保障法律、法规而引起的突发事件；（六）对劳动保障监察员进行培训、任命、考核、监督和管理；（七）法律、法规规定的其他职责。
逐项分工核对
-/
def check_c4e0bfa237bb_9 : Rule := ⟨.responsibility, "人力资源和社会保障主管部门依法履行下列劳动保障监察职责：", ["宣传劳动保障法律、法规，督促用人单位和劳动者贯彻执行", "对用人单位遵守劳动保障法律、法规情况进行监督检查，依法纠正和查处违反劳动保障法律、法规行为", "受理对违反劳动保障法律、法规行为的申诉、检举和控告", "负责劳动保障年度检查工作", "会同有关部门处理因违反劳动保障法律、法规而引起的突发事件", "对劳动保障监察员进行培训、任命、考核、监督和管理", "法律、法规规定的其他职责"]⟩
theorem rule_c4e0bfa237bb_9 (e : Evidence) (k : Nat) (s : String) (h : check_c4e0bfa237bb_9.items[k]? = some s) :
    (review check_c4e0bfa237bb_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c4e0bfa237bb_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_c4e0bfa237bb_9 e k s h, applicable check_c4e0bfa237bb_9 e k s h⟩
example : probes check_c4e0bfa237bb_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第九条（节选）　房地产经纪机构应当在其经营场所的显著位置公示下列内容：（一）营业执照、备案证明、经营场所的房屋权属证明或者房屋租赁证明；（二）从业人员姓名、照片、资格证明；（三）服务范围、收费项目、计费方式、依据和标准；（四）信用档案查询方式；（五）投诉方式和途径。
逐项履行核对
-/
def check_8ceb8cde86d1_9 : Rule := ⟨.duty, "房地产经纪机构应当在其经营场所的显著位置公示下列内容：", ["营业执照、备案证明、经营场所的房屋权属证明或者房屋租赁证明", "从业人员姓名、照片、资格证明", "服务范围、收费项目、计费方式、依据和标准", "信用档案查询方式", "投诉方式和途径"]⟩
theorem rule_8ceb8cde86d1_9 (e : Evidence) (k : Nat) (s : String) (h : check_8ceb8cde86d1_9.items[k]? = some s) :
    (review check_8ceb8cde86d1_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8ceb8cde86d1_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8ceb8cde86d1_9 e k s h, applicable check_8ceb8cde86d1_9 e k s h⟩
example : probes check_8ceb8cde86d1_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
