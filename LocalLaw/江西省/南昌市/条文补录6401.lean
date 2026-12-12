import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第十五条（节选）　鼓励发展以无公害、绿色和有机农产品为主的低碳生态农业，推行有益于健康和环境保护的食品消费模式。
单项政策用词核对
-/
def check_ee196aaff2f9_15 : Rule :=
  ⟨"", "发展以无公害、绿色和有机农产品为主的低碳生态农业，推行有益于健康和环境保护的食品消费模式", .encourage, none⟩
theorem rule_ee196aaff2f9_15 (e : Evidence) (t : Term) :
    review check_ee196aaff2f9_15 e t = .stated ↔
    e.applies check_ee196aaff2f9_15 = .yes ∧ e.matchesTopic check_ee196aaff2f9_15 = .yes ∧
    (t = check_ee196aaff2f9_15.main ∨ check_ee196aaff2f9_15.paired = some t) :=
  stated_iff check_ee196aaff2f9_15 e t
example : tests check_ee196aaff2f9_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十四条（节选）　提倡和鼓励在农村使用新型墙体材料。
两项政策用词核对
-/
def check_7bbd16edca40_14 : Rule :=
  ⟨"", "在农村使用新型墙体材料", .promote, (some .encourage)⟩
theorem rule_7bbd16edca40_14 (e : Evidence) (t : Term) :
    review check_7bbd16edca40_14 e t = .stated ↔
    e.applies check_7bbd16edca40_14 = .yes ∧ e.matchesTopic check_7bbd16edca40_14 = .yes ∧
    (t = check_7bbd16edca40_14.main ∨ check_7bbd16edca40_14.paired = some t) :=
  stated_iff check_7bbd16edca40_14 e t
example : tests check_7bbd16edca40_14 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十八条（节选）　鼓励保护责任人将历史建筑对公众开放。
单项政策用词核对
-/
def check_1b54e1fab548_38 : Rule :=
  ⟨"", "保护责任人将历史建筑对公众开放", .encourage, none⟩
theorem rule_1b54e1fab548_38 (e : Evidence) (t : Term) :
    review check_1b54e1fab548_38 e t = .stated ↔
    e.applies check_1b54e1fab548_38 = .yes ∧ e.matchesTopic check_1b54e1fab548_38 = .yes ∧
    (t = check_1b54e1fab548_38.main ∨ check_1b54e1fab548_38.paired = some t) :=
  stated_iff check_1b54e1fab548_38 e t
example : tests check_1b54e1fab548_38 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第七条（节选）　提倡采用新技术、新工艺、新材料、新设备对建筑垃圾进行综合利用。
单项政策用词核对
-/
def check_d6e0ab594e11_7 : Rule :=
  ⟨"", "采用新技术、新工艺、新材料、新设备对建筑垃圾进行综合利用", .promote, none⟩
theorem rule_d6e0ab594e11_7 (e : Evidence) (t : Term) :
    review check_d6e0ab594e11_7 e t = .stated ↔
    e.applies check_d6e0ab594e11_7 = .yes ∧ e.matchesTopic check_d6e0ab594e11_7 = .yes ∧
    (t = check_d6e0ab594e11_7.main ∨ check_d6e0ab594e11_7.paired = some t) :=
  stated_iff check_d6e0ab594e11_7 e t
example : tests check_d6e0ab594e11_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第十二条（节选）　提倡使用国家或者本省制定的合同示范文本。
单项政策用词核对
-/
def check_dd59a274bea0_12 : Rule :=
  ⟨"", "使用国家或者本省制定的合同示范文本", .promote, none⟩
theorem rule_dd59a274bea0_12 (e : Evidence) (t : Term) :
    review check_dd59a274bea0_12 e t = .stated ↔
    e.applies check_dd59a274bea0_12 = .yes ∧ e.matchesTopic check_dd59a274bea0_12 = .yes ∧
    (t = check_dd59a274bea0_12.main ∨ check_dd59a274bea0_12.paired = some t) :=
  stated_iff check_dd59a274bea0_12 e t
example : tests check_dd59a274bea0_12 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
