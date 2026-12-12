import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三十三条（节选）　鼓励各类市场主体在高新区依法设立担保机构，为中小企业提供以融资担保为主的信用担保。
单项政策用词核对
-/
def check_97021d2cfcef_33 : Rule :=
  ⟨"", "各类市场主体在高新区依法设立担保机构，为中小企业提供以融资担保为主的信用担保", .encourage, none⟩
theorem rule_97021d2cfcef_33 (e : Evidence) (t : Term) :
    review check_97021d2cfcef_33 e t = .stated ↔
    e.applies check_97021d2cfcef_33 = .yes ∧ e.matchesTopic check_97021d2cfcef_33 = .yes ∧
    (t = check_97021d2cfcef_33.main ∨ check_97021d2cfcef_33.paired = some t) :=
  stated_iff check_97021d2cfcef_33 e t
example : tests check_97021d2cfcef_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第三十条（节选）　鼓励国家机关、企业事业单位、社会团体等组织的党员干部积极参选业主委员会成员。
单项政策用词核对
-/
def check_b4d71d310d83_30 : Rule :=
  ⟨"", "国家机关、企业事业单位、社会团体等组织的党员干部积极参选业主委员会成员", .encourage, none⟩
theorem rule_b4d71d310d83_30 (e : Evidence) (t : Term) :
    review check_b4d71d310d83_30 e t = .stated ↔
    e.applies check_b4d71d310d83_30 = .yes ∧ e.matchesTopic check_b4d71d310d83_30 = .yes ∧
    (t = check_b4d71d310d83_30.main ∨ check_b4d71d310d83_30.paired = some t) :=
  stated_iff check_b4d71d310d83_30 e t
example : tests check_b4d71d310d83_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第三十四条（节选）　鼓励村级水站管理单位对居民用水实行阶梯水价；
单项政策用词核对
-/
def check_6a34b440c0dd_34 : Rule :=
  ⟨"", "村级水站管理单位对居民用水实行阶梯水价", .encourage, none⟩
theorem rule_6a34b440c0dd_34 (e : Evidence) (t : Term) :
    review check_6a34b440c0dd_34 e t = .stated ↔
    e.applies check_6a34b440c0dd_34 = .yes ∧ e.matchesTopic check_6a34b440c0dd_34 = .yes ∧
    (t = check_6a34b440c0dd_34.main ∨ check_6a34b440c0dd_34.paired = some t) :=
  stated_iff check_6a34b440c0dd_34 e t
example : tests check_6a34b440c0dd_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十一条（节选）　提倡和鼓励社区居民委员会组织居民制定维护市容环境卫生的公约，动员居民积极参加市容环境卫生治理工作，创建整洁、优美、文明的社区。
两项政策用词核对
-/
def check_df9634484fae_11 : Rule :=
  ⟨"", "社区居民委员会组织居民制定维护市容环境卫生的公约，动员居民积极参加市容环境卫生治理工作，创建整洁、优美、文明的社区", .promote, (some .encourage)⟩
theorem rule_df9634484fae_11 (e : Evidence) (t : Term) :
    review check_df9634484fae_11 e t = .stated ↔
    e.applies check_df9634484fae_11 = .yes ∧ e.matchesTopic check_df9634484fae_11 = .yes ∧
    (t = check_df9634484fae_11.main ∨ check_df9634484fae_11.paired = some t) :=
  stated_iff check_df9634484fae_11 e t
example : tests check_df9634484fae_11 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第十五条（节选）　提倡在教育、科技、文化旅游、卫生健康、体育、交通、社会保障、生态环境保护、城市管理、司法等领域，以及在应对突发事件、大型活动中开展志愿服务活动；
单项政策用词核对
-/
def check_47fe2886eb36_15 : Rule :=
  ⟨"", "在教育、科技、文化旅游、卫生健康、体育、交通、社会保障、生态环境保护、城市管理、司法等领域，以及在应对突发事件、大型活动中开展志愿服务活动", .promote, none⟩
