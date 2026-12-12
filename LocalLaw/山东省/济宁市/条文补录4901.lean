import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第八条（节选）　养犬人应当依法文明养犬，不得损害社会公共利益和他人合法权益；
先义务后禁止分句核对
-/
def check_1d38b14489e8_8 : Rule :=
  ⟨⟨"养犬人", .must, "依法文明养犬"⟩, ⟨"养犬人", .mustNot, "损害社会公共利益和他人合法权益"⟩⟩
theorem rule_1d38b14489e8_8 (e : Evidence) :
    review check_1d38b14489e8_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1d38b14489e8_8.first = .yes ∧ e.happened true check_1d38b14489e8_8.first = desired .must) ∧
      (e.applies false check_1d38b14489e8_8.second = .yes ∧ e.happened false check_1d38b14489e8_8.second = desired .mustNot) :=
  both_iff check_1d38b14489e8_8 e
example : tests check_1d38b14489e8_8 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第五十七条（节选）　城市管理部门和其他有关部门及其工作人员应当依法履行职责，公正文明执法，不得损害公民、法人或者其他组织的合法权益；
先义务后禁止分句核对
-/
def check_4142b0dcd456_57 : Rule :=
  ⟨⟨"城市管理部门和其他有关部门及其工作人员", .must, "依法履行职责，公正文明执法"⟩, ⟨"城市管理部门和其他有关部门及其工作人员", .mustNot, "损害公民、法人或者其他组织的合法权益"⟩⟩
theorem rule_4142b0dcd456_57 (e : Evidence) :
    review check_4142b0dcd456_57 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4142b0dcd456_57.first = .yes ∧ e.happened true check_4142b0dcd456_57.first = desired .must) ∧
      (e.applies false check_4142b0dcd456_57.second = .yes ∧ e.happened false check_4142b0dcd456_57.second = desired .mustNot) :=
  both_iff check_4142b0dcd456_57 e
example : tests check_4142b0dcd456_57 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第二十五条（节选）　市、大运河沿线县（区）人民政府应当与周边大运河沿线相关市、县（市、区）人民政府加强跨区域文化遗产挖掘研究合作，整合学术资源与研究力量，系统梳理大运河历史文化脉络，共同提炼流域文化核心价值，推动文化遗产研究成果共享与转化应用。市、大运河沿线县（区）人民政府应当与周边大运河沿线相关市、县（市、区）人民政府探索开展大运河文化主题宣传活动，深化大运河文化交流合作，整合大运河文化旅游资源，科学规划文化旅游精品线路，培育具有地域特色的运河城市品牌，推动文化产业与旅游休闲产业深度融合、协同发展。
两项义务分句核对
-/
def check_1f90e138c4ab_25 : Rule :=
  ⟨⟨"市、大运河沿线县（区）人民政府", .must, "与周边大运河沿线相关市、县（市、区）人民政府加强跨区域文化遗产挖掘研究合作，整合学术资源与研究力量，系统梳理大运河历史文化脉络，共同提炼流域文化核心价值，推动文化遗产研究成果共享与转化应用"⟩, ⟨"市、大运河沿线县（区）人民政府", .must, "与周边大运河沿线相关市、县（市、区）人民政府探索开展大运河文化主题宣传活动，深化大运河文化交流合作，整合大运河文化旅游资源，科学规划文化旅游精品线路，培育具有地域特色的运河城市品牌，推动文化产业与旅游休闲产业深度融合、协同发展"⟩⟩
theorem rule_1f90e138c4ab_25 (e : Evidence) :
    review check_1f90e138c4ab_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1f90e138c4ab_25.first = .yes ∧ e.happened true check_1f90e138c4ab_25.first = desired .must) ∧
      (e.applies false check_1f90e138c4ab_25.second = .yes ∧ e.happened false check_1f90e138c4ab_25.second = desired .must) :=
  both_iff check_1f90e138c4ab_25 e
example : tests check_1f90e138c4ab_25 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
