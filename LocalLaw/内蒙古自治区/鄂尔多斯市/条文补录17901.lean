import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第三条（节选）　养犬管理实行政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_aa6199ec458d_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_aa6199ec458d_3 (e : Evidence) (f : String → Fact) :
    ((review check_aa6199ec458d_3 e).1 = .recorded ↔
      check_aa6199ec458d_3.verbs ≠ [] ∧ e.scope check_aa6199ec458d_3.context = .yes ∧
      e.sameSubject check_aa6199ec458d_3.subject = .yes ∧
      ∀ v ∈ check_aa6199ec458d_3.verbs, e.measure v check_aa6199ec458d_3.subject = .yes) ∧
    review check_aa6199ec458d_3 {e with outcome := f} = ((review check_aa6199ec458d_3 e).1, f check_aa6199ec458d_3.subject) :=
  ⟨recorded_iff check_aa6199ec458d_3 e, outcome_independent check_aa6199ec458d_3 e f⟩
example : tests check_aa6199ec458d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第三条（节选）　城市园林绿化坚持政府主导、公众参与、科学规划、因地制宜、以人为本、生态优先、严格保护的原则。
制度和政策行动的记录与成效分核
-/
def check_0e45be31b32d_3 : Rule :=
  ⟨"城市园林绿化", ["坚持"], "政府主导、公众参与、科学规划、因地制宜、以人为本、生态优先、严格保护的原则"⟩
theorem rule_0e45be31b32d_3 (e : Evidence) (f : String → Fact) :
    ((review check_0e45be31b32d_3 e).1 = .recorded ↔
      check_0e45be31b32d_3.verbs ≠ [] ∧ e.scope check_0e45be31b32d_3.context = .yes ∧
      e.sameSubject check_0e45be31b32d_3.subject = .yes ∧
      ∀ v ∈ check_0e45be31b32d_3.verbs, e.measure v check_0e45be31b32d_3.subject = .yes) ∧
    review check_0e45be31b32d_3 {e with outcome := f} = ((review check_0e45be31b32d_3 e).1, f check_0e45be31b32d_3.subject) :=
  ⟨recorded_iff check_0e45be31b32d_3 e, outcome_independent check_0e45be31b32d_3 e f⟩
example : tests check_0e45be31b32d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三条（节选）　防治大气污染坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持规划先行、源头治理、预防为主、防治结合、区域联动、政府主导、公众参与、损害担责的原则，建立全社会共同治理的科学防治机制。
制度和政策行动的记录与成效分核
-/
def check_b092dfed780c_3 : Rule :=
  ⟨"防治大气污染", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持规划先行、源头治理、预防为主、防治结合、区域联动、政府主导、公众参与、损害担责的原则，建立全社会共同治理的科学防治机制"⟩
theorem rule_b092dfed780c_3 (e : Evidence) (f : String → Fact) :
    ((review check_b092dfed780c_3 e).1 = .recorded ↔
      check_b092dfed780c_3.verbs ≠ [] ∧ e.scope check_b092dfed780c_3.context = .yes ∧
      e.sameSubject check_b092dfed780c_3.subject = .yes ∧
      ∀ v ∈ check_b092dfed780c_3.verbs, e.measure v check_b092dfed780c_3.subject = .yes) ∧
    review check_b092dfed780c_3 {e with outcome := f} = ((review check_b092dfed780c_3 e).1, f check_b092dfed780c_3.subject) :=
  ⟨recorded_iff check_b092dfed780c_3 e, outcome_independent check_b092dfed780c_3 e f⟩
example : tests check_b092dfed780c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第五十二条（节选）　本市与呼和浩特市、包头市、乌兰察布市共同建立呼包鄂乌大气环境质量信息共享平台，实现大气污染源、环境空气质量监测与预报、气象观测、机动车排气污染检测、企业生态环境征信等信息的区域共享。
制度和政策行动的记录与成效分核
-/
def check_b092dfed780c_52 : Rule :=
  ⟨"本市与呼和浩特市、包头市、乌兰察布市共同", ["建立"], "呼包鄂乌大气环境质量信息共享平台，实现大气污染源、环境空气质量监测与预报、气象观测、机动车排气污染检测、企业生态环境征信等信息的区域共享"⟩
theorem rule_b092dfed780c_52 (e : Evidence) (f : String → Fact) :
    ((review check_b092dfed780c_52 e).1 = .recorded ↔
      check_b092dfed780c_52.verbs ≠ [] ∧ e.scope check_b092dfed780c_52.context = .yes ∧
      e.sameSubject check_b092dfed780c_52.subject = .yes ∧
      ∀ v ∈ check_b092dfed780c_52.verbs, e.measure v check_b092dfed780c_52.subject = .yes) ∧
    review check_b092dfed780c_52 {e with outcome := f} = ((review check_b092dfed780c_52 e).1, f check_b092dfed780c_52.subject) :=
  ⟨recorded_iff check_b092dfed780c_52 e, outcome_independent check_b092dfed780c_52 e f⟩
