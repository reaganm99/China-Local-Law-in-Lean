import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第五十条（节选）　坚持以党建引领乡村治理，建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，推进乡村治理体系和治理能力现代化。
地方治理明确措施的记录
-/
def check_2774f6746c99_50 : Rule :=
  ⟨"坚持以党建引领乡村治理，建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，", ["推进"], "乡村治理体系和治理能力现代化"⟩
theorem rule_2774f6746c99_50 (e : Evidence) (f : String → Fact) :
    ((review check_2774f6746c99_50 e).1 = .recorded ↔
      check_2774f6746c99_50.verbs ≠ [] ∧ e.scope check_2774f6746c99_50.context = .yes ∧
      e.sameSubject check_2774f6746c99_50.subject = .yes ∧
      ∀ v ∈ check_2774f6746c99_50.verbs, e.measure v check_2774f6746c99_50.subject = .yes) ∧
    review check_2774f6746c99_50 {e with outcome := f} = ((review check_2774f6746c99_50 e).1, f check_2774f6746c99_50.subject) :=
  ⟨recorded_iff check_2774f6746c99_50 e, outcome_independent check_2774f6746c99_50 e f⟩
example : tests check_2774f6746c99_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第九条（节选）　地质公园分为过渡区、重点区、一般区，实施分级分类保护。
地方治理明确措施的记录
-/
def check_c8471662bcb3_9 : Rule :=
  ⟨"地质公园分为过渡区、重点区、一般区，", ["实施"], "分级分类保护"⟩
theorem rule_c8471662bcb3_9 (e : Evidence) (f : String → Fact) :
    ((review check_c8471662bcb3_9 e).1 = .recorded ↔
      check_c8471662bcb3_9.verbs ≠ [] ∧ e.scope check_c8471662bcb3_9.context = .yes ∧
      e.sameSubject check_c8471662bcb3_9.subject = .yes ∧
      ∀ v ∈ check_c8471662bcb3_9.verbs, e.measure v check_c8471662bcb3_9.subject = .yes) ∧
    review check_c8471662bcb3_9 {e with outcome := f} = ((review check_c8471662bcb3_9 e).1, f check_c8471662bcb3_9.subject) :=
  ⟨recorded_iff check_c8471662bcb3_9 e, outcome_independent check_c8471662bcb3_9 e f⟩
example : tests check_c8471662bcb3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第三十九条（节选）　在地质公园范围内发生的涉及资源保护、规划管理的重大、复杂的一审行政诉讼案件，执行《中华人民共和国行政诉讼法》第十四条的有关规定。
地方治理明确措施的记录
-/
def check_c8471662bcb3_39 : Rule :=
  ⟨"在地质公园范围内发生的涉及资源保护、规划管理的重大、复杂的一审行政诉讼案件，", ["执行"], "《中华人民共和国行政诉讼法》第十四条的有关规定"⟩
theorem rule_c8471662bcb3_39 (e : Evidence) (f : String → Fact) :
    ((review check_c8471662bcb3_39 e).1 = .recorded ↔
      check_c8471662bcb3_39.verbs ≠ [] ∧ e.scope check_c8471662bcb3_39.context = .yes ∧
      e.sameSubject check_c8471662bcb3_39.subject = .yes ∧
      ∀ v ∈ check_c8471662bcb3_39.verbs, e.measure v check_c8471662bcb3_39.subject = .yes) ∧
    review check_c8471662bcb3_39 {e with outcome := f} = ((review check_c8471662bcb3_39 e).1, f check_c8471662bcb3_39.subject) :=
  ⟨recorded_iff check_c8471662bcb3_39 e, outcome_independent check_c8471662bcb3_39 e f⟩
example : tests check_c8471662bcb3_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第一条（节选）　为进一步规范和加强省人民代表大会专门委员会（以下简称专门委员会）工作，保障其依法履行职责，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合实际工作，制定本条例。
地方治理明确措施的记录
-/
def check_0637f9d1bc83_1 : Rule :=
  ⟨"为进一步规范和加强省人民代表大会专门委员会（以下简称专门委员会）工作，", ["保障"], "其依法履行职责"⟩
