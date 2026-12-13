import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十八条（节选）　市和区、县人民政府及有关部门运用政府采购政策，支持示范区创新创业主体的自主创新活动；
制度和政策行动的记录与成效分核
-/
def check_735b9808b856_28 : Rule :=
  ⟨"市和区、县人民政府及有关部门运用政府采购政策，", ["支持"], "示范区创新创业主体的自主创新活动"⟩
theorem rule_735b9808b856_28 (e : Evidence) (f : String → Fact) :
    ((review check_735b9808b856_28 e).1 = .recorded ↔
      check_735b9808b856_28.verbs ≠ [] ∧ e.scope check_735b9808b856_28.context = .yes ∧
      e.sameSubject check_735b9808b856_28.subject = .yes ∧
      ∀ v ∈ check_735b9808b856_28.verbs, e.measure v check_735b9808b856_28.subject = .yes) ∧
    review check_735b9808b856_28 {e with outcome := f} = ((review check_735b9808b856_28 e).1, f check_735b9808b856_28.subject) :=
  ⟨recorded_iff check_735b9808b856_28 e, outcome_independent check_735b9808b856_28 e f⟩
example : tests check_735b9808b856_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第七条（节选）　北京中轴线保护实施可持续旅游管理措施，依法加强工程建设管理，建立北京中轴线遗产资源调查和保护监测报告制度，组织社区居民参与北京中轴线保护、利用和管理。
制度和政策行动的记录与成效分核
-/
def check_b7cac74d8305_7 : Rule :=
  ⟨"北京中轴线保护实施可持续旅游管理措施，依法", ["加强"], "工程建设管理，建立北京中轴线遗产资源调查和保护监测报告制度，组织社区居民参与北京中轴线保护、利用和管理"⟩
theorem rule_b7cac74d8305_7 (e : Evidence) (f : String → Fact) :
    ((review check_b7cac74d8305_7 e).1 = .recorded ↔
      check_b7cac74d8305_7.verbs ≠ [] ∧ e.scope check_b7cac74d8305_7.context = .yes ∧
      e.sameSubject check_b7cac74d8305_7.subject = .yes ∧
      ∀ v ∈ check_b7cac74d8305_7.verbs, e.measure v check_b7cac74d8305_7.subject = .yes) ∧
    review check_b7cac74d8305_7 {e with outcome := f} = ((review check_b7cac74d8305_7 e).1, f check_b7cac74d8305_7.subject) :=
  ⟨recorded_iff check_b7cac74d8305_7 e, outcome_independent check_b7cac74d8305_7 e f⟩
example : tests check_b7cac74d8305_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第七十四条（节选）　建设以研发创新为特色的综合保税区，推动保税研发设计等产业在区内集聚发展。
制度和政策行动的记录与成效分核
-/
def check_a06ed38236a5_74 : Rule :=
  ⟨"建设以研发创新为特色的综合保税区，", ["推动"], "保税研发设计等产业在区内集聚发展"⟩
theorem rule_a06ed38236a5_74 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_74 e).1 = .recorded ↔
      check_a06ed38236a5_74.verbs ≠ [] ∧ e.scope check_a06ed38236a5_74.context = .yes ∧
      e.sameSubject check_a06ed38236a5_74.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_74.verbs, e.measure v check_a06ed38236a5_74.subject = .yes) ∧
    review check_a06ed38236a5_74 {e with outcome := f} = ((review check_a06ed38236a5_74 e).1, f check_a06ed38236a5_74.subject) :=
  ⟨recorded_iff check_a06ed38236a5_74 e, outcome_independent check_a06ed38236a5_74 e f⟩
example : tests check_a06ed38236a5_74 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三条（节选）　城市副中心建设发展坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，践行人民城市理念，统筹推进“五位一体”总体布局，协调推进“四个全面”战略布局，贯彻创新、协调、绿色、开放、共享的发展理念，统筹发展与安全。
制度和政策行动的记录与成效分核
-/
def check_a6bfe7439702_3 : Rule :=
  ⟨"城市副中心建设发展", ["坚持"], "中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，践行人民城市理念，统筹推进“五位一体”总体布局，协调推进“四个全面”战略布局，贯彻创新、协调、绿色、开放、共享的发展理念，统筹发展与安全"⟩
theorem rule_a6bfe7439702_3 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_3 e).1 = .recorded ↔
      check_a6bfe7439702_3.verbs ≠ [] ∧ e.scope check_a6bfe7439702_3.context = .yes ∧
      e.sameSubject check_a6bfe7439702_3.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_3.verbs, e.measure v check_a6bfe7439702_3.subject = .yes) ∧
    review check_a6bfe7439702_3 {e with outcome := f} = ((review check_a6bfe7439702_3 e).1, f check_a6bfe7439702_3.subject) :=
  ⟨recorded_iff check_a6bfe7439702_3 e, outcome_independent check_a6bfe7439702_3 e f⟩
example : tests check_a6bfe7439702_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第九条（节选）　城市副中心建设发展实行严格的规划管控和战略留白，稳中求进，系统、接续推进，不断提升城市发展能级、规划建设治理水平、宜业宜居水平、历史文化保护传承水平和生态环境质量。
制度和政策行动的记录与成效分核
-/
def check_a6bfe7439702_9 : Rule :=
  ⟨"城市副中心建设发展", ["实行"], "严格的规划管控和战略留白，稳中求进，系统、接续推进，不断提升城市发展能级、规划建设治理水平、宜业宜居水平、历史文化保护传承水平和生态环境质量"⟩
theorem rule_a6bfe7439702_9 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_9 e).1 = .recorded ↔
      check_a6bfe7439702_9.verbs ≠ [] ∧ e.scope check_a6bfe7439702_9.context = .yes ∧
      e.sameSubject check_a6bfe7439702_9.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_9.verbs, e.measure v check_a6bfe7439702_9.subject = .yes) ∧
    review check_a6bfe7439702_9 {e with outcome := f} = ((review check_a6bfe7439702_9 e).1, f check_a6bfe7439702_9.subject) :=
  ⟨recorded_iff check_a6bfe7439702_9 e, outcome_independent check_a6bfe7439702_9 e f⟩
example : tests check_a6bfe7439702_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二条（节选）　本市乡村振兴促进工作坚持党委统一领导，健全市负总责、区和乡镇抓落实的工作机制，实行乡村振兴责任制。
制度和政策行动的记录与成效分核
-/
def check_9233738b5baf_2 : Rule :=
  ⟨"本市乡村振兴促进工作", ["坚持"], "党委统一领导，健全市负总责、区和乡镇抓落实的工作机制，实行乡村振兴责任制"⟩
theorem rule_9233738b5baf_2 (e : Evidence) (f : String → Fact) :
    ((review check_9233738b5baf_2 e).1 = .recorded ↔
      check_9233738b5baf_2.verbs ≠ [] ∧ e.scope check_9233738b5baf_2.context = .yes ∧
      e.sameSubject check_9233738b5baf_2.subject = .yes ∧
      ∀ v ∈ check_9233738b5baf_2.verbs, e.measure v check_9233738b5baf_2.subject = .yes) ∧
    review check_9233738b5baf_2 {e with outcome := f} = ((review check_9233738b5baf_2 e).1, f check_9233738b5baf_2.subject) :=
  ⟨recorded_iff check_9233738b5baf_2 e, outcome_independent check_9233738b5baf_2 e f⟩
example : tests check_9233738b5baf_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第十五条（节选）　公民有生育的权利，也有依法实行计划生育的义务，夫妻双方在实行计划生育中负有共同的责任。
制度和政策行动的记录与成效分核
-/
def check_5640cfd8d364_15 : Rule :=
  ⟨"公民有生育的权利，也有依法", ["实行"], "计划生育的义务，夫妻双方在实行计划生育中负有共同的责任"⟩
theorem rule_5640cfd8d364_15 (e : Evidence) (f : String → Fact) :
    ((review check_5640cfd8d364_15 e).1 = .recorded ↔
      check_5640cfd8d364_15.verbs ≠ [] ∧ e.scope check_5640cfd8d364_15.context = .yes ∧
      e.sameSubject check_5640cfd8d364_15.subject = .yes ∧
      ∀ v ∈ check_5640cfd8d364_15.verbs, e.measure v check_5640cfd8d364_15.subject = .yes) ∧
    review check_5640cfd8d364_15 {e with outcome := f} = ((review check_5640cfd8d364_15 e).1, f check_5640cfd8d364_15.subject) :=
  ⟨recorded_iff check_5640cfd8d364_15 e, outcome_independent check_5640cfd8d364_15 e f⟩
example : tests check_5640cfd8d364_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第二十六条（节选）　本市各级人民政府对农村实行计划生育的家庭发展经济，给予资金、技术、培训等方面的支持和优惠；
制度和政策行动的记录与成效分核
-/
def check_5640cfd8d364_26 : Rule :=
  ⟨"本市各级人民政府对农村", ["实行"], "计划生育的家庭发展经济，给予资金、技术、培训等方面的支持和优惠"⟩
theorem rule_5640cfd8d364_26 (e : Evidence) (f : String → Fact) :
    ((review check_5640cfd8d364_26 e).1 = .recorded ↔
      check_5640cfd8d364_26.verbs ≠ [] ∧ e.scope check_5640cfd8d364_26.context = .yes ∧
      e.sameSubject check_5640cfd8d364_26.subject = .yes ∧
      ∀ v ∈ check_5640cfd8d364_26.verbs, e.measure v check_5640cfd8d364_26.subject = .yes) ∧
    review check_5640cfd8d364_26 {e with outcome := f} = ((review check_5640cfd8d364_26 e).1, f check_5640cfd8d364_26.subject) :=
  ⟨recorded_iff check_5640cfd8d364_26 e, outcome_independent check_5640cfd8d364_26 e f⟩
example : tests check_5640cfd8d364_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第三十五条（节选）　实行计划生育的育龄夫妻免费享受国家规定的基本项目的计划生育技术服务。
制度和政策行动的记录与成效分核
-/
def check_5640cfd8d364_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育的育龄夫妻免费享受国家规定的基本项目的计划生育技术服务"⟩
theorem rule_5640cfd8d364_35 (e : Evidence) (f : String → Fact) :
    ((review check_5640cfd8d364_35 e).1 = .recorded ↔
      check_5640cfd8d364_35.verbs ≠ [] ∧ e.scope check_5640cfd8d364_35.context = .yes ∧
      e.sameSubject check_5640cfd8d364_35.subject = .yes ∧
      ∀ v ∈ check_5640cfd8d364_35.verbs, e.measure v check_5640cfd8d364_35.subject = .yes) ∧
    review check_5640cfd8d364_35 {e with outcome := f} = ((review check_5640cfd8d364_35 e).1, f check_5640cfd8d364_35.subject) :=
  ⟨recorded_iff check_5640cfd8d364_35 e, outcome_independent check_5640cfd8d364_35 e f⟩
