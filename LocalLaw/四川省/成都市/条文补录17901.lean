import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十八条（节选）　管委会会同市水行政、生态环境、农业农村等部门加强对生物治水等新技术或者新模式推广应用的指导和管理。
制度和政策行动的记录与成效分核
-/
def check_fd93cda3a578_18 : Rule :=
  ⟨"管委会会同市水行政、生态环境、农业农村等部门", ["加强"], "对生物治水等新技术或者新模式推广应用的指导和管理"⟩
theorem rule_fd93cda3a578_18 (e : Evidence) (f : String → Fact) :
    ((review check_fd93cda3a578_18 e).1 = .recorded ↔
      check_fd93cda3a578_18.verbs ≠ [] ∧ e.scope check_fd93cda3a578_18.context = .yes ∧
      e.sameSubject check_fd93cda3a578_18.subject = .yes ∧
      ∀ v ∈ check_fd93cda3a578_18.verbs, e.measure v check_fd93cda3a578_18.subject = .yes) ∧
    review check_fd93cda3a578_18 {e with outcome := f} = ((review check_fd93cda3a578_18 e).1, f check_fd93cda3a578_18.subject) :=
  ⟨recorded_iff check_fd93cda3a578_18 e, outcome_independent check_fd93cda3a578_18 e f⟩
example : tests check_fd93cda3a578_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第二十八条（节选）　外围控制区内鼓励发展生态循环农业，建立区域农业循环利用机制，鼓励施用生物有机肥料、生物农药等绿色生产物资，做好农膜等农业生产废弃物回收，实施种养业废弃物资源化利用，开展秸秆肥料化和能源化利用等，推进农业绿色发展。
制度和政策行动的记录与成效分核
-/
def check_fd93cda3a578_28 : Rule :=
  ⟨"外围控制区内", ["鼓励"], "发展生态循环农业，建立区域农业循环利用机制，鼓励施用生物有机肥料、生物农药等绿色生产物资，做好农膜等农业生产废弃物回收，实施种养业废弃物资源化利用，开展秸秆肥料化和能源化利用等，推进农业绿色发展"⟩
theorem rule_fd93cda3a578_28 (e : Evidence) (f : String → Fact) :
    ((review check_fd93cda3a578_28 e).1 = .recorded ↔
      check_fd93cda3a578_28.verbs ≠ [] ∧ e.scope check_fd93cda3a578_28.context = .yes ∧
      e.sameSubject check_fd93cda3a578_28.subject = .yes ∧
      ∀ v ∈ check_fd93cda3a578_28.verbs, e.measure v check_fd93cda3a578_28.subject = .yes) ∧
    review check_fd93cda3a578_28 {e with outcome := f} = ((review check_fd93cda3a578_28 e).1, f check_fd93cda3a578_28.subject) :=
  ⟨recorded_iff check_fd93cda3a578_28 e, outcome_independent check_fd93cda3a578_28 e f⟩
example : tests check_fd93cda3a578_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第七条（节选）　本市依托智慧蓉城建设，推动优化营商环境工作数字化、智慧化转型，利用人工智能、大数据、区块链、移动互联网等现代信息技术手段，促进生产要素自由流动、政务服务流程优化、监管执法模式创新、共享协作效率提高。
制度和政策行动的记录与成效分核
-/
def check_aafa900937ca_7 : Rule :=
  ⟨"本市依托智慧蓉城建设，", ["推动"], "优化营商环境工作数字化、智慧化转型，利用人工智能、大数据、区块链、移动互联网等现代信息技术手段，促进生产要素自由流动、政务服务流程优化、监管执法模式创新、共享协作效率提高"⟩