theorem rule_0637f9d1bc83_1 (e : Evidence) (f : String → Fact) :
    ((review check_0637f9d1bc83_1 e).1 = .recorded ↔
      check_0637f9d1bc83_1.verbs ≠ [] ∧ e.scope check_0637f9d1bc83_1.context = .yes ∧
      e.sameSubject check_0637f9d1bc83_1.subject = .yes ∧
      ∀ v ∈ check_0637f9d1bc83_1.verbs, e.measure v check_0637f9d1bc83_1.subject = .yes) ∧
    review check_0637f9d1bc83_1 {e with outcome := f} = ((review check_0637f9d1bc83_1 e).1, f check_0637f9d1bc83_1.subject) :=
  ⟨recorded_iff check_0637f9d1bc83_1 e, outcome_independent check_0637f9d1bc83_1 e f⟩
example : tests check_0637f9d1bc83_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第四条（节选）　地区人大工委坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_4327833460a0_4 : Rule :=
  ⟨"地区人大工委坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_4327833460a0_4 (e : Evidence) (f : String → Fact) :
    ((review check_4327833460a0_4 e).1 = .recorded ↔
      check_4327833460a0_4.verbs ≠ [] ∧ e.scope check_4327833460a0_4.context = .yes ∧
      e.sameSubject check_4327833460a0_4.subject = .yes ∧
      ∀ v ∈ check_4327833460a0_4.verbs, e.measure v check_4327833460a0_4.subject = .yes) ∧
    review check_4327833460a0_4 {e with outcome := f} = ((review check_4327833460a0_4 e).1, f check_4327833460a0_4.subject) :=
  ⟨recorded_iff check_4327833460a0_4 e, outcome_independent check_4327833460a0_4 e f⟩
example : tests check_4327833460a0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_7e6495edd671_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_7e6495edd671_3 (e : Evidence) (f : String → Fact) :
    ((review check_7e6495edd671_3 e).1 = .recorded ↔
      check_7e6495edd671_3.verbs ≠ [] ∧ e.scope check_7e6495edd671_3.context = .yes ∧
      e.sameSubject check_7e6495edd671_3.subject = .yes ∧
      ∀ v ∈ check_7e6495edd671_3.verbs, e.measure v check_7e6495edd671_3.subject = .yes) ∧
    review check_7e6495edd671_3 {e with outcome := f} = ((review check_7e6495edd671_3 e).1, f check_7e6495edd671_3.subject) :=
  ⟨recorded_iff check_7e6495edd671_3 e, outcome_independent check_7e6495edd671_3 e f⟩
example : tests check_7e6495edd671_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第四条（节选）　各级人民政府应采取有力措施，加大资金投入，调动各方面积极性，扶持、促进公路建设。
地方治理明确措施的记录
-/
def check_847340ced319_4 : Rule :=
  ⟨"各级人民政府应采取有力措施，", ["加大"], "资金投入"⟩
theorem rule_847340ced319_4 (e : Evidence) (f : String → Fact) :
    ((review check_847340ced319_4 e).1 = .recorded ↔
      check_847340ced319_4.verbs ≠ [] ∧ e.scope check_847340ced319_4.context = .yes ∧
      e.sameSubject check_847340ced319_4.subject = .yes ∧
      ∀ v ∈ check_847340ced319_4.verbs, e.measure v check_847340ced319_4.subject = .yes) ∧
    review check_847340ced319_4 {e with outcome := f} = ((review check_847340ced319_4 e).1, f check_847340ced319_4.subject) :=
  ⟨recorded_iff check_847340ced319_4 e, outcome_independent check_847340ced319_4 e f⟩
example : tests check_847340ced319_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第七条（节选）　县（市）、乡（镇）人民政府农村合作经济经营管理部门是承包合同的主管部门，负责宣传、贯彻有关承包合同的法律、法规，指导承包合同的订立，办理承包合同的鉴证，检查监督承包合同的履行，开展承包合同的咨询服务。
地方治理明确措施的记录
-/
def check_0df572eb6a0a_7 : Rule :=
  ⟨"县（市）、乡（镇）人民政府农村合作经济经营管理部门是承包合同的主管部门，负责宣传、贯彻有关承包合同的法律、法规，", ["指导"], "承包合同的订立"⟩