example : tests check_5640cfd8d364_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十四条（节选）　常务委员会运用现代化信息技术，推进会议文件资料电子化，提高会议的信息化水平和常务委员会组成人员履职的便利化水平。
制度和政策行动的记录与成效分核
-/
def check_69b9fa6a7fff_14 : Rule :=
  ⟨"常务委员会运用现代化信息技术，", ["推进"], "会议文件资料电子化，提高会议的信息化水平和常务委员会组成人员履职的便利化水平"⟩
theorem rule_69b9fa6a7fff_14 (e : Evidence) (f : String → Fact) :
    ((review check_69b9fa6a7fff_14 e).1 = .recorded ↔
      check_69b9fa6a7fff_14.verbs ≠ [] ∧ e.scope check_69b9fa6a7fff_14.context = .yes ∧
      e.sameSubject check_69b9fa6a7fff_14.subject = .yes ∧
      ∀ v ∈ check_69b9fa6a7fff_14.verbs, e.measure v check_69b9fa6a7fff_14.subject = .yes) ∧
    review check_69b9fa6a7fff_14 {e with outcome := f} = ((review check_69b9fa6a7fff_14 e).1, f check_69b9fa6a7fff_14.subject) :=
  ⟨recorded_iff check_69b9fa6a7fff_14 e, outcome_independent check_69b9fa6a7fff_14 e f⟩
example : tests check_69b9fa6a7fff_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二十条（节选）　本市在风险可控的前提下，探索建立不动产、股权等作为信托财产的信托财产登记及相关配套机制。
制度和政策行动的记录与成效分核
-/
def check_00d0640f5c72_20 : Rule :=
  ⟨"本市在风险可控的前提下，", ["探索"], "建立不动产、股权等作为信托财产的信托财产登记及相关配套机制"⟩
theorem rule_00d0640f5c72_20 (e : Evidence) (f : String → Fact) :
    ((review check_00d0640f5c72_20 e).1 = .recorded ↔
      check_00d0640f5c72_20.verbs ≠ [] ∧ e.scope check_00d0640f5c72_20.context = .yes ∧
      e.sameSubject check_00d0640f5c72_20.subject = .yes ∧
      ∀ v ∈ check_00d0640f5c72_20.verbs, e.measure v check_00d0640f5c72_20.subject = .yes) ∧
    review check_00d0640f5c72_20 {e with outcome := f} = ((review check_00d0640f5c72_20 e).1, f check_00d0640f5c72_20.subject) :=
  ⟨recorded_iff check_00d0640f5c72_20 e, outcome_independent check_00d0640f5c72_20 e f⟩
example : tests check_00d0640f5c72_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五条（节选）　本市多渠道增加租赁住房供给，鼓励通过新增或者利用已有用地专门建设租赁住房、在新建商品住房项目中配建租赁住房、将非居住存量房屋按照规定改建为租赁住房、将符合条件的闲置住房出租等方式实施。
制度和政策行动的记录与成效分核
-/
def check_22d355d9b812_5 : Rule :=
  ⟨"本市多渠道增加租赁住房供给，", ["鼓励"], "通过新增或者利用已有用地专门建设租赁住房、在新建商品住房项目中配建租赁住房、将非居住存量房屋按照规定改建为租赁住房、将符合条件的闲置住房出租等方式实施"⟩
theorem rule_22d355d9b812_5 (e : Evidence) (f : String → Fact) :
    ((review check_22d355d9b812_5 e).1 = .recorded ↔
      check_22d355d9b812_5.verbs ≠ [] ∧ e.scope check_22d355d9b812_5.context = .yes ∧
      e.sameSubject check_22d355d9b812_5.subject = .yes ∧
      ∀ v ∈ check_22d355d9b812_5.verbs, e.measure v check_22d355d9b812_5.subject = .yes) ∧
    review check_22d355d9b812_5 {e with outcome := f} = ((review check_22d355d9b812_5 e).1, f check_22d355d9b812_5.subject) :=
  ⟨recorded_iff check_22d355d9b812_5 e, outcome_independent check_22d355d9b812_5 e f⟩
example : tests check_22d355d9b812_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第八条（节选）　本市基于市公共信用信息服务平台，建立中小企业信用信息归集和信用评价体系，建立适合中小企业规范发展的守信激励和失信惩戒制度，实现中小企业信用信息共享、查询和应用的便利化，引导中小企业诚信经营，支持信用优质企业在经济和社会活动中获取更多的便利和机会。
制度和政策行动的记录与成效分核
-/
def check_6c2c6488da41_8 : Rule :=
  ⟨"本市基于市公共信用信息服务平台，", ["建立"], "中小企业信用信息归集和信用评价体系，建立适合中小企业规范发展的守信激励和失信惩戒制度，实现中小企业信用信息共享、查询和应用的便利化，引导中小企业诚信经营，支持信用优质企业在经济和社会活动中获取更多的便利和机会"⟩
theorem rule_6c2c6488da41_8 (e : Evidence) (f : String → Fact) :
    ((review check_6c2c6488da41_8 e).1 = .recorded ↔
      check_6c2c6488da41_8.verbs ≠ [] ∧ e.scope check_6c2c6488da41_8.context = .yes ∧
      e.sameSubject check_6c2c6488da41_8.subject = .yes ∧
      ∀ v ∈ check_6c2c6488da41_8.verbs, e.measure v check_6c2c6488da41_8.subject = .yes) ∧
    review check_6c2c6488da41_8 {e with outcome := f} = ((review check_6c2c6488da41_8 e).1, f check_6c2c6488da41_8.subject) :=
  ⟨recorded_iff check_6c2c6488da41_8 e, outcome_independent check_6c2c6488da41_8 e f⟩
example : tests check_6c2c6488da41_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十八条（节选）　开放医疗、政务、交通、教育、城市管理等领域的应用场景，支持中小企业新技术、新产品、新模式开展应用示范。
制度和政策行动的记录与成效分核
-/
def check_6c2c6488da41_38 : Rule :=
  ⟨"开放医疗、政务、交通、教育、城市管理等领域的应用场景，", ["支持"], "中小企业新技术、新产品、新模式开展应用示范"⟩
theorem rule_6c2c6488da41_38 (e : Evidence) (f : String → Fact) :
    ((review check_6c2c6488da41_38 e).1 = .recorded ↔
      check_6c2c6488da41_38.verbs ≠ [] ∧ e.scope check_6c2c6488da41_38.context = .yes ∧
      e.sameSubject check_6c2c6488da41_38.subject = .yes ∧
      ∀ v ∈ check_6c2c6488da41_38.verbs, e.measure v check_6c2c6488da41_38.subject = .yes) ∧
    review check_6c2c6488da41_38 {e with outcome := f} = ((review check_6c2c6488da41_38 e).1, f check_6c2c6488da41_38.subject) :=
  ⟨recorded_iff check_6c2c6488da41_38 e, outcome_independent check_6c2c6488da41_38 e f⟩
example : tests check_6c2c6488da41_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第六条（节选）　积极推进京津冀协同创新发展，加强与津冀地区科技创新资源共享和科技成果转化合作；
制度和政策行动的记录与成效分核
-/
def check_832c2986d018_6 : Rule :=
  ⟨"积极", ["推进"], "京津冀协同创新发展，加强与津冀地区科技创新资源共享和科技成果转化合作"⟩
theorem rule_832c2986d018_6 (e : Evidence) (f : String → Fact) :
    ((review check_832c2986d018_6 e).1 = .recorded ↔
      check_832c2986d018_6.verbs ≠ [] ∧ e.scope check_832c2986d018_6.context = .yes ∧
      e.sameSubject check_832c2986d018_6.subject = .yes ∧
      ∀ v ∈ check_832c2986d018_6.verbs, e.measure v check_832c2986d018_6.subject = .yes) ∧
    review check_832c2986d018_6 {e with outcome := f} = ((review check_832c2986d018_6 e).1, f check_832c2986d018_6.subject) :=
  ⟨recorded_iff check_832c2986d018_6 e, outcome_independent check_832c2986d018_6 e f⟩
example : tests check_832c2986d018_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第三条（节选）　保密工作坚持总体国家安全观，遵循党管保密、依法管理、综合防范、创新驱动的原则，既确保国家秘密安全，又便利信息资源合理利用。
制度和政策行动的记录与成效分核
-/
def check_b82d056c48b1_3 : Rule :=
  ⟨"保密工作", ["坚持"], "总体国家安全观，遵循党管保密、依法管理、综合防范、创新驱动的原则，既确保国家秘密安全，又便利信息资源合理利用"⟩
theorem rule_b82d056c48b1_3 (e : Evidence) (f : String → Fact) :
    ((review check_b82d056c48b1_3 e).1 = .recorded ↔
      check_b82d056c48b1_3.verbs ≠ [] ∧ e.scope check_b82d056c48b1_3.context = .yes ∧
      e.sameSubject check_b82d056c48b1_3.subject = .yes ∧
      ∀ v ∈ check_b82d056c48b1_3.verbs, e.measure v check_b82d056c48b1_3.subject = .yes) ∧
    review check_b82d056c48b1_3 {e with outcome := f} = ((review check_b82d056c48b1_3 e).1, f check_b82d056c48b1_3.subject) :=
  ⟨recorded_iff check_b82d056c48b1_3 e, outcome_independent check_b82d056c48b1_3 e f⟩
example : tests check_b82d056c48b1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第四条（节选）　坚持中国共产党对保密工作的领导。
制度和政策行动的记录与成效分核
-/
def check_b82d056c48b1_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对保密工作的领导"⟩
theorem rule_b82d056c48b1_4 (e : Evidence) (f : String → Fact) :
    ((review check_b82d056c48b1_4 e).1 = .recorded ↔
      check_b82d056c48b1_4.verbs ≠ [] ∧ e.scope check_b82d056c48b1_4.context = .yes ∧
      e.sameSubject check_b82d056c48b1_4.subject = .yes ∧
      ∀ v ∈ check_b82d056c48b1_4.verbs, e.measure v check_b82d056c48b1_4.subject = .yes) ∧
    review check_b82d056c48b1_4 {e with outcome := f} = ((review check_b82d056c48b1_4 e).1, f check_b82d056c48b1_4.subject) :=
  ⟨recorded_iff check_b82d056c48b1_4 e, outcome_independent check_b82d056c48b1_4 e f⟩
example : tests check_b82d056c48b1_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二条（节选）　全民健身坚持以人民健康为中心，以公民为主体，基层为重点，实行政府主导、社会主办、单位支持、市场参与、共建共享的原则。
制度和政策行动的记录与成效分核
-/
def check_a0ef8dd9b933_2 : Rule :=
  ⟨"全民健身", ["坚持"], "以人民健康为中心，以公民为主体，基层为重点，实行政府主导、社会主办、单位支持、市场参与、共建共享的原则"⟩
