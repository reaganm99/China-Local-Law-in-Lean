import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_1f3ec6511c3a_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_1f3ec6511c3a_11 (e : Evidence) :
    review check_1f3ec6511c3a_11 e = .missing ↔ gap check_1f3ec6511c3a_11 e :=
  gap_iff check_1f3ec6511c3a_11 e
example : tests check_1f3ec6511c3a_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第五条（节选）　市和县、区人民政府应当根据主体功能定位、发展规划以及环保安全等相关规定，科学制定产业发展政策，
依明示要求办理
-/
def check_61756dabb70e_5 : Rule := ⟨"市和县、区人民政府", .instruction, "根据主体功能定位、发展规划以及环保安全等相关规定", "科学制定产业发展政策"⟩
theorem rule_61756dabb70e_5 (e : Evidence) :
    review check_61756dabb70e_5 e = .missing ↔ gap check_61756dabb70e_5 e :=
  gap_iff check_61756dabb70e_5 e
example : tests check_61756dabb70e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十四条（节选）　市、县区人民政府应当根据经济社会发展水平、财政状况、养老服务需求变化等情况，制定和调整本地区基本养老服务清单，
根据实际情况办理
-/
def check_a25ae08e6792_24 : Rule := ⟨"市、县区人民政府", .circumstance, "根据经济社会发展水平、财政状况、养老服务需求变化等情况", "制定和调整本地区基本养老服务清单"⟩
theorem rule_a25ae08e6792_24 (e : Evidence) :
    review check_a25ae08e6792_24 e = .missing ↔ gap check_a25ae08e6792_24 e :=
  gap_iff check_a25ae08e6792_24 e
example : tests check_a25ae08e6792_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十七条（节选）　市、县区人民政府以及民政部门应当按照国家、省有关规定，开展老年人能力综合评估工作，
依明示要求办理
-/
def check_a25ae08e6792_27 : Rule := ⟨"市、县区人民政府以及民政部门", .instruction, "按照国家、省有关规定", "开展老年人能力综合评估工作"⟩
theorem rule_a25ae08e6792_27 (e : Evidence) :
    review check_a25ae08e6792_27 e = .missing ↔ gap check_a25ae08e6792_27 e :=
  gap_iff check_a25ae08e6792_27 e
example : tests check_a25ae08e6792_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第十五条（节选）　县、区人民政府水行政主管部门应当根据河道采砂规划，编制年度河道采砂计划，
依明示要求办理
-/
def check_5d04df693b27_15 : Rule := ⟨"县、区人民政府水行政主管部门", .instruction, "根据河道采砂规划", "编制年度河道采砂计划"⟩
theorem rule_5d04df693b27_15 (e : Evidence) :
    review check_5d04df693b27_15 e = .missing ↔ gap check_5d04df693b27_15 e :=
  gap_iff check_5d04df693b27_15 e
example : tests check_5d04df693b27_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第十六条（节选）　县、区人民政府水行政主管部门应当根据河道采砂规划和年度河道采砂计划以及当年水情、工情、汛情、航道变迁、砂石资源分布和补给的实际情况，组织编制河道采砂实施方案。
根据实际情况办理
-/
def check_5d04df693b27_16 : Rule := ⟨"县、区人民政府水行政主管部门", .circumstance, "根据河道采砂规划和年度河道采砂计划以及当年水情、工情、汛情、航道变迁、砂石资源分布和补给的实际情况", "组织编制河道采砂实施方案"⟩
theorem rule_5d04df693b27_16 (e : Evidence) :
    review check_5d04df693b27_16 e = .missing ↔ gap check_5d04df693b27_16 e :=
  gap_iff check_5d04df693b27_16 e
example : tests check_5d04df693b27_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
