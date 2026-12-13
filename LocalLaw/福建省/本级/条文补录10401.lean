import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第六条（节选）　自贸试验区建立鼓励改革创新、允许试错、宽容失败的机制，完善以支持改革创新为导向的考核评价体系，充分激发创新活力。
工作措施与目标分列核对
-/
def check_8238a70eabf2_6 : Rule :=
  ⟨"自贸试验区", ["建立"], "鼓励改革创新、允许试错、宽容失败的机制，完善以支持改革创新为导向的考核评价体系，充分激发创新活力"⟩
theorem rule_8238a70eabf2_6 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_6 e).1 = .recorded ↔
      check_8238a70eabf2_6.verbs ≠ [] ∧ e.scope check_8238a70eabf2_6.context = .yes ∧
      e.sameSubject check_8238a70eabf2_6.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_6.verbs, e.measure v check_8238a70eabf2_6.subject = .yes) ∧
    review check_8238a70eabf2_6 {e with outcome := f} = ((review check_8238a70eabf2_6 e).1, f check_8238a70eabf2_6.subject) :=
  ⟨recorded_iff check_8238a70eabf2_6 e, outcome_independent check_8238a70eabf2_6 e f⟩
example : tests check_8238a70eabf2_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十二条（节选）　自贸试验区建立顾问工作制度，为自贸试验区建设提供智力支持和决策参考。
工作措施与目标分列核对
-/
def check_8238a70eabf2_12 : Rule :=
  ⟨"自贸试验区", ["建立"], "顾问工作制度，为自贸试验区建设提供智力支持和决策参考"⟩
theorem rule_8238a70eabf2_12 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_12 e).1 = .recorded ↔
      check_8238a70eabf2_12.verbs ≠ [] ∧ e.scope check_8238a70eabf2_12.context = .yes ∧
      e.sameSubject check_8238a70eabf2_12.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_12.verbs, e.measure v check_8238a70eabf2_12.subject = .yes) ∧
    review check_8238a70eabf2_12 {e with outcome := f} = ((review check_8238a70eabf2_12 e).1, f check_8238a70eabf2_12.subject) :=
  ⟨recorded_iff check_8238a70eabf2_12 e, outcome_independent check_8238a70eabf2_12 e f⟩
example : tests check_8238a70eabf2_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十三条（节选）　自贸试验区建立综合统计制度，及时统计相关数据，分析预测区内经济社会的运行情况。
工作措施与目标分列核对
-/
def check_8238a70eabf2_13 : Rule :=
  ⟨"自贸试验区", ["建立"], "综合统计制度，及时统计相关数据，分析预测区内经济社会的运行情况"⟩
theorem rule_8238a70eabf2_13 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_13 e).1 = .recorded ↔
      check_8238a70eabf2_13.verbs ≠ [] ∧ e.scope check_8238a70eabf2_13.context = .yes ∧
      e.sameSubject check_8238a70eabf2_13.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_13.verbs, e.measure v check_8238a70eabf2_13.subject = .yes) ∧
    review check_8238a70eabf2_13 {e with outcome := f} = ((review check_8238a70eabf2_13 e).1, f check_8238a70eabf2_13.subject) :=
  ⟨recorded_iff check_8238a70eabf2_13 e, outcome_independent check_8238a70eabf2_13 e f⟩
example : tests check_8238a70eabf2_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十八条（节选）　片区管理机构建立综合行政服务平台，统一受理涉及企业管理的行政事务，实施综合审批制度，推进投资体制改革。
工作措施与目标分列核对
-/
def check_8238a70eabf2_18 : Rule :=
  ⟨"片区管理机构", ["建立"], "综合行政服务平台，统一受理涉及企业管理的行政事务，实施综合审批制度，推进投资体制改革"⟩
theorem rule_8238a70eabf2_18 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_18 e).1 = .recorded ↔
      check_8238a70eabf2_18.verbs ≠ [] ∧ e.scope check_8238a70eabf2_18.context = .yes ∧
      e.sameSubject check_8238a70eabf2_18.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_18.verbs, e.measure v check_8238a70eabf2_18.subject = .yes) ∧
    review check_8238a70eabf2_18 {e with outcome := f} = ((review check_8238a70eabf2_18 e).1, f check_8238a70eabf2_18.subject) :=
  ⟨recorded_iff check_8238a70eabf2_18 e, outcome_independent check_8238a70eabf2_18 e f⟩
example : tests check_8238a70eabf2_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十一条（节选）　自贸试验区支持两岸金融机构先行先试，创新合作机制，开展跨境人民币借贷款、外币兑换和股权交易等业务，设立两岸合资银行、合资全牌照证券公司等金融机构。
工作措施与目标分列核对
-/
def check_8238a70eabf2_41 : Rule :=
  ⟨"自贸试验区", ["支持"], "两岸金融机构先行先试，创新合作机制，开展跨境人民币借贷款、外币兑换和股权交易等业务，设立两岸合资银行、合资全牌照证券公司等金融机构"⟩
theorem rule_8238a70eabf2_41 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_41 e).1 = .recorded ↔
      check_8238a70eabf2_41.verbs ≠ [] ∧ e.scope check_8238a70eabf2_41.context = .yes ∧
      e.sameSubject check_8238a70eabf2_41.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_41.verbs, e.measure v check_8238a70eabf2_41.subject = .yes) ∧
    review check_8238a70eabf2_41 {e with outcome := f} = ((review check_8238a70eabf2_41 e).1, f check_8238a70eabf2_41.subject) :=
  ⟨recorded_iff check_8238a70eabf2_41 e, outcome_independent check_8238a70eabf2_41 e f⟩
example : tests check_8238a70eabf2_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十二条（节选）　自贸试验区实施更加灵活便利的两岸居民入出境政策。
工作措施与目标分列核对
-/
def check_8238a70eabf2_42 : Rule :=
  ⟨"自贸试验区", ["实施"], "更加灵活便利的两岸居民入出境政策"⟩
theorem rule_8238a70eabf2_42 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_42 e).1 = .recorded ↔
      check_8238a70eabf2_42.verbs ≠ [] ∧ e.scope check_8238a70eabf2_42.context = .yes ∧
      e.sameSubject check_8238a70eabf2_42.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_42.verbs, e.measure v check_8238a70eabf2_42.subject = .yes) ∧
    review check_8238a70eabf2_42 {e with outcome := f} = ((review check_8238a70eabf2_42 e).1, f check_8238a70eabf2_42.subject) :=
  ⟨recorded_iff check_8238a70eabf2_42 e, outcome_independent check_8238a70eabf2_42 e f⟩
example : tests check_8238a70eabf2_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十四条（节选）　自贸试验区建立两岸青年创业创新基地，完善创业创新扶持体系，为两岸青年创业创新提供项目对接、创客空间建设、融资担保等方面的支持。
工作措施与目标分列核对
-/
def check_8238a70eabf2_44 : Rule :=
  ⟨"自贸试验区", ["建立"], "两岸青年创业创新基地，完善创业创新扶持体系，为两岸青年创业创新提供项目对接、创客空间建设、融资担保等方面的支持"⟩
theorem rule_8238a70eabf2_44 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_44 e).1 = .recorded ↔
      check_8238a70eabf2_44.verbs ≠ [] ∧ e.scope check_8238a70eabf2_44.context = .yes ∧
      e.sameSubject check_8238a70eabf2_44.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_44.verbs, e.measure v check_8238a70eabf2_44.subject = .yes) ∧
    review check_8238a70eabf2_44 {e with outcome := f} = ((review check_8238a70eabf2_44 e).1, f check_8238a70eabf2_44.subject) :=
  ⟨recorded_iff check_8238a70eabf2_44 e, outcome_independent check_8238a70eabf2_44 e f⟩
