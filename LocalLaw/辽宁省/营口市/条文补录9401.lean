import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十条（节选）　严格执行请示报告制度，立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_0bcc604ae9f4_10 : Rule :=
  ⟨"严格执行请示报告制度，立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_0bcc604ae9f4_10 (e : Evidence) :
    review check_0bcc604ae9f4_10 e = success check_0bcc604ae9f4_10.mode ↔
    e.scope check_0bcc604ae9f4_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0bcc604ae9f4_10.authority = .yes ∧ e.version check_0bcc604ae9f4_10.authority = .yes ∧
    route check_0bcc604ae9f4_10 e = .yes ∧ e.performed check_0bcc604ae9f4_10.act = .yes ∧
    e.conformity check_0bcc604ae9f4_10.authority check_0bcc604ae9f4_10.act = .yes :=
  success_iff check_0bcc604ae9f4_10 e
example : tests check_0bcc604ae9f4_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第十一条（节选）　民营经济组织参与国有企业改制重组时，在资产处置、债务处理、职工安置、社会保障、土地使用等方面，参照国有企业改制的有关规定执行。
按参照援引核对办理
-/
def check_f29c50d73e8b_11 : Rule :=
  ⟨"民营经济组织参与国有企业改制重组时，在资产处置、债务处理、职工安置、社会保障、土地使用等方面，", "参照", "国有企业改制的有关规定", "执行", .analogous⟩
theorem rule_f29c50d73e8b_11 (e : Evidence) :
    review check_f29c50d73e8b_11 e = success check_f29c50d73e8b_11.mode ↔
    e.scope check_f29c50d73e8b_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f29c50d73e8b_11.authority = .yes ∧ e.version check_f29c50d73e8b_11.authority = .yes ∧
    route check_f29c50d73e8b_11 e = .yes ∧ e.performed check_f29c50d73e8b_11.act = .yes ∧
    e.conformity check_f29c50d73e8b_11.authority check_f29c50d73e8b_11.act = .yes :=
  success_iff check_f29c50d73e8b_11 e
example : tests check_f29c50d73e8b_11 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三十一条（节选）　住宅室温检测方式及退费标准，按照辽宁省有关规定执行。
按明文援引核对办理
-/
def check_1c75d3640d9e_31 : Rule :=
  ⟨"住宅室温检测方式及退费标准，", "按照", "辽宁省有关规定", "执行", .direct⟩
theorem rule_1c75d3640d9e_31 (e : Evidence) :
    review check_1c75d3640d9e_31 e = success check_1c75d3640d9e_31.mode ↔
    e.scope check_1c75d3640d9e_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1c75d3640d9e_31.authority = .yes ∧ e.version check_1c75d3640d9e_31.authority = .yes ∧
    route check_1c75d3640d9e_31 e = .yes ∧ e.performed check_1c75d3640d9e_31.act = .yes ∧
    e.conformity check_1c75d3640d9e_31.authority check_1c75d3640d9e_31.act = .yes :=
  success_iff check_1c75d3640d9e_31 e
example : tests check_1c75d3640d9e_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
