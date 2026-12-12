import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第十九条（节选）　提倡饲养绝育犬和投保犬只责任险。
单项政策用词核对
-/
def check_95c68c1d4b17_19 : Rule :=
  ⟨"", "饲养绝育犬和投保犬只责任险", .promote, none⟩
theorem rule_95c68c1d4b17_19 (e : Evidence) (t : Term) :
    review check_95c68c1d4b17_19 e t = .stated ↔
    e.applies check_95c68c1d4b17_19 = .yes ∧ e.matchesTopic check_95c68c1d4b17_19 = .yes ∧
    (t = check_95c68c1d4b17_19.main ∨ check_95c68c1d4b17_19.paired = some t) :=
  stated_iff check_95c68c1d4b17_19 e t
example : tests check_95c68c1d4b17_19 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十一条（节选）　鼓励和支持制定行业优质服务标准，引导企业主动发布综合信用承诺或者产品服务质量等专项承诺。
两项政策用词核对
-/
def check_0630051f09c8_31 : Rule :=
  ⟨"", "制定行业优质服务标准，引导企业主动发布综合信用承诺或者产品服务质量等专项承诺", .encourage, (some .support)⟩
theorem rule_0630051f09c8_31 (e : Evidence) (t : Term) :
    review check_0630051f09c8_31 e t = .stated ↔
    e.applies check_0630051f09c8_31 = .yes ∧ e.matchesTopic check_0630051f09c8_31 = .yes ∧
    (t = check_0630051f09c8_31.main ∨ check_0630051f09c8_31.paired = some t) :=
  stated_iff check_0630051f09c8_31 e t
example : tests check_0630051f09c8_31 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