example : tests check_8238a70eabf2_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十一条（节选）　自贸试验区建立反垄断工作机制。
工作措施与目标分列核对
-/
def check_8238a70eabf2_51 : Rule :=
  ⟨"自贸试验区", ["建立"], "反垄断工作机制"⟩
theorem rule_8238a70eabf2_51 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_51 e).1 = .recorded ↔
      check_8238a70eabf2_51.verbs ≠ [] ∧ e.scope check_8238a70eabf2_51.context = .yes ∧
      e.sameSubject check_8238a70eabf2_51.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_51.verbs, e.measure v check_8238a70eabf2_51.subject = .yes) ∧
    review check_8238a70eabf2_51 {e with outcome := f} = ((review check_8238a70eabf2_51 e).1, f check_8238a70eabf2_51.subject) :=
  ⟨recorded_iff check_8238a70eabf2_51 e, outcome_independent check_8238a70eabf2_51 e f⟩
example : tests check_8238a70eabf2_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十四条（节选）　自贸试验区实行更加开放的人才培养和引进政策，引进优质教育资源，开展教育综合改革试验，建立更加开放便利的境外学历、学位、执业资格、资质、技能等级认定机制，引导人才聚集。
工作措施与目标分列核对
-/
def check_8238a70eabf2_54 : Rule :=
  ⟨"自贸试验区", ["实行"], "更加开放的人才培养和引进政策，引进优质教育资源，开展教育综合改革试验，建立更加开放便利的境外学历、学位、执业资格、资质、技能等级认定机制，引导人才聚集"⟩
theorem rule_8238a70eabf2_54 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_54 e).1 = .recorded ↔
      check_8238a70eabf2_54.verbs ≠ [] ∧ e.scope check_8238a70eabf2_54.context = .yes ∧
      e.sameSubject check_8238a70eabf2_54.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_54.verbs, e.measure v check_8238a70eabf2_54.subject = .yes) ∧
    review check_8238a70eabf2_54 {e with outcome := f} = ((review check_8238a70eabf2_54 e).1, f check_8238a70eabf2_54.subject) :=
  ⟨recorded_iff check_8238a70eabf2_54 e, outcome_independent check_8238a70eabf2_54 e f⟩
example : tests check_8238a70eabf2_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十七条（节选）　自贸试验区建立高层次人才特殊保障制度，为符合条件的人才提供住房、配偶安置、子女入学、医保社保、便利往来等方面的服务。
工作措施与目标分列核对
-/
def check_8238a70eabf2_57 : Rule :=
  ⟨"自贸试验区", ["建立"], "高层次人才特殊保障制度，为符合条件的人才提供住房、配偶安置、子女入学、医保社保、便利往来等方面的服务"⟩
theorem rule_8238a70eabf2_57 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_57 e).1 = .recorded ↔
      check_8238a70eabf2_57.verbs ≠ [] ∧ e.scope check_8238a70eabf2_57.context = .yes ∧
      e.sameSubject check_8238a70eabf2_57.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_57.verbs, e.measure v check_8238a70eabf2_57.subject = .yes) ∧
    review check_8238a70eabf2_57 {e with outcome := f} = ((review check_8238a70eabf2_57 e).1, f check_8238a70eabf2_57.subject) :=
  ⟨recorded_iff check_8238a70eabf2_57 e, outcome_independent check_8238a70eabf2_57 e f⟩
example : tests check_8238a70eabf2_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十八条（节选）　自贸试验区建立人才奖励制度，采取措施激励各类人才创新创业，对有重大贡献的人才给予表彰奖励。
工作措施与目标分列核对
-/
def check_8238a70eabf2_58 : Rule :=
  ⟨"自贸试验区", ["建立"], "人才奖励制度，采取措施激励各类人才创新创业，对有重大贡献的人才给予表彰奖励"⟩
theorem rule_8238a70eabf2_58 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_58 e).1 = .recorded ↔
      check_8238a70eabf2_58.verbs ≠ [] ∧ e.scope check_8238a70eabf2_58.context = .yes ∧
      e.sameSubject check_8238a70eabf2_58.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_58.verbs, e.measure v check_8238a70eabf2_58.subject = .yes) ∧
    review check_8238a70eabf2_58 {e with outcome := f} = ((review check_8238a70eabf2_58 e).1, f check_8238a70eabf2_58.subject) :=
  ⟨recorded_iff check_8238a70eabf2_58 e, outcome_independent check_8238a70eabf2_58 e f⟩
example : tests check_8238a70eabf2_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第六十二条（节选）　自贸试验区加强知识产权保护工作，完善与国际接轨的知识产权管理体制机制和保护制度，优化知识产权行政保护与司法保护的衔接机制。
工作措施与目标分列核对
-/
def check_8238a70eabf2_62 : Rule :=
  ⟨"自贸试验区", ["加强"], "知识产权保护工作，完善与国际接轨的知识产权管理体制机制和保护制度，优化知识产权行政保护与司法保护的衔接机制"⟩
theorem rule_8238a70eabf2_62 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_62 e).1 = .recorded ↔
      check_8238a70eabf2_62.verbs ≠ [] ∧ e.scope check_8238a70eabf2_62.context = .yes ∧
      e.sameSubject check_8238a70eabf2_62.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_62.verbs, e.measure v check_8238a70eabf2_62.subject = .yes) ∧
    review check_8238a70eabf2_62 {e with outcome := f} = ((review check_8238a70eabf2_62 e).1, f check_8238a70eabf2_62.subject) :=
  ⟨recorded_iff check_8238a70eabf2_62 e, outcome_independent check_8238a70eabf2_62 e f⟩
example : tests check_8238a70eabf2_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第九条（节选）　县级以上地方人民政府教育行政部门和学校维护进城务工人员随迁子女在校的合法权益，保证其在编班、学籍管理、奖惩和升学等方面与所在学校其他学生享受同等待遇。
工作措施与目标分列核对
-/
def check_6d460a97e7f6_9 : Rule :=
  ⟨"县级以上地方人民政府教育行政部门和学校", ["维护"], "进城务工人员随迁子女在校的合法权益，保证其在编班、学籍管理、奖惩和升学等方面与所在学校其他学生享受同等待遇"⟩
theorem rule_6d460a97e7f6_9 (e : Evidence) (f : String → Fact) :
    ((review check_6d460a97e7f6_9 e).1 = .recorded ↔
      check_6d460a97e7f6_9.verbs ≠ [] ∧ e.scope check_6d460a97e7f6_9.context = .yes ∧
      e.sameSubject check_6d460a97e7f6_9.subject = .yes ∧
      ∀ v ∈ check_6d460a97e7f6_9.verbs, e.measure v check_6d460a97e7f6_9.subject = .yes) ∧
    review check_6d460a97e7f6_9 {e with outcome := f} = ((review check_6d460a97e7f6_9 e).1, f check_6d460a97e7f6_9.subject) :=
  ⟨recorded_iff check_6d460a97e7f6_9 e, outcome_independent check_6d460a97e7f6_9 e f⟩
