import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第四条（节选）　供水管理和供水事业发展坚持中国共产党的领导，以铸牢中华民族共同体意识为主线；
制度和政策行动的记录与成效分核
-/
def check_dd076b7da067_4 : Rule :=
  ⟨"供水管理和供水事业发展", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线"⟩
theorem rule_dd076b7da067_4 (e : Evidence) (f : String → Fact) :
    ((review check_dd076b7da067_4 e).1 = .recorded ↔
      check_dd076b7da067_4.verbs ≠ [] ∧ e.scope check_dd076b7da067_4.context = .yes ∧
      e.sameSubject check_dd076b7da067_4.subject = .yes ∧
      ∀ v ∈ check_dd076b7da067_4.verbs, e.measure v check_dd076b7da067_4.subject = .yes) ∧
    review check_dd076b7da067_4 {e with outcome := f} = ((review check_dd076b7da067_4 e).1, f check_dd076b7da067_4.subject) :=
  ⟨recorded_iff check_dd076b7da067_4 e, outcome_independent check_dd076b7da067_4 e f⟩
example : tests check_dd076b7da067_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第四条（节选）　湿地保护坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持保护优先、严格管理、系统治理、科学修复、合理利用，完善湿地生态系统保护制度，发挥湿地涵养水源、调节气候、改善生态环境、维护生物多样性等多种生态功能，实现生态效益、社会效益、经济效益相统一。
制度和政策行动的记录与成效分核
-/
def check_f60b14a063bb_4 : Rule :=
  ⟨"湿地保护", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持保护优先、严格管理、系统治理、科学修复、合理利用，完善湿地生态系统保护制度，发挥湿地涵养水源、调节气候、改善生态环境、维护生物多样性等多种生态功能，实现生态效益、社会效益、经济效益相统一"⟩
theorem rule_f60b14a063bb_4 (e : Evidence) (f : String → Fact) :
    ((review check_f60b14a063bb_4 e).1 = .recorded ↔
      check_f60b14a063bb_4.verbs ≠ [] ∧ e.scope check_f60b14a063bb_4.context = .yes ∧
      e.sameSubject check_f60b14a063bb_4.subject = .yes ∧
      ∀ v ∈ check_f60b14a063bb_4.verbs, e.measure v check_f60b14a063bb_4.subject = .yes) ∧
    review check_f60b14a063bb_4 {e with outcome := f} = ((review check_f60b14a063bb_4 e).1, f check_f60b14a063bb_4.subject) :=
  ⟨recorded_iff check_f60b14a063bb_4 e, outcome_independent check_f60b14a063bb_4 e f⟩
example : tests check_f60b14a063bb_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十三条（节选）　湿地资源实行有偿使用，收益用于湿地资源保护、基础设施维护和日常管理。
制度和政策行动的记录与成效分核
-/
def check_f60b14a063bb_13 : Rule :=
  ⟨"湿地资源", ["实行"], "有偿使用，收益用于湿地资源保护、基础设施维护和日常管理"⟩
theorem rule_f60b14a063bb_13 (e : Evidence) (f : String → Fact) :
    ((review check_f60b14a063bb_13 e).1 = .recorded ↔
      check_f60b14a063bb_13.verbs ≠ [] ∧ e.scope check_f60b14a063bb_13.context = .yes ∧
      e.sameSubject check_f60b14a063bb_13.subject = .yes ∧
      ∀ v ∈ check_f60b14a063bb_13.verbs, e.measure v check_f60b14a063bb_13.subject = .yes) ∧
    review check_f60b14a063bb_13 {e with outcome := f} = ((review check_f60b14a063bb_13 e).1, f check_f60b14a063bb_13.subject) :=
  ⟨recorded_iff check_f60b14a063bb_13 e, outcome_independent check_f60b14a063bb_13 e f⟩
example : tests check_f60b14a063bb_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三条（节选）　城市更新工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以人民为中心、统筹发展和安全，坚持规划引领、体检先行、科技赋能、文脉传承，坚持保护第一、应保尽保、以用促保，坚持实事求是、因地制宜、“留改拆”并举、分步实施，坚持政府引导、市场运作、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_ece0151f5db6_3 : Rule :=
  ⟨"城市更新工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以人民为中心、统筹发展和安全，坚持规划引领、体检先行、科技赋能、文脉传承，坚持保护第一、应保尽保、以用促保，坚持实事求是、因地制宜、“留改拆”并举、分步实施，坚持政府引导、市场运作、公众参与的原则"⟩
