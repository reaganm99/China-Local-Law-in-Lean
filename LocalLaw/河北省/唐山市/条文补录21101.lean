import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三条（节选）　12345热线工作坚持以人民为中心，遵循党委领导、政府负责、部门联动、社会协同、公众参与、主动治理、科技支撑、法治保障的原则，打造一呼即应、一办到底的唐山“热线+督查”品牌，推动形成共建共治共享的市域社会治理格局。
方针原则的适用记录
-/
def check_1880feb9a82f_3 : Rule :=
  ⟨"12345热线工作", ["坚持"], "以人民为中心"⟩
theorem rule_1880feb9a82f_3 (e : Evidence) (f : String → Fact) :
    ((review check_1880feb9a82f_3 e).1 = .recorded ↔
      check_1880feb9a82f_3.verbs ≠ [] ∧ e.scope check_1880feb9a82f_3.context = .yes ∧
      e.sameSubject check_1880feb9a82f_3.subject = .yes ∧
      ∀ v ∈ check_1880feb9a82f_3.verbs, e.measure v check_1880feb9a82f_3.subject = .yes) ∧
    review check_1880feb9a82f_3 {e with outcome := f} = ((review check_1880feb9a82f_3 e).1, f check_1880feb9a82f_3.subject) :=
  ⟨recorded_iff check_1880feb9a82f_3 e, outcome_independent check_1880feb9a82f_3 e f⟩
example : tests check_1880feb9a82f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四条（节选）　12345热线按照统一受理、准确登记、分类处置、限时办理、重点督办、回访评价、办结归档的闭环工作运行机制，健全投诉举报制度和转办批办机制，切实维护诉求人的合法权益。
地方治理明确措施的记录
-/
def check_1880feb9a82f_4 : Rule :=
  ⟨"12345热线按照统一受理、准确登记、分类处置、限时办理、重点督办、回访评价、办结归档的闭环工作运行机制，", ["健全"], "投诉举报制度和转办批办机制"⟩
theorem rule_1880feb9a82f_4 (e : Evidence) (f : String → Fact) :
    ((review check_1880feb9a82f_4 e).1 = .recorded ↔
      check_1880feb9a82f_4.verbs ≠ [] ∧ e.scope check_1880feb9a82f_4.context = .yes ∧
      e.sameSubject check_1880feb9a82f_4.subject = .yes ∧
      ∀ v ∈ check_1880feb9a82f_4.verbs, e.measure v check_1880feb9a82f_4.subject = .yes) ∧
    review check_1880feb9a82f_4 {e with outcome := f} = ((review check_1880feb9a82f_4 e).1, f check_1880feb9a82f_4.subject) :=
  ⟨recorded_iff check_1880feb9a82f_4 e, outcome_independent check_1880feb9a82f_4 e f⟩
example : tests check_1880feb9a82f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第八条（节选）　本市积极参与建立京津冀热线联动机制，推进诉求区域内互转互通、联动处置、信息共享，对社保医保、异地养老、交通出行、旅游消费等与公众生活密切相关的诉求提供咨询、转接等服务。
地方治理明确措施的记录
-/
def check_1880feb9a82f_8 : Rule :=
  ⟨"本市积极参与建立京津冀热线联动机制，", ["推进"], "诉求区域内互转互通、联动处置、信息共享"⟩
theorem rule_1880feb9a82f_8 (e : Evidence) (f : String → Fact) :
    ((review check_1880feb9a82f_8 e).1 = .recorded ↔
      check_1880feb9a82f_8.verbs ≠ [] ∧ e.scope check_1880feb9a82f_8.context = .yes ∧
      e.sameSubject check_1880feb9a82f_8.subject = .yes ∧
      ∀ v ∈ check_1880feb9a82f_8.verbs, e.measure v check_1880feb9a82f_8.subject = .yes) ∧
    review check_1880feb9a82f_8 {e with outcome := f} = ((review check_1880feb9a82f_8 e).1, f check_1880feb9a82f_8.subject) :=
  ⟨recorded_iff check_1880feb9a82f_8 e, outcome_independent check_1880feb9a82f_8 e f⟩
