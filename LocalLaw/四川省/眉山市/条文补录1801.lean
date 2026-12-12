import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当结合实际，及时制定、调整、完善优化营商环境的政策；
结合特定情况办理
-/
def check_3d593e3ad18e_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", .consider, "结合实际", "及时制定、调整、完善优化营商环境的政策"⟩
theorem rule_3d593e3ad18e_7 (e : Evidence) :
    review check_3d593e3ad18e_7 e = .missing ↔ gap check_3d593e3ad18e_7 e :=
  gap_iff check_3d593e3ad18e_7 e
example : tests check_3d593e3ad18e_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十一条（节选）　行业协会商会应当按照国家、四川省和本市有关规定，加强行业自律，
依明示要求办理
-/
def check_3d593e3ad18e_21 : Rule := ⟨"行业协会商会", .instruction, "按照国家、四川省和本市有关规定", "加强行业自律"⟩
theorem rule_3d593e3ad18e_21 (e : Evidence) :
    review check_3d593e3ad18e_21 e = .missing ↔ gap check_3d593e3ad18e_21 e :=
  gap_iff check_3d593e3ad18e_21 e
example : tests check_3d593e3ad18e_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第四十九条（节选）　本市人民政府、人民法院和人民检察院应当按照各自职责，建立健全知识产权维权、运营、监测预警等公共服务机制，
依明示要求办理
-/
def check_3d593e3ad18e_49 : Rule := ⟨"本市人民政府、人民法院和人民检察院", .instruction, "按照各自职责", "建立健全知识产权维权、运营、监测预警等公共服务机制"⟩
theorem rule_3d593e3ad18e_49 (e : Evidence) :
    review check_3d593e3ad18e_49 e = .missing ↔ gap check_3d593e3ad18e_49 e :=
  gap_iff check_3d593e3ad18e_49 e
example : tests check_3d593e3ad18e_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十四条（节选）　市、区县人民政府住房和城乡建设主管部门应当结合传统建筑风格和本地实际，编制农村住房建设通用图集，
结合特定情况办理
-/
def check_e94d9ca5beb4_24 : Rule := ⟨"市、区县人民政府住房和城乡建设主管部门", .consider, "结合传统建筑风格和本地实际", "编制农村住房建设通用图集"⟩
theorem rule_e94d9ca5beb4_24 (e : Evidence) :
    review check_e94d9ca5beb4_24 e = .missing ↔ gap check_e94d9ca5beb4_24 e :=
  gap_iff check_e94d9ca5beb4_24 e
example : tests check_e94d9ca5beb4_24 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第二十三条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_6fd0924362eb_23 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_6fd0924362eb_23 (e : Evidence) :
    review check_6fd0924362eb_23 e = .missing ↔ gap check_6fd0924362eb_23 e :=
  gap_iff check_6fd0924362eb_23 e
example : tests check_6fd0924362eb_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十八条（节选）　市、县人民政府城乡规划主管部门应当依据有关法律、法规、标准、技术规范，组织制定城镇规划技术管理规定，
依明示要求办理
-/
def check_adfa622165bf_18 : Rule := ⟨"市、县人民政府城乡规划主管部门", .instruction, "依据有关法律、法规、标准、技术规范", "组织制定城镇规划技术管理规定"⟩
theorem rule_adfa622165bf_18 (e : Evidence) :
    review check_adfa622165bf_18 e = .missing ↔ gap check_adfa622165bf_18 e :=
  gap_iff check_adfa622165bf_18 e
example : tests check_adfa622165bf_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十九条（节选）　从事新区开发、旧区改建、道路建设，以及住宅小区、公园、商场、车站等项目建设，应当按照环境卫生设施设置标准，配套建设垃圾收集设施、公共厕所等环境卫生设施和环卫工人休息室，
依明示要求办理
-/
def check_97d3876da6a5_49 : Rule := ⟨"从事新区开发、旧区改建、道路建设，以及住宅小区、公园、商场、车站等项目建设，", .instruction, "按照环境卫生设施设置标准", "配套建设垃圾收集设施、公共厕所等环境卫生设施和环卫工人休息室"⟩
theorem rule_97d3876da6a5_49 (e : Evidence) :
    review check_97d3876da6a5_49 e = .missing ↔ gap check_97d3876da6a5_49 e :=
  gap_iff check_97d3876da6a5_49 e
example : tests check_97d3876da6a5_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