theorem rule_ece0151f5db6_3 (e : Evidence) (f : String → Fact) :
    ((review check_ece0151f5db6_3 e).1 = .recorded ↔
      check_ece0151f5db6_3.verbs ≠ [] ∧ e.scope check_ece0151f5db6_3.context = .yes ∧
      e.sameSubject check_ece0151f5db6_3.subject = .yes ∧
      ∀ v ∈ check_ece0151f5db6_3.verbs, e.measure v check_ece0151f5db6_3.subject = .yes) ∧
    review check_ece0151f5db6_3 {e with outcome := f} = ((review check_ece0151f5db6_3 e).1, f check_ece0151f5db6_3.subject) :=
  ⟨recorded_iff check_ece0151f5db6_3 e, outcome_independent check_ece0151f5db6_3 e f⟩
example : tests check_ece0151f5db6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第四十五条（节选）　涉及低效产业用地的城市更新项目，在不影响公共安全、环境保护以及特殊功能需求的前提下，鼓励在同一地块内混合布置工业、仓储、研发、办公、商业服务业等用途互利的功能。
制度和政策行动的记录与成效分核
-/
def check_ece0151f5db6_45 : Rule :=
  ⟨"涉及低效产业用地的城市更新项目，在不影响公共安全、环境保护以及特殊功能需求的前提下，", ["鼓励"], "在同一地块内混合布置工业、仓储、研发、办公、商业服务业等用途互利的功能"⟩
theorem rule_ece0151f5db6_45 (e : Evidence) (f : String → Fact) :
    ((review check_ece0151f5db6_45 e).1 = .recorded ↔
      check_ece0151f5db6_45.verbs ≠ [] ∧ e.scope check_ece0151f5db6_45.context = .yes ∧
      e.sameSubject check_ece0151f5db6_45.subject = .yes ∧
      ∀ v ∈ check_ece0151f5db6_45.verbs, e.measure v check_ece0151f5db6_45.subject = .yes) ∧
    review check_ece0151f5db6_45 {e with outcome := f} = ((review check_ece0151f5db6_45 e).1, f check_ece0151f5db6_45.subject) :=
  ⟨recorded_iff check_ece0151f5db6_45 e, outcome_independent check_ece0151f5db6_45 e f⟩
example : tests check_ece0151f5db6_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第三条（节选）　大气污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、区域联动、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_c5a1cc5473a8_3 : Rule :=
  ⟨"大气污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、区域联动、公众参与、损害担责的原则"⟩
theorem rule_c5a1cc5473a8_3 (e : Evidence) (f : String → Fact) :
    ((review check_c5a1cc5473a8_3 e).1 = .recorded ↔
      check_c5a1cc5473a8_3.verbs ≠ [] ∧ e.scope check_c5a1cc5473a8_3.context = .yes ∧
      e.sameSubject check_c5a1cc5473a8_3.subject = .yes ∧
      ∀ v ∈ check_c5a1cc5473a8_3.verbs, e.measure v check_c5a1cc5473a8_3.subject = .yes) ∧
    review check_c5a1cc5473a8_3 {e with outcome := f} = ((review check_c5a1cc5473a8_3 e).1, f check_c5a1cc5473a8_3.subject) :=
  ⟨recorded_iff check_c5a1cc5473a8_3 e, outcome_independent check_c5a1cc5473a8_3 e f⟩
example : tests check_c5a1cc5473a8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第三十九条（节选）　本市与呼和浩特市、鄂尔多斯市、乌兰察布市共同建立呼包鄂乌大气环境质量信息共享平台，实现大气污染源、环境空气质量监测与预报、气象观测、机动车排气污染检测、企业环境征信等信息的区域共享。
制度和政策行动的记录与成效分核
-/
def check_c5a1cc5473a8_39 : Rule :=
  ⟨"本市与呼和浩特市、鄂尔多斯市、乌兰察布市共同", ["建立"], "呼包鄂乌大气环境质量信息共享平台，实现大气污染源、环境空气质量监测与预报、气象观测、机动车排气污染检测、企业环境征信等信息的区域共享"⟩
