import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第三十二条（节选）　职工董事、职工监事应当听取职工的意见和建议，参与决策监督，应当真实、准确、全面地反映职工意见，并向职工（代表）大会报告参与决策、监督的情况，接受职工监督。
义务和义务分句分别核对
-/
def check_4217b32fbe9f_32 : Rule :=
  ⟨⟨"职工董事、职工监事", .duty, "听取职工的意见和建议，参与决策监督"⟩, ⟨"", .duty, "真实、准确、全面地反映职工意见，并向职工（代表）大会报告参与决策、监督的情况，接受职工监督"⟩⟩
theorem rule_4217b32fbe9f_32 (a b : Evidence) :
    verified check_4217b32fbe9f_32.first a (review check_4217b32fbe9f_32 a b).1 ∧
    verified check_4217b32fbe9f_32.second b (review check_4217b32fbe9f_32 a b).2 :=
  verified_pair check_4217b32fbe9f_32 a b
example : tests check_4217b32fbe9f_32 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第二十九条（节选）　传统村落应当整体保护，保持传统格局，历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
义务和禁令分句分别核对
-/
def check_bc7c48a1e45f_29 : Rule :=
  ⟨⟨"传统村落", .duty, "整体保护，保持传统格局，历史风貌和空间尺度"⟩, ⟨"", .ban, "改变与其相互依存的自然景观和环境"⟩⟩
theorem rule_bc7c48a1e45f_29 (a b : Evidence) :
    verified check_bc7c48a1e45f_29.first a (review check_bc7c48a1e45f_29 a b).1 ∧
    verified check_bc7c48a1e45f_29.second b (review check_bc7c48a1e45f_29 a b).2 :=
  verified_pair check_bc7c48a1e45f_29 a b
example : tests check_bc7c48a1e45f_29 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第六十四条（节选）　省人民政府应当划定区域、规定时段，禁止露天焚烧秸秆、落叶等产生烟尘污染的物质。
义务和禁令分句分别核对
-/
def check_af8aece8f9ad_64 : Rule :=
  ⟨⟨"省人民政府", .duty, "划定区域、规定时段"⟩, ⟨"", .ban, "露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩⟩
theorem rule_af8aece8f9ad_64 (a b : Evidence) :
    verified check_af8aece8f9ad_64.first a (review check_af8aece8f9ad_64 a b).1 ∧
    verified check_af8aece8f9ad_64.second b (review check_af8aece8f9ad_64 a b).2 :=
  verified_pair check_af8aece8f9ad_64 a b
example : tests check_af8aece8f9ad_64 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
