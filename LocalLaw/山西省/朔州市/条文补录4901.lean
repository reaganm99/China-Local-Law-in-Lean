import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第四条（节选）　市人大常委会应当为代表提出建议、批评和意见工作提供必要条件。市人民代表大会有关专门委员会、市人大常委会相关工作机构应当为代表提出建议、批评和意见提供服务。
两项义务分句核对
-/
def check_880eefcdc7c9_4 : Rule :=
  ⟨⟨"市人大常委会", .must, "为代表提出建议、批评和意见工作提供必要条件"⟩, ⟨"市人民代表大会有关专门委员会、市人大常委会相关工作机构", .must, "为代表提出建议、批评和意见提供服务"⟩⟩
theorem rule_880eefcdc7c9_4 (e : Evidence) :
    review check_880eefcdc7c9_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_880eefcdc7c9_4.first = .yes ∧ e.happened true check_880eefcdc7c9_4.first = desired .must) ∧
      (e.applies false check_880eefcdc7c9_4.second = .yes ∧ e.happened false check_880eefcdc7c9_4.second = desired .must) :=
  both_iff check_880eefcdc7c9_4 e
example : tests check_880eefcdc7c9_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二十三条（节选）　养犬人应当文明养犬，不得虐杀、虐待、遗弃犬只和损害他人合法权益。
先义务后禁止分句核对
-/
def check_764cad82d8c7_23 : Rule :=
  ⟨⟨"养犬人", .must, "文明养犬"⟩, ⟨"养犬人", .mustNot, "虐杀、虐待、遗弃犬只和损害他人合法权益"⟩⟩
theorem rule_764cad82d8c7_23 (e : Evidence) :
    review check_764cad82d8c7_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_764cad82d8c7_23.first = .yes ∧ e.happened true check_764cad82d8c7_23.first = desired .must) ∧
      (e.applies false check_764cad82d8c7_23.second = .yes ∧ e.happened false check_764cad82d8c7_23.second = desired .mustNot) :=
  both_iff check_764cad82d8c7_23 e
example : tests check_764cad82d8c7_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
