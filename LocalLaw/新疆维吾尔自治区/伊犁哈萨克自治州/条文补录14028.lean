import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第十八条（节选）　鼓励和扶持经营主体因地制宜挖掘伊犁马历史文化，创建马文化旅游主题景区，发展马文化旅游主题营地，培育野骑探秘、休闲骑乘、艺术摄影、研学游学、马事体验、文化演艺、民风民俗、体育健身、餐饮美食等新业态。
两项措施逐项核对
-/
def check_9a4910c22a0c_18 : Rule :=
  ⟨"", ["鼓励", "扶持"], "经营主体因地制宜挖掘伊犁马历史文化，创建马文化旅游主题景区，发展马文化旅游主题营地，培育野骑探秘、休闲骑乘、艺术摄影、研学游学、马事体验、文化演艺、民风民俗、体育健身、餐饮美食等新业态"⟩
theorem rule_9a4910c22a0c_18 (e : Evidence) (f : String → Fact) :
    ((review check_9a4910c22a0c_18 e).1 = .recorded ↔
      check_9a4910c22a0c_18.verbs ≠ [] ∧ e.scope check_9a4910c22a0c_18.context = .yes ∧
      e.sameSubject check_9a4910c22a0c_18.subject = .yes ∧
      ∀ v ∈ check_9a4910c22a0c_18.verbs, e.measure v check_9a4910c22a0c_18.subject = .yes) ∧
    review check_9a4910c22a0c_18 {e with outcome := f} = ((review check_9a4910c22a0c_18 e).1, f check_9a4910c22a0c_18.subject) :=
  ⟨recorded_iff check_9a4910c22a0c_18 e, outcome_independent check_9a4910c22a0c_18 e f⟩
example : tests check_9a4910c22a0c_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十四条（节选）　鼓励旅游企业和旅游经营者依托网络平台发展旅游电子商务，为旅游者提供信息查询、预订、支付和评价等在线服务。
工作措施与目标分列核对
-/
def check_9fa4ed44f19b_24 : Rule :=
  ⟨"", ["鼓励"], "旅游企业和旅游经营者依托网络平台发展旅游电子商务，为旅游者提供信息查询、预订、支付和评价等在线服务"⟩
theorem rule_9fa4ed44f19b_24 (e : Evidence) (f : String → Fact) :
    ((review check_9fa4ed44f19b_24 e).1 = .recorded ↔
      check_9fa4ed44f19b_24.verbs ≠ [] ∧ e.scope check_9fa4ed44f19b_24.context = .yes ∧
      e.sameSubject check_9fa4ed44f19b_24.subject = .yes ∧
      ∀ v ∈ check_9fa4ed44f19b_24.verbs, e.measure v check_9fa4ed44f19b_24.subject = .yes) ∧
    review check_9fa4ed44f19b_24 {e with outcome := f} = ((review check_9fa4ed44f19b_24 e).1, f check_9fa4ed44f19b_24.subject) :=
  ⟨recorded_iff check_9fa4ed44f19b_24 e, outcome_independent check_9fa4ed44f19b_24 e f⟩
example : tests check_9fa4ed44f19b_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第四十七条（节选）　鼓励和支持建立旅游志愿者服务队伍，参与旅游资源宣传、环境保护、引导讲解、秩序维护及其他社会公益活动。
两项措施逐项核对
-/
def check_9fa4ed44f19b_47 : Rule :=
  ⟨"", ["鼓励", "支持"], "建立旅游志愿者服务队伍，参与旅游资源宣传、环境保护、引导讲解、秩序维护及其他社会公益活动"⟩
theorem rule_9fa4ed44f19b_47 (e : Evidence) (f : String → Fact) :
    ((review check_9fa4ed44f19b_47 e).1 = .recorded ↔
      check_9fa4ed44f19b_47.verbs ≠ [] ∧ e.scope check_9fa4ed44f19b_47.context = .yes ∧
      e.sameSubject check_9fa4ed44f19b_47.subject = .yes ∧
      ∀ v ∈ check_9fa4ed44f19b_47.verbs, e.measure v check_9fa4ed44f19b_47.subject = .yes) ∧
    review check_9fa4ed44f19b_47 {e with outcome := f} = ((review check_9fa4ed44f19b_47 e).1, f check_9fa4ed44f19b_47.subject) :=
  ⟨recorded_iff check_9fa4ed44f19b_47 e, outcome_independent check_9fa4ed44f19b_47 e f⟩
