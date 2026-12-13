import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十二条（节选）　鼓励和支持优质农产品生产者通过土地流转、托管及半托管、集中经营等方式，推进优质农产品规模化种植。
两项措施逐项核对
-/
def check_bc943311556c_12 : Rule :=
  ⟨"", ["鼓励", "支持"], "优质农产品生产者通过土地流转、托管及半托管、集中经营等方式，推进优质农产品规模化种植"⟩
theorem rule_bc943311556c_12 (e : Evidence) (f : String → Fact) :
    ((review check_bc943311556c_12 e).1 = .recorded ↔
      check_bc943311556c_12.verbs ≠ [] ∧ e.scope check_bc943311556c_12.context = .yes ∧
      e.sameSubject check_bc943311556c_12.subject = .yes ∧
      ∀ v ∈ check_bc943311556c_12.verbs, e.measure v check_bc943311556c_12.subject = .yes) ∧
    review check_bc943311556c_12 {e with outcome := f} = ((review check_bc943311556c_12 e).1, f check_bc943311556c_12.subject) :=
  ⟨recorded_iff check_bc943311556c_12 e, outcome_independent check_bc943311556c_12 e f⟩
example : tests check_bc943311556c_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第七条（节选）　自治州、县（市）人民政府和园区管理机构应当建立健全促进全域旅游发展财政投入保障机制，将支持全域旅游发展资金列入财政预算予以保障，用于促进全域旅游发展的基础设施建设和旅游公共服务、旅游形象推广等。
工作措施与目标分列核对
-/
def check_a4761baa7bf7_7 : Rule :=
  ⟨"自治州、县（市）人民政府和园区管理机构应当", ["建立"], "健全促进全域旅游发展财政投入保障机制，将支持全域旅游发展资金列入财政预算予以保障，用于促进全域旅游发展的基础设施建设和旅游公共服务、旅游形象推广等"⟩
