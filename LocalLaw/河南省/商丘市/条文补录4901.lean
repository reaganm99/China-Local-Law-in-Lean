import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第九条（节选）　使用农田机井的组织或者个人应当爱护农田机井及其配套设施，按照规定规范使用农田机井，发现农田机井及其配套设施故障或者异常的，即时报告相关管护人员或者单位。使用农田机井的组织或者个人应当配合开展农田机井及其配套设施普查、数据登记和维修等工作。
两项义务分句核对
-/
def check_436f31576348_9 : Rule :=
  ⟨⟨"使用农田机井的组织或者个人", .must, "爱护农田机井及其配套设施，按照规定规范使用农田机井，发现农田机井及其配套设施故障或者异常的，即时报告相关管护人员或者单位"⟩, ⟨"使用农田机井的组织或者个人", .must, "配合开展农田机井及其配套设施普查、数据登记和维修等工作"⟩⟩
theorem rule_436f31576348_9 (e : Evidence) :
    review check_436f31576348_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_436f31576348_9.first = .yes ∧ e.happened true check_436f31576348_9.first = desired .must) ∧
      (e.applies false check_436f31576348_9.second = .yes ∧ e.happened false check_436f31576348_9.second = desired .must) :=
  both_iff check_436f31576348_9 e
example : tests check_436f31576348_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第三十四条（节选）　废旧物品临时收购站（点）经营者应当设置围墙，采取覆盖等措施，保持收储场所及周围环境的卫生、整洁，不得有碍市容、污染环境。
先义务后禁止分句核对
-/
def check_a6c9aa1e22f1_34 : Rule :=
  ⟨⟨"废旧物品临时收购站（点）经营者", .must, "设置围墙，采取覆盖等措施，保持收储场所及周围环境的卫生、整洁"⟩, ⟨"废旧物品临时收购站（点）经营者", .mustNot, "有碍市容、污染环境"⟩⟩
theorem rule_a6c9aa1e22f1_34 (e : Evidence) :
    review check_a6c9aa1e22f1_34 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a6c9aa1e22f1_34.first = .yes ∧ e.happened true check_a6c9aa1e22f1_34.first = desired .must) ∧
      (e.applies false check_a6c9aa1e22f1_34.second = .yes ∧ e.happened false check_a6c9aa1e22f1_34.second = desired .mustNot) :=
  both_iff check_a6c9aa1e22f1_34 e
example : tests check_a6c9aa1e22f1_34 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第十四条（节选）　市、县、区人民政府及其有关部门应当与黄河故道生态林所在地相邻的其他市、县人民政府及其有关部门互通情况，预防和处置跨行政区域的损害黄河故道生态林的行为，逐步建立跨行政区域黄河故道生态林保护执法协作机制。审判机关、检察机关应当发挥审判、公益诉讼等职能，为黄河故道生态林保护提供公正高效的司法服务与保障。
两项义务分句核对
-/
def check_aba14773c211_14 : Rule :=
  ⟨⟨"市、县、区人民政府及其有关部门", .must, "与黄河故道生态林所在地相邻的其他市、县人民政府及其有关部门互通情况，预防和处置跨行政区域的损害黄河故道生态林的行为，逐步建立跨行政区域黄河故道生态林保护执法协作机制"⟩, ⟨"审判机关、检察机关", .must, "发挥审判、公益诉讼等职能，为黄河故道生态林保护提供公正高效的司法服务与保障"⟩⟩
theorem rule_aba14773c211_14 (e : Evidence) :
    review check_aba14773c211_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_aba14773c211_14.first = .yes ∧ e.happened true check_aba14773c211_14.first = desired .must) ∧
      (e.applies false check_aba14773c211_14.second = .yes ∧ e.happened false check_aba14773c211_14.second = desired .must) :=
  both_iff check_aba14773c211_14 e
example : tests check_aba14773c211_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