example : tests check_9fa4ed44f19b_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第七条（节选）　支持和引导民宿行业协会发挥行业自律和专业服务功能，制定服务规范，参与民宿等级评定，为会员提供信息咨询、产品推广、培训交流、争议调解等服务，维护民宿经营者和消费者的合法权益。
两项措施逐项核对
-/
def check_524ed0691548_7 : Rule :=
  ⟨"", ["支持", "引导"], "民宿行业协会发挥行业自律和专业服务功能，制定服务规范，参与民宿等级评定，为会员提供信息咨询、产品推广、培训交流、争议调解等服务，维护民宿经营者和消费者的合法权益"⟩
theorem rule_524ed0691548_7 (e : Evidence) (f : String → Fact) :
    ((review check_524ed0691548_7 e).1 = .recorded ↔
      check_524ed0691548_7.verbs ≠ [] ∧ e.scope check_524ed0691548_7.context = .yes ∧
      e.sameSubject check_524ed0691548_7.subject = .yes ∧
      ∀ v ∈ check_524ed0691548_7.verbs, e.measure v check_524ed0691548_7.subject = .yes) ∧
    review check_524ed0691548_7 {e with outcome := f} = ((review check_524ed0691548_7 e).1, f check_524ed0691548_7.subject) :=
  ⟨recorded_iff check_524ed0691548_7 e, outcome_independent check_524ed0691548_7 e f⟩
example : tests check_524ed0691548_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十七条（节选）　县级以上人民政府统筹乡村振兴、交通运输、水利电力、农村电商、文化和旅游等相关资金，发挥财政资金杠杆作用，引导社会资本有序进入民宿领域。
工作措施与目标分列核对
-/
def check_524ed0691548_17 : Rule :=
  ⟨"县级以上人民政府", ["统筹"], "乡村振兴、交通运输、水利电力、农村电商、文化和旅游等相关资金，发挥财政资金杠杆作用，引导社会资本有序进入民宿领域"⟩
theorem rule_524ed0691548_17 (e : Evidence) (f : String → Fact) :
    ((review check_524ed0691548_17 e).1 = .recorded ↔
      check_524ed0691548_17.verbs ≠ [] ∧ e.scope check_524ed0691548_17.context = .yes ∧
      e.sameSubject check_524ed0691548_17.subject = .yes ∧
      ∀ v ∈ check_524ed0691548_17.verbs, e.measure v check_524ed0691548_17.subject = .yes) ∧
    review check_524ed0691548_17 {e with outcome := f} = ((review check_524ed0691548_17 e).1, f check_524ed0691548_17.subject) :=
  ⟨recorded_iff check_524ed0691548_17 e, outcome_independent check_524ed0691548_17 e f⟩
example : tests check_524ed0691548_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第二十二条（节选）　支持农村集体经济组织通过回购、租赁、置换、退出等模式，依法盘活农村闲置建设用地、房屋和其他相关设施，用于发展民宿。
工作措施与目标分列核对
-/
def check_524ed0691548_22 : Rule :=
  ⟨"", ["支持"], "农村集体经济组织通过回购、租赁、置换、退出等模式，依法盘活农村闲置建设用地、房屋和其他相关设施，用于发展民宿"⟩
theorem rule_524ed0691548_22 (e : Evidence) (f : String → Fact) :
    ((review check_524ed0691548_22 e).1 = .recorded ↔
      check_524ed0691548_22.verbs ≠ [] ∧ e.scope check_524ed0691548_22.context = .yes ∧
      e.sameSubject check_524ed0691548_22.subject = .yes ∧
      ∀ v ∈ check_524ed0691548_22.verbs, e.measure v check_524ed0691548_22.subject = .yes) ∧
    review check_524ed0691548_22 {e with outcome := f} = ((review check_524ed0691548_22 e).1, f check_524ed0691548_22.subject) :=
  ⟨recorded_iff check_524ed0691548_22 e, outcome_independent check_524ed0691548_22 e f⟩
example : tests check_524ed0691548_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第二十一条（节选）　鼓励合理利用渔业资源，发展休闲垂钓、观光旅游等休闲渔业。
工作措施与目标分列核对
-/
def check_44a28eeead2a_21 : Rule :=
  ⟨"", ["鼓励"], "合理利用渔业资源，发展休闲垂钓、观光旅游等休闲渔业"⟩
