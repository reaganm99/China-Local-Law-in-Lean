import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第十五条（节选）　市、县人民政府应当根据本地区产业发展定位制定产业引导政策，完善产业信息平台，
依明示要求办理
-/
def check_be9b4bb2d1ff_15 : Rule := ⟨"市、县人民政府", .instruction, "根据本地区产业发展定位制定产业引导政策", "完善产业信息平台"⟩
theorem rule_be9b4bb2d1ff_15 (e : Evidence) :
    review check_be9b4bb2d1ff_15 e = .missing ↔ gap check_be9b4bb2d1ff_15 e :=
  gap_iff check_be9b4bb2d1ff_15 e
example : tests check_be9b4bb2d1ff_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二十六条（节选）　市、细河流域县人民政府及政府有关部门应当按照职责，落实细河流域防汛抗旱相关预案要求，
依明示要求办理
-/
def check_99b2301e1739_26 : Rule := ⟨"市、细河流域县人民政府及政府有关部门", .instruction, "按照职责", "落实细河流域防汛抗旱相关预案要求"⟩
theorem rule_99b2301e1739_26 (e : Evidence) :
    review check_99b2301e1739_26 e = .missing ↔ gap check_99b2301e1739_26 e :=
  gap_iff check_99b2301e1739_26 e
example : tests check_99b2301e1739_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第四十条（节选）　市、细河流域县人民政府应当根据调查评估意见，采取风险防范和整治措施。
根据实际情况办理
-/
def check_99b2301e1739_40 : Rule := ⟨"市、细河流域县人民政府", .circumstance, "根据调查评估意见", "采取风险防范和整治措施"⟩
theorem rule_99b2301e1739_40 (e : Evidence) :
    review check_99b2301e1739_40 e = .missing ↔ gap check_99b2301e1739_40 e :=
  gap_iff check_99b2301e1739_40 e
example : tests check_99b2301e1739_40 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十四条（节选）　辽代城址、塔、墓葬所在地的县文物行政部门应当按照管理权限，制定辽代城址、塔、墓葬保护应急预案，
依明示要求办理
-/
def check_4552e5af0e39_14 : Rule := ⟨"辽代城址、塔、墓葬所在地的县文物行政部门", .instruction, "按照管理权限", "制定辽代城址、塔、墓葬保护应急预案"⟩
theorem rule_4552e5af0e39_14 (e : Evidence) :
    review check_4552e5af0e39_14 e = .missing ↔ gap check_4552e5af0e39_14 e :=
  gap_iff check_4552e5af0e39_14 e
example : tests check_4552e5af0e39_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第十条（节选）　市、县人民政府林业和草原行政主管部门应当根据防沙治沙规划，编制具体实施方案，
依明示要求办理
-/
def check_b8d03d69c54a_10 : Rule := ⟨"市、县人民政府林业和草原行政主管部门", .instruction, "根据防沙治沙规划", "编制具体实施方案"⟩
theorem rule_b8d03d69c54a_10 (e : Evidence) :
    review check_b8d03d69c54a_10 e = .missing ↔ gap check_b8d03d69c54a_10 e :=
  gap_iff check_b8d03d69c54a_10 e
example : tests check_b8d03d69c54a_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