theorem rule_0df572eb6a0a_7 (e : Evidence) (f : String → Fact) :
    ((review check_0df572eb6a0a_7 e).1 = .recorded ↔
      check_0df572eb6a0a_7.verbs ≠ [] ∧ e.scope check_0df572eb6a0a_7.context = .yes ∧
      e.sameSubject check_0df572eb6a0a_7.subject = .yes ∧
      ∀ v ∈ check_0df572eb6a0a_7.verbs, e.measure v check_0df572eb6a0a_7.subject = .yes) ∧
    review check_0df572eb6a0a_7 {e with outcome := f} = ((review check_0df572eb6a0a_7 e).1, f check_0df572eb6a0a_7.subject) :=
  ⟨recorded_iff check_0df572eb6a0a_7 e, outcome_independent check_0df572eb6a0a_7 e f⟩
example : tests check_0df572eb6a0a_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二条（节选）　不设区的市、市辖区、县、自治县、乡、民族乡、镇（以下简称县、乡两级）人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_187968d4aeae_2 : Rule :=
  ⟨"不设区的市、市辖区、县、自治县、乡、民族乡、镇（以下简称县、乡两级）人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_187968d4aeae_2 (e : Evidence) (f : String → Fact) :
    ((review check_187968d4aeae_2 e).1 = .recorded ↔
      check_187968d4aeae_2.verbs ≠ [] ∧ e.scope check_187968d4aeae_2.context = .yes ∧
      e.sameSubject check_187968d4aeae_2.subject = .yes ∧
      ∀ v ∈ check_187968d4aeae_2.verbs, e.measure v check_187968d4aeae_2.subject = .yes) ∧
    review check_187968d4aeae_2 {e with outcome := f} = ((review check_187968d4aeae_2 e).1, f check_187968d4aeae_2.subject) :=
  ⟨recorded_iff check_187968d4aeae_2 e, outcome_independent check_187968d4aeae_2 e f⟩
example : tests check_187968d4aeae_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四条（节选）　加强换届选举的宣传教育工作，广泛利用各种宣传工具，深入地宣传人民代表大会制度和有关法律法规，使选民认识选举的重要意义和目的，自觉地行使民主权利，选好代表，推进基层的民主与法制建设。
地方治理明确措施的记录
-/
def check_187968d4aeae_4 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["加强"], "换届选举的宣传教育工作"⟩
theorem rule_187968d4aeae_4 (e : Evidence) (f : String → Fact) :
    ((review check_187968d4aeae_4 e).1 = .recorded ↔
      check_187968d4aeae_4.verbs ≠ [] ∧ e.scope check_187968d4aeae_4.context = .yes ∧
      e.sameSubject check_187968d4aeae_4.subject = .yes ∧
      ∀ v ∈ check_187968d4aeae_4.verbs, e.measure v check_187968d4aeae_4.subject = .yes) ∧
    review check_187968d4aeae_4 {e with outcome := f} = ((review check_187968d4aeae_4 e).1, f check_187968d4aeae_4.subject) :=
  ⟨recorded_iff check_187968d4aeae_4 e, outcome_independent check_187968d4aeae_4 e f⟩
example : tests check_187968d4aeae_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十一条（节选）　人均土地少、不能保障一户拥有一处宅基地的地区，县级人民政府在充分尊重农村村民意愿的基础上，通过提供安置房等措施，保障农村村民实现户有所居。
地方治理明确措施的记录
-/
def check_c35184502caf_41 : Rule :=
  ⟨"人均土地少、不能保障一户拥有一处宅基地的地区，县级人民政府在充分尊重农村村民意愿的基础上，通过提供安置房等措施，", ["保障"], "农村村民实现户有所居"⟩
theorem rule_c35184502caf_41 (e : Evidence) (f : String → Fact) :
    ((review check_c35184502caf_41 e).1 = .recorded ↔
      check_c35184502caf_41.verbs ≠ [] ∧ e.scope check_c35184502caf_41.context = .yes ∧
      e.sameSubject check_c35184502caf_41.subject = .yes ∧
      ∀ v ∈ check_c35184502caf_41.verbs, e.measure v check_c35184502caf_41.subject = .yes) ∧
    review check_c35184502caf_41 {e with outcome := f} = ((review check_c35184502caf_41 e).1, f check_c35184502caf_41.subject) :=
  ⟨recorded_iff check_c35184502caf_41 e, outcome_independent check_c35184502caf_41 e f⟩
