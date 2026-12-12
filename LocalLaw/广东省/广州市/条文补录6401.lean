import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第二十五条（节选）　倡导家庭成员与老年人共同生活或者就近居住，承担照料责任。
单项政策用词核对
-/
def check_9082bdd79955_25 : Rule :=
  ⟨"", "家庭成员与老年人共同生活或者就近居住，承担照料责任", .advocate, none⟩
theorem rule_9082bdd79955_25 (e : Evidence) (t : Term) :
    review check_9082bdd79955_25 e t = .stated ↔
    e.applies check_9082bdd79955_25 = .yes ∧ e.matchesTopic check_9082bdd79955_25 = .yes ∧
    (t = check_9082bdd79955_25.main ∨ check_9082bdd79955_25.paired = some t) :=
  stated_iff check_9082bdd79955_25 e t
example : tests check_9082bdd79955_25 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第四十六条（节选）　支持港澳等外资股权投资基金在南沙新区创新发展，探索外资股权投资企业在资本金结汇、投资、基金管理等方面的新模式。
单项政策用词核对
-/
def check_2779f59e98d6_46 : Rule :=
  ⟨"", "港澳等外资股权投资基金在南沙新区创新发展，探索外资股权投资企业在资本金结汇、投资、基金管理等方面的新模式", .support, none⟩
theorem rule_2779f59e98d6_46 (e : Evidence) (t : Term) :
    review check_2779f59e98d6_46 e t = .stated ↔
    e.applies check_2779f59e98d6_46 = .yes ∧ e.matchesTopic check_2779f59e98d6_46 = .yes ∧
    (t = check_2779f59e98d6_46.main ∨ check_2779f59e98d6_46.paired = some t) :=
  stated_iff check_2779f59e98d6_46 e t
example : tests check_2779f59e98d6_46 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第八条（节选）　提倡和鼓励社区居民委员会组织居民制定维护市容环境卫生的公约，动员居民积极参加市容环境卫生维护工作，创建整洁、优美、文明的社区。
两项政策用词核对
-/
def check_96bfb17d468d_8 : Rule :=
  ⟨"", "社区居民委员会组织居民制定维护市容环境卫生的公约，动员居民积极参加市容环境卫生维护工作，创建整洁、优美、文明的社区", .promote, (some .encourage)⟩
theorem rule_96bfb17d468d_8 (e : Evidence) (t : Term) :
    review check_96bfb17d468d_8 e t = .stated ↔
    e.applies check_96bfb17d468d_8 = .yes ∧ e.matchesTopic check_96bfb17d468d_8 = .yes ∧
    (t = check_96bfb17d468d_8.main ∨ check_96bfb17d468d_8.paired = some t) :=
  stated_iff check_96bfb17d468d_8 e t
example : tests check_96bfb17d468d_8 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第五十六条（节选）　提倡和鼓励商场、餐饮、宾馆、加油站等场所内的公用厕所在营业时间向社会开放。
两项政策用词核对
-/
def check_96bfb17d468d_56 : Rule :=
  ⟨"", "商场、餐饮、宾馆、加油站等场所内的公用厕所在营业时间向社会开放", .promote, (some .encourage)⟩
theorem rule_96bfb17d468d_56 (e : Evidence) (t : Term) :
    review check_96bfb17d468d_56 e t = .stated ↔
    e.applies check_96bfb17d468d_56 = .yes ∧ e.matchesTopic check_96bfb17d468d_56 = .yes ∧
    (t = check_96bfb17d468d_56.main ∨ check_96bfb17d468d_56.paired = some t) :=
  stated_iff check_96bfb17d468d_56 e t
example : tests check_96bfb17d468d_56 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第十条（节选）　鼓励社会团体、志愿者开展依法排水和保护排水与污水处理设施的宣传、监督活动。
单项政策用词核对
-/
def check_a15888d3b283_10 : Rule :=
  ⟨"", "社会团体、志愿者开展依法排水和保护排水与污水处理设施的宣传、监督活动", .encourage, none⟩
theorem rule_a15888d3b283_10 (e : Evidence) (t : Term) :
    review check_a15888d3b283_10 e t = .stated ↔
    e.applies check_a15888d3b283_10 = .yes ∧ e.matchesTopic check_a15888d3b283_10 = .yes ∧
    (t = check_a15888d3b283_10.main ∨ check_a15888d3b283_10.paired = some t) :=
  stated_iff check_a15888d3b283_10 e t
example : tests check_a15888d3b283_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第十七条（节选）　提倡机动车使用人临时停车时熄火。
单项政策用词核对
-/
def check_a1515c96c81a_17 : Rule :=
  ⟨"", "机动车使用人临时停车时熄火", .promote, none⟩
theorem rule_a1515c96c81a_17 (e : Evidence) (t : Term) :
    review check_a1515c96c81a_17 e t = .stated ↔
    e.applies check_a1515c96c81a_17 = .yes ∧ e.matchesTopic check_a1515c96c81a_17 = .yes ∧
    (t = check_a1515c96c81a_17.main ∨ check_a1515c96c81a_17.paired = some t) :=
  stated_iff check_a1515c96c81a_17 e t
example : tests check_a1515c96c81a_17 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第七条（节选）　本市鼓励生猪屠宰企业和生猪产品经营者在自愿的原则下成立行业组织，进行行业自律，树立行业诚信。
单项政策用词核对
-/
def check_03f283a6cda7_7 : Rule :=
  ⟨"本市", "生猪屠宰企业和生猪产品经营者在自愿的原则下成立行业组织，进行行业自律，树立行业诚信", .encourage, none⟩
theorem rule_03f283a6cda7_7 (e : Evidence) (t : Term) :
    review check_03f283a6cda7_7 e t = .stated ↔
    e.applies check_03f283a6cda7_7 = .yes ∧ e.matchesTopic check_03f283a6cda7_7 = .yes ∧
    (t = check_03f283a6cda7_7.main ∨ check_03f283a6cda7_7.paired = some t) :=
  stated_iff check_03f283a6cda7_7 e t
example : tests check_03f283a6cda7_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