theorem rule_a0ef8dd9b933_2 (e : Evidence) (f : String → Fact) :
    ((review check_a0ef8dd9b933_2 e).1 = .recorded ↔
      check_a0ef8dd9b933_2.verbs ≠ [] ∧ e.scope check_a0ef8dd9b933_2.context = .yes ∧
      e.sameSubject check_a0ef8dd9b933_2.subject = .yes ∧
      ∀ v ∈ check_a0ef8dd9b933_2.verbs, e.measure v check_a0ef8dd9b933_2.subject = .yes) ∧
    review check_a0ef8dd9b933_2 {e with outcome := f} = ((review check_a0ef8dd9b933_2 e).1, f check_a0ef8dd9b933_2.subject) :=
  ⟨recorded_iff check_a0ef8dd9b933_2 e, outcome_independent check_a0ef8dd9b933_2 e f⟩
example : tests check_a0ef8dd9b933_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第三十七条（节选）　加强京味文学艺术作品的创作和推广，推进文化典籍、民俗、口述史、民间传说等整理出版和视听化呈现。
制度和政策行动的记录与成效分核
-/
def check_70b7445c1a91_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "京味文学艺术作品的创作和推广，推进文化典籍、民俗、口述史、民间传说等整理出版和视听化呈现"⟩
theorem rule_70b7445c1a91_37 (e : Evidence) (f : String → Fact) :
    ((review check_70b7445c1a91_37 e).1 = .recorded ↔
      check_70b7445c1a91_37.verbs ≠ [] ∧ e.scope check_70b7445c1a91_37.context = .yes ∧
      e.sameSubject check_70b7445c1a91_37.subject = .yes ∧
      ∀ v ∈ check_70b7445c1a91_37.verbs, e.measure v check_70b7445c1a91_37.subject = .yes) ∧
    review check_70b7445c1a91_37 {e with outcome := f} = ((review check_70b7445c1a91_37 e).1, f check_70b7445c1a91_37.subject) :=
  ⟨recorded_iff check_70b7445c1a91_37 e, outcome_independent check_70b7445c1a91_37 e f⟩
example : tests check_70b7445c1a91_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第三十八条（节选）　本市繁荣创新文化，宣传创新创业先进典型，讲好创新故事，营造创新氛围，推广创新成果，弘扬勇于创造、锐意进取的创新精神；
制度和政策行动的记录与成效分核
-/
def check_70b7445c1a91_38 : Rule :=
  ⟨"本市繁荣创新文化，宣传创新创业先进典型，讲好创新故事，营造创新氛围，", ["推广"], "创新成果，弘扬勇于创造、锐意进取的创新精神"⟩
theorem rule_70b7445c1a91_38 (e : Evidence) (f : String → Fact) :
    ((review check_70b7445c1a91_38 e).1 = .recorded ↔
      check_70b7445c1a91_38.verbs ≠ [] ∧ e.scope check_70b7445c1a91_38.context = .yes ∧
      e.sameSubject check_70b7445c1a91_38.subject = .yes ∧
      ∀ v ∈ check_70b7445c1a91_38.verbs, e.measure v check_70b7445c1a91_38.subject = .yes) ∧
    review check_70b7445c1a91_38 {e with outcome := f} = ((review check_70b7445c1a91_38 e).1, f check_70b7445c1a91_38.subject) :=
  ⟨recorded_iff check_70b7445c1a91_38 e, outcome_independent check_70b7445c1a91_38 e f⟩
example : tests check_70b7445c1a91_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第三条（节选）　本市对养犬实行严格管理、限管结合的方针，政府部门执法，基层组织参与管理，社会公众监督，养犬人自律。
制度和政策行动的记录与成效分核
-/
def check_c6ae6edc5ea8_3 : Rule :=
  ⟨"本市对养犬", ["实行"], "严格管理、限管结合的方针，政府部门执法，基层组织参与管理，社会公众监督，养犬人自律"⟩
theorem rule_c6ae6edc5ea8_3 (e : Evidence) (f : String → Fact) :
    ((review check_c6ae6edc5ea8_3 e).1 = .recorded ↔
      check_c6ae6edc5ea8_3.verbs ≠ [] ∧ e.scope check_c6ae6edc5ea8_3.context = .yes ∧
      e.sameSubject check_c6ae6edc5ea8_3.subject = .yes ∧
      ∀ v ∈ check_c6ae6edc5ea8_3.verbs, e.measure v check_c6ae6edc5ea8_3.subject = .yes) ∧
    review check_c6ae6edc5ea8_3 {e with outcome := f} = ((review check_c6ae6edc5ea8_3 e).1, f check_c6ae6edc5ea8_3.subject) :=
  ⟨recorded_iff check_c6ae6edc5ea8_3 e, outcome_independent check_c6ae6edc5ea8_3 e f⟩
example : tests check_c6ae6edc5ea8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四条（节选）　本市养老服务工作坚持中国共产党的领导，坚持以人民为中心，坚持以社会保障制度为支撑，坚持有效市场和有为政府相结合，坚持发挥政府、社会、市场、家庭四方作用，坚持养老事业和养老产业协同发展，构建分级分类、普惠可及、覆盖城乡、持续发展的养老服务体系，提升养老服务的可及性、便利性、专业性。
制度和政策行动的记录与成效分核
-/
def check_a5d1e412c3da_4 : Rule :=
  ⟨"本市养老服务工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持以社会保障制度为支撑，坚持有效市场和有为政府相结合，坚持发挥政府、社会、市场、家庭四方作用，坚持养老事业和养老产业协同发展，构建分级分类、普惠可及、覆盖城乡、持续发展的养老服务体系，提升养老服务的可及性、便利性、专业性"⟩
theorem rule_a5d1e412c3da_4 (e : Evidence) (f : String → Fact) :
    ((review check_a5d1e412c3da_4 e).1 = .recorded ↔
      check_a5d1e412c3da_4.verbs ≠ [] ∧ e.scope check_a5d1e412c3da_4.context = .yes ∧
      e.sameSubject check_a5d1e412c3da_4.subject = .yes ∧
      ∀ v ∈ check_a5d1e412c3da_4.verbs, e.measure v check_a5d1e412c3da_4.subject = .yes) ∧
    review check_a5d1e412c3da_4 {e with outcome := f} = ((review check_a5d1e412c3da_4 e).1, f check_a5d1e412c3da_4.subject) :=
  ⟨recorded_iff check_a5d1e412c3da_4 e, outcome_independent check_a5d1e412c3da_4 e f⟩
example : tests check_a5d1e412c3da_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第三条（节选）　农村股份合作企业是以合作制为基础，实行农民群众劳动合作和资金联合相结合的企业组织形式。
制度和政策行动的记录与成效分核
-/
def check_60370634f57d_3 : Rule :=
  ⟨"农村股份合作企业是以合作制为基础，", ["实行"], "农民群众劳动合作和资金联合相结合的企业组织形式"⟩
theorem rule_60370634f57d_3 (e : Evidence) (f : String → Fact) :
    ((review check_60370634f57d_3 e).1 = .recorded ↔
      check_60370634f57d_3.verbs ≠ [] ∧ e.scope check_60370634f57d_3.context = .yes ∧
      e.sameSubject check_60370634f57d_3.subject = .yes ∧
      ∀ v ∈ check_60370634f57d_3.verbs, e.measure v check_60370634f57d_3.subject = .yes) ∧
    review check_60370634f57d_3 {e with outcome := f} = ((review check_60370634f57d_3 e).1, f check_60370634f57d_3.subject) :=
  ⟨recorded_iff check_60370634f57d_3 e, outcome_independent check_60370634f57d_3 e f⟩
example : tests check_60370634f57d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十三条（节选）　建立固定资产明细账，定期盘点，做到账实相符。
制度和政策行动的记录与成效分核
-/
def check_e89f1cef2b5d_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "固定资产明细账，定期盘点，做到账实相符"⟩
theorem rule_e89f1cef2b5d_23 (e : Evidence) (f : String → Fact) :
    ((review check_e89f1cef2b5d_23 e).1 = .recorded ↔
      check_e89f1cef2b5d_23.verbs ≠ [] ∧ e.scope check_e89f1cef2b5d_23.context = .yes ∧
      e.sameSubject check_e89f1cef2b5d_23.subject = .yes ∧
      ∀ v ∈ check_e89f1cef2b5d_23.verbs, e.measure v check_e89f1cef2b5d_23.subject = .yes) ∧
    review check_e89f1cef2b5d_23 {e with outcome := f} = ((review check_e89f1cef2b5d_23 e).1, f check_e89f1cef2b5d_23.subject) :=
  ⟨recorded_iff check_e89f1cef2b5d_23 e, outcome_independent check_e89f1cef2b5d_23 e f⟩
example : tests check_e89f1cef2b5d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十五条（节选）　鼓励高等学校与国家机关、企业事业单位合作培养复合型外语人才。
制度和政策行动的记录与成效分核
-/
def check_e7e0c051a5c6_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高等学校与国家机关、企业事业单位合作培养复合型外语人才"⟩
theorem rule_e7e0c051a5c6_15 (e : Evidence) (f : String → Fact) :
    ((review check_e7e0c051a5c6_15 e).1 = .recorded ↔
      check_e7e0c051a5c6_15.verbs ≠ [] ∧ e.scope check_e7e0c051a5c6_15.context = .yes ∧
      e.sameSubject check_e7e0c051a5c6_15.subject = .yes ∧
      ∀ v ∈ check_e7e0c051a5c6_15.verbs, e.measure v check_e7e0c051a5c6_15.subject = .yes) ∧
    review check_e7e0c051a5c6_15 {e with outcome := f} = ((review check_e7e0c051a5c6_15 e).1, f check_e7e0c051a5c6_15.subject) :=
  ⟨recorded_iff check_e7e0c051a5c6_15 e, outcome_independent check_e7e0c051a5c6_15 e f⟩
example : tests check_e7e0c051a5c6_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三条（节选）　本市城市更新坚持党的领导，坚持以人民为中心，坚持落实首都城市战略定位，坚持统筹发展与安全，坚持敬畏历史、敬畏文化、敬畏生态。
制度和政策行动的记录与成效分核
-/
def check_491eeed24ef3_3 : Rule :=
  ⟨"本市城市更新", ["坚持"], "党的领导，坚持以人民为中心，坚持落实首都城市战略定位，坚持统筹发展与安全，坚持敬畏历史、敬畏文化、敬畏生态"⟩
theorem rule_491eeed24ef3_3 (e : Evidence) (f : String → Fact) :
    ((review check_491eeed24ef3_3 e).1 = .recorded ↔
      check_491eeed24ef3_3.verbs ≠ [] ∧ e.scope check_491eeed24ef3_3.context = .yes ∧
      e.sameSubject check_491eeed24ef3_3.subject = .yes ∧
      ∀ v ∈ check_491eeed24ef3_3.verbs, e.measure v check_491eeed24ef3_3.subject = .yes) ∧
    review check_491eeed24ef3_3 {e with outcome := f} = ((review check_491eeed24ef3_3 e).1, f check_491eeed24ef3_3.subject) :=
  ⟨recorded_iff check_491eeed24ef3_3 e, outcome_independent check_491eeed24ef3_3 e f⟩