example : tests check_6d460a97e7f6_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十条（节选）　学校开展学生实践活动，实施综合实践活动课程，组织学生参加与其身心特点相适应的社会公益活动和户外活动，培养学生劳动意识和动手能力。
工作措施与目标分列核对
-/
def check_6d460a97e7f6_40 : Rule :=
  ⟨"学校", ["开展"], "学生实践活动，实施综合实践活动课程，组织学生参加与其身心特点相适应的社会公益活动和户外活动，培养学生劳动意识和动手能力"⟩
theorem rule_6d460a97e7f6_40 (e : Evidence) (f : String → Fact) :
    ((review check_6d460a97e7f6_40 e).1 = .recorded ↔
      check_6d460a97e7f6_40.verbs ≠ [] ∧ e.scope check_6d460a97e7f6_40.context = .yes ∧
      e.sameSubject check_6d460a97e7f6_40.subject = .yes ∧
      ∀ v ∈ check_6d460a97e7f6_40.verbs, e.measure v check_6d460a97e7f6_40.subject = .yes) ∧
    review check_6d460a97e7f6_40 {e with outcome := f} = ((review check_6d460a97e7f6_40 e).1, f check_6d460a97e7f6_40.subject) :=
  ⟨recorded_iff check_6d460a97e7f6_40 e, outcome_independent check_6d460a97e7f6_40 e f⟩
example : tests check_6d460a97e7f6_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十五条（节选）　政府、社会、家庭、学校共同保障学生身心健康，减轻学生课业负担。
工作措施与目标分列核对
-/
def check_6d460a97e7f6_45 : Rule :=
  ⟨"政府、社会、家庭、学校共同", ["保障"], "学生身心健康，减轻学生课业负担"⟩
theorem rule_6d460a97e7f6_45 (e : Evidence) (f : String → Fact) :
    ((review check_6d460a97e7f6_45 e).1 = .recorded ↔
      check_6d460a97e7f6_45.verbs ≠ [] ∧ e.scope check_6d460a97e7f6_45.context = .yes ∧
      e.sameSubject check_6d460a97e7f6_45.subject = .yes ∧
      ∀ v ∈ check_6d460a97e7f6_45.verbs, e.measure v check_6d460a97e7f6_45.subject = .yes) ∧
    review check_6d460a97e7f6_45 {e with outcome := f} = ((review check_6d460a97e7f6_45 e).1, f check_6d460a97e7f6_45.subject) :=
  ⟨recorded_iff check_6d460a97e7f6_45 e, outcome_independent check_6d460a97e7f6_45 e f⟩
example : tests check_6d460a97e7f6_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十九条（节选）　县级以上地方人民政府加强义务教育信息化建设，推进信息技术与教学相结合，促进优质教育资源共享。
工作措施与目标分列核对
-/
def check_6d460a97e7f6_49 : Rule :=
  ⟨"县级以上地方人民政府", ["加强"], "义务教育信息化建设，推进信息技术与教学相结合，促进优质教育资源共享"⟩
theorem rule_6d460a97e7f6_49 (e : Evidence) (f : String → Fact) :
    ((review check_6d460a97e7f6_49 e).1 = .recorded ↔
      check_6d460a97e7f6_49.verbs ≠ [] ∧ e.scope check_6d460a97e7f6_49.context = .yes ∧
      e.sameSubject check_6d460a97e7f6_49.subject = .yes ∧
      ∀ v ∈ check_6d460a97e7f6_49.verbs, e.measure v check_6d460a97e7f6_49.subject = .yes) ∧
    review check_6d460a97e7f6_49 {e with outcome := f} = ((review check_6d460a97e7f6_49 e).1, f check_6d460a97e7f6_49.subject) :=
  ⟨recorded_iff check_6d460a97e7f6_49 e, outcome_independent check_6d460a97e7f6_49 e f⟩
example : tests check_6d460a97e7f6_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第四条（节选）　倡导社会各界营造鼓励创新的氛围，宽容企业和企业经营管理者在创新改革中出现的失误。
工作措施与目标分列核对
-/
def check_88be323fca16_4 : Rule :=
  ⟨"", ["倡导"], "社会各界营造鼓励创新的氛围，宽容企业和企业经营管理者在创新改革中出现的失误"⟩
theorem rule_88be323fca16_4 (e : Evidence) (f : String → Fact) :
    ((review check_88be323fca16_4 e).1 = .recorded ↔
      check_88be323fca16_4.verbs ≠ [] ∧ e.scope check_88be323fca16_4.context = .yes ∧
      e.sameSubject check_88be323fca16_4.subject = .yes ∧
      ∀ v ∈ check_88be323fca16_4.verbs, e.measure v check_88be323fca16_4.subject = .yes) ∧
    review check_88be323fca16_4 {e with outcome := f} = ((review check_88be323fca16_4 e).1, f check_88be323fca16_4.subject) :=
  ⟨recorded_iff check_88be323fca16_4 e, outcome_independent check_88be323fca16_4 e f⟩
example : tests check_88be323fca16_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第十三条（节选）　本省推行个体工商户全程智能化登记，简化登记申请材料，实现智能化审核。
工作措施与目标分列核对
-/
def check_4cd3ec951b68_13 : Rule :=
  ⟨"本省", ["推行"], "个体工商户全程智能化登记，简化登记申请材料，实现智能化审核"⟩
theorem rule_4cd3ec951b68_13 (e : Evidence) (f : String → Fact) :
    ((review check_4cd3ec951b68_13 e).1 = .recorded ↔
      check_4cd3ec951b68_13.verbs ≠ [] ∧ e.scope check_4cd3ec951b68_13.context = .yes ∧
      e.sameSubject check_4cd3ec951b68_13.subject = .yes ∧
      ∀ v ∈ check_4cd3ec951b68_13.verbs, e.measure v check_4cd3ec951b68_13.subject = .yes) ∧
    review check_4cd3ec951b68_13 {e with outcome := f} = ((review check_4cd3ec951b68_13 e).1, f check_4cd3ec951b68_13.subject) :=
  ⟨recorded_iff check_4cd3ec951b68_13 e, outcome_independent check_4cd3ec951b68_13 e f⟩
example : tests check_4cd3ec951b68_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第五条（节选）　鼓励成立物流行业协会，支持物流行业协会开展工作。
工作措施与目标分列核对
-/
def check_63bd457f2811_5 : Rule :=
  ⟨"", ["鼓励"], "成立物流行业协会，支持物流行业协会开展工作"⟩
theorem rule_63bd457f2811_5 (e : Evidence) (f : String → Fact) :
    ((review check_63bd457f2811_5 e).1 = .recorded ↔
      check_63bd457f2811_5.verbs ≠ [] ∧ e.scope check_63bd457f2811_5.context = .yes ∧
      e.sameSubject check_63bd457f2811_5.subject = .yes ∧
      ∀ v ∈ check_63bd457f2811_5.verbs, e.measure v check_63bd457f2811_5.subject = .yes) ∧
    review check_63bd457f2811_5 {e with outcome := f} = ((review check_63bd457f2811_5 e).1, f check_63bd457f2811_5.subject) :=
  ⟨recorded_iff check_63bd457f2811_5 e, outcome_independent check_63bd457f2811_5 e f⟩
example : tests check_63bd457f2811_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第二十一条（节选）　鼓励发展众创、众包、众扶、众筹等新型创新和创业模式，支持创业人员使用自有或者受让的科技成果创办企业。
工作措施与目标分列核对
-/
def check_36b1793e431f_21 : Rule :=
  ⟨"", ["鼓励"], "发展众创、众包、众扶、众筹等新型创新和创业模式，支持创业人员使用自有或者受让的科技成果创办企业"⟩