example : tests check_c35184502caf_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第七条（节选）　失业保险基金在设区的市实行全市〔含所辖县（市）〕社会统筹，其他地区在失业保险登记范围内实行社会统筹。
地方治理明确措施的记录
-/
def check_fe251720b6fc_7 : Rule :=
  ⟨"失业保险基金在设区的市", ["实行"], "全市〔含所辖县（市）〕社会统筹"⟩
theorem rule_fe251720b6fc_7 (e : Evidence) (f : String → Fact) :
    ((review check_fe251720b6fc_7 e).1 = .recorded ↔
      check_fe251720b6fc_7.verbs ≠ [] ∧ e.scope check_fe251720b6fc_7.context = .yes ∧
      e.sameSubject check_fe251720b6fc_7.subject = .yes ∧
      ∀ v ∈ check_fe251720b6fc_7.verbs, e.measure v check_fe251720b6fc_7.subject = .yes) ∧
    review check_fe251720b6fc_7 {e with outcome := f} = ((review check_fe251720b6fc_7 e).1, f check_fe251720b6fc_7.subject) :=
  ⟨recorded_iff check_fe251720b6fc_7 e, outcome_independent check_fe251720b6fc_7 e f⟩
example : tests check_fe251720b6fc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十二条（节选）　设立助学金制度，帮助贫困学生就学。
地方治理明确措施的记录
-/
def check_32b7abce4e02_12 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["设立"], "助学金制度"⟩
theorem rule_32b7abce4e02_12 (e : Evidence) (f : String → Fact) :
    ((review check_32b7abce4e02_12 e).1 = .recorded ↔
      check_32b7abce4e02_12.verbs ≠ [] ∧ e.scope check_32b7abce4e02_12.context = .yes ∧
      e.sameSubject check_32b7abce4e02_12.subject = .yes ∧
      ∀ v ∈ check_32b7abce4e02_12.verbs, e.measure v check_32b7abce4e02_12.subject = .yes) ∧
    review check_32b7abce4e02_12 {e with outcome := f} = ((review check_32b7abce4e02_12 e).1, f check_32b7abce4e02_12.subject) :=
  ⟨recorded_iff check_32b7abce4e02_12 e, outcome_independent check_32b7abce4e02_12 e f⟩
example : tests check_32b7abce4e02_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第四十条（节选）　各级教育行政部门应对企业、事业单位和其他社会力量举办的中小学校，在贯彻教育方针、政策，执行教学计划，使用教材方面进行监督和领导;
地方治理明确措施的记录
-/
def check_32b7abce4e02_40 : Rule :=
  ⟨"各级教育行政部门应对企业、事业单位和其他社会力量举办的中小学校，在贯彻教育方针、政策，", ["执行"], "教学计划"⟩
theorem rule_32b7abce4e02_40 (e : Evidence) (f : String → Fact) :
    ((review check_32b7abce4e02_40 e).1 = .recorded ↔
      check_32b7abce4e02_40.verbs ≠ [] ∧ e.scope check_32b7abce4e02_40.context = .yes ∧
      e.sameSubject check_32b7abce4e02_40.subject = .yes ∧
      ∀ v ∈ check_32b7abce4e02_40.verbs, e.measure v check_32b7abce4e02_40.subject = .yes) ∧
    review check_32b7abce4e02_40 {e with outcome := f} = ((review check_32b7abce4e02_40 e).1, f check_32b7abce4e02_40.subject) :=
  ⟨recorded_iff check_32b7abce4e02_40 e, outcome_independent check_32b7abce4e02_40 e f⟩
example : tests check_32b7abce4e02_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十条（节选）　常务委员会运用现代信息技术开展联网监督，建立健全信息共享和工作贯通协调机制，提高财政经济工作监督效能。
地方治理明确措施的记录
-/
def check_4c1bc09cc0a7_40 : Rule :=
  ⟨"常务委员会运用现代信息技术开展联网监督，", ["建立"], "健全信息共享和工作贯通协调机制"⟩
