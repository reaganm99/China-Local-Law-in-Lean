import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第三条（节选）　市人民代表大会及其常务委员会依法对本市行政区域内城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规。
指定主体实际经办的核对
-/
def check_fd452a2f425b_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "依法对本市行政区域内城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规", .routine⟩
theorem rule_fd452a2f425b_3 (e : Evidence) :
    completed check_fd452a2f425b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_fd452a2f425b_3.scope = .yes ∧
    e.identity check_fd452a2f425b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fd452a2f425b_3.office check_fd452a2f425b_3.task = .yes ∧
    e.recorded check_fd452a2f425b_3.office check_fd452a2f425b_3.task = .yes ∧ routeCheck check_fd452a2f425b_3.route e = .yes :=
  completed_iff check_fd452a2f425b_3 e
example : tests check_fd452a2f425b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第八条（节选）　其他有关部门和单位在各自职责范围内做好住宅小区物业管理相关工作。
指定主体实际经办的核对
-/
def check_edf1389b5a53_8 : Rule :=
  ⟨"其他有关部门和单位", "其他有关部门和单位", "在各自职责范围内做好住宅小区物业管理相关工作", .routine⟩
theorem rule_edf1389b5a53_8 (e : Evidence) :
    completed check_edf1389b5a53_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_edf1389b5a53_8.scope = .yes ∧
    e.identity check_edf1389b5a53_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_edf1389b5a53_8.office check_edf1389b5a53_8.task = .yes ∧
    e.recorded check_edf1389b5a53_8.office check_edf1389b5a53_8.task = .yes ∧ routeCheck check_edf1389b5a53_8.route e = .yes :=
  completed_iff check_edf1389b5a53_8 e
example : tests check_edf1389b5a53_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第三十条（节选）　市、县（区）人民政府绿化行政主管部门组织推广使用林木良种，保障城乡绿化苗木需求。
指定主体实际经办的核对
-/
def check_846c0842bf23_30 : Rule :=
  ⟨"市、县（区）人民政府绿化行政主管部门", "市、县（区）人民政府绿化行政主管部门", "组织推广使用林木良种，保障城乡绿化苗木需求", .routine⟩
theorem rule_846c0842bf23_30 (e : Evidence) :
    completed check_846c0842bf23_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_846c0842bf23_30.scope = .yes ∧
    e.identity check_846c0842bf23_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_846c0842bf23_30.office check_846c0842bf23_30.task = .yes ∧
    e.recorded check_846c0842bf23_30.office check_846c0842bf23_30.task = .yes ∧ routeCheck check_846c0842bf23_30.route e = .yes :=
  completed_iff check_846c0842bf23_30 e
example : tests check_846c0842bf23_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
