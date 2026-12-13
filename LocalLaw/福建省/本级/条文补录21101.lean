import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十二条（节选）　依托高等院校、科研院（所）、社会团体、大中型企业设立的培训机构和其他有条件的培训机构建立继续教育基地，完善继续教育实施网络。
地方治理明确措施的记录
-/
def check_60835743f05b_12 : Rule :=
  ⟨"依托高等院校、科研院（所）、社会团体、大中型企业设立的培训机构和其他有条件的培训机构建立继续教育基地，", ["完善"], "继续教育实施网络"⟩
theorem rule_60835743f05b_12 (e : Evidence) (f : String → Fact) :
    ((review check_60835743f05b_12 e).1 = .recorded ↔
      check_60835743f05b_12.verbs ≠ [] ∧ e.scope check_60835743f05b_12.context = .yes ∧
      e.sameSubject check_60835743f05b_12.subject = .yes ∧
      ∀ v ∈ check_60835743f05b_12.verbs, e.measure v check_60835743f05b_12.subject = .yes) ∧
    review check_60835743f05b_12 {e with outcome := f} = ((review check_60835743f05b_12 e).1, f check_60835743f05b_12.subject) :=
  ⟨recorded_iff check_60835743f05b_12 e, outcome_independent check_60835743f05b_12 e f⟩
example : tests check_60835743f05b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第七条（节选）　交通建设工程领域鼓励和支持从业单位、学会、科研单位等有关组织和个人开展质量安全管理新技术、新工艺、新材料、新设备的研究、推广和应用，加强信息化和标准化建设，提高建设工程质量安全管理水平。
地方治理明确措施的记录
-/
def check_88fe87251209_7 : Rule :=
  ⟨"交通建设工程领域鼓励和支持从业单位、学会、科研单位等有关组织和个人开展质量安全管理新技术、新工艺、新材料、新设备的研究、推广和应用，", ["加强"], "信息化和标准化建设"⟩
theorem rule_88fe87251209_7 (e : Evidence) (f : String → Fact) :
    ((review check_88fe87251209_7 e).1 = .recorded ↔
      check_88fe87251209_7.verbs ≠ [] ∧ e.scope check_88fe87251209_7.context = .yes ∧
      e.sameSubject check_88fe87251209_7.subject = .yes ∧
      ∀ v ∈ check_88fe87251209_7.verbs, e.measure v check_88fe87251209_7.subject = .yes) ∧
    review check_88fe87251209_7 {e with outcome := f} = ((review check_88fe87251209_7 e).1, f check_88fe87251209_7.subject) :=
  ⟨recorded_iff check_88fe87251209_7 e, outcome_independent check_88fe87251209_7 e f⟩
example : tests check_88fe87251209_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_4a0f2003a56d_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_4a0f2003a56d_3 (e : Evidence) (f : String → Fact) :
    ((review check_4a0f2003a56d_3 e).1 = .recorded ↔
      check_4a0f2003a56d_3.verbs ≠ [] ∧ e.scope check_4a0f2003a56d_3.context = .yes ∧
      e.sameSubject check_4a0f2003a56d_3.subject = .yes ∧
      ∀ v ∈ check_4a0f2003a56d_3.verbs, e.measure v check_4a0f2003a56d_3.subject = .yes) ∧
    review check_4a0f2003a56d_3 {e with outcome := f} = ((review check_4a0f2003a56d_3 e).1, f check_4a0f2003a56d_3.subject) :=
  ⟨recorded_iff check_4a0f2003a56d_3 e, outcome_independent check_4a0f2003a56d_3 e f⟩
example : tests check_4a0f2003a56d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十二条（节选）　贯彻执行公安机关依法规定的任务。
方针原则的适用记录
-/
def check_cb1dedc137d1_12 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["贯彻"], "执行公安机关依法规定的任务"⟩
theorem rule_cb1dedc137d1_12 (e : Evidence) (f : String → Fact) :
    ((review check_cb1dedc137d1_12 e).1 = .recorded ↔
      check_cb1dedc137d1_12.verbs ≠ [] ∧ e.scope check_cb1dedc137d1_12.context = .yes ∧
      e.sameSubject check_cb1dedc137d1_12.subject = .yes ∧
      ∀ v ∈ check_cb1dedc137d1_12.verbs, e.measure v check_cb1dedc137d1_12.subject = .yes) ∧
    review check_cb1dedc137d1_12 {e with outcome := f} = ((review check_cb1dedc137d1_12 e).1, f check_cb1dedc137d1_12.subject) :=
  ⟨recorded_iff check_cb1dedc137d1_12 e, outcome_independent check_cb1dedc137d1_12 e f⟩
