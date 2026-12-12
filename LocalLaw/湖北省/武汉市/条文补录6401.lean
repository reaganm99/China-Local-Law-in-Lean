import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第六条（节选）　鼓励和支持风景区管委会建立健全以岗位聘用制为主的人事制度，创新符合风景区实际的选人用人机制、薪酬激励机制和人才交流机制。
两项政策用词核对
-/
def check_423e666bec29_6 : Rule :=
  ⟨"", "风景区管委会建立健全以岗位聘用制为主的人事制度，创新符合风景区实际的选人用人机制、薪酬激励机制和人才交流机制", .encourage, (some .support)⟩
theorem rule_423e666bec29_6 (e : Evidence) (t : Term) :
    review check_423e666bec29_6 e t = .stated ↔
    e.applies check_423e666bec29_6 = .yes ∧ e.matchesTopic check_423e666bec29_6 = .yes ∧
    (t = check_423e666bec29_6.main ∨ check_423e666bec29_6.paired = some t) :=
  stated_iff check_423e666bec29_6 e t
example : tests check_423e666bec29_6 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第三十条（节选）　支持社会力量运营社区配套养老服务设施，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐等服务，为失能、认知障碍、术后康复等老年人提供阶段性的二十四小时集中照料、康复护理等服务。
单项政策用词核对
-/
def check_44df46b30abd_30 : Rule :=
  ⟨"", "社会力量运营社区配套养老服务设施，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐等服务，为失能、认知障碍、术后康复等老年人提供阶段性的二十四小时集中照料、康复护理等服务", .support, none⟩
theorem rule_44df46b30abd_30 (e : Evidence) (t : Term) :
    review check_44df46b30abd_30 e t = .stated ↔
    e.applies check_44df46b30abd_30 = .yes ∧ e.matchesTopic check_44df46b30abd_30 = .yes ∧
    (t = check_44df46b30abd_30.main ∨ check_44df46b30abd_30.paired = some t) :=
  stated_iff check_44df46b30abd_30 e t
example : tests check_44df46b30abd_30 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十七条（节选）　鼓励和支持通过政府投资、企业投入和社会融资等方式，多元化、多渠道筹集资金，用于基本生态控制线的保护。
两项政策用词核对
-/
def check_2d0221cc7fc0_37 : Rule :=
  ⟨"", "通过政府投资、企业投入和社会融资等方式，多元化、多渠道筹集资金，用于基本生态控制线的保护", .encourage, (some .support)⟩
theorem rule_2d0221cc7fc0_37 (e : Evidence) (t : Term) :
    review check_2d0221cc7fc0_37 e t = .stated ↔
    e.applies check_2d0221cc7fc0_37 = .yes ∧ e.matchesTopic check_2d0221cc7fc0_37 = .yes ∧
    (t = check_2d0221cc7fc0_37.main ∨ check_2d0221cc7fc0_37.paired = some t) :=
  stated_iff check_2d0221cc7fc0_37 e t
example : tests check_2d0221cc7fc0_37 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第十条（节选）　提倡和鼓励社区居民委员会组织居民制定维护市容环境卫生的公约，动员居民积极参加市容环境卫生治理工作，创建整洁、优美、文明的社区。
两项政策用词核对
-/
def check_9ac0f760eb03_10 : Rule :=
  ⟨"", "社区居民委员会组织居民制定维护市容环境卫生的公约，动员居民积极参加市容环境卫生治理工作，创建整洁、优美、文明的社区", .promote, (some .encourage)⟩
theorem rule_9ac0f760eb03_10 (e : Evidence) (t : Term) :
    review check_9ac0f760eb03_10 e t = .stated ↔
    e.applies check_9ac0f760eb03_10 = .yes ∧ e.matchesTopic check_9ac0f760eb03_10 = .yes ∧
    (t = check_9ac0f760eb03_10.main ∨ check_9ac0f760eb03_10.paired = some t) :=
  stated_iff check_9ac0f760eb03_10 e t
