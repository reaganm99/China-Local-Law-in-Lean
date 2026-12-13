import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十六条（节选）　自治区建立健全农业农村干部队伍培养、配备、使用、管理机制，完善关爱激励和容错纠错制度，落实农村基层干部待遇保障，选派优秀干部到乡村锻炼。
地方治理明确措施的记录
-/
def check_c19e42ea53c4_46 : Rule :=
  ⟨"自治区", ["建立"], "健全农业农村干部队伍培养、配备、使用、管理机制"⟩
theorem rule_c19e42ea53c4_46 (e : Evidence) (f : String → Fact) :
    ((review check_c19e42ea53c4_46 e).1 = .recorded ↔
      check_c19e42ea53c4_46.verbs ≠ [] ∧ e.scope check_c19e42ea53c4_46.context = .yes ∧
      e.sameSubject check_c19e42ea53c4_46.subject = .yes ∧
      ∀ v ∈ check_c19e42ea53c4_46.verbs, e.measure v check_c19e42ea53c4_46.subject = .yes) ∧
    review check_c19e42ea53c4_46 {e with outcome := f} = ((review check_c19e42ea53c4_46 e).1, f check_c19e42ea53c4_46.subject) :=
  ⟨recorded_iff check_c19e42ea53c4_46 e, outcome_independent check_c19e42ea53c4_46 e f⟩
example : tests check_c19e42ea53c4_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_aff1184042ef_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_aff1184042ef_3 (e : Evidence) (f : String → Fact) :
    ((review check_aff1184042ef_3 e).1 = .recorded ↔
      check_aff1184042ef_3.verbs ≠ [] ∧ e.scope check_aff1184042ef_3.context = .yes ∧
      e.sameSubject check_aff1184042ef_3.subject = .yes ∧
      ∀ v ∈ check_aff1184042ef_3.verbs, e.measure v check_aff1184042ef_3.subject = .yes) ∧
    review check_aff1184042ef_3 {e with outcome := f} = ((review check_aff1184042ef_3 e).1, f check_aff1184042ef_3.subject) :=
  ⟨recorded_iff check_aff1184042ef_3 e, outcome_independent check_aff1184042ef_3 e f⟩
example : tests check_aff1184042ef_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十四条（节选）　自治区人民政府与外省、自治区、直辖市协商建立跨行政区域固体废物污染环境联防联控机制，统筹协调固体废物污染防治跨区域合作，推动固体废物污染防治。
地方治理明确措施的记录
-/
def check_81eb94a0b204_14 : Rule :=
  ⟨"自治区人民政府与外省、自治区、直辖市协商建立跨行政区域固体废物污染环境联防联控机制，统筹协调固体废物污染防治跨区域合作，", ["推动"], "固体废物污染防治"⟩
theorem rule_81eb94a0b204_14 (e : Evidence) (f : String → Fact) :
    ((review check_81eb94a0b204_14 e).1 = .recorded ↔
      check_81eb94a0b204_14.verbs ≠ [] ∧ e.scope check_81eb94a0b204_14.context = .yes ∧
      e.sameSubject check_81eb94a0b204_14.subject = .yes ∧
      ∀ v ∈ check_81eb94a0b204_14.verbs, e.measure v check_81eb94a0b204_14.subject = .yes) ∧
    review check_81eb94a0b204_14 {e with outcome := f} = ((review check_81eb94a0b204_14 e).1, f check_81eb94a0b204_14.subject) :=
  ⟨recorded_iff check_81eb94a0b204_14 e, outcome_independent check_81eb94a0b204_14 e f⟩
example : tests check_81eb94a0b204_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十一条（节选）　自治区加强和完善奶产业全链条标准体系建设，支持奶产业行业协会、乳制品生产者、奶牛养殖者等参与国际标准、国家标准、行业标准、地方标准的制定。
鼓励和支持措施的记录
-/
def check_ebafe9aca48f_51 : Rule :=
  ⟨"自治区加强和完善奶产业全链条标准体系建设，", ["支持"], "奶产业行业协会、乳制品生产者、奶牛养殖者等参与国际标准、国家标准、行业标准、地方标准的制定"⟩
theorem rule_ebafe9aca48f_51 (e : Evidence) (f : String → Fact) :
    ((review check_ebafe9aca48f_51 e).1 = .recorded ↔
      check_ebafe9aca48f_51.verbs ≠ [] ∧ e.scope check_ebafe9aca48f_51.context = .yes ∧
      e.sameSubject check_ebafe9aca48f_51.subject = .yes ∧
      ∀ v ∈ check_ebafe9aca48f_51.verbs, e.measure v check_ebafe9aca48f_51.subject = .yes) ∧
    review check_ebafe9aca48f_51 {e with outcome := f} = ((review check_ebafe9aca48f_51 e).1, f check_ebafe9aca48f_51.subject) :=
  ⟨recorded_iff check_ebafe9aca48f_51 e, outcome_independent check_ebafe9aca48f_51 e f⟩