theorem rule_44a28eeead2a_21 (e : Evidence) (f : String → Fact) :
    ((review check_44a28eeead2a_21 e).1 = .recorded ↔
      check_44a28eeead2a_21.verbs ≠ [] ∧ e.scope check_44a28eeead2a_21.context = .yes ∧
      e.sameSubject check_44a28eeead2a_21.subject = .yes ∧
      ∀ v ∈ check_44a28eeead2a_21.verbs, e.measure v check_44a28eeead2a_21.subject = .yes) ∧
    review check_44a28eeead2a_21 {e with outcome := f} = ((review check_44a28eeead2a_21 e).1, f check_44a28eeead2a_21.subject) :=
  ⟨recorded_iff check_44a28eeead2a_21 e, outcome_independent check_44a28eeead2a_21 e f⟩
example : tests check_44a28eeead2a_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第二十条（节选）　鼓励林地、草地使用权人、承包经营权人依法将符合旅游规划的林地、草地，通过入股或者流转等方式参与旅游合作社、龙头企业乡村旅游经营。
工作措施与目标分列核对
-/
def check_11aac358acc0_20 : Rule :=
  ⟨"", ["鼓励"], "林地、草地使用权人、承包经营权人依法将符合旅游规划的林地、草地，通过入股或者流转等方式参与旅游合作社、龙头企业乡村旅游经营"⟩
theorem rule_11aac358acc0_20 (e : Evidence) (f : String → Fact) :
    ((review check_11aac358acc0_20 e).1 = .recorded ↔
      check_11aac358acc0_20.verbs ≠ [] ∧ e.scope check_11aac358acc0_20.context = .yes ∧
      e.sameSubject check_11aac358acc0_20.subject = .yes ∧
      ∀ v ∈ check_11aac358acc0_20.verbs, e.measure v check_11aac358acc0_20.subject = .yes) ∧
    review check_11aac358acc0_20 {e with outcome := f} = ((review check_11aac358acc0_20 e).1, f check_11aac358acc0_20.subject) :=
  ⟨recorded_iff check_11aac358acc0_20 e, outcome_independent check_11aac358acc0_20 e f⟩
example : tests check_11aac358acc0_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第七条（节选）　鼓励公民、法人和其他组织参与河谷生态环境保护的科学研究和开发，对做出突出贡献的单位和个人依法给予表彰和奖励。
工作措施与目标分列核对
-/
def check_b9019dab9155_7 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织参与河谷生态环境保护的科学研究和开发，对做出突出贡献的单位和个人依法给予表彰和奖励"⟩
theorem rule_b9019dab9155_7 (e : Evidence) (f : String → Fact) :
    ((review check_b9019dab9155_7 e).1 = .recorded ↔
      check_b9019dab9155_7.verbs ≠ [] ∧ e.scope check_b9019dab9155_7.context = .yes ∧
      e.sameSubject check_b9019dab9155_7.subject = .yes ∧
      ∀ v ∈ check_b9019dab9155_7.verbs, e.measure v check_b9019dab9155_7.subject = .yes) ∧
    review check_b9019dab9155_7 {e with outcome := f} = ((review check_b9019dab9155_7 e).1, f check_b9019dab9155_7.subject) :=
  ⟨recorded_iff check_b9019dab9155_7 e, outcome_independent check_b9019dab9155_7 e f⟩
example : tests check_b9019dab9155_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第八条（节选）　鼓励、支持社会组织和个人依法进行人工草地建设、天然草原改良、饲草饲料基地建设、草原围栏、饲草饲料储备等生活生产设施建设等活动。
两项措施逐项核对
-/
def check_29e59cab8284_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会组织和个人依法进行人工草地建设、天然草原改良、饲草饲料基地建设、草原围栏、饲草饲料储备等生活生产设施建设等活动"⟩
theorem rule_29e59cab8284_8 (e : Evidence) (f : String → Fact) :
    ((review check_29e59cab8284_8 e).1 = .recorded ↔
      check_29e59cab8284_8.verbs ≠ [] ∧ e.scope check_29e59cab8284_8.context = .yes ∧
      e.sameSubject check_29e59cab8284_8.subject = .yes ∧
      ∀ v ∈ check_29e59cab8284_8.verbs, e.measure v check_29e59cab8284_8.subject = .yes) ∧
    review check_29e59cab8284_8 {e with outcome := f} = ((review check_29e59cab8284_8 e).1, f check_29e59cab8284_8.subject) :=
  ⟨recorded_iff check_29e59cab8284_8 e, outcome_independent check_29e59cab8284_8 e f⟩
example : tests check_29e59cab8284_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
