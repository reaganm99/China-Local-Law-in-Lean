import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第九条（节选）　民政、卫生健康、文化和旅游、教育等部门和新闻媒体应当开展相关法律法规宣传，弘扬衢州有礼文化，倡导良好家风，营造尊老、爱老、助老的社会氛围。国家机关、团体、企业事业单位应当通过多种方式和途径开展敬老助老活动。
两项义务分句核对
-/
def check_e7d352b9b692_9 : Rule :=
  ⟨⟨"民政、卫生健康、文化和旅游、教育等部门和新闻媒体", .must, "开展相关法律法规宣传，弘扬衢州有礼文化，倡导良好家风，营造尊老、爱老、助老的社会氛围"⟩, ⟨"国家机关、团体、企业事业单位", .must, "通过多种方式和途径开展敬老助老活动"⟩⟩
theorem rule_e7d352b9b692_9 (e : Evidence) :
    review check_e7d352b9b692_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e7d352b9b692_9.first = .yes ∧ e.happened true check_e7d352b9b692_9.first = desired .must) ∧
      (e.applies false check_e7d352b9b692_9.second = .yes ∧ e.happened false check_e7d352b9b692_9.second = desired .must) :=
  both_iff check_e7d352b9b692_9 e
example : tests check_e7d352b9b692_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