example : tests check_cb1dedc137d1_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第六十四条（节选）　县级以上地方人民代表大会常务委员会通过听取专项工作报告、执法检查、质询、询问或者代表视察等方式，加强对优化营商环境工作的监督。
地方治理明确措施的记录
-/
def check_4cd3ec951b68_64 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会通过听取专项工作报告、执法检查、质询、询问或者代表视察等方式，", ["加强"], "对优化营商环境工作的监督"⟩
theorem rule_4cd3ec951b68_64 (e : Evidence) (f : String → Fact) :
    ((review check_4cd3ec951b68_64 e).1 = .recorded ↔
      check_4cd3ec951b68_64.verbs ≠ [] ∧ e.scope check_4cd3ec951b68_64.context = .yes ∧
      e.sameSubject check_4cd3ec951b68_64.subject = .yes ∧
      ∀ v ∈ check_4cd3ec951b68_64.verbs, e.measure v check_4cd3ec951b68_64.subject = .yes) ∧
    review check_4cd3ec951b68_64 {e with outcome := f} = ((review check_4cd3ec951b68_64 e).1, f check_4cd3ec951b68_64.subject) :=
  ⟨recorded_iff check_4cd3ec951b68_64 e, outcome_independent check_4cd3ec951b68_64 e f⟩
example : tests check_4cd3ec951b68_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第十五条（节选）　县级以上地方人民政府市场监督管理部门及有关主管部门（以下统称监督检查部门）指导和支持经营者建立健全公平竞争合规管理制度，依法开展公平竞争合规倡导和合规激励，提高经营者的公平竞争合规水平。
地方治理明确措施的记录
-/
def check_189e56389d61_15 : Rule :=
  ⟨"县级以上地方人民政府市场监督管理部门及有关主管部门（以下统称监督检查部门）指导和支持经营者建立健全公平竞争合规管理制度，依法", ["开展"], "公平竞争合规倡导和合规激励"⟩
theorem rule_189e56389d61_15 (e : Evidence) (f : String → Fact) :
    ((review check_189e56389d61_15 e).1 = .recorded ↔
      check_189e56389d61_15.verbs ≠ [] ∧ e.scope check_189e56389d61_15.context = .yes ∧
      e.sameSubject check_189e56389d61_15.subject = .yes ∧
      ∀ v ∈ check_189e56389d61_15.verbs, e.measure v check_189e56389d61_15.subject = .yes) ∧
    review check_189e56389d61_15 {e with outcome := f} = ((review check_189e56389d61_15 e).1, f check_189e56389d61_15.subject) :=
  ⟨recorded_iff check_189e56389d61_15 e, outcome_independent check_189e56389d61_15 e f⟩
example : tests check_189e56389d61_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第八条（节选）　结合现代物流业发展规划要求，完善综合运输体系，实现水路、铁路、公路、航空、管道等运输方式的对接。
地方治理明确措施的记录
-/
def check_63bd457f2811_8 : Rule :=
  ⟨"结合现代物流业发展规划要求，", ["完善"], "综合运输体系"⟩
theorem rule_63bd457f2811_8 (e : Evidence) (f : String → Fact) :
    ((review check_63bd457f2811_8 e).1 = .recorded ↔
      check_63bd457f2811_8.verbs ≠ [] ∧ e.scope check_63bd457f2811_8.context = .yes ∧
      e.sameSubject check_63bd457f2811_8.subject = .yes ∧
      ∀ v ∈ check_63bd457f2811_8.verbs, e.measure v check_63bd457f2811_8.subject = .yes) ∧
    review check_63bd457f2811_8 {e with outcome := f} = ((review check_63bd457f2811_8 e).1, f check_63bd457f2811_8.subject) :=
  ⟨recorded_iff check_63bd457f2811_8 e, outcome_independent check_63bd457f2811_8 e f⟩
example : tests check_63bd457f2811_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三十二条（节选）　农民专业合作社从事种植、养殖以及农产品贮藏、初加工用水用电，执行农业生产用水用电价格标准。
地方治理明确措施的记录
-/
def check_a8884e08eb54_32 : Rule :=
  ⟨"农民专业合作社从事种植、养殖以及农产品贮藏、初加工用水用电，", ["执行"], "农业生产用水用电价格标准"⟩
