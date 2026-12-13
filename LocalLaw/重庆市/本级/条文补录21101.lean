import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三条（节选）　常委会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_e4757f3902c2_3 : Rule :=
  ⟨"常委会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_e4757f3902c2_3 (e : Evidence) (f : String → Fact) :
    ((review check_e4757f3902c2_3 e).1 = .recorded ↔
      check_e4757f3902c2_3.verbs ≠ [] ∧ e.scope check_e4757f3902c2_3.context = .yes ∧
      e.sameSubject check_e4757f3902c2_3.subject = .yes ∧
      ∀ v ∈ check_e4757f3902c2_3.verbs, e.measure v check_e4757f3902c2_3.subject = .yes) ∧
    review check_e4757f3902c2_3 {e with outcome := f} = ((review check_e4757f3902c2_3 e).1, f check_e4757f3902c2_3.subject) :=
  ⟨recorded_iff check_e4757f3902c2_3 e, outcome_independent check_e4757f3902c2_3 e f⟩
example : tests check_e4757f3902c2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三条（节选）　围绕实现本市发展的目标和定位，实行面向世界、内外结合，经济领域为主、社会环境配套的开放方针，吸引和集聚国内外先进要素，培育先进生产力，建设内陆开放高地。
地方治理明确措施的记录
-/
def check_6021afe05ab6_3 : Rule :=
  ⟨"围绕实现本市发展的目标和定位，", ["实行"], "面向世界、内外结合"⟩
theorem rule_6021afe05ab6_3 (e : Evidence) (f : String → Fact) :
    ((review check_6021afe05ab6_3 e).1 = .recorded ↔
      check_6021afe05ab6_3.verbs ≠ [] ∧ e.scope check_6021afe05ab6_3.context = .yes ∧
      e.sameSubject check_6021afe05ab6_3.subject = .yes ∧
      ∀ v ∈ check_6021afe05ab6_3.verbs, e.measure v check_6021afe05ab6_3.subject = .yes) ∧
    review check_6021afe05ab6_3 {e with outcome := f} = ((review check_6021afe05ab6_3 e).1, f check_6021afe05ab6_3.subject) :=
  ⟨recorded_iff check_6021afe05ab6_3 e, outcome_independent check_6021afe05ab6_3 e f⟩
example : tests check_6021afe05ab6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第十三条（节选）　村农业技术综合服务站和配备的农民技术员在上级农业技术推广机构的指导下，宣传农业技术知识，落实农业技术推广措施，为农业劳动者提供产前、产中、产后技术服务。
地方治理明确措施的记录
-/
def check_103868b70616_13 : Rule :=
  ⟨"村农业技术综合服务站和配备的农民技术员在上级农业技术推广机构的指导下，", ["宣传"], "农业技术知识"⟩
theorem rule_103868b70616_13 (e : Evidence) (f : String → Fact) :
    ((review check_103868b70616_13 e).1 = .recorded ↔
      check_103868b70616_13.verbs ≠ [] ∧ e.scope check_103868b70616_13.context = .yes ∧
      e.sameSubject check_103868b70616_13.subject = .yes ∧
      ∀ v ∈ check_103868b70616_13.verbs, e.measure v check_103868b70616_13.subject = .yes) ∧
    review check_103868b70616_13 {e with outcome := f} = ((review check_103868b70616_13 e).1, f check_103868b70616_13.subject) :=
  ⟨recorded_iff check_103868b70616_13 e, outcome_independent check_103868b70616_13 e f⟩
example : tests check_103868b70616_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第二十四条（节选）　在自然灾害、事故灾难、公共卫生事件等突发事件中，执行救援、救护、救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利；
地方治理明确措施的记录
-/
def check_19c49ad7ff09_24 : Rule :=
  ⟨"在自然灾害、事故灾难、公共卫生事件等突发事件中，", ["执行"], "救援、救护、救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利"⟩
