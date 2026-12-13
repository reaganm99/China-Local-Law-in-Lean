import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十二条（节选）　发挥发展规划、产业政策、行业标准等对投资活动的引导作用，完善天使投资基金、创业投资基金、股权投资基金、并购基金、股权转受让基金等全要素的股权投资基金体系，激发社会资本投资潜力和创新活力，助推企业快速成长。
地方治理明确措施的记录
-/
def check_fdb5285a6d90_22 : Rule :=
  ⟨"发挥发展规划、产业政策、行业标准等对投资活动的引导作用，", ["完善"], "天使投资基金、创业投资基金、股权投资基金、并购基金、股权转受让基金等全要素的股权投资基金体系"⟩
theorem rule_fdb5285a6d90_22 (e : Evidence) (f : String → Fact) :
    ((review check_fdb5285a6d90_22 e).1 = .recorded ↔
      check_fdb5285a6d90_22.verbs ≠ [] ∧ e.scope check_fdb5285a6d90_22.context = .yes ∧
      e.sameSubject check_fdb5285a6d90_22.subject = .yes ∧
      ∀ v ∈ check_fdb5285a6d90_22.verbs, e.measure v check_fdb5285a6d90_22.subject = .yes) ∧
    review check_fdb5285a6d90_22 {e with outcome := f} = ((review check_fdb5285a6d90_22 e).1, f check_fdb5285a6d90_22.subject) :=
  ⟨recorded_iff check_fdb5285a6d90_22 e, outcome_independent check_fdb5285a6d90_22 e f⟩
example : tests check_fdb5285a6d90_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第四十六条（节选）　收取的计划用水户超计划用水加价水费纳入本级财政专户，实行收支两条线管理，每年的支出纳入部门预算，专项用于节水工作。
地方治理明确措施的记录
-/
def check_6c0c2b241c1d_46 : Rule :=
  ⟨"收取的计划用水户超计划用水加价水费纳入本级财政专户，", ["实行"], "收支两条线管理"⟩
theorem rule_6c0c2b241c1d_46 (e : Evidence) (f : String → Fact) :
    ((review check_6c0c2b241c1d_46 e).1 = .recorded ↔
      check_6c0c2b241c1d_46.verbs ≠ [] ∧ e.scope check_6c0c2b241c1d_46.context = .yes ∧
      e.sameSubject check_6c0c2b241c1d_46.subject = .yes ∧
      ∀ v ∈ check_6c0c2b241c1d_46.verbs, e.measure v check_6c0c2b241c1d_46.subject = .yes) ∧
    review check_6c0c2b241c1d_46 {e with outcome := f} = ((review check_6c0c2b241c1d_46 e).1, f check_6c0c2b241c1d_46.subject) :=
  ⟨recorded_iff check_6c0c2b241c1d_46 e, outcome_independent check_6c0c2b241c1d_46 e f⟩
example : tests check_6c0c2b241c1d_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第三条（节选）　行业协会的宗旨是为会员提供服务，维护全体会员整体利益，保障行业公平竞争，沟通会员与政府、社会之间的联系，促进行业的经济发展。
地方治理明确措施的记录
-/
def check_67a330f6da48_3 : Rule :=
  ⟨"行业协会的宗旨是为会员提供服务，", ["维护"], "全体会员整体利益"⟩
theorem rule_67a330f6da48_3 (e : Evidence) (f : String → Fact) :
    ((review check_67a330f6da48_3 e).1 = .recorded ↔
      check_67a330f6da48_3.verbs ≠ [] ∧ e.scope check_67a330f6da48_3.context = .yes ∧
      e.sameSubject check_67a330f6da48_3.subject = .yes ∧
      ∀ v ∈ check_67a330f6da48_3.verbs, e.measure v check_67a330f6da48_3.subject = .yes) ∧
    review check_67a330f6da48_3 {e with outcome := f} = ((review check_67a330f6da48_3 e).1, f check_67a330f6da48_3.subject) :=
  ⟨recorded_iff check_67a330f6da48_3 e, outcome_independent check_67a330f6da48_3 e f⟩
example : tests check_67a330f6da48_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十六条（节选）　县级市、区人民代表大会换届选举时，综合考虑开发区实际情况，优化开发区内的代表结构。
地方治理明确措施的记录
-/
def check_c940665d0840_16 : Rule :=
  ⟨"县级市、区人民代表大会换届选举时，综合考虑开发区实际情况，", ["优化"], "开发区内的代表结构"⟩