theorem rule_aafa900937ca_7 (e : Evidence) (f : String → Fact) :
    ((review check_aafa900937ca_7 e).1 = .recorded ↔
      check_aafa900937ca_7.verbs ≠ [] ∧ e.scope check_aafa900937ca_7.context = .yes ∧
      e.sameSubject check_aafa900937ca_7.subject = .yes ∧
      ∀ v ∈ check_aafa900937ca_7.verbs, e.measure v check_aafa900937ca_7.subject = .yes) ∧
    review check_aafa900937ca_7 {e with outcome := f} = ((review check_aafa900937ca_7 e).1, f check_aafa900937ca_7.subject) :=
  ⟨recorded_iff check_aafa900937ca_7 e, outcome_independent check_aafa900937ca_7 e f⟩
example : tests check_aafa900937ca_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三条（节选）　本市体育工作坚持中国共产党的领导，坚持以人民为中心，以全民健身为基础，普及与提高相结合，优先发展青少年和学校体育，提升竞技体育水平，促进体育事业和体育产业全面发展，推动落实体育强国和健康中国建设总体要求。
制度和政策行动的记录与成效分核
-/
def check_96e70077625b_3 : Rule :=
  ⟨"本市体育工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，以全民健身为基础，普及与提高相结合，优先发展青少年和学校体育，提升竞技体育水平，促进体育事业和体育产业全面发展，推动落实体育强国和健康中国建设总体要求"⟩
theorem rule_96e70077625b_3 (e : Evidence) (f : String → Fact) :
    ((review check_96e70077625b_3 e).1 = .recorded ↔
      check_96e70077625b_3.verbs ≠ [] ∧ e.scope check_96e70077625b_3.context = .yes ∧
      e.sameSubject check_96e70077625b_3.subject = .yes ∧
      ∀ v ∈ check_96e70077625b_3.verbs, e.measure v check_96e70077625b_3.subject = .yes) ∧
    review check_96e70077625b_3 {e with outcome := f} = ((review check_96e70077625b_3 e).1, f check_96e70077625b_3.subject) :=
  ⟨recorded_iff check_96e70077625b_3 e, outcome_independent check_96e70077625b_3 e f⟩
example : tests check_96e70077625b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第十三条（节选）　公共场所的治安管理实行治安责任制。
制度和政策行动的记录与成效分核
-/
def check_bad9d2312979_13 : Rule :=
  ⟨"公共场所的治安管理", ["实行"], "治安责任制"⟩
theorem rule_bad9d2312979_13 (e : Evidence) (f : String → Fact) :
    ((review check_bad9d2312979_13 e).1 = .recorded ↔
      check_bad9d2312979_13.verbs ≠ [] ∧ e.scope check_bad9d2312979_13.context = .yes ∧
      e.sameSubject check_bad9d2312979_13.subject = .yes ∧
      ∀ v ∈ check_bad9d2312979_13.verbs, e.measure v check_bad9d2312979_13.subject = .yes) ∧
    review check_bad9d2312979_13 {e with outcome := f} = ((review check_bad9d2312979_13 e).1, f check_bad9d2312979_13.subject) :=
  ⟨recorded_iff check_bad9d2312979_13 e, outcome_independent check_bad9d2312979_13 e f⟩
example : tests check_bad9d2312979_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第四条（节选）　本市积极应对人口老龄化，健全居家社区机构相协调、医养康养相结合的养老服务体系，完善基本养老服务，发展公益性养老服务，促进市场化养老服务，满足老年人多层次、多样化的养老服务需求。
制度和政策行动的记录与成效分核
-/
def check_f429f881d0e9_4 : Rule :=
  ⟨"本市积极应对人口老龄化，", ["健全"], "居家社区机构相协调、医养康养相结合的养老服务体系，完善基本养老服务，发展公益性养老服务，促进市场化养老服务，满足老年人多层次、多样化的养老服务需求"⟩
