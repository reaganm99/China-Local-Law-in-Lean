import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第五条（节选）　专门委员会实行民主集中制原则，充分发扬民主，依法集体行使职权。
工作措施与目标分列核对
-/
def check_67e45eb19923_5 : Rule :=
  ⟨"专门委员会", ["实行"], "民主集中制原则，充分发扬民主，依法集体行使职权"⟩
theorem rule_67e45eb19923_5 (e : Evidence) (f : String → Fact) :
    ((review check_67e45eb19923_5 e).1 = .recorded ↔
      check_67e45eb19923_5.verbs ≠ [] ∧ e.scope check_67e45eb19923_5.context = .yes ∧
      e.sameSubject check_67e45eb19923_5.subject = .yes ∧
      ∀ v ∈ check_67e45eb19923_5.verbs, e.measure v check_67e45eb19923_5.subject = .yes) ∧
    review check_67e45eb19923_5 {e with outcome := f} = ((review check_67e45eb19923_5 e).1, f check_67e45eb19923_5.subject) :=
  ⟨recorded_iff check_67e45eb19923_5 e, outcome_independent check_67e45eb19923_5 e f⟩
example : tests check_67e45eb19923_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第六条（节选）　市人大常委会加强备案审查信息化建设，建立健全覆盖全市、互联互通、操作便捷的备案审查信息平台，完善在线提出审查建议、电子备案、在线审查等平台功能，拓展信息平台的数据收集和立法服务功能，逐步实现备案审查工作数字化、智能化。
工作措施与目标分列核对
-/
def check_5b5b877011dc_6 : Rule :=
  ⟨"市人大常委会", ["加强"], "备案审查信息化建设，建立健全覆盖全市、互联互通、操作便捷的备案审查信息平台，完善在线提出审查建议、电子备案、在线审查等平台功能，拓展信息平台的数据收集和立法服务功能，逐步实现备案审查工作数字化、智能化"⟩
theorem rule_5b5b877011dc_6 (e : Evidence) (f : String → Fact) :
    ((review check_5b5b877011dc_6 e).1 = .recorded ↔
      check_5b5b877011dc_6.verbs ≠ [] ∧ e.scope check_5b5b877011dc_6.context = .yes ∧
      e.sameSubject check_5b5b877011dc_6.subject = .yes ∧
      ∀ v ∈ check_5b5b877011dc_6.verbs, e.measure v check_5b5b877011dc_6.subject = .yes) ∧
    review check_5b5b877011dc_6 {e with outcome := f} = ((review check_5b5b877011dc_6 e).1, f check_5b5b877011dc_6.subject) :=
  ⟨recorded_iff check_5b5b877011dc_6 e, outcome_independent check_5b5b877011dc_6 e f⟩
example : tests check_5b5b877011dc_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四条（节选）　市人民代表大会实行民主集中制的原则。
工作措施与目标分列核对
-/
def check_7de648ef3620_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制的原则"⟩
theorem rule_7de648ef3620_4 (e : Evidence) (f : String → Fact) :
    ((review check_7de648ef3620_4 e).1 = .recorded ↔
      check_7de648ef3620_4.verbs ≠ [] ∧ e.scope check_7de648ef3620_4.context = .yes ∧
      e.sameSubject check_7de648ef3620_4.subject = .yes ∧
      ∀ v ∈ check_7de648ef3620_4.verbs, e.measure v check_7de648ef3620_4.subject = .yes) ∧
    review check_7de648ef3620_4 {e with outcome := f} = ((review check_7de648ef3620_4 e).1, f check_7de648ef3620_4.subject) :=
  ⟨recorded_iff check_7de648ef3620_4 e, outcome_independent check_7de648ef3620_4 e f⟩
example : tests check_7de648ef3620_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十一条（节选）　鼓励各类企业在本市设立总部机构、研发中心，鼓励与上海国际经济、金融、贸易、航运和科创中心建设密切相关的国际组织落户本市，支持创设与本市重点发展的战略性新兴产业相关的国际组织。
工作措施与目标分列核对
-/
def check_9f983cac7d49_11 : Rule :=
  ⟨"", ["鼓励"], "各类企业在本市设立总部机构、研发中心，鼓励与上海国际经济、金融、贸易、航运和科创中心建设密切相关的国际组织落户本市，支持创设与本市重点发展的战略性新兴产业相关的国际组织"⟩
theorem rule_9f983cac7d49_11 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_11 e).1 = .recorded ↔
      check_9f983cac7d49_11.verbs ≠ [] ∧ e.scope check_9f983cac7d49_11.context = .yes ∧
      e.sameSubject check_9f983cac7d49_11.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_11.verbs, e.measure v check_9f983cac7d49_11.subject = .yes) ∧
    review check_9f983cac7d49_11 {e with outcome := f} = ((review check_9f983cac7d49_11 e).1, f check_9f983cac7d49_11.subject) :=
  ⟨recorded_iff check_9f983cac7d49_11 e, outcome_independent check_9f983cac7d49_11 e f⟩
example : tests check_9f983cac7d49_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十七条（节选）　本市建立惠企政策全流程服务工作机制，优化惠企政策制定、发布、受理、审核、兑现等全流程服务，建立惠企政策统一查询、申请、兑现门户，加强惠企政策解读释义，推进惠企政策主动精准推送和相关服务事项一站式办理。
工作措施与目标分列核对
-/
def check_9f983cac7d49_27 : Rule :=
  ⟨"本市", ["建立"], "惠企政策全流程服务工作机制，优化惠企政策制定、发布、受理、审核、兑现等全流程服务，建立惠企政策统一查询、申请、兑现门户，加强惠企政策解读释义，推进惠企政策主动精准推送和相关服务事项一站式办理"⟩
theorem rule_9f983cac7d49_27 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_27 e).1 = .recorded ↔
      check_9f983cac7d49_27.verbs ≠ [] ∧ e.scope check_9f983cac7d49_27.context = .yes ∧
      e.sameSubject check_9f983cac7d49_27.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_27.verbs, e.measure v check_9f983cac7d49_27.subject = .yes) ∧
    review check_9f983cac7d49_27 {e with outcome := f} = ((review check_9f983cac7d49_27 e).1, f check_9f983cac7d49_27.subject) :=
  ⟨recorded_iff check_9f983cac7d49_27 e, outcome_independent check_9f983cac7d49_27 e f⟩
example : tests check_9f983cac7d49_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三十七条（节选）　本市推行企业年报多报合一。
工作措施与目标分列核对
-/
def check_9f983cac7d49_37 : Rule :=
  ⟨"本市", ["推行"], "企业年报多报合一"⟩
theorem rule_9f983cac7d49_37 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_37 e).1 = .recorded ↔
      check_9f983cac7d49_37.verbs ≠ [] ∧ e.scope check_9f983cac7d49_37.context = .yes ∧
      e.sameSubject check_9f983cac7d49_37.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_37.verbs, e.measure v check_9f983cac7d49_37.subject = .yes) ∧
    review check_9f983cac7d49_37 {e with outcome := f} = ((review check_9f983cac7d49_37 e).1, f check_9f983cac7d49_37.subject) :=
  ⟨recorded_iff check_9f983cac7d49_37 e, outcome_independent check_9f983cac7d49_37 e f⟩
example : tests check_9f983cac7d49_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第四十一条（节选）　本市推行住宅工程质量潜在缺陷保险制度。
工作措施与目标分列核对
-/
def check_9f983cac7d49_41 : Rule :=
  ⟨"本市", ["推行"], "住宅工程质量潜在缺陷保险制度"⟩
theorem rule_9f983cac7d49_41 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_41 e).1 = .recorded ↔
      check_9f983cac7d49_41.verbs ≠ [] ∧ e.scope check_9f983cac7d49_41.context = .yes ∧
      e.sameSubject check_9f983cac7d49_41.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_41.verbs, e.measure v check_9f983cac7d49_41.subject = .yes) ∧
    review check_9f983cac7d49_41 {e with outcome := f} = ((review check_9f983cac7d49_41 e).1, f check_9f983cac7d49_41.subject) :=
  ⟨recorded_iff check_9f983cac7d49_41 e, outcome_independent check_9f983cac7d49_41 e f⟩
example : tests check_9f983cac7d49_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十四条（节选）　本市建立由机关单位、专业院校、社会组织等共同参与的优化营商环境法治保障共同体，畅通政策和制度的设计、执行、反馈沟通渠道，重点疏通协调营商环境建设中存在的制度性瓶颈和体制机制问题，为各区、各部门提供依法推进营商环境建设的智力支持。
工作措施与目标分列核对
-/
def check_9f983cac7d49_94 : Rule :=
  ⟨"本市", ["建立"], "由机关单位、专业院校、社会组织等共同参与的优化营商环境法治保障共同体，畅通政策和制度的设计、执行、反馈沟通渠道，重点疏通协调营商环境建设中存在的制度性瓶颈和体制机制问题，为各区、各部门提供依法推进营商环境建设的智力支持"⟩
theorem rule_9f983cac7d49_94 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_94 e).1 = .recorded ↔
      check_9f983cac7d49_94.verbs ≠ [] ∧ e.scope check_9f983cac7d49_94.context = .yes ∧
      e.sameSubject check_9f983cac7d49_94.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_94.verbs, e.measure v check_9f983cac7d49_94.subject = .yes) ∧
    review check_9f983cac7d49_94 {e with outcome := f} = ((review check_9f983cac7d49_94 e).1, f check_9f983cac7d49_94.subject) :=
  ⟨recorded_iff check_9f983cac7d49_94 e, outcome_independent check_9f983cac7d49_94 e f⟩
example : tests check_9f983cac7d49_94 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第十一条（节选）　鼓励社会资本通过设立会展业投资基金等方式，为会展产业集聚和相关服务业发展提供资金支持。
工作措施与目标分列核对
-/
def check_56181f5cf451_11 : Rule :=
  ⟨"", ["鼓励"], "社会资本通过设立会展业投资基金等方式，为会展产业集聚和相关服务业发展提供资金支持"⟩
theorem rule_56181f5cf451_11 (e : Evidence) (f : String → Fact) :
    ((review check_56181f5cf451_11 e).1 = .recorded ↔
      check_56181f5cf451_11.verbs ≠ [] ∧ e.scope check_56181f5cf451_11.context = .yes ∧
      e.sameSubject check_56181f5cf451_11.subject = .yes ∧
      ∀ v ∈ check_56181f5cf451_11.verbs, e.measure v check_56181f5cf451_11.subject = .yes) ∧
    review check_56181f5cf451_11 {e with outcome := f} = ((review check_56181f5cf451_11 e).1, f check_56181f5cf451_11.subject) :=
  ⟨recorded_iff check_56181f5cf451_11 e, outcome_independent check_56181f5cf451_11 e f⟩
example : tests check_56181f5cf451_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第六条（节选）　本市建立健全以居民区党组织为领导核心，居民委员会或者村民委员会、业主委员会、物业服务企业、业主等共同参与的住宅小区治理架构，推动住宅物业管理创新。
工作措施与目标分列核对
-/
def check_8951bc663b8b_6 : Rule :=
  ⟨"本市", ["建立"], "健全以居民区党组织为领导核心，居民委员会或者村民委员会、业主委员会、物业服务企业、业主等共同参与的住宅小区治理架构，推动住宅物业管理创新"⟩
theorem rule_8951bc663b8b_6 (e : Evidence) (f : String → Fact) :
    ((review check_8951bc663b8b_6 e).1 = .recorded ↔
      check_8951bc663b8b_6.verbs ≠ [] ∧ e.scope check_8951bc663b8b_6.context = .yes ∧
      e.sameSubject check_8951bc663b8b_6.subject = .yes ∧
      ∀ v ∈ check_8951bc663b8b_6.verbs, e.measure v check_8951bc663b8b_6.subject = .yes) ∧
    review check_8951bc663b8b_6 {e with outcome := f} = ((review check_8951bc663b8b_6 e).1, f check_8951bc663b8b_6.subject) :=
  ⟨recorded_iff check_8951bc663b8b_6 e, outcome_independent check_8951bc663b8b_6 e f⟩
example : tests check_8951bc663b8b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第五条（节选）　市人民政府加强对本市住房租赁工作的领导，建立健全议事协调机制，研究、决定住房租赁工作的重大事项，统筹部署、协调和推进住房租赁相关工作。
工作措施与目标分列核对
-/
def check_c9246deba8e8_5 : Rule :=
  ⟨"市人民政府", ["加强"], "对本市住房租赁工作的领导，建立健全议事协调机制，研究、决定住房租赁工作的重大事项，统筹部署、协调和推进住房租赁相关工作"⟩
theorem rule_c9246deba8e8_5 (e : Evidence) (f : String → Fact) :
    ((review check_c9246deba8e8_5 e).1 = .recorded ↔
      check_c9246deba8e8_5.verbs ≠ [] ∧ e.scope check_c9246deba8e8_5.context = .yes ∧
      e.sameSubject check_c9246deba8e8_5.subject = .yes ∧
      ∀ v ∈ check_c9246deba8e8_5.verbs, e.measure v check_c9246deba8e8_5.subject = .yes) ∧
    review check_c9246deba8e8_5 {e with outcome := f} = ((review check_c9246deba8e8_5 e).1, f check_c9246deba8e8_5.subject) :=
  ⟨recorded_iff check_c9246deba8e8_5 e, outcome_independent check_c9246deba8e8_5 e f⟩
example : tests check_c9246deba8e8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第三十五条（节选）　本市加强保障性租赁住房管理，合理设置准入条件和退出机制、优化申请审核流程、完善配租使用规范，通过住房租赁平台实现准入、使用、退出的全流程管理。
工作措施与目标分列核对
-/
def check_c9246deba8e8_35 : Rule :=
  ⟨"本市", ["加强"], "保障性租赁住房管理，合理设置准入条件和退出机制、优化申请审核流程、完善配租使用规范，通过住房租赁平台实现准入、使用、退出的全流程管理"⟩
theorem rule_c9246deba8e8_35 (e : Evidence) (f : String → Fact) :
    ((review check_c9246deba8e8_35 e).1 = .recorded ↔
      check_c9246deba8e8_35.verbs ≠ [] ∧ e.scope check_c9246deba8e8_35.context = .yes ∧
      e.sameSubject check_c9246deba8e8_35.subject = .yes ∧
      ∀ v ∈ check_c9246deba8e8_35.verbs, e.measure v check_c9246deba8e8_35.subject = .yes) ∧
    review check_c9246deba8e8_35 {e with outcome := f} = ((review check_c9246deba8e8_35 e).1, f check_c9246deba8e8_35.subject) :=
  ⟨recorded_iff check_c9246deba8e8_35 e, outcome_independent check_c9246deba8e8_35 e f⟩
example : tests check_c9246deba8e8_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第五条（节选）　本市依法保障市民平等参与体育活动的权利，对未成年人、妇女、老年人、残疾人等参加体育活动的权利给予特别保障。
工作措施与目标分列核对
-/
def check_5ebc768aea75_5 : Rule :=
  ⟨"本市依法", ["保障"], "市民平等参与体育活动的权利，对未成年人、妇女、老年人、残疾人等参加体育活动的权利给予特别保障"⟩
theorem rule_5ebc768aea75_5 (e : Evidence) (f : String → Fact) :
    ((review check_5ebc768aea75_5 e).1 = .recorded ↔
      check_5ebc768aea75_5.verbs ≠ [] ∧ e.scope check_5ebc768aea75_5.context = .yes ∧
      e.sameSubject check_5ebc768aea75_5.subject = .yes ∧
      ∀ v ∈ check_5ebc768aea75_5.verbs, e.measure v check_5ebc768aea75_5.subject = .yes) ∧
    review check_5ebc768aea75_5 {e with outcome := f} = ((review check_5ebc768aea75_5 e).1, f check_5ebc768aea75_5.subject) :=
  ⟨recorded_iff check_5ebc768aea75_5 e, outcome_independent check_5ebc768aea75_5 e f⟩
example : tests check_5ebc768aea75_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第七条（节选）　本市培育发展体育文化，弘扬中华体育精神，传承和推广传统体育项目，支持体育文化品牌建设，形成引导和鼓励市民经常参加体育活动的良好氛围。
工作措施与目标分列核对
-/
def check_5ebc768aea75_7 : Rule :=
  ⟨"本市", ["培育"], "发展体育文化，弘扬中华体育精神，传承和推广传统体育项目，支持体育文化品牌建设，形成引导和鼓励市民经常参加体育活动的良好氛围"⟩
theorem rule_5ebc768aea75_7 (e : Evidence) (f : String → Fact) :
    ((review check_5ebc768aea75_7 e).1 = .recorded ↔
      check_5ebc768aea75_7.verbs ≠ [] ∧ e.scope check_5ebc768aea75_7.context = .yes ∧
      e.sameSubject check_5ebc768aea75_7.subject = .yes ∧
      ∀ v ∈ check_5ebc768aea75_7.verbs, e.measure v check_5ebc768aea75_7.subject = .yes) ∧
    review check_5ebc768aea75_7 {e with outcome := f} = ((review check_5ebc768aea75_7 e).1, f check_5ebc768aea75_7.subject) :=
  ⟨recorded_iff check_5ebc768aea75_7 e, outcome_independent check_5ebc768aea75_7 e f⟩
example : tests check_5ebc768aea75_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第十条（节选）　本市推动构建更高水平的全民健身公共服务体系，鼓励和支持市民参与健身活动，促进全民健身与全民健康深度融合。
工作措施与目标分列核对
-/
def check_5ebc768aea75_10 : Rule :=
  ⟨"本市", ["推动"], "构建更高水平的全民健身公共服务体系，鼓励和支持市民参与健身活动，促进全民健身与全民健康深度融合"⟩
theorem rule_5ebc768aea75_10 (e : Evidence) (f : String → Fact) :
    ((review check_5ebc768aea75_10 e).1 = .recorded ↔
      check_5ebc768aea75_10.verbs ≠ [] ∧ e.scope check_5ebc768aea75_10.context = .yes ∧
      e.sameSubject check_5ebc768aea75_10.subject = .yes ∧
      ∀ v ∈ check_5ebc768aea75_10.verbs, e.measure v check_5ebc768aea75_10.subject = .yes) ∧
    review check_5ebc768aea75_10 {e with outcome := f} = ((review check_5ebc768aea75_10 e).1, f check_5ebc768aea75_10.subject) :=
  ⟨recorded_iff check_5ebc768aea75_10 e, outcome_independent check_5ebc768aea75_10 e f⟩
example : tests check_5ebc768aea75_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三十条（节选）　本市发展水上和户外运动、都市极限运动、科技体育、虚拟体育等领域新兴体育赛事，创新赛事发展模式和体育服务业态，促进新兴体育赛事与社交娱乐、健身休闲等融合发展。
工作措施与目标分列核对
-/
def check_5ebc768aea75_30 : Rule :=
  ⟨"本市", ["发展"], "水上和户外运动、都市极限运动、科技体育、虚拟体育等领域新兴体育赛事，创新赛事发展模式和体育服务业态，促进新兴体育赛事与社交娱乐、健身休闲等融合发展"⟩
theorem rule_5ebc768aea75_30 (e : Evidence) (f : String → Fact) :
    ((review check_5ebc768aea75_30 e).1 = .recorded ↔
      check_5ebc768aea75_30.verbs ≠ [] ∧ e.scope check_5ebc768aea75_30.context = .yes ∧
      e.sameSubject check_5ebc768aea75_30.subject = .yes ∧
      ∀ v ∈ check_5ebc768aea75_30.verbs, e.measure v check_5ebc768aea75_30.subject = .yes) ∧
    review check_5ebc768aea75_30 {e with outcome := f} = ((review check_5ebc768aea75_30 e).1, f check_5ebc768aea75_30.subject) :=
  ⟨recorded_iff check_5ebc768aea75_30 e, outcome_independent check_5ebc768aea75_30 e f⟩
example : tests check_5ebc768aea75_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三十三条（节选）　本市依法保护体育赛事相关商标、专利、著作权等知识产权，以及体育赛事的名称、徽记、旗帜、吉祥物、举办权、赛事转播权和其他无形资产权利。
工作措施与目标分列核对
-/
def check_5ebc768aea75_33 : Rule :=
  ⟨"本市", ["依法保护"], "体育赛事相关商标、专利、著作权等知识产权，以及体育赛事的名称、徽记、旗帜、吉祥物、举办权、赛事转播权和其他无形资产权利"⟩
theorem rule_5ebc768aea75_33 (e : Evidence) (f : String → Fact) :
    ((review check_5ebc768aea75_33 e).1 = .recorded ↔
      check_5ebc768aea75_33.verbs ≠ [] ∧ e.scope check_5ebc768aea75_33.context = .yes ∧
      e.sameSubject check_5ebc768aea75_33.subject = .yes ∧
      ∀ v ∈ check_5ebc768aea75_33.verbs, e.measure v check_5ebc768aea75_33.subject = .yes) ∧
    review check_5ebc768aea75_33 {e with outcome := f} = ((review check_5ebc768aea75_33 e).1, f check_5ebc768aea75_33.subject) :=
  ⟨recorded_iff check_5ebc768aea75_33 e, outcome_independent check_5ebc768aea75_33 e f⟩
