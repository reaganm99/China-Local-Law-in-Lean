import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第四条（节选）　市、县（市、区）精神文明建设指导机构的办事机构具体负责本行政区域内文明行为促进工作的规划计划、指导协调、督促检查、考核表彰。
属地管辖及办理职责核对
-/
def check_fadb820f5d6d_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导机构的办事机构", .specific, some "本行政区域内", "文明行为促进工作的规划计划、指导协调、督促检查、考核表彰"⟩
theorem rule_fadb820f5d6d_4 (e : Evidence) :
    review check_fadb820f5d6d_4 e = .responsible ↔ withinRemit check_fadb820f5d6d_4 e :=
  responsible_iff check_fadb820f5d6d_4 e
example : tests check_fadb820f5d6d_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