example : tests check_491eeed24ef3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十一条（节选）　本市推动建立城市更新服务首都功能协同对接机制，加强服务保障，对于满足更新条件的项目，按照投资分担原则和责任分工，加快推进城市更新项目实施。
制度和政策行动的记录与成效分核
-/
def check_491eeed24ef3_11 : Rule :=
  ⟨"本市", ["推动"], "建立城市更新服务首都功能协同对接机制，加强服务保障，对于满足更新条件的项目，按照投资分担原则和责任分工，加快推进城市更新项目实施"⟩
theorem rule_491eeed24ef3_11 (e : Evidence) (f : String → Fact) :
    ((review check_491eeed24ef3_11 e).1 = .recorded ↔
      check_491eeed24ef3_11.verbs ≠ [] ∧ e.scope check_491eeed24ef3_11.context = .yes ∧
      e.sameSubject check_491eeed24ef3_11.subject = .yes ∧
      ∀ v ∈ check_491eeed24ef3_11.verbs, e.measure v check_491eeed24ef3_11.subject = .yes) ∧
    review check_491eeed24ef3_11 {e with outcome := f} = ((review check_491eeed24ef3_11 e).1, f check_491eeed24ef3_11.subject) :=
  ⟨recorded_iff check_491eeed24ef3_11 e, outcome_independent check_491eeed24ef3_11 e f⟩
example : tests check_491eeed24ef3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第四条（节选）　本市对单场次参加人数一千以上的大型活动实行安全许可。
制度和政策行动的记录与成效分核
-/
def check_6975d7e377d9_4 : Rule :=
  ⟨"本市对单场次参加人数一千以上的大型活动", ["实行"], "安全许可"⟩
theorem rule_6975d7e377d9_4 (e : Evidence) (f : String → Fact) :
    ((review check_6975d7e377d9_4 e).1 = .recorded ↔
      check_6975d7e377d9_4.verbs ≠ [] ∧ e.scope check_6975d7e377d9_4.context = .yes ∧
      e.sameSubject check_6975d7e377d9_4.subject = .yes ∧
      ∀ v ∈ check_6975d7e377d9_4.verbs, e.measure v check_6975d7e377d9_4.subject = .yes) ∧
    review check_6975d7e377d9_4 {e with outcome := f} = ((review check_6975d7e377d9_4 e).1, f check_6975d7e377d9_4.subject) :=
  ⟨recorded_iff check_6975d7e377d9_4 e, outcome_independent check_6975d7e377d9_4 e f⟩
example : tests check_6975d7e377d9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第三条（节选）　大气污染防治坚持以人为本、环境优先、政府主导、全民参与、科学有效、严防严治的原则。
制度和政策行动的记录与成效分核
-/
def check_070b03337fb1_3 : Rule :=
  ⟨"大气污染防治", ["坚持"], "以人为本、环境优先、政府主导、全民参与、科学有效、严防严治的原则"⟩
theorem rule_070b03337fb1_3 (e : Evidence) (f : String → Fact) :
    ((review check_070b03337fb1_3 e).1 = .recorded ↔
      check_070b03337fb1_3.verbs ≠ [] ∧ e.scope check_070b03337fb1_3.context = .yes ∧
      e.sameSubject check_070b03337fb1_3.subject = .yes ∧
      ∀ v ∈ check_070b03337fb1_3.verbs, e.measure v check_070b03337fb1_3.subject = .yes) ∧
    review check_070b03337fb1_3 {e with outcome := f} = ((review check_070b03337fb1_3 e).1, f check_070b03337fb1_3.subject) :=
  ⟨recorded_iff check_070b03337fb1_3 e, outcome_independent check_070b03337fb1_3 e f⟩
example : tests check_070b03337fb1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十条（节选）　本市对重点大气污染物实行排放总量控制，逐步减少污染物排放总量。
制度和政策行动的记录与成效分核
-/
def check_070b03337fb1_40 : Rule :=
  ⟨"本市对重点大气污染物", ["实行"], "排放总量控制，逐步减少污染物排放总量"⟩
theorem rule_070b03337fb1_40 (e : Evidence) (f : String → Fact) :
    ((review check_070b03337fb1_40 e).1 = .recorded ↔
      check_070b03337fb1_40.verbs ≠ [] ∧ e.scope check_070b03337fb1_40.context = .yes ∧
      e.sameSubject check_070b03337fb1_40.subject = .yes ∧
      ∀ v ∈ check_070b03337fb1_40.verbs, e.measure v check_070b03337fb1_40.subject = .yes) ∧
    review check_070b03337fb1_40 {e with outcome := f} = ((review check_070b03337fb1_40 e).1, f check_070b03337fb1_40.subject) :=
  ⟨recorded_iff check_070b03337fb1_40 e, outcome_independent check_070b03337fb1_40 e f⟩
example : tests check_070b03337fb1_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第四条（节选）　宗教工作坚持中国共产党的领导，全面贯彻党的宗教工作基本方针，坚持我国宗教的中国化方向，积极引导宗教与社会主义社会相适应。
制度和政策行动的记录与成效分核
-/
def check_30bb351ee42a_4 : Rule :=
  ⟨"宗教工作", ["坚持"], "中国共产党的领导，全面贯彻党的宗教工作基本方针，坚持我国宗教的中国化方向，积极引导宗教与社会主义社会相适应"⟩
theorem rule_30bb351ee42a_4 (e : Evidence) (f : String → Fact) :
    ((review check_30bb351ee42a_4 e).1 = .recorded ↔
      check_30bb351ee42a_4.verbs ≠ [] ∧ e.scope check_30bb351ee42a_4.context = .yes ∧
      e.sameSubject check_30bb351ee42a_4.subject = .yes ∧
      ∀ v ∈ check_30bb351ee42a_4.verbs, e.measure v check_30bb351ee42a_4.subject = .yes) ∧
    review check_30bb351ee42a_4 {e with outcome := f} = ((review check_30bb351ee42a_4 e).1, f check_30bb351ee42a_4.subject) :=
  ⟨recorded_iff check_30bb351ee42a_4 e, outcome_independent check_30bb351ee42a_4 e f⟩
example : tests check_30bb351ee42a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十七条（节选）　代表根据本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会重点工作，开展专题调研。
制度和政策行动的记录与成效分核
-/
def check_c2c574d595ee_27 : Rule :=
  ⟨"代表根据本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会重点工作，", ["开展"], "专题调研"⟩
theorem rule_c2c574d595ee_27 (e : Evidence) (f : String → Fact) :
    ((review check_c2c574d595ee_27 e).1 = .recorded ↔
      check_c2c574d595ee_27.verbs ≠ [] ∧ e.scope check_c2c574d595ee_27.context = .yes ∧
      e.sameSubject check_c2c574d595ee_27.subject = .yes ∧
      ∀ v ∈ check_c2c574d595ee_27.verbs, e.measure v check_c2c574d595ee_27.subject = .yes) ∧
    review check_c2c574d595ee_27 {e with outcome := f} = ((review check_c2c574d595ee_27 e).1, f check_c2c574d595ee_27.subject) :=
  ⟨recorded_iff check_c2c574d595ee_27 e, outcome_independent check_c2c574d595ee_27 e f⟩
example : tests check_c2c574d595ee_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三条（节选）　本市以国家森林城市巩固提升为牵引建设花园城市，优化绿色空间布局，实施国土绿化彩化，加强生物多样性保护，开展森林可持续经营，提升森林生态系统质量和服务功能。
制度和政策行动的记录与成效分核
-/
def check_663cc1b16af1_3 : Rule :=
  ⟨"本市以国家森林城市巩固提升为牵引建设花园城市，", ["优化"], "绿色空间布局，实施国土绿化彩化，加强生物多样性保护，开展森林可持续经营，提升森林生态系统质量和服务功能"⟩
theorem rule_663cc1b16af1_3 (e : Evidence) (f : String → Fact) :
    ((review check_663cc1b16af1_3 e).1 = .recorded ↔
      check_663cc1b16af1_3.verbs ≠ [] ∧ e.scope check_663cc1b16af1_3.context = .yes ∧
      e.sameSubject check_663cc1b16af1_3.subject = .yes ∧
      ∀ v ∈ check_663cc1b16af1_3.verbs, e.measure v check_663cc1b16af1_3.subject = .yes) ∧
    review check_663cc1b16af1_3 {e with outcome := f} = ((review check_663cc1b16af1_3 e).1, f check_663cc1b16af1_3.subject) :=
  ⟨recorded_iff check_663cc1b16af1_3 e, outcome_independent check_663cc1b16af1_3 e f⟩
example : tests check_663cc1b16af1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第四十四条（节选）　本市按照重点保障和特别扶助的原则，完善残疾人社会保障，改善残疾人生活。
制度和政策行动的记录与成效分核
-/
def check_d4c0b22ca88a_44 : Rule :=
  ⟨"本市按照重点保障和特别扶助的原则，", ["完善"], "残疾人社会保障，改善残疾人生活"⟩
theorem rule_d4c0b22ca88a_44 (e : Evidence) (f : String → Fact) :
    ((review check_d4c0b22ca88a_44 e).1 = .recorded ↔
      check_d4c0b22ca88a_44.verbs ≠ [] ∧ e.scope check_d4c0b22ca88a_44.context = .yes ∧
      e.sameSubject check_d4c0b22ca88a_44.subject = .yes ∧
      ∀ v ∈ check_d4c0b22ca88a_44.verbs, e.measure v check_d4c0b22ca88a_44.subject = .yes) ∧
    review check_d4c0b22ca88a_44 {e with outcome := f} = ((review check_d4c0b22ca88a_44 e).1, f check_d4c0b22ca88a_44.subject) :=
  ⟨recorded_iff check_d4c0b22ca88a_44 e, outcome_independent check_d4c0b22ca88a_44 e f⟩
example : tests check_d4c0b22ca88a_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第四条（节选）　本市严格保护水资源，实行城乡全面规划、统一管理，地表水、地下水和再生水统一调度，优化水资源配置；
制度和政策行动的记录与成效分核
-/
def check_2799126a165f_4 : Rule :=
  ⟨"本市严格保护水资源，", ["实行"], "城乡全面规划、统一管理，地表水、地下水和再生水统一调度，优化水资源配置"⟩