example : tests check_ebafe9aca48f_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二条（节选）　选举工作坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事，切实保障各民族人民当家作主和管理国家事务的权利，加强政权建设，促进各民族团结。
方针原则的适用记录
-/
def check_da67b11b6fa3_2 : Rule :=
  ⟨"选举工作坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_da67b11b6fa3_2 (e : Evidence) (f : String → Fact) :
    ((review check_da67b11b6fa3_2 e).1 = .recorded ↔
      check_da67b11b6fa3_2.verbs ≠ [] ∧ e.scope check_da67b11b6fa3_2.context = .yes ∧
      e.sameSubject check_da67b11b6fa3_2.subject = .yes ∧
      ∀ v ∈ check_da67b11b6fa3_2.verbs, e.measure v check_da67b11b6fa3_2.subject = .yes) ∧
    review check_da67b11b6fa3_2 {e with outcome := f} = ((review check_da67b11b6fa3_2 e).1, f check_da67b11b6fa3_2.subject) :=
  ⟨recorded_iff check_da67b11b6fa3_2 e, outcome_independent check_da67b11b6fa3_2 e f⟩
example : tests check_da67b11b6fa3_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十二条（节选）　全国和地方各级人民代表大会代表实行差额选举，代表候选人的人数，应多于应选代表的名额。
地方治理明确措施的记录
-/
def check_da67b11b6fa3_32 : Rule :=
  ⟨"全国和地方各级人民代表大会代表", ["实行"], "差额选举"⟩
theorem rule_da67b11b6fa3_32 (e : Evidence) (f : String → Fact) :
    ((review check_da67b11b6fa3_32 e).1 = .recorded ↔
      check_da67b11b6fa3_32.verbs ≠ [] ∧ e.scope check_da67b11b6fa3_32.context = .yes ∧
      e.sameSubject check_da67b11b6fa3_32.subject = .yes ∧
      ∀ v ∈ check_da67b11b6fa3_32.verbs, e.measure v check_da67b11b6fa3_32.subject = .yes) ∧
    review check_da67b11b6fa3_32 {e with outcome := f} = ((review check_da67b11b6fa3_32 e).1, f check_da67b11b6fa3_32.subject) :=
  ⟨recorded_iff check_da67b11b6fa3_32 e, outcome_independent check_da67b11b6fa3_32 e f⟩
example : tests check_da67b11b6fa3_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第十四条（节选）　自治区红十字会根据独立、平等、互相尊重的原则，发展同香港、澳门、台湾地区红十字会以及外国地方红十字会和红新月会的友好合作关系。
地方治理明确措施的记录
-/
def check_e27477af83f1_14 : Rule :=
  ⟨"自治区红十字会根据独立、平等、互相尊重的原则，", ["发展"], "同香港、澳门、台湾地区红十字会以及外国地方红十字会和红新月会的友好合作关系"⟩
theorem rule_e27477af83f1_14 (e : Evidence) (f : String → Fact) :
    ((review check_e27477af83f1_14 e).1 = .recorded ↔
      check_e27477af83f1_14.verbs ≠ [] ∧ e.scope check_e27477af83f1_14.context = .yes ∧
      e.sameSubject check_e27477af83f1_14.subject = .yes ∧
      ∀ v ∈ check_e27477af83f1_14.verbs, e.measure v check_e27477af83f1_14.subject = .yes) ∧
    review check_e27477af83f1_14 {e with outcome := f} = ((review check_e27477af83f1_14 e).1, f check_e27477af83f1_14.subject) :=
  ⟨recorded_iff check_e27477af83f1_14 e, outcome_independent check_e27477af83f1_14 e f⟩
example : tests check_e27477af83f1_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十三条（节选）　对于依法举行的集会、游行、示威，主管机关应派出人民警察负责维护交通秩序和社会秩序。
地方治理明确措施的记录
-/
def check_a9b58b671801_13 : Rule :=
  ⟨"对于依法举行的集会、游行、示威，主管机关应派出人民警察负责", ["维护"], "交通秩序和社会秩序"⟩
