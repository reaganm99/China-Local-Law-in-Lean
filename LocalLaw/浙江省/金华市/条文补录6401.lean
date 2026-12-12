import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第二十四条（节选）　鼓励自然人、法人和非法人组织将其所有的红色资源捐赠或者有偿转让给政府、村集体经济组织以及档案馆、博物馆、纪念馆、图书馆、美术馆等收藏单位。
单项政策用词核对
-/
def check_c75a32c3a4b7_24 : Rule :=
  ⟨"", "自然人、法人和非法人组织将其所有的红色资源捐赠或者有偿转让给政府、村集体经济组织以及档案馆、博物馆、纪念馆、图书馆、美术馆等收藏单位", .encourage, none⟩
theorem rule_c75a32c3a4b7_24 (e : Evidence) (t : Term) :
    review check_c75a32c3a4b7_24 e t = .stated ↔
    e.applies check_c75a32c3a4b7_24 = .yes ∧ e.matchesTopic check_c75a32c3a4b7_24 = .yes ∧
    (t = check_c75a32c3a4b7_24.main ∨ check_c75a32c3a4b7_24.paired = some t) :=
  stated_iff check_c75a32c3a4b7_24 e t
example : tests check_c75a32c3a4b7_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