theorem rule_a4761baa7bf7_7 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_7 e).1 = .recorded ↔
      check_a4761baa7bf7_7.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_7.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_7.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_7.verbs, e.measure v check_a4761baa7bf7_7.subject = .yes) ∧
    review check_a4761baa7bf7_7 {e with outcome := f} = ((review check_a4761baa7bf7_7 e).1, f check_a4761baa7bf7_7.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_7 e, outcome_independent check_a4761baa7bf7_7 e f⟩
example : tests check_a4761baa7bf7_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十七条（节选）　鼓励和引导各类社会资本创新文化节庆旅游、乡村旅游、康养旅游、冰雪旅游、工业旅游、红色旅游和研学旅游等产品，促进旅游相关业态发展。
两项措施逐项核对
-/
def check_a4761baa7bf7_17 : Rule :=
  ⟨"", ["鼓励", "引导"], "各类社会资本创新文化节庆旅游、乡村旅游、康养旅游、冰雪旅游、工业旅游、红色旅游和研学旅游等产品，促进旅游相关业态发展"⟩
theorem rule_a4761baa7bf7_17 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_17 e).1 = .recorded ↔
      check_a4761baa7bf7_17.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_17.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_17.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_17.verbs, e.measure v check_a4761baa7bf7_17.subject = .yes) ∧
    review check_a4761baa7bf7_17 {e with outcome := f} = ((review check_a4761baa7bf7_17 e).1, f check_a4761baa7bf7_17.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_17 e, outcome_independent check_a4761baa7bf7_17 e f⟩
example : tests check_a4761baa7bf7_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十八条（节选）　鼓励和支持世界文化遗产、非物质文化遗产、文物遗迹等的研究、保护和利用，推进博物馆、纪念馆、非物质文化遗产传承展示馆、村史馆等公共场馆常态化开放，开展文化、文物旅游，促进优秀传统文化与旅游融合发展。
两项措施逐项核对
-/
def check_a4761baa7bf7_18 : Rule :=
  ⟨"", ["鼓励", "支持"], "世界文化遗产、非物质文化遗产、文物遗迹等的研究、保护和利用，推进博物馆、纪念馆、非物质文化遗产传承展示馆、村史馆等公共场馆常态化开放，开展文化、文物旅游，促进优秀传统文化与旅游融合发展"⟩
theorem rule_a4761baa7bf7_18 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_18 e).1 = .recorded ↔
      check_a4761baa7bf7_18.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_18.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_18.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_18.verbs, e.measure v check_a4761baa7bf7_18.subject = .yes) ∧
    review check_a4761baa7bf7_18 {e with outcome := f} = ((review check_a4761baa7bf7_18 e).1, f check_a4761baa7bf7_18.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_18 e, outcome_independent check_a4761baa7bf7_18 e f⟩
example : tests check_a4761baa7bf7_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十九条（节选）　鼓励文化创意、影视制作、演艺娱乐等各类文化产业与旅游融合发展。
工作措施与目标分列核对
-/
def check_a4761baa7bf7_19 : Rule :=
  ⟨"", ["鼓励"], "文化创意、影视制作、演艺娱乐等各类文化产业与旅游融合发展"⟩
theorem rule_a4761baa7bf7_19 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_19 e).1 = .recorded ↔
      check_a4761baa7bf7_19.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_19.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_19.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_19.verbs, e.measure v check_a4761baa7bf7_19.subject = .yes) ∧
    review check_a4761baa7bf7_19 {e with outcome := f} = ((review check_a4761baa7bf7_19 e).1, f check_a4761baa7bf7_19.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_19 e, outcome_independent check_a4761baa7bf7_19 e f⟩
example : tests check_a4761baa7bf7_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十四条（节选）　鼓励和支持旅游经营者因地制宜建设季节性开放的滑雪场和室内外冰上运动设施，开发具有大众化、娱乐性、体验性的冰雪运动项目，发展冰雪休闲度假主题旅游、冰雪风情节、冰雪雕刻艺术展、冬捕活动等旅游产品，打造冬季冰雪旅游休闲目的地。
两项措施逐项核对
-/
def check_a4761baa7bf7_24 : Rule :=
  ⟨"", ["鼓励", "支持"], "旅游经营者因地制宜建设季节性开放的滑雪场和室内外冰上运动设施，开发具有大众化、娱乐性、体验性的冰雪运动项目，发展冰雪休闲度假主题旅游、冰雪风情节、冰雪雕刻艺术展、冬捕活动等旅游产品，打造冬季冰雪旅游休闲目的地"⟩
theorem rule_a4761baa7bf7_24 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_24 e).1 = .recorded ↔
      check_a4761baa7bf7_24.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_24.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_24.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_24.verbs, e.measure v check_a4761baa7bf7_24.subject = .yes) ∧
    review check_a4761baa7bf7_24 {e with outcome := f} = ((review check_a4761baa7bf7_24 e).1, f check_a4761baa7bf7_24.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_24 e, outcome_independent check_a4761baa7bf7_24 e f⟩
example : tests check_a4761baa7bf7_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十五条（节选）　鼓励和支持发展休闲观光业，建设农业公园、沙漠公园，地质公园、森林公园、湿地公园等生态旅游观光区。
两项措施逐项核对
-/
def check_a4761baa7bf7_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "发展休闲观光业，建设农业公园、沙漠公园，地质公园、森林公园、湿地公园等生态旅游观光区"⟩
theorem rule_a4761baa7bf7_25 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_25 e).1 = .recorded ↔
      check_a4761baa7bf7_25.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_25.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_25.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_25.verbs, e.measure v check_a4761baa7bf7_25.subject = .yes) ∧
    review check_a4761baa7bf7_25 {e with outcome := f} = ((review check_a4761baa7bf7_25 e).1, f check_a4761baa7bf7_25.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_25 e, outcome_independent check_a4761baa7bf7_25 e f⟩
example : tests check_a4761baa7bf7_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十一条（节选）　鼓励和支持社会资本依法通过租赁、承包、合作、入股等方式，对旅游资源丰富的乡村实施整体开发，投资建设民宿客栈、农家乐、休闲农庄、田园综合体等项目，开发乡村旅游产品。
两项措施逐项核对
-/
def check_a4761baa7bf7_41 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会资本依法通过租赁、承包、合作、入股等方式，对旅游资源丰富的乡村实施整体开发，投资建设民宿客栈、农家乐、休闲农庄、田园综合体等项目，开发乡村旅游产品"⟩
theorem rule_a4761baa7bf7_41 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_41 e).1 = .recorded ↔
      check_a4761baa7bf7_41.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_41.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_41.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_41.verbs, e.measure v check_a4761baa7bf7_41.subject = .yes) ∧
    review check_a4761baa7bf7_41 {e with outcome := f} = ((review check_a4761baa7bf7_41 e).1, f check_a4761baa7bf7_41.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_41 e, outcome_independent check_a4761baa7bf7_41 e f⟩
example : tests check_a4761baa7bf7_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五十四条（节选）　鼓励、扶持建立各类旅游行业协会，依法维护会员的合法权益，开展行业自律和各种旅游活动，为会员提供全域旅游市场拓展、产品推介、交流合作、业务培训等服务。
两项措施逐项核对
-/
def check_a4761baa7bf7_54 : Rule :=
  ⟨"", ["鼓励", "扶持"], "建立各类旅游行业协会，依法维护会员的合法权益，开展行业自律和各种旅游活动，为会员提供全域旅游市场拓展、产品推介、交流合作、业务培训等服务"⟩
theorem rule_a4761baa7bf7_54 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_54 e).1 = .recorded ↔
      check_a4761baa7bf7_54.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_54.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_54.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_54.verbs, e.measure v check_a4761baa7bf7_54.subject = .yes) ∧
    review check_a4761baa7bf7_54 {e with outcome := f} = ((review check_a4761baa7bf7_54 e).1, f check_a4761baa7bf7_54.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_54 e, outcome_independent check_a4761baa7bf7_54 e f⟩
example : tests check_a4761baa7bf7_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五十五条（节选）　自治州、县（市）人民政府应当建立健全旅游投诉统一受理和快速处理机制，公布旅游投诉电话、网站等。
工作措施与目标分列核对
-/
def check_a4761baa7bf7_55 : Rule :=
  ⟨"自治州、县（市）人民政府应当", ["建立"], "健全旅游投诉统一受理和快速处理机制，公布旅游投诉电话、网站等"⟩
theorem rule_a4761baa7bf7_55 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_55 e).1 = .recorded ↔
      check_a4761baa7bf7_55.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_55.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_55.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_55.verbs, e.measure v check_a4761baa7bf7_55.subject = .yes) ∧
    review check_a4761baa7bf7_55 {e with outcome := f} = ((review check_a4761baa7bf7_55 e).1, f check_a4761baa7bf7_55.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_55 e, outcome_independent check_a4761baa7bf7_55 e f⟩
example : tests check_a4761baa7bf7_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第十条（节选）　自治州各级人民政府积极引导社会力量参与居家养老服务，通过公建民营等方式，加大政策扶持力度，促进养老服务市场化、产业化发展。
工作措施与目标分列核对
-/
def check_9e806c429d3f_10 : Rule :=
  ⟨"自治州各级人民政府积极", ["引导"], "社会力量参与居家养老服务，通过公建民营等方式，加大政策扶持力度，促进养老服务市场化、产业化发展"⟩
theorem rule_9e806c429d3f_10 (e : Evidence) (f : String → Fact) :
    ((review check_9e806c429d3f_10 e).1 = .recorded ↔
      check_9e806c429d3f_10.verbs ≠ [] ∧ e.scope check_9e806c429d3f_10.context = .yes ∧
      e.sameSubject check_9e806c429d3f_10.subject = .yes ∧
      ∀ v ∈ check_9e806c429d3f_10.verbs, e.measure v check_9e806c429d3f_10.subject = .yes) ∧
    review check_9e806c429d3f_10 {e with outcome := f} = ((review check_9e806c429d3f_10 e).1, f check_9e806c429d3f_10.subject) :=
  ⟨recorded_iff check_9e806c429d3f_10 e, outcome_independent check_9e806c429d3f_10 e f⟩
example : tests check_9e806c429d3f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第十条（节选）　引导和推行煤矿企业与煤矿安全监管部门签订煤矿安全智能化建设承诺书，承诺内容包含建设目标、建设内容、任务进度、组织保障、资金保障、措施保障等。
两项措施逐项核对
-/
def check_72517a167d62_10 : Rule :=
  ⟨"", ["引导", "推行"], "煤矿企业与煤矿安全监管部门签订煤矿安全智能化建设承诺书，承诺内容包含建设目标、建设内容、任务进度、组织保障、资金保障、措施保障等"⟩
theorem rule_72517a167d62_10 (e : Evidence) (f : String → Fact) :
    ((review check_72517a167d62_10 e).1 = .recorded ↔
      check_72517a167d62_10.verbs ≠ [] ∧ e.scope check_72517a167d62_10.context = .yes ∧
      e.sameSubject check_72517a167d62_10.subject = .yes ∧
      ∀ v ∈ check_72517a167d62_10.verbs, e.measure v check_72517a167d62_10.subject = .yes) ∧
    review check_72517a167d62_10 {e with outcome := f} = ((review check_72517a167d62_10 e).1, f check_72517a167d62_10.subject) :=
  ⟨recorded_iff check_72517a167d62_10 e, outcome_independent check_72517a167d62_10 e f⟩
example : tests check_72517a167d62_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第十二条（节选）　鼓励煤矿企业与高等院校、科研院所深度产学研用融合，建立示范性实习实践基地。
工作措施与目标分列核对
-/
def check_72517a167d62_12 : Rule :=
  ⟨"", ["鼓励"], "煤矿企业与高等院校、科研院所深度产学研用融合，建立示范性实习实践基地"⟩
theorem rule_72517a167d62_12 (e : Evidence) (f : String → Fact) :
    ((review check_72517a167d62_12 e).1 = .recorded ↔
      check_72517a167d62_12.verbs ≠ [] ∧ e.scope check_72517a167d62_12.context = .yes ∧
      e.sameSubject check_72517a167d62_12.subject = .yes ∧
      ∀ v ∈ check_72517a167d62_12.verbs, e.measure v check_72517a167d62_12.subject = .yes) ∧
    review check_72517a167d62_12 {e with outcome := f} = ((review check_72517a167d62_12 e).1, f check_72517a167d62_12.subject) :=
  ⟨recorded_iff check_72517a167d62_12 e, outcome_independent check_72517a167d62_12 e f⟩
example : tests check_72517a167d62_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第十三条（节选）　鼓励煤矿企业建成安全智能化示范煤矿，推广建设及管理经验，发挥示范引领作用。
工作措施与目标分列核对
-/
def check_72517a167d62_13 : Rule :=
  ⟨"", ["鼓励"], "煤矿企业建成安全智能化示范煤矿，推广建设及管理经验，发挥示范引领作用"⟩
theorem rule_72517a167d62_13 (e : Evidence) (f : String → Fact) :
    ((review check_72517a167d62_13 e).1 = .recorded ↔
      check_72517a167d62_13.verbs ≠ [] ∧ e.scope check_72517a167d62_13.context = .yes ∧
      e.sameSubject check_72517a167d62_13.subject = .yes ∧
      ∀ v ∈ check_72517a167d62_13.verbs, e.measure v check_72517a167d62_13.subject = .yes) ∧
    review check_72517a167d62_13 {e with outcome := f} = ((review check_72517a167d62_13 e).1, f check_72517a167d62_13.subject) :=
  ⟨recorded_iff check_72517a167d62_13 e, outcome_independent check_72517a167d62_13 e f⟩
example : tests check_72517a167d62_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
