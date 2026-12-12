import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十六条（节选）　鼓励委托专业第三方开展滨水公共空间设施维护、绿化养护、环卫保洁等工作。
单项政策用词核对
-/
def check_411d801f030f_26 : Rule :=
  ⟨"", "委托专业第三方开展滨水公共空间设施维护、绿化养护、环卫保洁等工作", .encourage, none⟩
theorem rule_411d801f030f_26 (e : Evidence) (t : Term) :
    review check_411d801f030f_26 e t = .stated ↔
    e.applies check_411d801f030f_26 = .yes ∧ e.matchesTopic check_411d801f030f_26 = .yes ∧
    (t = check_411d801f030f_26.main ∨ check_411d801f030f_26.paired = some t) :=
  stated_iff check_411d801f030f_26 e t
example : tests check_411d801f030f_26 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第三十八条（节选）　鼓励和支持利用梁鸿湿地、蠡湖湿地、长广溪湿地、江阴长江窑港口湿地、宜兴太湖湿地等自然景观独特、历史和人文价值显著的湿地资源，加强对吴文化等本土文化的宣传，打造无锡湿地文化品牌。
两项政策用词核对
-/
def check_11af47361a40_38 : Rule :=
  ⟨"", "利用梁鸿湿地、蠡湖湿地、长广溪湿地、江阴长江窑港口湿地、宜兴太湖湿地等自然景观独特、历史和人文价值显著的湿地资源，加强对吴文化等本土文化的宣传，打造无锡湿地文化品牌", .encourage, (some .support)⟩
theorem rule_11af47361a40_38 (e : Evidence) (t : Term) :
    review check_11af47361a40_38 e t = .stated ↔
    e.applies check_11af47361a40_38 = .yes ∧ e.matchesTopic check_11af47361a40_38 = .yes ∧
    (t = check_11af47361a40_38.main ∨ check_11af47361a40_38.paired = some t) :=
  stated_iff check_11af47361a40_38 e t
example : tests check_11af47361a40_38 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第三十三条（节选）　鼓励其他用户安装使用燃气泄漏安全保护装置。
单项政策用词核对
-/
def check_4034f05c8b82_33 : Rule :=
  ⟨"", "其他用户安装使用燃气泄漏安全保护装置", .encourage, none⟩
theorem rule_4034f05c8b82_33 (e : Evidence) (t : Term) :
    review check_4034f05c8b82_33 e t = .stated ↔
    e.applies check_4034f05c8b82_33 = .yes ∧ e.matchesTopic check_4034f05c8b82_33 = .yes ∧
    (t = check_4034f05c8b82_33.main ∨ check_4034f05c8b82_33.paired = some t) :=
  stated_iff check_4034f05c8b82_33 e t
example : tests check_4034f05c8b82_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十七条（节选）　鼓励根据可回收物、有害垃圾的种类和处理利用需要，细化设置收集容器。
单项政策用词核对
-/
def check_9e42d22ba14c_17 : Rule :=
  ⟨"", "根据可回收物、有害垃圾的种类和处理利用需要，细化设置收集容器", .encourage, none⟩
theorem rule_9e42d22ba14c_17 (e : Evidence) (t : Term) :
    review check_9e42d22ba14c_17 e t = .stated ↔
    e.applies check_9e42d22ba14c_17 = .yes ∧ e.matchesTopic check_9e42d22ba14c_17 = .yes ∧
    (t = check_9e42d22ba14c_17.main ∨ check_9e42d22ba14c_17.paired = some t) :=
  stated_iff check_9e42d22ba14c_17 e t
example : tests check_9e42d22ba14c_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
