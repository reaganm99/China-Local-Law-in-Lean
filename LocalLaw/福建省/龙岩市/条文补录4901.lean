import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第三十二条（节选）　教育主管部门应当利用红色文化遗存建立爱国主义教育基地。各级各类教育机构应当有计划地将红色文化融入教育教学各环节，开设校本课程，开展以爱国主义教育为主题的社会实践活动。
两项义务分句核对
-/
def check_099bab24fe28_32 : Rule :=
  ⟨⟨"教育主管部门", .must, "利用红色文化遗存建立爱国主义教育基地"⟩, ⟨"各级各类教育机构", .must, "有计划地将红色文化融入教育教学各环节，开设校本课程，开展以爱国主义教育为主题的社会实践活动"⟩⟩
theorem rule_099bab24fe28_32 (e : Evidence) :
    review check_099bab24fe28_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_099bab24fe28_32.first = .yes ∧ e.happened true check_099bab24fe28_32.first = desired .must) ∧
      (e.applies false check_099bab24fe28_32.second = .yes ∧ e.happened false check_099bab24fe28_32.second = desired .must) :=
  both_iff check_099bab24fe28_32 e
example : tests check_099bab24fe28_32 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第二十一条（节选）　市、县、乡三级人民政府应当将水土流失区生态文明建设列为公共财政支持的重点，通过财政奖励、补助、补贴等方式，发挥财政的导向作用。市、县、乡三级人民政府应当支持、鼓励社会资本参与水土流失区生态文明建设，推动水土流失第三方治理，形成政府引导、市场运作、社会参与的多元化投入机制。
两项义务分句核对
-/
def check_02ca895d971c_21 : Rule :=
  ⟨⟨"市、县、乡三级人民政府", .must, "将水土流失区生态文明建设列为公共财政支持的重点，通过财政奖励、补助、补贴等方式，发挥财政的导向作用"⟩, ⟨"市、县、乡三级人民政府", .must, "支持、鼓励社会资本参与水土流失区生态文明建设，推动水土流失第三方治理，形成政府引导、市场运作、社会参与的多元化投入机制"⟩⟩
theorem rule_02ca895d971c_21 (e : Evidence) :
    review check_02ca895d971c_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_02ca895d971c_21.first = .yes ∧ e.happened true check_02ca895d971c_21.first = desired .must) ∧
      (e.applies false check_02ca895d971c_21.second = .yes ∧ e.happened false check_02ca895d971c_21.second = desired .must) :=
  both_iff check_02ca895d971c_21 e
example : tests check_02ca895d971c_21 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
