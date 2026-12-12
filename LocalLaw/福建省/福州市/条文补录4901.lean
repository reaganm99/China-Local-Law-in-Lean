import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第十三条（节选）　学生应当遵守学校规章制度，服从学校的教育和管理，不得从事危及自身或者他人人身安全的活动。
先义务后禁止分句核对
-/
def check_0db562e02bfe_13 : Rule :=
  ⟨⟨"学生", .must, "遵守学校规章制度，服从学校的教育和管理"⟩, ⟨"学生", .mustNot, "从事危及自身或者他人人身安全的活动"⟩⟩
theorem rule_0db562e02bfe_13 (e : Evidence) :
    review check_0db562e02bfe_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0db562e02bfe_13.first = .yes ∧ e.happened true check_0db562e02bfe_13.first = desired .must) ∧
      (e.applies false check_0db562e02bfe_13.second = .yes ∧ e.happened false check_0db562e02bfe_13.second = desired .mustNot) :=
  both_iff check_0db562e02bfe_13 e
example : tests check_0db562e02bfe_13 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第十六条（节选）　市和有关县（市、区）人民政府应当利用公园、景区、特色街区、机场、火车站和公益广告牌等公共场所和公共设施，宣传寿山石雕刻技艺和文化。市和有关县（市、区）人民政府应当通过报刊、广播、电视、网络等开展寿山石雕的宣传活动，普及寿山石雕刻技艺知识。
两项义务分句核对
-/
def check_23bec4089733_16 : Rule :=
  ⟨⟨"市和有关县（市、区）人民政府", .must, "利用公园、景区、特色街区、机场、火车站和公益广告牌等公共场所和公共设施，宣传寿山石雕刻技艺和文化"⟩, ⟨"市和有关县（市、区）人民政府", .must, "通过报刊、广播、电视、网络等开展寿山石雕的宣传活动，普及寿山石雕刻技艺知识"⟩⟩
theorem rule_23bec4089733_16 (e : Evidence) :
    review check_23bec4089733_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_23bec4089733_16.first = .yes ∧ e.happened true check_23bec4089733_16.first = desired .must) ∧
      (e.applies false check_23bec4089733_16.second = .yes ∧ e.happened false check_23bec4089733_16.second = desired .must) :=
  both_iff check_23bec4089733_16 e
example : tests check_23bec4089733_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第十八条（节选）　市和有关县（市、区）人民政府应当结合文化艺术节、传统节庆和民间习俗活动等，展示软木画技艺。市和有关县（市、区）人民政府应当利用公园、景区、特色街区、机场、火车站和公益广告牌等公共场所和公共设施，宣传软木画技艺。
两项义务分句核对
-/
def check_458bcebead27_18 : Rule :=
  ⟨⟨"市和有关县（市、区）人民政府", .must, "结合文化艺术节、传统节庆和民间习俗活动等，展示软木画技艺"⟩, ⟨"市和有关县（市、区）人民政府", .must, "利用公园、景区、特色街区、机场、火车站和公益广告牌等公共场所和公共设施，宣传软木画技艺"⟩⟩
theorem rule_458bcebead27_18 (e : Evidence) :
    review check_458bcebead27_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_458bcebead27_18.first = .yes ∧ e.happened true check_458bcebead27_18.first = desired .must) ∧
      (e.applies false check_458bcebead27_18.second = .yes ∧ e.happened false check_458bcebead27_18.second = desired .must) :=
  both_iff check_458bcebead27_18 e
example : tests check_458bcebead27_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