theorem rule_f429f881d0e9_4 (e : Evidence) (f : String → Fact) :
    ((review check_f429f881d0e9_4 e).1 = .recorded ↔
      check_f429f881d0e9_4.verbs ≠ [] ∧ e.scope check_f429f881d0e9_4.context = .yes ∧
      e.sameSubject check_f429f881d0e9_4.subject = .yes ∧
      ∀ v ∈ check_f429f881d0e9_4.verbs, e.measure v check_f429f881d0e9_4.subject = .yes) ∧
    review check_f429f881d0e9_4 {e with outcome := f} = ((review check_f429f881d0e9_4 e).1, f check_f429f881d0e9_4.subject) :=
  ⟨recorded_iff check_f429f881d0e9_4 e, outcome_independent check_f429f881d0e9_4 e f⟩
example : tests check_f429f881d0e9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十二条（节选）　古树实行分级保护。
制度和政策行动的记录与成效分核
-/
def check_986f4c53a5f9_12 : Rule :=
  ⟨"古树", ["实行"], "分级保护"⟩
theorem rule_986f4c53a5f9_12 (e : Evidence) (f : String → Fact) :
    ((review check_986f4c53a5f9_12 e).1 = .recorded ↔
      check_986f4c53a5f9_12.verbs ≠ [] ∧ e.scope check_986f4c53a5f9_12.context = .yes ∧
      e.sameSubject check_986f4c53a5f9_12.subject = .yes ∧
      ∀ v ∈ check_986f4c53a5f9_12.verbs, e.measure v check_986f4c53a5f9_12.subject = .yes) ∧
    review check_986f4c53a5f9_12 {e with outcome := f} = ((review check_986f4c53a5f9_12 e).1, f check_986f4c53a5f9_12.subject) :=
  ⟨recorded_iff check_986f4c53a5f9_12 e, outcome_independent check_986f4c53a5f9_12 e f⟩
example : tests check_986f4c53a5f9_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第二十二条（节选）　保护成都山水林田湖草的整体自然格局，加强对山体、水体、植被绿化等景观风貌的规划管控，构建绿满蓉城、花重锦官、水润天府的自然生态景观风貌。
制度和政策行动的记录与成效分核
-/
def check_9bd4cf5abcf3_22 : Rule :=
  ⟨"保护成都山水林田湖草的整体自然格局，", ["加强"], "对山体、水体、植被绿化等景观风貌的规划管控，构建绿满蓉城、花重锦官、水润天府的自然生态景观风貌"⟩
theorem rule_9bd4cf5abcf3_22 (e : Evidence) (f : String → Fact) :
    ((review check_9bd4cf5abcf3_22 e).1 = .recorded ↔
      check_9bd4cf5abcf3_22.verbs ≠ [] ∧ e.scope check_9bd4cf5abcf3_22.context = .yes ∧
      e.sameSubject check_9bd4cf5abcf3_22.subject = .yes ∧
      ∀ v ∈ check_9bd4cf5abcf3_22.verbs, e.measure v check_9bd4cf5abcf3_22.subject = .yes) ∧
    review check_9bd4cf5abcf3_22 {e with outcome := f} = ((review check_9bd4cf5abcf3_22 e).1, f check_9bd4cf5abcf3_22.subject) :=
  ⟨recorded_iff check_9bd4cf5abcf3_22 e, outcome_independent check_9bd4cf5abcf3_22 e f⟩
example : tests check_9bd4cf5abcf3_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十三条（节选）　在符合保护规划的前提下，鼓励对成都历史城区进行合理改造以及功能更新，将传统风貌建筑、工业遗产等对社会公众开放，鼓励开展与保护要求相适应的文化创意、地方文化研究、旅游休闲产业等保护性生产经营活动。
制度和政策行动的记录与成效分核
-/
def check_9bd4cf5abcf3_53 : Rule :=
  ⟨"在符合保护规划的前提下，", ["鼓励"], "对成都历史城区进行合理改造以及功能更新，将传统风貌建筑、工业遗产等对社会公众开放，鼓励开展与保护要求相适应的文化创意、地方文化研究、旅游休闲产业等保护性生产经营活动"⟩
