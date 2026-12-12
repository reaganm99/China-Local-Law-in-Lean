import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第四条（节选）　制定和实施城乡规划，应当依据国民经济发展规划，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
依明示要求办理
-/
def check_162beafa22b5_4 : Rule := ⟨"制定和实施城乡规划，", .instruction, "依据国民经济发展规划", "遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则"⟩
theorem rule_162beafa22b5_4 (e : Evidence) :
    review check_162beafa22b5_4 e = .missing ↔ gap check_162beafa22b5_4 e :=
  gap_iff check_162beafa22b5_4 e
example : tests check_162beafa22b5_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十条（节选）　在城市、镇规划区内以出让方式提供国有土地使用权的，在国有土地使用权出让前，城市、县人民政府自然资源规划主管部门应当依据控制性详细规划，提出出让地块的规划条件，
依明示要求办理
-/
def check_162beafa22b5_20 : Rule := ⟨"在城市、镇规划区内以出让方式提供国有土地使用权的，在国有土地使用权出让前，城市、县人民政府自然资源规划主管部门", .instruction, "依据控制性详细规划", "提出出让地块的规划条件"⟩
theorem rule_162beafa22b5_20 (e : Evidence) :
    review check_162beafa22b5_20 e = .missing ↔ gap check_162beafa22b5_20 e :=
  gap_iff check_162beafa22b5_20 e
example : tests check_162beafa22b5_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十五条（节选）　在城市规划区内的村庄建设，应当按照城市规划要求，统一建设新型农村社区。
依明示要求办理
-/
def check_162beafa22b5_25 : Rule := ⟨"在城市规划区内的村庄建设，", .instruction, "按照城市规划要求", "统一建设新型农村社区"⟩
theorem rule_162beafa22b5_25 (e : Evidence) :
    review check_162beafa22b5_25 e = .missing ↔ gap check_162beafa22b5_25 e :=
  gap_iff check_162beafa22b5_25 e
example : tests check_162beafa22b5_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第七条（节选）　城市供水主管部门应当根据城市供水专项规划，编制供水设施年度建设和改造计划，
依明示要求办理
-/
def check_a9b90ffd6e59_7 : Rule := ⟨"城市供水主管部门", .instruction, "根据城市供水专项规划", "编制供水设施年度建设和改造计划"⟩
theorem rule_a9b90ffd6e59_7 (e : Evidence) :
    review check_a9b90ffd6e59_7 e = .missing ↔ gap check_a9b90ffd6e59_7 e :=
  gap_iff check_a9b90ffd6e59_7 e
example : tests check_a9b90ffd6e59_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第三条（节选）　房地产开发经营应当按照经济效益、社会效益、环境效益相统一的原则，实行全面规划、合理布局、综合开发、配套建设，
依明示要求办理
-/
def check_9fb75a0608cc_3 : Rule := ⟨"房地产开发经营", .instruction, "按照经济效益、社会效益、环境效益相统一的原则", "实行全面规划、合理布局、综合开发、配套建设"⟩
theorem rule_9fb75a0608cc_3 (e : Evidence) :
    review check_9fb75a0608cc_3 e = .missing ↔ gap check_9fb75a0608cc_3 e :=
  gap_iff check_9fb75a0608cc_3 e
example : tests check_9fb75a0608cc_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第十六条（节选）　市、县（区）人民政府应急管理部门应当根据本行政区域安全生产状况，制定安全生产年度监督检查计划，
根据实际情况办理
-/
def check_19e1887cc19d_16 : Rule := ⟨"市、县（区）人民政府应急管理部门", .circumstance, "根据本行政区域安全生产状况", "制定安全生产年度监督检查计划"⟩
theorem rule_19e1887cc19d_16 (e : Evidence) :
    review check_19e1887cc19d_16 e = .missing ↔ gap check_19e1887cc19d_16 e :=
  gap_iff check_19e1887cc19d_16 e
example : tests check_19e1887cc19d_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第三十五条（节选）　新区开发、旧城改造、道路新建扩建、小区建设以及建设大型公共建筑和设施时，应当依照国家有关规定和环境卫生专业规划，配套建设环境卫生设施，
依明示要求办理
-/
def check_c1b654bc03ab_35 : Rule := ⟨"新区开发、旧城改造、道路新建扩建、小区建设以及建设大型公共建筑和设施时，", .instruction, "依照国家有关规定和环境卫生专业规划", "配套建设环境卫生设施"⟩
theorem rule_c1b654bc03ab_35 (e : Evidence) :
    review check_c1b654bc03ab_35 e = .missing ↔ gap check_c1b654bc03ab_35 e :=
  gap_iff check_c1b654bc03ab_35 e
example : tests check_c1b654bc03ab_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十三条（节选）　市、县（区）市政设施行政主管部门应当根据城市道路、桥涵、排水等市政设施专项规划，制定市政设施年度建设计划，
依明示要求办理
-/
def check_972e51a6eb71_13 : Rule := ⟨"市、县（区）市政设施行政主管部门", .instruction, "根据城市道路、桥涵、排水等市政设施专项规划", "制定市政设施年度建设计划"⟩
theorem rule_972e51a6eb71_13 (e : Evidence) :
    review check_972e51a6eb71_13 e = .missing ↔ gap check_972e51a6eb71_13 e :=
  gap_iff check_972e51a6eb71_13 e
example : tests check_972e51a6eb71_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十六条（节选）　新建、改建、扩建的城市道路、桥梁应当按照无障碍设施工程建设标准，设置缘石坡道、盲道等无障碍设施。
依明示要求办理
-/
def check_972e51a6eb71_16 : Rule := ⟨"新建、改建、扩建的城市道路、桥梁", .instruction, "按照无障碍设施工程建设标准", "设置缘石坡道、盲道等无障碍设施"⟩
theorem rule_972e51a6eb71_16 (e : Evidence) :
    review check_972e51a6eb71_16 e = .missing ↔ gap check_972e51a6eb71_16 e :=
  gap_iff check_972e51a6eb71_16 e
