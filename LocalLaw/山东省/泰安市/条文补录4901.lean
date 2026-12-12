import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第二十八条（节选）　市、大运河沿线县（区）人民政府应当与大运河沿线相关市、县（市、区）人民政府探索开展大运河文化主题宣传活动，深化大运河文化交流合作，整合大运河文化旅游资源，科学规划文化旅游精品线路，培育具有地域特色的运河城市品牌，推动文化产业与旅游休闲产业深度融合、协同发展。市、大运河沿线县（区）人民政府应当与大运河沿线相关市、县（市、区）人民政府加强跨区域文化遗产挖掘研究合作，整合学术资源与研究力量，系统梳理大运河历史文化脉络，共同提炼流域文化核心价值，推动文化遗产研究成果共享与转化应用。
两项义务分句核对
-/
def check_ac8b46ac042b_28 : Rule :=
  ⟨⟨"市、大运河沿线县（区）人民政府", .must, "与大运河沿线相关市、县（市、区）人民政府探索开展大运河文化主题宣传活动，深化大运河文化交流合作，整合大运河文化旅游资源，科学规划文化旅游精品线路，培育具有地域特色的运河城市品牌，推动文化产业与旅游休闲产业深度融合、协同发展"⟩, ⟨"市、大运河沿线县（区）人民政府", .must, "与大运河沿线相关市、县（市、区）人民政府加强跨区域文化遗产挖掘研究合作，整合学术资源与研究力量，系统梳理大运河历史文化脉络，共同提炼流域文化核心价值，推动文化遗产研究成果共享与转化应用"⟩⟩
theorem rule_ac8b46ac042b_28 (e : Evidence) :
    review check_ac8b46ac042b_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ac8b46ac042b_28.first = .yes ∧ e.happened true check_ac8b46ac042b_28.first = desired .must) ∧
      (e.applies false check_ac8b46ac042b_28.second = .yes ∧ e.happened false check_ac8b46ac042b_28.second = desired .must) :=
  both_iff check_ac8b46ac042b_28 e
example : tests check_ac8b46ac042b_28 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