theorem rule_9bd4cf5abcf3_53 (e : Evidence) (f : String → Fact) :
    ((review check_9bd4cf5abcf3_53 e).1 = .recorded ↔
      check_9bd4cf5abcf3_53.verbs ≠ [] ∧ e.scope check_9bd4cf5abcf3_53.context = .yes ∧
      e.sameSubject check_9bd4cf5abcf3_53.subject = .yes ∧
      ∀ v ∈ check_9bd4cf5abcf3_53.verbs, e.measure v check_9bd4cf5abcf3_53.subject = .yes) ∧
    review check_9bd4cf5abcf3_53 {e with outcome := f} = ((review check_9bd4cf5abcf3_53 e).1, f check_9bd4cf5abcf3_53.subject) :=
  ⟨recorded_iff check_9bd4cf5abcf3_53 e, outcome_independent check_9bd4cf5abcf3_53 e f⟩
example : tests check_9bd4cf5abcf3_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第三十五条（节选）　本市城市管理综合行政执法实行网格化，通过划定网格区域明确管理对象、管理标准及责任人，准确掌握城市管理情况，及时发现和查处相关违法行为。
制度和政策行动的记录与成效分核
-/
def check_0828bd8d83dc_35 : Rule :=
  ⟨"本市城市管理综合行政执法", ["实行"], "网格化，通过划定网格区域明确管理对象、管理标准及责任人，准确掌握城市管理情况，及时发现和查处相关违法行为"⟩
theorem rule_0828bd8d83dc_35 (e : Evidence) (f : String → Fact) :
    ((review check_0828bd8d83dc_35 e).1 = .recorded ↔
      check_0828bd8d83dc_35.verbs ≠ [] ∧ e.scope check_0828bd8d83dc_35.context = .yes ∧
      e.sameSubject check_0828bd8d83dc_35.subject = .yes ∧
      ∀ v ∈ check_0828bd8d83dc_35.verbs, e.measure v check_0828bd8d83dc_35.subject = .yes) ∧
    review check_0828bd8d83dc_35 {e with outcome := f} = ((review check_0828bd8d83dc_35 e).1, f check_0828bd8d83dc_35.subject) :=
  ⟨recorded_iff check_0828bd8d83dc_35 e, outcome_independent check_0828bd8d83dc_35 e f⟩
example : tests check_0828bd8d83dc_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第三条（节选）　本市城镇排水与污水处理遵循统筹规划、源头减排、综合利用、配套建设、建管并重、保障安全的原则。
制度和政策行动的记录与成效分核
-/
def check_c61c57343173_3 : Rule :=
  ⟨"本市城镇排水与污水处理", ["遵循"], "统筹规划、源头减排、综合利用、配套建设、建管并重、保障安全的原则"⟩
theorem rule_c61c57343173_3 (e : Evidence) (f : String → Fact) :
    ((review check_c61c57343173_3 e).1 = .recorded ↔
      check_c61c57343173_3.verbs ≠ [] ∧ e.scope check_c61c57343173_3.context = .yes ∧
      e.sameSubject check_c61c57343173_3.subject = .yes ∧
      ∀ v ∈ check_c61c57343173_3.verbs, e.measure v check_c61c57343173_3.subject = .yes) ∧
    review check_c61c57343173_3 {e with outcome := f} = ((review check_c61c57343173_3 e).1, f check_c61c57343173_3.subject) :=
  ⟨recorded_iff check_c61c57343173_3 e, outcome_independent check_c61c57343173_3 e f⟩
example : tests check_c61c57343173_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第三十四条（节选）　房屋安全鉴定费用实行政府指导价。
制度和政策行动的记录与成效分核
-/
def check_fdf4e9e1e583_34 : Rule :=
  ⟨"房屋安全鉴定费用", ["实行"], "政府指导价"⟩