theorem rule_c940665d0840_16 (e : Evidence) (f : String → Fact) :
    ((review check_c940665d0840_16 e).1 = .recorded ↔
      check_c940665d0840_16.verbs ≠ [] ∧ e.scope check_c940665d0840_16.context = .yes ∧
      e.sameSubject check_c940665d0840_16.subject = .yes ∧
      ∀ v ∈ check_c940665d0840_16.verbs, e.measure v check_c940665d0840_16.subject = .yes) ∧
    review check_c940665d0840_16 {e with outcome := f} = ((review check_c940665d0840_16 e).1, f check_c940665d0840_16.subject) :=
  ⟨recorded_iff check_c940665d0840_16 e, outcome_independent check_c940665d0840_16 e f⟩
example : tests check_c940665d0840_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第三十条（节选）　举报奖励所需经费由财政拨款，同时接受社会捐赠，实行专款专用。
地方治理明确措施的记录
-/
def check_814abf84965b_30 : Rule :=
  ⟨"举报奖励所需经费由财政拨款，同时接受社会捐赠，", ["实行"], "专款专用"⟩
theorem rule_814abf84965b_30 (e : Evidence) (f : String → Fact) :
    ((review check_814abf84965b_30 e).1 = .recorded ↔
      check_814abf84965b_30.verbs ≠ [] ∧ e.scope check_814abf84965b_30.context = .yes ∧
      e.sameSubject check_814abf84965b_30.subject = .yes ∧
      ∀ v ∈ check_814abf84965b_30.verbs, e.measure v check_814abf84965b_30.subject = .yes) ∧
    review check_814abf84965b_30 {e with outcome := f} = ((review check_814abf84965b_30 e).1, f check_814abf84965b_30.subject) :=
  ⟨recorded_iff check_814abf84965b_30 e, outcome_independent check_814abf84965b_30 e f⟩
example : tests check_814abf84965b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第三条（节选）　发扬社会主义人道主义，防止残疾的发生和发展，理解、尊重、关心和帮助残疾人，切实推进对残疾人在生活、生产、就业、教育、医疗、康复、娱乐、婚姻等方面的社会保障，是全社会的共同责任。
地方治理明确措施的记录
-/
def check_cd04728146cd_3 : Rule :=
  ⟨"发扬社会主义人道主义，防止残疾的发生和发展，理解、尊重、关心和帮助残疾人，切实", ["推进"], "对残疾人在生活、生产、就业、教育、医疗、康复、娱乐、婚姻等方面的社会保障"⟩
theorem rule_cd04728146cd_3 (e : Evidence) (f : String → Fact) :
    ((review check_cd04728146cd_3 e).1 = .recorded ↔
      check_cd04728146cd_3.verbs ≠ [] ∧ e.scope check_cd04728146cd_3.context = .yes ∧
      e.sameSubject check_cd04728146cd_3.subject = .yes ∧
      ∀ v ∈ check_cd04728146cd_3.verbs, e.measure v check_cd04728146cd_3.subject = .yes) ∧
    review check_cd04728146cd_3 {e with outcome := f} = ((review check_cd04728146cd_3 e).1, f check_cd04728146cd_3.subject) :=
  ⟨recorded_iff check_cd04728146cd_3 e, outcome_independent check_cd04728146cd_3 e f⟩
example : tests check_cd04728146cd_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第十八条（节选）　按照有利于水污染物排放总量减少的原则，鼓励水污染物排污权有偿使用和交易。
鼓励和支持措施的记录
-/
def check_163d6b0a7b41_18 : Rule :=
  ⟨"按照有利于水污染物排放总量减少的原则，", ["鼓励"], "水污染物排污权有偿使用和交易"⟩
theorem rule_163d6b0a7b41_18 (e : Evidence) (f : String → Fact) :
    ((review check_163d6b0a7b41_18 e).1 = .recorded ↔
      check_163d6b0a7b41_18.verbs ≠ [] ∧ e.scope check_163d6b0a7b41_18.context = .yes ∧
      e.sameSubject check_163d6b0a7b41_18.subject = .yes ∧
      ∀ v ∈ check_163d6b0a7b41_18.verbs, e.measure v check_163d6b0a7b41_18.subject = .yes) ∧
    review check_163d6b0a7b41_18 {e with outcome := f} = ((review check_163d6b0a7b41_18 e).1, f check_163d6b0a7b41_18.subject) :=
  ⟨recorded_iff check_163d6b0a7b41_18 e, outcome_independent check_163d6b0a7b41_18 e f⟩
