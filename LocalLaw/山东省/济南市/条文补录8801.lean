import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二十九条（节选）　采伐林木的单位和个人，应当按照采伐许可证的规定完成更新造林任务，并达到更新质量标准，
明示并列义务同案核对
-/
def check_600cb1eb0c98_29 : Rule :=
  ⟨"采伐林木的单位和个人，应当", "按照采伐许可证的规定完成更新造林任务", "达到更新质量标准"⟩
theorem rule_600cb1eb0c98_29 (e : Evidence) :
    review check_600cb1eb0c98_29 e = .both ↔ e.scope = .yes ∧ e.record check_600cb1eb0c98_29.first = .yes ∧
    e.record check_600cb1eb0c98_29.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_600cb1eb0c98_29 e
example : tests check_600cb1eb0c98_29 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第五条（节选）　探矿权人在本市从事勘查活动,必须与批准机关批准的勘查项目内容和范围一致,如实填报有关报表,并接受市和县、区国土资源主管部门的监督、检查。
明示并列义务同案核对
-/
def check_beff04350110_5 : Rule :=
  ⟨"探矿权人在本市从事勘查活动,必须", "与批准机关批准的勘查项目内容和范围一致,如实填报有关报表,", "接受市和县、区国土资源主管部门的监督、检查"⟩
theorem rule_beff04350110_5 (e : Evidence) :
    review check_beff04350110_5 e = .both ↔ e.scope = .yes ∧ e.record check_beff04350110_5.first = .yes ∧
    e.record check_beff04350110_5.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_beff04350110_5 e
example : tests check_beff04350110_5 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