theorem rule_fdf4e9e1e583_34 (e : Evidence) (f : String → Fact) :
    ((review check_fdf4e9e1e583_34 e).1 = .recorded ↔
      check_fdf4e9e1e583_34.verbs ≠ [] ∧ e.scope check_fdf4e9e1e583_34.context = .yes ∧
      e.sameSubject check_fdf4e9e1e583_34.subject = .yes ∧
      ∀ v ∈ check_fdf4e9e1e583_34.verbs, e.measure v check_fdf4e9e1e583_34.subject = .yes) ∧
    review check_fdf4e9e1e583_34 {e with outcome := f} = ((review check_fdf4e9e1e583_34 e).1, f check_fdf4e9e1e583_34.subject) :=
  ⟨recorded_iff check_fdf4e9e1e583_34 e, outcome_independent check_fdf4e9e1e583_34 e f⟩
example : tests check_fdf4e9e1e583_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第二十七条（节选）　探索建立数据要素统计核算制度，推动将数据要素纳入国民经济核算体系。
制度和政策行动的记录与成效分核
-/
def check_d102e837a934_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "建立数据要素统计核算制度，推动将数据要素纳入国民经济核算体系"⟩
theorem rule_d102e837a934_27 (e : Evidence) (f : String → Fact) :
    ((review check_d102e837a934_27 e).1 = .recorded ↔
      check_d102e837a934_27.verbs ≠ [] ∧ e.scope check_d102e837a934_27.context = .yes ∧
      e.sameSubject check_d102e837a934_27.subject = .yes ∧
      ∀ v ∈ check_d102e837a934_27.verbs, e.measure v check_d102e837a934_27.subject = .yes) ∧
    review check_d102e837a934_27 {e with outcome := f} = ((review check_d102e837a934_27 e).1, f check_d102e837a934_27.subject) :=
  ⟨recorded_iff check_d102e837a934_27 e, outcome_independent check_d102e837a934_27 e f⟩
example : tests check_d102e837a934_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第十三条（节选）　市、县（市、区）、镇（街道）城市运行管理机构依托三级城市运行管理平台，连通各级业务系统，推动实现城市运行态势全面感知、事件趋势智能研判、区域资源统筹调度、处置行动人机协同和平急高效运转，构建实体化运作和线上化平台一体的城市运行管理体系。
制度和政策行动的记录与成效分核
-/
def check_ebf144c54044_13 : Rule :=
  ⟨"市、县（市、区）、镇（街道）城市运行管理机构依托三级城市运行管理平台，连通各级业务系统，", ["推动"], "实现城市运行态势全面感知、事件趋势智能研判、区域资源统筹调度、处置行动人机协同和平急高效运转，构建实体化运作和线上化平台一体的城市运行管理体系"⟩
theorem rule_ebf144c54044_13 (e : Evidence) (f : String → Fact) :
    ((review check_ebf144c54044_13 e).1 = .recorded ↔
      check_ebf144c54044_13.verbs ≠ [] ∧ e.scope check_ebf144c54044_13.context = .yes ∧
      e.sameSubject check_ebf144c54044_13.subject = .yes ∧
      ∀ v ∈ check_ebf144c54044_13.verbs, e.measure v check_ebf144c54044_13.subject = .yes) ∧
    review check_ebf144c54044_13 {e with outcome := f} = ((review check_ebf144c54044_13 e).1, f check_ebf144c54044_13.subject) :=
  ⟨recorded_iff check_ebf144c54044_13 e, outcome_independent check_ebf144c54044_13 e f⟩