theorem rule_36b1793e431f_21 (e : Evidence) (f : String → Fact) :
    ((review check_36b1793e431f_21 e).1 = .recorded ↔
      check_36b1793e431f_21.verbs ≠ [] ∧ e.scope check_36b1793e431f_21.context = .yes ∧
      e.sameSubject check_36b1793e431f_21.subject = .yes ∧
      ∀ v ∈ check_36b1793e431f_21.verbs, e.measure v check_36b1793e431f_21.subject = .yes) ∧
    review check_36b1793e431f_21 {e with outcome := f} = ((review check_36b1793e431f_21 e).1, f check_36b1793e431f_21.subject) :=
  ⟨recorded_iff check_36b1793e431f_21 e, outcome_independent check_36b1793e431f_21 e f⟩
example : tests check_36b1793e431f_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第二十三条（节选）　鼓励社会力量通过各种途径支持革命老区建设，积极参与革命老区投资开发、人才培养、科技推广、文化教育、广播电视、旅游开发等促进革命老区发展的活动。
工作措施与目标分列核对
-/
def check_c2f246ebaae2_23 : Rule :=
  ⟨"", ["鼓励"], "社会力量通过各种途径支持革命老区建设，积极参与革命老区投资开发、人才培养、科技推广、文化教育、广播电视、旅游开发等促进革命老区发展的活动"⟩
theorem rule_c2f246ebaae2_23 (e : Evidence) (f : String → Fact) :
    ((review check_c2f246ebaae2_23 e).1 = .recorded ↔
      check_c2f246ebaae2_23.verbs ≠ [] ∧ e.scope check_c2f246ebaae2_23.context = .yes ∧
      e.sameSubject check_c2f246ebaae2_23.subject = .yes ∧
      ∀ v ∈ check_c2f246ebaae2_23.verbs, e.measure v check_c2f246ebaae2_23.subject = .yes) ∧
    review check_c2f246ebaae2_23 {e with outcome := f} = ((review check_c2f246ebaae2_23 e).1, f check_c2f246ebaae2_23.subject) :=
  ⟨recorded_iff check_c2f246ebaae2_23 e, outcome_independent check_c2f246ebaae2_23 e f⟩
example : tests check_c2f246ebaae2_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第十五条（节选）　本省实行重点大气污染物排放总量控制制度。
工作措施与目标分列核对
-/
def check_451fcd34a361_15 : Rule :=
  ⟨"本省", ["实行"], "重点大气污染物排放总量控制制度"⟩
theorem rule_451fcd34a361_15 (e : Evidence) (f : String → Fact) :
    ((review check_451fcd34a361_15 e).1 = .recorded ↔
      check_451fcd34a361_15.verbs ≠ [] ∧ e.scope check_451fcd34a361_15.context = .yes ∧
      e.sameSubject check_451fcd34a361_15.subject = .yes ∧
      ∀ v ∈ check_451fcd34a361_15.verbs, e.measure v check_451fcd34a361_15.subject = .yes) ∧
    review check_451fcd34a361_15 {e with outcome := f} = ((review check_451fcd34a361_15 e).1, f check_451fcd34a361_15.subject) :=
  ⟨recorded_iff check_451fcd34a361_15 e, outcome_independent check_451fcd34a361_15 e f⟩
example : tests check_451fcd34a361_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第八条（节选）　工会推动产业工人队伍建设改革，提升产业工人技能水平，弘扬工匠精神，提高产业工人队伍素质，促进产业工人全面发展。
工作措施与目标分列核对
-/
def check_e6a3cf3b0c02_8 : Rule :=
  ⟨"工会", ["推动"], "产业工人队伍建设改革，提升产业工人技能水平，弘扬工匠精神，提高产业工人队伍素质，促进产业工人全面发展"⟩
theorem rule_e6a3cf3b0c02_8 (e : Evidence) (f : String → Fact) :
    ((review check_e6a3cf3b0c02_8 e).1 = .recorded ↔
      check_e6a3cf3b0c02_8.verbs ≠ [] ∧ e.scope check_e6a3cf3b0c02_8.context = .yes ∧
      e.sameSubject check_e6a3cf3b0c02_8.subject = .yes ∧
      ∀ v ∈ check_e6a3cf3b0c02_8.verbs, e.measure v check_e6a3cf3b0c02_8.subject = .yes) ∧
    review check_e6a3cf3b0c02_8 {e with outcome := f} = ((review check_e6a3cf3b0c02_8 e).1, f check_e6a3cf3b0c02_8.subject) :=
  ⟨recorded_iff check_e6a3cf3b0c02_8 e, outcome_independent check_e6a3cf3b0c02_8 e f⟩
example : tests check_e6a3cf3b0c02_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第十九条（节选）　鼓励学校为乡（镇）人民政府、街道办事处、居民委员会、村民委员会开展的家庭教育活动提供师资和场所等支持。
工作措施与目标分列核对
-/
def check_a6192947366f_19 : Rule :=
  ⟨"", ["鼓励"], "学校为乡（镇）人民政府、街道办事处、居民委员会、村民委员会开展的家庭教育活动提供师资和场所等支持"⟩
theorem rule_a6192947366f_19 (e : Evidence) (f : String → Fact) :
    ((review check_a6192947366f_19 e).1 = .recorded ↔
      check_a6192947366f_19.verbs ≠ [] ∧ e.scope check_a6192947366f_19.context = .yes ∧
      e.sameSubject check_a6192947366f_19.subject = .yes ∧
      ∀ v ∈ check_a6192947366f_19.verbs, e.measure v check_a6192947366f_19.subject = .yes) ∧
    review check_a6192947366f_19 {e with outcome := f} = ((review check_a6192947366f_19 e).1, f check_a6192947366f_19.subject) :=
  ⟨recorded_iff check_a6192947366f_19 e, outcome_independent check_a6192947366f_19 e f⟩
example : tests check_a6192947366f_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第二十九条（节选）　乡（镇）人民政府、街道办事处应当建立困境未成年人、留守儿童信息档案，实行一人一档、动态管理，为家庭教育帮扶和指导提供信息支持。
工作措施与目标分列核对
-/
def check_a6192947366f_29 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当", ["建立"], "困境未成年人、留守儿童信息档案，实行一人一档、动态管理，为家庭教育帮扶和指导提供信息支持"⟩
theorem rule_a6192947366f_29 (e : Evidence) (f : String → Fact) :
    ((review check_a6192947366f_29 e).1 = .recorded ↔
      check_a6192947366f_29.verbs ≠ [] ∧ e.scope check_a6192947366f_29.context = .yes ∧
      e.sameSubject check_a6192947366f_29.subject = .yes ∧
      ∀ v ∈ check_a6192947366f_29.verbs, e.measure v check_a6192947366f_29.subject = .yes) ∧
    review check_a6192947366f_29 {e with outcome := f} = ((review check_a6192947366f_29 e).1, f check_a6192947366f_29.subject) :=
  ⟨recorded_iff check_a6192947366f_29 e, outcome_independent check_a6192947366f_29 e f⟩
example : tests check_a6192947366f_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十条（节选）　省和设区的市人民政府建立健全与台港澳家庭教育工作合作机制，加强家庭教育人才、信息交流，促进家庭教育融合发展。
工作措施与目标分列核对
-/
def check_a6192947366f_30 : Rule :=
  ⟨"省和设区的市人民政府", ["建立"], "健全与台港澳家庭教育工作合作机制，加强家庭教育人才、信息交流，促进家庭教育融合发展"⟩
