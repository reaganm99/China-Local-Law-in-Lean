import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第二十六条（节选）　商务、农业农村等主管部门应当利用广播、电视、报刊、网络平台、手机客户端等开展农产品气候品质评价和区域公用品牌宣传，为农业生产经营主体提供相关咨询服务。商务、农业农村等主管部门应当鼓励和引导农业生产经营主体通过电子商务平台、产销对接会、展销会、交易会、博览会等渠道，对外展示推介通过农产品气候品质评价和获得区域公用品牌授权的农产品。
两项义务分句核对
-/
def check_efb98bcf45d6_26 : Rule :=
  ⟨⟨"商务、农业农村等主管部门", .must, "利用广播、电视、报刊、网络平台、手机客户端等开展农产品气候品质评价和区域公用品牌宣传，为农业生产经营主体提供相关咨询服务"⟩, ⟨"商务、农业农村等主管部门", .must, "鼓励和引导农业生产经营主体通过电子商务平台、产销对接会、展销会、交易会、博览会等渠道，对外展示推介通过农产品气候品质评价和获得区域公用品牌授权的农产品"⟩⟩
theorem rule_efb98bcf45d6_26 (e : Evidence) :
    review check_efb98bcf45d6_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_efb98bcf45d6_26.first = .yes ∧ e.happened true check_efb98bcf45d6_26.first = desired .must) ∧
      (e.applies false check_efb98bcf45d6_26.second = .yes ∧ e.happened false check_efb98bcf45d6_26.second = desired .must) :=
  both_iff check_efb98bcf45d6_26 e
example : tests check_efb98bcf45d6_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第十六条（节选）　市、县（区）三防指挥部成员单位及其他有防汛任务的单位应当关注暴雨发展变化情况，做好防御准备。托儿所、幼儿园、中小学校应当关注暴雨发展变化情况，采取适当措施，保证幼儿和学生安全。
两项义务分句核对
-/
def check_6d983bd94006_16 : Rule :=
  ⟨⟨"市、县（区）三防指挥部成员单位及其他有防汛任务的单位", .must, "关注暴雨发展变化情况，做好防御准备"⟩, ⟨"托儿所、幼儿园、中小学校", .must, "关注暴雨发展变化情况，采取适当措施，保证幼儿和学生安全"⟩⟩
theorem rule_6d983bd94006_16 (e : Evidence) :
    review check_6d983bd94006_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6d983bd94006_16.first = .yes ∧ e.happened true check_6d983bd94006_16.first = desired .must) ∧
      (e.applies false check_6d983bd94006_16.second = .yes ∧ e.happened false check_6d983bd94006_16.second = desired .must) :=
  both_iff check_6d983bd94006_16 e
example : tests check_6d983bd94006_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
