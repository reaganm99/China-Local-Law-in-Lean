import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十一条（节选）　各种尽责形式及折算标准，由县（区）绿化委员会按照有关规定实施。
明列事项的承办核对
-/
def check_dfee331216e8_11 : Rule :=
  ⟨"各种尽责形式及折算标准", .matter, "县（区）绿化委员会按照有关规定实施"⟩
theorem rule_dfee331216e8_11 (e : Evidence) :
    review check_dfee331216e8_11 e = .recorded ↔ e.scope check_dfee331216e8_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dfee331216e8_11 e = .yes ∧ e.office check_dfee331216e8_11.handling = .yes ∧
      e.action check_dfee331216e8_11.handling = .yes :=
  recorded_iff check_dfee331216e8_11 e
example : tests check_dfee331216e8_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十二条（节选）　林权确认后，由不动产登记机构统一登记造册，核发证书。
所列节点之后的承办核对
-/
def check_dfee331216e8_12 : Rule :=
  ⟨"林权确认后", .later, "不动产登记机构统一登记造册，核发证书"⟩
theorem rule_dfee331216e8_12 (e : Evidence) :
    review check_dfee331216e8_12 e = .recorded ↔ e.scope check_dfee331216e8_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dfee331216e8_12 e = .yes ∧ e.office check_dfee331216e8_12.handling = .yes ∧
      e.action check_dfee331216e8_12.handling = .yes :=
  recorded_iff check_dfee331216e8_12 e
example : tests check_dfee331216e8_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十一条（节选）　南北两山绿化建设范围内国有宜林荒山荒地，由县（区）人民政府作为绿化用地，承包给单位和个人进行绿化。
明列事项的承办核对
-/
def check_c7b9dc5af577_11 : Rule :=
  ⟨"南北两山绿化建设范围内国有宜林荒山荒地", .matter, "县（区）人民政府作为绿化用地，承包给单位和个人进行绿化"⟩
theorem rule_c7b9dc5af577_11 (e : Evidence) :
    review check_c7b9dc5af577_11 e = .recorded ↔ e.scope check_c7b9dc5af577_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c7b9dc5af577_11 e = .yes ∧ e.office check_c7b9dc5af577_11.handling = .yes ∧
      e.action check_c7b9dc5af577_11.handling = .yes :=
  recorded_iff check_c7b9dc5af577_11 e
example : tests check_c7b9dc5af577_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十三条（节选）　承包绿化区域内的插花耕地，经国土主管部门批准，由所在乡（镇）人民政府和村民委员会另行调剂置换，用作绿化。
明列事项的承办核对
-/
def check_c7b9dc5af577_13 : Rule :=
  ⟨"承包绿化区域内的插花耕地，经国土主管部门批准", .matter, "所在乡（镇）人民政府和村民委员会另行调剂置换，用作绿化"⟩
theorem rule_c7b9dc5af577_13 (e : Evidence) :
    review check_c7b9dc5af577_13 e = .recorded ↔ e.scope check_c7b9dc5af577_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c7b9dc5af577_13 e = .yes ∧ e.office check_c7b9dc5af577_13.handling = .yes ∧
      e.action check_c7b9dc5af577_13.handling = .yes :=
  recorded_iff check_c7b9dc5af577_13 e
example : tests check_c7b9dc5af577_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十四条（节选）　国有林地在未承包期间，由市、县（区）南北两山绿化主管部门设立专业场站负责绿化和管理工作。
所列场合的承办核对
-/
def check_c7b9dc5af577_14 : Rule :=
  ⟨"国有林地在未承包期间", .atOccasion, "市、县（区）南北两山绿化主管部门设立专业场站负责绿化和管理工作"⟩
theorem rule_c7b9dc5af577_14 (e : Evidence) :
    review check_c7b9dc5af577_14 e = .recorded ↔ e.scope check_c7b9dc5af577_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c7b9dc5af577_14 e = .yes ∧ e.office check_c7b9dc5af577_14.handling = .yes ∧
      e.action check_c7b9dc5af577_14.handling = .yes :=
  recorded_iff check_c7b9dc5af577_14 e