theorem rule_a9b58b671801_13 (e : Evidence) (f : String → Fact) :
    ((review check_a9b58b671801_13 e).1 = .recorded ↔
      check_a9b58b671801_13.verbs ≠ [] ∧ e.scope check_a9b58b671801_13.context = .yes ∧
      e.sameSubject check_a9b58b671801_13.subject = .yes ∧
      ∀ v ∈ check_a9b58b671801_13.verbs, e.measure v check_a9b58b671801_13.subject = .yes) ∧
    review check_a9b58b671801_13 {e with outcome := f} = ((review check_a9b58b671801_13 e).1, f check_a9b58b671801_13.subject) :=
  ⟨recorded_iff check_a9b58b671801_13 e, outcome_independent check_a9b58b671801_13 e f⟩
example : tests check_a9b58b671801_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十七条（节选）　自治区人民政府推动实施“东数西算”战略，加快建设全国一体化算力网络国家枢纽节点宁夏枢纽，打造国家重要的算力保障基地、人工智能应用基地、战略数据灾备基地、算力调度交易中心，促进实体经济和数字经济深度融合。
地方治理明确措施的记录
-/
def check_a517d136b85e_37 : Rule :=
  ⟨"自治区人民政府", ["推动"], "实施“东数西算”战略"⟩
theorem rule_a517d136b85e_37 (e : Evidence) (f : String → Fact) :
    ((review check_a517d136b85e_37 e).1 = .recorded ↔
      check_a517d136b85e_37.verbs ≠ [] ∧ e.scope check_a517d136b85e_37.context = .yes ∧
      e.sameSubject check_a517d136b85e_37.subject = .yes ∧
      ∀ v ∈ check_a517d136b85e_37.verbs, e.measure v check_a517d136b85e_37.subject = .yes) ∧
    review check_a517d136b85e_37 {e with outcome := f} = ((review check_a517d136b85e_37 e).1, f check_a517d136b85e_37.subject) :=
  ⟨recorded_iff check_a517d136b85e_37 e, outcome_independent check_a517d136b85e_37 e f⟩
example : tests check_a517d136b85e_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十九条（节选）　自治区人民政府及其有关部门探索与沿黄省区数据领域交流协作，推动黄河流域污染防治、水资源利用、灾害预防等生态环境保护数据共享共用，提升黄河流域生态环境保护协同治理水平。
地方治理明确措施的记录
-/
def check_a517d136b85e_49 : Rule :=
  ⟨"自治区人民政府及其有关部门探索与沿黄省区数据领域交流协作，", ["推动"], "黄河流域污染防治、水资源利用、灾害预防等生态环境保护数据共享共用"⟩
theorem rule_a517d136b85e_49 (e : Evidence) (f : String → Fact) :
    ((review check_a517d136b85e_49 e).1 = .recorded ↔
      check_a517d136b85e_49.verbs ≠ [] ∧ e.scope check_a517d136b85e_49.context = .yes ∧
      e.sameSubject check_a517d136b85e_49.subject = .yes ∧
      ∀ v ∈ check_a517d136b85e_49.verbs, e.measure v check_a517d136b85e_49.subject = .yes) ∧
    review check_a517d136b85e_49 {e with outcome := f} = ((review check_a517d136b85e_49 e).1, f check_a517d136b85e_49.subject) :=
  ⟨recorded_iff check_a517d136b85e_49 e, outcome_independent check_a517d136b85e_49 e f⟩
example : tests check_a517d136b85e_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十二条（节选）　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，健全档案管理相关制度，推进档案工作规范化、标准化、现代化。
地方治理明确措施的记录
-/
def check_ebb54f093d10_12 : Rule :=
  ⟨"按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当", ["建立"], "档案工作责任制"⟩
theorem rule_ebb54f093d10_12 (e : Evidence) (f : String → Fact) :
    ((review check_ebb54f093d10_12 e).1 = .recorded ↔
      check_ebb54f093d10_12.verbs ≠ [] ∧ e.scope check_ebb54f093d10_12.context = .yes ∧
      e.sameSubject check_ebb54f093d10_12.subject = .yes ∧
      ∀ v ∈ check_ebb54f093d10_12.verbs, e.measure v check_ebb54f093d10_12.subject = .yes) ∧
    review check_ebb54f093d10_12 {e with outcome := f} = ((review check_ebb54f093d10_12 e).1, f check_ebb54f093d10_12.subject) :=
  ⟨recorded_iff check_ebb54f093d10_12 e, outcome_independent check_ebb54f093d10_12 e f⟩
example : tests check_ebb54f093d10_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第六条（节选）　坚持和完善党委统一领导、政府依法管理、统一战线工作部门牵头协调、民族工作部门履职尽责、各部门通力合作、全社会共同参与的民族工作格局，健全民族工作协调机制。
地方治理明确措施的记录
-/
def check_486237c3273b_6 : Rule :=
  ⟨"坚持和完善党委统一领导、政府依法管理、统一战线工作部门牵头协调、民族工作部门履职尽责、各部门通力合作、全社会共同参与的民族工作格局，", ["健全"], "民族工作协调机制"⟩
