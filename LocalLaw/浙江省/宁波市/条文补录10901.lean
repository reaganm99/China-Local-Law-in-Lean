import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第八条（节选）　度假区管委会按照精简、统一、效能的原则设立行政管理机构，具体负责度假区的经济和社会行政管理事务。
明示办理依据和办理记录
-/
def check_12f93dcd5b03_8 : Rule :=
  ⟨"度假区管委会", .standard, "按照精简、统一、效能的原则", "设立行政管理机构，具体负责度假区的经济和社会行政管理事务"⟩
theorem rule_12f93dcd5b03_8 (e : Evidence) :
    review check_12f93dcd5b03_8 e = .recorded ↔ e.scope check_12f93dcd5b03_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_12f93dcd5b03_8 e = .yes ∧ e.record check_12f93dcd5b03_8.action = .yes ∧
      e.follows check_12f93dcd5b03_8.basis check_12f93dcd5b03_8.action = .yes :=
  recorded_iff check_12f93dcd5b03_8 e
example : tests check_12f93dcd5b03_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第九条（节选）　乡（镇）、街道和村（居）民委员会依法设立人民调解委员会，企业事业单位、社会团体和其他组织根据需要设立人民调解委员会。
所据情况和办理记录
-/
def check_059b6c9e0ed7_9 : Rule :=
  ⟨"乡（镇）、街道和村（居）民委员会依法设立人民调解委员会，企业事业单位、社会团体和其他组织", .circumstance, "根据需要", "设立人民调解委员会"⟩
theorem rule_059b6c9e0ed7_9 (e : Evidence) :
    review check_059b6c9e0ed7_9 e = .recorded ↔ e.scope check_059b6c9e0ed7_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_059b6c9e0ed7_9 e = .yes ∧ e.record check_059b6c9e0ed7_9.action = .yes ∧
      e.follows check_059b6c9e0ed7_9.basis check_059b6c9e0ed7_9.action = .yes :=
  recorded_iff check_059b6c9e0ed7_9 e
example : tests check_059b6c9e0ed7_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第四条（节选）　市人民代表大会及其常务委员会依照法律规定的权限制定地方性法规。
授权范围和办理记录
-/
def check_ff1c158752a9_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .authorization, "依照法律规定的权限", "制定地方性法规"⟩
theorem rule_ff1c158752a9_4 (e : Evidence) :
    review check_ff1c158752a9_4 e = .recorded ↔ e.scope check_ff1c158752a9_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff1c158752a9_4 e = .yes ∧ e.record check_ff1c158752a9_4.action = .yes ∧
      e.follows check_ff1c158752a9_4.basis check_ff1c158752a9_4.action = .yes :=
  recorded_iff check_ff1c158752a9_4 e
example : tests check_ff1c158752a9_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第四十九条（节选）　农村生活污水纳入城市污水处理设施集中处理，区县（市）人民政府决定由城市污水处理设施维护运营单位对涉及的公共处理设施进行维护运营的，依照本条例规定执行。
明示办理依据和办理记录
-/
def check_6ce645655e0c_49 : Rule :=
  ⟨"农村生活污水纳入城市污水处理设施集中处理，区县（市）人民政府决定由城市污水处理设施维护运营单位对涉及的公共处理设施进行维护运营的，", .standard, "依照本条例规定", "执行"⟩
theorem rule_6ce645655e0c_49 (e : Evidence) :
    review check_6ce645655e0c_49 e = .recorded ↔ e.scope check_6ce645655e0c_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6ce645655e0c_49 e = .yes ∧ e.record check_6ce645655e0c_49.action = .yes ∧
      e.follows check_6ce645655e0c_49.basis check_6ce645655e0c_49.action = .yes :=
  recorded_iff check_6ce645655e0c_49 e
example : tests check_6ce645655e0c_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第四条（节选）　县级以上地方总工会负责本行政区域内的工会劳动保障法律监督工作，各产业、乡镇（街道）、基层工会根据本条例分别对本系统、本地区、本用人单位实施劳动保障法律监督。
明示办理依据和办理记录
-/
def check_832f856add25_4 : Rule :=
  ⟨"县级以上地方总工会负责本行政区域内的工会劳动保障法律监督工作，各产业、乡镇（街道）、基层工会", .standard, "根据本条例", "分别对本系统、本地区、本用人单位实施劳动保障法律监督"⟩
theorem rule_832f856add25_4 (e : Evidence) :
    review check_832f856add25_4 e = .recorded ↔ e.scope check_832f856add25_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_832f856add25_4 e = .yes ∧ e.record check_832f856add25_4.action = .yes ∧
      e.follows check_832f856add25_4.basis check_832f856add25_4.action = .yes :=
  recorded_iff check_832f856add25_4 e
example : tests check_832f856add25_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第四十四条（节选）　志愿者、志愿服务组织、志愿服务团队和其他组织到市外、境外开展志愿服务活动，符合本条例规定的褒扬、优待等情形的，依照本条例执行。
明示办理依据和办理记录
-/
def check_47fe2886eb36_44 : Rule :=
  ⟨"志愿者、志愿服务组织、志愿服务团队和其他组织到市外、境外开展志愿服务活动，符合本条例规定的褒扬、优待等情形的，", .standard, "依照本条例", "执行"⟩
theorem rule_47fe2886eb36_44 (e : Evidence) :
    review check_47fe2886eb36_44 e = .recorded ↔ e.scope check_47fe2886eb36_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_47fe2886eb36_44 e = .yes ∧ e.record check_47fe2886eb36_44.action = .yes ∧
      e.follows check_47fe2886eb36_44.basis check_47fe2886eb36_44.action = .yes :=
  recorded_iff check_47fe2886eb36_44 e
example : tests check_47fe2886eb36_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第四条（节选）　宁波国家高新技术产业园区管委会、大榭开发区管委会、东钱湖旅游度假区管委会以及市人民政府依法设立的其他区域性派出机构（以下统称市政府派出机构），根据授权承担各自职责范围内的文物保护工作。
授权范围和办理记录
-/
def check_0620c51a80d2_4 : Rule :=
  ⟨"宁波国家高新技术产业园区管委会、大榭开发区管委会、东钱湖旅游度假区管委会以及市人民政府依法设立的其他区域性派出机构（以下统称市政府派出机构），", .authorization, "根据授权", "承担各自职责范围内的文物保护工作"⟩
theorem rule_0620c51a80d2_4 (e : Evidence) :
    review check_0620c51a80d2_4 e = .recorded ↔ e.scope check_0620c51a80d2_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0620c51a80d2_4 e = .yes ∧ e.record check_0620c51a80d2_4.action = .yes ∧
      e.follows check_0620c51a80d2_4.basis check_0620c51a80d2_4.action = .yes :=
  recorded_iff check_0620c51a80d2_4 e
example : tests check_0620c51a80d2_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第四条（节选）　市和区县（市）其他有关部门在本级人民政府的领导下，按照防洪责任制分工，负责有关的防洪工作。
授权范围和办理记录
-/
def check_80df588a594a_4 : Rule :=
  ⟨"市和区县（市）其他有关部门在本级人民政府的领导下，", .authorization, "按照防洪责任制分工", "负责有关的防洪工作"⟩
theorem rule_80df588a594a_4 (e : Evidence) :
    review check_80df588a594a_4 e = .recorded ↔ e.scope check_80df588a594a_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_80df588a594a_4 e = .yes ∧ e.record check_80df588a594a_4.action = .yes ∧
      e.follows check_80df588a594a_4.basis check_80df588a594a_4.action = .yes :=
  recorded_iff check_80df588a594a_4 e
example : tests check_80df588a594a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
