import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第二十三条（节选）　住房和城乡建设、发展改革、自然资源、生态环境、交通运输、水利等部门根据部门职责分工，对建设项目的海绵城市设施建设规划、设计、施工、质量管理、竣工验收等各环节，以及海绵城市设施运行维护和保护情况实施全链条监督管理，发现问题应当及时督促整改。
履行时间限定核对
-/
def check_643663e2c9d1_23 : Rule :=
  ⟨"住房和城乡建设、发展改革、自然资源、生态环境、交通运输、水利等部门根据部门职责分工，对建设项目的海绵城市设施建设规划、设计、施工、质量管理、竣工验收等各环节，以及海绵城市设施运行维护和保护情况实施全链条监督管理，发现问题应当", "督促整改", .timely, none⟩
theorem rule_643663e2c9d1_23 (e : Evidence) :
    review check_643663e2c9d1_23 e = .met ↔ fulfilled check_643663e2c9d1_23 e :=
  met_iff check_643663e2c9d1_23 e
example : tests check_643663e2c9d1_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
