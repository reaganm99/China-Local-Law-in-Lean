import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第二十七条（节选）　推行生育保险费用社会统筹制度，由政府劳动和社会保障部门统一筹集，建立职工生育保险基金。
指定主体实际经办的核对
-/
def check_b7a8eaecd83d_27 : Rule :=
  ⟨"推行生育保险费用社会统筹制度，由", "政府劳动和社会保障部门", "统一筹集，建立职工生育保险基金", .routine⟩
theorem rule_b7a8eaecd83d_27 (e : Evidence) :
    completed check_b7a8eaecd83d_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7a8eaecd83d_27.scope = .yes ∧
    e.identity check_b7a8eaecd83d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7a8eaecd83d_27.office check_b7a8eaecd83d_27.task = .yes ∧
    e.recorded check_b7a8eaecd83d_27.office check_b7a8eaecd83d_27.task = .yes ∧ routeCheck check_b7a8eaecd83d_27.route e = .yes :=
  completed_iff check_b7a8eaecd83d_27 e
example : tests check_b7a8eaecd83d_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十六条（节选）　财政专项扶贫资金实行县级财政报账制管理，行业扶贫资金由行业部门负责管理。
指定主体实际经办的核对
-/
def check_e3cbfb10407a_46 : Rule :=
  ⟨"财政专项扶贫资金实行县级财政报账制管理，行业扶贫资金由", "行业部门", "负责管理", .routine⟩
theorem rule_e3cbfb10407a_46 (e : Evidence) :
    completed check_e3cbfb10407a_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_e3cbfb10407a_46.scope = .yes ∧
    e.identity check_e3cbfb10407a_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e3cbfb10407a_46.office check_e3cbfb10407a_46.task = .yes ∧
    e.recorded check_e3cbfb10407a_46.office check_e3cbfb10407a_46.task = .yes ∧ routeCheck check_e3cbfb10407a_46.route e = .yes :=
  completed_iff check_e3cbfb10407a_46 e
example : tests check_e3cbfb10407a_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第三十九条（节选）　地方各级人民政府对村镇供水工程运营管理实行扶持政策，按有关规定在办证、税费、电价等方面予以支持。
指定主体实际经办的核对
-/
def check_1bf635de57c3_39 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "对村镇供水工程运营管理实行扶持政策，按有关规定在办证、税费、电价等方面予以支持", .routine⟩
theorem rule_1bf635de57c3_39 (e : Evidence) :
    completed check_1bf635de57c3_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_1bf635de57c3_39.scope = .yes ∧
    e.identity check_1bf635de57c3_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1bf635de57c3_39.office check_1bf635de57c3_39.task = .yes ∧
    e.recorded check_1bf635de57c3_39.office check_1bf635de57c3_39.task = .yes ∧ routeCheck check_1bf635de57c3_39.route e = .yes :=
  completed_iff check_1bf635de57c3_39 e
example : tests check_1bf635de57c3_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