theorem rule_a6192947366f_30 (e : Evidence) (f : String → Fact) :
    ((review check_a6192947366f_30 e).1 = .recorded ↔
      check_a6192947366f_30.verbs ≠ [] ∧ e.scope check_a6192947366f_30.context = .yes ∧
      e.sameSubject check_a6192947366f_30.subject = .yes ∧
      ∀ v ∈ check_a6192947366f_30.verbs, e.measure v check_a6192947366f_30.subject = .yes) ∧
    review check_a6192947366f_30 {e with outcome := f} = ((review check_a6192947366f_30 e).1, f check_a6192947366f_30.subject) :=
  ⟨recorded_iff check_a6192947366f_30 e, outcome_independent check_a6192947366f_30 e f⟩
example : tests check_a6192947366f_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第四条（节选）　鼓励社会各界帮助支持少数民族和民族地区发展经济和社会事业。
工作措施与目标分列核对
-/
def check_1c6b2fd5b196_4 : Rule :=
  ⟨"", ["鼓励"], "社会各界帮助支持少数民族和民族地区发展经济和社会事业"⟩
theorem rule_1c6b2fd5b196_4 (e : Evidence) (f : String → Fact) :
    ((review check_1c6b2fd5b196_4 e).1 = .recorded ↔
      check_1c6b2fd5b196_4.verbs ≠ [] ∧ e.scope check_1c6b2fd5b196_4.context = .yes ∧
      e.sameSubject check_1c6b2fd5b196_4.subject = .yes ∧
      ∀ v ∈ check_1c6b2fd5b196_4.verbs, e.measure v check_1c6b2fd5b196_4.subject = .yes) ∧
    review check_1c6b2fd5b196_4 {e with outcome := f} = ((review check_1c6b2fd5b196_4 e).1, f check_1c6b2fd5b196_4.subject) :=
  ⟨recorded_iff check_1c6b2fd5b196_4 e, outcome_independent check_1c6b2fd5b196_4 e f⟩
example : tests check_1c6b2fd5b196_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十条（节选）　省人民政府民政部门制定统一的信息数据对接标准，依托省大数据资源平台整合志愿服务相关信息和数据，实现全省志愿服务数据统一归集、统一管理和共享交换。
工作措施与目标分列核对
-/
def check_6a930fcade2b_30 : Rule :=
  ⟨"省人民政府民政部门", ["制定"], "统一的信息数据对接标准，依托省大数据资源平台整合志愿服务相关信息和数据，实现全省志愿服务数据统一归集、统一管理和共享交换"⟩
theorem rule_6a930fcade2b_30 (e : Evidence) (f : String → Fact) :
    ((review check_6a930fcade2b_30 e).1 = .recorded ↔
      check_6a930fcade2b_30.verbs ≠ [] ∧ e.scope check_6a930fcade2b_30.context = .yes ∧
      e.sameSubject check_6a930fcade2b_30.subject = .yes ∧
      ∀ v ∈ check_6a930fcade2b_30.verbs, e.measure v check_6a930fcade2b_30.subject = .yes) ∧
    review check_6a930fcade2b_30 {e with outcome := f} = ((review check_6a930fcade2b_30 e).1, f check_6a930fcade2b_30.subject) :=
  ⟨recorded_iff check_6a930fcade2b_30 e, outcome_independent check_6a930fcade2b_30 e f⟩
example : tests check_6a930fcade2b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第七条（节选）　鼓励开展教育督导研究，支持教育督导机构加强国际国内交流与合作，提升教育督导水平。
工作措施与目标分列核对
-/
def check_96bc2f7f8a28_7 : Rule :=
  ⟨"", ["鼓励"], "开展教育督导研究，支持教育督导机构加强国际国内交流与合作，提升教育督导水平"⟩
theorem rule_96bc2f7f8a28_7 (e : Evidence) (f : String → Fact) :
    ((review check_96bc2f7f8a28_7 e).1 = .recorded ↔
      check_96bc2f7f8a28_7.verbs ≠ [] ∧ e.scope check_96bc2f7f8a28_7.context = .yes ∧
      e.sameSubject check_96bc2f7f8a28_7.subject = .yes ∧
      ∀ v ∈ check_96bc2f7f8a28_7.verbs, e.measure v check_96bc2f7f8a28_7.subject = .yes) ∧
    review check_96bc2f7f8a28_7 {e with outcome := f} = ((review check_96bc2f7f8a28_7 e).1, f check_96bc2f7f8a28_7.subject) :=
  ⟨recorded_iff check_96bc2f7f8a28_7 e, outcome_independent check_96bc2f7f8a28_7 e f⟩
example : tests check_96bc2f7f8a28_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第七条（节选）　省人民政府定期组织开展文物普查工作，设区的市、县级人民政府定期对本行政区域内的不可移动文物和馆藏文物进行普查登记，并向省人民政府文物行政主管部门备案。
工作措施与目标分列核对
-/
def check_a0463a945a8f_7 : Rule :=
  ⟨"省人民政府定期", ["组织"], "开展文物普查工作，设区的市、县级人民政府定期对本行政区域内的不可移动文物和馆藏文物进行普查登记，并向省人民政府文物行政主管部门备案"⟩
theorem rule_a0463a945a8f_7 (e : Evidence) (f : String → Fact) :
    ((review check_a0463a945a8f_7 e).1 = .recorded ↔
      check_a0463a945a8f_7.verbs ≠ [] ∧ e.scope check_a0463a945a8f_7.context = .yes ∧
      e.sameSubject check_a0463a945a8f_7.subject = .yes ∧
      ∀ v ∈ check_a0463a945a8f_7.verbs, e.measure v check_a0463a945a8f_7.subject = .yes) ∧
    review check_a0463a945a8f_7 {e with outcome := f} = ((review check_a0463a945a8f_7 e).1, f check_a0463a945a8f_7.subject) :=
  ⟨recorded_iff check_a0463a945a8f_7 e, outcome_independent check_a0463a945a8f_7 e f⟩
example : tests check_a0463a945a8f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十七条（节选）　国家保护合法使用的无线电频率免受有害干扰。
工作措施与目标分列核对
-/
def check_e46d7b36361b_17 : Rule :=
  ⟨"国家", ["保护"], "合法使用的无线电频率免受有害干扰"⟩
theorem rule_e46d7b36361b_17 (e : Evidence) (f : String → Fact) :
    ((review check_e46d7b36361b_17 e).1 = .recorded ↔
      check_e46d7b36361b_17.verbs ≠ [] ∧ e.scope check_e46d7b36361b_17.context = .yes ∧
      e.sameSubject check_e46d7b36361b_17.subject = .yes ∧
      ∀ v ∈ check_e46d7b36361b_17.verbs, e.measure v check_e46d7b36361b_17.subject = .yes) ∧
    review check_e46d7b36361b_17 {e with outcome := f} = ((review check_e46d7b36361b_17 e).1, f check_e46d7b36361b_17.subject) :=
  ⟨recorded_iff check_e46d7b36361b_17 e, outcome_independent check_e46d7b36361b_17 e f⟩
example : tests check_e46d7b36361b_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第十六条（节选）　鼓励各级机关建立健全效能激励制度，在开展机关效能建设工作中，对结合实际创新体制机制、创造性开展工作、完成工作任务成效显著的机关及其工作人员，结合绩效考评、效能督查结果应用，予以奖励。
工作措施与目标分列核对
-/
def check_711703063382_16 : Rule :=
  ⟨"", ["鼓励"], "各级机关建立健全效能激励制度，在开展机关效能建设工作中，对结合实际创新体制机制、创造性开展工作、完成工作任务成效显著的机关及其工作人员，结合绩效考评、效能督查结果应用，予以奖励"⟩
