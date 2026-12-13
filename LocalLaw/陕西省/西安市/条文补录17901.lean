import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第十一条（节选）　管理中心下设的分中心、管理部实行法人内部授权管理，在基本授权和特别授权范围内履行住房公积金管理职责。
制度和政策行动的记录与成效分核
-/
def check_aa3fb0c3dd9d_11 : Rule :=
  ⟨"管理中心下设的分中心、管理部", ["实行"], "法人内部授权管理，在基本授权和特别授权范围内履行住房公积金管理职责"⟩
theorem rule_aa3fb0c3dd9d_11 (e : Evidence) (f : String → Fact) :
    ((review check_aa3fb0c3dd9d_11 e).1 = .recorded ↔
      check_aa3fb0c3dd9d_11.verbs ≠ [] ∧ e.scope check_aa3fb0c3dd9d_11.context = .yes ∧
      e.sameSubject check_aa3fb0c3dd9d_11.subject = .yes ∧
      ∀ v ∈ check_aa3fb0c3dd9d_11.verbs, e.measure v check_aa3fb0c3dd9d_11.subject = .yes) ∧
    review check_aa3fb0c3dd9d_11 {e with outcome := f} = ((review check_aa3fb0c3dd9d_11 e).1, f check_aa3fb0c3dd9d_11.subject) :=
  ⟨recorded_iff check_aa3fb0c3dd9d_11 e, outcome_independent check_aa3fb0c3dd9d_11 e f⟩
example : tests check_aa3fb0c3dd9d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第四条（节选）　公共汽车客运遵循政府主导、社会参与、统筹规划、优先发展、安全便捷、节能环保的原则。
制度和政策行动的记录与成效分核
-/
def check_deb1de553f84_4 : Rule :=
  ⟨"公共汽车客运", ["遵循"], "政府主导、社会参与、统筹规划、优先发展、安全便捷、节能环保的原则"⟩
theorem rule_deb1de553f84_4 (e : Evidence) (f : String → Fact) :
    ((review check_deb1de553f84_4 e).1 = .recorded ↔
      check_deb1de553f84_4.verbs ≠ [] ∧ e.scope check_deb1de553f84_4.context = .yes ∧
      e.sameSubject check_deb1de553f84_4.subject = .yes ∧
      ∀ v ∈ check_deb1de553f84_4.verbs, e.measure v check_deb1de553f84_4.subject = .yes) ∧
    review check_deb1de553f84_4 {e with outcome := f} = ((review check_deb1de553f84_4 e).1, f check_deb1de553f84_4.subject) :=
  ⟨recorded_iff check_deb1de553f84_4 e, outcome_independent check_deb1de553f84_4 e f⟩
example : tests check_deb1de553f84_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四条（节选）　养老服务坚持政府主导、政策扶持、社会参与、市场运作、保障基本、适度普惠的原则，建立以居家为基础、社区为依托、机构为补充、医养相结合的养老服务体系。
制度和政策行动的记录与成效分核
-/
def check_9d9c457ca49c_4 : Rule :=
  ⟨"养老服务", ["坚持"], "政府主导、政策扶持、社会参与、市场运作、保障基本、适度普惠的原则，建立以居家为基础、社区为依托、机构为补充、医养相结合的养老服务体系"⟩
theorem rule_9d9c457ca49c_4 (e : Evidence) (f : String → Fact) :
    ((review check_9d9c457ca49c_4 e).1 = .recorded ↔
      check_9d9c457ca49c_4.verbs ≠ [] ∧ e.scope check_9d9c457ca49c_4.context = .yes ∧
      e.sameSubject check_9d9c457ca49c_4.subject = .yes ∧
      ∀ v ∈ check_9d9c457ca49c_4.verbs, e.measure v check_9d9c457ca49c_4.subject = .yes) ∧
    review check_9d9c457ca49c_4 {e with outcome := f} = ((review check_9d9c457ca49c_4 e).1, f check_9d9c457ca49c_4.subject) :=
  ⟨recorded_iff check_9d9c457ca49c_4 e, outcome_independent check_9d9c457ca49c_4 e f⟩