theorem rule_a8884e08eb54_32 (e : Evidence) (f : String → Fact) :
    ((review check_a8884e08eb54_32 e).1 = .recorded ↔
      check_a8884e08eb54_32.verbs ≠ [] ∧ e.scope check_a8884e08eb54_32.context = .yes ∧
      e.sameSubject check_a8884e08eb54_32.subject = .yes ∧
      ∀ v ∈ check_a8884e08eb54_32.verbs, e.measure v check_a8884e08eb54_32.subject = .yes) ∧
    review check_a8884e08eb54_32 {e with outcome := f} = ((review check_a8884e08eb54_32 e).1, f check_a8884e08eb54_32.subject) :=
  ⟨recorded_iff check_a8884e08eb54_32 e, outcome_independent check_a8884e08eb54_32 e f⟩
example : tests check_a8884e08eb54_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二条（节选）　不设区的市、市辖区、县（以下简称县级）、乡、民族乡、镇（以下简称乡镇）人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_27c48bbf3fdd_2 : Rule :=
  ⟨"不设区的市、市辖区、县（以下简称县级）、乡、民族乡、镇（以下简称乡镇）人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_27c48bbf3fdd_2 (e : Evidence) (f : String → Fact) :
    ((review check_27c48bbf3fdd_2 e).1 = .recorded ↔
      check_27c48bbf3fdd_2.verbs ≠ [] ∧ e.scope check_27c48bbf3fdd_2.context = .yes ∧
      e.sameSubject check_27c48bbf3fdd_2.subject = .yes ∧
      ∀ v ∈ check_27c48bbf3fdd_2.verbs, e.measure v check_27c48bbf3fdd_2.subject = .yes) ∧
    review check_27c48bbf3fdd_2 {e with outcome := f} = ((review check_27c48bbf3fdd_2 e).1, f check_27c48bbf3fdd_2.subject) :=
  ⟨recorded_iff check_27c48bbf3fdd_2 e, outcome_independent check_27c48bbf3fdd_2 e f⟩
example : tests check_27c48bbf3fdd_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第六条（节选）　县级以上地方人民政府反走私综合治理机构，负责制定反走私综合治理工作规划，建立健全反走私督查工作机制，督促有关部门落实职责任务，协调处理有关问题，做好反走私综合治理的组织、指导、协调、监督和检查等工作。
地方治理明确措施的记录
-/
def check_3f50f37c1f6e_6 : Rule :=
  ⟨"县级以上地方人民政府反走私综合治理机构，负责", ["制定"], "反走私综合治理工作规划"⟩
theorem rule_3f50f37c1f6e_6 (e : Evidence) (f : String → Fact) :
    ((review check_3f50f37c1f6e_6 e).1 = .recorded ↔
      check_3f50f37c1f6e_6.verbs ≠ [] ∧ e.scope check_3f50f37c1f6e_6.context = .yes ∧
      e.sameSubject check_3f50f37c1f6e_6.subject = .yes ∧
      ∀ v ∈ check_3f50f37c1f6e_6.verbs, e.measure v check_3f50f37c1f6e_6.subject = .yes) ∧
    review check_3f50f37c1f6e_6 {e with outcome := f} = ((review check_3f50f37c1f6e_6 e).1, f check_3f50f37c1f6e_6.subject) :=
  ⟨recorded_iff check_3f50f37c1f6e_6 e, outcome_independent check_3f50f37c1f6e_6 e f⟩
example : tests check_3f50f37c1f6e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第二十一条（节选）　在涉重金属矿产资源开发活动集中的区域，执行重点行业重点重金属污染物特别排放限值。
地方治理明确措施的记录
-/
def check_6460a94dc013_21 : Rule :=
  ⟨"在涉重金属矿产资源开发活动集中的区域，", ["执行"], "重点行业重点重金属污染物特别排放限值"⟩
theorem rule_6460a94dc013_21 (e : Evidence) (f : String → Fact) :
    ((review check_6460a94dc013_21 e).1 = .recorded ↔
      check_6460a94dc013_21.verbs ≠ [] ∧ e.scope check_6460a94dc013_21.context = .yes ∧
      e.sameSubject check_6460a94dc013_21.subject = .yes ∧
      ∀ v ∈ check_6460a94dc013_21.verbs, e.measure v check_6460a94dc013_21.subject = .yes) ∧
    review check_6460a94dc013_21 {e with outcome := f} = ((review check_6460a94dc013_21 e).1, f check_6460a94dc013_21.subject) :=
  ⟨recorded_iff check_6460a94dc013_21 e, outcome_independent check_6460a94dc013_21 e f⟩
