import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第十四条（节选）　因公共利益需要征收中小学校、幼儿园土地的，应当按照中小学校、幼儿园专项规划要求，明确新校选址、建设规模、建设主体、建设周期、建设资金、搬迁时间，
依明示要求办理
-/
def check_ac034c418a84_14 : Rule := ⟨"因公共利益需要征收中小学校、幼儿园土地的，", .instruction, "按照中小学校、幼儿园专项规划要求", "明确新校选址、建设规模、建设主体、建设周期、建设资金、搬迁时间"⟩
theorem rule_ac034c418a84_14 (e : Evidence) :
    review check_ac034c418a84_14 e = .missing ↔ gap check_ac034c418a84_14 e :=
  gap_iff check_ac034c418a84_14 e
example : tests check_ac034c418a84_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当根据简化程序、便民利民、确保安全的原则，鼓励和支持民宿发展。
依明示要求办理
-/
def check_0c77b42616b3_45 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据简化程序、便民利民、确保安全的原则", "鼓励和支持民宿发展"⟩
theorem rule_0c77b42616b3_45 (e : Evidence) :
    review check_0c77b42616b3_45 e = .missing ↔ gap check_0c77b42616b3_45 e :=
  gap_iff check_0c77b42616b3_45 e
example : tests check_0c77b42616b3_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十三条（节选）　市、县（市）、乡镇人民政府应当根据经济社会发展水平和国土空间总体规划，制定近期实施规划和年度实施计划，
依明示要求办理
-/
def check_ad3f4c51018f_23 : Rule := ⟨"市、县（市）、乡镇人民政府", .instruction, "根据经济社会发展水平和国土空间总体规划", "制定近期实施规划和年度实施计划"⟩
theorem rule_ad3f4c51018f_23 (e : Evidence) :
    review check_ad3f4c51018f_23 e = .missing ↔ gap check_ad3f4c51018f_23 e :=
  gap_iff check_ad3f4c51018f_23 e
example : tests check_ad3f4c51018f_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第十四条（节选）　市、沿河县自然资源和规划主管部门应当根据大沙河保护综合规划，组织编制大沙河重点区域城市设计，
依明示要求办理
-/
def check_dbc64dfbe1ad_14 : Rule := ⟨"市、沿河县自然资源和规划主管部门", .instruction, "根据大沙河保护综合规划", "组织编制大沙河重点区域城市设计"⟩
theorem rule_dbc64dfbe1ad_14 (e : Evidence) :
    review check_dbc64dfbe1ad_14 e = .missing ↔ gap check_dbc64dfbe1ad_14 e :=
  gap_iff check_dbc64dfbe1ad_14 e
example : tests check_dbc64dfbe1ad_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第二十一条（节选）　市、沿河县（区）水行政主管部门应当根据保障生活、生产和生态环境用水的基本需要，采取有效的技术手段、工程措施进行水量调度和水位控制。
根据实际情况办理
-/
def check_dbc64dfbe1ad_21 : Rule := ⟨"市、沿河县（区）水行政主管部门", .circumstance, "根据保障生活、生产和生态环境用水的基本需要", "采取有效的技术手段、工程措施进行水量调度和水位控制"⟩
theorem rule_dbc64dfbe1ad_21 (e : Evidence) :
    review check_dbc64dfbe1ad_21 e = .missing ↔ gap check_dbc64dfbe1ad_21 e :=
  gap_iff check_dbc64dfbe1ad_21 e
example : tests check_dbc64dfbe1ad_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第十六条（节选）　市、温县人民政府文化和旅游主管部门应当按照公开、公平、公正的原则，认定、公布本级太极拳代表性传承人，
依明示要求办理
-/
def check_39c6edf11b33_16 : Rule := ⟨"市、温县人民政府文化和旅游主管部门", .instruction, "按照公开、公平、公正的原则", "认定、公布本级太极拳代表性传承人"⟩
theorem rule_39c6edf11b33_16 (e : Evidence) :
    review check_39c6edf11b33_16 e = .missing ↔ gap check_39c6edf11b33_16 e :=
  gap_iff check_39c6edf11b33_16 e
example : tests check_39c6edf11b33_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十条（节选）　市、县（市、区）环境卫生主管部门应当根据城乡生活垃圾处理专项规划，制定生活垃圾收集、转运、处理设施年度建设计划，
依明示要求办理
-/
def check_a155eacb85eb_10 : Rule := ⟨"市、县（市、区）环境卫生主管部门", .instruction, "根据城乡生活垃圾处理专项规划", "制定生活垃圾收集、转运、处理设施年度建设计划"⟩
theorem rule_a155eacb85eb_10 (e : Evidence) :
    review check_a155eacb85eb_10 e = .missing ↔ gap check_a155eacb85eb_10 e :=
  gap_iff check_a155eacb85eb_10 e
example : tests check_a155eacb85eb_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十八条（节选）　农业农村、市场监管、商务等部门应当按照各自职责，加强对果蔬生产基地、农贸市场、标准化菜场、超市的管理，
依明示要求办理
-/
def check_a155eacb85eb_18 : Rule := ⟨"农业农村、市场监管、商务等部门", .instruction, "按照各自职责", "加强对果蔬生产基地、农贸市场、标准化菜场、超市的管理"⟩
theorem rule_a155eacb85eb_18 (e : Evidence) :
    review check_a155eacb85eb_18 e = .missing ↔ gap check_a155eacb85eb_18 e :=
  gap_iff check_a155eacb85eb_18 e
example : tests check_a155eacb85eb_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