theorem rule_2799126a165f_4 (e : Evidence) (f : String → Fact) :
    ((review check_2799126a165f_4 e).1 = .recorded ↔
      check_2799126a165f_4.verbs ≠ [] ∧ e.scope check_2799126a165f_4.context = .yes ∧
      e.sameSubject check_2799126a165f_4.subject = .yes ∧
      ∀ v ∈ check_2799126a165f_4.verbs, e.measure v check_2799126a165f_4.subject = .yes) ∧
    review check_2799126a165f_4 {e with outcome := f} = ((review check_2799126a165f_4 e).1, f check_2799126a165f_4.subject) :=
  ⟨recorded_iff check_2799126a165f_4 e, outcome_independent check_2799126a165f_4 e f⟩
example : tests check_2799126a165f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第三十九条（节选）　本市对纳入取水许可管理的单位和用水量较大的非居民用水户用水实行计划用水管理和定额管理相结合的制度。
制度和政策行动的记录与成效分核
-/
def check_2799126a165f_39 : Rule :=
  ⟨"本市对纳入取水许可管理的单位和用水量较大的非居民用水户用水", ["实行"], "计划用水管理和定额管理相结合的制度"⟩
theorem rule_2799126a165f_39 (e : Evidence) (f : String → Fact) :
    ((review check_2799126a165f_39 e).1 = .recorded ↔
      check_2799126a165f_39.verbs ≠ [] ∧ e.scope check_2799126a165f_39.context = .yes ∧
      e.sameSubject check_2799126a165f_39.subject = .yes ∧
      ∀ v ∈ check_2799126a165f_39.verbs, e.measure v check_2799126a165f_39.subject = .yes) ∧
    review check_2799126a165f_39 {e with outcome := f} = ((review check_2799126a165f_39 e).1, f check_2799126a165f_39.subject) :=
  ⟨recorded_iff check_2799126a165f_39 e, outcome_independent check_2799126a165f_39 e f⟩
example : tests check_2799126a165f_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第十二条（节选）　市红十字会依法设立北京市红十字基金会，所筹资金用于发展本市红十字事业。
制度和政策行动的记录与成效分核
-/
def check_660db7bdec4b_12 : Rule :=
  ⟨"市红十字会依法", ["设立"], "北京市红十字基金会，所筹资金用于发展本市红十字事业"⟩
theorem rule_660db7bdec4b_12 (e : Evidence) (f : String → Fact) :
    ((review check_660db7bdec4b_12 e).1 = .recorded ↔
      check_660db7bdec4b_12.verbs ≠ [] ∧ e.scope check_660db7bdec4b_12.context = .yes ∧
      e.sameSubject check_660db7bdec4b_12.subject = .yes ∧
      ∀ v ∈ check_660db7bdec4b_12.verbs, e.measure v check_660db7bdec4b_12.subject = .yes) ∧
    review check_660db7bdec4b_12 {e with outcome := f} = ((review check_660db7bdec4b_12 e).1, f check_660db7bdec4b_12.subject) :=
  ⟨recorded_iff check_660db7bdec4b_12 e, outcome_independent check_660db7bdec4b_12 e f⟩
example : tests check_660db7bdec4b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三条（节选）　本市贯彻节约资源的基本国策，实施节约与开发并举、把节约放在首位的能源发展战略，建设资源节约型、环境友好型社会。
制度和政策行动的记录与成效分核
-/
def check_5f0023bddd78_3 : Rule :=
  ⟨"本市", ["贯彻"], "节约资源的基本国策，实施节约与开发并举、把节约放在首位的能源发展战略，建设资源节约型、环境友好型社会"⟩
theorem rule_5f0023bddd78_3 (e : Evidence) (f : String → Fact) :
    ((review check_5f0023bddd78_3 e).1 = .recorded ↔
      check_5f0023bddd78_3.verbs ≠ [] ∧ e.scope check_5f0023bddd78_3.context = .yes ∧
      e.sameSubject check_5f0023bddd78_3.subject = .yes ∧
      ∀ v ∈ check_5f0023bddd78_3.verbs, e.measure v check_5f0023bddd78_3.subject = .yes) ∧
    review check_5f0023bddd78_3 {e with outcome := f} = ((review check_5f0023bddd78_3 e).1, f check_5f0023bddd78_3.subject) :=
  ⟨recorded_iff check_5f0023bddd78_3 e, outcome_independent check_5f0023bddd78_3 e f⟩
example : tests check_5f0023bddd78_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第五条（节选）　本市市容环境卫生工作实行统一领导、以区为主、分级管理和公众参与、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_eece1816ecf7_5 : Rule :=
  ⟨"本市市容环境卫生工作", ["实行"], "统一领导、以区为主、分级管理和公众参与、社会监督的原则"⟩
theorem rule_eece1816ecf7_5 (e : Evidence) (f : String → Fact) :
    ((review check_eece1816ecf7_5 e).1 = .recorded ↔
      check_eece1816ecf7_5.verbs ≠ [] ∧ e.scope check_eece1816ecf7_5.context = .yes ∧
      e.sameSubject check_eece1816ecf7_5.subject = .yes ∧
      ∀ v ∈ check_eece1816ecf7_5.verbs, e.measure v check_eece1816ecf7_5.subject = .yes) ∧
    review check_eece1816ecf7_5 {e with outcome := f} = ((review check_eece1816ecf7_5 e).1, f check_eece1816ecf7_5.subject) :=
  ⟨recorded_iff check_eece1816ecf7_5 e, outcome_independent check_eece1816ecf7_5 e f⟩
example : tests check_eece1816ecf7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三条（节选）　本市建筑绿色发展遵循党委领导、政府主导、市场运作、公众参与的原则，坚持全寿命期管理、全领域推动、全产业支撑。
制度和政策行动的记录与成效分核
-/
def check_869b4067cc8c_3 : Rule :=
  ⟨"本市建筑绿色发展", ["遵循"], "党委领导、政府主导、市场运作、公众参与的原则，坚持全寿命期管理、全领域推动、全产业支撑"⟩
theorem rule_869b4067cc8c_3 (e : Evidence) (f : String → Fact) :
    ((review check_869b4067cc8c_3 e).1 = .recorded ↔
      check_869b4067cc8c_3.verbs ≠ [] ∧ e.scope check_869b4067cc8c_3.context = .yes ∧
      e.sameSubject check_869b4067cc8c_3.subject = .yes ∧
      ∀ v ∈ check_869b4067cc8c_3.verbs, e.measure v check_869b4067cc8c_3.subject = .yes) ∧
    review check_869b4067cc8c_3 {e with outcome := f} = ((review check_869b4067cc8c_3 e).1, f check_869b4067cc8c_3.subject) :=
  ⟨recorded_iff check_869b4067cc8c_3 e, outcome_independent check_869b4067cc8c_3 e f⟩
example : tests check_869b4067cc8c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第五条（节选）　本市征兵工作实行目标管理责任制。
制度和政策行动的记录与成效分核
-/
def check_c8e0383d6045_5 : Rule :=
  ⟨"本市征兵工作", ["实行"], "目标管理责任制"⟩
theorem rule_c8e0383d6045_5 (e : Evidence) (f : String → Fact) :
    ((review check_c8e0383d6045_5 e).1 = .recorded ↔
      check_c8e0383d6045_5.verbs ≠ [] ∧ e.scope check_c8e0383d6045_5.context = .yes ∧
      e.sameSubject check_c8e0383d6045_5.subject = .yes ∧
      ∀ v ∈ check_c8e0383d6045_5.verbs, e.measure v check_c8e0383d6045_5.subject = .yes) ∧
    review check_c8e0383d6045_5 {e with outcome := f} = ((review check_c8e0383d6045_5 e).1, f check_c8e0383d6045_5.subject) :=
  ⟨recorded_iff check_c8e0383d6045_5 e, outcome_independent check_c8e0383d6045_5 e f⟩
example : tests check_c8e0383d6045_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第三条（节选）　本市房屋建筑使用安全管理坚持以人为本，把保护人民生命安全摆在首位；
制度和政策行动的记录与成效分核
-/
def check_0358d2cfdd3e_3 : Rule :=
  ⟨"本市房屋建筑使用安全管理", ["坚持"], "以人为本，把保护人民生命安全摆在首位"⟩
theorem rule_0358d2cfdd3e_3 (e : Evidence) (f : String → Fact) :
    ((review check_0358d2cfdd3e_3 e).1 = .recorded ↔
      check_0358d2cfdd3e_3.verbs ≠ [] ∧ e.scope check_0358d2cfdd3e_3.context = .yes ∧
      e.sameSubject check_0358d2cfdd3e_3.subject = .yes ∧
      ∀ v ∈ check_0358d2cfdd3e_3.verbs, e.measure v check_0358d2cfdd3e_3.subject = .yes) ∧
    review check_0358d2cfdd3e_3 {e with outcome := f} = ((review check_0358d2cfdd3e_3 e).1, f check_0358d2cfdd3e_3.subject) :=
  ⟨recorded_iff check_0358d2cfdd3e_3 e, outcome_independent check_0358d2cfdd3e_3 e f⟩
example : tests check_0358d2cfdd3e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第十八条（节选）　本市设立技术产权交易机构，依法开展技术成果入股、高新技术企业产权转让、高新技术企业的增资扩股以及含有技术参与的并购业务，促进技术成果与资本的结合。
制度和政策行动的记录与成效分核
-/
def check_c045ca4c6261_18 : Rule :=
  ⟨"本市", ["设立"], "技术产权交易机构，依法开展技术成果入股、高新技术企业产权转让、高新技术企业的增资扩股以及含有技术参与的并购业务，促进技术成果与资本的结合"⟩
theorem rule_c045ca4c6261_18 (e : Evidence) (f : String → Fact) :
    ((review check_c045ca4c6261_18 e).1 = .recorded ↔
      check_c045ca4c6261_18.verbs ≠ [] ∧ e.scope check_c045ca4c6261_18.context = .yes ∧
      e.sameSubject check_c045ca4c6261_18.subject = .yes ∧
      ∀ v ∈ check_c045ca4c6261_18.verbs, e.measure v check_c045ca4c6261_18.subject = .yes) ∧
    review check_c045ca4c6261_18 {e with outcome := f} = ((review check_c045ca4c6261_18 e).1, f check_c045ca4c6261_18.subject) :=
  ⟨recorded_iff check_c045ca4c6261_18 e, outcome_independent check_c045ca4c6261_18 e f⟩
example : tests check_c045ca4c6261_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第四条（节选）　本市与天津市、河北省依托京津冀协同发展工作机制，制定京津冀一卡通发展规划、年度计划，共同研究相关重大事项和配套措施，汇集民生服务事项，推进跨区域业务协同，统一应用场景，拓展应用领域和范围。
制度和政策行动的记录与成效分核
-/
def check_45d8995b8dcc_4 : Rule :=
  ⟨"本市与天津市、河北省依托京津冀协同发展工作机制，", ["制定"], "京津冀一卡通发展规划、年度计划，共同研究相关重大事项和配套措施，汇集民生服务事项，推进跨区域业务协同，统一应用场景，拓展应用领域和范围"⟩