example : tests check_5ebc768aea75_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第七条（节选）　本市实行有利于供水事业科技进步的政策，鼓励供水和节约用水科学技术研究，推广先进技术，改善水质，提高水的重复利用率。
工作措施与目标分列核对
-/
def check_40a5d7374c2c_7 : Rule :=
  ⟨"本市", ["实行"], "有利于供水事业科技进步的政策，鼓励供水和节约用水科学技术研究，推广先进技术，改善水质，提高水的重复利用率"⟩
theorem rule_40a5d7374c2c_7 (e : Evidence) (f : String → Fact) :
    ((review check_40a5d7374c2c_7 e).1 = .recorded ↔
      check_40a5d7374c2c_7.verbs ≠ [] ∧ e.scope check_40a5d7374c2c_7.context = .yes ∧
      e.sameSubject check_40a5d7374c2c_7.subject = .yes ∧
      ∀ v ∈ check_40a5d7374c2c_7.verbs, e.measure v check_40a5d7374c2c_7.subject = .yes) ∧
    review check_40a5d7374c2c_7 {e with outcome := f} = ((review check_40a5d7374c2c_7 e).1, f check_40a5d7374c2c_7.subject) :=
  ⟨recorded_iff check_40a5d7374c2c_7 e, outcome_independent check_40a5d7374c2c_7 e f⟩
example : tests check_40a5d7374c2c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第三十二条（节选）　本市实施中小企业信息化应用推广工程，引导中小企业利用信息技术提高研发、管理、制造和服务水平，鼓励中小企业应用电子商务平台和公共信息平台开拓国内外市场。
工作措施与目标分列核对
-/
def check_475433db1909_32 : Rule :=
  ⟨"本市", ["实施"], "中小企业信息化应用推广工程，引导中小企业利用信息技术提高研发、管理、制造和服务水平，鼓励中小企业应用电子商务平台和公共信息平台开拓国内外市场"⟩
theorem rule_475433db1909_32 (e : Evidence) (f : String → Fact) :
    ((review check_475433db1909_32 e).1 = .recorded ↔
      check_475433db1909_32.verbs ≠ [] ∧ e.scope check_475433db1909_32.context = .yes ∧
      e.sameSubject check_475433db1909_32.subject = .yes ∧
      ∀ v ∈ check_475433db1909_32.verbs, e.measure v check_475433db1909_32.subject = .yes) ∧
    review check_475433db1909_32 {e with outcome := f} = ((review check_475433db1909_32 e).1, f check_475433db1909_32.subject) :=
  ⟨recorded_iff check_475433db1909_32 e, outcome_independent check_475433db1909_32 e f⟩
example : tests check_475433db1909_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第十九条（节选）　本市统筹农业科技创新和科技安全，预防和化解农业科技安全风险，加强农业科技研究、开发与应用活动的安全管理。
工作措施与目标分列核对
-/
def check_1c694a87be53_19 : Rule :=
  ⟨"本市", ["统筹"], "农业科技创新和科技安全，预防和化解农业科技安全风险，加强农业科技研究、开发与应用活动的安全管理"⟩
theorem rule_1c694a87be53_19 (e : Evidence) (f : String → Fact) :
    ((review check_1c694a87be53_19 e).1 = .recorded ↔
      check_1c694a87be53_19.verbs ≠ [] ∧ e.scope check_1c694a87be53_19.context = .yes ∧
      e.sameSubject check_1c694a87be53_19.subject = .yes ∧
      ∀ v ∈ check_1c694a87be53_19.verbs, e.measure v check_1c694a87be53_19.subject = .yes) ∧
    review check_1c694a87be53_19 {e with outcome := f} = ((review check_1c694a87be53_19 e).1, f check_1c694a87be53_19.subject) :=
  ⟨recorded_iff check_1c694a87be53_19 e, outcome_independent check_1c694a87be53_19 e f⟩
example : tests check_1c694a87be53_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第二十条（节选）　本市支持开展农业科技创新国际合作交流，推动农业科技成果跨境转移转化，支持高等学校、科研机构、农业生产经营组织等参与和发起国际农业科技组织。
工作措施与目标分列核对
-/
def check_1c694a87be53_20 : Rule :=
  ⟨"本市", ["支持"], "开展农业科技创新国际合作交流，推动农业科技成果跨境转移转化，支持高等学校、科研机构、农业生产经营组织等参与和发起国际农业科技组织"⟩
theorem rule_1c694a87be53_20 (e : Evidence) (f : String → Fact) :
    ((review check_1c694a87be53_20 e).1 = .recorded ↔
      check_1c694a87be53_20.verbs ≠ [] ∧ e.scope check_1c694a87be53_20.context = .yes ∧
      e.sameSubject check_1c694a87be53_20.subject = .yes ∧
      ∀ v ∈ check_1c694a87be53_20.verbs, e.measure v check_1c694a87be53_20.subject = .yes) ∧
    review check_1c694a87be53_20 {e with outcome := f} = ((review check_1c694a87be53_20 e).1, f check_1c694a87be53_20.subject) :=
  ⟨recorded_iff check_1c694a87be53_20 e, outcome_independent check_1c694a87be53_20 e f⟩
example : tests check_1c694a87be53_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十四条（节选）　本市推动长三角区域省市共同建立大型科学仪器设施共享协同机制，在购置建设评议、服务规则制定、服务信息互通、开放共享评价等方面加强协作，促进区域内大型科学仪器设施开放共享，实现科技优势互补和资源高效利用，为长三角区域科技创新共同体建设提供保障。
工作措施与目标分列核对
-/
def check_3530722c2e52_24 : Rule :=
  ⟨"本市", ["推动"], "长三角区域省市共同建立大型科学仪器设施共享协同机制，在购置建设评议、服务规则制定、服务信息互通、开放共享评价等方面加强协作，促进区域内大型科学仪器设施开放共享，实现科技优势互补和资源高效利用，为长三角区域科技创新共同体建设提供保障"⟩
theorem rule_3530722c2e52_24 (e : Evidence) (f : String → Fact) :
    ((review check_3530722c2e52_24 e).1 = .recorded ↔
      check_3530722c2e52_24.verbs ≠ [] ∧ e.scope check_3530722c2e52_24.context = .yes ∧
      e.sameSubject check_3530722c2e52_24.subject = .yes ∧
      ∀ v ∈ check_3530722c2e52_24.verbs, e.measure v check_3530722c2e52_24.subject = .yes) ∧
    review check_3530722c2e52_24 {e with outcome := f} = ((review check_3530722c2e52_24 e).1, f check_3530722c2e52_24.subject) :=
  ⟨recorded_iff check_3530722c2e52_24 e, outcome_independent check_3530722c2e52_24 e f⟩
example : tests check_3530722c2e52_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十七条（节选）　本市推动建立长三角区域科技创新券通用机制，发挥科技创新券在长三角区域内大型科学仪器设施共享中的促进、引导作用。
工作措施与目标分列核对
-/
def check_3530722c2e52_27 : Rule :=
  ⟨"本市", ["推动"], "建立长三角区域科技创新券通用机制，发挥科技创新券在长三角区域内大型科学仪器设施共享中的促进、引导作用"⟩
theorem rule_3530722c2e52_27 (e : Evidence) (f : String → Fact) :
    ((review check_3530722c2e52_27 e).1 = .recorded ↔
      check_3530722c2e52_27.verbs ≠ [] ∧ e.scope check_3530722c2e52_27.context = .yes ∧
      e.sameSubject check_3530722c2e52_27.subject = .yes ∧
      ∀ v ∈ check_3530722c2e52_27.verbs, e.measure v check_3530722c2e52_27.subject = .yes) ∧
    review check_3530722c2e52_27 {e with outcome := f} = ((review check_3530722c2e52_27 e).1, f check_3530722c2e52_27.subject) :=
  ⟨recorded_iff check_3530722c2e52_27 e, outcome_independent check_3530722c2e52_27 e f⟩
example : tests check_3530722c2e52_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十四条（节选）　本市支持实施科技成果转化的企业利用多层次资本市场直接融资，支持企业利用公司债等债务融资工具，开展科技成果转化项目融资。
工作措施与目标分列核对
-/
def check_b064a02fb8d5_14 : Rule :=
  ⟨"本市", ["支持"], "实施科技成果转化的企业利用多层次资本市场直接融资，支持企业利用公司债等债务融资工具，开展科技成果转化项目融资"⟩
theorem rule_b064a02fb8d5_14 (e : Evidence) (f : String → Fact) :
    ((review check_b064a02fb8d5_14 e).1 = .recorded ↔
      check_b064a02fb8d5_14.verbs ≠ [] ∧ e.scope check_b064a02fb8d5_14.context = .yes ∧
      e.sameSubject check_b064a02fb8d5_14.subject = .yes ∧
      ∀ v ∈ check_b064a02fb8d5_14.verbs, e.measure v check_b064a02fb8d5_14.subject = .yes) ∧
    review check_b064a02fb8d5_14 {e with outcome := f} = ((review check_b064a02fb8d5_14 e).1, f check_b064a02fb8d5_14.subject) :=
  ⟨recorded_iff check_b064a02fb8d5_14 e, outcome_independent check_b064a02fb8d5_14 e f⟩
example : tests check_b064a02fb8d5_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十一条（节选）　本市加大商务区与长三角其他区域的协同联动力度，推动长三角产业联动、企业互动、资源流动，努力成为长三角畅通国内循环、促进国内国际双循环的枢纽节点。
工作措施与目标分列核对
-/
def check_303415c401bf_11 : Rule :=
  ⟨"本市", ["加大"], "商务区与长三角其他区域的协同联动力度，推动长三角产业联动、企业互动、资源流动，努力成为长三角畅通国内循环、促进国内国际双循环的枢纽节点"⟩
theorem rule_303415c401bf_11 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_11 e).1 = .recorded ↔
      check_303415c401bf_11.verbs ≠ [] ∧ e.scope check_303415c401bf_11.context = .yes ∧
      e.sameSubject check_303415c401bf_11.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_11.verbs, e.measure v check_303415c401bf_11.subject = .yes) ∧
    review check_303415c401bf_11 {e with outcome := f} = ((review check_303415c401bf_11 e).1, f check_303415c401bf_11.subject) :=
  ⟨recorded_iff check_303415c401bf_11 e, outcome_independent check_303415c401bf_11 e f⟩
example : tests check_303415c401bf_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十条（节选）　本市发挥商务区在集聚总部经济、会展经济、创新经济和现代服务业等方面的作用，推动会展、商旅、金融、信息咨询等领域商务服务的国际化、专业化、品牌化发展。
工作措施与目标分列核对
-/
def check_303415c401bf_20 : Rule :=
  ⟨"本市", ["发挥"], "商务区在集聚总部经济、会展经济、创新经济和现代服务业等方面的作用，推动会展、商旅、金融、信息咨询等领域商务服务的国际化、专业化、品牌化发展"⟩
theorem rule_303415c401bf_20 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_20 e).1 = .recorded ↔
      check_303415c401bf_20.verbs ≠ [] ∧ e.scope check_303415c401bf_20.context = .yes ∧
      e.sameSubject check_303415c401bf_20.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_20.verbs, e.measure v check_303415c401bf_20.subject = .yes) ∧
    review check_303415c401bf_20 {e with outcome := f} = ((review check_303415c401bf_20 e).1, f check_303415c401bf_20.subject) :=
  ⟨recorded_iff check_303415c401bf_20 e, outcome_independent check_303415c401bf_20 e f⟩
example : tests check_303415c401bf_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十四条（节选）　本市推动在商务区建设国家级进口贸易促进创新示范区，推进贸易政策创新、服务创新、模式创新，优化功能布局，健全完善多层次保障体系，实现进口贸易要素交互融通。
工作措施与目标分列核对
-/
def check_303415c401bf_34 : Rule :=
  ⟨"本市", ["推动"], "在商务区建设国家级进口贸易促进创新示范区，推进贸易政策创新、服务创新、模式创新，优化功能布局，健全完善多层次保障体系，实现进口贸易要素交互融通"⟩
theorem rule_303415c401bf_34 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_34 e).1 = .recorded ↔
      check_303415c401bf_34.verbs ≠ [] ∧ e.scope check_303415c401bf_34.context = .yes ∧
      e.sameSubject check_303415c401bf_34.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_34.verbs, e.measure v check_303415c401bf_34.subject = .yes) ∧
    review check_303415c401bf_34 {e with outcome := f} = ((review check_303415c401bf_34 e).1, f check_303415c401bf_34.subject) :=
  ⟨recorded_iff check_303415c401bf_34 e, outcome_independent check_303415c401bf_34 e f⟩
example : tests check_303415c401bf_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第四十一条（节选）　本市深化商务区综合交通规划研究，支持商务区内区与区对接道路建设，完善商务区内道路交通体系，打造衔接轨交、扩大覆盖、联系周边的骨干公交，优化商务区与周边区域的公共交通布局。
工作措施与目标分列核对
-/
def check_303415c401bf_41 : Rule :=
  ⟨"本市", ["深化"], "商务区综合交通规划研究，支持商务区内区与区对接道路建设，完善商务区内道路交通体系，打造衔接轨交、扩大覆盖、联系周边的骨干公交，优化商务区与周边区域的公共交通布局"⟩
theorem rule_303415c401bf_41 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_41 e).1 = .recorded ↔
      check_303415c401bf_41.verbs ≠ [] ∧ e.scope check_303415c401bf_41.context = .yes ∧
      e.sameSubject check_303415c401bf_41.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_41.verbs, e.measure v check_303415c401bf_41.subject = .yes) ∧
    review check_303415c401bf_41 {e with outcome := f} = ((review check_303415c401bf_41 e).1, f check_303415c401bf_41.subject) :=
  ⟨recorded_iff check_303415c401bf_41 e, outcome_independent check_303415c401bf_41 e f⟩
example : tests check_303415c401bf_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第四十五条（节选）　本市积极推进虹桥综合交通枢纽的智能交通建设，实现全出行方式、全应用场景、全管理过程的数字化转型升级，构筑数智交通生态体系。
工作措施与目标分列核对
-/
def check_303415c401bf_45 : Rule :=
  ⟨"本市积极", ["推进"], "虹桥综合交通枢纽的智能交通建设，实现全出行方式、全应用场景、全管理过程的数字化转型升级，构筑数智交通生态体系"⟩
theorem rule_303415c401bf_45 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_45 e).1 = .recorded ↔
      check_303415c401bf_45.verbs ≠ [] ∧ e.scope check_303415c401bf_45.context = .yes ∧
      e.sameSubject check_303415c401bf_45.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_45.verbs, e.measure v check_303415c401bf_45.subject = .yes) ∧
    review check_303415c401bf_45 {e with outcome := f} = ((review check_303415c401bf_45 e).1, f check_303415c401bf_45.subject) :=
  ⟨recorded_iff check_303415c401bf_45 e, outcome_independent check_303415c401bf_45 e f⟩
example : tests check_303415c401bf_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第六条（节选）　本市推进中国邮轮旅游发展示范区建设，建立健全促进邮轮旅游发展的管理模式和制度体系，激发市场活力，打造具有国际影响力的邮轮旅游目的地。
工作措施与目标分列核对
-/
def check_233745c2c5d5_6 : Rule :=
  ⟨"本市", ["推进"], "中国邮轮旅游发展示范区建设，建立健全促进邮轮旅游发展的管理模式和制度体系，激发市场活力，打造具有国际影响力的邮轮旅游目的地"⟩
theorem rule_233745c2c5d5_6 (e : Evidence) (f : String → Fact) :
    ((review check_233745c2c5d5_6 e).1 = .recorded ↔
      check_233745c2c5d5_6.verbs ≠ [] ∧ e.scope check_233745c2c5d5_6.context = .yes ∧
      e.sameSubject check_233745c2c5d5_6.subject = .yes ∧
      ∀ v ∈ check_233745c2c5d5_6.verbs, e.measure v check_233745c2c5d5_6.subject = .yes) ∧
    review check_233745c2c5d5_6 {e with outcome := f} = ((review check_233745c2c5d5_6 e).1, f check_233745c2c5d5_6.subject) :=
  ⟨recorded_iff check_233745c2c5d5_6 e, outcome_independent check_233745c2c5d5_6 e f⟩
example : tests check_233745c2c5d5_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二十五条（节选）　本市加强邮轮经济领域国际交流合作，鼓励与相关企业、国际组织等在航线开发布局、邮轮旅游产品推介、人才培养等领域开展合作，支持举办各类交流活动。
工作措施与目标分列核对
-/
def check_233745c2c5d5_25 : Rule :=
  ⟨"本市", ["加强"], "邮轮经济领域国际交流合作，鼓励与相关企业、国际组织等在航线开发布局、邮轮旅游产品推介、人才培养等领域开展合作，支持举办各类交流活动"⟩
theorem rule_233745c2c5d5_25 (e : Evidence) (f : String → Fact) :
    ((review check_233745c2c5d5_25 e).1 = .recorded ↔
      check_233745c2c5d5_25.verbs ≠ [] ∧ e.scope check_233745c2c5d5_25.context = .yes ∧
      e.sameSubject check_233745c2c5d5_25.subject = .yes ∧
      ∀ v ∈ check_233745c2c5d5_25.verbs, e.measure v check_233745c2c5d5_25.subject = .yes) ∧
    review check_233745c2c5d5_25 {e with outcome := f} = ((review check_233745c2c5d5_25 e).1, f check_233745c2c5d5_25.subject) :=
  ⟨recorded_iff check_233745c2c5d5_25 e, outcome_independent check_233745c2c5d5_25 e f⟩
example : tests check_233745c2c5d5_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十二条（节选）　本市优先保障示范区建设项目用地指标，统筹安排水乡客厅等重点区域内项目和区域规划的轨道交通、高速公路、国道、航道、通用机场以及水利、供排水等重大基础设施项目用地指标。
工作措施与目标分列核对
-/
def check_5179785fa92b_22 : Rule :=
  ⟨"本市优先", ["保障"], "示范区建设项目用地指标，统筹安排水乡客厅等重点区域内项目和区域规划的轨道交通、高速公路、国道、航道、通用机场以及水利、供排水等重大基础设施项目用地指标"⟩
theorem rule_5179785fa92b_22 (e : Evidence) (f : String → Fact) :
    ((review check_5179785fa92b_22 e).1 = .recorded ↔
      check_5179785fa92b_22.verbs ≠ [] ∧ e.scope check_5179785fa92b_22.context = .yes ∧
      e.sameSubject check_5179785fa92b_22.subject = .yes ∧
      ∀ v ∈ check_5179785fa92b_22.verbs, e.measure v check_5179785fa92b_22.subject = .yes) ∧
    review check_5179785fa92b_22 {e with outcome := f} = ((review check_5179785fa92b_22 e).1, f check_5179785fa92b_22.subject) :=
  ⟨recorded_iff check_5179785fa92b_22 e, outcome_independent check_5179785fa92b_22 e f⟩
example : tests check_5179785fa92b_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第十二条（节选）　本市建立健全公共卫生社会治理体系,坚持党的领导，落实属地责任、部门责任，通过联防联控、群防群控机制，将区域治理、部门治理、社区治理、单位治理、行业治理有机结合，形成跨部门、跨层级、跨区域的公共卫生事件预防与处置体系。
工作措施与目标分列核对
-/
def check_ebc060a6c84f_12 : Rule :=
  ⟨"本市", ["建立"], "健全公共卫生社会治理体系,坚持党的领导，落实属地责任、部门责任，通过联防联控、群防群控机制，将区域治理、部门治理、社区治理、单位治理、行业治理有机结合，形成跨部门、跨层级、跨区域的公共卫生事件预防与处置体系"⟩
theorem rule_ebc060a6c84f_12 (e : Evidence) (f : String → Fact) :
    ((review check_ebc060a6c84f_12 e).1 = .recorded ↔
      check_ebc060a6c84f_12.verbs ≠ [] ∧ e.scope check_ebc060a6c84f_12.context = .yes ∧
      e.sameSubject check_ebc060a6c84f_12.subject = .yes ∧
      ∀ v ∈ check_ebc060a6c84f_12.verbs, e.measure v check_ebc060a6c84f_12.subject = .yes) ∧
    review check_ebc060a6c84f_12 {e with outcome := f} = ((review check_ebc060a6c84f_12 e).1, f check_ebc060a6c84f_12.subject) :=
  ⟨recorded_iff check_ebc060a6c84f_12 e, outcome_independent check_ebc060a6c84f_12 e f⟩
example : tests check_ebc060a6c84f_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十条（节选）　本市培育公共卫生领域社会组织和专业社会工作者、志愿者队伍，完善社会力量参与机制，构建多方参与、协调配合的公共卫生社会治理架构。
工作措施与目标分列核对
-/
def check_ebc060a6c84f_20 : Rule :=
  ⟨"本市", ["培育"], "公共卫生领域社会组织和专业社会工作者、志愿者队伍，完善社会力量参与机制，构建多方参与、协调配合的公共卫生社会治理架构"⟩
theorem rule_ebc060a6c84f_20 (e : Evidence) (f : String → Fact) :
    ((review check_ebc060a6c84f_20 e).1 = .recorded ↔
      check_ebc060a6c84f_20.verbs ≠ [] ∧ e.scope check_ebc060a6c84f_20.context = .yes ∧
      e.sameSubject check_ebc060a6c84f_20.subject = .yes ∧
      ∀ v ∈ check_ebc060a6c84f_20.verbs, e.measure v check_ebc060a6c84f_20.subject = .yes) ∧
    review check_ebc060a6c84f_20 {e with outcome := f} = ((review check_ebc060a6c84f_20 e).1, f check_ebc060a6c84f_20.subject) :=
  ⟨recorded_iff check_ebc060a6c84f_20 e, outcome_independent check_ebc060a6c84f_20 e f⟩