theorem rule_711703063382_16 (e : Evidence) (f : String → Fact) :
    ((review check_711703063382_16 e).1 = .recorded ↔
      check_711703063382_16.verbs ≠ [] ∧ e.scope check_711703063382_16.context = .yes ∧
      e.sameSubject check_711703063382_16.subject = .yes ∧
      ∀ v ∈ check_711703063382_16.verbs, e.measure v check_711703063382_16.subject = .yes) ∧
    review check_711703063382_16 {e with outcome := f} = ((review check_711703063382_16 e).1, f check_711703063382_16.subject) :=
  ⟨recorded_iff check_711703063382_16 e, outcome_independent check_711703063382_16 e f⟩
example : tests check_711703063382_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第七条（节选）　倡导社会各界营造鼓励创新的氛围，宽容民营经济组织及其经营者在创新创业、推进改革中出现的失误。
工作措施与目标分列核对
-/
def check_7598e0f34fdd_7 : Rule :=
  ⟨"", ["倡导"], "社会各界营造鼓励创新的氛围，宽容民营经济组织及其经营者在创新创业、推进改革中出现的失误"⟩
theorem rule_7598e0f34fdd_7 (e : Evidence) (f : String → Fact) :
    ((review check_7598e0f34fdd_7 e).1 = .recorded ↔
      check_7598e0f34fdd_7.verbs ≠ [] ∧ e.scope check_7598e0f34fdd_7.context = .yes ∧
      e.sameSubject check_7598e0f34fdd_7.subject = .yes ∧
      ∀ v ∈ check_7598e0f34fdd_7.verbs, e.measure v check_7598e0f34fdd_7.subject = .yes) ∧
    review check_7598e0f34fdd_7 {e with outcome := f} = ((review check_7598e0f34fdd_7 e).1, f check_7598e0f34fdd_7.subject) :=
  ⟨recorded_iff check_7598e0f34fdd_7 e, outcome_independent check_7598e0f34fdd_7 e f⟩
example : tests check_7598e0f34fdd_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十四条（节选）　本省实行重点水污染物排放总量控制制度。
工作措施与目标分列核对
-/
def check_b68f96ee18c7_14 : Rule :=
  ⟨"本省", ["实行"], "重点水污染物排放总量控制制度"⟩
theorem rule_b68f96ee18c7_14 (e : Evidence) (f : String → Fact) :
    ((review check_b68f96ee18c7_14 e).1 = .recorded ↔
      check_b68f96ee18c7_14.verbs ≠ [] ∧ e.scope check_b68f96ee18c7_14.context = .yes ∧
      e.sameSubject check_b68f96ee18c7_14.subject = .yes ∧
      ∀ v ∈ check_b68f96ee18c7_14.verbs, e.measure v check_b68f96ee18c7_14.subject = .yes) ∧
    review check_b68f96ee18c7_14 {e with outcome := f} = ((review check_b68f96ee18c7_14 e).1, f check_b68f96ee18c7_14.subject) :=
  ⟨recorded_iff check_b68f96ee18c7_14 e, outcome_independent check_b68f96ee18c7_14 e f⟩
example : tests check_b68f96ee18c7_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第四十四条（节选）　鼓励自由贸易试验区扩大对台先行先试，探索闽台海洋产业合作新模式，加大闽台海洋产业对接力度，鼓励台湾地区优势特色产业企业来闽发展，支持创建海峡两岸中小企业合作区。
工作措施与目标分列核对
-/
def check_94ce44fbded7_44 : Rule :=
  ⟨"", ["鼓励"], "自由贸易试验区扩大对台先行先试，探索闽台海洋产业合作新模式，加大闽台海洋产业对接力度，鼓励台湾地区优势特色产业企业来闽发展，支持创建海峡两岸中小企业合作区"⟩
theorem rule_94ce44fbded7_44 (e : Evidence) (f : String → Fact) :
    ((review check_94ce44fbded7_44 e).1 = .recorded ↔
      check_94ce44fbded7_44.verbs ≠ [] ∧ e.scope check_94ce44fbded7_44.context = .yes ∧
      e.sameSubject check_94ce44fbded7_44.subject = .yes ∧
      ∀ v ∈ check_94ce44fbded7_44.verbs, e.measure v check_94ce44fbded7_44.subject = .yes) ∧
    review check_94ce44fbded7_44 {e with outcome := f} = ((review check_94ce44fbded7_44 e).1, f check_94ce44fbded7_44.subject) :=
  ⟨recorded_iff check_94ce44fbded7_44 e, outcome_independent check_94ce44fbded7_44 e f⟩
example : tests check_94ce44fbded7_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十八条（节选）　鼓励委托电梯生产单位和维护保养单位作为电梯使用管理单位。
工作措施与目标分列核对
-/
def check_28cf3d04b0e9_18 : Rule :=
  ⟨"", ["鼓励"], "委托电梯生产单位和维护保养单位作为电梯使用管理单位"⟩
theorem rule_28cf3d04b0e9_18 (e : Evidence) (f : String → Fact) :
    ((review check_28cf3d04b0e9_18 e).1 = .recorded ↔
      check_28cf3d04b0e9_18.verbs ≠ [] ∧ e.scope check_28cf3d04b0e9_18.context = .yes ∧
      e.sameSubject check_28cf3d04b0e9_18.subject = .yes ∧
      ∀ v ∈ check_28cf3d04b0e9_18.verbs, e.measure v check_28cf3d04b0e9_18.subject = .yes) ∧
    review check_28cf3d04b0e9_18 {e with outcome := f} = ((review check_28cf3d04b0e9_18 e).1, f check_28cf3d04b0e9_18.subject) :=
  ⟨recorded_iff check_28cf3d04b0e9_18 e, outcome_independent check_28cf3d04b0e9_18 e f⟩
example : tests check_28cf3d04b0e9_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第四条（节选）　政府鼓励矿产资源勘查、开发的科学技术研究，推广先进技术，提高矿产资源勘查、开发的科学技术水平。
工作措施与目标分列核对
-/
def check_db10386e0afb_4 : Rule :=
  ⟨"政府", ["鼓励"], "矿产资源勘查、开发的科学技术研究，推广先进技术，提高矿产资源勘查、开发的科学技术水平"⟩
theorem rule_db10386e0afb_4 (e : Evidence) (f : String → Fact) :
    ((review check_db10386e0afb_4 e).1 = .recorded ↔
      check_db10386e0afb_4.verbs ≠ [] ∧ e.scope check_db10386e0afb_4.context = .yes ∧
      e.sameSubject check_db10386e0afb_4.subject = .yes ∧
      ∀ v ∈ check_db10386e0afb_4.verbs, e.measure v check_db10386e0afb_4.subject = .yes) ∧
    review check_db10386e0afb_4 {e with outcome := f} = ((review check_db10386e0afb_4 e).1, f check_db10386e0afb_4.subject) :=
  ⟨recorded_iff check_db10386e0afb_4 e, outcome_independent check_db10386e0afb_4 e f⟩
example : tests check_db10386e0afb_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第五条（节选）　国务院征信业监督管理部门派驻本省机构按照职责加强征信业监督管理，国家派驻本省其他机构做好社会信用体系建设相关工作。
工作措施与目标分列核对
-/
def check_57dff31da651_5 : Rule :=
  ⟨"国务院征信业监督管理部门派驻本省机构按照职责", ["加强"], "征信业监督管理，国家派驻本省其他机构做好社会信用体系建设相关工作"⟩
