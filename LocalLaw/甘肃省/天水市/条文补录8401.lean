import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第五条（节选）　市、县（区）人民政府发展改革、自然资源、水务、生态环境、财政、交通运输、林业草原、审计、气象等部门，按照各自职责负责海绵城市建设管理相关工作。
机构职责及分工核对
-/
def check_3391d8373615_5 : Rule :=
  ⟨"市、县（区）人民政府发展改革、自然资源、水务、生态环境、财政、交通运输、林业草原、审计、气象等部门", .division, none, "海绵城市建设管理相关工作"⟩
theorem rule_3391d8373615_5 (e : Evidence) :
    review check_3391d8373615_5 e = .responsible ↔ withinRemit check_3391d8373615_5 e :=
  responsible_iff check_3391d8373615_5 e
example : tests check_3391d8373615_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