example : tests check_ebc060a6c84f_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第六条（节选）　鼓励境内外自然人、法人和其他组织通过依法捐赠资金、设备，捐建馆舍、设施等方式，支持本市公共图书馆建设。
工作措施与目标分列核对
-/
def check_c502f98652d6_6 : Rule :=
  ⟨"", ["鼓励"], "境内外自然人、法人和其他组织通过依法捐赠资金、设备，捐建馆舍、设施等方式，支持本市公共图书馆建设"⟩
theorem rule_c502f98652d6_6 (e : Evidence) (f : String → Fact) :
    ((review check_c502f98652d6_6 e).1 = .recorded ↔
      check_c502f98652d6_6.verbs ≠ [] ∧ e.scope check_c502f98652d6_6.context = .yes ∧
      e.sameSubject check_c502f98652d6_6.subject = .yes ∧
      ∀ v ∈ check_c502f98652d6_6.verbs, e.measure v check_c502f98652d6_6.subject = .yes) ∧
    review check_c502f98652d6_6 {e with outcome := f} = ((review check_c502f98652d6_6 e).1, f check_c502f98652d6_6.subject) :=
  ⟨recorded_iff check_c502f98652d6_6 e, outcome_independent check_c502f98652d6_6 e f⟩
example : tests check_c502f98652d6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第十条（节选）　本市推动长江三角洲区域公共文化服务合作，加强公共文化服务资源联通、共享，推进区域公共文化服务一体化发展。
工作措施与目标分列核对
-/
def check_59b5edb871ff_10 : Rule :=
  ⟨"本市", ["推动"], "长江三角洲区域公共文化服务合作，加强公共文化服务资源联通、共享，推进区域公共文化服务一体化发展"⟩
theorem rule_59b5edb871ff_10 (e : Evidence) (f : String → Fact) :
    ((review check_59b5edb871ff_10 e).1 = .recorded ↔
      check_59b5edb871ff_10.verbs ≠ [] ∧ e.scope check_59b5edb871ff_10.context = .yes ∧
      e.sameSubject check_59b5edb871ff_10.subject = .yes ∧
      ∀ v ∈ check_59b5edb871ff_10.verbs, e.measure v check_59b5edb871ff_10.subject = .yes) ∧
    review check_59b5edb871ff_10 {e with outcome := f} = ((review check_59b5edb871ff_10 e).1, f check_59b5edb871ff_10.subject) :=
  ⟨recorded_iff check_59b5edb871ff_10 e, outcome_independent check_59b5edb871ff_10 e f⟩
example : tests check_59b5edb871ff_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十五条（节选）　本市推进长江三角洲区域养老服务合作与发展，建立健全政府间合作机制，落实异地就医结算，推动本市老年人异地享受本市长期护理保险、养老服务补贴等待遇，方便老年人异地养老。
工作措施与目标分列核对
-/
def check_47edc0560861_45 : Rule :=
  ⟨"本市", ["推进"], "长江三角洲区域养老服务合作与发展，建立健全政府间合作机制，落实异地就医结算，推动本市老年人异地享受本市长期护理保险、养老服务补贴等待遇，方便老年人异地养老"⟩
theorem rule_47edc0560861_45 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_45 e).1 = .recorded ↔
      check_47edc0560861_45.verbs ≠ [] ∧ e.scope check_47edc0560861_45.context = .yes ∧
      e.sameSubject check_47edc0560861_45.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_45.verbs, e.measure v check_47edc0560861_45.subject = .yes) ∧
    review check_47edc0560861_45 {e with outcome := f} = ((review check_47edc0560861_45 e).1, f check_47edc0560861_45.subject) :=
  ⟨recorded_iff check_47edc0560861_45 e, outcome_independent check_47edc0560861_45 e f⟩
example : tests check_47edc0560861_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十六条（节选）　本市建立健全老年教育网络，将老年教育延伸到社区，为老年人提供线上线下相结合的教育服务。
工作措施与目标分列核对
-/
def check_47edc0560861_46 : Rule :=
  ⟨"本市", ["建立"], "健全老年教育网络，将老年教育延伸到社区，为老年人提供线上线下相结合的教育服务"⟩
theorem rule_47edc0560861_46 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_46 e).1 = .recorded ↔
      check_47edc0560861_46.verbs ≠ [] ∧ e.scope check_47edc0560861_46.context = .yes ∧
      e.sameSubject check_47edc0560861_46.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_46.verbs, e.measure v check_47edc0560861_46.subject = .yes) ∧
    review check_47edc0560861_46 {e with outcome := f} = ((review check_47edc0560861_46 e).1, f check_47edc0560861_46.subject) :=
  ⟨recorded_iff check_47edc0560861_46 e, outcome_independent check_47edc0560861_46 e f⟩
example : tests check_47edc0560861_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第六十一条（节选）　本市推进老年认知障碍友好社区建设，培育专业服务组织和专业人员队伍，加强认知障碍的早期预防和干预。
工作措施与目标分列核对
-/
def check_47edc0560861_61 : Rule :=
  ⟨"本市", ["推进"], "老年认知障碍友好社区建设，培育专业服务组织和专业人员队伍，加强认知障碍的早期预防和干预"⟩
theorem rule_47edc0560861_61 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_61 e).1 = .recorded ↔
      check_47edc0560861_61.verbs ≠ [] ∧ e.scope check_47edc0560861_61.context = .yes ∧
      e.sameSubject check_47edc0560861_61.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_61.verbs, e.measure v check_47edc0560861_61.subject = .yes) ∧
    review check_47edc0560861_61 {e with outcome := f} = ((review check_47edc0560861_61 e).1, f check_47edc0560861_61.subject) :=
  ⟨recorded_iff check_47edc0560861_61 e, outcome_independent check_47edc0560861_61 e f⟩
example : tests check_47edc0560861_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第七十九条（节选）　本市发挥市场主体作用，扩大多层次、多样化、个性化养老服务和产品供给，重点推动养老照护服务、康复辅助器具、智慧养老、老年宜居、养老金融等领域的养老产业发展。
工作措施与目标分列核对
-/
def check_47edc0560861_79 : Rule :=
  ⟨"本市", ["发挥"], "市场主体作用，扩大多层次、多样化、个性化养老服务和产品供给，重点推动养老照护服务、康复辅助器具、智慧养老、老年宜居、养老金融等领域的养老产业发展"⟩
theorem rule_47edc0560861_79 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_79 e).1 = .recorded ↔
      check_47edc0560861_79.verbs ≠ [] ∧ e.scope check_47edc0560861_79.context = .yes ∧
      e.sameSubject check_47edc0560861_79.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_79.verbs, e.measure v check_47edc0560861_79.subject = .yes) ∧
    review check_47edc0560861_79 {e with outcome := f} = ((review check_47edc0560861_79 e).1, f check_47edc0560861_79.subject) :=
  ⟨recorded_iff check_47edc0560861_79 e, outcome_independent check_47edc0560861_79 e f⟩
example : tests check_47edc0560861_79 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第八条（节选）　本市推动历史文化名镇保护的国内国际合作，支持以多种形式开展保护经验、技术创新、人才培养等方面的交流。
工作措施与目标分列核对
-/
def check_7bb476508a3b_8 : Rule :=
  ⟨"本市", ["推动"], "历史文化名镇保护的国内国际合作，支持以多种形式开展保护经验、技术创新、人才培养等方面的交流"⟩
theorem rule_7bb476508a3b_8 (e : Evidence) (f : String → Fact) :
    ((review check_7bb476508a3b_8 e).1 = .recorded ↔
      check_7bb476508a3b_8.verbs ≠ [] ∧ e.scope check_7bb476508a3b_8.context = .yes ∧
      e.sameSubject check_7bb476508a3b_8.subject = .yes ∧
      ∀ v ∈ check_7bb476508a3b_8.verbs, e.measure v check_7bb476508a3b_8.subject = .yes) ∧
    review check_7bb476508a3b_8 {e with outcome := f} = ((review check_7bb476508a3b_8 e).1, f check_7bb476508a3b_8.subject) :=
  ⟨recorded_iff check_7bb476508a3b_8 e, outcome_independent check_7bb476508a3b_8 e f⟩
example : tests check_7bb476508a3b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第二十一条（节选）　本市推动历史文化名镇传承利用与城市更新相结合，坚持政府引导、社会参与，支持各区建立与历史文化名镇特点相适应的建设、运营、治理机制，鼓励各方主体参与历史文化名镇传承利用工作。
工作措施与目标分列核对
-/
def check_7bb476508a3b_21 : Rule :=
  ⟨"本市", ["推动"], "历史文化名镇传承利用与城市更新相结合，坚持政府引导、社会参与，支持各区建立与历史文化名镇特点相适应的建设、运营、治理机制，鼓励各方主体参与历史文化名镇传承利用工作"⟩
theorem rule_7bb476508a3b_21 (e : Evidence) (f : String → Fact) :
    ((review check_7bb476508a3b_21 e).1 = .recorded ↔
      check_7bb476508a3b_21.verbs ≠ [] ∧ e.scope check_7bb476508a3b_21.context = .yes ∧
      e.sameSubject check_7bb476508a3b_21.subject = .yes ∧
      ∀ v ∈ check_7bb476508a3b_21.verbs, e.measure v check_7bb476508a3b_21.subject = .yes) ∧
    review check_7bb476508a3b_21 {e with outcome := f} = ((review check_7bb476508a3b_21 e).1, f check_7bb476508a3b_21.subject) :=
  ⟨recorded_iff check_7bb476508a3b_21 e, outcome_independent check_7bb476508a3b_21 e f⟩
example : tests check_7bb476508a3b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第二十六条（节选）　鼓励利用文物建筑、历史建筑进行文化遗产展示，支持在符合保护要求的基础上利用文物建筑、历史建筑开设博物馆、美术馆、陈列馆、纪念馆等，开展主题陈列展览和特色商业、民宿等活动。
工作措施与目标分列核对
-/
def check_7bb476508a3b_26 : Rule :=
  ⟨"", ["鼓励"], "利用文物建筑、历史建筑进行文化遗产展示，支持在符合保护要求的基础上利用文物建筑、历史建筑开设博物馆、美术馆、陈列馆、纪念馆等，开展主题陈列展览和特色商业、民宿等活动"⟩
theorem rule_7bb476508a3b_26 (e : Evidence) (f : String → Fact) :
    ((review check_7bb476508a3b_26 e).1 = .recorded ↔
      check_7bb476508a3b_26.verbs ≠ [] ∧ e.scope check_7bb476508a3b_26.context = .yes ∧
      e.sameSubject check_7bb476508a3b_26.subject = .yes ∧
      ∀ v ∈ check_7bb476508a3b_26.verbs, e.measure v check_7bb476508a3b_26.subject = .yes) ∧
    review check_7bb476508a3b_26 {e with outcome := f} = ((review check_7bb476508a3b_26 e).1, f check_7bb476508a3b_26.subject) :=
  ⟨recorded_iff check_7bb476508a3b_26 e, outcome_independent check_7bb476508a3b_26 e f⟩
example : tests check_7bb476508a3b_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十五条（节选）　本市加强电力需求侧管理，推进虚拟电厂建设，鼓励数据中心、通信基站、商业楼宇、工业厂房等的所有人或者使用人采用合理可行的技术、经济和管理措施，根据城市电网的负荷平衡需求，有序调节用电负荷。
工作措施与目标分列核对
-/
def check_0805a830aefd_25 : Rule :=
  ⟨"本市", ["加强"], "电力需求侧管理，推进虚拟电厂建设，鼓励数据中心、通信基站、商业楼宇、工业厂房等的所有人或者使用人采用合理可行的技术、经济和管理措施，根据城市电网的负荷平衡需求，有序调节用电负荷"⟩
theorem rule_0805a830aefd_25 (e : Evidence) (f : String → Fact) :
    ((review check_0805a830aefd_25 e).1 = .recorded ↔
      check_0805a830aefd_25.verbs ≠ [] ∧ e.scope check_0805a830aefd_25.context = .yes ∧
      e.sameSubject check_0805a830aefd_25.subject = .yes ∧
      ∀ v ∈ check_0805a830aefd_25.verbs, e.measure v check_0805a830aefd_25.subject = .yes) ∧
    review check_0805a830aefd_25 {e with outcome := f} = ((review check_0805a830aefd_25 e).1, f check_0805a830aefd_25.subject) :=
  ⟨recorded_iff check_0805a830aefd_25 e, outcome_independent check_0805a830aefd_25 e f⟩
example : tests check_0805a830aefd_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三十七条（节选）　本市推进生态之城和美丽上海建设，统筹推动公园城市、海绵城市、无废城市和绿色生态城区建设，合理布局公园绿地等休闲空间和公共服务网络，促进城乡融合绿色发展。
工作措施与目标分列核对
-/
def check_0805a830aefd_37 : Rule :=
  ⟨"本市", ["推进"], "生态之城和美丽上海建设，统筹推动公园城市、海绵城市、无废城市和绿色生态城区建设，合理布局公园绿地等休闲空间和公共服务网络，促进城乡融合绿色发展"⟩
theorem rule_0805a830aefd_37 (e : Evidence) (f : String → Fact) :
    ((review check_0805a830aefd_37 e).1 = .recorded ↔
      check_0805a830aefd_37.verbs ≠ [] ∧ e.scope check_0805a830aefd_37.context = .yes ∧
      e.sameSubject check_0805a830aefd_37.subject = .yes ∧
      ∀ v ∈ check_0805a830aefd_37.verbs, e.measure v check_0805a830aefd_37.subject = .yes) ∧
    review check_0805a830aefd_37 {e with outcome := f} = ((review check_0805a830aefd_37 e).1, f check_0805a830aefd_37.subject) :=
  ⟨recorded_iff check_0805a830aefd_37 e, outcome_independent check_0805a830aefd_37 e f⟩
example : tests check_0805a830aefd_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第十六条（节选）　本市建立统一的外商投资促进服务平台，归集外商投资相关法律、法规、规章、规范性文件、政策措施，发布行业动态、投资促进项目信息等，线上线下联动提供投资资讯、项目配对、投资对接等服务。
工作措施与目标分列核对
-/
def check_c9d2e14e3855_16 : Rule :=
  ⟨"本市", ["建立"], "统一的外商投资促进服务平台，归集外商投资相关法律、法规、规章、规范性文件、政策措施，发布行业动态、投资促进项目信息等，线上线下联动提供投资资讯、项目配对、投资对接等服务"⟩
theorem rule_c9d2e14e3855_16 (e : Evidence) (f : String → Fact) :
    ((review check_c9d2e14e3855_16 e).1 = .recorded ↔
      check_c9d2e14e3855_16.verbs ≠ [] ∧ e.scope check_c9d2e14e3855_16.context = .yes ∧
      e.sameSubject check_c9d2e14e3855_16.subject = .yes ∧
      ∀ v ∈ check_c9d2e14e3855_16.verbs, e.measure v check_c9d2e14e3855_16.subject = .yes) ∧
    review check_c9d2e14e3855_16 {e with outcome := f} = ((review check_c9d2e14e3855_16 e).1, f check_c9d2e14e3855_16.subject) :=
  ⟨recorded_iff check_c9d2e14e3855_16 e, outcome_independent check_c9d2e14e3855_16 e f⟩
example : tests check_c9d2e14e3855_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第四十六条（节选）　本市建立健全与外商投资企业的政企沟通机制。
工作措施与目标分列核对
-/
def check_c9d2e14e3855_46 : Rule :=
  ⟨"本市", ["建立"], "健全与外商投资企业的政企沟通机制"⟩
theorem rule_c9d2e14e3855_46 (e : Evidence) (f : String → Fact) :
    ((review check_c9d2e14e3855_46 e).1 = .recorded ↔
      check_c9d2e14e3855_46.verbs ≠ [] ∧ e.scope check_c9d2e14e3855_46.context = .yes ∧
      e.sameSubject check_c9d2e14e3855_46.subject = .yes ∧
      ∀ v ∈ check_c9d2e14e3855_46.verbs, e.measure v check_c9d2e14e3855_46.subject = .yes) ∧
    review check_c9d2e14e3855_46 {e with outcome := f} = ((review check_c9d2e14e3855_46 e).1, f check_c9d2e14e3855_46.subject) :=
  ⟨recorded_iff check_c9d2e14e3855_46 e, outcome_independent check_c9d2e14e3855_46 e f⟩
example : tests check_c9d2e14e3855_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第九条（节选）　本市鼓励和支持大气环境保护相关产业的发展，鼓励社会资本投入大气污染防治领域。
两项措施逐项核对
-/
def check_8cf39f0bccc5_9 : Rule :=
  ⟨"本市", ["鼓励", "支持"], "大气环境保护相关产业的发展，鼓励社会资本投入大气污染防治领域"⟩
theorem rule_8cf39f0bccc5_9 (e : Evidence) (f : String → Fact) :
    ((review check_8cf39f0bccc5_9 e).1 = .recorded ↔
      check_8cf39f0bccc5_9.verbs ≠ [] ∧ e.scope check_8cf39f0bccc5_9.context = .yes ∧
      e.sameSubject check_8cf39f0bccc5_9.subject = .yes ∧
      ∀ v ∈ check_8cf39f0bccc5_9.verbs, e.measure v check_8cf39f0bccc5_9.subject = .yes) ∧
    review check_8cf39f0bccc5_9 {e with outcome := f} = ((review check_8cf39f0bccc5_9 e).1, f check_8cf39f0bccc5_9.subject) :=
  ⟨recorded_iff check_8cf39f0bccc5_9 e, outcome_independent check_8cf39f0bccc5_9 e f⟩
example : tests check_8cf39f0bccc5_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三十三条（节选）　有关部门支持、鼓励保险公司开展妇女健康商业保险业务，提高健康保障水平。
两项措施逐项核对
-/
def check_60170d42a2fb_33 : Rule :=
  ⟨"有关部门", ["支持", "鼓励"], "保险公司开展妇女健康商业保险业务，提高健康保障水平"⟩
theorem rule_60170d42a2fb_33 (e : Evidence) (f : String → Fact) :
    ((review check_60170d42a2fb_33 e).1 = .recorded ↔
      check_60170d42a2fb_33.verbs ≠ [] ∧ e.scope check_60170d42a2fb_33.context = .yes ∧
      e.sameSubject check_60170d42a2fb_33.subject = .yes ∧
      ∀ v ∈ check_60170d42a2fb_33.verbs, e.measure v check_60170d42a2fb_33.subject = .yes) ∧
    review check_60170d42a2fb_33 {e with outcome := f} = ((review check_60170d42a2fb_33 e).1, f check_60170d42a2fb_33.subject) :=
  ⟨recorded_iff check_60170d42a2fb_33 e, outcome_independent check_60170d42a2fb_33 e f⟩
example : tests check_60170d42a2fb_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四条（节选）　本市实行学前教育与托育服务一体规划、一体实施、一体保障，建立健全家庭科学育儿指导服务网络。
工作措施与目标分列核对
-/
def check_c1af9d7fab8a_4 : Rule :=
  ⟨"本市", ["实行"], "学前教育与托育服务一体规划、一体实施、一体保障，建立健全家庭科学育儿指导服务网络"⟩
theorem rule_c1af9d7fab8a_4 (e : Evidence) (f : String → Fact) :
    ((review check_c1af9d7fab8a_4 e).1 = .recorded ↔
      check_c1af9d7fab8a_4.verbs ≠ [] ∧ e.scope check_c1af9d7fab8a_4.context = .yes ∧
      e.sameSubject check_c1af9d7fab8a_4.subject = .yes ∧
      ∀ v ∈ check_c1af9d7fab8a_4.verbs, e.measure v check_c1af9d7fab8a_4.subject = .yes) ∧
    review check_c1af9d7fab8a_4 {e with outcome := f} = ((review check_c1af9d7fab8a_4 e).1, f check_c1af9d7fab8a_4.subject) :=
  ⟨recorded_iff check_c1af9d7fab8a_4 e, outcome_independent check_c1af9d7fab8a_4 e f⟩
example : tests check_c1af9d7fab8a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第五条（节选）　本市实施义务教育，不收学费、杂费、教科书费、作业本费。
工作措施与目标分列核对
-/
def check_3cfef4b3db1f_5 : Rule :=
  ⟨"本市", ["实施"], "义务教育，不收学费、杂费、教科书费、作业本费"⟩
theorem rule_3cfef4b3db1f_5 (e : Evidence) (f : String → Fact) :
    ((review check_3cfef4b3db1f_5 e).1 = .recorded ↔
      check_3cfef4b3db1f_5.verbs ≠ [] ∧ e.scope check_3cfef4b3db1f_5.context = .yes ∧
      e.sameSubject check_3cfef4b3db1f_5.subject = .yes ∧
      ∀ v ∈ check_3cfef4b3db1f_5.verbs, e.measure v check_3cfef4b3db1f_5.subject = .yes) ∧
    review check_3cfef4b3db1f_5 {e with outcome := f} = ((review check_3cfef4b3db1f_5 e).1, f check_3cfef4b3db1f_5.subject) :=
  ⟨recorded_iff check_3cfef4b3db1f_5 e, outcome_independent check_3cfef4b3db1f_5 e f⟩