example : tests check_9d9c457ca49c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第七条（节选）　城市供水用水实行开发水源与计划用水、节约用水相结合，保障供水水量与保证水质并重，优先保障居民生活用水、统筹兼顾生产及其他用水的原则。
制度和政策行动的记录与成效分核
-/
def check_ae05c865e4a8_7 : Rule :=
  ⟨"城市供水用水", ["实行"], "开发水源与计划用水、节约用水相结合，保障供水水量与保证水质并重，优先保障居民生活用水、统筹兼顾生产及其他用水的原则"⟩
theorem rule_ae05c865e4a8_7 (e : Evidence) (f : String → Fact) :
    ((review check_ae05c865e4a8_7 e).1 = .recorded ↔
      check_ae05c865e4a8_7.verbs ≠ [] ∧ e.scope check_ae05c865e4a8_7.context = .yes ∧
      e.sameSubject check_ae05c865e4a8_7.subject = .yes ∧
      ∀ v ∈ check_ae05c865e4a8_7.verbs, e.measure v check_ae05c865e4a8_7.subject = .yes) ∧
    review check_ae05c865e4a8_7 {e with outcome := f} = ((review check_ae05c865e4a8_7 e).1, f check_ae05c865e4a8_7.subject) :=
  ⟨recorded_iff check_ae05c865e4a8_7 e, outcome_independent check_ae05c865e4a8_7 e f⟩
example : tests check_ae05c865e4a8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第九条（节选）　鼓励发展工业节能服务业，支持节能服务机构开展工业节能咨询、设计、评估、检测、审计、诊断、认证等服务。
制度和政策行动的记录与成效分核
-/
def check_a705fd01a9b7_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展工业节能服务业，支持节能服务机构开展工业节能咨询、设计、评估、检测、审计、诊断、认证等服务"⟩
theorem rule_a705fd01a9b7_9 (e : Evidence) (f : String → Fact) :
    ((review check_a705fd01a9b7_9 e).1 = .recorded ↔
      check_a705fd01a9b7_9.verbs ≠ [] ∧ e.scope check_a705fd01a9b7_9.context = .yes ∧
      e.sameSubject check_a705fd01a9b7_9.subject = .yes ∧
      ∀ v ∈ check_a705fd01a9b7_9.verbs, e.measure v check_a705fd01a9b7_9.subject = .yes) ∧
    review check_a705fd01a9b7_9 {e with outcome := f} = ((review check_a705fd01a9b7_9 e).1, f check_a705fd01a9b7_9.subject) :=
  ⟨recorded_iff check_a705fd01a9b7_9 e, outcome_independent check_a705fd01a9b7_9 e f⟩
example : tests check_a705fd01a9b7_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十一条（节选）　建设工程勘察、设计依法实行招标发包或者直接发包。
制度和政策行动的记录与成效分核
-/
def check_09679902a487_11 : Rule :=
  ⟨"建设工程勘察、设计依法", ["实行"], "招标发包或者直接发包"⟩
theorem rule_09679902a487_11 (e : Evidence) (f : String → Fact) :
    ((review check_09679902a487_11 e).1 = .recorded ↔
      check_09679902a487_11.verbs ≠ [] ∧ e.scope check_09679902a487_11.context = .yes ∧
      e.sameSubject check_09679902a487_11.subject = .yes ∧
      ∀ v ∈ check_09679902a487_11.verbs, e.measure v check_09679902a487_11.subject = .yes) ∧
    review check_09679902a487_11 {e with outcome := f} = ((review check_09679902a487_11 e).1, f check_09679902a487_11.subject) :=
  ⟨recorded_iff check_09679902a487_11 e, outcome_independent check_09679902a487_11 e f⟩
