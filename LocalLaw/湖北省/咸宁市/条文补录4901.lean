import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第十八条（节选）　公民应当文明旅游，服从景区管理，尊重当地风俗习惯、文化传统和宗教信仰，爱护文物古迹、风景名胜、旅游设施和生态环境，不违反规定拍照、摄像和从事危及自身、他人安全的活动。旅游景区经营者应当完善旅游设施，维护旅游秩序，规范经营服务行为，不从事虚假宣传、强制消费、欺客宰客活动。
两项义务分句核对
-/
def check_fadb820f5d6d_18 : Rule :=
  ⟨⟨"公民", .must, "文明旅游，服从景区管理，尊重当地风俗习惯、文化传统和宗教信仰，爱护文物古迹、风景名胜、旅游设施和生态环境，不违反规定拍照、摄像和从事危及自身、他人安全的活动"⟩, ⟨"旅游景区经营者", .must, "完善旅游设施，维护旅游秩序，规范经营服务行为，不从事虚假宣传、强制消费、欺客宰客活动"⟩⟩
theorem rule_fadb820f5d6d_18 (e : Evidence) :
    review check_fadb820f5d6d_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fadb820f5d6d_18.first = .yes ∧ e.happened true check_fadb820f5d6d_18.first = desired .must) ∧
      (e.applies false check_fadb820f5d6d_18.second = .yes ∧ e.happened false check_fadb820f5d6d_18.second = desired .must) :=
  both_iff check_fadb820f5d6d_18 e
example : tests check_fadb820f5d6d_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第四十七条（节选）　市、县（市、区）精神文明建设指导机构的办事机构应当通过新闻媒体持续报道文明行为先进事迹和依法公开不文明行为及查处情况。新闻媒体应当开展文明行为宣传工作，传播文明理念，刊播公益广告，宣传先进典型，对不文明行为进行舆论监督，营造促进文明行为的良好氛围。
两项义务分句核对
-/
def check_fadb820f5d6d_47 : Rule :=
  ⟨⟨"市、县（市、区）精神文明建设指导机构的办事机构", .must, "通过新闻媒体持续报道文明行为先进事迹和依法公开不文明行为及查处情况"⟩, ⟨"新闻媒体", .must, "开展文明行为宣传工作，传播文明理念，刊播公益广告，宣传先进典型，对不文明行为进行舆论监督，营造促进文明行为的良好氛围"⟩⟩
theorem rule_fadb820f5d6d_47 (e : Evidence) :
    review check_fadb820f5d6d_47 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fadb820f5d6d_47.first = .yes ∧ e.happened true check_fadb820f5d6d_47.first = desired .must) ∧
      (e.applies false check_fadb820f5d6d_47.second = .yes ∧ e.happened false check_fadb820f5d6d_47.second = desired .must) :=
  both_iff check_fadb820f5d6d_47 e
example : tests check_fadb820f5d6d_47 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
