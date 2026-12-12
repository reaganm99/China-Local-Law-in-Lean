import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第三十九条（节选）　餐厨垃圾产生单位应当按照规定单独收集、存放本单位产生的餐厨垃圾，并交给具备相应资质条件的单位收运处理，不得直接排入公共水域、厕所、市政管道或者混入其他生活垃圾。
先义务后禁止分句核对
-/
def check_da9342de2aa1_39 : Rule :=
  ⟨⟨"餐厨垃圾产生单位", .must, "按照规定单独收集、存放本单位产生的餐厨垃圾，并交给具备相应资质条件的单位收运处理"⟩, ⟨"餐厨垃圾产生单位", .mustNot, "直接排入公共水域、厕所、市政管道或者混入其他生活垃圾"⟩⟩
theorem rule_da9342de2aa1_39 (e : Evidence) :
    review check_da9342de2aa1_39 e = (.satisfied, .satisfied) ↔
      (e.applies true check_da9342de2aa1_39.first = .yes ∧ e.happened true check_da9342de2aa1_39.first = desired .must) ∧
      (e.applies false check_da9342de2aa1_39.second = .yes ∧ e.happened false check_da9342de2aa1_39.second = desired .mustNot) :=
  both_iff check_da9342de2aa1_39 e
example : tests check_da9342de2aa1_39 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第四条（节选）　市自然资源部门应当建立举报制度，向社会公开举报电话、网址、通信地址等。广播、电视、报刊等新闻媒体应当开展红树林湿地保护法律法规和红树林保护知识的公益宣传，加强舆论监督。
两项义务分句核对
-/
def check_40ff8699c5b7_4 : Rule :=
  ⟨⟨"市自然资源部门", .must, "建立举报制度，向社会公开举报电话、网址、通信地址等"⟩, ⟨"广播、电视、报刊等新闻媒体", .must, "开展红树林湿地保护法律法规和红树林保护知识的公益宣传，加强舆论监督"⟩⟩
theorem rule_40ff8699c5b7_4 (e : Evidence) :
    review check_40ff8699c5b7_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_40ff8699c5b7_4.first = .yes ∧ e.happened true check_40ff8699c5b7_4.first = desired .must) ∧
      (e.applies false check_40ff8699c5b7_4.second = .yes ∧ e.happened false check_40ff8699c5b7_4.second = desired .must) :=
  both_iff check_40ff8699c5b7_4 e
example : tests check_40ff8699c5b7_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