example : tests check_09679902a487_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十一条（节选）　政府财政全额投资建设的公共停车场和道路路内停车泊位的停车收费纳入政府非税收入管理，停车费收入上传至电子收费系统，按照管理体制全额上缴财政，实行收支两条线，并定期向社会公布。
制度和政策行动的记录与成效分核
-/
def check_e298ba20766e_41 : Rule :=
  ⟨"政府财政全额投资建设的公共停车场和道路路内停车泊位的停车收费纳入政府非税收入管理，停车费收入上传至电子收费系统，按照管理体制全额上缴财政，", ["实行"], "收支两条线，并定期向社会公布"⟩
theorem rule_e298ba20766e_41 (e : Evidence) (f : String → Fact) :
    ((review check_e298ba20766e_41 e).1 = .recorded ↔
      check_e298ba20766e_41.verbs ≠ [] ∧ e.scope check_e298ba20766e_41.context = .yes ∧
      e.sameSubject check_e298ba20766e_41.subject = .yes ∧
      ∀ v ∈ check_e298ba20766e_41.verbs, e.measure v check_e298ba20766e_41.subject = .yes) ∧
    review check_e298ba20766e_41 {e with outcome := f} = ((review check_e298ba20766e_41 e).1, f check_e298ba20766e_41.subject) :=
  ⟨recorded_iff check_e298ba20766e_41 e, outcome_independent check_e298ba20766e_41 e f⟩
example : tests check_e298ba20766e_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第四条（节选）　机动车和非道路移动机械排气污染防治坚持源头防控、综合治理、公众参与、超排担责的原则。
制度和政策行动的记录与成效分核
-/
def check_ae33cec9d551_4 : Rule :=
  ⟨"机动车和非道路移动机械排气污染防治", ["坚持"], "源头防控、综合治理、公众参与、超排担责的原则"⟩
theorem rule_ae33cec9d551_4 (e : Evidence) (f : String → Fact) :
    ((review check_ae33cec9d551_4 e).1 = .recorded ↔
      check_ae33cec9d551_4.verbs ≠ [] ∧ e.scope check_ae33cec9d551_4.context = .yes ∧
      e.sameSubject check_ae33cec9d551_4.subject = .yes ∧
      ∀ v ∈ check_ae33cec9d551_4.verbs, e.measure v check_ae33cec9d551_4.subject = .yes) ∧
    review check_ae33cec9d551_4 {e with outcome := f} = ((review check_ae33cec9d551_4 e).1, f check_ae33cec9d551_4.subject) :=
  ⟨recorded_iff check_ae33cec9d551_4 e, outcome_independent check_ae33cec9d551_4 e f⟩
example : tests check_ae33cec9d551_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第四条（节选）　物业管理活动坚持党的领导，建立健全在社区党组织领导下的居民委员会、业主委员会、物业服务企业议事协调机制，保障物业管理活动依法有序进行。
制度和政策行动的记录与成效分核
-/
def check_299bd6a0a564_4 : Rule :=
  ⟨"物业管理活动", ["坚持"], "党的领导，建立健全在社区党组织领导下的居民委员会、业主委员会、物业服务企业议事协调机制，保障物业管理活动依法有序进行"⟩
theorem rule_299bd6a0a564_4 (e : Evidence) (f : String → Fact) :
    ((review check_299bd6a0a564_4 e).1 = .recorded ↔
      check_299bd6a0a564_4.verbs ≠ [] ∧ e.scope check_299bd6a0a564_4.context = .yes ∧
      e.sameSubject check_299bd6a0a564_4.subject = .yes ∧
      ∀ v ∈ check_299bd6a0a564_4.verbs, e.measure v check_299bd6a0a564_4.subject = .yes) ∧
    review check_299bd6a0a564_4 {e with outcome := f} = ((review check_299bd6a0a564_4 e).1, f check_299bd6a0a564_4.subject) :=
  ⟨recorded_iff check_299bd6a0a564_4 e, outcome_independent check_299bd6a0a564_4 e f⟩