example : tests check_ebf144c54044_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第四条（节选）　本市生活垃圾管理工作遵循政府推动、全民参与、城乡统筹、科学管理的原则，按照市场化运作、产业化发展的思路，通过实行分类投放、分类收集运输、分类利用、分类处理，逐步提高生活垃圾减量化、资源化、无害化水平。
制度和政策行动的记录与成效分核
-/
def check_2a90d6335968_4 : Rule :=
  ⟨"本市生活垃圾管理工作", ["遵循"], "政府推动、全民参与、城乡统筹、科学管理的原则，按照市场化运作、产业化发展的思路，通过实行分类投放、分类收集运输、分类利用、分类处理，逐步提高生活垃圾减量化、资源化、无害化水平"⟩
theorem rule_2a90d6335968_4 (e : Evidence) (f : String → Fact) :
    ((review check_2a90d6335968_4 e).1 = .recorded ↔
      check_2a90d6335968_4.verbs ≠ [] ∧ e.scope check_2a90d6335968_4.context = .yes ∧
      e.sameSubject check_2a90d6335968_4.subject = .yes ∧
      ∀ v ∈ check_2a90d6335968_4.verbs, e.measure v check_2a90d6335968_4.subject = .yes) ∧
    review check_2a90d6335968_4 {e with outcome := f} = ((review check_2a90d6335968_4 e).1, f check_2a90d6335968_4.subject) :=
  ⟨recorded_iff check_2a90d6335968_4 e, outcome_independent check_2a90d6335968_4 e f⟩
example : tests check_2a90d6335968_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第三十四条（节选）　本市按照因地制宜、简便易行的原则设置生活垃圾分类投放设施，逐步推行生活垃圾分类投放积分制、智能回收平台、监测评价等方式，提高生活垃圾分类投放的准确率。
制度和政策行动的记录与成效分核
-/
def check_2a90d6335968_34 : Rule :=
  ⟨"本市按照因地制宜、简便易行的原则设置生活垃圾分类投放设施，逐步", ["推行"], "生活垃圾分类投放积分制、智能回收平台、监测评价等方式，提高生活垃圾分类投放的准确率"⟩
theorem rule_2a90d6335968_34 (e : Evidence) (f : String → Fact) :
    ((review check_2a90d6335968_34 e).1 = .recorded ↔
      check_2a90d6335968_34.verbs ≠ [] ∧ e.scope check_2a90d6335968_34.context = .yes ∧
      e.sameSubject check_2a90d6335968_34.subject = .yes ∧
      ∀ v ∈ check_2a90d6335968_34.verbs, e.measure v check_2a90d6335968_34.subject = .yes) ∧
    review check_2a90d6335968_34 {e with outcome := f} = ((review check_2a90d6335968_34 e).1, f check_2a90d6335968_34.subject) :=
  ⟨recorded_iff check_2a90d6335968_34 e, outcome_independent check_2a90d6335968_34 e f⟩
example : tests check_2a90d6335968_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第四十六条（节选）　农村地区的生活垃圾实行户分类投放、村分类收集、镇分类转运、县分类处理的方式，纳入城镇生活垃圾管理系统。
制度和政策行动的记录与成效分核
-/
def check_2a90d6335968_46 : Rule :=
  ⟨"农村地区的生活垃圾", ["实行"], "户分类投放、村分类收集、镇分类转运、县分类处理的方式，纳入城镇生活垃圾管理系统"⟩
theorem rule_2a90d6335968_46 (e : Evidence) (f : String → Fact) :
    ((review check_2a90d6335968_46 e).1 = .recorded ↔
      check_2a90d6335968_46.verbs ≠ [] ∧ e.scope check_2a90d6335968_46.context = .yes ∧
      e.sameSubject check_2a90d6335968_46.subject = .yes ∧
      ∀ v ∈ check_2a90d6335968_46.verbs, e.measure v check_2a90d6335968_46.subject = .yes) ∧
    review check_2a90d6335968_46 {e with outcome := f} = ((review check_2a90d6335968_46 e).1, f check_2a90d6335968_46.subject) :=
  ⟨recorded_iff check_2a90d6335968_46 e, outcome_independent check_2a90d6335968_46 e f⟩
