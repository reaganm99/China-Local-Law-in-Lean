import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十六条（节选）　市、县（区）人民政府应当根据全域旅游发展需要，加大财政投入，
根据实际情况办理
-/
def check_6d8022041311_36 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据全域旅游发展需要", "加大财政投入"⟩
theorem rule_6d8022041311_36 (e : Evidence) :
    review check_6d8022041311_36 e = .missing ↔ gap check_6d8022041311_36 e :=
  gap_iff check_6d8022041311_36 e
example : tests check_6d8022041311_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十七条（节选）　市、县（区）人民政府应当根据全域旅游发展需要，统筹建设旅游集散中心、游客服务中心、旅游驿站，
根据实际情况办理
-/
def check_6d8022041311_37 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据全域旅游发展需要", "统筹建设旅游集散中心、游客服务中心、旅游驿站"⟩
theorem rule_6d8022041311_37 (e : Evidence) :
    review check_6d8022041311_37 e = .missing ↔ gap check_6d8022041311_37 e :=
  gap_iff check_6d8022041311_37 e
example : tests check_6d8022041311_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第二十一条（节选）　承担防灾避险功能的公园，应当根据适用的灾害类型、承担的主要功能以及相应的规划建设要求，建设应急避护场所和设施，
依明示要求办理
-/
def check_d3134a3c0314_21 : Rule := ⟨"承担防灾避险功能的公园，", .instruction, "根据适用的灾害类型、承担的主要功能以及相应的规划建设要求", "建设应急避护场所和设施"⟩
theorem rule_d3134a3c0314_21 (e : Evidence) :
    review check_d3134a3c0314_21 e = .missing ↔ gap check_d3134a3c0314_21 e :=
  gap_iff check_d3134a3c0314_21 e
example : tests check_d3134a3c0314_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第三十七条（节选）　市、县（区）人民政府民政、卫生健康、行政审批服务、市场监督管理等部门应当根据各自职责，建立健全养老服务投诉举报机制，
依明示要求办理
-/
def check_3d1a6aedcaf1_37 : Rule := ⟨"市、县（区）人民政府民政、卫生健康、行政审批服务、市场监督管理等部门", .instruction, "根据各自职责", "建立健全养老服务投诉举报机制"⟩
theorem rule_3d1a6aedcaf1_37 (e : Evidence) :
    review check_3d1a6aedcaf1_37 e = .missing ↔ gap check_3d1a6aedcaf1_37 e :=
  gap_iff check_3d1a6aedcaf1_37 e
example : tests check_3d1a6aedcaf1_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十二条（节选）　市、县（区）人民政府应当依据茶产业发展规划，制定支持日照绿茶产业发展的财政、金融等政策，
依明示要求办理
-/
def check_c8919a5c769c_32 : Rule := ⟨"市、县（区）人民政府", .instruction, "依据茶产业发展规划", "制定支持日照绿茶产业发展的财政、金融等政策"⟩
theorem rule_c8919a5c769c_32 (e : Evidence) :
    review check_c8919a5c769c_32 e = .missing ↔ gap check_c8919a5c769c_32 e :=
  gap_iff check_c8919a5c769c_32 e
example : tests check_c8919a5c769c_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第十三条（节选）　编制海岸带保护与利用规划应当根据生态环境和资源承载力、开发利用状况以及经济社会发展需要，落实生态优先、应保尽保、优化结构、强化管控的要求，
根据实际情况办理
-/
def check_12cac828da32_13 : Rule := ⟨"编制海岸带保护与利用规划", .circumstance, "根据生态环境和资源承载力、开发利用状况以及经济社会发展需要", "落实生态优先、应保尽保、优化结构、强化管控的要求"⟩
theorem rule_12cac828da32_13 (e : Evidence) :
    review check_12cac828da32_13 e = .missing ↔ gap check_12cac828da32_13 e :=
  gap_iff check_12cac828da32_13 e
example : tests check_12cac828da32_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十八条（节选）　市、区人民政府有关部门应当按照各自职责，建立海岸带珍稀物种保护制度，
依明示要求办理
-/
def check_12cac828da32_28 : Rule := ⟨"市、区人民政府有关部门", .instruction, "按照各自职责", "建立海岸带珍稀物种保护制度"⟩
theorem rule_12cac828da32_28 (e : Evidence) :
    review check_12cac828da32_28 e = .missing ↔ gap check_12cac828da32_28 e :=
  gap_iff check_12cac828da32_28 e
example : tests check_12cac828da32_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十二条（节选）　政府采购应当按照规定，优先采购可循环利用产品；
依明示要求办理
-/
def check_39147acbc030_22 : Rule := ⟨"政府采购", .instruction, "按照规定", "优先采购可循环利用产品"⟩
theorem rule_39147acbc030_22 (e : Evidence) :
    review check_39147acbc030_22 e = .missing ↔ gap check_39147acbc030_22 e :=
  gap_iff check_39147acbc030_22 e
example : tests check_39147acbc030_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十五条（节选）　农业农村、商务、市场监督管理、综合行政执法等部门应当按照职责，加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市、农副产品便民摊点的管理，
依明示要求办理
-/
def check_39147acbc030_25 : Rule := ⟨"农业农村、商务、市场监督管理、综合行政执法等部门", .instruction, "按照职责", "加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市、农副产品便民摊点的管理"⟩
theorem rule_39147acbc030_25 (e : Evidence) :
    review check_39147acbc030_25 e = .missing ↔ gap check_39147acbc030_25 e :=
  gap_iff check_39147acbc030_25 e
example : tests check_39147acbc030_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第三十七条（节选）　海洋发展部门、生态环境部门、海事部门、交通运输部门、城市管理主管部门应当按照职责，加强对海上垃圾打捞、沙滩垃圾清理、上岸垃圾处理等工作的监督管理。
依明示要求办理
-/
def check_39147acbc030_37 : Rule := ⟨"海洋发展部门、生态环境部门、海事部门、交通运输部门、城市管理主管部门", .instruction, "按照职责", "加强对海上垃圾打捞、沙滩垃圾清理、上岸垃圾处理等工作的监督管理"⟩
theorem rule_39147acbc030_37 (e : Evidence) :
    review check_39147acbc030_37 e = .missing ↔ gap check_39147acbc030_37 e :=
  gap_iff check_39147acbc030_37 e
example : tests check_39147acbc030_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