theorem rule_c5a1cc5473a8_39 (e : Evidence) (f : String → Fact) :
    ((review check_c5a1cc5473a8_39 e).1 = .recorded ↔
      check_c5a1cc5473a8_39.verbs ≠ [] ∧ e.scope check_c5a1cc5473a8_39.context = .yes ∧
      e.sameSubject check_c5a1cc5473a8_39.subject = .yes ∧
      ∀ v ∈ check_c5a1cc5473a8_39.verbs, e.measure v check_c5a1cc5473a8_39.subject = .yes) ∧
    review check_c5a1cc5473a8_39 {e with outcome := f} = ((review check_c5a1cc5473a8_39 e).1, f check_c5a1cc5473a8_39.subject) :=
  ⟨recorded_iff check_c5a1cc5473a8_39 e, outcome_independent check_c5a1cc5473a8_39 e f⟩
example : tests check_c5a1cc5473a8_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第五条（节选）　志愿服务活动遵循自愿、无偿、平等、诚信、合法的原则。
制度和政策行动的记录与成效分核
-/
def check_194f17f0e88d_5 : Rule :=
  ⟨"志愿服务活动", ["遵循"], "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_194f17f0e88d_5 (e : Evidence) (f : String → Fact) :
    ((review check_194f17f0e88d_5 e).1 = .recorded ↔
      check_194f17f0e88d_5.verbs ≠ [] ∧ e.scope check_194f17f0e88d_5.context = .yes ∧
      e.sameSubject check_194f17f0e88d_5.subject = .yes ∧
      ∀ v ∈ check_194f17f0e88d_5.verbs, e.measure v check_194f17f0e88d_5.subject = .yes) ∧
    review check_194f17f0e88d_5 {e with outcome := f} = ((review check_194f17f0e88d_5 e).1, f check_194f17f0e88d_5.subject) :=
  ⟨recorded_iff check_194f17f0e88d_5 e, outcome_independent check_194f17f0e88d_5 e f⟩
example : tests check_194f17f0e88d_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第四条（节选）　水土保持坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持山水林田湖草沙一体化保护和系统治理，实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针；
制度和政策行动的记录与成效分核
-/
def check_c36a0377ffda_4 : Rule :=
  ⟨"水土保持", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持山水林田湖草沙一体化保护和系统治理，实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针"⟩
theorem rule_c36a0377ffda_4 (e : Evidence) (f : String → Fact) :
    ((review check_c36a0377ffda_4 e).1 = .recorded ↔
      check_c36a0377ffda_4.verbs ≠ [] ∧ e.scope check_c36a0377ffda_4.context = .yes ∧
      e.sameSubject check_c36a0377ffda_4.subject = .yes ∧
      ∀ v ∈ check_c36a0377ffda_4.verbs, e.measure v check_c36a0377ffda_4.subject = .yes) ∧
    review check_c36a0377ffda_4 {e with outcome := f} = ((review check_c36a0377ffda_4 e).1, f check_c36a0377ffda_4.subject) :=
  ⟨recorded_iff check_c36a0377ffda_4 e, outcome_independent check_c36a0377ffda_4 e f⟩
example : tests check_c36a0377ffda_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第十一条（节选）　市物业服务行业协会在市人民政府物业行政主管部门的指导和监督下，依法加强行业自律，规范行业行为，促进物业服务行业健康发展。
制度和政策行动的记录与成效分核
-/
def check_e2279b50fbf3_11 : Rule :=
  ⟨"市物业服务行业协会在市人民政府物业行政主管部门的指导和监督下，依法", ["加强"], "行业自律，规范行业行为，促进物业服务行业健康发展"⟩
theorem rule_e2279b50fbf3_11 (e : Evidence) (f : String → Fact) :
    ((review check_e2279b50fbf3_11 e).1 = .recorded ↔
      check_e2279b50fbf3_11.verbs ≠ [] ∧ e.scope check_e2279b50fbf3_11.context = .yes ∧
      e.sameSubject check_e2279b50fbf3_11.subject = .yes ∧
      ∀ v ∈ check_e2279b50fbf3_11.verbs, e.measure v check_e2279b50fbf3_11.subject = .yes) ∧
    review check_e2279b50fbf3_11 {e with outcome := f} = ((review check_e2279b50fbf3_11 e).1, f check_e2279b50fbf3_11.subject) :=
  ⟨recorded_iff check_e2279b50fbf3_11 e, outcome_independent check_e2279b50fbf3_11 e f⟩
example : tests check_e2279b50fbf3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
