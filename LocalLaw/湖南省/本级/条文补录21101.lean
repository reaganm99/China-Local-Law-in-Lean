import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十一条（节选）　利用国际国内两个市场、两种资源，加强系统集成创新，重点打造形成工程机械、先进轨道交通装备、航空航天装备和信创产业、先进材料、新能源等先进制造业集群。
地方治理明确措施的记录
-/
def check_d2f6b02d9abf_31 : Rule :=
  ⟨"利用国际国内两个市场、两种资源，", ["加强"], "系统集成创新"⟩
theorem rule_d2f6b02d9abf_31 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_31 e).1 = .recorded ↔
      check_d2f6b02d9abf_31.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_31.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_31.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_31.verbs, e.measure v check_d2f6b02d9abf_31.subject = .yes) ∧
    review check_d2f6b02d9abf_31 {e with outcome := f} = ((review check_d2f6b02d9abf_31 e).1, f check_d2f6b02d9abf_31.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_31 e, outcome_independent check_d2f6b02d9abf_31 e f⟩
example : tests check_d2f6b02d9abf_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三条（节选）　县级以下人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_27397d0c188a_3 : Rule :=
  ⟨"县级以下人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_27397d0c188a_3 (e : Evidence) (f : String → Fact) :
    ((review check_27397d0c188a_3 e).1 = .recorded ↔
      check_27397d0c188a_3.verbs ≠ [] ∧ e.scope check_27397d0c188a_3.context = .yes ∧
      e.sameSubject check_27397d0c188a_3.subject = .yes ∧
      ∀ v ∈ check_27397d0c188a_3.verbs, e.measure v check_27397d0c188a_3.subject = .yes) ∧
    review check_27397d0c188a_3 {e with outcome := f} = ((review check_27397d0c188a_3 e).1, f check_27397d0c188a_3.subject) :=
  ⟨recorded_iff check_27397d0c188a_3 e, outcome_independent check_27397d0c188a_3 e f⟩
example : tests check_27397d0c188a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第二十条（节选）　省人民政府设立徐特立教育奖，县级以上人民政府设立教师奖励基金，奖励有突出贡献的教师。
地方治理明确措施的记录
-/
def check_971b2ff5f8e6_20 : Rule :=
  ⟨"省人民政府", ["设立"], "徐特立教育奖"⟩
theorem rule_971b2ff5f8e6_20 (e : Evidence) (f : String → Fact) :
    ((review check_971b2ff5f8e6_20 e).1 = .recorded ↔
      check_971b2ff5f8e6_20.verbs ≠ [] ∧ e.scope check_971b2ff5f8e6_20.context = .yes ∧
      e.sameSubject check_971b2ff5f8e6_20.subject = .yes ∧
      ∀ v ∈ check_971b2ff5f8e6_20.verbs, e.measure v check_971b2ff5f8e6_20.subject = .yes) ∧
    review check_971b2ff5f8e6_20 {e with outcome := f} = ((review check_971b2ff5f8e6_20 e).1, f check_971b2ff5f8e6_20.subject) :=
  ⟨recorded_iff check_971b2ff5f8e6_20 e, outcome_independent check_971b2ff5f8e6_20 e f⟩
example : tests check_971b2ff5f8e6_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第二条（节选）　法治宣传教育的基本任务是宣传贯彻习近平法治思想和以宪法为核心的中国特色社会主义法律体系，弘扬社会主义核心价值观，加强社会主义法治文化建设，提升全民法治素养和社会治理法治化水平，形成全社会尊法学法守法用法的良好氛围，夯实全面依法治省的社会基础。
地方治理明确措施的记录
-/
def check_2eaf0377d442_2 : Rule :=
  ⟨"法治宣传教育的基本任务是宣传贯彻习近平法治思想和以宪法为核心的中国特色社会主义法律体系，", ["弘扬"], "社会主义核心价值观"⟩
theorem rule_2eaf0377d442_2 (e : Evidence) (f : String → Fact) :
    ((review check_2eaf0377d442_2 e).1 = .recorded ↔
      check_2eaf0377d442_2.verbs ≠ [] ∧ e.scope check_2eaf0377d442_2.context = .yes ∧
      e.sameSubject check_2eaf0377d442_2.subject = .yes ∧
      ∀ v ∈ check_2eaf0377d442_2.verbs, e.measure v check_2eaf0377d442_2.subject = .yes) ∧
    review check_2eaf0377d442_2 {e with outcome := f} = ((review check_2eaf0377d442_2 e).1, f check_2eaf0377d442_2.subject) :=
  ⟨recorded_iff check_2eaf0377d442_2 e, outcome_independent check_2eaf0377d442_2 e f⟩
example : tests check_2eaf0377d442_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第四条（节选）　科协团结和动员科学技术工作者贯彻执行国家科学技术工作基本方针和有关政策，实施科教兴湘和可持续发展战略，开展学术交流、科学普及、科学论证和科技咨询等工作，促进科学技术的繁荣和发展。
地方治理明确措施的记录
-/
def check_fd3023166bb4_4 : Rule :=
  ⟨"科协团结和动员科学技术工作者贯彻执行国家科学技术工作基本方针和有关政策，", ["实施"], "科教兴湘和可持续发展战略"⟩
theorem rule_fd3023166bb4_4 (e : Evidence) (f : String → Fact) :
    ((review check_fd3023166bb4_4 e).1 = .recorded ↔
      check_fd3023166bb4_4.verbs ≠ [] ∧ e.scope check_fd3023166bb4_4.context = .yes ∧
      e.sameSubject check_fd3023166bb4_4.subject = .yes ∧
      ∀ v ∈ check_fd3023166bb4_4.verbs, e.measure v check_fd3023166bb4_4.subject = .yes) ∧
    review check_fd3023166bb4_4 {e with outcome := f} = ((review check_fd3023166bb4_4 e).1, f check_fd3023166bb4_4.subject) :=
  ⟨recorded_iff check_fd3023166bb4_4 e, outcome_independent check_fd3023166bb4_4 e f⟩
example : tests check_fd3023166bb4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十条（节选）　在绿心严格水资源、水环境、水生态保护与治理，保护与修复水源涵养区和生态缓冲带，保障河湖生态流量。
地方治理明确措施的记录
-/
def check_a82c2c0dc2e1_10 : Rule :=
  ⟨"在绿心严格水资源、水环境、水生态保护与治理，保护与修复水源涵养区和生态缓冲带，", ["保障"], "河湖生态流量"⟩
theorem rule_a82c2c0dc2e1_10 (e : Evidence) (f : String → Fact) :
    ((review check_a82c2c0dc2e1_10 e).1 = .recorded ↔
      check_a82c2c0dc2e1_10.verbs ≠ [] ∧ e.scope check_a82c2c0dc2e1_10.context = .yes ∧
      e.sameSubject check_a82c2c0dc2e1_10.subject = .yes ∧
      ∀ v ∈ check_a82c2c0dc2e1_10.verbs, e.measure v check_a82c2c0dc2e1_10.subject = .yes) ∧
    review check_a82c2c0dc2e1_10 {e with outcome := f} = ((review check_a82c2c0dc2e1_10 e).1, f check_a82c2c0dc2e1_10.subject) :=
  ⟨recorded_iff check_a82c2c0dc2e1_10 e, outcome_independent check_a82c2c0dc2e1_10 e f⟩
example : tests check_a82c2c0dc2e1_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第三十六条（节选）　县级以上人民代表大会常务委员会听取和审议审计工作报告后，人民代表大会财政经济委员会、常务委员会预算工作委员会根据本级人民代表大会常务委员会有关决议和审议意见的要求，结合审计查出问题性质、资金规模和以往整改情况等，提出跟踪监督工作方案，确定跟踪监督突出问题及其整改的责任部门、单位，经主任会议通过后，组织开展跟踪监督。
地方治理明确措施的记录
-/
def check_7f6c61f49d03_36 : Rule :=
  ⟨"县级以上人民代表大会常务委员会听取和审议审计工作报告后，人民代表大会财政经济委员会、常务委员会预算工作委员会根据本级人民代表大会常务委员会有关决议和审议意见的要求，结合审计查出问题性质、资金规模和以往整改情况等，提出跟踪监督工作方案，确定跟踪监督突出问题及其整改的责任部门、单位，经主任会议通过后，", ["组织开展"], "跟踪监督"⟩
theorem rule_7f6c61f49d03_36 (e : Evidence) (f : String → Fact) :
    ((review check_7f6c61f49d03_36 e).1 = .recorded ↔
      check_7f6c61f49d03_36.verbs ≠ [] ∧ e.scope check_7f6c61f49d03_36.context = .yes ∧
      e.sameSubject check_7f6c61f49d03_36.subject = .yes ∧
      ∀ v ∈ check_7f6c61f49d03_36.verbs, e.measure v check_7f6c61f49d03_36.subject = .yes) ∧
    review check_7f6c61f49d03_36 {e with outcome := f} = ((review check_7f6c61f49d03_36 e).1, f check_7f6c61f49d03_36.subject) :=
  ⟨recorded_iff check_7f6c61f49d03_36 e, outcome_independent check_7f6c61f49d03_36 e f⟩
example : tests check_7f6c61f49d03_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
