import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十九条（节选）　倡导文明祭奠、低碳祭扫，引导村民通过敬献鲜花、植树绿化、家庭追思、网络祭祀等方式寄托哀思。
单项政策用词核对
-/
def check_5697bfb4a235_19 : Rule :=
  ⟨"", "文明祭奠、低碳祭扫，引导村民通过敬献鲜花、植树绿化、家庭追思、网络祭祀等方式寄托哀思", .advocate, none⟩
theorem rule_5697bfb4a235_19 (e : Evidence) (t : Term) :
    review check_5697bfb4a235_19 e t = .stated ↔
    e.applies check_5697bfb4a235_19 = .yes ∧ e.matchesTopic check_5697bfb4a235_19 = .yes ∧
    (t = check_5697bfb4a235_19.main ∨ check_5697bfb4a235_19.paired = some t) :=
  stated_iff check_5697bfb4a235_19 e t
example : tests check_5697bfb4a235_19 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第十二条（节选）　鼓励符合条件的社区（村）党组织、居民委员会、村民委员会的成员通过法定程序兼任业主委员会成员。
单项政策用词核对
-/
def check_690be2bd64f6_12 : Rule :=
  ⟨"", "符合条件的社区（村）党组织、居民委员会、村民委员会的成员通过法定程序兼任业主委员会成员", .encourage, none⟩
theorem rule_690be2bd64f6_12 (e : Evidence) (t : Term) :
    review check_690be2bd64f6_12 e t = .stated ↔
    e.applies check_690be2bd64f6_12 = .yes ∧ e.matchesTopic check_690be2bd64f6_12 = .yes ∧
    (t = check_690be2bd64f6_12.main ∨ check_690be2bd64f6_12.paired = some t) :=
  stated_iff check_690be2bd64f6_12 e t
example : tests check_690be2bd64f6_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