example : tests check_b092dfed780c_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第三条（节选）　天然气开发生态环境保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_f22cbfba19cb_3 : Rule :=
  ⟨"天然气开发生态环境保护", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_f22cbfba19cb_3 (e : Evidence) (f : String → Fact) :
    ((review check_f22cbfba19cb_3 e).1 = .recorded ↔
      check_f22cbfba19cb_3.verbs ≠ [] ∧ e.scope check_f22cbfba19cb_3.context = .yes ∧
      e.sameSubject check_f22cbfba19cb_3.subject = .yes ∧
      ∀ v ∈ check_f22cbfba19cb_3.verbs, e.measure v check_f22cbfba19cb_3.subject = .yes) ∧
    review check_f22cbfba19cb_3 {e with outcome := f} = ((review check_f22cbfba19cb_3 e).1, f check_f22cbfba19cb_3.subject) :=
  ⟨recorded_iff check_f22cbfba19cb_3 e, outcome_independent check_f22cbfba19cb_3 e f⟩
example : tests check_f22cbfba19cb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三条（节选）　库布其沙漠毛乌素沙地治理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持绿水青山就是金山银山的理念，统筹山水林田湖草沙一体化保护和系统治理，遵循统一规划、因地制宜，科学治理、综合施策，合理利用、兴业利民，政府主导、社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_d1405020d9d6_3 : Rule :=
  ⟨"库布其沙漠毛乌素沙地治理工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持绿水青山就是金山银山的理念，统筹山水林田湖草沙一体化保护和系统治理，遵循统一规划、因地制宜，科学治理、综合施策，合理利用、兴业利民，政府主导、社会参与的原则"⟩
theorem rule_d1405020d9d6_3 (e : Evidence) (f : String → Fact) :
    ((review check_d1405020d9d6_3 e).1 = .recorded ↔
      check_d1405020d9d6_3.verbs ≠ [] ∧ e.scope check_d1405020d9d6_3.context = .yes ∧
      e.sameSubject check_d1405020d9d6_3.subject = .yes ∧
      ∀ v ∈ check_d1405020d9d6_3.verbs, e.measure v check_d1405020d9d6_3.subject = .yes) ∧
    review check_d1405020d9d6_3 {e with outcome := f} = ((review check_d1405020d9d6_3 e).1, f check_d1405020d9d6_3.subject) :=
  ⟨recorded_iff check_d1405020d9d6_3 e, outcome_independent check_d1405020d9d6_3 e f⟩
example : tests check_d1405020d9d6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第三条（节选）　生态环境保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，树立尊重自然、顺应自然、保护自然的生态文明理念，坚持良好生态环境是最普惠的民生福祉，完善落实绿水青山就是金山银山理念的体制机制，坚持用最严格制度最严密法治保护生态环境。
制度和政策行动的记录与成效分核
-/
def check_acf0f3999ed2_3 : Rule :=
  ⟨"生态环境保护", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，树立尊重自然、顺应自然、保护自然的生态文明理念，坚持良好生态环境是最普惠的民生福祉，完善落实绿水青山就是金山银山理念的体制机制，坚持用最严格制度最严密法治保护生态环境"⟩
theorem rule_acf0f3999ed2_3 (e : Evidence) (f : String → Fact) :
    ((review check_acf0f3999ed2_3 e).1 = .recorded ↔
      check_acf0f3999ed2_3.verbs ≠ [] ∧ e.scope check_acf0f3999ed2_3.context = .yes ∧
      e.sameSubject check_acf0f3999ed2_3.subject = .yes ∧
      ∀ v ∈ check_acf0f3999ed2_3.verbs, e.measure v check_acf0f3999ed2_3.subject = .yes) ∧
    review check_acf0f3999ed2_3 {e with outcome := f} = ((review check_acf0f3999ed2_3 e).1, f check_acf0f3999ed2_3.subject) :=
  ⟨recorded_iff check_acf0f3999ed2_3 e, outcome_independent check_acf0f3999ed2_3 e f⟩
example : tests check_acf0f3999ed2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第四十五条（节选）　实施重点湿地保护工程，开展湿地生态系统服务功能价值评估，恢复湿地植被，遏制湿地面积萎缩、水质恶化的趋势，保持湿地特征，防止湿地功能退化。
制度和政策行动的记录与成效分核
-/
def check_acf0f3999ed2_45 : Rule :=
  ⟨"实施重点湿地保护工程，", ["开展"], "湿地生态系统服务功能价值评估，恢复湿地植被，遏制湿地面积萎缩、水质恶化的趋势，保持湿地特征，防止湿地功能退化"⟩
theorem rule_acf0f3999ed2_45 (e : Evidence) (f : String → Fact) :
    ((review check_acf0f3999ed2_45 e).1 = .recorded ↔
      check_acf0f3999ed2_45.verbs ≠ [] ∧ e.scope check_acf0f3999ed2_45.context = .yes ∧
      e.sameSubject check_acf0f3999ed2_45.subject = .yes ∧
      ∀ v ∈ check_acf0f3999ed2_45.verbs, e.measure v check_acf0f3999ed2_45.subject = .yes) ∧
    review check_acf0f3999ed2_45 {e with outcome := f} = ((review check_acf0f3999ed2_45 e).1, f check_acf0f3999ed2_45.subject) :=
  ⟨recorded_iff check_acf0f3999ed2_45 e, outcome_independent check_acf0f3999ed2_45 e f⟩
example : tests check_acf0f3999ed2_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
