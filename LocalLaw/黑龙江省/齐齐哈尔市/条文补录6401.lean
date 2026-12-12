import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第十四条（节选）　提倡和鼓励居民卧室、起居室（厅）舒适温度全天不低于20℃，提高供热质量和服务水平。
两项政策用词核对
-/
def check_8f69590cdc44_14 : Rule :=
  ⟨"", "居民卧室、起居室（厅）舒适温度全天不低于20℃，提高供热质量和服务水平", .promote, (some .encourage)⟩
theorem rule_8f69590cdc44_14 (e : Evidence) (t : Term) :
    review check_8f69590cdc44_14 e t = .stated ↔
    e.applies check_8f69590cdc44_14 = .yes ∧ e.matchesTopic check_8f69590cdc44_14 = .yes ∧
    (t = check_8f69590cdc44_14.main ∨ check_8f69590cdc44_14.paired = some t) :=
  stated_iff check_8f69590cdc44_14 e t
example : tests check_8f69590cdc44_14 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十二条（节选）　提倡不保留骨灰。
单项政策用词核对
-/
def check_4c6156388635_12 : Rule :=
  ⟨"", "不保留骨灰", .promote, none⟩
theorem rule_4c6156388635_12 (e : Evidence) (t : Term) :
    review check_4c6156388635_12 e t = .stated ↔
    e.applies check_4c6156388635_12 = .yes ∧ e.matchesTopic check_4c6156388635_12 = .yes ∧
    (t = check_4c6156388635_12.main ∨ check_4c6156388635_12.paired = some t) :=
  stated_iff check_4c6156388635_12 e t
example : tests check_4c6156388635_12 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
