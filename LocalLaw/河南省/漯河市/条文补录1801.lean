import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第十二条（节选）　市、县人民政府城乡规划主管部门应当依据国家和省有关技术规范、规定，组织制定当地城乡规划管理技术规定，
依明示要求办理
-/
def check_a828623c4362_12 : Rule := ⟨"市、县人民政府城乡规划主管部门", .instruction, "依据国家和省有关技术规范、规定", "组织制定当地城乡规划管理技术规定"⟩
theorem rule_a828623c4362_12 (e : Evidence) :
    review check_a828623c4362_12 e = .missing ↔ gap check_a828623c4362_12 e :=
  gap_iff check_a828623c4362_12 e
example : tests check_a828623c4362_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第十四条（节选）　因大型群众性活动等情形出现客流集中、正常运营服务安排难以满足需求的，运营企业应当按照交通运输主管部门的要求，及时采取增开临时班次、缩短发车间隔、延长运营时间等有效措施，
依明示要求办理
-/
def check_897f0c3823e0_14 : Rule := ⟨"因大型群众性活动等情形出现客流集中、正常运营服务安排难以满足需求的，运营企业", .instruction, "按照交通运输主管部门的要求", "及时采取增开临时班次、缩短发车间隔、延长运营时间等有效措施"⟩
theorem rule_897f0c3823e0_14 (e : Evidence) :
    review check_897f0c3823e0_14 e = .missing ↔ gap check_897f0c3823e0_14 e :=
  gap_iff check_897f0c3823e0_14 e
example : tests check_897f0c3823e0_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第九条（节选）　市、县、区环境卫生主管部门应当根据城市生活垃圾分类管理专项规划，制定城市生活垃圾分类收集、分类运输、分类处理等设施和场所年度建设计划，
依明示要求办理
-/
def check_7c1199979800_9 : Rule := ⟨"市、县、区环境卫生主管部门", .instruction, "根据城市生活垃圾分类管理专项规划", "制定城市生活垃圾分类收集、分类运输、分类处理等设施和场所年度建设计划"⟩
theorem rule_7c1199979800_9 (e : Evidence) :
    review check_7c1199979800_9 e = .missing ↔ gap check_7c1199979800_9 e :=
  gap_iff check_7c1199979800_9 e
example : tests check_7c1199979800_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第十五条（节选）　农业农村、市场监管、商务等部门应当按照各自职责，协调联动加强果蔬生产基地、农贸市场、标准化菜市场、超市等场所的管理，
依明示要求办理
-/
def check_7c1199979800_15 : Rule := ⟨"农业农村、市场监管、商务等部门", .instruction, "按照各自职责", "协调联动加强果蔬生产基地、农贸市场、标准化菜市场、超市等场所的管理"⟩
theorem rule_7c1199979800_15 (e : Evidence) :
    review check_7c1199979800_15 e = .missing ↔ gap check_7c1199979800_15 e :=
  gap_iff check_7c1199979800_15 e
example : tests check_7c1199979800_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第九条（节选）　从事餐饮、食品加工、洗车、汽车修理、建材冲洗、工程施工等经营项目的单位和个人，应当按照国家技术规范，建设相应的油水分离装置、沉淀池等污水预处理设施，
依明示要求办理
-/
def check_eef22d6a95b2_9 : Rule := ⟨"从事餐饮、食品加工、洗车、汽车修理、建材冲洗、工程施工等经营项目的单位和个人，", .instruction, "按照国家技术规范", "建设相应的油水分离装置、沉淀池等污水预处理设施"⟩
theorem rule_eef22d6a95b2_9 (e : Evidence) :
    review check_eef22d6a95b2_9 e = .missing ↔ gap check_eef22d6a95b2_9 e :=
  gap_iff check_eef22d6a95b2_9 e
example : tests check_eef22d6a95b2_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
