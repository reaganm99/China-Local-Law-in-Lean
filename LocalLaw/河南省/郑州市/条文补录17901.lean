import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第七条（节选）　综合运用大数据、物联网、云计算等先进技术，建立健全全市统一的房屋租赁监管服务平台，推进数据共享，提升住房租赁管理和服务信息化、智能化水平。
制度和政策行动的记录与成效分核
-/
def check_607d4feb01b4_7 : Rule :=
  ⟨"综合运用大数据、物联网、云计算等先进技术，", ["建立健全"], "全市统一的房屋租赁监管服务平台，推进数据共享，提升住房租赁管理和服务信息化、智能化水平"⟩
theorem rule_607d4feb01b4_7 (e : Evidence) (f : String → Fact) :
    ((review check_607d4feb01b4_7 e).1 = .recorded ↔
      check_607d4feb01b4_7.verbs ≠ [] ∧ e.scope check_607d4feb01b4_7.context = .yes ∧
      e.sameSubject check_607d4feb01b4_7.subject = .yes ∧
      ∀ v ∈ check_607d4feb01b4_7.verbs, e.measure v check_607d4feb01b4_7.subject = .yes) ∧
    review check_607d4feb01b4_7 {e with outcome := f} = ((review check_607d4feb01b4_7 e).1, f check_607d4feb01b4_7.subject) :=
  ⟨recorded_iff check_607d4feb01b4_7 e, outcome_independent check_607d4feb01b4_7 e f⟩
example : tests check_607d4feb01b4_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第二十二条（节选）　城市道路路内停车泊位和政府全额投资建设的公共停车场实行特许经营，通过招投标等方式确定经营主体。
制度和政策行动的记录与成效分核
-/
def check_35b11c7e1a24_22 : Rule :=
  ⟨"城市道路路内停车泊位和政府全额投资建设的公共停车场", ["实行"], "特许经营，通过招投标等方式确定经营主体"⟩
theorem rule_35b11c7e1a24_22 (e : Evidence) (f : String → Fact) :
    ((review check_35b11c7e1a24_22 e).1 = .recorded ↔
      check_35b11c7e1a24_22.verbs ≠ [] ∧ e.scope check_35b11c7e1a24_22.context = .yes ∧
      e.sameSubject check_35b11c7e1a24_22.subject = .yes ∧
      ∀ v ∈ check_35b11c7e1a24_22.verbs, e.measure v check_35b11c7e1a24_22.subject = .yes) ∧
    review check_35b11c7e1a24_22 {e with outcome := f} = ((review check_35b11c7e1a24_22 e).1, f check_35b11c7e1a24_22.subject) :=
  ⟨recorded_iff check_35b11c7e1a24_22 e, outcome_independent check_35b11c7e1a24_22 e f⟩
example : tests check_35b11c7e1a24_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第四条（节选）　实行财务公开、民主管理；
制度和政策行动的记录与成效分核
-/
def check_ca8aee5d1914_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "财务公开、民主管理"⟩
theorem rule_ca8aee5d1914_4 (e : Evidence) (f : String → Fact) :
    ((review check_ca8aee5d1914_4 e).1 = .recorded ↔
      check_ca8aee5d1914_4.verbs ≠ [] ∧ e.scope check_ca8aee5d1914_4.context = .yes ∧
      e.sameSubject check_ca8aee5d1914_4.subject = .yes ∧
      ∀ v ∈ check_ca8aee5d1914_4.verbs, e.measure v check_ca8aee5d1914_4.subject = .yes) ∧
    review check_ca8aee5d1914_4 {e with outcome := f} = ((review check_ca8aee5d1914_4 e).1, f check_ca8aee5d1914_4.subject) :=
  ⟨recorded_iff check_ca8aee5d1914_4 e, outcome_independent check_ca8aee5d1914_4 e f⟩
example : tests check_ca8aee5d1914_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第五条（节选）　农村财务管理工作的主要任务是依法、合理筹集资金，加强经济核算，搞好收益分配，监督指导所属企业事业单位的财务活动。
制度和政策行动的记录与成效分核
-/
def check_ca8aee5d1914_5 : Rule :=
  ⟨"农村财务管理工作的主要任务是依法、合理筹集资金，", ["加强"], "经济核算，搞好收益分配，监督指导所属企业事业单位的财务活动"⟩
theorem rule_ca8aee5d1914_5 (e : Evidence) (f : String → Fact) :
    ((review check_ca8aee5d1914_5 e).1 = .recorded ↔
      check_ca8aee5d1914_5.verbs ≠ [] ∧ e.scope check_ca8aee5d1914_5.context = .yes ∧
      e.sameSubject check_ca8aee5d1914_5.subject = .yes ∧
      ∀ v ∈ check_ca8aee5d1914_5.verbs, e.measure v check_ca8aee5d1914_5.subject = .yes) ∧
    review check_ca8aee5d1914_5 {e with outcome := f} = ((review check_ca8aee5d1914_5 e).1, f check_ca8aee5d1914_5.subject) :=
  ⟨recorded_iff check_ca8aee5d1914_5 e, outcome_independent check_ca8aee5d1914_5 e f⟩
