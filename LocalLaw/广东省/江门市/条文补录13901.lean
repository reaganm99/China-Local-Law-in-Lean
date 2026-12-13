import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第十条（节选）　常务委员会在每年第三季度向市人民代表大会代表、本市选出的省人民代表大会代表、驻本市的全国人民代表大会代表和各县（市、区）人民代表大会常务委员会、有关部门、基层立法联系点和公众征集下一年度立法项目建议。
指定主体实际经办的核对
-/
def check_3fd52927ae36_10 : Rule :=
  ⟨"常务委员会", "常务委员会", "在每年第三季度向市人民代表大会代表、本市选出的省人民代表大会代表、驻本市的全国人民代表大会代表和各县（市、区）人民代表大会常务委员会、有关部门、基层立法联系点和公众征集下一年度立法项目建议", .routine⟩
theorem rule_3fd52927ae36_10 (e : Evidence) :
    completed check_3fd52927ae36_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_3fd52927ae36_10.scope = .yes ∧
    e.identity check_3fd52927ae36_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3fd52927ae36_10.office check_3fd52927ae36_10.task = .yes ∧
    e.recorded check_3fd52927ae36_10.office check_3fd52927ae36_10.task = .yes ∧ routeCheck check_3fd52927ae36_10.route e = .yes :=
  completed_iff check_3fd52927ae36_10 e
example : tests check_3fd52927ae36_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第八条（节选）　市人民政府及有关部门根据行业共性特点，会同珠海市、中山市人民政府及有关部门研究固体废物分行业污染防治政策措施，共同推动有关行业源头减量和资源化利用。
指定主体实际经办的核对
-/
def check_f2f44e37ceb2_8 : Rule :=
  ⟨"市人民政府及有关部门", "市人民政府及有关部门", "根据行业共性特点，会同珠海市、中山市人民政府及有关部门研究固体废物分行业污染防治政策措施，共同推动有关行业源头减量和资源化利用", .routine⟩
theorem rule_f2f44e37ceb2_8 (e : Evidence) :
    completed check_f2f44e37ceb2_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_f2f44e37ceb2_8.scope = .yes ∧
    e.identity check_f2f44e37ceb2_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f2f44e37ceb2_8.office check_f2f44e37ceb2_8.task = .yes ∧
    e.recorded check_f2f44e37ceb2_8.office check_f2f44e37ceb2_8.task = .yes ∧ routeCheck check_f2f44e37ceb2_8.route e = .yes :=
  completed_iff check_f2f44e37ceb2_8 e
example : tests check_f2f44e37ceb2_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第十二条（节选）　市人民政府会同珠海市、中山市人民政府开展固体废物综合利用合作，支持采用先进适用技术，完善固体废物综合利用方式，提高综合利用水平，降低固体废物填埋处置量。
指定主体共同办理的核对
-/
def check_f2f44e37ceb2_12 : Rule :=
  ⟨"市人民政府", "市人民政府", "会同珠海市、中山市人民政府开展固体废物综合利用合作，支持采用先进适用技术，完善固体废物综合利用方式，提高综合利用水平，降低固体废物填埋处置量", .coordination⟩
theorem rule_f2f44e37ceb2_12 (e : Evidence) :
    completed check_f2f44e37ceb2_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_f2f44e37ceb2_12.scope = .yes ∧
    e.identity check_f2f44e37ceb2_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f2f44e37ceb2_12.office check_f2f44e37ceb2_12.task = .yes ∧
    e.recorded check_f2f44e37ceb2_12.office check_f2f44e37ceb2_12.task = .yes ∧ routeCheck check_f2f44e37ceb2_12.route e = .yes :=
  completed_iff check_f2f44e37ceb2_12 e
example : tests check_f2f44e37ceb2_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第六条（节选）　市人民政府文物主管部门建立海丝史迹保护专家委员会，负责海丝史迹保护的咨询、指导、评定相关工作。
指定主体实际经办的核对
-/
def check_a943fb54a33d_6 : Rule :=
  ⟨"市人民政府文物主管部门", "市人民政府文物主管部门", "建立海丝史迹保护专家委员会，负责海丝史迹保护的咨询、指导、评定相关工作", .routine⟩
theorem rule_a943fb54a33d_6 (e : Evidence) :
    completed check_a943fb54a33d_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a943fb54a33d_6.scope = .yes ∧
    e.identity check_a943fb54a33d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a943fb54a33d_6.office check_a943fb54a33d_6.task = .yes ∧
    e.recorded check_a943fb54a33d_6.office check_a943fb54a33d_6.task = .yes ∧ routeCheck check_a943fb54a33d_6.route e = .yes :=
  completed_iff check_a943fb54a33d_6 e
example : tests check_a943fb54a33d_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
