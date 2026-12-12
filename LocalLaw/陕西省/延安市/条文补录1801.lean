import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当依据城市总体规划和市容市貌规划，编制城市停车设施建设专项规划，
依明示要求办理
-/
def check_acb4bdf41d93_24 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "依据城市总体规划和市容市貌规划", "编制城市停车设施建设专项规划"⟩
theorem rule_acb4bdf41d93_24 (e : Evidence) :
    review check_acb4bdf41d93_24 e = .missing ↔ gap check_acb4bdf41d93_24 e :=
  gap_iff check_acb4bdf41d93_24 e
example : tests check_acb4bdf41d93_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十三条（节选）　市、县（区）人民政府应当根据依法批准的水污染防治规划和实际需要，组织制定本行政区域延河流域水污染防治规划。
根据实际情况办理
-/
def check_58458c5574c3_13 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据依法批准的水污染防治规划和实际需要", "组织制定本行政区域延河流域水污染防治规划"⟩
theorem rule_58458c5574c3_13 (e : Evidence) :
    review check_58458c5574c3_13 e = .missing ↔ gap check_58458c5574c3_13 e :=
  gap_iff check_58458c5574c3_13 e
example : tests check_58458c5574c3_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第六条（节选）　工会、共青团、妇联等人民团体、企业事业单位、社会组织应当按照各自职责，做好宣传、教育、引导等文明行为促进工作。
依明示要求办理
-/
def check_ba56def81081_6 : Rule := ⟨"工会、共青团、妇联等人民团体、企业事业单位、社会组织", .instruction, "按照各自职责", "做好宣传、教育、引导等文明行为促进工作"⟩
theorem rule_ba56def81081_6 (e : Evidence) :
    review check_ba56def81081_6 e = .missing ↔ gap check_ba56def81081_6 e :=
  gap_iff check_ba56def81081_6 e
example : tests check_ba56def81081_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当根据海绵城市专项规划，坚持经济适用、急缓有序、突出重点、因地制宜的原则，
依明示要求办理
-/
def check_4c81fa3ef5d0_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .instruction, "根据海绵城市专项规划", "坚持经济适用、急缓有序、突出重点、因地制宜的原则"⟩
theorem rule_4c81fa3ef5d0_8 (e : Evidence) :
    review check_4c81fa3ef5d0_8 e = .missing ↔ gap check_4c81fa3ef5d0_8 e :=
  gap_iff check_4c81fa3ef5d0_8 e
example : tests check_4c81fa3ef5d0_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第十三条（节选）　市、县（市、区）文化主管部门应当根据专家评审委员会的审议意见和公示结果，拟订本级非物质文化遗产代表性项目名录，
根据实际情况办理
-/
def check_1a8d9de1585a_13 : Rule := ⟨"市、县（市、区）文化主管部门", .circumstance, "根据专家评审委员会的审议意见和公示结果", "拟订本级非物质文化遗产代表性项目名录"⟩
theorem rule_1a8d9de1585a_13 (e : Evidence) :
    review check_1a8d9de1585a_13 e = .missing ↔ gap check_1a8d9de1585a_13 e :=
  gap_iff check_1a8d9de1585a_13 e
example : tests check_1a8d9de1585a_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