example : tests check_c7b9dc5af577_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二十条（节选）　绿化承包者用于南北两山绿化的苗木，由南北两山绿化主管部门依据国家荒山造林的相关政策予以支持。
明列事项的承办核对
-/
def check_c7b9dc5af577_20 : Rule :=
  ⟨"绿化承包者用于南北两山绿化的苗木", .matter, "南北两山绿化主管部门依据国家荒山造林的相关政策予以支持"⟩
theorem rule_c7b9dc5af577_20 (e : Evidence) :
    review check_c7b9dc5af577_20 e = .recorded ↔ e.scope check_c7b9dc5af577_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c7b9dc5af577_20 e = .yes ∧ e.office check_c7b9dc5af577_20.handling = .yes ∧
      e.action check_c7b9dc5af577_20.handling = .yes :=
  recorded_iff check_c7b9dc5af577_20 e
example : tests check_c7b9dc5af577_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五十六条（节选）　市人民代表大会及其常务委员会通过的法规，由常务委员会提出报请批准的报告，连同该法规文本及其说明和必要的资料，一并报省人民代表大会常务委员会。
明列事项的承办核对
-/
def check_e40e3e9871ba_56 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的法规", .matter, "常务委员会提出报请批准的报告，连同该法规文本及其说明和必要的资料，一并报省人民代表大会常务委员会"⟩
theorem rule_e40e3e9871ba_56 (e : Evidence) :
    review check_e40e3e9871ba_56 e = .recorded ↔ e.scope check_e40e3e9871ba_56.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e40e3e9871ba_56 e = .yes ∧ e.office check_e40e3e9871ba_56.handling = .yes ∧
      e.action check_e40e3e9871ba_56.handling = .yes :=
  recorded_iff check_e40e3e9871ba_56 e
example : tests check_e40e3e9871ba_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第十二条（节选）　建设中产生的渣土、污泥和其他废弃物，由管理单位或者作业者及时清除。
明列事项的承办核对
-/
def check_1fa8fa7fea79_12 : Rule :=
  ⟨"建设中产生的渣土、污泥和其他废弃物", .matter, "管理单位或者作业者及时清除"⟩
theorem rule_1fa8fa7fea79_12 (e : Evidence) :
    review check_1fa8fa7fea79_12 e = .recorded ↔ e.scope check_1fa8fa7fea79_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1fa8fa7fea79_12 e = .yes ∧ e.office check_1fa8fa7fea79_12.handling = .yes ∧
      e.action check_1fa8fa7fea79_12.handling = .yes :=
  recorded_iff check_1fa8fa7fea79_12 e
example : tests check_1fa8fa7fea79_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十一条（节选）　经认定并取得认定证书的无公害蔬菜生产基地，由市农业行政主管部门绘制详图、标定实地、登记造册、设置标示，向社会公布。
明列事项的承办核对
-/
def check_903d833d992e_11 : Rule :=
  ⟨"经认定并取得认定证书的无公害蔬菜生产基地", .matter, "市农业行政主管部门绘制详图、标定实地、登记造册、设置标示，向社会公布"⟩
theorem rule_903d833d992e_11 (e : Evidence) :
    review check_903d833d992e_11 e = .recorded ↔ e.scope check_903d833d992e_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_903d833d992e_11 e = .yes ∧ e.office check_903d833d992e_11.handling = .yes ∧
      e.action check_903d833d992e_11.handling = .yes :=
  recorded_iff check_903d833d992e_11 e
example : tests check_903d833d992e_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第八十三条（节选）　在村民委员会范围内实行物业服务管理的，由村民大会或者村民代表大会决定，具体办法参照本条例执行。
明示前提的承办核对
-/
def check_1688784fbd3c_83 : Rule :=
  ⟨"在村民委员会范围内实行物业服务管理的", .ifCase, "村民大会或者村民代表大会决定，具体办法参照本条例执行"⟩
theorem rule_1688784fbd3c_83 (e : Evidence) :
    review check_1688784fbd3c_83 e = .recorded ↔ e.scope check_1688784fbd3c_83.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1688784fbd3c_83 e = .yes ∧ e.office check_1688784fbd3c_83.handling = .yes ∧
      e.action check_1688784fbd3c_83.handling = .yes :=
  recorded_iff check_1688784fbd3c_83 e
example : tests check_1688784fbd3c_83 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