example : tests check_ca8aee5d1914_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第十二条（节选）　车辆运营证实行一车一证。
制度和政策行动的记录与成效分核
-/
def check_ab3eb89e0c19_12 : Rule :=
  ⟨"车辆运营证", ["实行"], "一车一证"⟩
theorem rule_ab3eb89e0c19_12 (e : Evidence) (f : String → Fact) :
    ((review check_ab3eb89e0c19_12 e).1 = .recorded ↔
      check_ab3eb89e0c19_12.verbs ≠ [] ∧ e.scope check_ab3eb89e0c19_12.context = .yes ∧
      e.sameSubject check_ab3eb89e0c19_12.subject = .yes ∧
      ∀ v ∈ check_ab3eb89e0c19_12.verbs, e.measure v check_ab3eb89e0c19_12.subject = .yes) ∧
    review check_ab3eb89e0c19_12 {e with outcome := f} = ((review check_ab3eb89e0c19_12 e).1, f check_ab3eb89e0c19_12.subject) :=
  ⟨recorded_iff check_ab3eb89e0c19_12 e, outcome_independent check_ab3eb89e0c19_12 e f⟩
example : tests check_ab3eb89e0c19_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第四条（节选）　滨河公园实行统筹规划，统一管理。
制度和政策行动的记录与成效分核
-/
def check_2e5743afd033_4 : Rule :=
  ⟨"滨河公园", ["实行"], "统筹规划，统一管理"⟩
theorem rule_2e5743afd033_4 (e : Evidence) (f : String → Fact) :
    ((review check_2e5743afd033_4 e).1 = .recorded ↔
      check_2e5743afd033_4.verbs ≠ [] ∧ e.scope check_2e5743afd033_4.context = .yes ∧
      e.sameSubject check_2e5743afd033_4.subject = .yes ∧
      ∀ v ∈ check_2e5743afd033_4.verbs, e.measure v check_2e5743afd033_4.subject = .yes) ∧
    review check_2e5743afd033_4 {e with outcome := f} = ((review check_2e5743afd033_4 e).1, f check_2e5743afd033_4.subject) :=
  ⟨recorded_iff check_2e5743afd033_4 e, outcome_independent check_2e5743afd033_4 e f⟩
example : tests check_2e5743afd033_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四条（节选）　文明行为促进工作坚持政府主导、公众参与、奖惩结合、系统推进的原则，形成共建、共治、共享文明建设长效机制，推进社会公德、职业道德、家庭美德、个人品德建设。
制度和政策行动的记录与成效分核
-/
def check_e743afd45c70_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "政府主导、公众参与、奖惩结合、系统推进的原则，形成共建、共治、共享文明建设长效机制，推进社会公德、职业道德、家庭美德、个人品德建设"⟩
theorem rule_e743afd45c70_4 (e : Evidence) (f : String → Fact) :
    ((review check_e743afd45c70_4 e).1 = .recorded ↔
      check_e743afd45c70_4.verbs ≠ [] ∧ e.scope check_e743afd45c70_4.context = .yes ∧
      e.sameSubject check_e743afd45c70_4.subject = .yes ∧
      ∀ v ∈ check_e743afd45c70_4.verbs, e.measure v check_e743afd45c70_4.subject = .yes) ∧
    review check_e743afd45c70_4 {e with outcome := f} = ((review check_e743afd45c70_4 e).1, f check_e743afd45c70_4.subject) :=
  ⟨recorded_iff check_e743afd45c70_4 e, outcome_independent check_e743afd45c70_4 e f⟩
example : tests check_e743afd45c70_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第十九条（节选）　对湿地实行分级分类保护，按照生态功能和环境效益的重要性，分为国家重要湿地、省级重要湿地和一般湿地。
制度和政策行动的记录与成效分核
-/
def check_2f7b9219ebfa_19 : Rule :=
  ⟨"对湿地", ["实行"], "分级分类保护，按照生态功能和环境效益的重要性，分为国家重要湿地、省级重要湿地和一般湿地"⟩
