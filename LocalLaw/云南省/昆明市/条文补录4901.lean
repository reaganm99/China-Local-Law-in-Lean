import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第九条（节选）　学校应当根据国家有关规定，将体育课和课外体育活动列入教学计划，不得削减或者挤占体育课时。
先义务后禁止分句核对
-/
def check_72f7661f52a4_9 : Rule :=
  ⟨⟨"学校", .must, "根据国家有关规定，将体育课和课外体育活动列入教学计划"⟩, ⟨"学校", .mustNot, "削减或者挤占体育课时"⟩⟩
theorem rule_72f7661f52a4_9 (e : Evidence) :
    review check_72f7661f52a4_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_72f7661f52a4_9.first = .yes ∧ e.happened true check_72f7661f52a4_9.first = desired .must) ∧
      (e.applies false check_72f7661f52a4_9.second = .yes ∧ e.happened false check_72f7661f52a4_9.second = desired .mustNot) :=
  both_iff check_72f7661f52a4_9 e
example : tests check_72f7661f52a4_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第十一条（节选）　生产经营单位新上岗的从业人员应当进行岗前安全生产教育和培训，未经安全生产教育和培训合格的从业人员，不得上岗作业。
先义务后禁止分句核对
-/
def check_805215e0c397_11 : Rule :=
  ⟨⟨"生产经营单位新上岗的从业人员", .must, "进行岗前安全生产教育和培训，未经安全生产教育和培训合格的从业人员"⟩, ⟨"生产经营单位新上岗的从业人员", .mustNot, "上岗作业"⟩⟩
theorem rule_805215e0c397_11 (e : Evidence) :
    review check_805215e0c397_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_805215e0c397_11.first = .yes ∧ e.happened true check_805215e0c397_11.first = desired .must) ∧
      (e.applies false check_805215e0c397_11.second = .yes ∧ e.happened false check_805215e0c397_11.second = desired .mustNot) :=
  both_iff check_805215e0c397_11 e
example : tests check_805215e0c397_11 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第二十一条（节选）　市、县（市、区）人民政府、各开发（度假）区管理机构及其有关部门应当采取多种形式，宣传安全生产法律、法规，增强全社会的安全生产意识。新闻媒体应当加强安全生产公益宣传，对违反安全生产法律、法规的行为进行舆论监督。
两项义务分句核对
-/
def check_805215e0c397_21 : Rule :=
  ⟨⟨"市、县（市、区）人民政府、各开发（度假）区管理机构及其有关部门", .must, "采取多种形式，宣传安全生产法律、法规，增强全社会的安全生产意识"⟩, ⟨"新闻媒体", .must, "加强安全生产公益宣传，对违反安全生产法律、法规的行为进行舆论监督"⟩⟩
theorem rule_805215e0c397_21 (e : Evidence) :
    review check_805215e0c397_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_805215e0c397_21.first = .yes ∧ e.happened true check_805215e0c397_21.first = desired .must) ∧
      (e.applies false check_805215e0c397_21.second = .yes ∧ e.happened false check_805215e0c397_21.second = desired .must) :=
  both_iff check_805215e0c397_21 e
example : tests check_805215e0c397_21 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十四条（节选）　市、县（市、区）人民政府相关部门应当依法公开监管标准和规则，对民营经济组织活动实施分类监管，采取事中、事后或者非现场监管，不得干扰民营经济组织正常生产经营活动。
先义务后禁止分句核对
-/
def check_f4e1f81339bd_24 : Rule :=
  ⟨⟨"市、县（市、区）人民政府相关部门", .must, "依法公开监管标准和规则，对民营经济组织活动实施分类监管，采取事中、事后或者非现场监管"⟩, ⟨"市、县（市、区）人民政府相关部门", .mustNot, "干扰民营经济组织正常生产经营活动"⟩⟩
theorem rule_f4e1f81339bd_24 (e : Evidence) :
    review check_f4e1f81339bd_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f4e1f81339bd_24.first = .yes ∧ e.happened true check_f4e1f81339bd_24.first = desired .must) ∧
      (e.applies false check_f4e1f81339bd_24.second = .yes ∧ e.happened false check_f4e1f81339bd_24.second = desired .mustNot) :=
  both_iff check_f4e1f81339bd_24 e
example : tests check_f4e1f81339bd_24 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
