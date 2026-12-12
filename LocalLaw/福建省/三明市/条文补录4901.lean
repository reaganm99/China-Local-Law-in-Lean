import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第十三条（节选）　三元区人民政府应当按照山体权属或者管理职责确定山体保护责任单位，与责任单位签订山体保护责任书，明确山体保护责任，并向社会公布责任单位名录。责任单位应当自觉履行山体保护责任，建立健全山体保护制度，加强日常巡查，及时发现、制止并向有关部门报告破坏山体的行为。
两项义务分句核对
-/
def check_ff7e433215ed_13 : Rule :=
  ⟨⟨"三元区人民政府", .must, "按照山体权属或者管理职责确定山体保护责任单位，与责任单位签订山体保护责任书，明确山体保护责任，并向社会公布责任单位名录"⟩, ⟨"责任单位", .must, "自觉履行山体保护责任，建立健全山体保护制度，加强日常巡查，及时发现、制止并向有关部门报告破坏山体的行为"⟩⟩
theorem rule_ff7e433215ed_13 (e : Evidence) :
    review check_ff7e433215ed_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ff7e433215ed_13.first = .yes ∧ e.happened true check_ff7e433215ed_13.first = desired .must) ∧
      (e.applies false check_ff7e433215ed_13.second = .yes ∧ e.happened false check_ff7e433215ed_13.second = desired .must) :=
  both_iff check_ff7e433215ed_13 e
example : tests check_ff7e433215ed_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第七条（节选）　养犬人应当依法、文明养犬，不得损害社会公共利益和他人合法权益。
先义务后禁止分句核对
-/
def check_09e3fa417a65_7 : Rule :=
  ⟨⟨"养犬人", .must, "依法、文明养犬"⟩, ⟨"养犬人", .mustNot, "损害社会公共利益和他人合法权益"⟩⟩
theorem rule_09e3fa417a65_7 (e : Evidence) :
    review check_09e3fa417a65_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_09e3fa417a65_7.first = .yes ∧ e.happened true check_09e3fa417a65_7.first = desired .must) ∧
      (e.applies false check_09e3fa417a65_7.second = .yes ∧ e.happened false check_09e3fa417a65_7.second = desired .mustNot) :=
  both_iff check_09e3fa417a65_7 e
example : tests check_09e3fa417a65_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十五条（节选）　环境卫生作业单位应当定时、定点收集、运输生活垃圾。单位和个人应当按照规定的时间、地点、方式投放生活垃圾。
两项义务分句核对
-/
def check_54cd20e80166_35 : Rule :=
  ⟨⟨"环境卫生作业单位", .must, "定时、定点收集、运输生活垃圾"⟩, ⟨"单位和个人", .must, "按照规定的时间、地点、方式投放生活垃圾"⟩⟩
theorem rule_54cd20e80166_35 (e : Evidence) :
    review check_54cd20e80166_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_54cd20e80166_35.first = .yes ∧ e.happened true check_54cd20e80166_35.first = desired .must) ∧
      (e.applies false check_54cd20e80166_35.second = .yes ∧ e.happened false check_54cd20e80166_35.second = desired .must) :=
  both_iff check_54cd20e80166_35 e
example : tests check_54cd20e80166_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
