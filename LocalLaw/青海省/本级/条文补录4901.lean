import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第十五条（节选）　学校和教师应当关心学生，不得强迫、规劝学生转学、退学。
先义务后禁止分句核对
-/
def check_824ff4829c3a_15 : Rule :=
  ⟨⟨"学校和教师", .must, "关心学生"⟩, ⟨"学校和教师", .mustNot, "强迫、规劝学生转学、退学"⟩⟩
theorem rule_824ff4829c3a_15 (e : Evidence) :
    review check_824ff4829c3a_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_824ff4829c3a_15.first = .yes ∧ e.happened true check_824ff4829c3a_15.first = desired .must) ∧
      (e.applies false check_824ff4829c3a_15.second = .yes ∧ e.happened false check_824ff4829c3a_15.second = desired .mustNot) :=
  both_iff check_824ff4829c3a_15 e
example : tests check_824ff4829c3a_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第四十七条（节选）　城镇体系规划、城市总体规划、镇总体规划的组织编制机关应当对规划实施情况每三至五年进行一次评估。组织编制机关应当组织有关部门和专家或者委托城乡规划编制单位进行评估，并采取论证会、听证会或者其他方式征求公众意见。
两项义务分句核对
-/
def check_06da40a84176_47 : Rule :=
  ⟨⟨"城镇体系规划、城市总体规划、镇总体规划的组织编制机关", .must, "对规划实施情况每三至五年进行一次评估"⟩, ⟨"组织编制机关", .must, "组织有关部门和专家或者委托城乡规划编制单位进行评估，并采取论证会、听证会或者其他方式征求公众意见"⟩⟩
theorem rule_06da40a84176_47 (e : Evidence) :
    review check_06da40a84176_47 e = (.satisfied, .satisfied) ↔
      (e.applies true check_06da40a84176_47.first = .yes ∧ e.happened true check_06da40a84176_47.first = desired .must) ∧
      (e.applies false check_06da40a84176_47.second = .yes ∧ e.happened false check_06da40a84176_47.second = desired .must) :=
  both_iff check_06da40a84176_47 e
example : tests check_06da40a84176_47 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第十八条（节选）　基层工会应当建立会员档案，实行实名制动态管理。县级以上地方总工会应当建立和完善职工会员关系随劳动关系转移制度。
两项义务分句核对
-/
def check_caa763980188_18 : Rule :=
  ⟨⟨"基层工会", .must, "建立会员档案，实行实名制动态管理"⟩, ⟨"县级以上地方总工会", .must, "建立和完善职工会员关系随劳动关系转移制度"⟩⟩
theorem rule_caa763980188_18 (e : Evidence) :
    review check_caa763980188_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_caa763980188_18.first = .yes ∧ e.happened true check_caa763980188_18.first = desired .must) ∧
      (e.applies false check_caa763980188_18.second = .yes ∧ e.happened false check_caa763980188_18.second = desired .must) :=
  both_iff check_caa763980188_18 e
example : tests check_caa763980188_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三十七条（节选）　施工单位应当选用合格的消防产品、建筑材料、构配件和设备。工程建设、监理单位应当核查进入施工现场的消防产品和建筑材料、构配件和设备的质量文件。
两项义务分句核对
-/
def check_355d2b53d59e_37 : Rule :=
  ⟨⟨"施工单位", .must, "选用合格的消防产品、建筑材料、构配件和设备"⟩, ⟨"工程建设、监理单位", .must, "核查进入施工现场的消防产品和建筑材料、构配件和设备的质量文件"⟩⟩
theorem rule_355d2b53d59e_37 (e : Evidence) :
    review check_355d2b53d59e_37 e = (.satisfied, .satisfied) ↔
      (e.applies true check_355d2b53d59e_37.first = .yes ∧ e.happened true check_355d2b53d59e_37.first = desired .must) ∧
      (e.applies false check_355d2b53d59e_37.second = .yes ∧ e.happened false check_355d2b53d59e_37.second = desired .must) :=
  both_iff check_355d2b53d59e_37 e
example : tests check_355d2b53d59e_37 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第七条（节选）　企业事业单位和其他生产经营者应当防止、减少环境污染和生态破坏，对所造成的损害依法承担责任。公民应当增强生态环境保护意识，采取低碳、节俭的生活方式，自觉履行环境保护义务。
两项义务分句核对
-/
def check_d11045ed66cf_7 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "防止、减少环境污染和生态破坏，对所造成的损害依法承担责任"⟩, ⟨"公民", .must, "增强生态环境保护意识，采取低碳、节俭的生活方式，自觉履行环境保护义务"⟩⟩
theorem rule_d11045ed66cf_7 (e : Evidence) :
    review check_d11045ed66cf_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d11045ed66cf_7.first = .yes ∧ e.happened true check_d11045ed66cf_7.first = desired .must) ∧
      (e.applies false check_d11045ed66cf_7.second = .yes ∧ e.happened false check_d11045ed66cf_7.second = desired .must) :=
  both_iff check_d11045ed66cf_7 e
example : tests check_d11045ed66cf_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第十三条（节选）　机关、团体、企业事业单位、住宅小区物业服务企业应当设置接收邮件的场所，为邮政企业、快递企业投递提供便利，不得收取费用。
先义务后禁止分句核对
-/
def check_66dc5d6ff3a0_13 : Rule :=
  ⟨⟨"机关、团体、企业事业单位、住宅小区物业服务企业", .must, "设置接收邮件的场所，为邮政企业、快递企业投递提供便利"⟩, ⟨"机关、团体、企业事业单位、住宅小区物业服务企业", .mustNot, "收取费用"⟩⟩
theorem rule_66dc5d6ff3a0_13 (e : Evidence) :
    review check_66dc5d6ff3a0_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_66dc5d6ff3a0_13.first = .yes ∧ e.happened true check_66dc5d6ff3a0_13.first = desired .must) ∧
      (e.applies false check_66dc5d6ff3a0_13.second = .yes ∧ e.happened false check_66dc5d6ff3a0_13.second = desired .mustNot) :=
  both_iff check_66dc5d6ff3a0_13 e
example : tests check_66dc5d6ff3a0_13 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第十八条（节选）　县级以上人民政府财政部门应当将非税收入账户内应缴国库的资金，按照收入级次和规定的科目定期划解国库，不得拖延、滞留、挪用。
先义务后禁止分句核对
-/
def check_a90a90ede142_18 : Rule :=
  ⟨⟨"县级以上人民政府财政部门", .must, "将非税收入账户内应缴国库的资金，按照收入级次和规定的科目定期划解国库"⟩, ⟨"县级以上人民政府财政部门", .mustNot, "拖延、滞留、挪用"⟩⟩
theorem rule_a90a90ede142_18 (e : Evidence) :
    review check_a90a90ede142_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a90a90ede142_18.first = .yes ∧ e.happened true check_a90a90ede142_18.first = desired .must) ∧
      (e.applies false check_a90a90ede142_18.second = .yes ∧ e.happened false check_a90a90ede142_18.second = desired .mustNot) :=
  both_iff check_a90a90ede142_18 e
example : tests check_a90a90ede142_18 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