theorem rule_4c1bc09cc0a7_40 (e : Evidence) (f : String → Fact) :
    ((review check_4c1bc09cc0a7_40 e).1 = .recorded ↔
      check_4c1bc09cc0a7_40.verbs ≠ [] ∧ e.scope check_4c1bc09cc0a7_40.context = .yes ∧
      e.sameSubject check_4c1bc09cc0a7_40.subject = .yes ∧
      ∀ v ∈ check_4c1bc09cc0a7_40.verbs, e.measure v check_4c1bc09cc0a7_40.subject = .yes) ∧
    review check_4c1bc09cc0a7_40 {e with outcome := f} = ((review check_4c1bc09cc0a7_40 e).1, f check_4c1bc09cc0a7_40.subject) :=
  ⟨recorded_iff check_4c1bc09cc0a7_40 e, outcome_independent check_4c1bc09cc0a7_40 e f⟩
example : tests check_4c1bc09cc0a7_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第六条（节选）　各级人民政府对红十字会的工作要给予支持和资助，保障红十字会依法履行职责，并对其活动进行监督。
地方治理明确措施的记录
-/
def check_bc1c7fcb64f3_6 : Rule :=
  ⟨"各级人民政府对红十字会的工作要给予支持和资助，", ["保障"], "红十字会依法履行职责"⟩
theorem rule_bc1c7fcb64f3_6 (e : Evidence) (f : String → Fact) :
    ((review check_bc1c7fcb64f3_6 e).1 = .recorded ↔
      check_bc1c7fcb64f3_6.verbs ≠ [] ∧ e.scope check_bc1c7fcb64f3_6.context = .yes ∧
      e.sameSubject check_bc1c7fcb64f3_6.subject = .yes ∧
      ∀ v ∈ check_bc1c7fcb64f3_6.verbs, e.measure v check_bc1c7fcb64f3_6.subject = .yes) ∧
    review check_bc1c7fcb64f3_6 {e with outcome := f} = ((review check_bc1c7fcb64f3_6 e).1, f check_bc1c7fcb64f3_6.subject) :=
  ⟨recorded_iff check_bc1c7fcb64f3_6 e, outcome_independent check_bc1c7fcb64f3_6 e f⟩
example : tests check_bc1c7fcb64f3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第十五条（节选）　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，依法健全档案管理制度，确定档案工作组织结构、职责分工，落实档案工作领导责任、管理责任、执行责任，健全单位主要负责人承担档案完整与安全第一责任人职责相关制度，明确档案管理、档案基础设施建设、档案信息化等工作要求，采用先进技术，实现档案管理的现代化。
地方治理明确措施的记录
-/
def check_ed81c7c294a7_15 : Rule :=
  ⟨"按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当", ["建立"], "档案工作责任制"⟩
theorem rule_ed81c7c294a7_15 (e : Evidence) (f : String → Fact) :
    ((review check_ed81c7c294a7_15 e).1 = .recorded ↔
      check_ed81c7c294a7_15.verbs ≠ [] ∧ e.scope check_ed81c7c294a7_15.context = .yes ∧
      e.sameSubject check_ed81c7c294a7_15.subject = .yes ∧
      ∀ v ∈ check_ed81c7c294a7_15.verbs, e.measure v check_ed81c7c294a7_15.subject = .yes) ∧
    review check_ed81c7c294a7_15 {e with outcome := f} = ((review check_ed81c7c294a7_15 e).1, f check_ed81c7c294a7_15.subject) :=
  ⟨recorded_iff check_ed81c7c294a7_15 e, outcome_independent check_ed81c7c294a7_15 e f⟩
example : tests check_ed81c7c294a7_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第十三条（节选）　民族乡人民政府工作人员，应贯彻执行国家的民族政策，遵守各项法律、法规，尊重少数民族风俗习惯，全心全意为各族人民服务。
方针原则的适用记录
-/
def check_8d80eb2d91e9_13 : Rule :=
  ⟨"民族乡人民政府工作人员，应", ["贯彻"], "执行国家的民族政策"⟩
theorem rule_8d80eb2d91e9_13 (e : Evidence) (f : String → Fact) :
    ((review check_8d80eb2d91e9_13 e).1 = .recorded ↔
      check_8d80eb2d91e9_13.verbs ≠ [] ∧ e.scope check_8d80eb2d91e9_13.context = .yes ∧
      e.sameSubject check_8d80eb2d91e9_13.subject = .yes ∧
      ∀ v ∈ check_8d80eb2d91e9_13.verbs, e.measure v check_8d80eb2d91e9_13.subject = .yes) ∧
    review check_8d80eb2d91e9_13 {e with outcome := f} = ((review check_8d80eb2d91e9_13 e).1, f check_8d80eb2d91e9_13.subject) :=
  ⟨recorded_iff check_8d80eb2d91e9_13 e, outcome_independent check_8d80eb2d91e9_13 e f⟩