example : tests check_9ac0f760eb03_10 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第七条（节选）　提倡采用国家统一制定的技术合同文本订立技术合同。
单项政策用词核对
-/
def check_95c40482375e_7 : Rule :=
  ⟨"", "采用国家统一制定的技术合同文本订立技术合同", .promote, none⟩
theorem rule_95c40482375e_7 (e : Evidence) (t : Term) :
    review check_95c40482375e_7 e t = .stated ↔
    e.applies check_95c40482375e_7 = .yes ∧ e.matchesTopic check_95c40482375e_7 = .yes ∧
    (t = check_95c40482375e_7.main ∨ check_95c40482375e_7.paired = some t) :=
  stated_iff check_95c40482375e_7 e t
example : tests check_95c40482375e_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第四十三条（节选）　鼓励有条件的区按照规定设立专项资金、产业发展基金，引导和带动社会资本参与智能网联汽车产业发展。
单项政策用词核对
-/
def check_b436d893e56e_43 : Rule :=
  ⟨"", "有条件的区按照规定设立专项资金、产业发展基金，引导和带动社会资本参与智能网联汽车产业发展", .encourage, none⟩
theorem rule_b436d893e56e_43 (e : Evidence) (t : Term) :
    review check_b436d893e56e_43 e t = .stated ↔
    e.applies check_b436d893e56e_43 = .yes ∧ e.matchesTopic check_b436d893e56e_43 = .yes ∧
    (t = check_b436d893e56e_43.main ∨ check_b436d893e56e_43.paired = some t) :=
  stated_iff check_b436d893e56e_43 e t
example : tests check_b436d893e56e_43 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第八条（节选）　提倡市民选择公共交通、自行车、步行等方式绿色出行；
单项政策用词核对
-/
def check_3e1c0df76e8c_8 : Rule :=
  ⟨"", "市民选择公共交通、自行车、步行等方式绿色出行", .promote, none⟩
theorem rule_3e1c0df76e8c_8 (e : Evidence) (t : Term) :
    review check_3e1c0df76e8c_8 e t = .stated ↔
    e.applies check_3e1c0df76e8c_8 = .yes ∧ e.matchesTopic check_3e1c0df76e8c_8 = .yes ∧
    (t = check_3e1c0df76e8c_8.main ∨ check_3e1c0df76e8c_8.paired = some t) :=
  stated_iff check_3e1c0df76e8c_8 e t
example : tests check_3e1c0df76e8c_8 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第三十三条（节选）　鼓励业主中的共产党员参选业主委员会委员。
单项政策用词核对
-/
def check_e20e554c4e88_33 : Rule :=
  ⟨"", "业主中的共产党员参选业主委员会委员", .encourage, none⟩
theorem rule_e20e554c4e88_33 (e : Evidence) (t : Term) :
    review check_e20e554c4e88_33 e t = .stated ↔
    e.applies check_e20e554c4e88_33 = .yes ∧ e.matchesTopic check_e20e554c4e88_33 = .yes ∧
    (t = check_e20e554c4e88_33.main ∨ check_e20e554c4e88_33.paired = some t) :=
  stated_iff check_e20e554c4e88_33 e t
example : tests check_e20e554c4e88_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第二十八条（节选）　鼓励广播、电视、报刊、互联网等媒体和通信运营商加强对全民终身学习活动周、全民读书月、书香武汉等活动的宣传，传播终身学习理念，营造终身学习的良好氛围。
单项政策用词核对
-/
def check_f4d256f462ea_28 : Rule :=
  ⟨"", "广播、电视、报刊、互联网等媒体和通信运营商加强对全民终身学习活动周、全民读书月、书香武汉等活动的宣传，传播终身学习理念，营造终身学习的良好氛围", .encourage, none⟩
theorem rule_f4d256f462ea_28 (e : Evidence) (t : Term) :
    review check_f4d256f462ea_28 e t = .stated ↔
    e.applies check_f4d256f462ea_28 = .yes ∧ e.matchesTopic check_f4d256f462ea_28 = .yes ∧
    (t = check_f4d256f462ea_28.main ∨ check_f4d256f462ea_28.paired = some t) :=
  stated_iff check_f4d256f462ea_28 e t
example : tests check_f4d256f462ea_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