example : tests check_3cfef4b3db1f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十七条（节选）　市、区人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_862463fa6200_27 : Rule :=
  ⟨"市、区人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_862463fa6200_27 (e : Evidence) (f : String → Fact) :
    ((review check_862463fa6200_27 e).1 = .recorded ↔
      check_862463fa6200_27.verbs ≠ [] ∧ e.scope check_862463fa6200_27.context = .yes ∧
      e.sameSubject check_862463fa6200_27.subject = .yes ∧
      ∀ v ∈ check_862463fa6200_27.verbs, e.measure v check_862463fa6200_27.subject = .yes) ∧
    review check_862463fa6200_27 {e with outcome := f} = ((review check_862463fa6200_27 e).1, f check_862463fa6200_27.subject) :=
  ⟨recorded_iff check_862463fa6200_27 e, outcome_independent check_862463fa6200_27 e f⟩
example : tests check_862463fa6200_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十七条（节选）　鼓励和扶持具有生产经营规模和出口能力的农民专业合作社参加具有国际影响力的展销会、推介会等活动，开展技术交流，拓展国际市场。
两项措施逐项核对
-/
def check_e04cbaf9dbe2_37 : Rule :=
  ⟨"", ["鼓励", "扶持"], "具有生产经营规模和出口能力的农民专业合作社参加具有国际影响力的展销会、推介会等活动，开展技术交流，拓展国际市场"⟩
theorem rule_e04cbaf9dbe2_37 (e : Evidence) (f : String → Fact) :
    ((review check_e04cbaf9dbe2_37 e).1 = .recorded ↔
      check_e04cbaf9dbe2_37.verbs ≠ [] ∧ e.scope check_e04cbaf9dbe2_37.context = .yes ∧
      e.sameSubject check_e04cbaf9dbe2_37.subject = .yes ∧
      ∀ v ∈ check_e04cbaf9dbe2_37.verbs, e.measure v check_e04cbaf9dbe2_37.subject = .yes) ∧
    review check_e04cbaf9dbe2_37 {e with outcome := f} = ((review check_e04cbaf9dbe2_37 e).1, f check_e04cbaf9dbe2_37.subject) :=
  ⟨recorded_iff check_e04cbaf9dbe2_37 e, outcome_independent check_e04cbaf9dbe2_37 e f⟩
example : tests check_e04cbaf9dbe2_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十条（节选）　本市推行社会投资项目用地清单制度。
工作措施与目标分列核对
-/
def check_0a5e96b40015_30 : Rule :=
  ⟨"本市", ["推行"], "社会投资项目用地清单制度"⟩
theorem rule_0a5e96b40015_30 (e : Evidence) (f : String → Fact) :
    ((review check_0a5e96b40015_30 e).1 = .recorded ↔
      check_0a5e96b40015_30.verbs ≠ [] ∧ e.scope check_0a5e96b40015_30.context = .yes ∧
      e.sameSubject check_0a5e96b40015_30.subject = .yes ∧
      ∀ v ∈ check_0a5e96b40015_30.verbs, e.measure v check_0a5e96b40015_30.subject = .yes) ∧
    review check_0a5e96b40015_30 {e with outcome := f} = ((review check_0a5e96b40015_30 e).1, f check_0a5e96b40015_30.subject) :=
  ⟨recorded_iff check_0a5e96b40015_30 e, outcome_independent check_0a5e96b40015_30 e f⟩
example : tests check_0a5e96b40015_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第八条（节选）　学校实行教师职务聘任制。
工作措施与目标分列核对
-/
def check_338df1f281c2_8 : Rule :=
  ⟨"学校", ["实行"], "教师职务聘任制"⟩
theorem rule_338df1f281c2_8 (e : Evidence) (f : String → Fact) :
    ((review check_338df1f281c2_8 e).1 = .recorded ↔
      check_338df1f281c2_8.verbs ≠ [] ∧ e.scope check_338df1f281c2_8.context = .yes ∧
      e.sameSubject check_338df1f281c2_8.subject = .yes ∧
      ∀ v ∈ check_338df1f281c2_8.verbs, e.measure v check_338df1f281c2_8.subject = .yes) ∧
    review check_338df1f281c2_8 {e with outcome := f} = ((review check_338df1f281c2_8 e).1, f check_338df1f281c2_8.subject) :=
  ⟨recorded_iff check_338df1f281c2_8 e, outcome_independent check_338df1f281c2_8 e f⟩
example : tests check_338df1f281c2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第四条（节选）　本市建立健全以村党组织为核心，村民委员会为主导，村民为主体，村务监督委员会、村集体经济组织、驻村企业事业单位、群众团体、社会组织等共同参与的村级治理体系。
工作措施与目标分列核对
-/
def check_0fb7a48fcc14_4 : Rule :=
  ⟨"本市", ["建立"], "健全以村党组织为核心，村民委员会为主导，村民为主体，村务监督委员会、村集体经济组织、驻村企业事业单位、群众团体、社会组织等共同参与的村级治理体系"⟩
theorem rule_0fb7a48fcc14_4 (e : Evidence) (f : String → Fact) :
    ((review check_0fb7a48fcc14_4 e).1 = .recorded ↔
      check_0fb7a48fcc14_4.verbs ≠ [] ∧ e.scope check_0fb7a48fcc14_4.context = .yes ∧
      e.sameSubject check_0fb7a48fcc14_4.subject = .yes ∧
      ∀ v ∈ check_0fb7a48fcc14_4.verbs, e.measure v check_0fb7a48fcc14_4.subject = .yes) ∧
    review check_0fb7a48fcc14_4 {e with outcome := f} = ((review check_0fb7a48fcc14_4 e).1, f check_0fb7a48fcc14_4.subject) :=
  ⟨recorded_iff check_0fb7a48fcc14_4 e, outcome_independent check_0fb7a48fcc14_4 e f⟩
example : tests check_0fb7a48fcc14_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第三十八条（节选）　本市建立村级自我积累与公共财政补助相结合的村级组织基本运转经费保障制度，保障村民委员会承担的人员工作报酬、村办公经费、基本公共服务和管理经费。
工作措施与目标分列核对
-/
def check_0fb7a48fcc14_38 : Rule :=
  ⟨"本市", ["建立"], "村级自我积累与公共财政补助相结合的村级组织基本运转经费保障制度，保障村民委员会承担的人员工作报酬、村办公经费、基本公共服务和管理经费"⟩
theorem rule_0fb7a48fcc14_38 (e : Evidence) (f : String → Fact) :
    ((review check_0fb7a48fcc14_38 e).1 = .recorded ↔
      check_0fb7a48fcc14_38.verbs ≠ [] ∧ e.scope check_0fb7a48fcc14_38.context = .yes ∧
      e.sameSubject check_0fb7a48fcc14_38.subject = .yes ∧
      ∀ v ∈ check_0fb7a48fcc14_38.verbs, e.measure v check_0fb7a48fcc14_38.subject = .yes) ∧
    review check_0fb7a48fcc14_38 {e with outcome := f} = ((review check_0fb7a48fcc14_38 e).1, f check_0fb7a48fcc14_38.subject) :=
  ⟨recorded_iff check_0fb7a48fcc14_38 e, outcome_independent check_0fb7a48fcc14_38 e f⟩
example : tests check_0fb7a48fcc14_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十四条（节选）　本市推进制造业重点产业体系建设，开发更多制造业领域技术型、技能型就业岗位，吸纳技术技能人才高质量就业。
工作措施与目标分列核对
-/
def check_cec54cbf2876_14 : Rule :=
  ⟨"本市", ["推进"], "制造业重点产业体系建设，开发更多制造业领域技术型、技能型就业岗位，吸纳技术技能人才高质量就业"⟩
theorem rule_cec54cbf2876_14 (e : Evidence) (f : String → Fact) :
    ((review check_cec54cbf2876_14 e).1 = .recorded ↔
      check_cec54cbf2876_14.verbs ≠ [] ∧ e.scope check_cec54cbf2876_14.context = .yes ∧
      e.sameSubject check_cec54cbf2876_14.subject = .yes ∧
      ∀ v ∈ check_cec54cbf2876_14.verbs, e.measure v check_cec54cbf2876_14.subject = .yes) ∧
    review check_cec54cbf2876_14 {e with outcome := f} = ((review check_cec54cbf2876_14 e).1, f check_cec54cbf2876_14.subject) :=
  ⟨recorded_iff check_cec54cbf2876_14 e, outcome_independent check_cec54cbf2876_14 e f⟩
example : tests check_cec54cbf2876_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十五条（节选）　本市加强劳动争议纠纷多元化解。
工作措施与目标分列核对
-/
def check_cec54cbf2876_45 : Rule :=
  ⟨"本市", ["加强"], "劳动争议纠纷多元化解"⟩
theorem rule_cec54cbf2876_45 (e : Evidence) (f : String → Fact) :
    ((review check_cec54cbf2876_45 e).1 = .recorded ↔
      check_cec54cbf2876_45.verbs ≠ [] ∧ e.scope check_cec54cbf2876_45.context = .yes ∧
      e.sameSubject check_cec54cbf2876_45.subject = .yes ∧
      ∀ v ∈ check_cec54cbf2876_45.verbs, e.measure v check_cec54cbf2876_45.subject = .yes) ∧
    review check_cec54cbf2876_45 {e with outcome := f} = ((review check_cec54cbf2876_45 e).1, f check_cec54cbf2876_45.subject) :=
  ⟨recorded_iff check_cec54cbf2876_45 e, outcome_independent check_cec54cbf2876_45 e f⟩
example : tests check_cec54cbf2876_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第六条（节选）　鼓励建筑科学技术研究和人才培训，支持开发和采用建筑新技术、新工艺、新设备、新材料和现代管理方法，推动先进、成熟、适用的新技术上升为技术标准，促进建筑产业现代化。
工作措施与目标分列核对
-/
def check_0520e5e1d2ae_6 : Rule :=
  ⟨"", ["鼓励"], "建筑科学技术研究和人才培训，支持开发和采用建筑新技术、新工艺、新设备、新材料和现代管理方法，推动先进、成熟、适用的新技术上升为技术标准，促进建筑产业现代化"⟩
theorem rule_0520e5e1d2ae_6 (e : Evidence) (f : String → Fact) :
    ((review check_0520e5e1d2ae_6 e).1 = .recorded ↔
      check_0520e5e1d2ae_6.verbs ≠ [] ∧ e.scope check_0520e5e1d2ae_6.context = .yes ∧
      e.sameSubject check_0520e5e1d2ae_6.subject = .yes ∧
      ∀ v ∈ check_0520e5e1d2ae_6.verbs, e.measure v check_0520e5e1d2ae_6.subject = .yes) ∧
    review check_0520e5e1d2ae_6 {e with outcome := f} = ((review check_0520e5e1d2ae_6 e).1, f check_0520e5e1d2ae_6.subject) :=
  ⟨recorded_iff check_0520e5e1d2ae_6 e, outcome_independent check_0520e5e1d2ae_6 e f⟩
example : tests check_0520e5e1d2ae_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第二十八条（节选）　本市建立和完善统一的志愿服务信息平台，制定统一的信息数据对接标准，依托市大数据资源平台整合志愿服务相关信息和数据资源，实现全市志愿服务数据统一归集、统一管理和共享交换。
两项措施逐项核对
-/
def check_bfa4b7a34e12_28 : Rule :=
  ⟨"本市", ["建立", "完善"], "统一的志愿服务信息平台，制定统一的信息数据对接标准，依托市大数据资源平台整合志愿服务相关信息和数据资源，实现全市志愿服务数据统一归集、统一管理和共享交换"⟩
theorem rule_bfa4b7a34e12_28 (e : Evidence) (f : String → Fact) :
    ((review check_bfa4b7a34e12_28 e).1 = .recorded ↔
      check_bfa4b7a34e12_28.verbs ≠ [] ∧ e.scope check_bfa4b7a34e12_28.context = .yes ∧
      e.sameSubject check_bfa4b7a34e12_28.subject = .yes ∧
      ∀ v ∈ check_bfa4b7a34e12_28.verbs, e.measure v check_bfa4b7a34e12_28.subject = .yes) ∧
    review check_bfa4b7a34e12_28 {e with outcome := f} = ((review check_bfa4b7a34e12_28 e).1, f check_bfa4b7a34e12_28.subject) :=
  ⟨recorded_iff check_bfa4b7a34e12_28 e, outcome_independent check_bfa4b7a34e12_28 e f⟩
example : tests check_bfa4b7a34e12_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第八条（节选）　本市推动开展长江三角洲区域慈善交流活动，加强慈善资源共享，弘扬慈善文化，促进慈善事业协同发展。
工作措施与目标分列核对
-/
def check_c72788648042_8 : Rule :=
  ⟨"本市", ["推动"], "开展长江三角洲区域慈善交流活动，加强慈善资源共享，弘扬慈善文化，促进慈善事业协同发展"⟩
theorem rule_c72788648042_8 (e : Evidence) (f : String → Fact) :
    ((review check_c72788648042_8 e).1 = .recorded ↔
      check_c72788648042_8.verbs ≠ [] ∧ e.scope check_c72788648042_8.context = .yes ∧
      e.sameSubject check_c72788648042_8.subject = .yes ∧
      ∀ v ∈ check_c72788648042_8.verbs, e.measure v check_c72788648042_8.subject = .yes) ∧
    review check_c72788648042_8 {e with outcome := f} = ((review check_c72788648042_8 e).1, f check_c72788648042_8.subject) :=
  ⟨recorded_iff check_c72788648042_8 e, outcome_independent check_c72788648042_8 e f⟩
example : tests check_c72788648042_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十条（节选）　本市支持慈善信托发展，积极探索慈善信托发展的不同模式，完善支持慈善信托发展的政策举措，促进慈善事业创新。
工作措施与目标分列核对
-/
def check_c72788648042_30 : Rule :=
  ⟨"本市", ["支持"], "慈善信托发展，积极探索慈善信托发展的不同模式，完善支持慈善信托发展的政策举措，促进慈善事业创新"⟩
theorem rule_c72788648042_30 (e : Evidence) (f : String → Fact) :
    ((review check_c72788648042_30 e).1 = .recorded ↔
      check_c72788648042_30.verbs ≠ [] ∧ e.scope check_c72788648042_30.context = .yes ∧
      e.sameSubject check_c72788648042_30.subject = .yes ∧
      ∀ v ∈ check_c72788648042_30.verbs, e.measure v check_c72788648042_30.subject = .yes) ∧
    review check_c72788648042_30 {e with outcome := f} = ((review check_c72788648042_30 e).1, f check_c72788648042_30.subject) :=
  ⟨recorded_iff check_c72788648042_30 e, outcome_independent check_c72788648042_30 e f⟩
example : tests check_c72788648042_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第四条（节选）　市人民政府加强对本市推进上海国际航运中心建设工作的领导，建立工作协调机制，深化上海国际航运中心与上海国际经济、贸易、金融、科技创新中心联动发展。
工作措施与目标分列核对
-/
def check_508530a13f21_4 : Rule :=
  ⟨"市人民政府", ["加强"], "对本市推进上海国际航运中心建设工作的领导，建立工作协调机制，深化上海国际航运中心与上海国际经济、贸易、金融、科技创新中心联动发展"⟩
theorem rule_508530a13f21_4 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_4 e).1 = .recorded ↔
      check_508530a13f21_4.verbs ≠ [] ∧ e.scope check_508530a13f21_4.context = .yes ∧
      e.sameSubject check_508530a13f21_4.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_4.verbs, e.measure v check_508530a13f21_4.subject = .yes) ∧
    review check_508530a13f21_4 {e with outcome := f} = ((review check_508530a13f21_4 e).1, f check_508530a13f21_4.subject) :=
  ⟨recorded_iff check_508530a13f21_4 e, outcome_independent check_508530a13f21_4 e f⟩
example : tests check_508530a13f21_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第六条（节选）　本市统筹航运发展和航运安全，加强航运安全保障和风险防范能力建设，构建与高水平开放相适应的安全监管体系，推动航运领域安全稳定发展。
工作措施与目标分列核对
-/
def check_508530a13f21_6 : Rule :=
  ⟨"本市", ["统筹"], "航运发展和航运安全，加强航运安全保障和风险防范能力建设，构建与高水平开放相适应的安全监管体系，推动航运领域安全稳定发展"⟩
theorem rule_508530a13f21_6 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_6 e).1 = .recorded ↔
      check_508530a13f21_6.verbs ≠ [] ∧ e.scope check_508530a13f21_6.context = .yes ∧
      e.sameSubject check_508530a13f21_6.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_6.verbs, e.measure v check_508530a13f21_6.subject = .yes) ∧
    review check_508530a13f21_6 {e with outcome := f} = ((review check_508530a13f21_6 e).1, f check_508530a13f21_6.subject) :=
  ⟨recorded_iff check_508530a13f21_6 e, outcome_independent check_508530a13f21_6 e f⟩
example : tests check_508530a13f21_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第十一条（节选）　本市加强全方位、多层次、宽领域的国际航运交流，通过举办交流活动、建立合作机制等方式，与相关国际组织、世界其他国际航运中心加强合作。
工作措施与目标分列核对
-/
def check_508530a13f21_11 : Rule :=
  ⟨"本市", ["加强"], "全方位、多层次、宽领域的国际航运交流，通过举办交流活动、建立合作机制等方式，与相关国际组织、世界其他国际航运中心加强合作"⟩
theorem rule_508530a13f21_11 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_11 e).1 = .recorded ↔
      check_508530a13f21_11.verbs ≠ [] ∧ e.scope check_508530a13f21_11.context = .yes ∧
      e.sameSubject check_508530a13f21_11.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_11.verbs, e.measure v check_508530a13f21_11.subject = .yes) ∧
    review check_508530a13f21_11 {e with outcome := f} = ((review check_508530a13f21_11 e).1, f check_508530a13f21_11.subject) :=
  ⟨recorded_iff check_508530a13f21_11 e, outcome_independent check_508530a13f21_11 e f⟩
example : tests check_508530a13f21_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十三条（节选）　市交通等部门推动港口经营人等港口服务企业增强服务韧性，推进运输组织优化和服务模式创新，提升综合服务能级。
工作措施与目标分列核对
-/
def check_508530a13f21_23 : Rule :=
  ⟨"市交通等部门", ["推动"], "港口经营人等港口服务企业增强服务韧性，推进运输组织优化和服务模式创新，提升综合服务能级"⟩
theorem rule_508530a13f21_23 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_23 e).1 = .recorded ↔
      check_508530a13f21_23.verbs ≠ [] ∧ e.scope check_508530a13f21_23.context = .yes ∧
      e.sameSubject check_508530a13f21_23.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_23.verbs, e.measure v check_508530a13f21_23.subject = .yes) ∧
    review check_508530a13f21_23 {e with outcome := f} = ((review check_508530a13f21_23 e).1, f check_508530a13f21_23.subject) :=
  ⟨recorded_iff check_508530a13f21_23 e, outcome_independent check_508530a13f21_23 e f⟩
example : tests check_508530a13f21_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十一条（节选）　市交通、经济信息化、科技、数据等部门推动航运数字化发展，推进大数据、区块链、人工智能等现代信息技术在航运领域的应用，加强信息对接和业务协同，促进航运贸易数据安全共享和融合应用，提升航运贸易便利化水平。
工作措施与目标分列核对
-/
def check_508530a13f21_31 : Rule :=
  ⟨"市交通、经济信息化、科技、数据等部门", ["推动"], "航运数字化发展，推进大数据、区块链、人工智能等现代信息技术在航运领域的应用，加强信息对接和业务协同，促进航运贸易数据安全共享和融合应用，提升航运贸易便利化水平"⟩
theorem rule_508530a13f21_31 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_31 e).1 = .recorded ↔
      check_508530a13f21_31.verbs ≠ [] ∧ e.scope check_508530a13f21_31.context = .yes ∧
      e.sameSubject check_508530a13f21_31.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_31.verbs, e.measure v check_508530a13f21_31.subject = .yes) ∧
    review check_508530a13f21_31 {e with outcome := f} = ((review check_508530a13f21_31 e).1, f check_508530a13f21_31.subject) :=
  ⟨recorded_iff check_508530a13f21_31 e, outcome_independent check_508530a13f21_31 e f⟩
example : tests check_508530a13f21_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十三条（节选）　市交通、发展改革、经济信息化、科技、商务等部门推动完善绿色燃料加注设施布局，制定绿色燃料加注规范，优化服务流程，加强安全监管，形成技术领先、供应稳定、安全便捷的航运绿色燃料供应服务体系。
工作措施与目标分列核对
-/
def check_508530a13f21_33 : Rule :=
  ⟨"市交通、发展改革、经济信息化、科技、商务等部门", ["推动"], "完善绿色燃料加注设施布局，制定绿色燃料加注规范，优化服务流程，加强安全监管，形成技术领先、供应稳定、安全便捷的航运绿色燃料供应服务体系"⟩
theorem rule_508530a13f21_33 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_33 e).1 = .recorded ↔
      check_508530a13f21_33.verbs ≠ [] ∧ e.scope check_508530a13f21_33.context = .yes ∧
      e.sameSubject check_508530a13f21_33.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_33.verbs, e.measure v check_508530a13f21_33.subject = .yes) ∧
    review check_508530a13f21_33 {e with outcome := f} = ((review check_508530a13f21_33 e).1, f check_508530a13f21_33.subject) :=
  ⟨recorded_iff check_508530a13f21_33 e, outcome_independent check_508530a13f21_33 e f⟩