theorem rule_486237c3273b_6 (e : Evidence) (f : String → Fact) :
    ((review check_486237c3273b_6 e).1 = .recorded ↔
      check_486237c3273b_6.verbs ≠ [] ∧ e.scope check_486237c3273b_6.context = .yes ∧
      e.sameSubject check_486237c3273b_6.subject = .yes ∧
      ∀ v ∈ check_486237c3273b_6.verbs, e.measure v check_486237c3273b_6.subject = .yes) ∧
    review check_486237c3273b_6 {e with outcome := f} = ((review check_486237c3273b_6 e).1, f check_486237c3273b_6.subject) :=
  ⟨recorded_iff check_486237c3273b_6 e, outcome_independent check_486237c3273b_6 e f⟩
example : tests check_486237c3273b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第三条（节选）　法治宣传教育的基本任务是，宣传贯彻习近平法治思想，宣传以宪法为核心的中国特色社会主义法律体系和党内法规，加强社会主义法治文化建设，弘扬社会主义核心价值观，将法治宣传教育融入立法、执法、司法、守法等法治实践全过程，提升公民法治素养，提高社会治理法治化水平。
地方治理明确措施的记录
-/
def check_66198c7e8493_3 : Rule :=
  ⟨"法治宣传教育的基本任务是，", ["宣传"], "贯彻习近平法治思想"⟩
theorem rule_66198c7e8493_3 (e : Evidence) (f : String → Fact) :
    ((review check_66198c7e8493_3 e).1 = .recorded ↔
      check_66198c7e8493_3.verbs ≠ [] ∧ e.scope check_66198c7e8493_3.context = .yes ∧
      e.sameSubject check_66198c7e8493_3.subject = .yes ∧
      ∀ v ∈ check_66198c7e8493_3.verbs, e.measure v check_66198c7e8493_3.subject = .yes) ∧
    review check_66198c7e8493_3 {e with outcome := f} = ((review check_66198c7e8493_3 e).1, f check_66198c7e8493_3.subject) :=
  ⟨recorded_iff check_66198c7e8493_3 e, outcome_independent check_66198c7e8493_3 e f⟩
example : tests check_66198c7e8493_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十九条（节选）　自治区级重要湿地的范围和界线由自治区人民政府或者其授权的部门确定，并予以公告，由所在地设区的市、县（市、区）人民政府林业草原主管部门设立界标、界桩。
地方治理明确措施的记录
-/
def check_d54ad78be947_19 : Rule :=
  ⟨"自治区级重要湿地的范围和界线由自治区人民政府或者其授权的部门确定，并予以公告，由所在地设区的市、县（市、区）人民政府林业草原主管部门", ["设立"], "界标、界桩"⟩
theorem rule_d54ad78be947_19 (e : Evidence) (f : String → Fact) :
    ((review check_d54ad78be947_19 e).1 = .recorded ↔
      check_d54ad78be947_19.verbs ≠ [] ∧ e.scope check_d54ad78be947_19.context = .yes ∧
      e.sameSubject check_d54ad78be947_19.subject = .yes ∧
      ∀ v ∈ check_d54ad78be947_19.verbs, e.measure v check_d54ad78be947_19.subject = .yes) ∧
    review check_d54ad78be947_19 {e with outcome := f} = ((review check_d54ad78be947_19 e).1, f check_d54ad78be947_19.subject) :=
  ⟨recorded_iff check_d54ad78be947_19 e, outcome_independent check_d54ad78be947_19 e f⟩
example : tests check_d54ad78be947_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第五条（节选）　科协团结和组织科学技术工作者，贯彻、执行国家科学技术法律、法规，促进科学技术与经济建设相结合，促进科学技术的普及与推广，促进科学技术的繁荣与发展，促进科学技术人才的成长与提高，为社会主义物质文明和精神文明建设服务；
地方治理明确措施的记录
-/
def check_ae48ca3e0447_5 : Rule :=
  ⟨"科协团结和组织科学技术工作者，贯彻、执行国家科学技术法律、法规，促进科学技术与经济建设相结合，", ["促进"], "科学技术的普及与推广"⟩