theorem rule_57dff31da651_5 (e : Evidence) (f : String → Fact) :
    ((review check_57dff31da651_5 e).1 = .recorded ↔
      check_57dff31da651_5.verbs ≠ [] ∧ e.scope check_57dff31da651_5.context = .yes ∧
      e.sameSubject check_57dff31da651_5.subject = .yes ∧
      ∀ v ∈ check_57dff31da651_5.verbs, e.measure v check_57dff31da651_5.subject = .yes) ∧
    review check_57dff31da651_5 {e with outcome := f} = ((review check_57dff31da651_5 e).1, f check_57dff31da651_5.subject) :=
  ⟨recorded_iff check_57dff31da651_5 e, outcome_independent check_57dff31da651_5 e f⟩
example : tests check_57dff31da651_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第十五条（节选）　鼓励和扶持新闻出版、影视制作和发行放映机构加强社会科学普及作品的出版、制作和发行放映。
两项措施逐项核对
-/
def check_aa9f8bfcad5f_15 : Rule :=
  ⟨"", ["鼓励", "扶持"], "新闻出版、影视制作和发行放映机构加强社会科学普及作品的出版、制作和发行放映"⟩
theorem rule_aa9f8bfcad5f_15 (e : Evidence) (f : String → Fact) :
    ((review check_aa9f8bfcad5f_15 e).1 = .recorded ↔
      check_aa9f8bfcad5f_15.verbs ≠ [] ∧ e.scope check_aa9f8bfcad5f_15.context = .yes ∧
      e.sameSubject check_aa9f8bfcad5f_15.subject = .yes ∧
      ∀ v ∈ check_aa9f8bfcad5f_15.verbs, e.measure v check_aa9f8bfcad5f_15.subject = .yes) ∧
    review check_aa9f8bfcad5f_15 {e with outcome := f} = ((review check_aa9f8bfcad5f_15 e).1, f check_aa9f8bfcad5f_15.subject) :=
  ⟨recorded_iff check_aa9f8bfcad5f_15 e, outcome_independent check_aa9f8bfcad5f_15 e f⟩
example : tests check_aa9f8bfcad5f_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第四十一条（节选）　鼓励和引导金融机构为种子生产经营和收储提供信贷支持。
两项措施逐项核对
-/
def check_8bdf4ba8a836_41 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构为种子生产经营和收储提供信贷支持"⟩
theorem rule_8bdf4ba8a836_41 (e : Evidence) (f : String → Fact) :
    ((review check_8bdf4ba8a836_41 e).1 = .recorded ↔
      check_8bdf4ba8a836_41.verbs ≠ [] ∧ e.scope check_8bdf4ba8a836_41.context = .yes ∧
      e.sameSubject check_8bdf4ba8a836_41.subject = .yes ∧
      ∀ v ∈ check_8bdf4ba8a836_41.verbs, e.measure v check_8bdf4ba8a836_41.subject = .yes) ∧
    review check_8bdf4ba8a836_41 {e with outcome := f} = ((review check_8bdf4ba8a836_41 e).1, f check_8bdf4ba8a836_41.subject) :=
  ⟨recorded_iff check_8bdf4ba8a836_41 e, outcome_independent check_8bdf4ba8a836_41 e f⟩
example : tests check_8bdf4ba8a836_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十条（节选）　鼓励社会力量捐助支持科学技术进步与创新活动。
工作措施与目标分列核对
-/
def check_4463078aba46_10 : Rule :=
  ⟨"", ["鼓励"], "社会力量捐助支持科学技术进步与创新活动"⟩
theorem rule_4463078aba46_10 (e : Evidence) (f : String → Fact) :
    ((review check_4463078aba46_10 e).1 = .recorded ↔
      check_4463078aba46_10.verbs ≠ [] ∧ e.scope check_4463078aba46_10.context = .yes ∧
      e.sameSubject check_4463078aba46_10.subject = .yes ∧
      ∀ v ∈ check_4463078aba46_10.verbs, e.measure v check_4463078aba46_10.subject = .yes) ∧
    review check_4463078aba46_10 {e with outcome := f} = ((review check_4463078aba46_10 e).1, f check_4463078aba46_10.subject) :=
  ⟨recorded_iff check_4463078aba46_10 e, outcome_independent check_4463078aba46_10 e f⟩
example : tests check_4463078aba46_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第十四条（节选）　县级人民政府建立红色文化遗存名录，并向社会公布。
工作措施与目标分列核对
-/
def check_3e274fecfd86_14 : Rule :=
  ⟨"县级人民政府", ["建立"], "红色文化遗存名录，并向社会公布"⟩
theorem rule_3e274fecfd86_14 (e : Evidence) (f : String → Fact) :
    ((review check_3e274fecfd86_14 e).1 = .recorded ↔
      check_3e274fecfd86_14.verbs ≠ [] ∧ e.scope check_3e274fecfd86_14.context = .yes ∧
      e.sameSubject check_3e274fecfd86_14.subject = .yes ∧
      ∀ v ∈ check_3e274fecfd86_14.verbs, e.measure v check_3e274fecfd86_14.subject = .yes) ∧
    review check_3e274fecfd86_14 {e with outcome := f} = ((review check_3e274fecfd86_14 e).1, f check_3e274fecfd86_14.subject) :=
  ⟨recorded_iff check_3e274fecfd86_14 e, outcome_independent check_3e274fecfd86_14 e f⟩
example : tests check_3e274fecfd86_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二十八条（节选）　鼓励不可移动红色文化遗存管理单位与国家机关、社会团体、企业事业单位和其他组织建立共建共享机制，为开展红色文化教育等活动提供便利。
工作措施与目标分列核对
-/
def check_3e274fecfd86_28 : Rule :=
  ⟨"", ["鼓励"], "不可移动红色文化遗存管理单位与国家机关、社会团体、企业事业单位和其他组织建立共建共享机制，为开展红色文化教育等活动提供便利"⟩
theorem rule_3e274fecfd86_28 (e : Evidence) (f : String → Fact) :
    ((review check_3e274fecfd86_28 e).1 = .recorded ↔
      check_3e274fecfd86_28.verbs ≠ [] ∧ e.scope check_3e274fecfd86_28.context = .yes ∧
      e.sameSubject check_3e274fecfd86_28.subject = .yes ∧
      ∀ v ∈ check_3e274fecfd86_28.verbs, e.measure v check_3e274fecfd86_28.subject = .yes) ∧
    review check_3e274fecfd86_28 {e with outcome := f} = ((review check_3e274fecfd86_28 e).1, f check_3e274fecfd86_28.subject) :=
  ⟨recorded_iff check_3e274fecfd86_28 e, outcome_independent check_3e274fecfd86_28 e f⟩
example : tests check_3e274fecfd86_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第三十七条（节选）　鼓励为老年人提供志愿服务，倡导结对帮扶、邻里互助和健康老年人为高龄困难老年人服务，支持慈善组织为老年人提供慈善救助。
工作措施与目标分列核对
-/
def check_852b3b54a213_37 : Rule :=
  ⟨"", ["鼓励"], "为老年人提供志愿服务，倡导结对帮扶、邻里互助和健康老年人为高龄困难老年人服务，支持慈善组织为老年人提供慈善救助"⟩