theorem rule_19c49ad7ff09_24 (e : Evidence) (f : String → Fact) :
    ((review check_19c49ad7ff09_24 e).1 = .recorded ↔
      check_19c49ad7ff09_24.verbs ≠ [] ∧ e.scope check_19c49ad7ff09_24.context = .yes ∧
      e.sameSubject check_19c49ad7ff09_24.subject = .yes ∧
      ∀ v ∈ check_19c49ad7ff09_24.verbs, e.measure v check_19c49ad7ff09_24.subject = .yes) ∧
    review check_19c49ad7ff09_24 {e with outcome := f} = ((review check_19c49ad7ff09_24 e).1, f check_19c49ad7ff09_24.subject) :=
  ⟨recorded_iff check_19c49ad7ff09_24 e, outcome_independent check_19c49ad7ff09_24 e f⟩
example : tests check_19c49ad7ff09_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第八条（节选）　本市加强与其他省、自治区、直辖市审计工作的交流合作，按照成渝地区双城经济圈建设等国家战略部署，建立区域审计合作机制，推动审计工作协作联动，共同促进政策措施落地和维护区域财政经济秩序。
地方治理明确措施的记录
-/
def check_81c1be8200d1_8 : Rule :=
  ⟨"本市加强与其他省、自治区、直辖市审计工作的交流合作，按照成渝地区双城经济圈建设等国家战略部署，建立区域审计合作机制，", ["推动"], "审计工作协作联动"⟩
theorem rule_81c1be8200d1_8 (e : Evidence) (f : String → Fact) :
    ((review check_81c1be8200d1_8 e).1 = .recorded ↔
      check_81c1be8200d1_8.verbs ≠ [] ∧ e.scope check_81c1be8200d1_8.context = .yes ∧
      e.sameSubject check_81c1be8200d1_8.subject = .yes ∧
      ∀ v ∈ check_81c1be8200d1_8.verbs, e.measure v check_81c1be8200d1_8.subject = .yes) ∧
    review check_81c1be8200d1_8 {e with outcome := f} = ((review check_81c1be8200d1_8 e).1, f check_81c1be8200d1_8.subject) :=
  ⟨recorded_iff check_81c1be8200d1_8 e, outcome_independent check_81c1be8200d1_8 e f⟩
example : tests check_81c1be8200d1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第七条（节选）　市、区县（自治县）人民代表大会及其常务委员会，乡、民族乡、镇人民代表大会及其主席团，在本行政区域内保证本办法的实施，保障村民依法行使自治权利。
地方治理明确措施的记录
-/
def check_8932e57a0540_7 : Rule :=
  ⟨"市、区县（自治县）人民代表大会及其常务委员会，乡、民族乡、镇人民代表大会及其主席团，在本行政区域内保证本办法的实施，", ["保障"], "村民依法行使自治权利"⟩
theorem rule_8932e57a0540_7 (e : Evidence) (f : String → Fact) :
    ((review check_8932e57a0540_7 e).1 = .recorded ↔
      check_8932e57a0540_7.verbs ≠ [] ∧ e.scope check_8932e57a0540_7.context = .yes ∧
      e.sameSubject check_8932e57a0540_7.subject = .yes ∧
      ∀ v ∈ check_8932e57a0540_7.verbs, e.measure v check_8932e57a0540_7.subject = .yes) ∧
    review check_8932e57a0540_7 {e with outcome := f} = ((review check_8932e57a0540_7 e).1, f check_8932e57a0540_7.subject) :=
  ⟨recorded_iff check_8932e57a0540_7 e, outcome_independent check_8932e57a0540_7 e f⟩
example : tests check_8932e57a0540_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十条（节选）　本市加强与其他省、自治区和直辖市档案工作的交流合作，重点围绕长江经济带发展、新时代西部大开发、成渝地区双城经济圈建设、西部陆海新通道建设等国家战略，建立跨区域档案工作协作机制，促进档案资源共享。
地方治理明确措施的记录
-/
def check_c2fc4ef72123_10 : Rule :=
  ⟨"本市加强与其他省、自治区和直辖市档案工作的交流合作，重点围绕长江经济带发展、新时代西部大开发、成渝地区双城经济圈建设、西部陆海新通道建设等国家战略，", ["建立"], "跨区域档案工作协作机制"⟩