example : tests check_508530a13f21_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十六条（节选）　市交通、商务（口岸）等部门配合海关、边检、海事、民航等部门优化监管措施，加强信息沟通，提高船舶进出港口、靠港补给、废旧物资处置、船员换班和航班进出港、机组出入境、航空货运通关等便利化水平。
工作措施与目标分列核对
-/
def check_508530a13f21_36 : Rule :=
  ⟨"市交通、商务（口岸）等部门配合海关、边检、海事、民航等部门", ["优化"], "监管措施，加强信息沟通，提高船舶进出港口、靠港补给、废旧物资处置、船员换班和航班进出港、机组出入境、航空货运通关等便利化水平"⟩
theorem rule_508530a13f21_36 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_36 e).1 = .recorded ↔
      check_508530a13f21_36.verbs ≠ [] ∧ e.scope check_508530a13f21_36.context = .yes ∧
      e.sameSubject check_508530a13f21_36.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_36.verbs, e.measure v check_508530a13f21_36.subject = .yes) ∧
    review check_508530a13f21_36 {e with outcome := f} = ((review check_508530a13f21_36 e).1, f check_508530a13f21_36.subject) :=
  ⟨recorded_iff check_508530a13f21_36 e, outcome_independent check_508530a13f21_36 e f⟩
example : tests check_508530a13f21_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第九条（节选）　本市推动长江三角洲区域（以下简称长三角）一体化高质量发展，加强与香港、澳门、台湾地区和国内其他地区在贸易领域的交流合作，促进要素资源在更大范围内畅通流动，推动构建全国统一大市场。
工作措施与目标分列核对
-/
def check_3fad0a1087d9_9 : Rule :=
  ⟨"本市", ["推动"], "长江三角洲区域（以下简称长三角）一体化高质量发展，加强与香港、澳门、台湾地区和国内其他地区在贸易领域的交流合作，促进要素资源在更大范围内畅通流动，推动构建全国统一大市场"⟩
theorem rule_3fad0a1087d9_9 (e : Evidence) (f : String → Fact) :
    ((review check_3fad0a1087d9_9 e).1 = .recorded ↔
      check_3fad0a1087d9_9.verbs ≠ [] ∧ e.scope check_3fad0a1087d9_9.context = .yes ∧
      e.sameSubject check_3fad0a1087d9_9.subject = .yes ∧
      ∀ v ∈ check_3fad0a1087d9_9.verbs, e.measure v check_3fad0a1087d9_9.subject = .yes) ∧
    review check_3fad0a1087d9_9 {e with outcome := f} = ((review check_3fad0a1087d9_9 e).1, f check_3fad0a1087d9_9.subject) :=
  ⟨recorded_iff check_3fad0a1087d9_9 e, outcome_independent check_3fad0a1087d9_9 e f⟩
example : tests check_3fad0a1087d9_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十条（节选）　本市发展多种货物贸易方式，优化国际市场布局。
工作措施与目标分列核对
-/
def check_3fad0a1087d9_10 : Rule :=
  ⟨"本市", ["发展"], "多种货物贸易方式，优化国际市场布局"⟩
theorem rule_3fad0a1087d9_10 (e : Evidence) (f : String → Fact) :
    ((review check_3fad0a1087d9_10 e).1 = .recorded ↔
      check_3fad0a1087d9_10.verbs ≠ [] ∧ e.scope check_3fad0a1087d9_10.context = .yes ∧
      e.sameSubject check_3fad0a1087d9_10.subject = .yes ∧
      ∀ v ∈ check_3fad0a1087d9_10.verbs, e.measure v check_3fad0a1087d9_10.subject = .yes) ∧
    review check_3fad0a1087d9_10 {e with outcome := f} = ((review check_3fad0a1087d9_10 e).1, f check_3fad0a1087d9_10.subject) :=
  ⟨recorded_iff check_3fad0a1087d9_10 e, outcome_independent check_3fad0a1087d9_10 e f⟩
example : tests check_3fad0a1087d9_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十条（节选）　本市加快服务贸易创新发展，完善服务贸易发展政策，创建国家服务贸易创新发展示范区。
工作措施与目标分列核对
-/
def check_3fad0a1087d9_20 : Rule :=
  ⟨"本市", ["加快"], "服务贸易创新发展，完善服务贸易发展政策，创建国家服务贸易创新发展示范区"⟩
theorem rule_3fad0a1087d9_20 (e : Evidence) (f : String → Fact) :
    ((review check_3fad0a1087d9_20 e).1 = .recorded ↔
      check_3fad0a1087d9_20.verbs ≠ [] ∧ e.scope check_3fad0a1087d9_20.context = .yes ∧
      e.sameSubject check_3fad0a1087d9_20.subject = .yes ∧
      ∀ v ∈ check_3fad0a1087d9_20.verbs, e.measure v check_3fad0a1087d9_20.subject = .yes) ∧
    review check_3fad0a1087d9_20 {e with outcome := f} = ((review check_3fad0a1087d9_20 e).1, f check_3fad0a1087d9_20.subject) :=
  ⟨recorded_iff check_3fad0a1087d9_20 e, outcome_independent check_3fad0a1087d9_20 e f⟩
example : tests check_3fad0a1087d9_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十七条（节选）　市商务、经济信息化等部门鼓励数字贸易主体扩大人工智能、云计算、大数据、工业互联网、区块链、元宇宙、网络游戏、数字动漫等数字技术和产品的供给，提升数字贸易竞争力。
工作措施与目标分列核对
-/
def check_3fad0a1087d9_27 : Rule :=
  ⟨"市商务、经济信息化等部门", ["鼓励"], "数字贸易主体扩大人工智能、云计算、大数据、工业互联网、区块链、元宇宙、网络游戏、数字动漫等数字技术和产品的供给，提升数字贸易竞争力"⟩
theorem rule_3fad0a1087d9_27 (e : Evidence) (f : String → Fact) :
    ((review check_3fad0a1087d9_27 e).1 = .recorded ↔
      check_3fad0a1087d9_27.verbs ≠ [] ∧ e.scope check_3fad0a1087d9_27.context = .yes ∧
      e.sameSubject check_3fad0a1087d9_27.subject = .yes ∧
      ∀ v ∈ check_3fad0a1087d9_27.verbs, e.measure v check_3fad0a1087d9_27.subject = .yes) ∧
    review check_3fad0a1087d9_27 {e with outcome := f} = ((review check_3fad0a1087d9_27 e).1, f check_3fad0a1087d9_27.subject) :=
  ⟨recorded_iff check_3fad0a1087d9_27 e, outcome_independent check_3fad0a1087d9_27 e f⟩
example : tests check_3fad0a1087d9_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四十三条（节选）　市海关特殊监管区域联席会议成员单位推动中国（上海）自由贸易试验区贸易便利化创新举措复制推广。
工作措施与目标分列核对
-/
def check_3fad0a1087d9_43 : Rule :=
  ⟨"市海关特殊监管区域联席会议成员单位", ["推动"], "中国（上海）自由贸易试验区贸易便利化创新举措复制推广"⟩
theorem rule_3fad0a1087d9_43 (e : Evidence) (f : String → Fact) :
    ((review check_3fad0a1087d9_43 e).1 = .recorded ↔
      check_3fad0a1087d9_43.verbs ≠ [] ∧ e.scope check_3fad0a1087d9_43.context = .yes ∧
      e.sameSubject check_3fad0a1087d9_43.subject = .yes ∧
      ∀ v ∈ check_3fad0a1087d9_43.verbs, e.measure v check_3fad0a1087d9_43.subject = .yes) ∧
    review check_3fad0a1087d9_43 {e with outcome := f} = ((review check_3fad0a1087d9_43 e).1, f check_3fad0a1087d9_43.subject) :=
  ⟨recorded_iff check_3fad0a1087d9_43 e, outcome_independent check_3fad0a1087d9_43 e f⟩
example : tests check_3fad0a1087d9_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四条（节选）　本市推进构建上海国际金融中心建设的央地协同机制，在中央金融管理部门的指导下，坚持和加强党对金融工作的全面领导，统筹推进金融系统党的建设、金融改革开放、金融服务实体经济、金融监管协同与风险防范化解等工作。
工作措施与目标分列核对
-/
def check_7d11432b70f0_4 : Rule :=
  ⟨"本市", ["推进"], "构建上海国际金融中心建设的央地协同机制，在中央金融管理部门的指导下，坚持和加强党对金融工作的全面领导，统筹推进金融系统党的建设、金融改革开放、金融服务实体经济、金融监管协同与风险防范化解等工作"⟩
theorem rule_7d11432b70f0_4 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_4 e).1 = .recorded ↔
      check_7d11432b70f0_4.verbs ≠ [] ∧ e.scope check_7d11432b70f0_4.context = .yes ∧
      e.sameSubject check_7d11432b70f0_4.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_4.verbs, e.measure v check_7d11432b70f0_4.subject = .yes) ∧
    review check_7d11432b70f0_4 {e with outcome := f} = ((review check_7d11432b70f0_4 e).1, f check_7d11432b70f0_4.subject) :=
  ⟨recorded_iff check_7d11432b70f0_4 e, outcome_independent check_7d11432b70f0_4 e f⟩
example : tests check_7d11432b70f0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第二十五条（节选）　市人民政府配合中央金融管理部门支持在沪金融基础设施运营机构发挥中央对手清算机制作用，提高金融市场资金结算效率，提升上海国际金融中心资产管理和资金集散的枢纽地位。
工作措施与目标分列核对
-/
def check_7d11432b70f0_25 : Rule :=
  ⟨"市人民政府配合中央金融管理部门", ["支持"], "在沪金融基础设施运营机构发挥中央对手清算机制作用，提高金融市场资金结算效率，提升上海国际金融中心资产管理和资金集散的枢纽地位"⟩
theorem rule_7d11432b70f0_25 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_25 e).1 = .recorded ↔
      check_7d11432b70f0_25.verbs ≠ [] ∧ e.scope check_7d11432b70f0_25.context = .yes ∧
      e.sameSubject check_7d11432b70f0_25.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_25.verbs, e.measure v check_7d11432b70f0_25.subject = .yes) ∧
    review check_7d11432b70f0_25 {e with outcome := f} = ((review check_7d11432b70f0_25 e).1, f check_7d11432b70f0_25.subject) :=
  ⟨recorded_iff check_7d11432b70f0_25 e, outcome_independent check_7d11432b70f0_25 e f⟩
example : tests check_7d11432b70f0_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第二十九条（节选）　本市支持金融机构、地方金融组织等加强对国家重大战略、重点领域、重点区域、重点产业的金融服务，加大对建设现代化产业体系的金融支持，加快发展新质生产力，促进上海国际经济中心能级提升。
工作措施与目标分列核对
-/
def check_7d11432b70f0_29 : Rule :=
  ⟨"本市", ["支持"], "金融机构、地方金融组织等加强对国家重大战略、重点领域、重点区域、重点产业的金融服务，加大对建设现代化产业体系的金融支持，加快发展新质生产力，促进上海国际经济中心能级提升"⟩
theorem rule_7d11432b70f0_29 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_29 e).1 = .recorded ↔
      check_7d11432b70f0_29.verbs ≠ [] ∧ e.scope check_7d11432b70f0_29.context = .yes ∧
      e.sameSubject check_7d11432b70f0_29.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_29.verbs, e.measure v check_7d11432b70f0_29.subject = .yes) ∧
    review check_7d11432b70f0_29 {e with outcome := f} = ((review check_7d11432b70f0_29 e).1, f check_7d11432b70f0_29.subject) :=
  ⟨recorded_iff check_7d11432b70f0_29 e, outcome_independent check_7d11432b70f0_29 e f⟩
example : tests check_7d11432b70f0_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三十七条（节选）　市地方金融部门、市有关部门配合中央金融管理部门在沪机构完善多层次多元化的支付服务体系，推进境内外支付机构合作，推动境外支付工具在本市拓展应用场景，提升各类支付方式的便利性和包容性，为老年人、外籍来华人员等群体提供高效便捷的支付服务。
工作措施与目标分列核对
-/
def check_7d11432b70f0_37 : Rule :=
  ⟨"市地方金融部门、市有关部门配合中央金融管理部门在沪机构", ["完善"], "多层次多元化的支付服务体系，推进境内外支付机构合作，推动境外支付工具在本市拓展应用场景，提升各类支付方式的便利性和包容性，为老年人、外籍来华人员等群体提供高效便捷的支付服务"⟩
theorem rule_7d11432b70f0_37 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_37 e).1 = .recorded ↔
      check_7d11432b70f0_37.verbs ≠ [] ∧ e.scope check_7d11432b70f0_37.context = .yes ∧
      e.sameSubject check_7d11432b70f0_37.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_37.verbs, e.measure v check_7d11432b70f0_37.subject = .yes) ∧
    review check_7d11432b70f0_37 {e with outcome := f} = ((review check_7d11432b70f0_37 e).1, f check_7d11432b70f0_37.subject) :=
  ⟨recorded_iff check_7d11432b70f0_37 e, outcome_independent check_7d11432b70f0_37 e f⟩
example : tests check_7d11432b70f0_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四十条（节选）　市地方金融部门配合市有关部门支持金融机构、金融科技企业等参与城市算力基础设施、区块链基础设施、公共数据开放基础设施等建设。
工作措施与目标分列核对
-/
def check_7d11432b70f0_40 : Rule :=
  ⟨"市地方金融部门配合市有关部门", ["支持"], "金融机构、金融科技企业等参与城市算力基础设施、区块链基础设施、公共数据开放基础设施等建设"⟩
theorem rule_7d11432b70f0_40 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_40 e).1 = .recorded ↔
      check_7d11432b70f0_40.verbs ≠ [] ∧ e.scope check_7d11432b70f0_40.context = .yes ∧
      e.sameSubject check_7d11432b70f0_40.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_40.verbs, e.measure v check_7d11432b70f0_40.subject = .yes) ∧
    review check_7d11432b70f0_40 {e with outcome := f} = ((review check_7d11432b70f0_40 e).1, f check_7d11432b70f0_40.subject) :=
  ⟨recorded_iff check_7d11432b70f0_40 e, outcome_independent check_7d11432b70f0_40 e f⟩
example : tests check_7d11432b70f0_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四十三条（节选）　市数据、网信、地方金融等部门推动数据要素市场与金融市场联动发展，在中央金融管理部门的指导下，鼓励金融机构、金融基础设施运营机构、地方金融组织围绕数据资产提供融资、保险等服务。
工作措施与目标分列核对
-/
def check_7d11432b70f0_43 : Rule :=
  ⟨"市数据、网信、地方金融等部门", ["推动"], "数据要素市场与金融市场联动发展，在中央金融管理部门的指导下，鼓励金融机构、金融基础设施运营机构、地方金融组织围绕数据资产提供融资、保险等服务"⟩
theorem rule_7d11432b70f0_43 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_43 e).1 = .recorded ↔
      check_7d11432b70f0_43.verbs ≠ [] ∧ e.scope check_7d11432b70f0_43.context = .yes ∧
      e.sameSubject check_7d11432b70f0_43.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_43.verbs, e.measure v check_7d11432b70f0_43.subject = .yes) ∧
    review check_7d11432b70f0_43 {e with outcome := f} = ((review check_7d11432b70f0_43 e).1, f check_7d11432b70f0_43.subject) :=
  ⟨recorded_iff check_7d11432b70f0_43 e, outcome_independent check_7d11432b70f0_43 e f⟩
example : tests check_7d11432b70f0_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第五十七条（节选）　本市配合中央金融管理部门加强金融信用信息基础数据库建设，推进金融信用信息全面归集共享，深化公共信用信息在金融领域的共享应用。
工作措施与目标分列核对
-/
def check_7d11432b70f0_57 : Rule :=
  ⟨"本市配合中央金融管理部门", ["加强"], "金融信用信息基础数据库建设，推进金融信用信息全面归集共享，深化公共信用信息在金融领域的共享应用"⟩
theorem rule_7d11432b70f0_57 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_57 e).1 = .recorded ↔
      check_7d11432b70f0_57.verbs ≠ [] ∧ e.scope check_7d11432b70f0_57.context = .yes ∧
      e.sameSubject check_7d11432b70f0_57.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_57.verbs, e.measure v check_7d11432b70f0_57.subject = .yes) ∧
    review check_7d11432b70f0_57 {e with outcome := f} = ((review check_7d11432b70f0_57 e).1, f check_7d11432b70f0_57.subject) :=
  ⟨recorded_iff check_7d11432b70f0_57 e, outcome_independent check_7d11432b70f0_57 e f⟩
example : tests check_7d11432b70f0_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第六十二条（节选）　本市推进国际金融中心相关领域智库建设，支持智库加强前沿研究，提高智库决策咨询能力和国际影响力。
工作措施与目标分列核对
-/
def check_7d11432b70f0_62 : Rule :=
  ⟨"本市", ["推进"], "国际金融中心相关领域智库建设，支持智库加强前沿研究，提高智库决策咨询能力和国际影响力"⟩
theorem rule_7d11432b70f0_62 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_62 e).1 = .recorded ↔
      check_7d11432b70f0_62.verbs ≠ [] ∧ e.scope check_7d11432b70f0_62.context = .yes ∧
      e.sameSubject check_7d11432b70f0_62.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_62.verbs, e.measure v check_7d11432b70f0_62.subject = .yes) ∧
    review check_7d11432b70f0_62 {e with outcome := f} = ((review check_7d11432b70f0_62 e).1, f check_7d11432b70f0_62.subject) :=
  ⟨recorded_iff check_7d11432b70f0_62 e, outcome_independent check_7d11432b70f0_62 e f⟩
example : tests check_7d11432b70f0_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第六十三条（节选）　市司法行政、财政、审计、发展改革、经济信息化等部门制定政策措施，培育和引进专业服务机构，支持法律、会计、审计、评级服务、投资咨询、信息技术服务等专业服务机构在本市发展，提高国际化水平。
工作措施与目标分列核对
-/
def check_7d11432b70f0_63 : Rule :=
  ⟨"市司法行政、财政、审计、发展改革、经济信息化等部门", ["制定"], "政策措施，培育和引进专业服务机构，支持法律、会计、审计、评级服务、投资咨询、信息技术服务等专业服务机构在本市发展，提高国际化水平"⟩
theorem rule_7d11432b70f0_63 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_63 e).1 = .recorded ↔
      check_7d11432b70f0_63.verbs ≠ [] ∧ e.scope check_7d11432b70f0_63.context = .yes ∧
      e.sameSubject check_7d11432b70f0_63.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_63.verbs, e.measure v check_7d11432b70f0_63.subject = .yes) ∧
    review check_7d11432b70f0_63 {e with outcome := f} = ((review check_7d11432b70f0_63 e).1, f check_7d11432b70f0_63.subject) :=
  ⟨recorded_iff check_7d11432b70f0_63 e, outcome_independent check_7d11432b70f0_63 e f⟩
example : tests check_7d11432b70f0_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七条（节选）　数据专家委员会开展数据权益保护、数据流通利用、数据安全管理等方面的研究、评估，为本市数据发展和管理工作提供专业意见。
工作措施与目标分列核对
-/
def check_73ae098bb7c2_7 : Rule :=
  ⟨"数据专家委员会", ["开展"], "数据权益保护、数据流通利用、数据安全管理等方面的研究、评估，为本市数据发展和管理工作提供专业意见"⟩