example : tests check_6460a94dc013_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第六条（节选）　尊重环卫工人及其劳动成果，改善其工作条件，保障作业安全，逐步提高劳动报酬和福利待遇，做好卫生保健和技术培训，维护合法权益。
地方治理明确措施的记录
-/
def check_d29a035b8004_6 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["尊重"], "环卫工人及其劳动成果"⟩
theorem rule_d29a035b8004_6 (e : Evidence) (f : String → Fact) :
    ((review check_d29a035b8004_6 e).1 = .recorded ↔
      check_d29a035b8004_6.verbs ≠ [] ∧ e.scope check_d29a035b8004_6.context = .yes ∧
      e.sameSubject check_d29a035b8004_6.subject = .yes ∧
      ∀ v ∈ check_d29a035b8004_6.verbs, e.measure v check_d29a035b8004_6.subject = .yes) ∧
    review check_d29a035b8004_6 {e with outcome := f} = ((review check_d29a035b8004_6 e).1, f check_d29a035b8004_6.subject) :=
  ⟨recorded_iff check_d29a035b8004_6 e, outcome_independent check_d29a035b8004_6 e f⟩
example : tests check_d29a035b8004_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第二条（节选）　工会是中国共产党领导的职工自愿结合的工人阶级群众组织，是中国共产党联系职工群众的桥梁和纽带，代表职工利益，依法维护职工的合法权益。
地方治理明确措施的记录
-/
def check_e6a3cf3b0c02_2 : Rule :=
  ⟨"工会是中国共产党领导的职工自愿结合的工人阶级群众组织，是中国共产党联系职工群众的桥梁和纽带，代表职工利益，依法", ["维护"], "职工的合法权益"⟩
theorem rule_e6a3cf3b0c02_2 (e : Evidence) (f : String → Fact) :
    ((review check_e6a3cf3b0c02_2 e).1 = .recorded ↔
      check_e6a3cf3b0c02_2.verbs ≠ [] ∧ e.scope check_e6a3cf3b0c02_2.context = .yes ∧
      e.sameSubject check_e6a3cf3b0c02_2.subject = .yes ∧
      ∀ v ∈ check_e6a3cf3b0c02_2.verbs, e.measure v check_e6a3cf3b0c02_2.subject = .yes) ∧
    review check_e6a3cf3b0c02_2 {e with outcome := f} = ((review check_e6a3cf3b0c02_2 e).1, f check_e6a3cf3b0c02_2.subject) :=
  ⟨recorded_iff check_e6a3cf3b0c02_2 e, outcome_independent check_e6a3cf3b0c02_2 e f⟩
example : tests check_e6a3cf3b0c02_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第七条（节选）　工会动员和组织劳动者积极参加经济社会建设，努力完成生产任务和工作任务，促进经济和社会事业发展。
地方治理明确措施的记录
-/
def check_e6a3cf3b0c02_7 : Rule :=
  ⟨"工会动员和组织劳动者积极参加经济社会建设，努力完成生产任务和工作任务，", ["促进"], "经济和社会事业发展"⟩
theorem rule_e6a3cf3b0c02_7 (e : Evidence) (f : String → Fact) :
    ((review check_e6a3cf3b0c02_7 e).1 = .recorded ↔
      check_e6a3cf3b0c02_7.verbs ≠ [] ∧ e.scope check_e6a3cf3b0c02_7.context = .yes ∧
      e.sameSubject check_e6a3cf3b0c02_7.subject = .yes ∧
      ∀ v ∈ check_e6a3cf3b0c02_7.verbs, e.measure v check_e6a3cf3b0c02_7.subject = .yes) ∧
    review check_e6a3cf3b0c02_7 {e with outcome := f} = ((review check_e6a3cf3b0c02_7 e).1, f check_e6a3cf3b0c02_7.subject) :=
  ⟨recorded_iff check_e6a3cf3b0c02_7 e, outcome_independent check_e6a3cf3b0c02_7 e f⟩
example : tests check_e6a3cf3b0c02_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第五条（节选）　乡镇(街道)、村(社区)配备残疾人联络员，负责联系辖区残疾人，建立工作档案，及时反映残疾人需求，做好残疾人服务工作，其工资或者工作补贴等待遇纳入当地财政预算。
地方治理明确措施的记录
-/
def check_1b7ae0a399a8_5 : Rule :=
  ⟨"乡镇(街道)、村(社区)配备残疾人联络员，负责联系辖区残疾人，", ["建立"], "工作档案"⟩
