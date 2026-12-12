import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第十条（节选）　鼓励国内外投资者依法投资建设旅游景区（点）、旅游基础设施和服务设施，经营旅游产业。
单项政策用词核对
-/
def check_81282ad65c31_10 : Rule :=
  ⟨"", "国内外投资者依法投资建设旅游景区（点）、旅游基础设施和服务设施，经营旅游产业", .encourage, none⟩
theorem rule_81282ad65c31_10 (e : Evidence) (t : Term) :
    review check_81282ad65c31_10 e t = .stated ↔
    e.applies check_81282ad65c31_10 = .yes ∧ e.matchesTopic check_81282ad65c31_10 = .yes ∧
    (t = check_81282ad65c31_10.main ∨ check_81282ad65c31_10.paired = some t) :=
  stated_iff check_81282ad65c31_10 e t
example : tests check_81282ad65c31_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第二十一条（节选）　鼓励和支持公民参加扶老、助残、救孤、济困、助学、赈灾、助医等社会公德活动，成绩突出的予以表彰。
两项政策用词核对
-/
def check_87b01219eacf_21 : Rule :=
  ⟨"", "公民参加扶老、助残、救孤、济困、助学、赈灾、助医等社会公德活动，成绩突出的予以表彰", .encourage, (some .support)⟩
theorem rule_87b01219eacf_21 (e : Evidence) (t : Term) :
    review check_87b01219eacf_21 e t = .stated ↔
    e.applies check_87b01219eacf_21 = .yes ∧ e.matchesTopic check_87b01219eacf_21 = .yes ∧
    (t = check_87b01219eacf_21.main ∨ check_87b01219eacf_21.paired = some t) :=
  stated_iff check_87b01219eacf_21 e t
example : tests check_87b01219eacf_21 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第十七条（节选）　鼓励社会资本投资建设公共停车场。
单项政策用词核对
-/
def check_6ed75a1ca7b4_17 : Rule :=
  ⟨"", "社会资本投资建设公共停车场", .encourage, none⟩
theorem rule_6ed75a1ca7b4_17 (e : Evidence) (t : Term) :
    review check_6ed75a1ca7b4_17 e t = .stated ↔
    e.applies check_6ed75a1ca7b4_17 = .yes ∧ e.matchesTopic check_6ed75a1ca7b4_17 = .yes ∧
    (t = check_6ed75a1ca7b4_17.main ∨ check_6ed75a1ca7b4_17.paired = some t) :=
  stated_iff check_6ed75a1ca7b4_17 e t
example : tests check_6ed75a1ca7b4_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第二十一条（节选）　鼓励单位和个人通过植树造林、抚育管护、认建认养认捐等方式参与国土绿化与生态修复。
单项政策用词核对
-/
def check_6de4a3562e15_21 : Rule :=
  ⟨"", "单位和个人通过植树造林、抚育管护、认建认养认捐等方式参与国土绿化与生态修复", .encourage, none⟩
theorem rule_6de4a3562e15_21 (e : Evidence) (t : Term) :
    review check_6de4a3562e15_21 e t = .stated ↔
    e.applies check_6de4a3562e15_21 = .yes ∧ e.matchesTopic check_6de4a3562e15_21 = .yes ∧
    (t = check_6de4a3562e15_21.main ∨ check_6de4a3562e15_21.paired = some t) :=
  stated_iff check_6de4a3562e15_21 e t
example : tests check_6de4a3562e15_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第三十条（节选）　支持电镀、铸造、锻造、热处理及制氧等实现专业化生产；
单项政策用词核对
-/
def check_8cf206011961_30 : Rule :=
  ⟨"", "电镀、铸造、锻造、热处理及制氧等实现专业化生产", .support, none⟩
theorem rule_8cf206011961_30 (e : Evidence) (t : Term) :
    review check_8cf206011961_30 e t = .stated ↔
    e.applies check_8cf206011961_30 = .yes ∧ e.matchesTopic check_8cf206011961_30 = .yes ∧
    (t = check_8cf206011961_30.main ∨ check_8cf206011961_30.paired = some t) :=
  stated_iff check_8cf206011961_30 e t
example : tests check_8cf206011961_30 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