example : tests check_163d6b0a7b41_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第三十六条（节选）　坚持和发展新时代“枫桥经验”，构建完善有机衔接、协调联动、高效便捷的矛盾纠纷多元化解体系，全面加强矛盾纠纷化解平台、制度机制和队伍能力等建设，引导社会力量参与矛盾纠纷化解，推动矛盾纠纷源头预防、前端化解、实质解纷。
地方治理明确措施的记录
-/
def check_db966d46a0bc_36 : Rule :=
  ⟨"坚持和发展新时代“枫桥经验”，构建完善有机衔接、协调联动、高效便捷的矛盾纠纷多元化解体系，全面", ["加强"], "矛盾纠纷化解平台、制度机制和队伍能力等建设"⟩
theorem rule_db966d46a0bc_36 (e : Evidence) (f : String → Fact) :
    ((review check_db966d46a0bc_36 e).1 = .recorded ↔
      check_db966d46a0bc_36.verbs ≠ [] ∧ e.scope check_db966d46a0bc_36.context = .yes ∧
      e.sameSubject check_db966d46a0bc_36.subject = .yes ∧
      ∀ v ∈ check_db966d46a0bc_36.verbs, e.measure v check_db966d46a0bc_36.subject = .yes) ∧
    review check_db966d46a0bc_36 {e with outcome := f} = ((review check_db966d46a0bc_36 e).1, f check_db966d46a0bc_36.subject) :=
  ⟨recorded_iff check_db966d46a0bc_36 e, outcome_independent check_db966d46a0bc_36 e f⟩
example : tests check_db966d46a0bc_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第六十三条（节选）　建立和完善社会信用体系，加强政务、商务、社会诚信和司法公信建设，强化守信激励和失信惩戒，健全信用修复机制，营造重信誉、守信用、讲信义的良好社会环境。
地方治理明确措施的记录
-/
def check_db966d46a0bc_63 : Rule :=
  ⟨"建立和完善社会信用体系，", ["加强"], "政务、商务、社会诚信和司法公信建设"⟩
theorem rule_db966d46a0bc_63 (e : Evidence) (f : String → Fact) :
    ((review check_db966d46a0bc_63 e).1 = .recorded ↔
      check_db966d46a0bc_63.verbs ≠ [] ∧ e.scope check_db966d46a0bc_63.context = .yes ∧
      e.sameSubject check_db966d46a0bc_63.subject = .yes ∧
      ∀ v ∈ check_db966d46a0bc_63.verbs, e.measure v check_db966d46a0bc_63.subject = .yes) ∧
    review check_db966d46a0bc_63 {e with outcome := f} = ((review check_db966d46a0bc_63 e).1, f check_db966d46a0bc_63.subject) :=
  ⟨recorded_iff check_db966d46a0bc_63 e, outcome_independent check_db966d46a0bc_63 e f⟩
example : tests check_db966d46a0bc_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第十条（节选）　划定的蔬菜基地，由市、县级市人民政府设立标志，并由农业、规划、国土资源部门分别建立有关档案。
地方治理明确措施的记录
-/
def check_94962c93f18d_10 : Rule :=
  ⟨"划定的蔬菜基地，由市、县级市人民政府设立标志，并由农业、规划、国土资源部门分别", ["建立"], "有关档案"⟩
theorem rule_94962c93f18d_10 (e : Evidence) (f : String → Fact) :
    ((review check_94962c93f18d_10 e).1 = .recorded ↔
      check_94962c93f18d_10.verbs ≠ [] ∧ e.scope check_94962c93f18d_10.context = .yes ∧
      e.sameSubject check_94962c93f18d_10.subject = .yes ∧
      ∀ v ∈ check_94962c93f18d_10.verbs, e.measure v check_94962c93f18d_10.subject = .yes) ∧
    review check_94962c93f18d_10 {e with outcome := f} = ((review check_94962c93f18d_10 e).1, f check_94962c93f18d_10.subject) :=
  ⟨recorded_iff check_94962c93f18d_10 e, outcome_independent check_94962c93f18d_10 e f⟩
example : tests check_94962c93f18d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
