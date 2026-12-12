import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第十八条（节选）　鼓励使用新能源车辆从事建筑垃圾运输。
单项政策用词核对
-/
def check_5a8f058c4f93_18 : Rule :=
  ⟨"", "使用新能源车辆从事建筑垃圾运输", .encourage, none⟩
theorem rule_5a8f058c4f93_18 (e : Evidence) (t : Term) :
    review check_5a8f058c4f93_18 e t = .stated ↔
    e.applies check_5a8f058c4f93_18 = .yes ∧ e.matchesTopic check_5a8f058c4f93_18 = .yes ∧
    (t = check_5a8f058c4f93_18.main ∨ check_5a8f058c4f93_18.paired = some t) :=
  stated_iff check_5a8f058c4f93_18 e t
example : tests check_5a8f058c4f93_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第五条（节选）　提倡、鼓励公民和社会各界参加志愿服务活动。
两项政策用词核对
-/
def check_badc40058ed6_5 : Rule :=
  ⟨"", "公民和社会各界参加志愿服务活动", .promote, (some .encourage)⟩
theorem rule_badc40058ed6_5 (e : Evidence) (t : Term) :
    review check_badc40058ed6_5 e t = .stated ↔
    e.applies check_badc40058ed6_5 = .yes ∧ e.matchesTopic check_badc40058ed6_5 = .yes ∧
    (t = check_badc40058ed6_5.main ∨ check_badc40058ed6_5.paired = some t) :=
  stated_iff check_badc40058ed6_5 e t
example : tests check_badc40058ed6_5 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十三条（节选）　提倡移风易俗，喜事新办，丧事简办。
单项政策用词核对
-/
def check_78a127bf9176_23 : Rule :=
  ⟨"", "移风易俗，喜事新办，丧事简办", .promote, none⟩
theorem rule_78a127bf9176_23 (e : Evidence) (t : Term) :
    review check_78a127bf9176_23 e t = .stated ↔
    e.applies check_78a127bf9176_23 = .yes ∧ e.matchesTopic check_78a127bf9176_23 = .yes ∧
    (t = check_78a127bf9176_23.main ∨ check_78a127bf9176_23.paired = some t) :=
  stated_iff check_78a127bf9176_23 e t
example : tests check_78a127bf9176_23 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十四条（节选）　提倡文明健康、绿色环保的生活方式，合理使用免费提供的公共产品和服务。
单项政策用词核对
-/
def check_78a127bf9176_24 : Rule :=
  ⟨"", "文明健康、绿色环保的生活方式，合理使用免费提供的公共产品和服务", .promote, none⟩
theorem rule_78a127bf9176_24 (e : Evidence) (t : Term) :
    review check_78a127bf9176_24 e t = .stated ↔
    e.applies check_78a127bf9176_24 = .yes ∧ e.matchesTopic check_78a127bf9176_24 = .yes ∧
    (t = check_78a127bf9176_24.main ∨ check_78a127bf9176_24.paired = some t) :=
  stated_iff check_78a127bf9176_24 e t
example : tests check_78a127bf9176_24 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十六条（节选）　鼓励和支持志愿服务。
两项政策用词核对
-/
def check_78a127bf9176_26 : Rule :=
  ⟨"", "志愿服务", .encourage, (some .support)⟩
theorem rule_78a127bf9176_26 (e : Evidence) (t : Term) :
    review check_78a127bf9176_26 e t = .stated ↔
    e.applies check_78a127bf9176_26 = .yes ∧ e.matchesTopic check_78a127bf9176_26 = .yes ∧
    (t = check_78a127bf9176_26.main ∨ check_78a127bf9176_26.paired = some t) :=
  stated_iff check_78a127bf9176_26 e t
example : tests check_78a127bf9176_26 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十七条（节选）　鼓励无偿献血。
单项政策用词核对
-/
def check_78a127bf9176_27 : Rule :=
  ⟨"", "无偿献血", .encourage, none⟩
theorem rule_78a127bf9176_27 (e : Evidence) (t : Term) :
    review check_78a127bf9176_27 e t = .stated ↔
    e.applies check_78a127bf9176_27 = .yes ∧ e.matchesTopic check_78a127bf9176_27 = .yes ∧
    (t = check_78a127bf9176_27.main ∨ check_78a127bf9176_27.paired = some t) :=
  stated_iff check_78a127bf9176_27 e t
example : tests check_78a127bf9176_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第二十八条（节选）　鼓励公民、法人或者其他组织通过设立文物保护社会基金、捐赠、资金投入、举办公益性文物保护宣传教育活动等方式参与文物保护。
单项政策用词核对
-/
def check_c88ce677dfa7_28 : Rule :=
  ⟨"", "公民、法人或者其他组织通过设立文物保护社会基金、捐赠、资金投入、举办公益性文物保护宣传教育活动等方式参与文物保护", .encourage, none⟩
theorem rule_c88ce677dfa7_28 (e : Evidence) (t : Term) :
    review check_c88ce677dfa7_28 e t = .stated ↔
    e.applies check_c88ce677dfa7_28 = .yes ∧ e.matchesTopic check_c88ce677dfa7_28 = .yes ∧
    (t = check_c88ce677dfa7_28.main ∨ check_c88ce677dfa7_28.paired = some t) :=
  stated_iff check_c88ce677dfa7_28 e t
example : tests check_c88ce677dfa7_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
