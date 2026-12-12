import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十三条（节选）　市、县(区)人民政府应当组织气象、水务、自然资源、生态环境、农业农村等与灾害性天气监测有关的单位，对灾害性天气或者气象灾害实施联合监测，实现信息资源共享。县级以上气象主管机构应当向本级人民政府及时提供气象灾害监测信息。
两项义务分句核对
-/
def check_85c3ef75d930_23 : Rule :=
  ⟨⟨"市、县(区)人民政府", .must, "组织气象、水务、自然资源、生态环境、农业农村等与灾害性天气监测有关的单位，对灾害性天气或者气象灾害实施联合监测，实现信息资源共享"⟩, ⟨"县级以上气象主管机构", .must, "向本级人民政府及时提供气象灾害监测信息"⟩⟩
theorem rule_85c3ef75d930_23 (e : Evidence) :
    review check_85c3ef75d930_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_85c3ef75d930_23.first = .yes ∧ e.happened true check_85c3ef75d930_23.first = desired .must) ∧
      (e.applies false check_85c3ef75d930_23.second = .yes ∧ e.happened false check_85c3ef75d930_23.second = desired .must) :=
  both_iff check_85c3ef75d930_23 e
example : tests check_85c3ef75d930_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
