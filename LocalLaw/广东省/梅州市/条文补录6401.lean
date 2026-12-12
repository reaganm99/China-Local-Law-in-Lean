import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第六条（节选）　提倡和鼓励村民委员会、居民委员会组织村民、居民制定保护客家围龙屋的村规民约、居民公约。
两项政策用词核对
-/
def check_45641bf89798_6 : Rule :=
  ⟨"", "村民委员会、居民委员会组织村民、居民制定保护客家围龙屋的村规民约、居民公约", .promote, (some .encourage)⟩
theorem rule_45641bf89798_6 (e : Evidence) (t : Term) :
    review check_45641bf89798_6 e t = .stated ↔
    e.applies check_45641bf89798_6 = .yes ∧ e.matchesTopic check_45641bf89798_6 = .yes ∧
    (t = check_45641bf89798_6.main ∨ check_45641bf89798_6.paired = some t) :=
  stated_iff check_45641bf89798_6 e t
example : tests check_45641bf89798_6 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第三十一条（节选）　鼓励依法利用客家围龙屋开办民宿旅游经营，为旅游者休闲度假、体验当地风俗文化等提供住宿、餐饮等服务。
单项政策用词核对
-/
def check_45641bf89798_31 : Rule :=
  ⟨"", "依法利用客家围龙屋开办民宿旅游经营，为旅游者休闲度假、体验当地风俗文化等提供住宿、餐饮等服务", .encourage, none⟩
theorem rule_45641bf89798_31 (e : Evidence) (t : Term) :
    review check_45641bf89798_31 e t = .stated ↔
    e.applies check_45641bf89798_31 = .yes ∧ e.matchesTopic check_45641bf89798_31 = .yes ∧
    (t = check_45641bf89798_31.main ∨ check_45641bf89798_31.paired = some t) :=
  stated_iff check_45641bf89798_31 e t
example : tests check_45641bf89798_31 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