example : tests check_299bd6a0a564_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第二十八条（节选）　依法保障各类企业平等获取科技创新资源、享受科技创新政策，引导企业增加研发投入，促进各类创新要素向企业集聚，推动企业成为技术创新决策、研发投入、科研组织和成果转化的主体。
制度和政策行动的记录与成效分核
-/
def check_545fe7bb1520_28 : Rule :=
  ⟨"依法保障各类企业平等获取科技创新资源、享受科技创新政策，", ["引导"], "企业增加研发投入，促进各类创新要素向企业集聚，推动企业成为技术创新决策、研发投入、科研组织和成果转化的主体"⟩
theorem rule_545fe7bb1520_28 (e : Evidence) (f : String → Fact) :
    ((review check_545fe7bb1520_28 e).1 = .recorded ↔
      check_545fe7bb1520_28.verbs ≠ [] ∧ e.scope check_545fe7bb1520_28.context = .yes ∧
      e.sameSubject check_545fe7bb1520_28.subject = .yes ∧
      ∀ v ∈ check_545fe7bb1520_28.verbs, e.measure v check_545fe7bb1520_28.subject = .yes) ∧
    review check_545fe7bb1520_28 {e with outcome := f} = ((review check_545fe7bb1520_28 e).1, f check_545fe7bb1520_28.subject) :=
  ⟨recorded_iff check_545fe7bb1520_28 e, outcome_independent check_545fe7bb1520_28 e f⟩
example : tests check_545fe7bb1520_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三条（节选）　秦岭生态环境保护遵循节约优先、保护优先、自然恢复为主的方针，坚持统筹规划、综合治理、科学利用、严格监管、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_d3c2dd0ec7f5_3 : Rule :=
  ⟨"秦岭生态环境保护", ["遵循"], "节约优先、保护优先、自然恢复为主的方针，坚持统筹规划、综合治理、科学利用、严格监管、公众参与、损害担责的原则"⟩
theorem rule_d3c2dd0ec7f5_3 (e : Evidence) (f : String → Fact) :
    ((review check_d3c2dd0ec7f5_3 e).1 = .recorded ↔
      check_d3c2dd0ec7f5_3.verbs ≠ [] ∧ e.scope check_d3c2dd0ec7f5_3.context = .yes ∧
      e.sameSubject check_d3c2dd0ec7f5_3.subject = .yes ∧
      ∀ v ∈ check_d3c2dd0ec7f5_3.verbs, e.measure v check_d3c2dd0ec7f5_3.subject = .yes) ∧
    review check_d3c2dd0ec7f5_3 {e with outcome := f} = ((review check_d3c2dd0ec7f5_3 e).1, f check_d3c2dd0ec7f5_3.subject) :=
  ⟨recorded_iff check_d3c2dd0ec7f5_3 e, outcome_independent check_d3c2dd0ec7f5_3 e f⟩
example : tests check_d3c2dd0ec7f5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第三条（节选）　限制养犬实行政府部门监管、养犬人和养犬单位自律、基层组织参与、社会公众监督的原则。
制度和政策行动的记录与成效分核
-/
def check_763c0c26e42b_3 : Rule :=
  ⟨"限制养犬", ["实行"], "政府部门监管、养犬人和养犬单位自律、基层组织参与、社会公众监督的原则"⟩
theorem rule_763c0c26e42b_3 (e : Evidence) (f : String → Fact) :
    ((review check_763c0c26e42b_3 e).1 = .recorded ↔
      check_763c0c26e42b_3.verbs ≠ [] ∧ e.scope check_763c0c26e42b_3.context = .yes ∧
      e.sameSubject check_763c0c26e42b_3.subject = .yes ∧
      ∀ v ∈ check_763c0c26e42b_3.verbs, e.measure v check_763c0c26e42b_3.subject = .yes) ∧
    review check_763c0c26e42b_3 {e with outcome := f} = ((review check_763c0c26e42b_3 e).1, f check_763c0c26e42b_3.subject) :=
  ⟨recorded_iff check_763c0c26e42b_3 e, outcome_independent check_763c0c26e42b_3 e f⟩
example : tests check_763c0c26e42b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
