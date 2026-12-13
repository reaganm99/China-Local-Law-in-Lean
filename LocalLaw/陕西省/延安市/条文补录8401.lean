import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第四条（节选）　市、县（市、区）精神文明建设指导委员会办公室具体负责本行政区域内文明行为促进工作。
属地管辖及办理职责核对
-/
def check_ba56def81081_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会办公室", .specific, some "本行政区域内", "文明行为促进工作"⟩
theorem rule_ba56def81081_4 (e : Evidence) :
    review check_ba56def81081_4 e = .responsible ↔ withinRemit check_ba56def81081_4 e :=
  responsible_iff check_ba56def81081_4 e
example : tests check_ba56def81081_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十四条（节选）　市、县（市、区）文化和旅游主管部门具体负责加强与周边地区相关部门之间的工作协作，
机构职责及分工核对
-/
def check_b33a8b7e0bf3_24 : Rule :=
  ⟨"市、县（市、区）文化和旅游主管部门", .specific, none, "加强与周边地区相关部门之间的工作协作"⟩
theorem rule_b33a8b7e0bf3_24 (e : Evidence) :
    review check_b33a8b7e0bf3_24 e = .responsible ↔ withinRemit check_b33a8b7e0bf3_24 e :=
  responsible_iff check_b33a8b7e0bf3_24 e
example : tests check_b33a8b7e0bf3_24 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
