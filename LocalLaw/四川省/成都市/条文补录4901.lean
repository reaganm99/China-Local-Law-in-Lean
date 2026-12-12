import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第三十一条（节选）　房屋使用安全责任人应当在施工现场醒目位置张贴或者悬挂《房屋结构安全批准书》，并加强现场安全管理。房屋使用安全管理部门应当对房屋装修、改造和维修加固现场的结构安全加强监督检查。
两项义务分句核对
-/
def check_fdf4e9e1e583_31 : Rule :=
  ⟨⟨"房屋使用安全责任人", .must, "在施工现场醒目位置张贴或者悬挂《房屋结构安全批准书》，并加强现场安全管理"⟩, ⟨"房屋使用安全管理部门", .must, "对房屋装修、改造和维修加固现场的结构安全加强监督检查"⟩⟩
theorem rule_fdf4e9e1e583_31 (e : Evidence) :
    review check_fdf4e9e1e583_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fdf4e9e1e583_31.first = .yes ∧ e.happened true check_fdf4e9e1e583_31.first = desired .must) ∧
      (e.applies false check_fdf4e9e1e583_31.second = .yes ∧ e.happened false check_fdf4e9e1e583_31.second = desired .must) :=
  both_iff check_fdf4e9e1e583_31 e
example : tests check_fdf4e9e1e583_31 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第十八条（节选）　快递企业应当提示寄件人注意关于保价、赔偿的服务条款内容，保障服务质量，不得违反合同约定违规收费。
先义务后禁止分句核对
-/
def check_a05e978f9e4b_18 : Rule :=
  ⟨⟨"快递企业", .must, "提示寄件人注意关于保价、赔偿的服务条款内容，保障服务质量"⟩, ⟨"快递企业", .mustNot, "违反合同约定违规收费"⟩⟩
theorem rule_a05e978f9e4b_18 (e : Evidence) :
    review check_a05e978f9e4b_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a05e978f9e4b_18.first = .yes ∧ e.happened true check_a05e978f9e4b_18.first = desired .must) ∧
      (e.applies false check_a05e978f9e4b_18.second = .yes ∧ e.happened false check_a05e978f9e4b_18.second = desired .mustNot) :=
  both_iff check_a05e978f9e4b_18 e
example : tests check_a05e978f9e4b_18 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
