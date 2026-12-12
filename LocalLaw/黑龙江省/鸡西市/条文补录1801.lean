import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第九条（节选）　承担防灾避难功能的公园，应当按照国家防灾避难场所设计规范要求，建设应急避难场所和防灾、防雨等设施，
依明示要求办理
-/
def check_88088082a1b0_9 : Rule := ⟨"承担防灾避难功能的公园，", .instruction, "按照国家防灾避难场所设计规范要求", "建设应急避难场所和防灾、防雨等设施"⟩
theorem rule_88088082a1b0_9 (e : Evidence) :
    review check_88088082a1b0_9 e = .missing ↔ gap check_88088082a1b0_9 e :=
  gap_iff check_88088082a1b0_9 e
example : tests check_88088082a1b0_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第二十三条（节选）　市、县（市、区）城市管理行政主管部门应当根据市容环境卫生设施专项规划和环境卫生设施的设置标准，制定环境卫生设施建设年度实施计划，
依明示要求办理
-/
def check_d944cdefc289_23 : Rule := ⟨"市、县（市、区）城市管理行政主管部门", .instruction, "根据市容环境卫生设施专项规划和环境卫生设施的设置标准", "制定环境卫生设施建设年度实施计划"⟩
theorem rule_d944cdefc289_23 (e : Evidence) :
    review check_d944cdefc289_23 e = .missing ↔ gap check_d944cdefc289_23 e :=
  gap_iff check_d944cdefc289_23 e
example : tests check_d944cdefc289_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
