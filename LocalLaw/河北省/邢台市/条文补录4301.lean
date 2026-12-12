import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第七条（节选）　传统村落所在地乡（镇）人民政府应当履行下列职责:（一）组织宣传传统村落保护的相关法律法规和保护知识，配合编制和实施传统村落保护发展规划;（二）挖掘传统民风民俗，鼓励村民按照传统习惯开展乡村文化活动，并保护与之相关的空间场所、物质载体;（三）落实消防安全责任，定期开展消防检查，及时排查安全隐患；（四）指导、督促村民委员会做好传统村落保护工作；（五）开展传统村落保护情况监督检查，发现问题及时采取相应措施；（六）法律法规规定的其他职责。
逐项履行核对
-/
def check_4c5890a747ac_7 : Rule := ⟨.duty, "传统村落所在地乡（镇）人民政府应当履行下列职责:", ["组织宣传传统村落保护的相关法律法规和保护知识，配合编制和实施传统村落保护发展规划", "挖掘传统民风民俗，鼓励村民按照传统习惯开展乡村文化活动，并保护与之相关的空间场所、物质载体", "落实消防安全责任，定期开展消防检查，及时排查安全隐患", "指导、督促村民委员会做好传统村落保护工作", "开展传统村落保护情况监督检查，发现问题及时采取相应措施", "法律法规规定的其他职责"]⟩
theorem rule_4c5890a747ac_7 (e : Evidence) (k : Nat) (s : String) (h : check_4c5890a747ac_7.items[k]? = some s) :
    (review check_4c5890a747ac_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4c5890a747ac_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4c5890a747ac_7 e k s h, applicable check_4c5890a747ac_7 e k s h⟩
example : probes check_4c5890a747ac_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十七条（节选）　市、县级人民政府古树名木主管部门依照本规定，按照职责分工对古树名木保护管理等活动进行监督检查，有权采取下列措施：（一）询问被检查单位、个人，要求其对与监督检查事项有关的情况作出说明；（二）进行现场检查；（三）查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存；（四）查封、扣押涉嫌违法活动的场所、设施或者财物。
逐项权利核对
-/
def check_5a1d8e80f35b_27 : Rule := ⟨.right, "市、县级人民政府古树名木主管部门依照本规定，按照职责分工对古树名木保护管理等活动进行监督检查，有权采取下列措施：", ["询问被检查单位、个人，要求其对与监督检查事项有关的情况作出说明", "进行现场检查", "查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存", "查封、扣押涉嫌违法活动的场所、设施或者财物"]⟩
theorem rule_5a1d8e80f35b_27 (e : Evidence) (k : Nat) (s : String) (h : check_5a1d8e80f35b_27.items[k]? = some s) :
    (review check_5a1d8e80f35b_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5a1d8e80f35b_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_5a1d8e80f35b_27 e k s h, applicable check_5a1d8e80f35b_27 e k s h⟩
example : probes check_5a1d8e80f35b_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