theorem rule_45d8995b8dcc_4 (e : Evidence) (f : String → Fact) :
    ((review check_45d8995b8dcc_4 e).1 = .recorded ↔
      check_45d8995b8dcc_4.verbs ≠ [] ∧ e.scope check_45d8995b8dcc_4.context = .yes ∧
      e.sameSubject check_45d8995b8dcc_4.subject = .yes ∧
      ∀ v ∈ check_45d8995b8dcc_4.verbs, e.measure v check_45d8995b8dcc_4.subject = .yes) ∧
    review check_45d8995b8dcc_4 {e with outcome := f} = ((review check_45d8995b8dcc_4 e).1, f check_45d8995b8dcc_4.subject) :=
  ⟨recorded_iff check_45d8995b8dcc_4 e, outcome_independent check_45d8995b8dcc_4 e f⟩
example : tests check_45d8995b8dcc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第十九条（节选）　本市与天津市、河北省共同推进京津冀一卡通和京津冀一网通办融合发展，推动电子社会保障卡二维码与政务服务码、其他行业码互通互认。
制度和政策行动的记录与成效分核
-/
def check_45d8995b8dcc_19 : Rule :=
  ⟨"本市与天津市、河北省共同", ["推进"], "京津冀一卡通和京津冀一网通办融合发展，推动电子社会保障卡二维码与政务服务码、其他行业码互通互认"⟩
theorem rule_45d8995b8dcc_19 (e : Evidence) (f : String → Fact) :
    ((review check_45d8995b8dcc_19 e).1 = .recorded ↔
      check_45d8995b8dcc_19.verbs ≠ [] ∧ e.scope check_45d8995b8dcc_19.context = .yes ∧
      e.sameSubject check_45d8995b8dcc_19.subject = .yes ∧
      ∀ v ∈ check_45d8995b8dcc_19.verbs, e.measure v check_45d8995b8dcc_19.subject = .yes) ∧
    review check_45d8995b8dcc_19 {e with outcome := f} = ((review check_45d8995b8dcc_19 e).1, f check_45d8995b8dcc_19.subject) :=
  ⟨recorded_iff check_45d8995b8dcc_19 e, outcome_independent check_45d8995b8dcc_19 e f⟩
example : tests check_45d8995b8dcc_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第八条（节选）　本市为在京单位数字化发展做好服务，鼓励其利用自身优势参与本市数字经济建设；
制度和政策行动的记录与成效分核
-/
def check_38d40b066a52_8 : Rule :=
  ⟨"本市为在京单位数字化发展做好服务，", ["鼓励"], "其利用自身优势参与本市数字经济建设"⟩
theorem rule_38d40b066a52_8 (e : Evidence) (f : String → Fact) :
    ((review check_38d40b066a52_8 e).1 = .recorded ↔
      check_38d40b066a52_8.verbs ≠ [] ∧ e.scope check_38d40b066a52_8.context = .yes ∧
      e.sameSubject check_38d40b066a52_8.subject = .yes ∧
      ∀ v ∈ check_38d40b066a52_8.verbs, e.measure v check_38d40b066a52_8.subject = .yes) ∧
    review check_38d40b066a52_8 {e with outcome := f} = ((review check_38d40b066a52_8 e).1, f check_38d40b066a52_8.subject) :=
  ⟨recorded_iff check_38d40b066a52_8 e, outcome_independent check_38d40b066a52_8 e f⟩
example : tests check_38d40b066a52_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十九条（节选）　本市推动爱国主义教育融入贯穿国民教育和精神文明建设全过程，开展基本国情、历史文化、民主法治、国家安全、民族团结和祖国统一等教育，加强爱国主义教育基地、国防教育基地和革命纪念设施的建设、保护与利用。
制度和政策行动的记录与成效分核
-/
def check_f169fc7964b5_49 : Rule :=
  ⟨"本市", ["推动"], "爱国主义教育融入贯穿国民教育和精神文明建设全过程，开展基本国情、历史文化、民主法治、国家安全、民族团结和祖国统一等教育，加强爱国主义教育基地、国防教育基地和革命纪念设施的建设、保护与利用"⟩
theorem rule_f169fc7964b5_49 (e : Evidence) (f : String → Fact) :
    ((review check_f169fc7964b5_49 e).1 = .recorded ↔
      check_f169fc7964b5_49.verbs ≠ [] ∧ e.scope check_f169fc7964b5_49.context = .yes ∧
      e.sameSubject check_f169fc7964b5_49.subject = .yes ∧
      ∀ v ∈ check_f169fc7964b5_49.verbs, e.measure v check_f169fc7964b5_49.subject = .yes) ∧
    review check_f169fc7964b5_49 {e with outcome := f} = ((review check_f169fc7964b5_49 e).1, f check_f169fc7964b5_49.subject) :=
  ⟨recorded_iff check_f169fc7964b5_49 e, outcome_independent check_f169fc7964b5_49 e f⟩
example : tests check_f169fc7964b5_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三十一条（节选）　故宫、天坛、颐和园、八达岭长城、明十三陵、周口店北京人遗址等列入世界文化遗产名录的景区实行讲解员管理制度。
制度和政策行动的记录与成效分核
-/
def check_4c578a87a59e_31 : Rule :=
  ⟨"故宫、天坛、颐和园、八达岭长城、明十三陵、周口店北京人遗址等列入世界文化遗产名录的景区", ["实行"], "讲解员管理制度"⟩
theorem rule_4c578a87a59e_31 (e : Evidence) (f : String → Fact) :
    ((review check_4c578a87a59e_31 e).1 = .recorded ↔
      check_4c578a87a59e_31.verbs ≠ [] ∧ e.scope check_4c578a87a59e_31.context = .yes ∧
      e.sameSubject check_4c578a87a59e_31.subject = .yes ∧
      ∀ v ∈ check_4c578a87a59e_31.verbs, e.measure v check_4c578a87a59e_31.subject = .yes) ∧
    review check_4c578a87a59e_31 {e with outcome := f} = ((review check_4c578a87a59e_31 e).1, f check_4c578a87a59e_31.subject) :=
  ⟨recorded_iff check_4c578a87a59e_31 e, outcome_independent check_4c578a87a59e_31 e f⟩
example : tests check_4c578a87a59e_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四条（节选）　本市在党委领导下，建立政府统筹、司法联动、家庭学校社会协同的未成年人保护体系，发挥各方力量共同做好未成年人保护工作。
制度和政策行动的记录与成效分核
-/
def check_1885527c062b_4 : Rule :=
  ⟨"本市在党委领导下，", ["建立"], "政府统筹、司法联动、家庭学校社会协同的未成年人保护体系，发挥各方力量共同做好未成年人保护工作"⟩
theorem rule_1885527c062b_4 (e : Evidence) (f : String → Fact) :
    ((review check_1885527c062b_4 e).1 = .recorded ↔
      check_1885527c062b_4.verbs ≠ [] ∧ e.scope check_1885527c062b_4.context = .yes ∧
      e.sameSubject check_1885527c062b_4.subject = .yes ∧
      ∀ v ∈ check_1885527c062b_4.verbs, e.measure v check_1885527c062b_4.subject = .yes) ∧
    review check_1885527c062b_4 {e with outcome := f} = ((review check_1885527c062b_4 e).1, f check_1885527c062b_4.subject) :=
  ⟨recorded_iff check_1885527c062b_4 e, outcome_independent check_1885527c062b_4 e f⟩
example : tests check_1885527c062b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第九条（节选）　本市停车设施实行分类分区定位、差别供给，适度满足居住停车需求，从严控制出行停车需求。
制度和政策行动的记录与成效分核
-/
def check_68a446d89fc1_9 : Rule :=
  ⟨"本市停车设施", ["实行"], "分类分区定位、差别供给，适度满足居住停车需求，从严控制出行停车需求"⟩
theorem rule_68a446d89fc1_9 (e : Evidence) (f : String → Fact) :
    ((review check_68a446d89fc1_9 e).1 = .recorded ↔
      check_68a446d89fc1_9.verbs ≠ [] ∧ e.scope check_68a446d89fc1_9.context = .yes ∧
      e.sameSubject check_68a446d89fc1_9.subject = .yes ∧
      ∀ v ∈ check_68a446d89fc1_9.verbs, e.measure v check_68a446d89fc1_9.subject = .yes) ∧
    review check_68a446d89fc1_9 {e with outcome := f} = ((review check_68a446d89fc1_9 e).1, f check_68a446d89fc1_9.subject) :=
  ⟨recorded_iff check_68a446d89fc1_9 e, outcome_independent check_68a446d89fc1_9 e f⟩
example : tests check_68a446d89fc1_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第三十七条（节选）　道路停车收费纳入政府非税收入管理，实行收支两条线，收入全额上缴区级财政，并定期向社会公开。
制度和政策行动的记录与成效分核
-/
def check_68a446d89fc1_37 : Rule :=
  ⟨"道路停车收费纳入政府非税收入管理，", ["实行"], "收支两条线，收入全额上缴区级财政，并定期向社会公开"⟩
theorem rule_68a446d89fc1_37 (e : Evidence) (f : String → Fact) :
    ((review check_68a446d89fc1_37 e).1 = .recorded ↔
      check_68a446d89fc1_37.verbs ≠ [] ∧ e.scope check_68a446d89fc1_37.context = .yes ∧
      e.sameSubject check_68a446d89fc1_37.subject = .yes ∧
      ∀ v ∈ check_68a446d89fc1_37.verbs, e.measure v check_68a446d89fc1_37.subject = .yes) ∧
    review check_68a446d89fc1_37 {e with outcome := f} = ((review check_68a446d89fc1_37 e).1, f check_68a446d89fc1_37.subject) :=
  ⟨recorded_iff check_68a446d89fc1_37 e, outcome_independent check_68a446d89fc1_37 e f⟩
example : tests check_68a446d89fc1_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第三十条（节选）　本市与天津市、河北省共同建立京津冀机动车超标排放信息共享平台，对机动车超标排放进行协同监管。
制度和政策行动的记录与成效分核
-/
def check_bb673a918136_30 : Rule :=
  ⟨"本市与天津市、河北省共同", ["建立"], "京津冀机动车超标排放信息共享平台，对机动车超标排放进行协同监管"⟩
theorem rule_bb673a918136_30 (e : Evidence) (f : String → Fact) :
    ((review check_bb673a918136_30 e).1 = .recorded ↔
      check_bb673a918136_30.verbs ≠ [] ∧ e.scope check_bb673a918136_30.context = .yes ∧
      e.sameSubject check_bb673a918136_30.subject = .yes ∧
      ∀ v ∈ check_bb673a918136_30.verbs, e.measure v check_bb673a918136_30.subject = .yes) ∧
    review check_bb673a918136_30 {e with outcome := f} = ((review check_bb673a918136_30 e).1, f check_bb673a918136_30.subject) :=
  ⟨recorded_iff check_bb673a918136_30 e, outcome_independent check_bb673a918136_30 e f⟩
