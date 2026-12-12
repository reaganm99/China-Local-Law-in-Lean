import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第二十五条（节选）　市、县人民政府交通运输部门应当结合发展需要，加强与边境口岸的对接协调，
结合特定情况办理
-/
def check_83876447cc30_25 : Rule := ⟨"市、县人民政府交通运输部门", .consider, "结合发展需要", "加强与边境口岸的对接协调"⟩
theorem rule_83876447cc30_25 (e : Evidence) :
    review check_83876447cc30_25 e = .missing ↔ gap check_83876447cc30_25 e :=
  gap_iff check_83876447cc30_25 e
example : tests check_83876447cc30_25 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第十八条（节选）　市、县（区）人民政府应当结合农村特点，完善自然灾害、事故灾害、公共卫生事件等突发事件应急保障体系，
结合特定情况办理
-/
def check_a2182ab675fe_18 : Rule := ⟨"市、县（区）人民政府", .consider, "结合农村特点", "完善自然灾害、事故灾害、公共卫生事件等突发事件应急保障体系"⟩
theorem rule_a2182ab675fe_18 (e : Evidence) :
    review check_a2182ab675fe_18 e = .missing ↔ gap check_a2182ab675fe_18 e :=
  gap_iff check_a2182ab675fe_18 e
example : tests check_a2182ab675fe_18 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十六条（节选）　市、县（区）人民政府应当根据工作需要，配备基本公共卫生服务工作人员，
根据实际情况办理
-/
def check_a2182ab675fe_36 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据工作需要", "配备基本公共卫生服务工作人员"⟩
theorem rule_a2182ab675fe_36 (e : Evidence) :
    review check_a2182ab675fe_36 e = .missing ↔ gap check_a2182ab675fe_36 e :=
  gap_iff check_a2182ab675fe_36 e
example : tests check_a2182ab675fe_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第六十七条（节选）　市、县（区）人民政府民政、卫生健康、市场监督管理、医疗保障等部门应当按照各自职责，公布投诉电话、信箱、电子邮箱等，
依明示要求办理
-/
def check_dfa819ccc36d_67 : Rule := ⟨"市、县（区）人民政府民政、卫生健康、市场监督管理、医疗保障等部门", .instruction, "按照各自职责", "公布投诉电话、信箱、电子邮箱等"⟩
theorem rule_dfa819ccc36d_67 (e : Evidence) :
    review check_dfa819ccc36d_67 e = .missing ↔ gap check_dfa819ccc36d_67 e :=
  gap_iff check_dfa819ccc36d_67 e
example : tests check_dfa819ccc36d_67 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第三十条（节选）　城镇新区开发、旧城改造、道路新建和改建、住宅小区建设、商业区开发、农贸市场建设等，应当按照环境卫生专业规划和环境卫生设施设置标准，配套建设和配置公共厕所、垃圾收集站（房）、垃圾收集容器等环境卫生设施，
依明示要求办理
-/
def check_0321c164980a_30 : Rule := ⟨"城镇新区开发、旧城改造、道路新建和改建、住宅小区建设、商业区开发、农贸市场建设等，", .instruction, "按照环境卫生专业规划和环境卫生设施设置标准", "配套建设和配置公共厕所、垃圾收集站（房）、垃圾收集容器等环境卫生设施"⟩
theorem rule_0321c164980a_30 (e : Evidence) :
    review check_0321c164980a_30 e = .missing ↔ gap check_0321c164980a_30 e :=
  gap_iff check_0321c164980a_30 e
example : tests check_0321c164980a_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第十二条（节选）　市、县（区）人民政府应当按照属地管理、分级负责、条块结合、全面覆盖的原则，建立和完善网格化的大气环境保护监管机制，
依明示要求办理
-/
def check_e9af02c37e22_12 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照属地管理、分级负责、条块结合、全面覆盖的原则", "建立和完善网格化的大气环境保护监管机制"⟩
theorem rule_e9af02c37e22_12 (e : Evidence) :
    review check_e9af02c37e22_12 e = .missing ↔ gap check_e9af02c37e22_12 e :=
  gap_iff check_e9af02c37e22_12 e
example : tests check_e9af02c37e22_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十二条（节选）　市、县（区）人民政府应当按照国家、省有关规定，统筹推进农村信用体系建设和乡风文明建设，
依明示要求办理
-/
def check_3fefb085defd_12 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家、省有关规定", "统筹推进农村信用体系建设和乡风文明建设"⟩
theorem rule_3fefb085defd_12 (e : Evidence) :
    review check_3fefb085defd_12 e = .missing ↔ gap check_3fefb085defd_12 e :=
  gap_iff check_3fefb085defd_12 e
example : tests check_3fefb085defd_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第十六条（节选）　共产主义青年团、妇女联合会、残疾人联合会等团体应当根据工作特点和特定群体法律需求，开展农村法治宣传教育活动，
根据实际情况办理
-/
def check_a625f311ba97_16 : Rule := ⟨"共产主义青年团、妇女联合会、残疾人联合会等团体", .circumstance, "根据工作特点和特定群体法律需求", "开展农村法治宣传教育活动"⟩
theorem rule_a625f311ba97_16 (e : Evidence) :
    review check_a625f311ba97_16 e = .missing ↔ gap check_a625f311ba97_16 e :=
  gap_iff check_a625f311ba97_16 e
example : tests check_a625f311ba97_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十八条（节选）　城市新建区域应当按照海绵城市专项规划和建设要求，进行连片建设和全过程管控，
依明示要求办理
-/
def check_8e079a8d6a6a_18 : Rule := ⟨"城市新建区域", .instruction, "按照海绵城市专项规划和建设要求", "进行连片建设和全过程管控"⟩
theorem rule_8e079a8d6a6a_18 (e : Evidence) :
    review check_8e079a8d6a6a_18 e = .missing ↔ gap check_8e079a8d6a6a_18 e :=
  gap_iff check_8e079a8d6a6a_18 e
example : tests check_8e079a8d6a6a_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