theorem rule_73ae098bb7c2_7 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_7 e).1 = .recorded ↔
      check_73ae098bb7c2_7.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_7.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_7.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_7.verbs, e.measure v check_73ae098bb7c2_7.subject = .yes) ∧
    review check_73ae098bb7c2_7 {e with outcome := f} = ((review check_73ae098bb7c2_7 e).1, f check_73ae098bb7c2_7.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_7 e, outcome_independent check_73ae098bb7c2_7 e f⟩
example : tests check_73ae098bb7c2_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第八条（节选）　本市加强数字基础设施规划和布局，提升电子政务云、电子政务外网等的服务能力，建设新一代通信网络、数据中心、人工智能平台等重大基础设施，建立完善网络、存储、计算、安全等数字基础设施体系。
工作措施与目标分列核对
-/
def check_73ae098bb7c2_8 : Rule :=
  ⟨"本市", ["加强"], "数字基础设施规划和布局，提升电子政务云、电子政务外网等的服务能力，建设新一代通信网络、数据中心、人工智能平台等重大基础设施，建立完善网络、存储、计算、安全等数字基础设施体系"⟩
theorem rule_73ae098bb7c2_8 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_8 e).1 = .recorded ↔
      check_73ae098bb7c2_8.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_8.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_8.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_8.verbs, e.measure v check_73ae098bb7c2_8.subject = .yes) ∧
    review check_73ae098bb7c2_8 {e with outcome := f} = ((review check_73ae098bb7c2_8 e).1, f check_73ae098bb7c2_8.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_8 e, outcome_independent check_73ae098bb7c2_8 e f⟩
example : tests check_73ae098bb7c2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十九条（节选）　本市制定政策，培育数据要素市场主体，鼓励研发数据技术、推进数据应用，深度挖掘数据价值，通过实质性加工和创新性劳动形成数据产品和服务。
工作措施与目标分列核对
-/
def check_73ae098bb7c2_49 : Rule :=
  ⟨"本市", ["制定"], "政策，培育数据要素市场主体，鼓励研发数据技术、推进数据应用，深度挖掘数据价值，通过实质性加工和创新性劳动形成数据产品和服务"⟩
theorem rule_73ae098bb7c2_49 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_49 e).1 = .recorded ↔
      check_73ae098bb7c2_49.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_49.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_49.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_49.verbs, e.measure v check_73ae098bb7c2_49.subject = .yes) ∧
    review check_73ae098bb7c2_49 {e with outcome := f} = ((review check_73ae098bb7c2_49 e).1, f check_73ae098bb7c2_49.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_49 e, outcome_independent check_73ae098bb7c2_49 e f⟩
example : tests check_73ae098bb7c2_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第五十八条（节选）　本市支持数据资源开发和应用，发挥海量数据和丰富应用场景优势，鼓励和引导全社会参与经济、生活、治理等领域全面数字化转型，提升城市软实力。
工作措施与目标分列核对
-/
def check_73ae098bb7c2_58 : Rule :=
  ⟨"本市", ["支持"], "数据资源开发和应用，发挥海量数据和丰富应用场景优势，鼓励和引导全社会参与经济、生活、治理等领域全面数字化转型，提升城市软实力"⟩
theorem rule_73ae098bb7c2_58 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_58 e).1 = .recorded ↔
      check_73ae098bb7c2_58.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_58.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_58.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_58.verbs, e.measure v check_73ae098bb7c2_58.subject = .yes) ∧
    review check_73ae098bb7c2_58 {e with outcome := f} = ((review check_73ae098bb7c2_58 e).1, f check_73ae098bb7c2_58.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_58 e, outcome_independent check_73ae098bb7c2_58 e f⟩
example : tests check_73ae098bb7c2_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十一条（节选）　本市制定政策，支持网站、手机应用程序、智慧终端设施、各类公共服务设施面向残疾人和老年人开展适应性数字化改造。
工作措施与目标分列核对
-/
def check_73ae098bb7c2_61 : Rule :=
  ⟨"本市", ["制定"], "政策，支持网站、手机应用程序、智慧终端设施、各类公共服务设施面向残疾人和老年人开展适应性数字化改造"⟩
theorem rule_73ae098bb7c2_61 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_61 e).1 = .recorded ↔
      check_73ae098bb7c2_61.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_61.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_61.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_61.verbs, e.measure v check_73ae098bb7c2_61.subject = .yes) ∧
    review check_73ae098bb7c2_61 {e with outcome := f} = ((review check_73ae098bb7c2_61 e).1, f check_73ae098bb7c2_61.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_61 e, outcome_independent check_73ae098bb7c2_61 e f⟩
example : tests check_73ae098bb7c2_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第六条（节选）　本市加强数字化赋能无废城市建设，推动无废城市建设全领域、全要素数字化转型，运用大数据、物联网、人工智能、云计算、区块链等现代信息技术，提升无废城市建设数字化水平。
工作措施与目标分列核对
-/
def check_041a6a6c507b_6 : Rule :=
  ⟨"本市", ["加强"], "数字化赋能无废城市建设，推动无废城市建设全领域、全要素数字化转型，运用大数据、物联网、人工智能、云计算、区块链等现代信息技术，提升无废城市建设数字化水平"⟩
theorem rule_041a6a6c507b_6 (e : Evidence) (f : String → Fact) :
    ((review check_041a6a6c507b_6 e).1 = .recorded ↔
      check_041a6a6c507b_6.verbs ≠ [] ∧ e.scope check_041a6a6c507b_6.context = .yes ∧
      e.sameSubject check_041a6a6c507b_6.subject = .yes ∧
      ∀ v ∈ check_041a6a6c507b_6.verbs, e.measure v check_041a6a6c507b_6.subject = .yes) ∧
    review check_041a6a6c507b_6 {e with outcome := f} = ((review check_041a6a6c507b_6 e).1, f check_041a6a6c507b_6.subject) :=
  ⟨recorded_iff check_041a6a6c507b_6 e, outcome_independent check_041a6a6c507b_6 e f⟩
example : tests check_041a6a6c507b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第七条（节选）　本市支持无废城市建设方面的科学研究、技术开发、先进技术推广，鼓励开展绿色设计、再制造和固体废物智能化回收、精细化分拣、高值化利用等领域的关键核心技术攻关，推进产学研用深度融合，促进成果转化与推广应用。
工作措施与目标分列核对
-/
def check_041a6a6c507b_7 : Rule :=
  ⟨"本市", ["支持"], "无废城市建设方面的科学研究、技术开发、先进技术推广，鼓励开展绿色设计、再制造和固体废物智能化回收、精细化分拣、高值化利用等领域的关键核心技术攻关，推进产学研用深度融合，促进成果转化与推广应用"⟩
theorem rule_041a6a6c507b_7 (e : Evidence) (f : String → Fact) :
    ((review check_041a6a6c507b_7 e).1 = .recorded ↔
      check_041a6a6c507b_7.verbs ≠ [] ∧ e.scope check_041a6a6c507b_7.context = .yes ∧
      e.sameSubject check_041a6a6c507b_7.subject = .yes ∧
      ∀ v ∈ check_041a6a6c507b_7.verbs, e.measure v check_041a6a6c507b_7.subject = .yes) ∧
    review check_041a6a6c507b_7 {e with outcome := f} = ((review check_041a6a6c507b_7 e).1, f check_041a6a6c507b_7.subject) :=
  ⟨recorded_iff check_041a6a6c507b_7 e, outcome_independent check_041a6a6c507b_7 e f⟩
example : tests check_041a6a6c507b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十三条（节选）　本市发展康复辅助器具在社区的租赁服务，为有需求的群体提供基本保障类康复辅助器具和其他可供选择的多样化产品。
工作措施与目标分列核对
-/
def check_8ffd735b1987_63 : Rule :=
  ⟨"本市", ["发展"], "康复辅助器具在社区的租赁服务，为有需求的群体提供基本保障类康复辅助器具和其他可供选择的多样化产品"⟩
theorem rule_8ffd735b1987_63 (e : Evidence) (f : String → Fact) :
    ((review check_8ffd735b1987_63 e).1 = .recorded ↔
      check_8ffd735b1987_63.verbs ≠ [] ∧ e.scope check_8ffd735b1987_63.context = .yes ∧
      e.sameSubject check_8ffd735b1987_63.subject = .yes ∧
      ∀ v ∈ check_8ffd735b1987_63.verbs, e.measure v check_8ffd735b1987_63.subject = .yes) ∧
    review check_8ffd735b1987_63 {e with outcome := f} = ((review check_8ffd735b1987_63 e).1, f check_8ffd735b1987_63.subject) :=
  ⟨recorded_iff check_8ffd735b1987_63 e, outcome_independent check_8ffd735b1987_63 e f⟩
example : tests check_8ffd735b1987_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第二条（节选）　本市发挥进口博览会国际采购、投资促进、人文交流、开放合作的四大平台作用，赋能产业链、供应链建设，放大综合效应，推动实现国内国际双循环相互促进的新发展格局。
工作措施与目标分列核对
-/
def check_ef47906d77e0_2 : Rule :=
  ⟨"本市", ["发挥"], "进口博览会国际采购、投资促进、人文交流、开放合作的四大平台作用，赋能产业链、供应链建设，放大综合效应，推动实现国内国际双循环相互促进的新发展格局"⟩
theorem rule_ef47906d77e0_2 (e : Evidence) (f : String → Fact) :
    ((review check_ef47906d77e0_2 e).1 = .recorded ↔
      check_ef47906d77e0_2.verbs ≠ [] ∧ e.scope check_ef47906d77e0_2.context = .yes ∧
      e.sameSubject check_ef47906d77e0_2.subject = .yes ∧
      ∀ v ∈ check_ef47906d77e0_2.verbs, e.measure v check_ef47906d77e0_2.subject = .yes) ∧
    review check_ef47906d77e0_2 {e with outcome := f} = ((review check_ef47906d77e0_2 e).1, f check_ef47906d77e0_2.subject) :=
  ⟨recorded_iff check_ef47906d77e0_2 e, outcome_independent check_ef47906d77e0_2 e f⟩
example : tests check_ef47906d77e0_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第二十七条（节选）　本市加强进口博览会的知识产权保护，推动全球新产品、新服务、新技术在进口博览会首发、首展。
工作措施与目标分列核对
-/
def check_ef47906d77e0_27 : Rule :=
  ⟨"本市", ["加强"], "进口博览会的知识产权保护，推动全球新产品、新服务、新技术在进口博览会首发、首展"⟩
theorem rule_ef47906d77e0_27 (e : Evidence) (f : String → Fact) :
    ((review check_ef47906d77e0_27 e).1 = .recorded ↔
      check_ef47906d77e0_27.verbs ≠ [] ∧ e.scope check_ef47906d77e0_27.context = .yes ∧
      e.sameSubject check_ef47906d77e0_27.subject = .yes ∧
      ∀ v ∈ check_ef47906d77e0_27.verbs, e.measure v check_ef47906d77e0_27.subject = .yes) ∧
    review check_ef47906d77e0_27 {e with outcome := f} = ((review check_ef47906d77e0_27 e).1, f check_ef47906d77e0_27.subject) :=
  ⟨recorded_iff check_ef47906d77e0_27 e, outcome_independent check_ef47906d77e0_27 e f⟩
example : tests check_ef47906d77e0_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第三十一条（节选）　本市鼓励具有国内国际资源配置能力的贸易主体和贸易型总部集聚，支持进口博览会参展单位在本市设立贸易机构。
工作措施与目标分列核对
-/
def check_ef47906d77e0_31 : Rule :=
  ⟨"本市", ["鼓励"], "具有国内国际资源配置能力的贸易主体和贸易型总部集聚，支持进口博览会参展单位在本市设立贸易机构"⟩
theorem rule_ef47906d77e0_31 (e : Evidence) (f : String → Fact) :
    ((review check_ef47906d77e0_31 e).1 = .recorded ↔
      check_ef47906d77e0_31.verbs ≠ [] ∧ e.scope check_ef47906d77e0_31.context = .yes ∧
      e.sameSubject check_ef47906d77e0_31.subject = .yes ∧
      ∀ v ∈ check_ef47906d77e0_31.verbs, e.measure v check_ef47906d77e0_31.subject = .yes) ∧
    review check_ef47906d77e0_31 {e with outcome := f} = ((review check_ef47906d77e0_31 e).1, f check_ef47906d77e0_31.subject) :=
  ⟨recorded_iff check_ef47906d77e0_31 e, outcome_independent check_ef47906d77e0_31 e f⟩
example : tests check_ef47906d77e0_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第三十九条（节选）　本市发挥进口博览会开放窗口、门户联通功能，为长三角地区对接国际市场提供渠道和服务。
工作措施与目标分列核对
-/
def check_ef47906d77e0_39 : Rule :=
  ⟨"本市", ["发挥"], "进口博览会开放窗口、门户联通功能，为长三角地区对接国际市场提供渠道和服务"⟩
theorem rule_ef47906d77e0_39 (e : Evidence) (f : String → Fact) :
    ((review check_ef47906d77e0_39 e).1 = .recorded ↔
      check_ef47906d77e0_39.verbs ≠ [] ∧ e.scope check_ef47906d77e0_39.context = .yes ∧
      e.sameSubject check_ef47906d77e0_39.subject = .yes ∧
      ∀ v ∈ check_ef47906d77e0_39.verbs, e.measure v check_ef47906d77e0_39.subject = .yes) ∧
    review check_ef47906d77e0_39 {e with outcome := f} = ((review check_ef47906d77e0_39 e).1, f check_ef47906d77e0_39.subject) :=
  ⟨recorded_iff check_ef47906d77e0_39 e, outcome_independent check_ef47906d77e0_39 e f⟩
example : tests check_ef47906d77e0_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第三十五条（节选）　机关事务管理部门与相关部门建立健全机关运行保障协同配合机制和信息共享机制，统一政策标准，统筹资源调配。
工作措施与目标分列核对
-/
def check_374ee63cd649_35 : Rule :=
  ⟨"机关事务管理部门与相关部门", ["建立"], "健全机关运行保障协同配合机制和信息共享机制，统一政策标准，统筹资源调配"⟩
theorem rule_374ee63cd649_35 (e : Evidence) (f : String → Fact) :
    ((review check_374ee63cd649_35 e).1 = .recorded ↔
      check_374ee63cd649_35.verbs ≠ [] ∧ e.scope check_374ee63cd649_35.context = .yes ∧
      e.sameSubject check_374ee63cd649_35.subject = .yes ∧
      ∀ v ∈ check_374ee63cd649_35.verbs, e.measure v check_374ee63cd649_35.subject = .yes) ∧
    review check_374ee63cd649_35 {e with outcome := f} = ((review check_374ee63cd649_35 e).1, f check_374ee63cd649_35.subject) :=
  ⟨recorded_iff check_374ee63cd649_35 e, outcome_independent check_374ee63cd649_35 e f⟩
example : tests check_374ee63cd649_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十六条（节选）　本市推动长江三角洲区域档案利用服务合作，建立服务联动机制，构建一体化发展标准体系和服务平台，推进区域档案利用服务便利化。
工作措施与目标分列核对
-/
def check_d5645e67f5b6_36 : Rule :=
  ⟨"本市", ["推动"], "长江三角洲区域档案利用服务合作，建立服务联动机制，构建一体化发展标准体系和服务平台，推进区域档案利用服务便利化"⟩
theorem rule_d5645e67f5b6_36 (e : Evidence) (f : String → Fact) :
    ((review check_d5645e67f5b6_36 e).1 = .recorded ↔
      check_d5645e67f5b6_36.verbs ≠ [] ∧ e.scope check_d5645e67f5b6_36.context = .yes ∧
      e.sameSubject check_d5645e67f5b6_36.subject = .yes ∧
      ∀ v ∈ check_d5645e67f5b6_36.verbs, e.measure v check_d5645e67f5b6_36.subject = .yes) ∧
    review check_d5645e67f5b6_36 {e with outcome := f} = ((review check_d5645e67f5b6_36 e).1, f check_d5645e67f5b6_36.subject) :=
  ⟨recorded_iff check_d5645e67f5b6_36 e, outcome_independent check_d5645e67f5b6_36 e f⟩
example : tests check_d5645e67f5b6_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十一条（节选）　鼓励其他档案馆和档案保管单位向社会公布所保管的红色档案。
工作措施与目标分列核对
-/
def check_d5645e67f5b6_41 : Rule :=
  ⟨"", ["鼓励"], "其他档案馆和档案保管单位向社会公布所保管的红色档案"⟩
theorem rule_d5645e67f5b6_41 (e : Evidence) (f : String → Fact) :
    ((review check_d5645e67f5b6_41 e).1 = .recorded ↔
      check_d5645e67f5b6_41.verbs ≠ [] ∧ e.scope check_d5645e67f5b6_41.context = .yes ∧
      e.sameSubject check_d5645e67f5b6_41.subject = .yes ∧
      ∀ v ∈ check_d5645e67f5b6_41.verbs, e.measure v check_d5645e67f5b6_41.subject = .yes) ∧
    review check_d5645e67f5b6_41 {e with outcome := f} = ((review check_d5645e67f5b6_41 e).1, f check_d5645e67f5b6_41.subject) :=
  ⟨recorded_iff check_d5645e67f5b6_41 e, outcome_independent check_d5645e67f5b6_41 e f⟩
example : tests check_d5645e67f5b6_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七条（节选）　本市引导民营经济组织参与京津冀、粤港澳等国家区域协调发展战略，鼓励民营经济组织积极参与对口协作、对口支援、对口合作，促进区域协同发展。
工作措施与目标分列核对
-/
def check_c452535b2b0c_7 : Rule :=
  ⟨"本市", ["引导"], "民营经济组织参与京津冀、粤港澳等国家区域协调发展战略，鼓励民营经济组织积极参与对口协作、对口支援、对口合作，促进区域协同发展"⟩
theorem rule_c452535b2b0c_7 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_7 e).1 = .recorded ↔
      check_c452535b2b0c_7.verbs ≠ [] ∧ e.scope check_c452535b2b0c_7.context = .yes ∧
      e.sameSubject check_c452535b2b0c_7.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_7.verbs, e.measure v check_c452535b2b0c_7.subject = .yes) ∧
    review check_c452535b2b0c_7 {e with outcome := f} = ((review check_c452535b2b0c_7 e).1, f check_c452535b2b0c_7.subject) :=
  ⟨recorded_iff check_c452535b2b0c_7 e, outcome_independent check_c452535b2b0c_7 e f⟩
example : tests check_c452535b2b0c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八条（节选）　本市加强对民营经济组织及其经营者先进事迹的宣传报道，支持民营经济组织及其经营者参与评选表彰，引导形成尊重劳动、尊重创造、尊重企业家的社会环境，营造全社会关心、支持、促进民营经济发展的良好氛围。
工作措施与目标分列核对
-/
def check_c452535b2b0c_8 : Rule :=
  ⟨"本市", ["加强"], "对民营经济组织及其经营者先进事迹的宣传报道，支持民营经济组织及其经营者参与评选表彰，引导形成尊重劳动、尊重创造、尊重企业家的社会环境，营造全社会关心、支持、促进民营经济发展的良好氛围"⟩
theorem rule_c452535b2b0c_8 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_8 e).1 = .recorded ↔
      check_c452535b2b0c_8.verbs ≠ [] ∧ e.scope check_c452535b2b0c_8.context = .yes ∧
      e.sameSubject check_c452535b2b0c_8.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_8.verbs, e.measure v check_c452535b2b0c_8.subject = .yes) ∧
    review check_c452535b2b0c_8 {e with outcome := f} = ((review check_c452535b2b0c_8 e).1, f check_c452535b2b0c_8.subject) :=
  ⟨recorded_iff check_c452535b2b0c_8 e, outcome_independent check_c452535b2b0c_8 e f⟩
example : tests check_c452535b2b0c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十条（节选）　本市依法落实民营经济统计制度，对民营经济发展情况进行统计分析，定期发布有关信息。
工作措施与目标分列核对
-/
def check_c452535b2b0c_10 : Rule :=
  ⟨"本市依法", ["落实"], "民营经济统计制度，对民营经济发展情况进行统计分析，定期发布有关信息"⟩
theorem rule_c452535b2b0c_10 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_10 e).1 = .recorded ↔
      check_c452535b2b0c_10.verbs ≠ [] ∧ e.scope check_c452535b2b0c_10.context = .yes ∧
      e.sameSubject check_c452535b2b0c_10.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_10.verbs, e.measure v check_c452535b2b0c_10.subject = .yes) ∧
    review check_c452535b2b0c_10 {e with outcome := f} = ((review check_c452535b2b0c_10 e).1, f check_c452535b2b0c_10.subject) :=
  ⟨recorded_iff check_c452535b2b0c_10 e, outcome_independent check_c452535b2b0c_10 e f⟩
example : tests check_c452535b2b0c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十五条（节选）　本市依法保障各类经济组织公平参与政府采购、招标投标等活动。
工作措施与目标分列核对
-/
def check_c452535b2b0c_15 : Rule :=
  ⟨"本市依法", ["保障"], "各类经济组织公平参与政府采购、招标投标等活动"⟩
theorem rule_c452535b2b0c_15 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_15 e).1 = .recorded ↔
      check_c452535b2b0c_15.verbs ≠ [] ∧ e.scope check_c452535b2b0c_15.context = .yes ∧
      e.sameSubject check_c452535b2b0c_15.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_15.verbs, e.measure v check_c452535b2b0c_15.subject = .yes) ∧
    review check_c452535b2b0c_15 {e with outcome := f} = ((review check_c452535b2b0c_15 e).1, f check_c452535b2b0c_15.subject) :=
  ⟨recorded_iff check_c452535b2b0c_15 e, outcome_independent check_c452535b2b0c_15 e f⟩
example : tests check_c452535b2b0c_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十六条（节选）　鼓励银行业金融机构加大首贷、信用贷支持力度，推进无缝续贷、无还本续贷增量扩面。
工作措施与目标分列核对
-/
def check_c452535b2b0c_26 : Rule :=
  ⟨"", ["鼓励"], "银行业金融机构加大首贷、信用贷支持力度，推进无缝续贷、无还本续贷增量扩面"⟩
theorem rule_c452535b2b0c_26 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_26 e).1 = .recorded ↔
      check_c452535b2b0c_26.verbs ≠ [] ∧ e.scope check_c452535b2b0c_26.context = .yes ∧
      e.sameSubject check_c452535b2b0c_26.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_26.verbs, e.measure v check_c452535b2b0c_26.subject = .yes) ∧
    review check_c452535b2b0c_26 {e with outcome := f} = ((review check_c452535b2b0c_26 e).1, f check_c452535b2b0c_26.subject) :=
  ⟨recorded_iff check_c452535b2b0c_26 e, outcome_independent check_c452535b2b0c_26 e f⟩
example : tests check_c452535b2b0c_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十五条（节选）　本市加大政府采购创新产品力度，发挥首台（套）保险补偿机制作用，支持民营经济组织创新产品迭代应用。
工作措施与目标分列核对
-/
def check_c452535b2b0c_35 : Rule :=
  ⟨"本市", ["加大"], "政府采购创新产品力度，发挥首台（套）保险补偿机制作用，支持民营经济组织创新产品迭代应用"⟩
theorem rule_c452535b2b0c_35 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_35 e).1 = .recorded ↔
      check_c452535b2b0c_35.verbs ≠ [] ∧ e.scope check_c452535b2b0c_35.context = .yes ∧
      e.sameSubject check_c452535b2b0c_35.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_35.verbs, e.measure v check_c452535b2b0c_35.subject = .yes) ∧
    review check_c452535b2b0c_35 {e with outcome := f} = ((review check_c452535b2b0c_35 e).1, f check_c452535b2b0c_35.subject) :=
  ⟨recorded_iff check_c452535b2b0c_35 e, outcome_independent check_c452535b2b0c_35 e f⟩
