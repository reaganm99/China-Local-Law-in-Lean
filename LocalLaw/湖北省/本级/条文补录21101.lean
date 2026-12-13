import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十二条（节选）　管委会制定创新创业型人才发展规划，建立人才信息平台，健全人才培养、引进、使用、评价、激励和服务机制，建设人才特区。
地方治理明确措施的记录
-/
def check_db4bbb9103b7_32 : Rule :=
  ⟨"管委会制定创新创业型人才发展规划，", ["建立"], "人才信息平台"⟩
theorem rule_db4bbb9103b7_32 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_32 e).1 = .recorded ↔
      check_db4bbb9103b7_32.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_32.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_32.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_32.verbs, e.measure v check_db4bbb9103b7_32.subject = .yes) ∧
    review check_db4bbb9103b7_32 {e with outcome := f} = ((review check_db4bbb9103b7_32 e).1, f check_db4bbb9103b7_32.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_32 e, outcome_independent check_db4bbb9103b7_32 e f⟩
example : tests check_db4bbb9103b7_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第九条（节选）　将每年5月26日李时珍诞辰纪念日设立为湖北省中医药日，开展中医药相关宣传活动。
地方治理明确措施的记录
-/
def check_b4d0975baf0a_9 : Rule :=
  ⟨"将每年5月26日李时珍诞辰纪念日设立为湖北省中医药日，", ["开展"], "中医药相关宣传活动"⟩
theorem rule_b4d0975baf0a_9 (e : Evidence) (f : String → Fact) :
    ((review check_b4d0975baf0a_9 e).1 = .recorded ↔
      check_b4d0975baf0a_9.verbs ≠ [] ∧ e.scope check_b4d0975baf0a_9.context = .yes ∧
      e.sameSubject check_b4d0975baf0a_9.subject = .yes ∧
      ∀ v ∈ check_b4d0975baf0a_9.verbs, e.measure v check_b4d0975baf0a_9.subject = .yes) ∧
    review check_b4d0975baf0a_9 {e with outcome := f} = ((review check_b4d0975baf0a_9 e).1, f check_b4d0975baf0a_9.subject) :=
  ⟨recorded_iff check_b4d0975baf0a_9 e, outcome_independent check_b4d0975baf0a_9 e f⟩
example : tests check_b4d0975baf0a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十七条（节选）　县级以上人民代表大会常务委员会通过听取专项工作报告、审查财政预算决算情况、开展执法检查等形式，依法对同级人民政府实施义务教育的情况进行监督。
地方治理明确措施的记录
-/
def check_ff0a24b463c4_57 : Rule :=
  ⟨"县级以上人民代表大会常务委员会通过听取专项工作报告、审查财政预算决算情况、开展执法检查等形式，依法对同级人民政府", ["实施"], "义务教育的情况进行监督"⟩
theorem rule_ff0a24b463c4_57 (e : Evidence) (f : String → Fact) :
    ((review check_ff0a24b463c4_57 e).1 = .recorded ↔
      check_ff0a24b463c4_57.verbs ≠ [] ∧ e.scope check_ff0a24b463c4_57.context = .yes ∧
      e.sameSubject check_ff0a24b463c4_57.subject = .yes ∧
      ∀ v ∈ check_ff0a24b463c4_57.verbs, e.measure v check_ff0a24b463c4_57.subject = .yes) ∧
    review check_ff0a24b463c4_57 {e with outcome := f} = ((review check_ff0a24b463c4_57 e).1, f check_ff0a24b463c4_57.subject) :=
  ⟨recorded_iff check_ff0a24b463c4_57 e, outcome_independent check_ff0a24b463c4_57 e f⟩
example : tests check_ff0a24b463c4_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第九条（节选）　红十字会依法参与、推动人体器官捐献工作，开展人体器官捐献的宣传动员、意愿登记、捐献见证、缅怀纪念、人道关怀等工作，加强人体器官捐献组织网络、协调员队伍的建设和管理。
地方治理明确措施的记录
-/
def check_f66958f37e39_9 : Rule :=
  ⟨"红十字会依法参与、推动人体器官捐献工作，", ["开展"], "人体器官捐献的宣传动员、意愿登记、捐献见证、缅怀纪念、人道关怀等工作"⟩
theorem rule_f66958f37e39_9 (e : Evidence) (f : String → Fact) :
    ((review check_f66958f37e39_9 e).1 = .recorded ↔
      check_f66958f37e39_9.verbs ≠ [] ∧ e.scope check_f66958f37e39_9.context = .yes ∧
      e.sameSubject check_f66958f37e39_9.subject = .yes ∧
      ∀ v ∈ check_f66958f37e39_9.verbs, e.measure v check_f66958f37e39_9.subject = .yes) ∧
    review check_f66958f37e39_9 {e with outcome := f} = ((review check_f66958f37e39_9 e).1, f check_f66958f37e39_9.subject) :=
  ⟨recorded_iff check_f66958f37e39_9 e, outcome_independent check_f66958f37e39_9 e f⟩
example : tests check_f66958f37e39_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第二十三条（节选）　人体器官捐献协调员、医务人员依法开展人体器官捐献工作，其合法权益受法律保护。
地方治理明确措施的记录
-/
def check_f66958f37e39_23 : Rule :=
  ⟨"人体器官捐献协调员、医务人员依法", ["开展"], "人体器官捐献工作"⟩
theorem rule_f66958f37e39_23 (e : Evidence) (f : String → Fact) :
    ((review check_f66958f37e39_23 e).1 = .recorded ↔
      check_f66958f37e39_23.verbs ≠ [] ∧ e.scope check_f66958f37e39_23.context = .yes ∧
      e.sameSubject check_f66958f37e39_23.subject = .yes ∧
      ∀ v ∈ check_f66958f37e39_23.verbs, e.measure v check_f66958f37e39_23.subject = .yes) ∧
    review check_f66958f37e39_23 {e with outcome := f} = ((review check_f66958f37e39_23 e).1, f check_f66958f37e39_23.subject) :=
  ⟨recorded_iff check_f66958f37e39_23 e, outcome_independent check_f66958f37e39_23 e f⟩
example : tests check_f66958f37e39_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第十四条（节选）　市（州）中心馆主要承担本地区公共图书馆的业务指导，推进本地区数字资源库和网络服务平台建设，搭建中心馆、总分馆管理平台，为总分馆建设提供资源、技术等方面的支持等职能。
地方治理明确措施的记录
-/
def check_50741d75a530_14 : Rule :=
  ⟨"市（州）中心馆主要承担本地区公共图书馆的业务指导，", ["推进"], "本地区数字资源库和网络服务平台建设"⟩
theorem rule_50741d75a530_14 (e : Evidence) (f : String → Fact) :
    ((review check_50741d75a530_14 e).1 = .recorded ↔
      check_50741d75a530_14.verbs ≠ [] ∧ e.scope check_50741d75a530_14.context = .yes ∧
      e.sameSubject check_50741d75a530_14.subject = .yes ∧
      ∀ v ∈ check_50741d75a530_14.verbs, e.measure v check_50741d75a530_14.subject = .yes) ∧
    review check_50741d75a530_14 {e with outcome := f} = ((review check_50741d75a530_14 e).1, f check_50741d75a530_14.subject) :=
  ⟨recorded_iff check_50741d75a530_14 e, outcome_independent check_50741d75a530_14 e f⟩
example : tests check_50741d75a530_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第八条（节选）　依法成立的内部审计协会在审计机关的指导下开展业务工作，为单位提供信息、技术、培训等服务，加强行业自律。
地方治理明确措施的记录
-/
def check_2db6416b9e89_8 : Rule :=
  ⟨"依法成立的内部审计协会在审计机关的指导下开展业务工作，为单位提供信息、技术、培训等服务，", ["加强"], "行业自律"⟩
theorem rule_2db6416b9e89_8 (e : Evidence) (f : String → Fact) :
    ((review check_2db6416b9e89_8 e).1 = .recorded ↔
      check_2db6416b9e89_8.verbs ≠ [] ∧ e.scope check_2db6416b9e89_8.context = .yes ∧
      e.sameSubject check_2db6416b9e89_8.subject = .yes ∧
      ∀ v ∈ check_2db6416b9e89_8.verbs, e.measure v check_2db6416b9e89_8.subject = .yes) ∧
    review check_2db6416b9e89_8 {e with outcome := f} = ((review check_2db6416b9e89_8 e).1, f check_2db6416b9e89_8.subject) :=
  ⟨recorded_iff check_2db6416b9e89_8 e, outcome_independent check_2db6416b9e89_8 e f⟩
example : tests check_2db6416b9e89_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第二十九条（节选）　完善与农村扶贫制度相衔接的农村养老保险、医疗保险、最低生活保障和五保供养等社会保障制度，建立低保标准、五保标准自然调整机制，实现扶贫标准与低保标准协调一致。
地方治理明确措施的记录
-/
def check_26c40f5c1c83_29 : Rule :=
  ⟨"完善与农村扶贫制度相衔接的农村养老保险、医疗保险、最低生活保障和五保供养等社会保障制度，", ["建立"], "低保标准、五保标准自然调整机制"⟩
theorem rule_26c40f5c1c83_29 (e : Evidence) (f : String → Fact) :
    ((review check_26c40f5c1c83_29 e).1 = .recorded ↔
      check_26c40f5c1c83_29.verbs ≠ [] ∧ e.scope check_26c40f5c1c83_29.context = .yes ∧
      e.sameSubject check_26c40f5c1c83_29.subject = .yes ∧
      ∀ v ∈ check_26c40f5c1c83_29.verbs, e.measure v check_26c40f5c1c83_29.subject = .yes) ∧
    review check_26c40f5c1c83_29 {e with outcome := f} = ((review check_26c40f5c1c83_29 e).1, f check_26c40f5c1c83_29.subject) :=
  ⟨recorded_iff check_26c40f5c1c83_29 e, outcome_independent check_26c40f5c1c83_29 e f⟩
example : tests check_26c40f5c1c83_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二条（节选）　不设区的市、市辖区、县、自治县（以下简称县）、乡、民族乡、镇（以下简称乡）人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_1baae04b3e56_2 : Rule :=
  ⟨"不设区的市、市辖区、县、自治县（以下简称县）、乡、民族乡、镇（以下简称乡）人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_1baae04b3e56_2 (e : Evidence) (f : String → Fact) :
    ((review check_1baae04b3e56_2 e).1 = .recorded ↔
      check_1baae04b3e56_2.verbs ≠ [] ∧ e.scope check_1baae04b3e56_2.context = .yes ∧
      e.sameSubject check_1baae04b3e56_2.subject = .yes ∧
      ∀ v ∈ check_1baae04b3e56_2.verbs, e.measure v check_1baae04b3e56_2.subject = .yes) ∧
    review check_1baae04b3e56_2 {e with outcome := f} = ((review check_1baae04b3e56_2 e).1, f check_1baae04b3e56_2.subject) :=
  ⟨recorded_iff check_1baae04b3e56_2 e, outcome_independent check_1baae04b3e56_2 e f⟩
example : tests check_1baae04b3e56_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第十七条（节选）　本省在削减重点大气污染物排放总量的前提下，按照优化配置环境资源的原则，推行重点大气污染物排污权交易。
地方治理明确措施的记录
-/
def check_5be3f7717b57_17 : Rule :=
  ⟨"本省在削减重点大气污染物排放总量的前提下，按照优化配置环境资源的原则，", ["推行"], "重点大气污染物排污权交易"⟩
theorem rule_5be3f7717b57_17 (e : Evidence) (f : String → Fact) :
    ((review check_5be3f7717b57_17 e).1 = .recorded ↔
      check_5be3f7717b57_17.verbs ≠ [] ∧ e.scope check_5be3f7717b57_17.context = .yes ∧
      e.sameSubject check_5be3f7717b57_17.subject = .yes ∧
      ∀ v ∈ check_5be3f7717b57_17.verbs, e.measure v check_5be3f7717b57_17.subject = .yes) ∧
    review check_5be3f7717b57_17 {e with outcome := f} = ((review check_5be3f7717b57_17 e).1, f check_5be3f7717b57_17.subject) :=
  ⟨recorded_iff check_5be3f7717b57_17 e, outcome_independent check_5be3f7717b57_17 e f⟩
example : tests check_5be3f7717b57_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第五条（节选）　天然林保护实行行政首长负责制和目标责任考核制，将天然林保护情况纳入领导干部自然资源资产离任审计的内容，实行生态环境损害责任终身追责制。
地方治理明确措施的记录
-/
def check_a4ed74d30762_5 : Rule :=
  ⟨"天然林保护实行行政首长负责制和目标责任考核制，将天然林保护情况纳入领导干部自然资源资产离任审计的内容，", ["实行"], "生态环境损害责任终身追责制"⟩
theorem rule_a4ed74d30762_5 (e : Evidence) (f : String → Fact) :
    ((review check_a4ed74d30762_5 e).1 = .recorded ↔
      check_a4ed74d30762_5.verbs ≠ [] ∧ e.scope check_a4ed74d30762_5.context = .yes ∧
      e.sameSubject check_a4ed74d30762_5.subject = .yes ∧
      ∀ v ∈ check_a4ed74d30762_5.verbs, e.measure v check_a4ed74d30762_5.subject = .yes) ∧
    review check_a4ed74d30762_5 {e with outcome := f} = ((review check_a4ed74d30762_5 e).1, f check_a4ed74d30762_5.subject) :=
  ⟨recorded_iff check_a4ed74d30762_5 e, outcome_independent check_a4ed74d30762_5 e f⟩
example : tests check_a4ed74d30762_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第四十九条（节选）　依法保护中小企业及其出资人的财产权、经营自主权等合法权益，保障中小企业依法平等使用生产要素和公平参与市场竞争。
地方治理明确措施的记录
-/
def check_d76a19df33c5_49 : Rule :=
  ⟨"依法", ["保护"], "中小企业及其出资人的财产权、经营自主权等合法权益"⟩
theorem rule_d76a19df33c5_49 (e : Evidence) (f : String → Fact) :
    ((review check_d76a19df33c5_49 e).1 = .recorded ↔
      check_d76a19df33c5_49.verbs ≠ [] ∧ e.scope check_d76a19df33c5_49.context = .yes ∧
      e.sameSubject check_d76a19df33c5_49.subject = .yes ∧
      ∀ v ∈ check_d76a19df33c5_49.verbs, e.measure v check_d76a19df33c5_49.subject = .yes) ∧
    review check_d76a19df33c5_49 {e with outcome := f} = ((review check_d76a19df33c5_49 e).1, f check_d76a19df33c5_49.subject) :=
  ⟨recorded_iff check_d76a19df33c5_49 e, outcome_independent check_d76a19df33c5_49 e f⟩
example : tests check_d76a19df33c5_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第十条（节选）　居民委员会的选举工作，在不设区的市、市辖区、县人民政府和乡、镇人民政府或者街道办事处的指导下，成立选举工作小组主持进行，依法保障居民行使选举权和被选举权。
地方治理明确措施的记录
-/
def check_8fce6ce59e44_10 : Rule :=
  ⟨"居民委员会的选举工作，在不设区的市、市辖区、县人民政府和乡、镇人民政府或者街道办事处的指导下，成立选举工作小组主持进行，依法", ["保障"], "居民行使选举权和被选举权"⟩
theorem rule_8fce6ce59e44_10 (e : Evidence) (f : String → Fact) :
    ((review check_8fce6ce59e44_10 e).1 = .recorded ↔
      check_8fce6ce59e44_10.verbs ≠ [] ∧ e.scope check_8fce6ce59e44_10.context = .yes ∧
      e.sameSubject check_8fce6ce59e44_10.subject = .yes ∧
      ∀ v ∈ check_8fce6ce59e44_10.verbs, e.measure v check_8fce6ce59e44_10.subject = .yes) ∧
    review check_8fce6ce59e44_10 {e with outcome := f} = ((review check_8fce6ce59e44_10 e).1, f check_8fce6ce59e44_10.subject) :=
  ⟨recorded_iff check_8fce6ce59e44_10 e, outcome_independent check_8fce6ce59e44_10 e f⟩
example : tests check_8fce6ce59e44_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三条（节选）　工会代表职工的利益，依法维护职工的合法权益，依照法律法规和工会章程独立自主地开展工作。
地方治理明确措施的记录
-/
def check_6d2ca807370c_3 : Rule :=
  ⟨"工会代表职工的利益，依法", ["维护"], "职工的合法权益"⟩
theorem rule_6d2ca807370c_3 (e : Evidence) (f : String → Fact) :
    ((review check_6d2ca807370c_3 e).1 = .recorded ↔
      check_6d2ca807370c_3.verbs ≠ [] ∧ e.scope check_6d2ca807370c_3.context = .yes ∧
      e.sameSubject check_6d2ca807370c_3.subject = .yes ∧
      ∀ v ∈ check_6d2ca807370c_3.verbs, e.measure v check_6d2ca807370c_3.subject = .yes) ∧
    review check_6d2ca807370c_3 {e with outcome := f} = ((review check_6d2ca807370c_3 e).1, f check_6d2ca807370c_3.subject) :=
  ⟨recorded_iff check_6d2ca807370c_3 e, outcome_independent check_6d2ca807370c_3 e f⟩
example : tests check_6d2ca807370c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第三条（节选）　全社会都要尊重教师，维护教师的合法权益。
地方治理明确措施的记录
-/
def check_db3efb96d407_3 : Rule :=
  ⟨"全社会都要尊重教师，", ["维护"], "教师的合法权益"⟩
theorem rule_db3efb96d407_3 (e : Evidence) (f : String → Fact) :
    ((review check_db3efb96d407_3 e).1 = .recorded ↔
      check_db3efb96d407_3.verbs ≠ [] ∧ e.scope check_db3efb96d407_3.context = .yes ∧
      e.sameSubject check_db3efb96d407_3.subject = .yes ∧
      ∀ v ∈ check_db3efb96d407_3.verbs, e.measure v check_db3efb96d407_3.subject = .yes) ∧
    review check_db3efb96d407_3 {e with outcome := f} = ((review check_db3efb96d407_3 e).1, f check_db3efb96d407_3.subject) :=
  ⟨recorded_iff check_db3efb96d407_3 e, outcome_independent check_db3efb96d407_3 e f⟩
example : tests check_db3efb96d407_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二十八条（节选）　上级国家机关支持、帮助民族自治地方发展医药卫生事业和农村合作医疗，逐步建立适合民族自治地方特点的医疗保障体系，加强医药卫生专业人员的教育和培训，重视发展民族传统医药和开展群众性卫生活动，切实解决缺医少药的问题，加强妇幼保健和地方病的防治工作，提高各民族人民的健康水平。
地方治理明确措施的记录
-/
def check_b8a9cbb76102_28 : Rule :=
  ⟨"上级国家机关支持、帮助民族自治地方发展医药卫生事业和农村合作医疗，逐步", ["建立"], "适合民族自治地方特点的医疗保障体系"⟩
theorem rule_b8a9cbb76102_28 (e : Evidence) (f : String → Fact) :
    ((review check_b8a9cbb76102_28 e).1 = .recorded ↔
      check_b8a9cbb76102_28.verbs ≠ [] ∧ e.scope check_b8a9cbb76102_28.context = .yes ∧
      e.sameSubject check_b8a9cbb76102_28.subject = .yes ∧
      ∀ v ∈ check_b8a9cbb76102_28.verbs, e.measure v check_b8a9cbb76102_28.subject = .yes) ∧
    review check_b8a9cbb76102_28 {e with outcome := f} = ((review check_b8a9cbb76102_28 e).1, f check_b8a9cbb76102_28.subject) :=
  ⟨recorded_iff check_b8a9cbb76102_28 e, outcome_independent check_b8a9cbb76102_28 e f⟩
example : tests check_b8a9cbb76102_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第三条（节选）　贯彻节约资源的基本国策，坚持节约与发展相互促进，坚持节约与开发并举、节能优先，建设资源节约型、环境友好型社会。
方针原则的适用记录
-/
def check_60eb3371f326_3 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["贯彻"], "节约资源的基本国策"⟩
theorem rule_60eb3371f326_3 (e : Evidence) (f : String → Fact) :
    ((review check_60eb3371f326_3 e).1 = .recorded ↔
      check_60eb3371f326_3.verbs ≠ [] ∧ e.scope check_60eb3371f326_3.context = .yes ∧
      e.sameSubject check_60eb3371f326_3.subject = .yes ∧
      ∀ v ∈ check_60eb3371f326_3.verbs, e.measure v check_60eb3371f326_3.subject = .yes) ∧
    review check_60eb3371f326_3 {e with outcome := f} = ((review check_60eb3371f326_3 e).1, f check_60eb3371f326_3.subject) :=
  ⟨recorded_iff check_60eb3371f326_3 e, outcome_independent check_60eb3371f326_3 e f⟩
example : tests check_60eb3371f326_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第三十三条（节选）　鼓励金融机构向既有建筑节能改造提供信贷支持，县级以上人民政府可根据情况予以扶持。
鼓励和支持措施的记录
-/
def check_eb0208c26ead_33 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["鼓励"], "金融机构向既有建筑节能改造提供信贷支持"⟩
theorem rule_eb0208c26ead_33 (e : Evidence) (f : String → Fact) :
    ((review check_eb0208c26ead_33 e).1 = .recorded ↔
      check_eb0208c26ead_33.verbs ≠ [] ∧ e.scope check_eb0208c26ead_33.context = .yes ∧
      e.sameSubject check_eb0208c26ead_33.subject = .yes ∧
      ∀ v ∈ check_eb0208c26ead_33.verbs, e.measure v check_eb0208c26ead_33.subject = .yes) ∧
    review check_eb0208c26ead_33 {e with outcome := f} = ((review check_eb0208c26ead_33 e).1, f check_eb0208c26ead_33.subject) :=
  ⟨recorded_iff check_eb0208c26ead_33 e, outcome_independent check_eb0208c26ead_33 e f⟩
example : tests check_eb0208c26ead_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第五条（节选）　法制宣传教育的基本任务是普及宪法和法律、法规的基本知识，增强公民的法律意识，推进依法行政、依法管理和公正司法，提高全社会的法治化管理水平。
地方治理明确措施的记录
-/
def check_aee6523730c0_5 : Rule :=
  ⟨"法制宣传教育的基本任务是普及宪法和法律、法规的基本知识，增强公民的法律意识，", ["推进"], "依法行政、依法管理和公正司法"⟩
theorem rule_aee6523730c0_5 (e : Evidence) (f : String → Fact) :
    ((review check_aee6523730c0_5 e).1 = .recorded ↔
      check_aee6523730c0_5.verbs ≠ [] ∧ e.scope check_aee6523730c0_5.context = .yes ∧
      e.sameSubject check_aee6523730c0_5.subject = .yes ∧
      ∀ v ∈ check_aee6523730c0_5.verbs, e.measure v check_aee6523730c0_5.subject = .yes) ∧
    review check_aee6523730c0_5 {e with outcome := f} = ((review check_aee6523730c0_5 e).1, f check_aee6523730c0_5.subject) :=
  ⟨recorded_iff check_aee6523730c0_5 e, outcome_independent check_aee6523730c0_5 e f⟩
example : tests check_aee6523730c0_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第三十六条（节选）　人民检察院依法开展对知识产权刑事、民事、行政诉讼的法律监督，探索知识产权公益诉讼，依法支持受损害的组织或者个人提起诉讼。
地方治理明确措施的记录
-/
def check_770b46c47394_36 : Rule :=
  ⟨"人民检察院依法", ["开展"], "对知识产权刑事、民事、行政诉讼的法律监督"⟩
theorem rule_770b46c47394_36 (e : Evidence) (f : String → Fact) :
    ((review check_770b46c47394_36 e).1 = .recorded ↔
      check_770b46c47394_36.verbs ≠ [] ∧ e.scope check_770b46c47394_36.context = .yes ∧
      e.sameSubject check_770b46c47394_36.subject = .yes ∧
      ∀ v ∈ check_770b46c47394_36.verbs, e.measure v check_770b46c47394_36.subject = .yes) ∧
    review check_770b46c47394_36 {e with outcome := f} = ((review check_770b46c47394_36 e).1, f check_770b46c47394_36.subject) :=
  ⟨recorded_iff check_770b46c47394_36 e, outcome_independent check_770b46c47394_36 e f⟩
example : tests check_770b46c47394_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十三条（节选）　科协指导、帮助和扶持企业事业单位、乡（镇）、街道（社区）基层科普组织等开展活动，推动建立和完善基层科技普及推广服务体系，提高基层组织的科普能力和水平。
地方治理明确措施的记录
-/
def check_bdaaecb9f166_13 : Rule :=
  ⟨"科协指导、帮助和扶持企业事业单位、乡（镇）、街道（社区）基层科普组织等开展活动，", ["推动"], "建立和完善基层科技普及推广服务体系"⟩
theorem rule_bdaaecb9f166_13 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_13 e).1 = .recorded ↔
      check_bdaaecb9f166_13.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_13.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_13.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_13.verbs, e.measure v check_bdaaecb9f166_13.subject = .yes) ∧
    review check_bdaaecb9f166_13 {e with outcome := f} = ((review check_bdaaecb9f166_13 e).1, f check_bdaaecb9f166_13.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_13 e, outcome_independent check_bdaaecb9f166_13 e f⟩
example : tests check_bdaaecb9f166_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十五条（节选）　科协加强与企业的科技协作，组织科技工作者和企业科协组织积极开展技术创新、技术交流、技术服务和培训等活动，促进科技成果转化，提高企业自主创新能力，促进企业技术进步。
地方治理明确措施的记录
-/
def check_bdaaecb9f166_15 : Rule :=
  ⟨"科协加强与企业的科技协作，组织科技工作者和企业科协组织积极", ["开展"], "技术创新、技术交流、技术服务和培训等活动"⟩
theorem rule_bdaaecb9f166_15 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_15 e).1 = .recorded ↔
      check_bdaaecb9f166_15.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_15.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_15.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_15.verbs, e.measure v check_bdaaecb9f166_15.subject = .yes) ∧
    review check_bdaaecb9f166_15 {e with outcome := f} = ((review check_bdaaecb9f166_15 e).1, f check_bdaaecb9f166_15.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_15 e, outcome_independent check_bdaaecb9f166_15 e f⟩
example : tests check_bdaaecb9f166_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十八条（节选）　科协积极开展科研能力和成果的科学评价，举荐创新人才，推动建立完善科学合理的科技评价体系，营造科技人才成长的良好环境。
地方治理明确措施的记录
-/
def check_bdaaecb9f166_18 : Rule :=
  ⟨"科协积极", ["开展"], "科研能力和成果的科学评价"⟩
theorem rule_bdaaecb9f166_18 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_18 e).1 = .recorded ↔
      check_bdaaecb9f166_18.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_18.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_18.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_18.verbs, e.measure v check_bdaaecb9f166_18.subject = .yes) ∧
    review check_bdaaecb9f166_18 {e with outcome := f} = ((review check_bdaaecb9f166_18 e).1, f check_bdaaecb9f166_18.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_18 e, outcome_independent check_bdaaecb9f166_18 e f⟩
example : tests check_bdaaecb9f166_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十九条（节选）　科协面向科技工作者开展继续教育和培训工作，指导所属学会逐步建立继续教育学分制度；
地方治理明确措施的记录
-/
def check_bdaaecb9f166_19 : Rule :=
  ⟨"科协面向科技工作者开展继续教育和培训工作，", ["指导"], "所属学会逐步建立继续教育学分制度"⟩
theorem rule_bdaaecb9f166_19 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_19 e).1 = .recorded ↔
      check_bdaaecb9f166_19.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_19.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_19.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_19.verbs, e.measure v check_bdaaecb9f166_19.subject = .yes) ∧
    review check_bdaaecb9f166_19 {e with outcome := f} = ((review check_bdaaecb9f166_19 e).1, f check_bdaaecb9f166_19.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_19 e, outcome_independent check_bdaaecb9f166_19 e f⟩
example : tests check_bdaaecb9f166_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二十条（节选）　科协建立和完善与科技工作者的联系、服务机制，团结和组织科技工作者贯彻科学技术法律、法规和方针政策，为科技工作者开展科技创新、传播、成果转化及应用提供支持和帮助，及时反映科技工作者的意见和要求，依法维护其合法权益。
地方治理明确措施的记录
-/
def check_bdaaecb9f166_20 : Rule :=
  ⟨"科协建立和完善与科技工作者的联系、服务机制，团结和组织科技工作者贯彻科学技术法律、法规和方针政策，为科技工作者开展科技创新、传播、成果转化及应用提供支持和帮助，及时反映科技工作者的意见和要求，依法", ["维护"], "其合法权益"⟩
theorem rule_bdaaecb9f166_20 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_20 e).1 = .recorded ↔
      check_bdaaecb9f166_20.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_20.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_20.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_20.verbs, e.measure v check_bdaaecb9f166_20.subject = .yes) ∧
    review check_bdaaecb9f166_20 {e with outcome := f} = ((review check_bdaaecb9f166_20 e).1, f check_bdaaecb9f166_20.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_20 e, outcome_independent check_bdaaecb9f166_20 e f⟩
example : tests check_bdaaecb9f166_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二十二条（节选）　科协引导科技工作者加强科学道德和学风建设，规范学术行为，倡导敢于创新、勇于竞争、诚信合作、宽容失败的精神，营造自由平等、求真务实的学术氛围，反对、抵制和谴责伪科学、反科学以及学术不端行为。
鼓励和支持措施的记录
-/
def check_bdaaecb9f166_22 : Rule :=
  ⟨"科协引导科技工作者加强科学道德和学风建设，规范学术行为，", ["倡导"], "敢于创新、勇于竞争、诚信合作、宽容失败的精神"⟩
theorem rule_bdaaecb9f166_22 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_22 e).1 = .recorded ↔
      check_bdaaecb9f166_22.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_22.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_22.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_22.verbs, e.measure v check_bdaaecb9f166_22.subject = .yes) ∧
    review check_bdaaecb9f166_22 {e with outcome := f} = ((review check_bdaaecb9f166_22 e).1, f check_bdaaecb9f166_22.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_22 e, outcome_independent check_bdaaecb9f166_22 e f⟩
example : tests check_bdaaecb9f166_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