example : tests check_1880feb9a82f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三十二条（节选）　对慢作为、不作为、乱作为、乱收费、乱摊派、乱检查、乱罚款等投诉举报类问题，推动实行12345热线工作机构两小时内派单、承办单位二十四小时内反馈。
地方治理明确措施的记录
-/
def check_1880feb9a82f_32 : Rule :=
  ⟨"对慢作为、不作为、乱作为、乱收费、乱摊派、乱检查、乱罚款等投诉举报类问题，", ["推动"], "实行12345热线工作机构两小时内派单、承办单位二十四小时内反馈"⟩
theorem rule_1880feb9a82f_32 (e : Evidence) (f : String → Fact) :
    ((review check_1880feb9a82f_32 e).1 = .recorded ↔
      check_1880feb9a82f_32.verbs ≠ [] ∧ e.scope check_1880feb9a82f_32.context = .yes ∧
      e.sameSubject check_1880feb9a82f_32.subject = .yes ∧
      ∀ v ∈ check_1880feb9a82f_32.verbs, e.measure v check_1880feb9a82f_32.subject = .yes) ∧
    review check_1880feb9a82f_32 {e with outcome := f} = ((review check_1880feb9a82f_32 e).1, f check_1880feb9a82f_32.subject) :=
  ⟨recorded_iff check_1880feb9a82f_32 e, outcome_independent check_1880feb9a82f_32 e f⟩
example : tests check_1880feb9a82f_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第七条（节选）　依法成立出租汽车行业协会，加强行业指导和行业自律，规范经营服务行为，调解行业内部争议，维护会员合法权益，促进行业健康发展。
地方治理明确措施的记录
-/
def check_339beb2e424b_7 : Rule :=
  ⟨"依法成立出租汽车行业协会，", ["加强"], "行业指导和行业自律"⟩
theorem rule_339beb2e424b_7 (e : Evidence) (f : String → Fact) :
    ((review check_339beb2e424b_7 e).1 = .recorded ↔
      check_339beb2e424b_7.verbs ≠ [] ∧ e.scope check_339beb2e424b_7.context = .yes ∧
      e.sameSubject check_339beb2e424b_7.subject = .yes ∧
      ∀ v ∈ check_339beb2e424b_7.verbs, e.measure v check_339beb2e424b_7.subject = .yes) ∧
    review check_339beb2e424b_7 {e with outcome := f} = ((review check_339beb2e424b_7 e).1, f check_339beb2e424b_7.subject) :=
  ⟨recorded_iff check_339beb2e424b_7 e, outcome_independent check_339beb2e424b_7 e f⟩
example : tests check_339beb2e424b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第十条（节选）　人民法院履行审判职能，依法审理涉及未成年人的犯罪案件，加强少年法庭建设，贯彻宽严相济的刑事政策，采用适合未成年人的特殊方式审理案件，切实保护未成年人的诉讼权利和合法权益。
地方治理明确措施的记录
-/
def check_81ba530044de_10 : Rule :=
  ⟨"人民法院履行审判职能，依法审理涉及未成年人的犯罪案件，", ["加强"], "少年法庭建设"⟩
theorem rule_81ba530044de_10 (e : Evidence) (f : String → Fact) :
    ((review check_81ba530044de_10 e).1 = .recorded ↔
      check_81ba530044de_10.verbs ≠ [] ∧ e.scope check_81ba530044de_10.context = .yes ∧
      e.sameSubject check_81ba530044de_10.subject = .yes ∧
      ∀ v ∈ check_81ba530044de_10.verbs, e.measure v check_81ba530044de_10.subject = .yes) ∧
    review check_81ba530044de_10 {e with outcome := f} = ((review check_81ba530044de_10 e).1, f check_81ba530044de_10.subject) :=
  ⟨recorded_iff check_81ba530044de_10 e, outcome_independent check_81ba530044de_10 e f⟩
example : tests check_81ba530044de_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
