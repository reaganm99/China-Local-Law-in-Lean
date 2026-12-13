import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第二条（节选）　高新区是经国务院批准，由市人民政府根据城市总体规划设立的以促进科技创新、发展高新技术产业为目的的开发区。
办理事项与权限核对
-/
def check_97021d2cfcef_2 : Rule :=
  ⟨"高新区是经国务院批准，", "市人民政府", none, "根据城市总体规划设立的以促进科技创新、发展高新技术产业为目的的开发区", false⟩
theorem rule_97021d2cfcef_2 (e : Evidence) :
    review check_97021d2cfcef_2 e = seen check_97021d2cfcef_2 ↔
    e.scope check_97021d2cfcef_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_97021d2cfcef_2.principal = .yes ∧ e.competent check_97021d2cfcef_2.principal check_97021d2cfcef_2.act = .yes ∧
    partnerStatus check_97021d2cfcef_2 e = .yes ∧ e.recorded check_97021d2cfcef_2.act = .yes :=
  seen_iff check_97021d2cfcef_2 e
example : tests check_97021d2cfcef_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第二十一条（节选）　高新区内的企业用地，由国土资源行政主管部门依法采取招标、拍卖、挂牌等方式供应。
办理事项与权限核对
-/
def check_97021d2cfcef_21 : Rule :=
  ⟨"高新区内的企业用地，", "国土资源行政主管部门", none, "依法采取招标、拍卖、挂牌等方式供应", false⟩
theorem rule_97021d2cfcef_21 (e : Evidence) :
    review check_97021d2cfcef_21 e = seen check_97021d2cfcef_21 ↔
    e.scope check_97021d2cfcef_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_97021d2cfcef_21.principal = .yes ∧ e.competent check_97021d2cfcef_21.principal check_97021d2cfcef_21.act = .yes ∧
    partnerStatus check_97021d2cfcef_21 e = .yes ∧ e.recorded check_97021d2cfcef_21.act = .yes :=
  seen_iff check_97021d2cfcef_21 e
example : tests check_97021d2cfcef_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第三十九条（节选）　建设用地的规划条件由自然资源和规划主管部门会同相关部门根据详细规划、相关专项规划、地块城市设计和建设项目的具体情况确定。
会同办理事项与权限核对
-/
def check_b3a1bd18e58b_39 : Rule :=
  ⟨"建设用地的规划条件", "自然资源和规划主管部门", some "相关部门", "根据详细规划、相关专项规划、地块城市设计和建设项目的具体情况确定", false⟩
theorem rule_b3a1bd18e58b_39 (e : Evidence) :
    review check_b3a1bd18e58b_39 e = seen check_b3a1bd18e58b_39 ↔
    e.scope check_b3a1bd18e58b_39.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b3a1bd18e58b_39.principal = .yes ∧ e.competent check_b3a1bd18e58b_39.principal check_b3a1bd18e58b_39.act = .yes ∧
    partnerStatus check_b3a1bd18e58b_39 e = .yes ∧ e.recorded check_b3a1bd18e58b_39.act = .yes :=
  seen_iff check_b3a1bd18e58b_39 e
example : tests check_b3a1bd18e58b_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十条（节选）　施工完成后，由房屋安全鉴定机构出具房屋安全解危鉴定报告。
办理事项与权限核对
-/
def check_2106932b6914_40 : Rule :=
  ⟨"施工完成后，", "房屋安全鉴定机构", none, "出具房屋安全解危鉴定报告", false⟩
theorem rule_2106932b6914_40 (e : Evidence) :
    review check_2106932b6914_40 e = seen check_2106932b6914_40 ↔
    e.scope check_2106932b6914_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2106932b6914_40.principal = .yes ∧ e.competent check_2106932b6914_40.principal check_2106932b6914_40.act = .yes ∧
    partnerStatus check_2106932b6914_40 e = .yes ∧ e.recorded check_2106932b6914_40.act = .yes :=
  seen_iff check_2106932b6914_40 e
example : tests check_2106932b6914_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第十条（节选）　分区保护的具体范围由江北区人民政府划定及公布，并在核心保护区的主要出入口设置标志牌。
办理事项与权限核对
-/
def check_8d7238f19493_10 : Rule :=
  ⟨"分区保护的具体范围", "江北区人民政府", none, "划定及公布，并在核心保护区的主要出入口设置标志牌", false⟩
theorem rule_8d7238f19493_10 (e : Evidence) :
    review check_8d7238f19493_10 e = seen check_8d7238f19493_10 ↔
    e.scope check_8d7238f19493_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8d7238f19493_10.principal = .yes ∧ e.competent check_8d7238f19493_10.principal check_8d7238f19493_10.act = .yes ∧
    partnerStatus check_8d7238f19493_10 e = .yes ∧ e.recorded check_8d7238f19493_10.act = .yes :=
  seen_iff check_8d7238f19493_10 e
example : tests check_8d7238f19493_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第六条（节选）　在开发、利用、保护、管理水资源、节约用水等方面成绩显著的单位和个人，由各级人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_684860845023_6 : Rule :=
  ⟨"在开发、利用、保护、管理水资源、节约用水等方面成绩显著的单位和个人，", "各级人民政府", none, "给予表彰和奖励", false⟩
theorem rule_684860845023_6 (e : Evidence) :
    review check_684860845023_6 e = seen check_684860845023_6 ↔
    e.scope check_684860845023_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_684860845023_6.principal = .yes ∧ e.competent check_684860845023_6.principal check_684860845023_6.act = .yes ∧
    partnerStatus check_684860845023_6 e = .yes ∧ e.recorded check_684860845023_6.act = .yes :=
  seen_iff check_684860845023_6 e
example : tests check_684860845023_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