theorem rule_2f7b9219ebfa_19 (e : Evidence) (f : String → Fact) :
    ((review check_2f7b9219ebfa_19 e).1 = .recorded ↔
      check_2f7b9219ebfa_19.verbs ≠ [] ∧ e.scope check_2f7b9219ebfa_19.context = .yes ∧
      e.sameSubject check_2f7b9219ebfa_19.subject = .yes ∧
      ∀ v ∈ check_2f7b9219ebfa_19.verbs, e.measure v check_2f7b9219ebfa_19.subject = .yes) ∧
    review check_2f7b9219ebfa_19 {e with outcome := f} = ((review check_2f7b9219ebfa_19 e).1, f check_2f7b9219ebfa_19.subject) :=
  ⟨recorded_iff check_2f7b9219ebfa_19 e, outcome_independent check_2f7b9219ebfa_19 e f⟩
example : tests check_2f7b9219ebfa_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第二十一条（节选）　生态林的保护按照生态区位、功能等级、项目类型实行分类管护，按照林木权属落实管护责任。
制度和政策行动的记录与成效分核
-/
def check_ffd240a1b87f_21 : Rule :=
  ⟨"生态林的保护按照生态区位、功能等级、项目类型", ["实行"], "分类管护，按照林木权属落实管护责任"⟩
theorem rule_ffd240a1b87f_21 (e : Evidence) (f : String → Fact) :
    ((review check_ffd240a1b87f_21 e).1 = .recorded ↔
      check_ffd240a1b87f_21.verbs ≠ [] ∧ e.scope check_ffd240a1b87f_21.context = .yes ∧
      e.sameSubject check_ffd240a1b87f_21.subject = .yes ∧
      ∀ v ∈ check_ffd240a1b87f_21.verbs, e.measure v check_ffd240a1b87f_21.subject = .yes) ∧
    review check_ffd240a1b87f_21 {e with outcome := f} = ((review check_ffd240a1b87f_21 e).1, f check_ffd240a1b87f_21.subject) :=
  ⟨recorded_iff check_ffd240a1b87f_21 e, outcome_independent check_ffd240a1b87f_21 e f⟩
example : tests check_ffd240a1b87f_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第十条（节选）　市、县（市）、区财政预算支出每年应根据实际需要列支专项经费，支持重大科学技术活动的开展。
制度和政策行动的记录与成效分核
-/
def check_f1bcee1d83e9_10 : Rule :=
  ⟨"市、县（市）、区财政预算支出每年应根据实际需要列支专项经费，", ["支持"], "重大科学技术活动的开展"⟩
theorem rule_f1bcee1d83e9_10 (e : Evidence) (f : String → Fact) :
    ((review check_f1bcee1d83e9_10 e).1 = .recorded ↔
      check_f1bcee1d83e9_10.verbs ≠ [] ∧ e.scope check_f1bcee1d83e9_10.context = .yes ∧
      e.sameSubject check_f1bcee1d83e9_10.subject = .yes ∧
      ∀ v ∈ check_f1bcee1d83e9_10.verbs, e.measure v check_f1bcee1d83e9_10.subject = .yes) ∧
    review check_f1bcee1d83e9_10 {e with outcome := f} = ((review check_f1bcee1d83e9_10 e).1, f check_f1bcee1d83e9_10.subject) :=
  ⟨recorded_iff check_f1bcee1d83e9_10 e, outcome_independent check_f1bcee1d83e9_10 e f⟩
example : tests check_f1bcee1d83e9_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十九条（节选）　推广应用节水型设施、设备、器具及开展节约用水宣传、科研、奖励等所需费用，财政部门可给予补贴。
制度和政策行动的记录与成效分核
-/
def check_93431f97273a_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "应用节水型设施、设备、器具及开展节约用水宣传、科研、奖励等所需费用，财政部门可给予补贴"⟩
theorem rule_93431f97273a_39 (e : Evidence) (f : String → Fact) :
    ((review check_93431f97273a_39 e).1 = .recorded ↔
      check_93431f97273a_39.verbs ≠ [] ∧ e.scope check_93431f97273a_39.context = .yes ∧
      e.sameSubject check_93431f97273a_39.subject = .yes ∧
      ∀ v ∈ check_93431f97273a_39.verbs, e.measure v check_93431f97273a_39.subject = .yes) ∧
    review check_93431f97273a_39 {e with outcome := f} = ((review check_93431f97273a_39 e).1, f check_93431f97273a_39.subject) :=
  ⟨recorded_iff check_93431f97273a_39 e, outcome_independent check_93431f97273a_39 e f⟩
example : tests check_93431f97273a_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第六条（节选）　贾鲁河保护实行河长制。
制度和政策行动的记录与成效分核
-/
def check_630ed554cab9_6 : Rule :=
  ⟨"贾鲁河保护", ["实行"], "河长制"⟩
