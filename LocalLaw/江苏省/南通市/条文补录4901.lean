import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第三条（节选）　市、县（市、区）人民代表大会常务委员会和市人民代表大会专门委员会、常务委员会办事机构和工作机构应当做好代表提出议案的组织协调和服务保障工作，组织代表开展专题培训、调查研究、专业代表小组讨论等活动，协调有关机关、组织向代表通报情况，根据代表要求提供拟提议案涉及的信息资料。有关机关、组织应当为代表提出议案提供必要的条件和服务。
两项义务分句核对
-/
def check_c2046ba81427_3 : Rule :=
  ⟨⟨"市、县（市、区）人民代表大会常务委员会和市人民代表大会专门委员会、常务委员会办事机构和工作机构", .must, "做好代表提出议案的组织协调和服务保障工作，组织代表开展专题培训、调查研究、专业代表小组讨论等活动，协调有关机关、组织向代表通报情况，根据代表要求提供拟提议案涉及的信息资料"⟩, ⟨"有关机关、组织", .must, "为代表提出议案提供必要的条件和服务"⟩⟩
theorem rule_c2046ba81427_3 (e : Evidence) :
    review check_c2046ba81427_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c2046ba81427_3.first = .yes ∧ e.happened true check_c2046ba81427_3.first = desired .must) ∧
      (e.applies false check_c2046ba81427_3.second = .yes ∧ e.happened false check_c2046ba81427_3.second = desired .must) :=
  both_iff check_c2046ba81427_3 e
example : tests check_c2046ba81427_3 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