example : tests check_2a90d6335968_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第三十九条（节选）　鼓励依法设立社区基金（会），按照规定接收和管理社会捐赠等，用于支持社区发展治理。
制度和政策行动的记录与成效分核
-/
def check_67152250d4cb_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "依法设立社区基金（会），按照规定接收和管理社会捐赠等，用于支持社区发展治理"⟩
theorem rule_67152250d4cb_39 (e : Evidence) (f : String → Fact) :
    ((review check_67152250d4cb_39 e).1 = .recorded ↔
      check_67152250d4cb_39.verbs ≠ [] ∧ e.scope check_67152250d4cb_39.context = .yes ∧
      e.sameSubject check_67152250d4cb_39.subject = .yes ∧
      ∀ v ∈ check_67152250d4cb_39.verbs, e.measure v check_67152250d4cb_39.subject = .yes) ∧
    review check_67152250d4cb_39 {e with outcome := f} = ((review check_67152250d4cb_39 e).1, f check_67152250d4cb_39.subject) :=
  ⟨recorded_iff check_67152250d4cb_39 e, outcome_independent check_67152250d4cb_39 e f⟩
example : tests check_67152250d4cb_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第九条（节选）　本市聚焦打造具有全国影响力的科技创新中心，推进四川天府新区、成都东部新区、西部（成都）科学城建设，打造科技创新主阵地和转型新动能。
制度和政策行动的记录与成效分核
-/
def check_74e310a9e7a9_9 : Rule :=
  ⟨"本市聚焦打造具有全国影响力的科技创新中心，", ["推进"], "四川天府新区、成都东部新区、西部（成都）科学城建设，打造科技创新主阵地和转型新动能"⟩
theorem rule_74e310a9e7a9_9 (e : Evidence) (f : String → Fact) :
    ((review check_74e310a9e7a9_9 e).1 = .recorded ↔
      check_74e310a9e7a9_9.verbs ≠ [] ∧ e.scope check_74e310a9e7a9_9.context = .yes ∧
      e.sameSubject check_74e310a9e7a9_9.subject = .yes ∧
      ∀ v ∈ check_74e310a9e7a9_9.verbs, e.measure v check_74e310a9e7a9_9.subject = .yes) ∧
    review check_74e310a9e7a9_9 {e with outcome := f} = ((review check_74e310a9e7a9_9 e).1, f check_74e310a9e7a9_9.subject) :=
  ⟨recorded_iff check_74e310a9e7a9_9 e, outcome_independent check_74e310a9e7a9_9 e f⟩
example : tests check_74e310a9e7a9_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第十条（节选）　灌区内高速路、快速路非城镇段按道路红线两侧各五十米设置控制带，控制带内的用地总量实行减量控制。
制度和政策行动的记录与成效分核
-/
def check_54ccddac04ca_10 : Rule :=
  ⟨"灌区内高速路、快速路非城镇段按道路红线两侧各五十米设置控制带，控制带内的用地总量", ["实行"], "减量控制"⟩
theorem rule_54ccddac04ca_10 (e : Evidence) (f : String → Fact) :
    ((review check_54ccddac04ca_10 e).1 = .recorded ↔
      check_54ccddac04ca_10.verbs ≠ [] ∧ e.scope check_54ccddac04ca_10.context = .yes ∧
      e.sameSubject check_54ccddac04ca_10.subject = .yes ∧
      ∀ v ∈ check_54ccddac04ca_10.verbs, e.measure v check_54ccddac04ca_10.subject = .yes) ∧
    review check_54ccddac04ca_10 {e with outcome := f} = ((review check_54ccddac04ca_10 e).1, f check_54ccddac04ca_10.subject) :=
  ⟨recorded_iff check_54ccddac04ca_10 e, outcome_independent check_54ccddac04ca_10 e f⟩
example : tests check_54ccddac04ca_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