theorem rule_1b7ae0a399a8_5 (e : Evidence) (f : String → Fact) :
    ((review check_1b7ae0a399a8_5 e).1 = .recorded ↔
      check_1b7ae0a399a8_5.verbs ≠ [] ∧ e.scope check_1b7ae0a399a8_5.context = .yes ∧
      e.sameSubject check_1b7ae0a399a8_5.subject = .yes ∧
      ∀ v ∈ check_1b7ae0a399a8_5.verbs, e.measure v check_1b7ae0a399a8_5.subject = .yes) ∧
    review check_1b7ae0a399a8_5 {e with outcome := f} = ((review check_1b7ae0a399a8_5 e).1, f check_1b7ae0a399a8_5.subject) :=
  ⟨recorded_iff check_1b7ae0a399a8_5 e, outcome_independent check_1b7ae0a399a8_5 e f⟩
example : tests check_1b7ae0a399a8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第十条（节选）　稳定森林和野生动物类型自然保护区和森林公园、国有林场、国有林业采育场等国有单位的经营区，维护其合法权益。
地方治理明确措施的记录
-/
def check_16e65e9f344c_10 : Rule :=
  ⟨"稳定森林和野生动物类型自然保护区和森林公园、国有林场、国有林业采育场等国有单位的经营区，", ["维护"], "其合法权益"⟩
theorem rule_16e65e9f344c_10 (e : Evidence) (f : String → Fact) :
    ((review check_16e65e9f344c_10 e).1 = .recorded ↔
      check_16e65e9f344c_10.verbs ≠ [] ∧ e.scope check_16e65e9f344c_10.context = .yes ∧
      e.sameSubject check_16e65e9f344c_10.subject = .yes ∧
      ∀ v ∈ check_16e65e9f344c_10.verbs, e.measure v check_16e65e9f344c_10.subject = .yes) ∧
    review check_16e65e9f344c_10 {e with outcome := f} = ((review check_16e65e9f344c_10 e).1, f check_16e65e9f344c_10.subject) :=
  ⟨recorded_iff check_16e65e9f344c_10 e, outcome_independent check_16e65e9f344c_10 e f⟩
example : tests check_16e65e9f344c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第六条（节选）　全面推行河长制和湖长制，建立健全省、设区的市、县（市、区）、乡（镇、街道）河长和湖长责任体系，加强水资源保护的组织协调和监督，构建责任明确、协调有序、监管严格、保护有力的水资源保护和管理机制，实行水资源保护和管理责任审计、考核制度。
地方治理明确措施的记录
-/
def check_2cd644869775_6 : Rule :=
  ⟨"全面", ["推行"], "河长制和湖长制"⟩
theorem rule_2cd644869775_6 (e : Evidence) (f : String → Fact) :
    ((review check_2cd644869775_6 e).1 = .recorded ↔
      check_2cd644869775_6.verbs ≠ [] ∧ e.scope check_2cd644869775_6.context = .yes ∧
      e.sameSubject check_2cd644869775_6.subject = .yes ∧
      ∀ v ∈ check_2cd644869775_6.verbs, e.measure v check_2cd644869775_6.subject = .yes) ∧
    review check_2cd644869775_6 {e with outcome := f} = ((review check_2cd644869775_6 e).1, f check_2cd644869775_6.subject) :=
  ⟨recorded_iff check_2cd644869775_6 e, outcome_independent check_2cd644869775_6 e f⟩
example : tests check_2cd644869775_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第三十七条（节选）　上级人民政府定期对下级人民政府实施生态公益林建设与保护规划效果进行评价，评价结果作为保护和发展森林资源目标责任考核的内容。
地方治理明确措施的记录
-/
def check_f4396bc09c9d_37 : Rule :=
  ⟨"上级人民政府定期对下级人民政府", ["实施"], "生态公益林建设与保护规划效果进行评价"⟩
theorem rule_f4396bc09c9d_37 (e : Evidence) (f : String → Fact) :
    ((review check_f4396bc09c9d_37 e).1 = .recorded ↔
      check_f4396bc09c9d_37.verbs ≠ [] ∧ e.scope check_f4396bc09c9d_37.context = .yes ∧
      e.sameSubject check_f4396bc09c9d_37.subject = .yes ∧
      ∀ v ∈ check_f4396bc09c9d_37.verbs, e.measure v check_f4396bc09c9d_37.subject = .yes) ∧
    review check_f4396bc09c9d_37 {e with outcome := f} = ((review check_f4396bc09c9d_37 e).1, f check_f4396bc09c9d_37.subject) :=
  ⟨recorded_iff check_f4396bc09c9d_37 e, outcome_independent check_f4396bc09c9d_37 e f⟩
example : tests check_f4396bc09c9d_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
