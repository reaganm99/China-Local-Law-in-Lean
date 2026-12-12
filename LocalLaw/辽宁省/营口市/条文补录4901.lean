import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第三十六条（节选）　国家机关、企事业单位、社会组织应当将文明行为规范纳入本单位职业规范要求，作为本单位入职培训、岗位培训内容。窗口行业、单位应当根据本行业或者本单位的特点，制定优质服务标准和文明行为规范引导措施，创建文明服务品牌。
两项义务分句核对
-/
def check_1af973c245bb_36 : Rule :=
  ⟨⟨"国家机关、企事业单位、社会组织", .must, "将文明行为规范纳入本单位职业规范要求，作为本单位入职培训、岗位培训内容"⟩, ⟨"窗口行业、单位", .must, "根据本行业或者本单位的特点，制定优质服务标准和文明行为规范引导措施，创建文明服务品牌"⟩⟩
theorem rule_1af973c245bb_36 (e : Evidence) :
    review check_1af973c245bb_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1af973c245bb_36.first = .yes ∧ e.happened true check_1af973c245bb_36.first = desired .must) ∧
      (e.applies false check_1af973c245bb_36.second = .yes ∧ e.happened false check_1af973c245bb_36.second = desired .must) :=
  both_iff check_1af973c245bb_36 e
example : tests check_1af973c245bb_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第九条（节选）　直接或者间接排放水污染物的企业事业单位和其他生产经营者应当承担水污染防治主体责任，预防和控制河流水环境污染和生态破坏，对所造成的损害依法承担责任。列入国家、省、市生态环境主管部门发布的重点排污单位名录的企业事业单位应当通过其网站、企业事业单位环境信息公开平台如实向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及防治污染设施的建设和运行等与本单位相关的环境信息，接受社会监督。
两项义务分句核对
-/
def check_9fe317f3f6e9_9 : Rule :=
  ⟨⟨"直接或者间接排放水污染物的企业事业单位和其他生产经营者", .must, "承担水污染防治主体责任，预防和控制河流水环境污染和生态破坏，对所造成的损害依法承担责任"⟩, ⟨"列入国家、省、市生态环境主管部门发布的重点排污单位名录的企业事业单位", .must, "通过其网站、企业事业单位环境信息公开平台如实向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及防治污染设施的建设和运行等与本单位相关的环境信息，接受社会监督"⟩⟩
theorem rule_9fe317f3f6e9_9 (e : Evidence) :
    review check_9fe317f3f6e9_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9fe317f3f6e9_9.first = .yes ∧ e.happened true check_9fe317f3f6e9_9.first = desired .must) ∧
      (e.applies false check_9fe317f3f6e9_9.second = .yes ∧ e.happened false check_9fe317f3f6e9_9.second = desired .must) :=
  both_iff check_9fe317f3f6e9_9 e
example : tests check_9fe317f3f6e9_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
