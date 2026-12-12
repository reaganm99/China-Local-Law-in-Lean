import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十七条（节选）　市、县（区）民政部门应当建立健全养老服务评估制度，定期组织专家团队或者委托第三方专业机构，对养老服务机构的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等进行综合评估，并按照有关规定向社会公开。市、县（区）民政部门应当将养老服务评估结果作为享受相关补贴的基本依据。
两项义务分句核对
-/
def check_e0f019f0edb5_57 : Rule :=
  ⟨⟨"市、县（区）民政部门", .must, "建立健全养老服务评估制度，定期组织专家团队或者委托第三方专业机构，对养老服务机构的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等进行综合评估，并按照有关规定向社会公开"⟩, ⟨"市、县（区）民政部门", .must, "将养老服务评估结果作为享受相关补贴的基本依据"⟩⟩
theorem rule_e0f019f0edb5_57 (e : Evidence) :
    review check_e0f019f0edb5_57 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e0f019f0edb5_57.first = .yes ∧ e.happened true check_e0f019f0edb5_57.first = desired .must) ∧
      (e.applies false check_e0f019f0edb5_57.second = .yes ∧ e.happened false check_e0f019f0edb5_57.second = desired .must) :=
  both_iff check_e0f019f0edb5_57 e
example : tests check_e0f019f0edb5_57 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第三十五条（节选）　建设单位应当在规划报建图中明确标明物业服务用房的位置和面积，并纳入建设计划，同步设计、同步施工、同步交付使用，不得出售或者改变用途。
先义务后禁止分句核对
-/
def check_1688784fbd3c_35 : Rule :=
  ⟨⟨"建设单位", .must, "在规划报建图中明确标明物业服务用房的位置和面积，并纳入建设计划，同步设计、同步施工、同步交付使用"⟩, ⟨"建设单位", .mustNot, "出售或者改变用途"⟩⟩
theorem rule_1688784fbd3c_35 (e : Evidence) :
    review check_1688784fbd3c_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1688784fbd3c_35.first = .yes ∧ e.happened true check_1688784fbd3c_35.first = desired .must) ∧
      (e.applies false check_1688784fbd3c_35.second = .yes ∧ e.happened false check_1688784fbd3c_35.second = desired .mustNot) :=
  both_iff check_1688784fbd3c_35 e
example : tests check_1688784fbd3c_35 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十四条（节选）　市、县（区）科学技术、财政行政主管部门应当对利用财政性资金设立的科技项目进行跟踪监督，确保项目经费拨付及时足额到位，支出规范合理。利用财政性资金设立科技项目的单位或者个人应当将科技项目执行过程中的有关情况和信息及时向市科学技术行政主管部门报告。
两项义务分句核对
-/
def check_7e245bdd920b_44 : Rule :=
  ⟨⟨"市、县（区）科学技术、财政行政主管部门", .must, "对利用财政性资金设立的科技项目进行跟踪监督，确保项目经费拨付及时足额到位，支出规范合理"⟩, ⟨"利用财政性资金设立科技项目的单位或者个人", .must, "将科技项目执行过程中的有关情况和信息及时向市科学技术行政主管部门报告"⟩⟩
theorem rule_7e245bdd920b_44 (e : Evidence) :
    review check_7e245bdd920b_44 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7e245bdd920b_44.first = .yes ∧ e.happened true check_7e245bdd920b_44.first = desired .must) ∧
      (e.applies false check_7e245bdd920b_44.second = .yes ∧ e.happened false check_7e245bdd920b_44.second = desired .must) :=
  both_iff check_7e245bdd920b_44 e
example : tests check_7e245bdd920b_44 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十二条（节选）　高新区管委会的所属部门及其工作人员应当采取措施预防和制止垄断行为，维护高新区的市场竞争秩序，不得滥用行政权力限制正当的商业竞争。
先义务后禁止分句核对
-/
def check_946244cafcce_12 : Rule :=
  ⟨⟨"高新区管委会的所属部门及其工作人员", .must, "采取措施预防和制止垄断行为，维护高新区的市场竞争秩序"⟩, ⟨"高新区管委会的所属部门及其工作人员", .mustNot, "滥用行政权力限制正当的商业竞争"⟩⟩
theorem rule_946244cafcce_12 (e : Evidence) :
    review check_946244cafcce_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_946244cafcce_12.first = .yes ∧ e.happened true check_946244cafcce_12.first = desired .must) ∧
      (e.applies false check_946244cafcce_12.second = .yes ∧ e.happened false check_946244cafcce_12.second = desired .mustNot) :=
  both_iff check_946244cafcce_12 e
example : tests check_946244cafcce_12 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
