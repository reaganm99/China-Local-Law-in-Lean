import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第八条（节选）　养犬人应当依法养犬、文明养犬，不得损害社会公共利益和他人的合法权益。
先义务后禁止分句核对
-/
def check_9646b249413f_8 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬、文明养犬"⟩, ⟨"养犬人", .mustNot, "损害社会公共利益和他人的合法权益"⟩⟩
theorem rule_9646b249413f_8 (e : Evidence) :
    review check_9646b249413f_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9646b249413f_8.first = .yes ∧ e.happened true check_9646b249413f_8.first = desired .must) ∧
      (e.applies false check_9646b249413f_8.second = .yes ∧ e.happened false check_9646b249413f_8.second = desired .mustNot) :=
  both_iff check_9646b249413f_8 e
example : tests check_9646b249413f_8 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十八条（节选）　粉煤灰排放单位应当每半年向粉煤灰综合利用管理机构报送一次粉煤灰排放、贮存和利用情况；粉煤灰使用单位应当每半年向粉煤灰综合利用管理机构报送一次粉煤灰利用情况。
两项义务分句核对
-/
def check_9c8449e245f8_18 : Rule :=
  ⟨⟨"粉煤灰排放单位", .must, "每半年向粉煤灰综合利用管理机构报送一次粉煤灰排放、贮存和利用情况"⟩, ⟨"粉煤灰使用单位", .must, "每半年向粉煤灰综合利用管理机构报送一次粉煤灰利用情况"⟩⟩
theorem rule_9c8449e245f8_18 (e : Evidence) :
    review check_9c8449e245f8_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9c8449e245f8_18.first = .yes ∧ e.happened true check_9c8449e245f8_18.first = desired .must) ∧
      (e.applies false check_9c8449e245f8_18.second = .yes ∧ e.happened false check_9c8449e245f8_18.second = desired .must) :=
  both_iff check_9c8449e245f8_18 e
example : tests check_9c8449e245f8_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