example : tests check_8d80eb2d91e9_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十条（节选）　以渔业生产为主的民族乡，上级政府和有关部门在划分捕渔区域，疏通产销渠道，发展渔产品加工业等方面给予指导和扶持。
地方治理明确措施的记录
-/
def check_8d80eb2d91e9_20 : Rule :=
  ⟨"以渔业生产为主的民族乡，上级政府和有关部门在划分捕渔区域，疏通产销渠道，", ["发展"], "渔产品加工业等方面给予指导和扶持"⟩
theorem rule_8d80eb2d91e9_20 (e : Evidence) (f : String → Fact) :
    ((review check_8d80eb2d91e9_20 e).1 = .recorded ↔
      check_8d80eb2d91e9_20.verbs ≠ [] ∧ e.scope check_8d80eb2d91e9_20.context = .yes ∧
      e.sameSubject check_8d80eb2d91e9_20.subject = .yes ∧
      ∀ v ∈ check_8d80eb2d91e9_20.verbs, e.measure v check_8d80eb2d91e9_20.subject = .yes) ∧
    review check_8d80eb2d91e9_20 {e with outcome := f} = ((review check_8d80eb2d91e9_20 e).1, f check_8d80eb2d91e9_20.subject) :=
  ⟨recorded_iff check_8d80eb2d91e9_20 e, outcome_independent check_8d80eb2d91e9_20 e f⟩
example : tests check_8d80eb2d91e9_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十四条（节选）　水库、灌溉、排水、堤防等水利工程可由管理单位和受益单位组成管理委员会，负责审查水利工程管理单位工作计划，制定有关管理制度，协调本管理区域内水利工程管理中的重大问题。
地方治理明确措施的记录
-/
def check_8db6c6f9919e_14 : Rule :=
  ⟨"水库、灌溉、排水、堤防等水利工程可由管理单位和受益单位组成管理委员会，负责审查水利工程管理单位工作计划，", ["制定"], "有关管理制度"⟩
theorem rule_8db6c6f9919e_14 (e : Evidence) (f : String → Fact) :
    ((review check_8db6c6f9919e_14 e).1 = .recorded ↔
      check_8db6c6f9919e_14.verbs ≠ [] ∧ e.scope check_8db6c6f9919e_14.context = .yes ∧
      e.sameSubject check_8db6c6f9919e_14.subject = .yes ∧
      ∀ v ∈ check_8db6c6f9919e_14.verbs, e.measure v check_8db6c6f9919e_14.subject = .yes) ∧
    review check_8db6c6f9919e_14 {e with outcome := f} = ((review check_8db6c6f9919e_14 e).1, f check_8db6c6f9919e_14.subject) :=
  ⟨recorded_iff check_8db6c6f9919e_14 e, outcome_independent check_8db6c6f9919e_14 e f⟩
example : tests check_8db6c6f9919e_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二十条（节选）　定期开展防火巡查、检查，及时消除火灾隐患，确保粮食仓储安全。
地方治理明确措施的记录
-/
def check_b3b514684164_20 : Rule :=
  ⟨"定期", ["开展"], "防火巡查、检查"⟩
theorem rule_b3b514684164_20 (e : Evidence) (f : String → Fact) :
    ((review check_b3b514684164_20 e).1 = .recorded ↔
      check_b3b514684164_20.verbs ≠ [] ∧ e.scope check_b3b514684164_20.context = .yes ∧
      e.sameSubject check_b3b514684164_20.subject = .yes ∧
      ∀ v ∈ check_b3b514684164_20.verbs, e.measure v check_b3b514684164_20.subject = .yes) ∧
    review check_b3b514684164_20 {e with outcome := f} = ((review check_b3b514684164_20 e).1, f check_b3b514684164_20.subject) :=
  ⟨recorded_iff check_b3b514684164_20 e, outcome_independent check_b3b514684164_20 e f⟩
example : tests check_b3b514684164_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