theorem rule_47fe2886eb36_15 (e : Evidence) (t : Term) :
    review check_47fe2886eb36_15 e t = .stated ↔
    e.applies check_47fe2886eb36_15 = .yes ∧ e.matchesTopic check_47fe2886eb36_15 = .yes ∧
    (t = check_47fe2886eb36_15.main ∨ check_47fe2886eb36_15.paired = some t) :=
  stated_iff check_47fe2886eb36_15 e t
example : tests check_47fe2886eb36_15 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十二条（节选）　鼓励慈善组织与城乡社区组织在项目实施、资源对接、人员培训等方面开展合作，促进社区慈善事业发展。
单项政策用词核对
-/
def check_f432637d663b_22 : Rule :=
  ⟨"", "慈善组织与城乡社区组织在项目实施、资源对接、人员培训等方面开展合作，促进社区慈善事业发展", .encourage, none⟩
theorem rule_f432637d663b_22 (e : Evidence) (t : Term) :
    review check_f432637d663b_22 e t = .stated ↔
    e.applies check_f432637d663b_22 = .yes ∧ e.matchesTopic check_f432637d663b_22 = .yes ∧
    (t = check_f432637d663b_22.main ∨ check_f432637d663b_22.paired = some t) :=
  stated_iff check_f432637d663b_22 e t
example : tests check_f432637d663b_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十五条（节选）　提倡不保留骨灰。
单项政策用词核对
-/
def check_75aea8d96bfc_15 : Rule :=
  ⟨"", "不保留骨灰", .promote, none⟩
theorem rule_75aea8d96bfc_15 (e : Evidence) (t : Term) :
    review check_75aea8d96bfc_15 e t = .stated ↔
    e.applies check_75aea8d96bfc_15 = .yes ∧ e.matchesTopic check_75aea8d96bfc_15 = .yes ∧
    (t = check_75aea8d96bfc_15.main ∨ check_75aea8d96bfc_15.paired = some t) :=
  stated_iff check_75aea8d96bfc_15 e t
example : tests check_75aea8d96bfc_15 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第三十三条（节选）　提倡燃气用户使用金属波纹软管等防损、抗老化的连接管和燃气泄漏报警器。
单项政策用词核对
-/
def check_96e9ff15fea7_33 : Rule :=
  ⟨"", "燃气用户使用金属波纹软管等防损、抗老化的连接管和燃气泄漏报警器", .promote, none⟩
theorem rule_96e9ff15fea7_33 (e : Evidence) (t : Term) :
    review check_96e9ff15fea7_33 e t = .stated ↔
    e.applies check_96e9ff15fea7_33 = .yes ∧ e.matchesTopic check_96e9ff15fea7_33 = .yes ∧
    (t = check_96e9ff15fea7_33.main ∨ check_96e9ff15fea7_33.paired = some t) :=
  stated_iff check_96e9ff15fea7_33 e t
example : tests check_96e9ff15fea7_33 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第十条（节选）　支持村（居）民委员会在村规民约、居民公约、自治章程制定或者修改前以及重大合同签订前开展合法性审查。
单项政策用词核对
-/
def check_0e4e72e7324c_10 : Rule :=
  ⟨"", "村（居）民委员会在村规民约、居民公约、自治章程制定或者修改前以及重大合同签订前开展合法性审查", .support, none⟩
theorem rule_0e4e72e7324c_10 (e : Evidence) (t : Term) :
    review check_0e4e72e7324c_10 e t = .stated ↔
    e.applies check_0e4e72e7324c_10 = .yes ∧ e.matchesTopic check_0e4e72e7324c_10 = .yes ∧
    (t = check_0e4e72e7324c_10.main ∨ check_0e4e72e7324c_10.paired = some t) :=
  stated_iff check_0e4e72e7324c_10 e t
example : tests check_0e4e72e7324c_10 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
