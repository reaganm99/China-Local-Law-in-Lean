import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四条（节选）　市人民代表大会行使职权，坚持严格依法办事，依照法定权限，遵循法定程序。
授权范围和办理记录
-/
def check_7790d977aa8b_4 : Rule :=
  ⟨"市人民代表大会行使职权，坚持严格依法办事，", .authorization, "依照法定权限", "遵循法定程序"⟩
theorem rule_7790d977aa8b_4 (e : Evidence) :
    review check_7790d977aa8b_4 e = .recorded ↔ e.scope check_7790d977aa8b_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7790d977aa8b_4 e = .yes ∧ e.record check_7790d977aa8b_4.action = .yes ∧
      e.follows check_7790d977aa8b_4.basis check_7790d977aa8b_4.action = .yes :=
  recorded_iff check_7790d977aa8b_4 e
example : tests check_7790d977aa8b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第五条（节选）　区、县科学技术行政部门依照职责分工负责本行政区域技术市场的管理和服务工作。
授权范围和办理记录
-/
def check_6746d94ace10_5 : Rule :=
  ⟨"区、县科学技术行政部门", .authorization, "依照职责分工", "负责本行政区域技术市场的管理和服务工作"⟩
theorem rule_6746d94ace10_5 (e : Evidence) :
    review check_6746d94ace10_5 e = .recorded ↔ e.scope check_6746d94ace10_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6746d94ace10_5 e = .yes ∧ e.record check_6746d94ace10_5.action = .yes ∧
      e.follows check_6746d94ace10_5.basis check_6746d94ace10_5.action = .yes :=
  recorded_iff check_6746d94ace10_5 e
example : tests check_6746d94ace10_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第四十四条（节选）　外国人（含无国籍人）和香港、澳门特别行政区居民、台湾地区居民的服务管理工作，按照国家相关规定执行。
明示办理依据和办理记录
-/
def check_7554387f4172_44 : Rule :=
  ⟨"外国人（含无国籍人）和香港、澳门特别行政区居民、台湾地区居民的服务管理工作，", .standard, "按照国家相关规定", "执行"⟩
theorem rule_7554387f4172_44 (e : Evidence) :
    review check_7554387f4172_44 e = .recorded ↔ e.scope check_7554387f4172_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7554387f4172_44 e = .yes ∧ e.record check_7554387f4172_44.action = .yes ∧
      e.follows check_7554387f4172_44.basis check_7554387f4172_44.action = .yes :=
  recorded_iff check_7554387f4172_44 e
example : tests check_7554387f4172_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第二条（节选）　景区分为核心保护区和外围保护区，具体范围按照市人民政府批准的景区规划确定。
明示办理依据和办理记录
-/
def check_f727755933b9_2 : Rule :=
  ⟨"景区分为核心保护区和外围保护区，具体范围", .standard, "按照市人民政府批准的景区规划", "确定"⟩
theorem rule_f727755933b9_2 (e : Evidence) :
    review check_f727755933b9_2 e = .recorded ↔ e.scope check_f727755933b9_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f727755933b9_2 e = .yes ∧ e.record check_f727755933b9_2.action = .yes ∧
      e.follows check_f727755933b9_2.basis check_f727755933b9_2.action = .yes :=
  recorded_iff check_f727755933b9_2 e
example : tests check_f727755933b9_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第十二条（节选）　按照国家和省有关交通影响评价制度的要求，对规划和建设项目实施后可能造成的交通影响进行分析、预测和评估，提出预防或者减轻不良交通影响的设计和管理方案。
明示办理依据和办理记录
-/
def check_e3b6f3942ad4_12 : Rule :=
  ⟨"", .standard, "按照国家和省有关交通影响评价制度的要求", "对规划和建设项目实施后可能造成的交通影响进行分析、预测和评估，提出预防或者减轻不良交通影响的设计和管理方案"⟩
theorem rule_e3b6f3942ad4_12 (e : Evidence) :
    review check_e3b6f3942ad4_12 e = .recorded ↔ e.scope check_e3b6f3942ad4_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e3b6f3942ad4_12 e = .yes ∧ e.record check_e3b6f3942ad4_12.action = .yes ∧
      e.follows check_e3b6f3942ad4_12.basis check_e3b6f3942ad4_12.action = .yes :=
  recorded_iff check_e3b6f3942ad4_12 e
example : tests check_e3b6f3942ad4_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十三条（节选）　推动沿江开发区绿色发展升级，根据国家、省对开发区绿色发展评估结果，对开发区产业产品、节能减排等措施进行优化调整。
所据情况和办理记录
-/
def check_44474dc3f795_43 : Rule :=
  ⟨"推动沿江开发区绿色发展升级，", .circumstance, "根据国家、省对开发区绿色发展评估结果", "对开发区产业产品、节能减排等措施进行优化调整"⟩
theorem rule_44474dc3f795_43 (e : Evidence) :
    review check_44474dc3f795_43 e = .recorded ↔ e.scope check_44474dc3f795_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_44474dc3f795_43 e = .yes ∧ e.record check_44474dc3f795_43.action = .yes ∧
      e.follows check_44474dc3f795_43.basis check_44474dc3f795_43.action = .yes :=
  recorded_iff check_44474dc3f795_43 e
example : tests check_44474dc3f795_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第三条（节选）　雨花台烈士陵园的具体范围按照国家和省批准的范围确定。
明示办理依据和办理记录
-/
def check_3cadbf8f573a_3 : Rule :=
  ⟨"雨花台烈士陵园的具体范围", .standard, "按照国家和省批准的范围", "确定"⟩
theorem rule_3cadbf8f573a_3 (e : Evidence) :
    review check_3cadbf8f573a_3 e = .recorded ↔ e.scope check_3cadbf8f573a_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3cadbf8f573a_3 e = .yes ∧ e.record check_3cadbf8f573a_3.action = .yes ∧
      e.follows check_3cadbf8f573a_3.basis check_3cadbf8f573a_3.action = .yes :=
  recorded_iff check_3cadbf8f573a_3 e
example : tests check_3cadbf8f573a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