theorem rule_c2fc4ef72123_10 (e : Evidence) (f : String → Fact) :
    ((review check_c2fc4ef72123_10 e).1 = .recorded ↔
      check_c2fc4ef72123_10.verbs ≠ [] ∧ e.scope check_c2fc4ef72123_10.context = .yes ∧
      e.sameSubject check_c2fc4ef72123_10.subject = .yes ∧
      ∀ v ∈ check_c2fc4ef72123_10.verbs, e.measure v check_c2fc4ef72123_10.subject = .yes) ∧
    review check_c2fc4ef72123_10 {e with outcome := f} = ((review check_c2fc4ef72123_10 e).1, f check_c2fc4ef72123_10.subject) :=
  ⟨recorded_iff check_c2fc4ef72123_10 e, outcome_independent check_c2fc4ef72123_10 e f⟩
example : tests check_c2fc4ef72123_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十一条（节选）　按照国家和本市规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，确定档案工作组织结构、职责分工，落实档案工作领导责任、管理责任、执行责任，健全单位主要负责人承担档案完整与安全第一责任人职责相关制度，依法健全档案管理制度。
地方治理明确措施的记录
-/
def check_c2fc4ef72123_11 : Rule :=
  ⟨"按照国家和本市规定应当形成档案的机关、团体、企业事业单位和其他组织，应当", ["建立"], "档案工作责任制"⟩
theorem rule_c2fc4ef72123_11 (e : Evidence) (f : String → Fact) :
    ((review check_c2fc4ef72123_11 e).1 = .recorded ↔
      check_c2fc4ef72123_11.verbs ≠ [] ∧ e.scope check_c2fc4ef72123_11.context = .yes ∧
      e.sameSubject check_c2fc4ef72123_11.subject = .yes ∧
      ∀ v ∈ check_c2fc4ef72123_11.verbs, e.measure v check_c2fc4ef72123_11.subject = .yes) ∧
    review check_c2fc4ef72123_11 {e with outcome := f} = ((review check_c2fc4ef72123_11 e).1, f check_c2fc4ef72123_11.subject) :=
  ⟨recorded_iff check_c2fc4ef72123_11 e, outcome_independent check_c2fc4ef72123_11 e f⟩
example : tests check_c2fc4ef72123_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第五条（节选）　本市加强与有关省、自治区、直辖市的矛盾纠纷多元化解工作协作，建立健全区域间矛盾纠纷联合化解机制，推进生态环境、金融等领域跨区域执法、司法协作，探索建立跨区域联合调解组织，推动矛盾纠纷联动化解。
地方治理明确措施的记录
-/
def check_1200e13e8daf_5 : Rule :=
  ⟨"本市加强与有关省、自治区、直辖市的矛盾纠纷多元化解工作协作，", ["建立"], "健全区域间矛盾纠纷联合化解机制"⟩
theorem rule_1200e13e8daf_5 (e : Evidence) (f : String → Fact) :
    ((review check_1200e13e8daf_5 e).1 = .recorded ↔
      check_1200e13e8daf_5.verbs ≠ [] ∧ e.scope check_1200e13e8daf_5.context = .yes ∧
      e.sameSubject check_1200e13e8daf_5.subject = .yes ∧
      ∀ v ∈ check_1200e13e8daf_5.verbs, e.measure v check_1200e13e8daf_5.subject = .yes) ∧
    review check_1200e13e8daf_5 {e with outcome := f} = ((review check_1200e13e8daf_5 e).1, f check_1200e13e8daf_5.subject) :=
  ⟨recorded_iff check_1200e13e8daf_5 e, outcome_independent check_1200e13e8daf_5 e f⟩