theorem rule_852b3b54a213_37 (e : Evidence) (f : String → Fact) :
    ((review check_852b3b54a213_37 e).1 = .recorded ↔
      check_852b3b54a213_37.verbs ≠ [] ∧ e.scope check_852b3b54a213_37.context = .yes ∧
      e.sameSubject check_852b3b54a213_37.subject = .yes ∧
      ∀ v ∈ check_852b3b54a213_37.verbs, e.measure v check_852b3b54a213_37.subject = .yes) ∧
    review check_852b3b54a213_37 {e with outcome := f} = ((review check_852b3b54a213_37 e).1, f check_852b3b54a213_37.subject) :=
  ⟨recorded_iff check_852b3b54a213_37 e, outcome_independent check_852b3b54a213_37 e f⟩
example : tests check_852b3b54a213_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第九条（节选）　省档案主管部门建立由档案、图书、历史、文博工作及其相关领域专家组成的闽台关系档案专家库，为闽台关系档案认定、价值评估、保护修复、研究利用等提供咨询和技术支持。
工作措施与目标分列核对
-/
def check_ed8422b99659_9 : Rule :=
  ⟨"省档案主管部门", ["建立"], "由档案、图书、历史、文博工作及其相关领域专家组成的闽台关系档案专家库，为闽台关系档案认定、价值评估、保护修复、研究利用等提供咨询和技术支持"⟩
theorem rule_ed8422b99659_9 (e : Evidence) (f : String → Fact) :
    ((review check_ed8422b99659_9 e).1 = .recorded ↔
      check_ed8422b99659_9.verbs ≠ [] ∧ e.scope check_ed8422b99659_9.context = .yes ∧
      e.sameSubject check_ed8422b99659_9.subject = .yes ∧
      ∀ v ∈ check_ed8422b99659_9.verbs, e.measure v check_ed8422b99659_9.subject = .yes) ∧
    review check_ed8422b99659_9 {e with outcome := f} = ((review check_ed8422b99659_9 e).1, f check_ed8422b99659_9.subject) :=
  ⟨recorded_iff check_ed8422b99659_9 e, outcome_independent check_ed8422b99659_9 e f⟩
example : tests check_ed8422b99659_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十一条（节选）　闽江、九龙江流域县级以上地方人民政府建立以国民经济和社会发展规划为统领，国土空间规划为基础，专项规划、区域规划为支撑的闽江、九龙江流域规划体系，充分发挥规划对推进流域生态环境保护和绿色发展的引领、指导和约束作用。
工作措施与目标分列核对
-/
def check_c69bb6a47609_11 : Rule :=
  ⟨"闽江、九龙江流域县级以上地方人民政府", ["建立"], "以国民经济和社会发展规划为统领，国土空间规划为基础，专项规划、区域规划为支撑的闽江、九龙江流域规划体系，充分发挥规划对推进流域生态环境保护和绿色发展的引领、指导和约束作用"⟩
theorem rule_c69bb6a47609_11 (e : Evidence) (f : String → Fact) :
    ((review check_c69bb6a47609_11 e).1 = .recorded ↔
      check_c69bb6a47609_11.verbs ≠ [] ∧ e.scope check_c69bb6a47609_11.context = .yes ∧
      e.sameSubject check_c69bb6a47609_11.subject = .yes ∧
      ∀ v ∈ check_c69bb6a47609_11.verbs, e.measure v check_c69bb6a47609_11.subject = .yes) ∧
    review check_c69bb6a47609_11 {e with outcome := f} = ((review check_c69bb6a47609_11 e).1, f check_c69bb6a47609_11.subject) :=
  ⟨recorded_iff check_c69bb6a47609_11 e, outcome_independent check_c69bb6a47609_11 e f⟩
example : tests check_c69bb6a47609_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第五十条（节选）　闽江、九龙江流域县级以上地方人民政府支持、引导城乡居民绿色消费，加强基础设施绿色设计和更新升级改造，促进绿色发展。
两项措施逐项核对
-/
def check_c69bb6a47609_50 : Rule :=
  ⟨"闽江、九龙江流域县级以上地方人民政府", ["支持", "引导"], "城乡居民绿色消费，加强基础设施绿色设计和更新升级改造，促进绿色发展"⟩
theorem rule_c69bb6a47609_50 (e : Evidence) (f : String → Fact) :
    ((review check_c69bb6a47609_50 e).1 = .recorded ↔
      check_c69bb6a47609_50.verbs ≠ [] ∧ e.scope check_c69bb6a47609_50.context = .yes ∧
      e.sameSubject check_c69bb6a47609_50.subject = .yes ∧
      ∀ v ∈ check_c69bb6a47609_50.verbs, e.measure v check_c69bb6a47609_50.subject = .yes) ∧
    review check_c69bb6a47609_50 {e with outcome := f} = ((review check_c69bb6a47609_50 e).1, f check_c69bb6a47609_50.subject) :=
  ⟨recorded_iff check_c69bb6a47609_50 e, outcome_independent check_c69bb6a47609_50 e f⟩
example : tests check_c69bb6a47609_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第十一条（节选）　鼓励金融机构、地方金融组织为民营经济组织、中小微企业、个体工商户提供融资便利，支持市场主体稳定和促进就业。
工作措施与目标分列核对
-/
def check_b5b6bf305be7_11 : Rule :=
  ⟨"", ["鼓励"], "金融机构、地方金融组织为民营经济组织、中小微企业、个体工商户提供融资便利，支持市场主体稳定和促进就业"⟩
theorem rule_b5b6bf305be7_11 (e : Evidence) (f : String → Fact) :
    ((review check_b5b6bf305be7_11 e).1 = .recorded ↔
      check_b5b6bf305be7_11.verbs ≠ [] ∧ e.scope check_b5b6bf305be7_11.context = .yes ∧
      e.sameSubject check_b5b6bf305be7_11.subject = .yes ∧
      ∀ v ∈ check_b5b6bf305be7_11.verbs, e.measure v check_b5b6bf305be7_11.subject = .yes) ∧
    review check_b5b6bf305be7_11 {e with outcome := f} = ((review check_b5b6bf305be7_11 e).1, f check_b5b6bf305be7_11.subject) :=
  ⟨recorded_iff check_b5b6bf305be7_11 e, outcome_independent check_b5b6bf305be7_11 e f⟩
example : tests check_b5b6bf305be7_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第十七条（节选）　引导和规范互联网平台经济等新产业、新业态、新商业模式健康发展，创造更多就业岗位。
两项措施逐项核对
-/
def check_b5b6bf305be7_17 : Rule :=
  ⟨"", ["引导", "规范"], "互联网平台经济等新产业、新业态、新商业模式健康发展，创造更多就业岗位"⟩
theorem rule_b5b6bf305be7_17 (e : Evidence) (f : String → Fact) :
    ((review check_b5b6bf305be7_17 e).1 = .recorded ↔
      check_b5b6bf305be7_17.verbs ≠ [] ∧ e.scope check_b5b6bf305be7_17.context = .yes ∧
      e.sameSubject check_b5b6bf305be7_17.subject = .yes ∧
      ∀ v ∈ check_b5b6bf305be7_17.verbs, e.measure v check_b5b6bf305be7_17.subject = .yes) ∧
    review check_b5b6bf305be7_17 {e with outcome := f} = ((review check_b5b6bf305be7_17 e).1, f check_b5b6bf305be7_17.subject) :=
  ⟨recorded_iff check_b5b6bf305be7_17 e, outcome_independent check_b5b6bf305be7_17 e f⟩
example : tests check_b5b6bf305be7_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
