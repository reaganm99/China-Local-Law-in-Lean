import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第六条（节选）　市、旗县区人民政府供热主管部门应当建立并实行供热系统能耗监测、统计和考核评价制度。热源企业和供热企业应当有计划实施系统节能改造，降低能源消耗，减少污染物排放，逐步建设供热计量温控一体化远程智能调控技术平台，实现热源、热网、热力站、热用户能耗的在线监测和调节。
两项义务分句核对
-/
def check_8cfeb20a30c7_6 : Rule :=
  ⟨⟨"市、旗县区人民政府供热主管部门", .must, "建立并实行供热系统能耗监测、统计和考核评价制度"⟩, ⟨"热源企业和供热企业", .must, "有计划实施系统节能改造，降低能源消耗，减少污染物排放，逐步建设供热计量温控一体化远程智能调控技术平台，实现热源、热网、热力站、热用户能耗的在线监测和调节"⟩⟩
theorem rule_8cfeb20a30c7_6 (e : Evidence) :
    review check_8cfeb20a30c7_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8cfeb20a30c7_6.first = .yes ∧ e.happened true check_8cfeb20a30c7_6.first = desired .must) ∧
      (e.applies false check_8cfeb20a30c7_6.second = .yes ∧ e.happened false check_8cfeb20a30c7_6.second = desired .must) :=
  both_iff check_8cfeb20a30c7_6 e
example : tests check_8cfeb20a30c7_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