example : tests check_bb673a918136_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第三条（节选）　水土保持工作坚持预防为主、保护优先、全面规划、综合治理、公众参与、损害担责的原则，采取经济、技术、管理等政策和措施，保障首都生态安全。
制度和政策行动的记录与成效分核
-/
def check_59c897e1fced_3 : Rule :=
  ⟨"水土保持工作", ["坚持"], "预防为主、保护优先、全面规划、综合治理、公众参与、损害担责的原则，采取经济、技术、管理等政策和措施，保障首都生态安全"⟩
theorem rule_59c897e1fced_3 (e : Evidence) (f : String → Fact) :
    ((review check_59c897e1fced_3 e).1 = .recorded ↔
      check_59c897e1fced_3.verbs ≠ [] ∧ e.scope check_59c897e1fced_3.context = .yes ∧
      e.sameSubject check_59c897e1fced_3.subject = .yes ∧
      ∀ v ∈ check_59c897e1fced_3.verbs, e.measure v check_59c897e1fced_3.subject = .yes) ∧
    review check_59c897e1fced_3 {e with outcome := f} = ((review check_59c897e1fced_3 e).1, f check_59c897e1fced_3.subject) :=
  ⟨recorded_iff check_59c897e1fced_3 e, outcome_independent check_59c897e1fced_3 e f⟩
example : tests check_59c897e1fced_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第五条（节选）　在国家有关部门的指导下，本市与相关省市建立健全河湖保护管理协作机制，加强河湖保护管理的统筹协调。
制度和政策行动的记录与成效分核
-/
def check_67ba9cb96090_5 : Rule :=
  ⟨"在国家有关部门的指导下，本市与相关省市", ["建立健全"], "河湖保护管理协作机制，加强河湖保护管理的统筹协调"⟩
theorem rule_67ba9cb96090_5 (e : Evidence) (f : String → Fact) :
    ((review check_67ba9cb96090_5 e).1 = .recorded ↔
      check_67ba9cb96090_5.verbs ≠ [] ∧ e.scope check_67ba9cb96090_5.context = .yes ∧
      e.sameSubject check_67ba9cb96090_5.subject = .yes ∧
      ∀ v ∈ check_67ba9cb96090_5.verbs, e.measure v check_67ba9cb96090_5.subject = .yes) ∧
    review check_67ba9cb96090_5 {e with outcome := f} = ((review check_67ba9cb96090_5 e).1, f check_67ba9cb96090_5.subject) :=
  ⟨recorded_iff check_67ba9cb96090_5 e, outcome_independent check_67ba9cb96090_5 e f⟩
example : tests check_67ba9cb96090_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第五条（节选）　本市湿地保护坚持生态优先、全面保护、突出重点、合理利用、持续发展的方针，充分发挥湿地涵养水源、净化水质、蓄洪防旱、调节气候、固碳释氧、改善空气质量和维护生物多样性等功能。
制度和政策行动的记录与成效分核
-/
def check_89753a224609_5 : Rule :=
  ⟨"本市湿地保护", ["坚持"], "生态优先、全面保护、突出重点、合理利用、持续发展的方针，充分发挥湿地涵养水源、净化水质、蓄洪防旱、调节气候、固碳释氧、改善空气质量和维护生物多样性等功能"⟩
theorem rule_89753a224609_5 (e : Evidence) (f : String → Fact) :
    ((review check_89753a224609_5 e).1 = .recorded ↔
      check_89753a224609_5.verbs ≠ [] ∧ e.scope check_89753a224609_5.context = .yes ∧
      e.sameSubject check_89753a224609_5.subject = .yes ∧
      ∀ v ∈ check_89753a224609_5.verbs, e.measure v check_89753a224609_5.subject = .yes) ∧
    review check_89753a224609_5 {e with outcome := f} = ((review check_89753a224609_5 e).1, f check_89753a224609_5.subject) :=
  ⟨recorded_iff check_89753a224609_5 e, outcome_independent check_89753a224609_5 e f⟩
example : tests check_89753a224609_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第三条（节选）　本市燃气管理遵循统筹规划、科学发展，安全第一、规范服务，保障供应、节能高效的原则。
制度和政策行动的记录与成效分核
-/
def check_5f15951357a5_3 : Rule :=
  ⟨"本市燃气管理", ["遵循"], "统筹规划、科学发展，安全第一、规范服务，保障供应、节能高效的原则"⟩
theorem rule_5f15951357a5_3 (e : Evidence) (f : String → Fact) :
    ((review check_5f15951357a5_3 e).1 = .recorded ↔
      check_5f15951357a5_3.verbs ≠ [] ∧ e.scope check_5f15951357a5_3.context = .yes ∧
      e.sameSubject check_5f15951357a5_3.subject = .yes ∧
      ∀ v ∈ check_5f15951357a5_3.verbs, e.measure v check_5f15951357a5_3.subject = .yes) ∧
    review check_5f15951357a5_3 {e with outcome := f} = ((review check_5f15951357a5_3 e).1, f check_5f15951357a5_3.subject) :=
  ⟨recorded_iff check_5f15951357a5_3 e, outcome_independent check_5f15951357a5_3 e f⟩
example : tests check_5f15951357a5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第五条（节选）　本市知识产权保护工作坚持全面、严格、快捷、平等的原则，构建行政监管、司法保护、行业自律、社会监督、公共服务、纠纷多元调处的知识产权保护格局，健全制度完善、运行高效、管理科学、服务优化的知识产权保护体系。
制度和政策行动的记录与成效分核
-/
def check_37cf4ece56e5_5 : Rule :=
  ⟨"本市知识产权保护工作", ["坚持"], "全面、严格、快捷、平等的原则，构建行政监管、司法保护、行业自律、社会监督、公共服务、纠纷多元调处的知识产权保护格局，健全制度完善、运行高效、管理科学、服务优化的知识产权保护体系"⟩
theorem rule_37cf4ece56e5_5 (e : Evidence) (f : String → Fact) :
    ((review check_37cf4ece56e5_5 e).1 = .recorded ↔
      check_37cf4ece56e5_5.verbs ≠ [] ∧ e.scope check_37cf4ece56e5_5.context = .yes ∧
      e.sameSubject check_37cf4ece56e5_5.subject = .yes ∧
      ∀ v ∈ check_37cf4ece56e5_5.verbs, e.measure v check_37cf4ece56e5_5.subject = .yes) ∧
    review check_37cf4ece56e5_5 {e with outcome := f} = ((review check_37cf4ece56e5_5 e).1, f check_37cf4ece56e5_5.subject) :=
  ⟨recorded_iff check_37cf4ece56e5_5 e, outcome_independent check_37cf4ece56e5_5 e f⟩
example : tests check_37cf4ece56e5_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第八条（节选）　支持在国家服务业扩大开放综合示范区、中国（北京）自由贸易试验区、中关村国家自主创新示范区等建设中，根据国家授权，进行知识产权保护体制机制、政策措施等方面的探索创新。
制度和政策行动的记录与成效分核
-/
def check_37cf4ece56e5_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "在国家服务业扩大开放综合示范区、中国（北京）自由贸易试验区、中关村国家自主创新示范区等建设中，根据国家授权，进行知识产权保护体制机制、政策措施等方面的探索创新"⟩
theorem rule_37cf4ece56e5_8 (e : Evidence) (f : String → Fact) :
    ((review check_37cf4ece56e5_8 e).1 = .recorded ↔
      check_37cf4ece56e5_8.verbs ≠ [] ∧ e.scope check_37cf4ece56e5_8.context = .yes ∧
      e.sameSubject check_37cf4ece56e5_8.subject = .yes ∧
      ∀ v ∈ check_37cf4ece56e5_8.verbs, e.measure v check_37cf4ece56e5_8.subject = .yes) ∧
    review check_37cf4ece56e5_8 {e with outcome := f} = ((review check_37cf4ece56e5_8 e).1, f check_37cf4ece56e5_8.subject) :=
  ⟨recorded_iff check_37cf4ece56e5_8 e, outcome_independent check_37cf4ece56e5_8 e f⟩
example : tests check_37cf4ece56e5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第十条（节选）　本市扩大知识产权领域开放合作，支持境外知识产权服务机构、仲裁机构等依法在本市设立机构、开展业务，推动建立国际知识产权交易、运营平台。
制度和政策行动的记录与成效分核
-/
def check_37cf4ece56e5_10 : Rule :=
  ⟨"本市扩大知识产权领域开放合作，", ["支持"], "境外知识产权服务机构、仲裁机构等依法在本市设立机构、开展业务，推动建立国际知识产权交易、运营平台"⟩
theorem rule_37cf4ece56e5_10 (e : Evidence) (f : String → Fact) :
    ((review check_37cf4ece56e5_10 e).1 = .recorded ↔
      check_37cf4ece56e5_10.verbs ≠ [] ∧ e.scope check_37cf4ece56e5_10.context = .yes ∧
      e.sameSubject check_37cf4ece56e5_10.subject = .yes ∧
      ∀ v ∈ check_37cf4ece56e5_10.verbs, e.measure v check_37cf4ece56e5_10.subject = .yes) ∧
    review check_37cf4ece56e5_10 {e with outcome := f} = ((review check_37cf4ece56e5_10 e).1, f check_37cf4ece56e5_10.subject) :=
  ⟨recorded_iff check_37cf4ece56e5_10 e, outcome_independent check_37cf4ece56e5_10 e f⟩
example : tests check_37cf4ece56e5_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第十四条（节选）　本市鼓励文化艺术团体、艺术类院校和个人等创作禁毒文化作品，丰富禁毒宣传教育形式。
制度和政策行动的记录与成效分核
-/
def check_ea0d759128f0_14 : Rule :=
  ⟨"本市", ["鼓励"], "文化艺术团体、艺术类院校和个人等创作禁毒文化作品，丰富禁毒宣传教育形式"⟩
theorem rule_ea0d759128f0_14 (e : Evidence) (f : String → Fact) :
    ((review check_ea0d759128f0_14 e).1 = .recorded ↔
      check_ea0d759128f0_14.verbs ≠ [] ∧ e.scope check_ea0d759128f0_14.context = .yes ∧
      e.sameSubject check_ea0d759128f0_14.subject = .yes ∧
      ∀ v ∈ check_ea0d759128f0_14.verbs, e.measure v check_ea0d759128f0_14.subject = .yes) ∧
    review check_ea0d759128f0_14 {e with outcome := f} = ((review check_ea0d759128f0_14 e).1, f check_ea0d759128f0_14.subject) :=
  ⟨recorded_iff check_ea0d759128f0_14 e, outcome_independent check_ea0d759128f0_14 e f⟩