example : tests check_972e51a6eb71_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十七条（节选）　市、县（区）市政设施行政主管部门应当根据本地降雨规律和暴雨内涝风险情况，明确排水出路与分区，
根据实际情况办理
-/
def check_972e51a6eb71_17 : Rule := ⟨"市、县（区）市政设施行政主管部门", .circumstance, "根据本地降雨规律和暴雨内涝风险情况", "明确排水出路与分区"⟩
theorem rule_972e51a6eb71_17 (e : Evidence) :
    review check_972e51a6eb71_17 e = .missing ↔ gap check_972e51a6eb71_17 e :=
  gap_iff check_972e51a6eb71_17 e
example : tests check_972e51a6eb71_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第七条（节选）　建设单位、勘察单位、设计单位、施工单位、工程监理单位，应当按照抗震设防要求和有关工程建设强制性标准，保证建设工程的抗震设防质量。
依明示要求办理
-/
def check_1d9a8cfb5862_7 : Rule := ⟨"建设单位、勘察单位、设计单位、施工单位、工程监理单位，", .instruction, "按照抗震设防要求和有关工程建设强制性标准", "保证建设工程的抗震设防质量"⟩
theorem rule_1d9a8cfb5862_7 (e : Evidence) :
    review check_1d9a8cfb5862_7 e = .missing ↔ gap check_1d9a8cfb5862_7 e :=
  gap_iff check_1d9a8cfb5862_7 e
example : tests check_1d9a8cfb5862_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第十七条（节选）　供电企业、售电企业、相关电力用户和使用自备电厂供电的企业等应当按照国家有关规定，承担消纳可再生能源发电量的责任。
依明示要求办理
-/
def check_97d706d20909_17 : Rule := ⟨"供电企业、售电企业、相关电力用户和使用自备电厂供电的企业等", .instruction, "按照国家有关规定", "承担消纳可再生能源发电量的责任"⟩
theorem rule_97d706d20909_17 (e : Evidence) :
    review check_97d706d20909_17 e = .missing ↔ gap check_97d706d20909_17 e :=
  gap_iff check_97d706d20909_17 e
example : tests check_97d706d20909_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第三十四条（节选）　市、县（区）人民政府应当按照国家和省级有关规定，建立审批联动机制，
依明示要求办理
-/
def check_97d706d20909_34 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家和省级有关规定", "建立审批联动机制"⟩
theorem rule_97d706d20909_34 (e : Evidence) :
    review check_97d706d20909_34 e = .missing ↔ gap check_97d706d20909_34 e :=
  gap_iff check_97d706d20909_34 e
example : tests check_97d706d20909_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十条（节选）　市、县人民政府应当按照主体功能区建设的有关规定，确定生态空间、农业空间、城镇空间范围，
依明示要求办理
-/
def check_1445905ad4fa_10 : Rule := ⟨"市、县人民政府", .instruction, "按照主体功能区建设的有关规定", "确定生态空间、农业空间、城镇空间范围"⟩
theorem rule_1445905ad4fa_10 (e : Evidence) :
    review check_1445905ad4fa_10 e = .missing ↔ gap check_1445905ad4fa_10 e :=
  gap_iff check_1445905ad4fa_10 e
example : tests check_1445905ad4fa_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十八条（节选）　市、县（区）人民政府、园区管委会应当按照海绵城市建设的要求，加强城镇防洪排涝、雨水收集利用。
依明示要求办理
-/
def check_1445905ad4fa_18 : Rule := ⟨"市、县（区）人民政府、园区管委会", .instruction, "按照海绵城市建设的要求", "加强城镇防洪排涝、雨水收集利用"⟩
theorem rule_1445905ad4fa_18 (e : Evidence) :
    review check_1445905ad4fa_18 e = .missing ↔ gap check_1445905ad4fa_18 e :=
  gap_iff check_1445905ad4fa_18 e
example : tests check_1445905ad4fa_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第十四条（节选）　县（区）人民政府、市人民政府有关部门应当按照有关规划及标准规范，组织建设与生活垃圾分类管理相适应的生活垃圾分类收集站、中转站、可回收物分拣和大件垃圾拆分中心、有害垃圾暂存点等设施，
依明示要求办理
-/
def check_31c67b253720_14 : Rule := ⟨"县（区）人民政府、市人民政府有关部门", .instruction, "按照有关规划及标准规范", "组织建设与生活垃圾分类管理相适应的生活垃圾分类收集站、中转站、可回收物分拣和大件垃圾拆分中心、有害垃圾暂存点等设施"⟩
theorem rule_31c67b253720_14 (e : Evidence) :
    review check_31c67b253720_14 e = .missing ↔ gap check_31c67b253720_14 e :=
  gap_iff check_31c67b253720_14 e
example : tests check_31c67b253720_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第十九条（节选）　市、县（区）人民政府有关部门应当按照有关法律、行政法规的规定，加强生产、销售和使用一次性用品及塑料制品污染治理的监督管理工作。
依明示要求办理
-/
def check_31c67b253720_19 : Rule := ⟨"市、县（区）人民政府有关部门", .instruction, "按照有关法律、行政法规的规定", "加强生产、销售和使用一次性用品及塑料制品污染治理的监督管理工作"⟩
theorem rule_31c67b253720_19 (e : Evidence) :
    review check_31c67b253720_19 e = .missing ↔ gap check_31c67b253720_19 e :=
  gap_iff check_31c67b253720_19 e
example : tests check_31c67b253720_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
