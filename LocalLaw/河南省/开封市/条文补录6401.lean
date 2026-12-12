import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三十九条（节选）　支持社会力量依法依规合理利用开封古城文物资源，提供多样化多层次的文化产品与服务。
单项政策用词核对
-/
def check_fdace2a45291_39 : Rule :=
  ⟨"", "社会力量依法依规合理利用开封古城文物资源，提供多样化多层次的文化产品与服务", .support, none⟩
theorem rule_fdace2a45291_39 (e : Evidence) (t : Term) :
    review check_fdace2a45291_39 e t = .stated ↔
    e.applies check_fdace2a45291_39 = .yes ∧ e.matchesTopic check_fdace2a45291_39 = .yes ∧
    (t = check_fdace2a45291_39.main ∨ check_fdace2a45291_39.paired = some t) :=
  stated_iff check_fdace2a45291_39 e t
example : tests check_fdace2a45291_39 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十八条（节选）　提倡城市主次干道单侧种植双排以上行道树。
单项政策用词核对
-/
def check_025ff1eca78b_18 : Rule :=
  ⟨"", "城市主次干道单侧种植双排以上行道树", .promote, none⟩
theorem rule_025ff1eca78b_18 (e : Evidence) (t : Term) :
    review check_025ff1eca78b_18 e t = .stated ↔
    e.applies check_025ff1eca78b_18 = .yes ∧ e.matchesTopic check_025ff1eca78b_18 = .yes ∧
    (t = check_025ff1eca78b_18.main ∨ check_025ff1eca78b_18.paired = some t) :=
  stated_iff check_025ff1eca78b_18 e t
example : tests check_025ff1eca78b_18 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十七条（节选）　鼓励其他企业和社会组织推行绿色办公，减少使用一次性办公用品。
单项政策用词核对
-/
def check_5f2e532f03ce_17 : Rule :=
  ⟨"", "其他企业和社会组织推行绿色办公，减少使用一次性办公用品", .encourage, none⟩
theorem rule_5f2e532f03ce_17 (e : Evidence) (t : Term) :
    review check_5f2e532f03ce_17 e t = .stated ↔
    e.applies check_5f2e532f03ce_17 = .yes ∧ e.matchesTopic check_5f2e532f03ce_17 = .yes ∧
    (t = check_5f2e532f03ce_17.main ∨ check_5f2e532f03ce_17.paired = some t) :=
  stated_iff check_5f2e532f03ce_17 e t
example : tests check_5f2e532f03ce_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二十条（节选）　鼓励以师徒传承、技艺培训等方式延续开封特有的传统工艺、民间艺术；
单项政策用词核对
-/
def check_5f2e532f03ce_20 : Rule :=
  ⟨"", "以师徒传承、技艺培训等方式延续开封特有的传统工艺、民间艺术", .encourage, none⟩
theorem rule_5f2e532f03ce_20 (e : Evidence) (t : Term) :
    review check_5f2e532f03ce_20 e t = .stated ↔
    e.applies check_5f2e532f03ce_20 = .yes ∧ e.matchesTopic check_5f2e532f03ce_20 = .yes ∧
    (t = check_5f2e532f03ce_20.main ∨ check_5f2e532f03ce_20.paired = some t) :=
  stated_iff check_5f2e532f03ce_20 e t
example : tests check_5f2e532f03ce_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