example : tests check_c452535b2b0c_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第四十三条（节选）　鼓励民营经济组织在提升高端航运服务水平、智慧绿色航运发展中发挥作用，支持民营经济组织参与构建航运物流产业链，创新航运物流商业模式和服务模式，提升航运物流的效率和服务水平。
工作措施与目标分列核对
-/
def check_c452535b2b0c_43 : Rule :=
  ⟨"", ["鼓励"], "民营经济组织在提升高端航运服务水平、智慧绿色航运发展中发挥作用，支持民营经济组织参与构建航运物流产业链，创新航运物流商业模式和服务模式，提升航运物流的效率和服务水平"⟩
theorem rule_c452535b2b0c_43 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_43 e).1 = .recorded ↔
      check_c452535b2b0c_43.verbs ≠ [] ∧ e.scope check_c452535b2b0c_43.context = .yes ∧
      e.sameSubject check_c452535b2b0c_43.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_43.verbs, e.measure v check_c452535b2b0c_43.subject = .yes) ∧
    review check_c452535b2b0c_43 {e with outcome := f} = ((review check_c452535b2b0c_43 e).1, f check_c452535b2b0c_43.subject) :=
  ⟨recorded_iff check_c452535b2b0c_43 e, outcome_independent check_c452535b2b0c_43 e f⟩
example : tests check_c452535b2b0c_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第五十七条（节选）　本市各级人民政府及其有关部门建立畅通有效的政企沟通机制，及时听取包括民营经济组织在内各类经济组织的意见建议，解决其反映的合理问题。
工作措施与目标分列核对
-/
def check_c452535b2b0c_57 : Rule :=
  ⟨"本市各级人民政府及其有关部门", ["建立"], "畅通有效的政企沟通机制，及时听取包括民营经济组织在内各类经济组织的意见建议，解决其反映的合理问题"⟩
theorem rule_c452535b2b0c_57 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_57 e).1 = .recorded ↔
      check_c452535b2b0c_57.verbs ≠ [] ∧ e.scope check_c452535b2b0c_57.context = .yes ∧
      e.sameSubject check_c452535b2b0c_57.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_57.verbs, e.measure v check_c452535b2b0c_57.subject = .yes) ∧
    review check_c452535b2b0c_57 {e with outcome := f} = ((review check_c452535b2b0c_57 e).1, f check_c452535b2b0c_57.subject) :=
  ⟨recorded_iff check_c452535b2b0c_57 e, outcome_independent check_c452535b2b0c_57 e f⟩
example : tests check_c452535b2b0c_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第七条（节选）　气象主管机构和科技、经济信息化、教育、数据等部门支持高等学校、科研院所、企业事业单位、社会组织推进气象人才高地建设，开展气象科学基础研究和应用研究，开发气象大模型等技术产品，促进气象科学技术成果的应用与推广。
工作措施与目标分列核对
-/
def check_3d1bc764b829_7 : Rule :=
  ⟨"气象主管机构和科技、经济信息化、教育、数据等部门", ["支持"], "高等学校、科研院所、企业事业单位、社会组织推进气象人才高地建设，开展气象科学基础研究和应用研究，开发气象大模型等技术产品，促进气象科学技术成果的应用与推广"⟩
theorem rule_3d1bc764b829_7 (e : Evidence) (f : String → Fact) :
    ((review check_3d1bc764b829_7 e).1 = .recorded ↔
      check_3d1bc764b829_7.verbs ≠ [] ∧ e.scope check_3d1bc764b829_7.context = .yes ∧
      e.sameSubject check_3d1bc764b829_7.subject = .yes ∧
      ∀ v ∈ check_3d1bc764b829_7.verbs, e.measure v check_3d1bc764b829_7.subject = .yes) ∧
    review check_3d1bc764b829_7 {e with outcome := f} = ((review check_3d1bc764b829_7 e).1, f check_3d1bc764b829_7.subject) :=
  ⟨recorded_iff check_3d1bc764b829_7 e, outcome_independent check_3d1bc764b829_7 e f⟩
example : tests check_3d1bc764b829_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十一条（节选）　本市促进公共气象数据开放和应用，支持公共气象数据产品服务创新，推动公共气象数据在工业制造、现代农业、商贸流通、交通运输、文化旅游、金融服务等场景下的融合应用。
工作措施与目标分列核对
-/
def check_3d1bc764b829_31 : Rule :=
  ⟨"本市", ["促进"], "公共气象数据开放和应用，支持公共气象数据产品服务创新，推动公共气象数据在工业制造、现代农业、商贸流通、交通运输、文化旅游、金融服务等场景下的融合应用"⟩
theorem rule_3d1bc764b829_31 (e : Evidence) (f : String → Fact) :
    ((review check_3d1bc764b829_31 e).1 = .recorded ↔
      check_3d1bc764b829_31.verbs ≠ [] ∧ e.scope check_3d1bc764b829_31.context = .yes ∧
      e.sameSubject check_3d1bc764b829_31.subject = .yes ∧
      ∀ v ∈ check_3d1bc764b829_31.verbs, e.measure v check_3d1bc764b829_31.subject = .yes) ∧
    review check_3d1bc764b829_31 {e with outcome := f} = ((review check_3d1bc764b829_31 e).1, f check_3d1bc764b829_31.subject) :=
  ⟨recorded_iff check_3d1bc764b829_31 e, outcome_independent check_3d1bc764b829_31 e f⟩
example : tests check_3d1bc764b829_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十六条（节选）　本市推动水上搜救基地和站点、水上搜救力量与长江三角洲区域相关省、市有关部门共享。
工作措施与目标分列核对
-/
def check_c2f81e80b2e6_36 : Rule :=
  ⟨"本市", ["推动"], "水上搜救基地和站点、水上搜救力量与长江三角洲区域相关省、市有关部门共享"⟩
theorem rule_c2f81e80b2e6_36 (e : Evidence) (f : String → Fact) :
    ((review check_c2f81e80b2e6_36 e).1 = .recorded ↔
      check_c2f81e80b2e6_36.verbs ≠ [] ∧ e.scope check_c2f81e80b2e6_36.context = .yes ∧
      e.sameSubject check_c2f81e80b2e6_36.subject = .yes ∧
      ∀ v ∈ check_c2f81e80b2e6_36.verbs, e.measure v check_c2f81e80b2e6_36.subject = .yes) ∧
    review check_c2f81e80b2e6_36 {e with outcome := f} = ((review check_c2f81e80b2e6_36 e).1, f check_c2f81e80b2e6_36.subject) :=
  ⟨recorded_iff check_c2f81e80b2e6_36 e, outcome_independent check_c2f81e80b2e6_36 e f⟩
example : tests check_c2f81e80b2e6_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第十八条（节选）　鼓励法律援助机构按照案件类别和法律援助人员专业领域等，对法律援助人员实施分类储备，并加强对法律援助人员的业务指导和培训，提升法律援助人员专业化水平。
工作措施与目标分列核对
-/
def check_3d46e120560d_18 : Rule :=
  ⟨"", ["鼓励"], "法律援助机构按照案件类别和法律援助人员专业领域等，对法律援助人员实施分类储备，并加强对法律援助人员的业务指导和培训，提升法律援助人员专业化水平"⟩
theorem rule_3d46e120560d_18 (e : Evidence) (f : String → Fact) :
    ((review check_3d46e120560d_18 e).1 = .recorded ↔
      check_3d46e120560d_18.verbs ≠ [] ∧ e.scope check_3d46e120560d_18.context = .yes ∧
      e.sameSubject check_3d46e120560d_18.subject = .yes ∧
      ∀ v ∈ check_3d46e120560d_18.verbs, e.measure v check_3d46e120560d_18.subject = .yes) ∧
    review check_3d46e120560d_18 {e with outcome := f} = ((review check_3d46e120560d_18 e).1, f check_3d46e120560d_18.subject) :=
  ⟨recorded_iff check_3d46e120560d_18 e, outcome_independent check_3d46e120560d_18 e f⟩
example : tests check_3d46e120560d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第六十九条（节选）　本市加强市场秩序、商品和服务质量、知识产权保护等领域的综合监管和治理。
工作措施与目标分列核对
-/
def check_f4f5dee5a30b_69 : Rule :=
  ⟨"本市", ["加强"], "市场秩序、商品和服务质量、知识产权保护等领域的综合监管和治理"⟩
theorem rule_f4f5dee5a30b_69 (e : Evidence) (f : String → Fact) :
    ((review check_f4f5dee5a30b_69 e).1 = .recorded ↔
      check_f4f5dee5a30b_69.verbs ≠ [] ∧ e.scope check_f4f5dee5a30b_69.context = .yes ∧
      e.sameSubject check_f4f5dee5a30b_69.subject = .yes ∧
      ∀ v ∈ check_f4f5dee5a30b_69.verbs, e.measure v check_f4f5dee5a30b_69.subject = .yes) ∧
    review check_f4f5dee5a30b_69 {e with outcome := f} = ((review check_f4f5dee5a30b_69 e).1, f check_f4f5dee5a30b_69.subject) :=
  ⟨recorded_iff check_f4f5dee5a30b_69 e, outcome_independent check_f4f5dee5a30b_69 e f⟩
example : tests check_f4f5dee5a30b_69 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第七十条（节选）　本市优化城市商业设施布局，统筹大型商业设施和社区商业设施建设，以城市更新促进功能更新，提升消费便利度。
工作措施与目标分列核对
-/
def check_f4f5dee5a30b_70 : Rule :=
  ⟨"本市", ["优化"], "城市商业设施布局，统筹大型商业设施和社区商业设施建设，以城市更新促进功能更新，提升消费便利度"⟩
theorem rule_f4f5dee5a30b_70 (e : Evidence) (f : String → Fact) :
    ((review check_f4f5dee5a30b_70 e).1 = .recorded ↔
      check_f4f5dee5a30b_70.verbs ≠ [] ∧ e.scope check_f4f5dee5a30b_70.context = .yes ∧
      e.sameSubject check_f4f5dee5a30b_70.subject = .yes ∧
      ∀ v ∈ check_f4f5dee5a30b_70.verbs, e.measure v check_f4f5dee5a30b_70.subject = .yes) ∧
    review check_f4f5dee5a30b_70 {e with outcome := f} = ((review check_f4f5dee5a30b_70 e).1, f check_f4f5dee5a30b_70.subject) :=
  ⟨recorded_iff check_f4f5dee5a30b_70 e, outcome_independent check_f4f5dee5a30b_70 e f⟩
example : tests check_f4f5dee5a30b_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十八条（节选）　鼓励在开发区内设立创业投资公司，支持新兴技术创新发明项目的投入生产。
工作措施与目标分列核对
-/
def check_572b20767c6d_18 : Rule :=
  ⟨"", ["鼓励"], "在开发区内设立创业投资公司，支持新兴技术创新发明项目的投入生产"⟩
theorem rule_572b20767c6d_18 (e : Evidence) (f : String → Fact) :
    ((review check_572b20767c6d_18 e).1 = .recorded ↔
      check_572b20767c6d_18.verbs ≠ [] ∧ e.scope check_572b20767c6d_18.context = .yes ∧
      e.sameSubject check_572b20767c6d_18.subject = .yes ∧
      ∀ v ∈ check_572b20767c6d_18.verbs, e.measure v check_572b20767c6d_18.subject = .yes) ∧
    review check_572b20767c6d_18 {e with outcome := f} = ((review check_572b20767c6d_18 e).1, f check_572b20767c6d_18.subject) :=
  ⟨recorded_iff check_572b20767c6d_18 e, outcome_independent check_572b20767c6d_18 e f⟩
example : tests check_572b20767c6d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三十三条（节选）　鼓励市民建立健康自我管理小组，开展同伴健康教育和支持活动。
工作措施与目标分列核对
-/
def check_998b11a0c8b4_33 : Rule :=
  ⟨"", ["鼓励"], "市民建立健康自我管理小组，开展同伴健康教育和支持活动"⟩
theorem rule_998b11a0c8b4_33 (e : Evidence) (f : String → Fact) :
    ((review check_998b11a0c8b4_33 e).1 = .recorded ↔
      check_998b11a0c8b4_33.verbs ≠ [] ∧ e.scope check_998b11a0c8b4_33.context = .yes ∧
      e.sameSubject check_998b11a0c8b4_33.subject = .yes ∧
      ∀ v ∈ check_998b11a0c8b4_33.verbs, e.measure v check_998b11a0c8b4_33.subject = .yes) ∧
    review check_998b11a0c8b4_33 {e with outcome := f} = ((review check_998b11a0c8b4_33 e).1, f check_998b11a0c8b4_33.subject) :=
  ⟨recorded_iff check_998b11a0c8b4_33 e, outcome_independent check_998b11a0c8b4_33 e f⟩
example : tests check_998b11a0c8b4_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三十七条（节选）　本市推进健康服务和健康产业融合发展，完善健康产业发展政策，促进新技术、新产品、新模式在健康服务领域的应用，提供多样化、差异化、个性化健康服务。
工作措施与目标分列核对
-/
def check_998b11a0c8b4_37 : Rule :=
  ⟨"本市", ["推进"], "健康服务和健康产业融合发展，完善健康产业发展政策，促进新技术、新产品、新模式在健康服务领域的应用，提供多样化、差异化、个性化健康服务"⟩
theorem rule_998b11a0c8b4_37 (e : Evidence) (f : String → Fact) :
    ((review check_998b11a0c8b4_37 e).1 = .recorded ↔
      check_998b11a0c8b4_37.verbs ≠ [] ∧ e.scope check_998b11a0c8b4_37.context = .yes ∧
      e.sameSubject check_998b11a0c8b4_37.subject = .yes ∧
      ∀ v ∈ check_998b11a0c8b4_37.verbs, e.measure v check_998b11a0c8b4_37.subject = .yes) ∧
    review check_998b11a0c8b4_37 {e with outcome := f} = ((review check_998b11a0c8b4_37 e).1, f check_998b11a0c8b4_37.subject) :=
  ⟨recorded_iff check_998b11a0c8b4_37 e, outcome_independent check_998b11a0c8b4_37 e f⟩
example : tests check_998b11a0c8b4_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第十八条（节选）　本市加快推进知识产权领域信用体系建设，建立健全知识产权领域信息归集、信用评价和失信惩戒机制。
工作措施与目标分列核对
-/
def check_e20ebd3c05f8_18 : Rule :=
  ⟨"本市", ["加快"], "推进知识产权领域信用体系建设，建立健全知识产权领域信息归集、信用评价和失信惩戒机制"⟩
theorem rule_e20ebd3c05f8_18 (e : Evidence) (f : String → Fact) :
    ((review check_e20ebd3c05f8_18 e).1 = .recorded ↔
      check_e20ebd3c05f8_18.verbs ≠ [] ∧ e.scope check_e20ebd3c05f8_18.context = .yes ∧
      e.sameSubject check_e20ebd3c05f8_18.subject = .yes ∧
      ∀ v ∈ check_e20ebd3c05f8_18.verbs, e.measure v check_e20ebd3c05f8_18.subject = .yes) ∧
    review check_e20ebd3c05f8_18 {e with outcome := f} = ((review check_e20ebd3c05f8_18 e).1, f check_e20ebd3c05f8_18.subject) :=
  ⟨recorded_iff check_e20ebd3c05f8_18 e, outcome_independent check_e20ebd3c05f8_18 e f⟩
example : tests check_e20ebd3c05f8_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第二十六条（节选）　本市鼓励设立区域性和行业性人民调解组织，鼓励社会组织和公民参与人民调解工作，鼓励当事人通过调解方式解决各类矛盾纠纷。
工作措施与目标分列核对
-/
def check_b665fd80fd95_26 : Rule :=
  ⟨"本市", ["鼓励"], "设立区域性和行业性人民调解组织，鼓励社会组织和公民参与人民调解工作，鼓励当事人通过调解方式解决各类矛盾纠纷"⟩
theorem rule_b665fd80fd95_26 (e : Evidence) (f : String → Fact) :
    ((review check_b665fd80fd95_26 e).1 = .recorded ↔
      check_b665fd80fd95_26.verbs ≠ [] ∧ e.scope check_b665fd80fd95_26.context = .yes ∧
      e.sameSubject check_b665fd80fd95_26.subject = .yes ∧
      ∀ v ∈ check_b665fd80fd95_26.verbs, e.measure v check_b665fd80fd95_26.subject = .yes) ∧
    review check_b665fd80fd95_26 {e with outcome := f} = ((review check_b665fd80fd95_26 e).1, f check_b665fd80fd95_26.subject) :=
  ⟨recorded_iff check_b665fd80fd95_26 e, outcome_independent check_b665fd80fd95_26 e f⟩
example : tests check_b665fd80fd95_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十五条（节选）　鼓励和组织志愿者根据社区特点和实际需求，参与社区公共文化服务。
两项措施逐项核对
-/
def check_4634fbdddd88_25 : Rule :=
  ⟨"", ["鼓励", "组织"], "志愿者根据社区特点和实际需求，参与社区公共文化服务"⟩
theorem rule_4634fbdddd88_25 (e : Evidence) (f : String → Fact) :
    ((review check_4634fbdddd88_25 e).1 = .recorded ↔
      check_4634fbdddd88_25.verbs ≠ [] ∧ e.scope check_4634fbdddd88_25.context = .yes ∧
      e.sameSubject check_4634fbdddd88_25.subject = .yes ∧
      ∀ v ∈ check_4634fbdddd88_25.verbs, e.measure v check_4634fbdddd88_25.subject = .yes) ∧
    review check_4634fbdddd88_25 {e with outcome := f} = ((review check_4634fbdddd88_25 e).1, f check_4634fbdddd88_25.subject) :=
  ⟨recorded_iff check_4634fbdddd88_25 e, outcome_independent check_4634fbdddd88_25 e f⟩
example : tests check_4634fbdddd88_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第六条（节选）　鼓励社会力量依法设立科学技术奖项，对在科学技术进步活动中做出贡献的组织和个人给予奖励。
工作措施与目标分列核对
-/
def check_c4b09f2502ad_6 : Rule :=
  ⟨"", ["鼓励"], "社会力量依法设立科学技术奖项，对在科学技术进步活动中做出贡献的组织和个人给予奖励"⟩