example : tests check_ea0d759128f0_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第三十六条（节选）　街道办事处、乡镇人民政府根据工作需要配备专职社区工作人员，制定社区戒毒、社区康复工作计划，落实社区戒毒、社区康复管理措施。
制度和政策行动的记录与成效分核
-/
def check_ea0d759128f0_36 : Rule :=
  ⟨"街道办事处、乡镇人民政府根据工作需要配备专职社区工作人员，", ["制定"], "社区戒毒、社区康复工作计划，落实社区戒毒、社区康复管理措施"⟩
theorem rule_ea0d759128f0_36 (e : Evidence) (f : String → Fact) :
    ((review check_ea0d759128f0_36 e).1 = .recorded ↔
      check_ea0d759128f0_36.verbs ≠ [] ∧ e.scope check_ea0d759128f0_36.context = .yes ∧
      e.sameSubject check_ea0d759128f0_36.subject = .yes ∧
      ∀ v ∈ check_ea0d759128f0_36.verbs, e.measure v check_ea0d759128f0_36.subject = .yes) ∧
    review check_ea0d759128f0_36 {e with outcome := f} = ((review check_ea0d759128f0_36 e).1, f check_ea0d759128f0_36.subject) :=
  ⟨recorded_iff check_ea0d759128f0_36 e, outcome_independent check_ea0d759128f0_36 e f⟩
example : tests check_ea0d759128f0_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第三十七条（节选）　本市支持戒毒康复场所为自愿戒毒、社区戒毒、社区康复人员提供科学、规范的戒毒康复指导与治疗、心理干预、就业指导等专业服务，与街道办事处、乡镇人民政府建立合作机制，为社区戒毒、社区康复工作提供支持。
制度和政策行动的记录与成效分核
-/
def check_ea0d759128f0_37 : Rule :=
  ⟨"本市", ["支持"], "戒毒康复场所为自愿戒毒、社区戒毒、社区康复人员提供科学、规范的戒毒康复指导与治疗、心理干预、就业指导等专业服务，与街道办事处、乡镇人民政府建立合作机制，为社区戒毒、社区康复工作提供支持"⟩
theorem rule_ea0d759128f0_37 (e : Evidence) (f : String → Fact) :
    ((review check_ea0d759128f0_37 e).1 = .recorded ↔
      check_ea0d759128f0_37.verbs ≠ [] ∧ e.scope check_ea0d759128f0_37.context = .yes ∧
      e.sameSubject check_ea0d759128f0_37.subject = .yes ∧
      ∀ v ∈ check_ea0d759128f0_37.verbs, e.measure v check_ea0d759128f0_37.subject = .yes) ∧
    review check_ea0d759128f0_37 {e with outcome := f} = ((review check_ea0d759128f0_37 e).1, f check_ea0d759128f0_37.subject) :=
  ⟨recorded_iff check_ea0d759128f0_37 e, outcome_independent check_ea0d759128f0_37 e f⟩
example : tests check_ea0d759128f0_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第四十六条（节选）　鼓励科研机构、高等院校和种子企业引进国内外高层次人才，对符合本市有关规定的高层次人才给予相应政策支持。
制度和政策行动的记录与成效分核
-/
def check_ea7d5f1b9db0_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "科研机构、高等院校和种子企业引进国内外高层次人才，对符合本市有关规定的高层次人才给予相应政策支持"⟩
theorem rule_ea7d5f1b9db0_46 (e : Evidence) (f : String → Fact) :
    ((review check_ea7d5f1b9db0_46 e).1 = .recorded ↔
      check_ea7d5f1b9db0_46.verbs ≠ [] ∧ e.scope check_ea7d5f1b9db0_46.context = .yes ∧
      e.sameSubject check_ea7d5f1b9db0_46.subject = .yes ∧
      ∀ v ∈ check_ea7d5f1b9db0_46.verbs, e.measure v check_ea7d5f1b9db0_46.subject = .yes) ∧
    review check_ea7d5f1b9db0_46 {e with outcome := f} = ((review check_ea7d5f1b9db0_46 e).1, f check_ea7d5f1b9db0_46.subject) :=
  ⟨recorded_iff check_ea7d5f1b9db0_46 e, outcome_independent check_ea7d5f1b9db0_46 e f⟩
example : tests check_ea7d5f1b9db0_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第三条（节选）　本市精神卫生工作遵循属地管理原则，坚持预防为主、防治结合、重点干预、广泛覆盖、依法管理的方针，建立政府领导、部门合作、社会参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_20a816d10e6c_3 : Rule :=
  ⟨"本市精神卫生工作", ["遵循"], "属地管理原则，坚持预防为主、防治结合、重点干预、广泛覆盖、依法管理的方针，建立政府领导、部门合作、社会参与的工作机制"⟩
theorem rule_20a816d10e6c_3 (e : Evidence) (f : String → Fact) :
    ((review check_20a816d10e6c_3 e).1 = .recorded ↔
      check_20a816d10e6c_3.verbs ≠ [] ∧ e.scope check_20a816d10e6c_3.context = .yes ∧
      e.sameSubject check_20a816d10e6c_3.subject = .yes ∧
      ∀ v ∈ check_20a816d10e6c_3.verbs, e.measure v check_20a816d10e6c_3.subject = .yes) ∧
    review check_20a816d10e6c_3 {e with outcome := f} = ((review check_20a816d10e6c_3 e).1, f check_20a816d10e6c_3.subject) :=
  ⟨recorded_iff check_20a816d10e6c_3 e, outcome_independent check_20a816d10e6c_3 e f⟩
example : tests check_20a816d10e6c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二条（节选）　本市围绕首都城市战略定位，以党建引领基层治理创新，充分发挥党组织总揽全局、协调各方、服务群众的作用，立足基层服务管理，深化街道管理体制改革，构建党建引领、区域统筹、条块协同、上下联动、共建共享的街道工作新格局，建设新时代文明街道、活力街道、宜居街道和平安街道。
制度和政策行动的记录与成效分核
-/
def check_bb64a57ec8c1_2 : Rule :=
  ⟨"本市围绕首都城市战略定位，以党建引领基层治理创新，充分发挥党组织总揽全局、协调各方、服务群众的作用，立足基层服务管理，", ["深化"], "街道管理体制改革，构建党建引领、区域统筹、条块协同、上下联动、共建共享的街道工作新格局，建设新时代文明街道、活力街道、宜居街道和平安街道"⟩
theorem rule_bb64a57ec8c1_2 (e : Evidence) (f : String → Fact) :
    ((review check_bb64a57ec8c1_2 e).1 = .recorded ↔
      check_bb64a57ec8c1_2.verbs ≠ [] ∧ e.scope check_bb64a57ec8c1_2.context = .yes ∧
      e.sameSubject check_bb64a57ec8c1_2.subject = .yes ∧
      ∀ v ∈ check_bb64a57ec8c1_2.verbs, e.measure v check_bb64a57ec8c1_2.subject = .yes) ∧
    review check_bb64a57ec8c1_2 {e with outcome := f} = ((review check_bb64a57ec8c1_2 e).1, f check_bb64a57ec8c1_2.subject) :=
  ⟨recorded_iff check_bb64a57ec8c1_2 e, outcome_independent check_bb64a57ec8c1_2 e f⟩
example : tests check_bb64a57ec8c1_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十八条（节选）　市、区人民政府综合考虑街道功能定位、区域面积、人口规模等因素，优化资源配置，整合基层的审批、服务、执法等方面力量，推动治理重心下移，推动人员力量向街道办事处倾斜。
制度和政策行动的记录与成效分核
-/
def check_bb64a57ec8c1_38 : Rule :=
  ⟨"市、区人民政府综合考虑街道功能定位、区域面积、人口规模等因素，", ["优化"], "资源配置，整合基层的审批、服务、执法等方面力量，推动治理重心下移，推动人员力量向街道办事处倾斜"⟩
theorem rule_bb64a57ec8c1_38 (e : Evidence) (f : String → Fact) :
    ((review check_bb64a57ec8c1_38 e).1 = .recorded ↔
      check_bb64a57ec8c1_38.verbs ≠ [] ∧ e.scope check_bb64a57ec8c1_38.context = .yes ∧
      e.sameSubject check_bb64a57ec8c1_38.subject = .yes ∧
      ∀ v ∈ check_bb64a57ec8c1_38.verbs, e.measure v check_bb64a57ec8c1_38.subject = .yes) ∧
    review check_bb64a57ec8c1_38 {e with outcome := f} = ((review check_bb64a57ec8c1_38 e).1, f check_bb64a57ec8c1_38.subject) :=
  ⟨recorded_iff check_bb64a57ec8c1_38 e, outcome_independent check_bb64a57ec8c1_38 e f⟩
example : tests check_bb64a57ec8c1_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第九条（节选）　本市依法对野生动物实行分级分类保护。
制度和政策行动的记录与成效分核
-/
def check_57c160480a31_9 : Rule :=
  ⟨"本市依法对野生动物", ["实行"], "分级分类保护"⟩
theorem rule_57c160480a31_9 (e : Evidence) (f : String → Fact) :
    ((review check_57c160480a31_9 e).1 = .recorded ↔
      check_57c160480a31_9.verbs ≠ [] ∧ e.scope check_57c160480a31_9.context = .yes ∧
      e.sameSubject check_57c160480a31_9.subject = .yes ∧
      ∀ v ∈ check_57c160480a31_9.verbs, e.measure v check_57c160480a31_9.subject = .yes) ∧
    review check_57c160480a31_9 {e with outcome := f} = ((review check_57c160480a31_9 e).1, f check_57c160480a31_9.subject) :=
  ⟨recorded_iff check_57c160480a31_9 e, outcome_independent check_57c160480a31_9 e f⟩
example : tests check_57c160480a31_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十二条（节选）　本市对代表性项目按照存续状态和项目类别实行分类保护。
制度和政策行动的记录与成效分核
-/
def check_b5d83e6244aa_32 : Rule :=
  ⟨"本市对代表性项目按照存续状态和项目类别", ["实行"], "分类保护"⟩
theorem rule_b5d83e6244aa_32 (e : Evidence) (f : String → Fact) :
    ((review check_b5d83e6244aa_32 e).1 = .recorded ↔
      check_b5d83e6244aa_32.verbs ≠ [] ∧ e.scope check_b5d83e6244aa_32.context = .yes ∧
      e.sameSubject check_b5d83e6244aa_32.subject = .yes ∧
      ∀ v ∈ check_b5d83e6244aa_32.verbs, e.measure v check_b5d83e6244aa_32.subject = .yes) ∧
    review check_b5d83e6244aa_32 {e with outcome := f} = ((review check_b5d83e6244aa_32 e).1, f check_b5d83e6244aa_32.subject) :=
  ⟨recorded_iff check_b5d83e6244aa_32 e, outcome_independent check_b5d83e6244aa_32 e f⟩
example : tests check_b5d83e6244aa_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
