import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第四条（节选）　居家养老服务应当遵循政府主导、社会参与、适度普惠、循序渐进、统筹城乡、和谐共融的原则。
原则适用核对
-/
def check_1904fff16654_4 : Rule := ⟨"居家养老服务", none, .principle, "政府主导、社会参与、适度普惠、循序渐进、统筹城乡、和谐共融的原则",
    "政府主导、社会参与、适度普惠、循序渐进、统筹城乡、和谐共融的原则", [], none⟩
theorem rule_1904fff16654_4 (e : Evidence) :
    review check_1904fff16654_4 e = .unmet ↔ gap check_1904fff16654_4 e :=
  gap_iff check_1904fff16654_4 e
example : tests check_1904fff16654_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第三条（节选）　房屋使用安全管理应当遵循安全第一、预防为主、防治结合、属地管理的原则。
原则适用核对
-/
def check_c2db54eb4bf2_3 : Rule := ⟨"房屋使用安全管理", none, .principle, "安全第一、预防为主、防治结合、属地管理的原则",
    "安全第一、预防为主、防治结合、属地管理的原则", [], none⟩
theorem rule_c2db54eb4bf2_3 (e : Evidence) :
    review check_c2db54eb4bf2_3 e = .unmet ↔ gap check_c2db54eb4bf2_3 e :=
  gap_iff check_c2db54eb4bf2_3 e
example : tests check_c2db54eb4bf2_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第三条（节选）　河道管理应当遵循全面规划、统筹兼顾、标本兼治、综合利用、讲求效益、促进发展、服从防洪总体安排的原则。
原则适用核对
-/
def check_f9994dfa1545_3 : Rule := ⟨"河道管理", none, .principle, "全面规划、统筹兼顾、标本兼治、综合利用、讲求效益、促进发展、服从防洪总体安排的原则",
    "全面规划、统筹兼顾、标本兼治、综合利用、讲求效益、促进发展、服从防洪总体安排的原则", [], none⟩
theorem rule_f9994dfa1545_3 (e : Evidence) :
    review check_f9994dfa1545_3 e = .unmet ↔ gap check_f9994dfa1545_3 e :=
  gap_iff check_f9994dfa1545_3 e
example : tests check_f9994dfa1545_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_20a3838f59d5_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_20a3838f59d5_3 (e : Evidence) :
    review check_20a3838f59d5_3 e = .unmet ↔ gap check_20a3838f59d5_3 e :=
  gap_iff check_20a3838f59d5_3 e
example : tests check_20a3838f59d5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第四条（节选）　芜湖铁画的保护和发展，应当坚持保护为主、合理利用、创新发展的原则。
原则适用核对
-/
def check_6c5f913967a1_4 : Rule := ⟨"芜湖铁画的保护和发展，", none, .principle, "保护为主、合理利用、创新发展的原则",
    "保护为主、合理利用、创新发展的原则", [], none⟩
theorem rule_6c5f913967a1_4 (e : Evidence) :
    review check_6c5f913967a1_4 e = .unmet ↔ gap check_6c5f913967a1_4 e :=
  gap_iff check_6c5f913967a1_4 e
example : tests check_6c5f913967a1_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