theorem rule_c4b09f2502ad_6 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_6 e).1 = .recorded ↔
      check_c4b09f2502ad_6.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_6.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_6.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_6.verbs, e.measure v check_c4b09f2502ad_6.subject = .yes) ∧
    review check_c4b09f2502ad_6 {e with outcome := f} = ((review check_c4b09f2502ad_6 e).1, f check_c4b09f2502ad_6.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_6 e, outcome_independent check_c4b09f2502ad_6 e f⟩
example : tests check_c4b09f2502ad_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第七条（节选）　本市制定和实施知识产权强市建设纲要，促进知识产权创造、保护和运用，激励科技创新。
两项措施逐项核对
-/
def check_c4b09f2502ad_7 : Rule :=
  ⟨"本市", ["制定", "实施"], "知识产权强市建设纲要，促进知识产权创造、保护和运用，激励科技创新"⟩
theorem rule_c4b09f2502ad_7 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_7 e).1 = .recorded ↔
      check_c4b09f2502ad_7.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_7.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_7.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_7.verbs, e.measure v check_c4b09f2502ad_7.subject = .yes) ∧
    review check_c4b09f2502ad_7 {e with outcome := f} = ((review check_c4b09f2502ad_7 e).1, f check_c4b09f2502ad_7.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_7 e, outcome_independent check_c4b09f2502ad_7 e f⟩
example : tests check_c4b09f2502ad_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十条（节选）　本市完善符合基础研究规律的管理体制和科研组织管理评价体系。
工作措施与目标分列核对
-/
def check_c4b09f2502ad_10 : Rule :=
  ⟨"本市", ["完善"], "符合基础研究规律的管理体制和科研组织管理评价体系"⟩
theorem rule_c4b09f2502ad_10 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_10 e).1 = .recorded ↔
      check_c4b09f2502ad_10.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_10.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_10.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_10.verbs, e.measure v check_c4b09f2502ad_10.subject = .yes) ∧
    review check_c4b09f2502ad_10 {e with outcome := f} = ((review check_c4b09f2502ad_10 e).1, f check_c4b09f2502ad_10.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_10 e, outcome_independent check_c4b09f2502ad_10 e f⟩
example : tests check_c4b09f2502ad_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十六条（节选）　本市推动形成以企业为主体，科学技术研究开发机构、高等学校以及其他相关专业服务机构高效协同的创新体系，推动创新链产业链深度融合。
工作措施与目标分列核对
-/
def check_c4b09f2502ad_16 : Rule :=
  ⟨"本市", ["推动"], "形成以企业为主体，科学技术研究开发机构、高等学校以及其他相关专业服务机构高效协同的创新体系，推动创新链产业链深度融合"⟩
theorem rule_c4b09f2502ad_16 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_16 e).1 = .recorded ↔
      check_c4b09f2502ad_16.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_16.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_16.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_16.verbs, e.measure v check_c4b09f2502ad_16.subject = .yes) ∧
    review check_c4b09f2502ad_16 {e with outcome := f} = ((review check_c4b09f2502ad_16 e).1, f check_c4b09f2502ad_16.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_16 e, outcome_independent check_c4b09f2502ad_16 e f⟩
example : tests check_c4b09f2502ad_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二十四条（节选）　本市鼓励企业和其他社会力量创办科学技术研究开发机构，支持其平等参与财政性资金设立的科学技术计划项目。
工作措施与目标分列核对
-/
def check_c4b09f2502ad_24 : Rule :=
  ⟨"本市", ["鼓励"], "企业和其他社会力量创办科学技术研究开发机构，支持其平等参与财政性资金设立的科学技术计划项目"⟩
theorem rule_c4b09f2502ad_24 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_24 e).1 = .recorded ↔
      check_c4b09f2502ad_24.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_24.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_24.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_24.verbs, e.measure v check_c4b09f2502ad_24.subject = .yes) ∧
    review check_c4b09f2502ad_24 {e with outcome := f} = ((review check_c4b09f2502ad_24 e).1, f check_c4b09f2502ad_24.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_24 e, outcome_independent check_c4b09f2502ad_24 e f⟩
example : tests check_c4b09f2502ad_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二十五条（节选）　本市推进高水平人才高地建设，完善科技创新人才的培养、引进、使用、激励、评价机制，为各类科技创新人才提供创新创业的条件和平台，推动教育、科技、人才一体化发展。
工作措施与目标分列核对
-/
def check_c4b09f2502ad_25 : Rule :=
  ⟨"本市", ["推进"], "高水平人才高地建设，完善科技创新人才的培养、引进、使用、激励、评价机制，为各类科技创新人才提供创新创业的条件和平台，推动教育、科技、人才一体化发展"⟩
theorem rule_c4b09f2502ad_25 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_25 e).1 = .recorded ↔
      check_c4b09f2502ad_25.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_25.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_25.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_25.verbs, e.measure v check_c4b09f2502ad_25.subject = .yes) ∧
    review check_c4b09f2502ad_25 {e with outcome := f} = ((review check_c4b09f2502ad_25 e).1, f check_c4b09f2502ad_25.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_25 e, outcome_independent check_c4b09f2502ad_25 e f⟩
example : tests check_c4b09f2502ad_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二十七条（节选）　本市完善科技创新人才引进政策，加大对急需紧缺人才的引进力度。
工作措施与目标分列核对
-/
def check_c4b09f2502ad_27 : Rule :=
  ⟨"本市", ["完善"], "科技创新人才引进政策，加大对急需紧缺人才的引进力度"⟩
theorem rule_c4b09f2502ad_27 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_27 e).1 = .recorded ↔
      check_c4b09f2502ad_27.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_27.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_27.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_27.verbs, e.measure v check_c4b09f2502ad_27.subject = .yes) ∧
    review check_c4b09f2502ad_27 {e with outcome := f} = ((review check_c4b09f2502ad_27 e).1, f check_c4b09f2502ad_27.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_27 e, outcome_independent check_c4b09f2502ad_27 e f⟩
example : tests check_c4b09f2502ad_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第三十一条（节选）　本市推动完善长江三角洲区域科技创新券通用机制，发挥科技创新券在长江三角洲区域内大型科学仪器设施共享中的促进、引导作用。
工作措施与目标分列核对
-/
def check_c4b09f2502ad_31 : Rule :=
  ⟨"本市", ["推动"], "完善长江三角洲区域科技创新券通用机制，发挥科技创新券在长江三角洲区域内大型科学仪器设施共享中的促进、引导作用"⟩
theorem rule_c4b09f2502ad_31 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_31 e).1 = .recorded ↔
      check_c4b09f2502ad_31.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_31.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_31.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_31.verbs, e.measure v check_c4b09f2502ad_31.subject = .yes) ∧
    review check_c4b09f2502ad_31 {e with outcome := f} = ((review check_c4b09f2502ad_31 e).1, f check_c4b09f2502ad_31.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_31 e, outcome_independent check_c4b09f2502ad_31 e f⟩
example : tests check_c4b09f2502ad_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十八条（节选）　本市鼓励和引导粮食加工结构优化，引导粮食适度加工和综合利用，支持粮食加工经营者进行技术改造，推广使用粮食加工新技术、新工艺、新设备，增加优质、营养粮食产品供给。
两项措施逐项核对
-/
def check_184b7bdb6999_38 : Rule :=
  ⟨"本市", ["鼓励", "引导"], "粮食加工结构优化，引导粮食适度加工和综合利用，支持粮食加工经营者进行技术改造，推广使用粮食加工新技术、新工艺、新设备，增加优质、营养粮食产品供给"⟩
theorem rule_184b7bdb6999_38 (e : Evidence) (f : String → Fact) :
    ((review check_184b7bdb6999_38 e).1 = .recorded ↔
      check_184b7bdb6999_38.verbs ≠ [] ∧ e.scope check_184b7bdb6999_38.context = .yes ∧
      e.sameSubject check_184b7bdb6999_38.subject = .yes ∧
      ∀ v ∈ check_184b7bdb6999_38.verbs, e.measure v check_184b7bdb6999_38.subject = .yes) ∧
    review check_184b7bdb6999_38 {e with outcome := f} = ((review check_184b7bdb6999_38 e).1, f check_184b7bdb6999_38.subject) :=
  ⟨recorded_iff check_184b7bdb6999_38 e, outcome_independent check_184b7bdb6999_38 e f⟩
example : tests check_184b7bdb6999_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十一条（节选）　本市依法制定和完善粮食相关地方标准，引导有关粮食食品学会、协会等制定满足市场和创新需要、具有地方特色的粮食团体标准，支持粮食经营者制定高于国家标准、行业标准相关技术要求的企业标准。
两项措施逐项核对
-/
def check_184b7bdb6999_41 : Rule :=
  ⟨"本市依法", ["制定", "完善"], "粮食相关地方标准，引导有关粮食食品学会、协会等制定满足市场和创新需要、具有地方特色的粮食团体标准，支持粮食经营者制定高于国家标准、行业标准相关技术要求的企业标准"⟩
theorem rule_184b7bdb6999_41 (e : Evidence) (f : String → Fact) :
    ((review check_184b7bdb6999_41 e).1 = .recorded ↔
      check_184b7bdb6999_41.verbs ≠ [] ∧ e.scope check_184b7bdb6999_41.context = .yes ∧
      e.sameSubject check_184b7bdb6999_41.subject = .yes ∧
      ∀ v ∈ check_184b7bdb6999_41.verbs, e.measure v check_184b7bdb6999_41.subject = .yes) ∧
    review check_184b7bdb6999_41 {e with outcome := f} = ((review check_184b7bdb6999_41 e).1, f check_184b7bdb6999_41.subject) :=
  ⟨recorded_iff check_184b7bdb6999_41 e, outcome_independent check_184b7bdb6999_41 e f⟩
example : tests check_184b7bdb6999_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第二十七条（节选）　鼓励红色旧址、遗址、纪念设施或者场所管理单位与国家机关、社会团体、企业事业单位和其他组织建立共建共享机制，为开展爱国主义教育等活动提供便利。
工作措施与目标分列核对
-/
def check_37432314a98e_27 : Rule :=
  ⟨"", ["鼓励"], "红色旧址、遗址、纪念设施或者场所管理单位与国家机关、社会团体、企业事业单位和其他组织建立共建共享机制，为开展爱国主义教育等活动提供便利"⟩
theorem rule_37432314a98e_27 (e : Evidence) (f : String → Fact) :
    ((review check_37432314a98e_27 e).1 = .recorded ↔
      check_37432314a98e_27.verbs ≠ [] ∧ e.scope check_37432314a98e_27.context = .yes ∧
      e.sameSubject check_37432314a98e_27.subject = .yes ∧
      ∀ v ∈ check_37432314a98e_27.verbs, e.measure v check_37432314a98e_27.subject = .yes) ∧
    review check_37432314a98e_27 {e with outcome := f} = ((review check_37432314a98e_27 e).1, f check_37432314a98e_27.subject) :=
  ⟨recorded_iff check_37432314a98e_27 e, outcome_independent check_37432314a98e_27 e f⟩
example : tests check_37432314a98e_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四十二条（节选）　本市推动长三角区域各类档案馆、博物馆、纪念馆、美术馆、图书馆以及其他红色资源收藏单位组建合作联盟，开展巡展联展，加强馆际资源协作开发。
工作措施与目标分列核对
-/
def check_37432314a98e_42 : Rule :=
  ⟨"本市", ["推动"], "长三角区域各类档案馆、博物馆、纪念馆、美术馆、图书馆以及其他红色资源收藏单位组建合作联盟，开展巡展联展，加强馆际资源协作开发"⟩
theorem rule_37432314a98e_42 (e : Evidence) (f : String → Fact) :
    ((review check_37432314a98e_42 e).1 = .recorded ↔
      check_37432314a98e_42.verbs ≠ [] ∧ e.scope check_37432314a98e_42.context = .yes ∧
      e.sameSubject check_37432314a98e_42.subject = .yes ∧
      ∀ v ∈ check_37432314a98e_42.verbs, e.measure v check_37432314a98e_42.subject = .yes) ∧
    review check_37432314a98e_42 {e with outcome := f} = ((review check_37432314a98e_42 e).1, f check_37432314a98e_42.subject) :=
  ⟨recorded_iff check_37432314a98e_42 e, outcome_independent check_37432314a98e_42 e f⟩
example : tests check_37432314a98e_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第十八条（节选）　开发区内的外商投资企业的职工依法建立基层工会组织，开展工会活动，维护职工的合法权益。
工作措施与目标分列核对
-/
def check_7e9c7fa3b794_18 : Rule :=
  ⟨"开发区内的外商投资企业的职工依法", ["建立"], "基层工会组织，开展工会活动，维护职工的合法权益"⟩
theorem rule_7e9c7fa3b794_18 (e : Evidence) (f : String → Fact) :
    ((review check_7e9c7fa3b794_18 e).1 = .recorded ↔
      check_7e9c7fa3b794_18.verbs ≠ [] ∧ e.scope check_7e9c7fa3b794_18.context = .yes ∧
      e.sameSubject check_7e9c7fa3b794_18.subject = .yes ∧
      ∀ v ∈ check_7e9c7fa3b794_18.verbs, e.measure v check_7e9c7fa3b794_18.subject = .yes) ∧
    review check_7e9c7fa3b794_18 {e with outcome := f} = ((review check_7e9c7fa3b794_18 e).1, f check_7e9c7fa3b794_18.subject) :=
  ⟨recorded_iff check_7e9c7fa3b794_18 e, outcome_independent check_7e9c7fa3b794_18 e f⟩
example : tests check_7e9c7fa3b794_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第七条（节选）　本市加强统计信息化建设，构建安全、高效和便捷的统计信息化系统，提高统计信息搜集、处理、传输、共享和存储技术水平。
工作措施与目标分列核对
-/
def check_09241ef1afe9_7 : Rule :=
  ⟨"本市", ["加强"], "统计信息化建设，构建安全、高效和便捷的统计信息化系统，提高统计信息搜集、处理、传输、共享和存储技术水平"⟩
theorem rule_09241ef1afe9_7 (e : Evidence) (f : String → Fact) :
    ((review check_09241ef1afe9_7 e).1 = .recorded ↔
      check_09241ef1afe9_7.verbs ≠ [] ∧ e.scope check_09241ef1afe9_7.context = .yes ∧
      e.sameSubject check_09241ef1afe9_7.subject = .yes ∧
      ∀ v ∈ check_09241ef1afe9_7.verbs, e.measure v check_09241ef1afe9_7.subject = .yes) ∧
    review check_09241ef1afe9_7 {e with outcome := f} = ((review check_09241ef1afe9_7 e).1, f check_09241ef1afe9_7.subject) :=
  ⟨recorded_iff check_09241ef1afe9_7 e, outcome_independent check_09241ef1afe9_7 e f⟩
example : tests check_09241ef1afe9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第九条（节选）　本市加强统计科学研究，建立健全反映经济社会发展特征的统计指标体系，完善本市统计技术规范，不断改进统计调查方法，提高统计的科学性。
工作措施与目标分列核对
-/
def check_09241ef1afe9_9 : Rule :=
  ⟨"本市", ["加强"], "统计科学研究，建立健全反映经济社会发展特征的统计指标体系，完善本市统计技术规范，不断改进统计调查方法，提高统计的科学性"⟩
theorem rule_09241ef1afe9_9 (e : Evidence) (f : String → Fact) :
    ((review check_09241ef1afe9_9 e).1 = .recorded ↔
      check_09241ef1afe9_9.verbs ≠ [] ∧ e.scope check_09241ef1afe9_9.context = .yes ∧
      e.sameSubject check_09241ef1afe9_9.subject = .yes ∧
      ∀ v ∈ check_09241ef1afe9_9.verbs, e.measure v check_09241ef1afe9_9.subject = .yes) ∧
    review check_09241ef1afe9_9 {e with outcome := f} = ((review check_09241ef1afe9_9 e).1, f check_09241ef1afe9_9.subject) :=
  ⟨recorded_iff check_09241ef1afe9_9 e, outcome_independent check_09241ef1afe9_9 e f⟩
example : tests check_09241ef1afe9_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十四条（节选）　本市鼓励金融机构通过提供绿色信贷、绿色保险、绿色债券等金融产品和服务等方式，支持绿色建筑发展。
工作措施与目标分列核对
-/
def check_83b95ecc25f1_34 : Rule :=
  ⟨"本市", ["鼓励"], "金融机构通过提供绿色信贷、绿色保险、绿色债券等金融产品和服务等方式，支持绿色建筑发展"⟩
theorem rule_83b95ecc25f1_34 (e : Evidence) (f : String → Fact) :
    ((review check_83b95ecc25f1_34 e).1 = .recorded ↔
      check_83b95ecc25f1_34.verbs ≠ [] ∧ e.scope check_83b95ecc25f1_34.context = .yes ∧
      e.sameSubject check_83b95ecc25f1_34.subject = .yes ∧
      ∀ v ∈ check_83b95ecc25f1_34.verbs, e.measure v check_83b95ecc25f1_34.subject = .yes) ∧
    review check_83b95ecc25f1_34 {e with outcome := f} = ((review check_83b95ecc25f1_34 e).1, f check_83b95ecc25f1_34.subject) :=
  ⟨recorded_iff check_83b95ecc25f1_34 e, outcome_independent check_83b95ecc25f1_34 e f⟩
example : tests check_83b95ecc25f1_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十五条（节选）　本市推动绿色建筑智能建造与建筑工业化协同发展，推进绿色建筑的标准化设计、工厂化生产、装配式建造、数字化交付、智能化管理，形成涵盖科研、设计、生产加工、施工装配、运行等全产业链的绿色建筑产业体系。
工作措施与目标分列核对
-/
def check_83b95ecc25f1_35 : Rule :=
  ⟨"本市", ["推动"], "绿色建筑智能建造与建筑工业化协同发展，推进绿色建筑的标准化设计、工厂化生产、装配式建造、数字化交付、智能化管理，形成涵盖科研、设计、生产加工、施工装配、运行等全产业链的绿色建筑产业体系"⟩
theorem rule_83b95ecc25f1_35 (e : Evidence) (f : String → Fact) :
    ((review check_83b95ecc25f1_35 e).1 = .recorded ↔
      check_83b95ecc25f1_35.verbs ≠ [] ∧ e.scope check_83b95ecc25f1_35.context = .yes ∧
      e.sameSubject check_83b95ecc25f1_35.subject = .yes ∧
      ∀ v ∈ check_83b95ecc25f1_35.verbs, e.measure v check_83b95ecc25f1_35.subject = .yes) ∧
    review check_83b95ecc25f1_35 {e with outcome := f} = ((review check_83b95ecc25f1_35 e).1, f check_83b95ecc25f1_35.subject) :=
  ⟨recorded_iff check_83b95ecc25f1_35 e, outcome_independent check_83b95ecc25f1_35 e f⟩
example : tests check_83b95ecc25f1_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十七条（节选）　鼓励开发建筑领域碳减排项目和场景，将碳减排行为进行量化并赋予价值，运用商业激励、市场交易等方式，推动实现建筑领域碳达峰、碳中和。
工作措施与目标分列核对
-/
def check_83b95ecc25f1_37 : Rule :=
  ⟨"", ["鼓励"], "开发建筑领域碳减排项目和场景，将碳减排行为进行量化并赋予价值，运用商业激励、市场交易等方式，推动实现建筑领域碳达峰、碳中和"⟩
theorem rule_83b95ecc25f1_37 (e : Evidence) (f : String → Fact) :
    ((review check_83b95ecc25f1_37 e).1 = .recorded ↔
      check_83b95ecc25f1_37.verbs ≠ [] ∧ e.scope check_83b95ecc25f1_37.context = .yes ∧
      e.sameSubject check_83b95ecc25f1_37.subject = .yes ∧
      ∀ v ∈ check_83b95ecc25f1_37.verbs, e.measure v check_83b95ecc25f1_37.subject = .yes) ∧
    review check_83b95ecc25f1_37 {e with outcome := f} = ((review check_83b95ecc25f1_37 e).1, f check_83b95ecc25f1_37.subject) :=
  ⟨recorded_iff check_83b95ecc25f1_37 e, outcome_independent check_83b95ecc25f1_37 e f⟩
example : tests check_83b95ecc25f1_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第九条（节选）　市和区人民政府采取措施，帮助妇女接受职业教育，组织失业人员接受各种形式的职业教育，扶持残疾人职业教育的发展。
工作措施与目标分列核对
-/
def check_e2b9ecad8a81_9 : Rule :=
  ⟨"市和区人民政府", ["采取"], "措施，帮助妇女接受职业教育，组织失业人员接受各种形式的职业教育，扶持残疾人职业教育的发展"⟩
theorem rule_e2b9ecad8a81_9 (e : Evidence) (f : String → Fact) :
    ((review check_e2b9ecad8a81_9 e).1 = .recorded ↔
      check_e2b9ecad8a81_9.verbs ≠ [] ∧ e.scope check_e2b9ecad8a81_9.context = .yes ∧
      e.sameSubject check_e2b9ecad8a81_9.subject = .yes ∧
      ∀ v ∈ check_e2b9ecad8a81_9.verbs, e.measure v check_e2b9ecad8a81_9.subject = .yes) ∧
    review check_e2b9ecad8a81_9 {e with outcome := f} = ((review check_e2b9ecad8a81_9 e).1, f check_e2b9ecad8a81_9.subject) :=
  ⟨recorded_iff check_e2b9ecad8a81_9 e, outcome_independent check_e2b9ecad8a81_9 e f⟩
example : tests check_e2b9ecad8a81_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第十条（节选）　本市推进实施国家的教育资历框架制度，促进职业教育学习成果与其他各类学习成果的融通衔接。
工作措施与目标分列核对
-/
def check_e2b9ecad8a81_10 : Rule :=
  ⟨"本市", ["推进"], "实施国家的教育资历框架制度，促进职业教育学习成果与其他各类学习成果的融通衔接"⟩
theorem rule_e2b9ecad8a81_10 (e : Evidence) (f : String → Fact) :
    ((review check_e2b9ecad8a81_10 e).1 = .recorded ↔
      check_e2b9ecad8a81_10.verbs ≠ [] ∧ e.scope check_e2b9ecad8a81_10.context = .yes ∧
      e.sameSubject check_e2b9ecad8a81_10.subject = .yes ∧
      ∀ v ∈ check_e2b9ecad8a81_10.verbs, e.measure v check_e2b9ecad8a81_10.subject = .yes) ∧
    review check_e2b9ecad8a81_10 {e with outcome := f} = ((review check_e2b9ecad8a81_10 e).1, f check_e2b9ecad8a81_10.subject) :=
  ⟨recorded_iff check_e2b9ecad8a81_10 e, outcome_independent check_e2b9ecad8a81_10 e f⟩
example : tests check_e2b9ecad8a81_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二十六条（节选）　本市建立健全中等、专科、本科、研究生等不同层次职业学校教育衔接贯通培养制度，逐步提高高等职业学校招收中等职业学校毕业生、应用型本科院校招收中等职业学校毕业生和专科层次高等职业学校毕业生的比例和规模。
工作措施与目标分列核对
-/
def check_e2b9ecad8a81_26 : Rule :=
  ⟨"本市", ["建立"], "健全中等、专科、本科、研究生等不同层次职业学校教育衔接贯通培养制度，逐步提高高等职业学校招收中等职业学校毕业生、应用型本科院校招收中等职业学校毕业生和专科层次高等职业学校毕业生的比例和规模"⟩
theorem rule_e2b9ecad8a81_26 (e : Evidence) (f : String → Fact) :
    ((review check_e2b9ecad8a81_26 e).1 = .recorded ↔
      check_e2b9ecad8a81_26.verbs ≠ [] ∧ e.scope check_e2b9ecad8a81_26.context = .yes ∧
      e.sameSubject check_e2b9ecad8a81_26.subject = .yes ∧
      ∀ v ∈ check_e2b9ecad8a81_26.verbs, e.measure v check_e2b9ecad8a81_26.subject = .yes) ∧
    review check_e2b9ecad8a81_26 {e with outcome := f} = ((review check_e2b9ecad8a81_26 e).1, f check_e2b9ecad8a81_26.subject) :=
  ⟨recorded_iff check_e2b9ecad8a81_26 e, outcome_independent check_e2b9ecad8a81_26 e f⟩
example : tests check_e2b9ecad8a81_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