theorem rule_ae48ca3e0447_5 (e : Evidence) (f : String → Fact) :
    ((review check_ae48ca3e0447_5 e).1 = .recorded ↔
      check_ae48ca3e0447_5.verbs ≠ [] ∧ e.scope check_ae48ca3e0447_5.context = .yes ∧
      e.sameSubject check_ae48ca3e0447_5.subject = .yes ∧
      ∀ v ∈ check_ae48ca3e0447_5.verbs, e.measure v check_ae48ca3e0447_5.subject = .yes) ∧
    review check_ae48ca3e0447_5 {e with outcome := f} = ((review check_ae48ca3e0447_5 e).1, f check_ae48ca3e0447_5.subject) :=
  ⟨recorded_iff check_ae48ca3e0447_5 e, outcome_independent check_ae48ca3e0447_5 e f⟩
example : tests check_ae48ca3e0447_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十四条（节选）　科协积极开展学术活动，推进学科发展，提高学术水平，促进科学技术进步。
地方治理明确措施的记录
-/
def check_ae48ca3e0447_14 : Rule :=
  ⟨"科协积极", ["开展"], "学术活动"⟩
theorem rule_ae48ca3e0447_14 (e : Evidence) (f : String → Fact) :
    ((review check_ae48ca3e0447_14 e).1 = .recorded ↔
      check_ae48ca3e0447_14.verbs ≠ [] ∧ e.scope check_ae48ca3e0447_14.context = .yes ∧
      e.sameSubject check_ae48ca3e0447_14.subject = .yes ∧
      ∀ v ∈ check_ae48ca3e0447_14.verbs, e.measure v check_ae48ca3e0447_14.subject = .yes) ∧
    review check_ae48ca3e0447_14 {e with outcome := f} = ((review check_ae48ca3e0447_14 e).1, f check_ae48ca3e0447_14.subject) :=
  ⟨recorded_iff check_ae48ca3e0447_14 e, outcome_independent check_ae48ca3e0447_14 e f⟩
example : tests check_ae48ca3e0447_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五条（节选）　自治区统筹发展和安全，提高科技安全治理能力，落实科技安全责任，完善风险排查机制，防范化解科技领域安全风险，维护科技安全。
地方治理明确措施的记录
-/
def check_898d4aa30c8c_5 : Rule :=
  ⟨"自治区", ["统筹"], "发展和安全"⟩
theorem rule_898d4aa30c8c_5 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_5 e).1 = .recorded ↔
      check_898d4aa30c8c_5.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_5.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_5.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_5.verbs, e.measure v check_898d4aa30c8c_5.subject = .yes) ∧
    review check_898d4aa30c8c_5 {e with outcome := f} = ((review check_898d4aa30c8c_5 e).1, f check_898d4aa30c8c_5.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_5 e, outcome_independent check_898d4aa30c8c_5 e f⟩
example : tests check_898d4aa30c8c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十二条（节选）　自治区人民政府统筹规划布局科学技术研究开发体系。
地方治理明确措施的记录
-/
def check_898d4aa30c8c_32 : Rule :=
  ⟨"自治区人民政府", ["统筹"], "规划布局科学技术研究开发体系"⟩
theorem rule_898d4aa30c8c_32 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_32 e).1 = .recorded ↔
      check_898d4aa30c8c_32.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_32.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_32.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_32.verbs, e.measure v check_898d4aa30c8c_32.subject = .yes) ∧
    review check_898d4aa30c8c_32 {e with outcome := f} = ((review check_898d4aa30c8c_32 e).1, f check_898d4aa30c8c_32.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_32 e, outcome_independent check_898d4aa30c8c_32 e f⟩
example : tests check_898d4aa30c8c_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第十二条（节选）　对涉及经济社会发展、与人民群众生活密切相关的重大事项，实施专项监督。
地方治理明确措施的记录
-/
def check_19302e142b0f_12 : Rule :=
  ⟨"对涉及经济社会发展、与人民群众生活密切相关的重大事项，", ["实施"], "专项监督"⟩
theorem rule_19302e142b0f_12 (e : Evidence) (f : String → Fact) :
    ((review check_19302e142b0f_12 e).1 = .recorded ↔
      check_19302e142b0f_12.verbs ≠ [] ∧ e.scope check_19302e142b0f_12.context = .yes ∧
      e.sameSubject check_19302e142b0f_12.subject = .yes ∧
      ∀ v ∈ check_19302e142b0f_12.verbs, e.measure v check_19302e142b0f_12.subject = .yes) ∧
    review check_19302e142b0f_12 {e with outcome := f} = ((review check_19302e142b0f_12 e).1, f check_19302e142b0f_12.subject) :=
  ⟨recorded_iff check_19302e142b0f_12 e, outcome_independent check_19302e142b0f_12 e f⟩
example : tests check_19302e142b0f_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