example : tests check_1200e13e8daf_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十七条（节选）　本市加强与其他省、自治区、直辖市的工作协作，推动社会保障卡在社会保障、医保费用结算、交通出行、旅游观光、文化体验等领域实现跨省通用。
地方治理明确措施的记录
-/
def check_c0ee4c4494de_17 : Rule :=
  ⟨"本市加强与其他省、自治区、直辖市的工作协作，", ["推动"], "社会保障卡在社会保障、医保费用结算、交通出行、旅游观光、文化体验等领域实现跨省通用"⟩
theorem rule_c0ee4c4494de_17 (e : Evidence) (f : String → Fact) :
    ((review check_c0ee4c4494de_17 e).1 = .recorded ↔
      check_c0ee4c4494de_17.verbs ≠ [] ∧ e.scope check_c0ee4c4494de_17.context = .yes ∧
      e.sameSubject check_c0ee4c4494de_17.subject = .yes ∧
      ∀ v ∈ check_c0ee4c4494de_17.verbs, e.measure v check_c0ee4c4494de_17.subject = .yes) ∧
    review check_c0ee4c4494de_17 {e with outcome := f} = ((review check_c0ee4c4494de_17 e).1, f check_c0ee4c4494de_17.subject) :=
  ⟨recorded_iff check_c0ee4c4494de_17 e, outcome_independent check_c0ee4c4494de_17 e f⟩
example : tests check_c0ee4c4494de_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十条（节选）　上级人民政府定期对下级人民政府进行政务诚信监督检查，实施以政务履约和守诺情况为主要内容的政务诚信考核评价，并将考评结果作为对下级人民政府绩效考核的重要内容。
地方治理明确措施的记录
-/
def check_380fb232551f_10 : Rule :=
  ⟨"上级人民政府定期对下级人民政府进行政务诚信监督检查，", ["实施"], "以政务履约和守诺情况为主要内容的政务诚信考核评价"⟩
theorem rule_380fb232551f_10 (e : Evidence) (f : String → Fact) :
    ((review check_380fb232551f_10 e).1 = .recorded ↔
      check_380fb232551f_10.verbs ≠ [] ∧ e.scope check_380fb232551f_10.context = .yes ∧
      e.sameSubject check_380fb232551f_10.subject = .yes ∧
      ∀ v ∈ check_380fb232551f_10.verbs, e.measure v check_380fb232551f_10.subject = .yes) ∧
    review check_380fb232551f_10 {e with outcome := f} = ((review check_380fb232551f_10 e).1, f check_380fb232551f_10.subject) :=
  ⟨recorded_iff check_380fb232551f_10 e, outcome_independent check_380fb232551f_10 e f⟩
example : tests check_380fb232551f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第二条（节选）　科协是科学技术工作者的群众组织，代表科学技术工作者合法权益的人民团体，联系科学技术工作者的桥梁和纽带，发展科学技术事业的重要社会力量。
地方治理明确措施的记录
-/
def check_0f5af2aa51fa_2 : Rule :=
  ⟨"科协是科学技术工作者的群众组织，代表科学技术工作者合法权益的人民团体，联系科学技术工作者的桥梁和纽带，", ["发展"], "科学技术事业的重要社会力量"⟩
theorem rule_0f5af2aa51fa_2 (e : Evidence) (f : String → Fact) :
    ((review check_0f5af2aa51fa_2 e).1 = .recorded ↔
      check_0f5af2aa51fa_2.verbs ≠ [] ∧ e.scope check_0f5af2aa51fa_2.context = .yes ∧
      e.sameSubject check_0f5af2aa51fa_2.subject = .yes ∧
      ∀ v ∈ check_0f5af2aa51fa_2.verbs, e.measure v check_0f5af2aa51fa_2.subject = .yes) ∧
    review check_0f5af2aa51fa_2 {e with outcome := f} = ((review check_0f5af2aa51fa_2 e).1, f check_0f5af2aa51fa_2.subject) :=
  ⟨recorded_iff check_0f5af2aa51fa_2 e, outcome_independent check_0f5af2aa51fa_2 e f⟩