theorem rule_630ed554cab9_6 (e : Evidence) (f : String → Fact) :
    ((review check_630ed554cab9_6 e).1 = .recorded ↔
      check_630ed554cab9_6.verbs ≠ [] ∧ e.scope check_630ed554cab9_6.context = .yes ∧
      e.sameSubject check_630ed554cab9_6.subject = .yes ∧
      ∀ v ∈ check_630ed554cab9_6.verbs, e.measure v check_630ed554cab9_6.subject = .yes) ∧
    review check_630ed554cab9_6 {e with outcome := f} = ((review check_630ed554cab9_6 e).1, f check_630ed554cab9_6.subject) :=
  ⟨recorded_iff check_630ed554cab9_6 e, outcome_independent check_630ed554cab9_6 e f⟩
example : tests check_630ed554cab9_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第十四条（节选）　发生突发生态环境事件时，协同采取措施控制污染，共同推动生态环境治理和修复工作。
制度和政策行动的记录与成效分核
-/
def check_630ed554cab9_14 : Rule :=
  ⟨"发生突发生态环境事件时，协同采取措施控制污染，共同", ["推动"], "生态环境治理和修复工作"⟩
theorem rule_630ed554cab9_14 (e : Evidence) (f : String → Fact) :
    ((review check_630ed554cab9_14 e).1 = .recorded ↔
      check_630ed554cab9_14.verbs ≠ [] ∧ e.scope check_630ed554cab9_14.context = .yes ∧
      e.sameSubject check_630ed554cab9_14.subject = .yes ∧
      ∀ v ∈ check_630ed554cab9_14.verbs, e.measure v check_630ed554cab9_14.subject = .yes) ∧
    review check_630ed554cab9_14 {e with outcome := f} = ((review check_630ed554cab9_14 e).1, f check_630ed554cab9_14.subject) :=
  ⟨recorded_iff check_630ed554cab9_14 e, outcome_independent check_630ed554cab9_14 e f⟩
example : tests check_630ed554cab9_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第二十二条（节选）　本市以算力、数据、算法等为基础，统筹建设由智能中枢、数字驾驶舱和应用场景等要素组成的数智化支撑体系，推动数字技术与网格化服务管理深度融合，构建线上线下联动、服务管理协同的网格化治理新模式，提升社会治理效能。
制度和政策行动的记录与成效分核
-/
def check_a143e5bd4fff_22 : Rule :=
  ⟨"本市以算力、数据、算法等为基础，统筹建设由智能中枢、数字驾驶舱和应用场景等要素组成的数智化支撑体系，", ["推动"], "数字技术与网格化服务管理深度融合，构建线上线下联动、服务管理协同的网格化治理新模式，提升社会治理效能"⟩
theorem rule_a143e5bd4fff_22 (e : Evidence) (f : String → Fact) :
    ((review check_a143e5bd4fff_22 e).1 = .recorded ↔
      check_a143e5bd4fff_22.verbs ≠ [] ∧ e.scope check_a143e5bd4fff_22.context = .yes ∧
      e.sameSubject check_a143e5bd4fff_22.subject = .yes ∧
      ∀ v ∈ check_a143e5bd4fff_22.verbs, e.measure v check_a143e5bd4fff_22.subject = .yes) ∧
    review check_a143e5bd4fff_22 {e with outcome := f} = ((review check_a143e5bd4fff_22 e).1, f check_a143e5bd4fff_22.subject) :=
  ⟨recorded_iff check_a143e5bd4fff_22 e, outcome_independent check_a143e5bd4fff_22 e f⟩
example : tests check_a143e5bd4fff_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第二十四条（节选）　本市综合运用中枢数据，推进建设分级分类的智能化、精细化、可视化数字驾驶舱，及时跟踪、预测、研判和反馈社会管理、城市运行、公共服务等领域的状态，促进政府决策方式创新和社会治理模式创新。
制度和政策行动的记录与成效分核
-/
def check_a143e5bd4fff_24 : Rule :=
  ⟨"本市综合运用中枢数据，", ["推进"], "建设分级分类的智能化、精细化、可视化数字驾驶舱，及时跟踪、预测、研判和反馈社会管理、城市运行、公共服务等领域的状态，促进政府决策方式创新和社会治理模式创新"⟩
theorem rule_a143e5bd4fff_24 (e : Evidence) (f : String → Fact) :
    ((review check_a143e5bd4fff_24 e).1 = .recorded ↔
      check_a143e5bd4fff_24.verbs ≠ [] ∧ e.scope check_a143e5bd4fff_24.context = .yes ∧
      e.sameSubject check_a143e5bd4fff_24.subject = .yes ∧
      ∀ v ∈ check_a143e5bd4fff_24.verbs, e.measure v check_a143e5bd4fff_24.subject = .yes) ∧
    review check_a143e5bd4fff_24 {e with outcome := f} = ((review check_a143e5bd4fff_24 e).1, f check_a143e5bd4fff_24.subject) :=
  ⟨recorded_iff check_a143e5bd4fff_24 e, outcome_independent check_a143e5bd4fff_24 e f⟩
example : tests check_a143e5bd4fff_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
