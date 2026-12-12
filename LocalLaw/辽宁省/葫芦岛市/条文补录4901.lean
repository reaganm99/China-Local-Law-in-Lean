import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第三十六条（节选）　供热行政主管部门、热源单位和供热单位应当制定突发事件应急预案。热源单位和供热单位应当组建应急抢险队伍，备齐抢修设备、备件和材料。
两项义务分句核对
-/
def check_f36863c622a0_36 : Rule :=
  ⟨⟨"供热行政主管部门、热源单位和供热单位", .must, "制定突发事件应急预案"⟩, ⟨"热源单位和供热单位", .must, "组建应急抢险队伍，备齐抢修设备、备件和材料"⟩⟩
theorem rule_f36863c622a0_36 (e : Evidence) :
    review check_f36863c622a0_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f36863c622a0_36.first = .yes ∧ e.happened true check_f36863c622a0_36.first = desired .must) ∧
      (e.applies false check_f36863c622a0_36.second = .yes ∧ e.happened false check_f36863c622a0_36.second = desired .must) :=
  both_iff check_f36863c622a0_36 e
example : tests check_f36863c622a0_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第十八条（节选）　餐饮、娱乐、宾馆等服务性企业应当按照国家规定，采用节能、节水、节材等有利于保护生态环境的技术、设备和设施，提供绿色低碳产品，减少使用或者不使用浪费资源、污染环境的消费品。公民应当增强绿色消费意识，养成绿色消费习惯，积极购买和使用绿色低碳产品，主动减少使用一次性用品、一次性塑料制品，自觉抵制过度包装。
两项义务分句核对
-/
def check_9309fe406a6e_18 : Rule :=
  ⟨⟨"餐饮、娱乐、宾馆等服务性企业", .must, "按照国家规定，采用节能、节水、节材等有利于保护生态环境的技术、设备和设施，提供绿色低碳产品，减少使用或者不使用浪费资源、污染环境的消费品"⟩, ⟨"公民", .must, "增强绿色消费意识，养成绿色消费习惯，积极购买和使用绿色低碳产品，主动减少使用一次性用品、一次性塑料制品，自觉抵制过度包装"⟩⟩
theorem rule_9309fe406a6e_18 (e : Evidence) :
    review check_9309fe406a6e_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9309fe406a6e_18.first = .yes ∧ e.happened true check_9309fe406a6e_18.first = desired .must) ∧
      (e.applies false check_9309fe406a6e_18.second = .yes ∧ e.happened false check_9309fe406a6e_18.second = desired .must) :=
  both_iff check_9309fe406a6e_18 e
example : tests check_9309fe406a6e_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