example : tests check_0f5af2aa51fa_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十条（节选）　科协、学会可依法建立科技事业组织和咨询服务组织，由同级科协、学会管理。
地方治理明确措施的记录
-/
def check_0f5af2aa51fa_10 : Rule :=
  ⟨"科协、学会可依法", ["建立"], "科技事业组织和咨询服务组织"⟩
theorem rule_0f5af2aa51fa_10 (e : Evidence) (f : String → Fact) :
    ((review check_0f5af2aa51fa_10 e).1 = .recorded ↔
      check_0f5af2aa51fa_10.verbs ≠ [] ∧ e.scope check_0f5af2aa51fa_10.context = .yes ∧
      e.sameSubject check_0f5af2aa51fa_10.subject = .yes ∧
      ∀ v ∈ check_0f5af2aa51fa_10.verbs, e.measure v check_0f5af2aa51fa_10.subject = .yes) ∧
    review check_0f5af2aa51fa_10 {e with outcome := f} = ((review check_0f5af2aa51fa_10 e).1, f check_0f5af2aa51fa_10.subject) :=
  ⟨recorded_iff check_0f5af2aa51fa_10 e, outcome_independent check_0f5af2aa51fa_10 e f⟩
example : tests check_0f5af2aa51fa_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第二十一条（节选）　切实加强绿化的管护工作。
地方治理明确措施的记录
-/
def check_6a51f6bb66ea_21 : Rule :=
  ⟨"切实", ["加强"], "绿化的管护工作"⟩
theorem rule_6a51f6bb66ea_21 (e : Evidence) (f : String → Fact) :
    ((review check_6a51f6bb66ea_21 e).1 = .recorded ↔
      check_6a51f6bb66ea_21.verbs ≠ [] ∧ e.scope check_6a51f6bb66ea_21.context = .yes ∧
      e.sameSubject check_6a51f6bb66ea_21.subject = .yes ∧
      ∀ v ∈ check_6a51f6bb66ea_21.verbs, e.measure v check_6a51f6bb66ea_21.subject = .yes) ∧
    review check_6a51f6bb66ea_21 {e with outcome := f} = ((review check_6a51f6bb66ea_21 e).1, f check_6a51f6bb66ea_21.subject) :=
  ⟨recorded_iff check_6a51f6bb66ea_21 e, outcome_independent check_6a51f6bb66ea_21 e f⟩
example : tests check_6a51f6bb66ea_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十七条（节选）　本市建立与毗邻省船舶污染防治协作机制，协商解决船舶污染防治重大事项，促进省际船舶污染防治联防联控。
地方治理明确措施的记录
-/
def check_f2ca92bce3e8_27 : Rule :=
  ⟨"本市建立与毗邻省船舶污染防治协作机制，协商解决船舶污染防治重大事项，", ["促进"], "省际船舶污染防治联防联控"⟩
theorem rule_f2ca92bce3e8_27 (e : Evidence) (f : String → Fact) :
    ((review check_f2ca92bce3e8_27 e).1 = .recorded ↔
      check_f2ca92bce3e8_27.verbs ≠ [] ∧ e.scope check_f2ca92bce3e8_27.context = .yes ∧
      e.sameSubject check_f2ca92bce3e8_27.subject = .yes ∧
      ∀ v ∈ check_f2ca92bce3e8_27.verbs, e.measure v check_f2ca92bce3e8_27.subject = .yes) ∧
    review check_f2ca92bce3e8_27 {e with outcome := f} = ((review check_f2ca92bce3e8_27 e).1, f check_f2ca92bce3e8_27.subject) :=
  ⟨recorded_iff check_f2ca92bce3e8_27 e, outcome_independent check_f2ca92bce3e8_27 e f⟩
