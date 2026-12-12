import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第十六条（节选）　鼓励在公共区域安装机械式立体停车设备。
单项政策用词核对
-/
def check_abb0fd635a27_16 : Rule :=
  ⟨"", "在公共区域安装机械式立体停车设备", .encourage, none⟩
theorem rule_abb0fd635a27_16 (e : Evidence) (t : Term) :
    review check_abb0fd635a27_16 e t = .stated ↔
    e.applies check_abb0fd635a27_16 = .yes ∧ e.matchesTopic check_abb0fd635a27_16 = .yes ∧
    (t = check_abb0fd635a27_16.main ∨ check_abb0fd635a27_16.paired = some t) :=
  stated_iff check_abb0fd635a27_16 e t
example : tests check_abb0fd635a27_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第七条（节选）　提倡对饲养犬只实行绝育和投保犬只责任保险。
单项政策用词核对
-/
def check_325438a1a8eb_7 : Rule :=
  ⟨"", "对饲养犬只实行绝育和投保犬只责任保险", .promote, none⟩
theorem rule_325438a1a8eb_7 (e : Evidence) (t : Term) :
    review check_325438a1a8eb_7 e t = .stated ↔
    e.applies check_325438a1a8eb_7 = .yes ∧ e.matchesTopic check_325438a1a8eb_7 = .yes ∧
    (t = check_325438a1a8eb_7.main ∨ check_325438a1a8eb_7.paired = some t) :=
  stated_iff check_325438a1a8eb_7 e t
example : tests check_325438a1a8eb_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十条（节选）　倡导诚实守信。
单项政策用词核对
-/
def check_da58e444018b_10 : Rule :=
  ⟨"", "诚实守信", .advocate, none⟩
theorem rule_da58e444018b_10 (e : Evidence) (t : Term) :
    review check_da58e444018b_10 e t = .stated ↔
    e.applies check_da58e444018b_10 = .yes ∧ e.matchesTopic check_da58e444018b_10 = .yes ∧
    (t = check_da58e444018b_10.main ∨ check_da58e444018b_10.paired = some t) :=
  stated_iff check_da58e444018b_10 e t
example : tests check_da58e444018b_10 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十一条（节选）　倡导爱岗敬业。
单项政策用词核对
-/
def check_da58e444018b_11 : Rule :=
  ⟨"", "爱岗敬业", .advocate, none⟩
theorem rule_da58e444018b_11 (e : Evidence) (t : Term) :
    review check_da58e444018b_11 e t = .stated ↔
    e.applies check_da58e444018b_11 = .yes ∧ e.matchesTopic check_da58e444018b_11 = .yes ∧
    (t = check_da58e444018b_11.main ∨ check_da58e444018b_11.paired = some t) :=
  stated_iff check_da58e444018b_11 e t
example : tests check_da58e444018b_11 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十二条（节选）　倡导孝老爱亲。
单项政策用词核对
-/
def check_da58e444018b_12 : Rule :=
  ⟨"", "孝老爱亲", .advocate, none⟩
theorem rule_da58e444018b_12 (e : Evidence) (t : Term) :
    review check_da58e444018b_12 e t = .stated ↔
    e.applies check_da58e444018b_12 = .yes ∧ e.matchesTopic check_da58e444018b_12 = .yes ∧
    (t = check_da58e444018b_12.main ∨ check_da58e444018b_12.paired = some t) :=
  stated_iff check_da58e444018b_12 e t
example : tests check_da58e444018b_12 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十三条（节选）　倡导移风易俗。
单项政策用词核对
-/
def check_da58e444018b_13 : Rule :=
  ⟨"", "移风易俗", .advocate, none⟩
theorem rule_da58e444018b_13 (e : Evidence) (t : Term) :
    review check_da58e444018b_13 e t = .stated ↔
    e.applies check_da58e444018b_13 = .yes ∧ e.matchesTopic check_da58e444018b_13 = .yes ∧
    (t = check_da58e444018b_13.main ∨ check_da58e444018b_13.paired = some t) :=
  stated_iff check_da58e444018b_13 e t
example : tests check_da58e444018b_13 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十四条（节选）　倡导绿色生活。
单项政策用词核对
-/
def check_da58e444018b_14 : Rule :=
  ⟨"", "绿色生活", .advocate, none⟩
theorem rule_da58e444018b_14 (e : Evidence) (t : Term) :
    review check_da58e444018b_14 e t = .stated ↔
    e.applies check_da58e444018b_14 = .yes ∧ e.matchesTopic check_da58e444018b_14 = .yes ∧
    (t = check_da58e444018b_14.main ∨ check_da58e444018b_14.paired = some t) :=
  stated_iff check_da58e444018b_14 e t
example : tests check_da58e444018b_14 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第三十七条（节选）　鼓励文物收藏单位以外的自然人、法人和非法人组织将其收藏的文物捐赠、出借给国有文物收藏单位。
单项政策用词核对
-/
def check_0cf3cf18efbb_37 : Rule :=
  ⟨"", "文物收藏单位以外的自然人、法人和非法人组织将其收藏的文物捐赠、出借给国有文物收藏单位", .encourage, none⟩
theorem rule_0cf3cf18efbb_37 (e : Evidence) (t : Term) :
    review check_0cf3cf18efbb_37 e t = .stated ↔
    e.applies check_0cf3cf18efbb_37 = .yes ∧ e.matchesTopic check_0cf3cf18efbb_37 = .yes ∧
    (t = check_0cf3cf18efbb_37.main ∨ check_0cf3cf18efbb_37.paired = some t) :=
  stated_iff check_0cf3cf18efbb_37 e t
example : tests check_0cf3cf18efbb_37 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
