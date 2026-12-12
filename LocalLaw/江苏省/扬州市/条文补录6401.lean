import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十七条（节选）　鼓励通过减免租金、放宽承租年限、减免土地使用权续期费用等方式，促进对国有历史建筑的合理利用。
单项政策用词核对
-/
def check_234192e19514_37 : Rule :=
  ⟨"", "通过减免租金、放宽承租年限、减免土地使用权续期费用等方式，促进对国有历史建筑的合理利用", .encourage, none⟩
theorem rule_234192e19514_37 (e : Evidence) (t : Term) :
    review check_234192e19514_37 e t = .stated ↔
    e.applies check_234192e19514_37 = .yes ∧ e.matchesTopic check_234192e19514_37 = .yes ∧
    (t = check_234192e19514_37.main ∨ check_234192e19514_37.paired = some t) :=
  stated_iff check_234192e19514_37 e t
example : tests check_234192e19514_37 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十九条（节选）　鼓励吸收社会资本，合理利用扬州古城资源发展旅游等相关产业。
单项政策用词核对
-/
def check_234192e19514_39 : Rule :=
  ⟨"", "吸收社会资本，合理利用扬州古城资源发展旅游等相关产业", .encourage, none⟩
theorem rule_234192e19514_39 (e : Evidence) (t : Term) :
    review check_234192e19514_39 e t = .stated ↔
    e.applies check_234192e19514_39 = .yes ∧ e.matchesTopic check_234192e19514_39 = .yes ∧
    (t = check_234192e19514_39.main ∨ check_234192e19514_39.paired = some t) :=
  stated_iff check_234192e19514_39 e t
example : tests check_234192e19514_39 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第八条（节选）　倡导敬老爱亲。
单项政策用词核对
-/
def check_8833c3937c2f_8 : Rule :=
  ⟨"", "敬老爱亲", .advocate, none⟩
theorem rule_8833c3937c2f_8 (e : Evidence) (t : Term) :
    review check_8833c3937c2f_8 e t = .stated ↔
    e.applies check_8833c3937c2f_8 = .yes ∧ e.matchesTopic check_8833c3937c2f_8 = .yes ∧
    (t = check_8833c3937c2f_8.main ∨ check_8833c3937c2f_8.paired = some t) :=
  stated_iff check_8833c3937c2f_8 e t
example : tests check_8833c3937c2f_8 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第九条（节选）　倡导团结互助。
单项政策用词核对
-/
def check_8833c3937c2f_9 : Rule :=
  ⟨"", "团结互助", .advocate, none⟩
theorem rule_8833c3937c2f_9 (e : Evidence) (t : Term) :
    review check_8833c3937c2f_9 e t = .stated ↔
    e.applies check_8833c3937c2f_9 = .yes ∧ e.matchesTopic check_8833c3937c2f_9 = .yes ∧
    (t = check_8833c3937c2f_9.main ∨ check_8833c3937c2f_9.paired = some t) :=
  stated_iff check_8833c3937c2f_9 e t
example : tests check_8833c3937c2f_9 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第十条（节选）　倡导绿色生活。
单项政策用词核对
-/
def check_8833c3937c2f_10 : Rule :=
  ⟨"", "绿色生活", .advocate, none⟩
theorem rule_8833c3937c2f_10 (e : Evidence) (t : Term) :
    review check_8833c3937c2f_10 e t = .stated ↔
    e.applies check_8833c3937c2f_10 = .yes ∧ e.matchesTopic check_8833c3937c2f_10 = .yes ∧
    (t = check_8833c3937c2f_10.main ∨ check_8833c3937c2f_10.paired = some t) :=
  stated_iff check_8833c3937c2f_10 e t
example : tests check_8833c3937c2f_10 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第十二条（节选）　倡导无偿献血。
单项政策用词核对
-/
def check_8833c3937c2f_12 : Rule :=
  ⟨"", "无偿献血", .advocate, none⟩
theorem rule_8833c3937c2f_12 (e : Evidence) (t : Term) :
    review check_8833c3937c2f_12 e t = .stated ↔
    e.applies check_8833c3937c2f_12 = .yes ∧ e.matchesTopic check_8833c3937c2f_12 = .yes ∧
    (t = check_8833c3937c2f_12.main ∨ check_8833c3937c2f_12.paired = some t) :=
  stated_iff check_8833c3937c2f_12 e t
example : tests check_8833c3937c2f_12 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第十四条（节选）　倡导移风易俗。
单项政策用词核对
-/
def check_8833c3937c2f_14 : Rule :=
  ⟨"", "移风易俗", .advocate, none⟩
theorem rule_8833c3937c2f_14 (e : Evidence) (t : Term) :
    review check_8833c3937c2f_14 e t = .stated ↔
    e.applies check_8833c3937c2f_14 = .yes ∧ e.matchesTopic check_8833c3937c2f_14 = .yes ∧
    (t = check_8833c3937c2f_14.main ∨ check_8833c3937c2f_14.paired = some t) :=
  stated_iff check_8833c3937c2f_14 e t
example : tests check_8833c3937c2f_14 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第十五条（节选）　倡导网络文明。
单项政策用词核对
-/
def check_8833c3937c2f_15 : Rule :=
  ⟨"", "网络文明", .advocate, none⟩
theorem rule_8833c3937c2f_15 (e : Evidence) (t : Term) :
    review check_8833c3937c2f_15 e t = .stated ↔
    e.applies check_8833c3937c2f_15 = .yes ∧ e.matchesTopic check_8833c3937c2f_15 = .yes ∧
    (t = check_8833c3937c2f_15.main ∨ check_8833c3937c2f_15.paired = some t) :=
  stated_iff check_8833c3937c2f_15 e t
example : tests check_8833c3937c2f_15 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