example : tests check_f2ca92bce3e8_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第九条（节选）　家蚕品种的选育应立足本市自然条件，适应商品生产发展的需要，培育优质、高产、高效的蚕品种。
地方治理明确措施的记录
-/
def check_bc4b0a915e8e_9 : Rule :=
  ⟨"家蚕品种的选育应立足本市自然条件，适应商品生产发展的需要，", ["培育"], "优质、高产、高效的蚕品种"⟩
theorem rule_bc4b0a915e8e_9 (e : Evidence) (f : String → Fact) :
    ((review check_bc4b0a915e8e_9 e).1 = .recorded ↔
      check_bc4b0a915e8e_9.verbs ≠ [] ∧ e.scope check_bc4b0a915e8e_9.context = .yes ∧
      e.sameSubject check_bc4b0a915e8e_9.subject = .yes ∧
      ∀ v ∈ check_bc4b0a915e8e_9.verbs, e.measure v check_bc4b0a915e8e_9.subject = .yes) ∧
    review check_bc4b0a915e8e_9 {e with outcome := f} = ((review check_bc4b0a915e8e_9 e).1, f check_bc4b0a915e8e_9.subject) :=
  ⟨recorded_iff check_bc4b0a915e8e_9 e, outcome_independent check_bc4b0a915e8e_9 e f⟩
example : tests check_bc4b0a915e8e_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第六条（节选）　市、区县（自治县）红十字会依法参与、推动遗体和人体器官捐献工作，开展遗体和人体器官捐献的宣传动员、捐献登记、捐献见证、捐献颁证、缅怀纪念、人道关怀等工作，加强人体器官捐献组织网络、协调员队伍的建设和管理。
地方治理明确措施的记录
-/
def check_68808a260b78_6 : Rule :=
  ⟨"市、区县（自治县）红十字会依法参与、推动遗体和人体器官捐献工作，", ["开展"], "遗体和人体器官捐献的宣传动员、捐献登记、捐献见证、捐献颁证、缅怀纪念、人道关怀等工作"⟩
theorem rule_68808a260b78_6 (e : Evidence) (f : String → Fact) :
    ((review check_68808a260b78_6 e).1 = .recorded ↔
      check_68808a260b78_6.verbs ≠ [] ∧ e.scope check_68808a260b78_6.context = .yes ∧
      e.sameSubject check_68808a260b78_6.subject = .yes ∧
      ∀ v ∈ check_68808a260b78_6.verbs, e.measure v check_68808a260b78_6.subject = .yes) ∧
    review check_68808a260b78_6 {e with outcome := f} = ((review check_68808a260b78_6 e).1, f check_68808a260b78_6.subject) :=
  ⟨recorded_iff check_68808a260b78_6 e, outcome_independent check_68808a260b78_6 e f⟩
example : tests check_68808a260b78_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第三十七条（节选）　捐献执行人、人体器官捐献协调员、医务人员依法开展遗体和人体器官捐献工作，其合法权益受法律保护。
地方治理明确措施的记录
-/
def check_68808a260b78_37 : Rule :=
  ⟨"捐献执行人、人体器官捐献协调员、医务人员依法", ["开展"], "遗体和人体器官捐献工作"⟩
theorem rule_68808a260b78_37 (e : Evidence) (f : String → Fact) :
    ((review check_68808a260b78_37 e).1 = .recorded ↔
      check_68808a260b78_37.verbs ≠ [] ∧ e.scope check_68808a260b78_37.context = .yes ∧
      e.sameSubject check_68808a260b78_37.subject = .yes ∧
      ∀ v ∈ check_68808a260b78_37.verbs, e.measure v check_68808a260b78_37.subject = .yes) ∧
    review check_68808a260b78_37 {e with outcome := f} = ((review check_68808a260b78_37 e).1, f check_68808a260b78_37.subject) :=
  ⟨recorded_iff check_68808a260b78_37 e, outcome_independent check_68808a260b78_37 e f⟩
example : tests check_68808a260b78_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
