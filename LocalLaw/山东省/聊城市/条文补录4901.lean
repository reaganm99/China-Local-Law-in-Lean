import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第十五条（节选）　学校应当保障体育课教学质量，开展适合青少年发展的体育项目，建立完善健康知识、基本运动技能和专项运动技能相结合的体育教学模式，培养学生在基础教育阶段至少掌握两项运动技能。幼儿园和托育机构应当为幼儿提供适宜的室内外活动场地、体育器材等，开展符合幼儿特点的体育活动。
两项义务分句核对
-/
def check_b5d95046d618_15 : Rule :=
  ⟨⟨"学校", .must, "保障体育课教学质量，开展适合青少年发展的体育项目，建立完善健康知识、基本运动技能和专项运动技能相结合的体育教学模式，培养学生在基础教育阶段至少掌握两项运动技能"⟩, ⟨"幼儿园和托育机构", .must, "为幼儿提供适宜的室内外活动场地、体育器材等，开展符合幼儿特点的体育活动"⟩⟩
theorem rule_b5d95046d618_15 (e : Evidence) :
    review check_b5d95046d618_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b5d95046d618_15.first = .yes ∧ e.happened true check_b5d95046d618_15.first = desired .must) ∧
      (e.applies false check_b5d95046d618_15.second = .yes ∧ e.happened false check_b5d95046d618_15.second = desired .must) :=
  both_iff check_b5d95046d618_15 e
example : tests check_b5d95046d618_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第六条（节选）　市、大运河沿线县（市、区）人民政府应当与周边大运河沿线相关市、县（市、区）人民政府开展大运河文化主题宣传活动，深化大运河文化交流合作，整合大运河文化旅游资源，科学规划文化旅游精品线路，培育具有地域特色的运河城市品牌，推动文化产业与旅游休闲产业深度融合、协同发展。市、大运河沿线县（市、区）人民政府应当与周边大运河沿线相关市、县（市、区）人民政府加强跨区域文化遗产挖掘研究合作，整合学术资源与研究力量，系统梳理大运河历史文化脉络，共同提炼流域文化核心价值，推动文化遗产研究成果共享与转化应用。
两项义务分句核对
-/
def check_3f97e241c666_6 : Rule :=
  ⟨⟨"市、大运河沿线县（市、区）人民政府", .must, "与周边大运河沿线相关市、县（市、区）人民政府开展大运河文化主题宣传活动，深化大运河文化交流合作，整合大运河文化旅游资源，科学规划文化旅游精品线路，培育具有地域特色的运河城市品牌，推动文化产业与旅游休闲产业深度融合、协同发展"⟩, ⟨"市、大运河沿线县（市、区）人民政府", .must, "与周边大运河沿线相关市、县（市、区）人民政府加强跨区域文化遗产挖掘研究合作，整合学术资源与研究力量，系统梳理大运河历史文化脉络，共同提炼流域文化核心价值，推动文化遗产研究成果共享与转化应用"⟩⟩
theorem rule_3f97e241c666_6 (e : Evidence) :
    review check_3f97e241c666_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3f97e241c666_6.first = .yes ∧ e.happened true check_3f97e241c666_6.first = desired .must) ∧
      (e.applies false check_3f97e241c666_6.second = .yes ∧ e.happened false check_3f97e241c666_6.second = desired .must) :=
  both_iff check_3f97e241c666_6 e
example : tests check_3f97e241c666_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十二条（节选）　物业所在地的街道办事处、乡镇人民政府应当进行应急管理，根据应急管理的需要组织基本保洁、公共秩序维护等服务，至新的物业服务人入驻或者业主实施自行管理为止，相关费用由业主承担。各相关职能部门以及供水、供电、供气、供热、通信、有线电视、宽带数据传输等专业性服务组织应当予以配合。
两项义务分句核对
-/
def check_1d5ed61d42c6_42 : Rule :=
  ⟨⟨"物业所在地的街道办事处、乡镇人民政府", .must, "进行应急管理，根据应急管理的需要组织基本保洁、公共秩序维护等服务，至新的物业服务人入驻或者业主实施自行管理为止，相关费用由业主承担"⟩, ⟨"各相关职能部门以及供水、供电、供气、供热、通信、有线电视、宽带数据传输等专业性服务组织", .must, "予以配合"⟩⟩
theorem rule_1d5ed61d42c6_42 (e : Evidence) :
    review check_1d5ed61d42c6_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1d5ed61d42c6_42.first = .yes ∧ e.happened true check_1d5ed61d42c6_42.first = desired .must) ∧
      (e.applies false check_1d5ed61d42c6_42.second = .yes ∧ e.happened false check_1d5ed61d42c6_42.second = desired .must) :=
  both_iff check_1d5ed61d42c6_42 e
example : tests check_1d5ed61d42c6_42 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
