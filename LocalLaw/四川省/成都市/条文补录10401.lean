import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第五条（节选）　本市推动建立区域、部门间专利保护与促进工作协作机制，推动信息共享、执法互助、监管互动。
工作措施与目标分列核对
-/
def check_44591fc634ca_5 : Rule :=
  ⟨"本市", ["推动"], "建立区域、部门间专利保护与促进工作协作机制，推动信息共享、执法互助、监管互动"⟩
theorem rule_44591fc634ca_5 (e : Evidence) (f : String → Fact) :
    ((review check_44591fc634ca_5 e).1 = .recorded ↔
      check_44591fc634ca_5.verbs ≠ [] ∧ e.scope check_44591fc634ca_5.context = .yes ∧
      e.sameSubject check_44591fc634ca_5.subject = .yes ∧
      ∀ v ∈ check_44591fc634ca_5.verbs, e.measure v check_44591fc634ca_5.subject = .yes) ∧
    review check_44591fc634ca_5 {e with outcome := f} = ((review check_44591fc634ca_5 e).1, f check_44591fc634ca_5.subject) :=
  ⟨recorded_iff check_44591fc634ca_5 e, outcome_independent check_44591fc634ca_5 e f⟩
example : tests check_44591fc634ca_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第三十条（节选）　本市鼓励和促进外商投资，保障外国投资者和外商投资企业依法平等享受涉企优惠政策，完善外商投资促进、项目跟踪服务和投诉协调工作机制。
两项措施逐项核对
-/
def check_aafa900937ca_30 : Rule :=
  ⟨"本市", ["鼓励", "促进"], "外商投资，保障外国投资者和外商投资企业依法平等享受涉企优惠政策，完善外商投资促进、项目跟踪服务和投诉协调工作机制"⟩
theorem rule_aafa900937ca_30 (e : Evidence) (f : String → Fact) :
    ((review check_aafa900937ca_30 e).1 = .recorded ↔
      check_aafa900937ca_30.verbs ≠ [] ∧ e.scope check_aafa900937ca_30.context = .yes ∧
      e.sameSubject check_aafa900937ca_30.subject = .yes ∧
      ∀ v ∈ check_aafa900937ca_30.verbs, e.measure v check_aafa900937ca_30.subject = .yes) ∧
    review check_aafa900937ca_30 {e with outcome := f} = ((review check_aafa900937ca_30 e).1, f check_aafa900937ca_30.subject) :=
  ⟨recorded_iff check_aafa900937ca_30 e, outcome_independent check_aafa900937ca_30 e f⟩
example : tests check_aafa900937ca_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十二条（节选）　本市支持产业功能区创新会展与产业融合的发展模式，鼓励举办与主导产业契合度高、标识度强、显示度鲜明的品牌会展活动，提高产业功能区集聚度和产业能级，促进会展与产业一体化发展，形成会展与产业功能区利益共享格局。
工作措施与目标分列核对
-/
def check_4043a63a668d_12 : Rule :=
  ⟨"本市", ["支持"], "产业功能区创新会展与产业融合的发展模式，鼓励举办与主导产业契合度高、标识度强、显示度鲜明的品牌会展活动，提高产业功能区集聚度和产业能级，促进会展与产业一体化发展，形成会展与产业功能区利益共享格局"⟩
theorem rule_4043a63a668d_12 (e : Evidence) (f : String → Fact) :
    ((review check_4043a63a668d_12 e).1 = .recorded ↔
      check_4043a63a668d_12.verbs ≠ [] ∧ e.scope check_4043a63a668d_12.context = .yes ∧
      e.sameSubject check_4043a63a668d_12.subject = .yes ∧
      ∀ v ∈ check_4043a63a668d_12.verbs, e.measure v check_4043a63a668d_12.subject = .yes) ∧
    review check_4043a63a668d_12 {e with outcome := f} = ((review check_4043a63a668d_12 e).1, f check_4043a63a668d_12.subject) :=
  ⟨recorded_iff check_4043a63a668d_12 e, outcome_independent check_4043a63a668d_12 e f⟩
example : tests check_4043a63a668d_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十七条（节选）　本市培育发展竞赛表演、健身休闲、场馆服务、体育培训、体育经纪等体育服务业，优化产品和服务供给，满足群众健康生活需求。
工作措施与目标分列核对
-/
def check_96e70077625b_37 : Rule :=
  ⟨"本市", ["培育"], "发展竞赛表演、健身休闲、场馆服务、体育培训、体育经纪等体育服务业，优化产品和服务供给，满足群众健康生活需求"⟩
theorem rule_96e70077625b_37 (e : Evidence) (f : String → Fact) :
    ((review check_96e70077625b_37 e).1 = .recorded ↔
      check_96e70077625b_37.verbs ≠ [] ∧ e.scope check_96e70077625b_37.context = .yes ∧
      e.sameSubject check_96e70077625b_37.subject = .yes ∧
      ∀ v ∈ check_96e70077625b_37.verbs, e.measure v check_96e70077625b_37.subject = .yes) ∧
    review check_96e70077625b_37 {e with outcome := f} = ((review check_96e70077625b_37 e).1, f check_96e70077625b_37.subject) :=
  ⟨recorded_iff check_96e70077625b_37 e, outcome_independent check_96e70077625b_37 e f⟩
example : tests check_96e70077625b_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十五条（节选）　鼓励和支持律师、律师事务所参与基层社会治理，为人民群众提供法律咨询、矛盾纠纷化解等法律服务，引导当事人通过和解、调解、公证、仲裁等非诉讼方式解决纠纷，推动基层治理法治化。
两项措施逐项核对
-/
def check_ec88b77a0d40_15 : Rule :=
  ⟨"", ["鼓励", "支持"], "律师、律师事务所参与基层社会治理，为人民群众提供法律咨询、矛盾纠纷化解等法律服务，引导当事人通过和解、调解、公证、仲裁等非诉讼方式解决纠纷，推动基层治理法治化"⟩
theorem rule_ec88b77a0d40_15 (e : Evidence) (f : String → Fact) :
    ((review check_ec88b77a0d40_15 e).1 = .recorded ↔
      check_ec88b77a0d40_15.verbs ≠ [] ∧ e.scope check_ec88b77a0d40_15.context = .yes ∧
      e.sameSubject check_ec88b77a0d40_15.subject = .yes ∧
      ∀ v ∈ check_ec88b77a0d40_15.verbs, e.measure v check_ec88b77a0d40_15.subject = .yes) ∧
    review check_ec88b77a0d40_15 {e with outcome := f} = ((review check_ec88b77a0d40_15 e).1, f check_ec88b77a0d40_15.subject) :=
  ⟨recorded_iff check_ec88b77a0d40_15 e, outcome_independent check_ec88b77a0d40_15 e f⟩
example : tests check_ec88b77a0d40_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第四十六条（节选）　本市鼓励和引导各类金融机构创新金融产品和服务方式，加大金融对养老服务业的支持力度。
两项措施逐项核对
-/
def check_f429f881d0e9_46 : Rule :=
  ⟨"本市", ["鼓励", "引导"], "各类金融机构创新金融产品和服务方式，加大金融对养老服务业的支持力度"⟩
theorem rule_f429f881d0e9_46 (e : Evidence) (f : String → Fact) :
    ((review check_f429f881d0e9_46 e).1 = .recorded ↔
      check_f429f881d0e9_46.verbs ≠ [] ∧ e.scope check_f429f881d0e9_46.context = .yes ∧
      e.sameSubject check_f429f881d0e9_46.subject = .yes ∧
      ∀ v ∈ check_f429f881d0e9_46.verbs, e.measure v check_f429f881d0e9_46.subject = .yes) ∧
    review check_f429f881d0e9_46 {e with outcome := f} = ((review check_f429f881d0e9_46 e).1, f check_f429f881d0e9_46.subject) :=
  ⟨recorded_iff check_f429f881d0e9_46 e, outcome_independent check_f429f881d0e9_46 e f⟩
example : tests check_f429f881d0e9_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十九条（节选）　鼓励地铁站点周边范围内地下公共通行系统设施的互连互通。
工作措施与目标分列核对
-/
def check_e8fa2328d344_39 : Rule :=
  ⟨"", ["鼓励"], "地铁站点周边范围内地下公共通行系统设施的互连互通"⟩
theorem rule_e8fa2328d344_39 (e : Evidence) (f : String → Fact) :
    ((review check_e8fa2328d344_39 e).1 = .recorded ↔
      check_e8fa2328d344_39.verbs ≠ [] ∧ e.scope check_e8fa2328d344_39.context = .yes ∧
      e.sameSubject check_e8fa2328d344_39.subject = .yes ∧
      ∀ v ∈ check_e8fa2328d344_39.verbs, e.measure v check_e8fa2328d344_39.subject = .yes) ∧
    review check_e8fa2328d344_39 {e with outcome := f} = ((review check_e8fa2328d344_39 e).1, f check_e8fa2328d344_39.subject) :=
  ⟨recorded_iff check_e8fa2328d344_39 e, outcome_independent check_e8fa2328d344_39 e f⟩
example : tests check_e8fa2328d344_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第五条（节选）　本市积极推进新技术、新能源、新设备在客运出租汽车经营服务、安全管理等方面的应用。
工作措施与目标分列核对
-/
def check_113683b3c590_5 : Rule :=
  ⟨"本市积极", ["推进"], "新技术、新能源、新设备在客运出租汽车经营服务、安全管理等方面的应用"⟩
theorem rule_113683b3c590_5 (e : Evidence) (f : String → Fact) :
    ((review check_113683b3c590_5 e).1 = .recorded ↔
      check_113683b3c590_5.verbs ≠ [] ∧ e.scope check_113683b3c590_5.context = .yes ∧
      e.sameSubject check_113683b3c590_5.subject = .yes ∧
      ∀ v ∈ check_113683b3c590_5.verbs, e.measure v check_113683b3c590_5.subject = .yes) ∧
    review check_113683b3c590_5 {e with outcome := f} = ((review check_113683b3c590_5 e).1, f check_113683b3c590_5.subject) :=
  ⟨recorded_iff check_113683b3c590_5 e, outcome_independent check_113683b3c590_5 e f⟩
example : tests check_113683b3c590_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第九条（节选）　鼓励和提倡社区居民委员会组织社区成员制定维护市容和环境卫生的公约，动员社区成员参加市容和环境卫生的治理和维护工作，创造整洁、优美、文明的环境。
两项措施逐项核对
-/
def check_20990d653258_9 : Rule :=
  ⟨"", ["鼓励", "提倡"], "社区居民委员会组织社区成员制定维护市容和环境卫生的公约，动员社区成员参加市容和环境卫生的治理和维护工作，创造整洁、优美、文明的环境"⟩
theorem rule_20990d653258_9 (e : Evidence) (f : String → Fact) :
    ((review check_20990d653258_9 e).1 = .recorded ↔
      check_20990d653258_9.verbs ≠ [] ∧ e.scope check_20990d653258_9.context = .yes ∧
      e.sameSubject check_20990d653258_9.subject = .yes ∧
      ∀ v ∈ check_20990d653258_9.verbs, e.measure v check_20990d653258_9.subject = .yes) ∧
    review check_20990d653258_9 {e with outcome := f} = ((review check_20990d653258_9 e).1, f check_20990d653258_9.subject) :=
  ⟨recorded_iff check_20990d653258_9 e, outcome_independent check_20990d653258_9 e f⟩
example : tests check_20990d653258_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第七条（节选）　本市鼓励建设单位和工程设计单位选用节能环保材料，鼓励施工单位优化施工措施，以减少建筑材料的消耗和建筑垃圾的产生。
工作措施与目标分列核对
-/
def check_56daf865b7ca_7 : Rule :=
  ⟨"本市", ["鼓励"], "建设单位和工程设计单位选用节能环保材料，鼓励施工单位优化施工措施，以减少建筑材料的消耗和建筑垃圾的产生"⟩
theorem rule_56daf865b7ca_7 (e : Evidence) (f : String → Fact) :
    ((review check_56daf865b7ca_7 e).1 = .recorded ↔
      check_56daf865b7ca_7.verbs ≠ [] ∧ e.scope check_56daf865b7ca_7.context = .yes ∧
      e.sameSubject check_56daf865b7ca_7.subject = .yes ∧
      ∀ v ∈ check_56daf865b7ca_7.verbs, e.measure v check_56daf865b7ca_7.subject = .yes) ∧
    review check_56daf865b7ca_7 {e with outcome := f} = ((review check_56daf865b7ca_7 e).1, f check_56daf865b7ca_7.subject) :=
  ⟨recorded_iff check_56daf865b7ca_7 e, outcome_independent check_56daf865b7ca_7 e f⟩
example : tests check_56daf865b7ca_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第五十二条（节选）　本市鼓励和培育生活垃圾分类收集作业、分类物流运输、分类处理、分类设施设备制造、再生资源回收利用等产业发展。
两项措施逐项核对
-/
def check_2a90d6335968_52 : Rule :=
  ⟨"本市", ["鼓励", "培育"], "生活垃圾分类收集作业、分类物流运输、分类处理、分类设施设备制造、再生资源回收利用等产业发展"⟩
theorem rule_2a90d6335968_52 (e : Evidence) (f : String → Fact) :
    ((review check_2a90d6335968_52 e).1 = .recorded ↔
      check_2a90d6335968_52.verbs ≠ [] ∧ e.scope check_2a90d6335968_52.context = .yes ∧
      e.sameSubject check_2a90d6335968_52.subject = .yes ∧
      ∀ v ∈ check_2a90d6335968_52.verbs, e.measure v check_2a90d6335968_52.subject = .yes) ∧
    review check_2a90d6335968_52 {e with outcome := f} = ((review check_2a90d6335968_52 e).1, f check_2a90d6335968_52.subject) :=
  ⟨recorded_iff check_2a90d6335968_52 e, outcome_independent check_2a90d6335968_52 e f⟩
example : tests check_2a90d6335968_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第五十三条（节选）　本市鼓励和支持生活垃圾分类产业集聚和整合，引导企业以资本、技术、管理、品牌为纽带，运用连锁经营等现代组织方式，整合中小企业和个体经营户，实现规模化经营、公司化管理。
两项措施逐项核对
-/
def check_2a90d6335968_53 : Rule :=
  ⟨"本市", ["鼓励", "支持"], "生活垃圾分类产业集聚和整合，引导企业以资本、技术、管理、品牌为纽带，运用连锁经营等现代组织方式，整合中小企业和个体经营户，实现规模化经营、公司化管理"⟩
theorem rule_2a90d6335968_53 (e : Evidence) (f : String → Fact) :
    ((review check_2a90d6335968_53 e).1 = .recorded ↔
      check_2a90d6335968_53.verbs ≠ [] ∧ e.scope check_2a90d6335968_53.context = .yes ∧
      e.sameSubject check_2a90d6335968_53.subject = .yes ∧
      ∀ v ∈ check_2a90d6335968_53.verbs, e.measure v check_2a90d6335968_53.subject = .yes) ∧
    review check_2a90d6335968_53 {e with outcome := f} = ((review check_2a90d6335968_53 e).1, f check_2a90d6335968_53.subject) :=
  ⟨recorded_iff check_2a90d6335968_53 e, outcome_independent check_2a90d6335968_53 e f⟩
example : tests check_2a90d6335968_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第二十八条（节选）　市和区（市）县人民政府应当鼓励有条件的公共场所和单位配备自动体外除颤仪，引导社会力量捐赠自动体外除颤仪，并将捐赠的自动体外除颤仪优先配备给学校、车站、机场、轨道交通站点、旅游景区（点）、大型商场、大型体育场馆等人员密集场所。
工作措施与目标分列核对
-/
def check_584a32c36a02_28 : Rule :=
  ⟨"市和区（市）县人民政府应当", ["鼓励"], "有条件的公共场所和单位配备自动体外除颤仪，引导社会力量捐赠自动体外除颤仪，并将捐赠的自动体外除颤仪优先配备给学校、车站、机场、轨道交通站点、旅游景区（点）、大型商场、大型体育场馆等人员密集场所"⟩
theorem rule_584a32c36a02_28 (e : Evidence) (f : String → Fact) :
    ((review check_584a32c36a02_28 e).1 = .recorded ↔
      check_584a32c36a02_28.verbs ≠ [] ∧ e.scope check_584a32c36a02_28.context = .yes ∧
      e.sameSubject check_584a32c36a02_28.subject = .yes ∧
      ∀ v ∈ check_584a32c36a02_28.verbs, e.measure v check_584a32c36a02_28.subject = .yes) ∧
    review check_584a32c36a02_28 {e with outcome := f} = ((review check_584a32c36a02_28 e).1, f check_584a32c36a02_28.subject) :=
  ⟨recorded_iff check_584a32c36a02_28 e, outcome_independent check_584a32c36a02_28 e f⟩
example : tests check_584a32c36a02_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第三十七条（节选）　本市培育和发展技术交易市场，鼓励创办科学技术中介服务机构，为技术交易提供场所、信息平台以及信息检索、加工与分析、评估等服务。
两项措施逐项核对
-/
def check_dc9e860d555c_37 : Rule :=
  ⟨"本市", ["培育", "发展"], "技术交易市场，鼓励创办科学技术中介服务机构，为技术交易提供场所、信息平台以及信息检索、加工与分析、评估等服务"⟩
theorem rule_dc9e860d555c_37 (e : Evidence) (f : String → Fact) :
    ((review check_dc9e860d555c_37 e).1 = .recorded ↔
      check_dc9e860d555c_37.verbs ≠ [] ∧ e.scope check_dc9e860d555c_37.context = .yes ∧
      e.sameSubject check_dc9e860d555c_37.subject = .yes ∧
      ∀ v ∈ check_dc9e860d555c_37.verbs, e.measure v check_dc9e860d555c_37.subject = .yes) ∧
    review check_dc9e860d555c_37 {e with outcome := f} = ((review check_dc9e860d555c_37 e).1, f check_dc9e860d555c_37.subject) :=
  ⟨recorded_iff check_dc9e860d555c_37 e, outcome_independent check_dc9e860d555c_37 e f⟩
example : tests check_dc9e860d555c_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第十一条（节选）　鼓励西部（成都）科学城在体制机制、人才政策、科技金融、统计管理、科技成果转化与股权激励等方面改革创新，形成支持全面创新的基础制度。
工作措施与目标分列核对
-/
def check_74e310a9e7a9_11 : Rule :=
  ⟨"", ["鼓励"], "西部（成都）科学城在体制机制、人才政策、科技金融、统计管理、科技成果转化与股权激励等方面改革创新，形成支持全面创新的基础制度"⟩
theorem rule_74e310a9e7a9_11 (e : Evidence) (f : String → Fact) :
    ((review check_74e310a9e7a9_11 e).1 = .recorded ↔
      check_74e310a9e7a9_11.verbs ≠ [] ∧ e.scope check_74e310a9e7a9_11.context = .yes ∧
      e.sameSubject check_74e310a9e7a9_11.subject = .yes ∧
      ∀ v ∈ check_74e310a9e7a9_11.verbs, e.measure v check_74e310a9e7a9_11.subject = .yes) ∧
    review check_74e310a9e7a9_11 {e with outcome := f} = ((review check_74e310a9e7a9_11 e).1, f check_74e310a9e7a9_11.subject) :=
  ⟨recorded_iff check_74e310a9e7a9_11 e, outcome_independent check_74e310a9e7a9_11 e f⟩
example : tests check_74e310a9e7a9_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第二十二条（节选）　本市支持投资主体多元化、管理制度现代化、运行机制市场化、用人机制灵活的新型研发机构建设，鼓励开展关键共性技术研发与创新成果转化，符合条件的新型研发机构可由市和区（市）县人民政府予以资助，在项目申报、职称评审、引进和培养人才等方面适用科研事业单位相关政策。
工作措施与目标分列核对
-/
def check_74e310a9e7a9_22 : Rule :=
  ⟨"本市", ["支持"], "投资主体多元化、管理制度现代化、运行机制市场化、用人机制灵活的新型研发机构建设，鼓励开展关键共性技术研发与创新成果转化，符合条件的新型研发机构可由市和区（市）县人民政府予以资助，在项目申报、职称评审、引进和培养人才等方面适用科研事业单位相关政策"⟩
theorem rule_74e310a9e7a9_22 (e : Evidence) (f : String → Fact) :
    ((review check_74e310a9e7a9_22 e).1 = .recorded ↔
      check_74e310a9e7a9_22.verbs ≠ [] ∧ e.scope check_74e310a9e7a9_22.context = .yes ∧
      e.sameSubject check_74e310a9e7a9_22.subject = .yes ∧
      ∀ v ∈ check_74e310a9e7a9_22.verbs, e.measure v check_74e310a9e7a9_22.subject = .yes) ∧
    review check_74e310a9e7a9_22 {e with outcome := f} = ((review check_74e310a9e7a9_22 e).1, f check_74e310a9e7a9_22.subject) :=
  ⟨recorded_iff check_74e310a9e7a9_22 e, outcome_independent check_74e310a9e7a9_22 e f⟩
example : tests check_74e310a9e7a9_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第二十八条（节选）　支持建立符合科技成果转化规律的国有技术类无形资产监管等机制，对科技成果、知识产权等技术类无形资产实行差别化管理，提高科技成果转化效率。
工作措施与目标分列核对
-/
def check_74e310a9e7a9_28 : Rule :=
  ⟨"", ["支持"], "建立符合科技成果转化规律的国有技术类无形资产监管等机制，对科技成果、知识产权等技术类无形资产实行差别化管理，提高科技成果转化效率"⟩
theorem rule_74e310a9e7a9_28 (e : Evidence) (f : String → Fact) :
    ((review check_74e310a9e7a9_28 e).1 = .recorded ↔
      check_74e310a9e7a9_28.verbs ≠ [] ∧ e.scope check_74e310a9e7a9_28.context = .yes ∧
      e.sameSubject check_74e310a9e7a9_28.subject = .yes ∧
      ∀ v ∈ check_74e310a9e7a9_28.verbs, e.measure v check_74e310a9e7a9_28.subject = .yes) ∧
    review check_74e310a9e7a9_28 {e with outcome := f} = ((review check_74e310a9e7a9_28 e).1, f check_74e310a9e7a9_28.subject) :=
  ⟨recorded_iff check_74e310a9e7a9_28 e, outcome_independent check_74e310a9e7a9_28 e f⟩
example : tests check_74e310a9e7a9_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第三十一条（节选）　本市建立统一的公共数据开放平台，有序推进公共数据开放，鼓励发展数据流通、挖掘、应用新业态，培育数据要素市场。
工作措施与目标分列核对
-/
def check_74e310a9e7a9_31 : Rule :=
  ⟨"本市", ["建立"], "统一的公共数据开放平台，有序推进公共数据开放，鼓励发展数据流通、挖掘、应用新业态，培育数据要素市场"⟩
theorem rule_74e310a9e7a9_31 (e : Evidence) (f : String → Fact) :
    ((review check_74e310a9e7a9_31 e).1 = .recorded ↔
      check_74e310a9e7a9_31.verbs ≠ [] ∧ e.scope check_74e310a9e7a9_31.context = .yes ∧
      e.sameSubject check_74e310a9e7a9_31.subject = .yes ∧
      ∀ v ∈ check_74e310a9e7a9_31.verbs, e.measure v check_74e310a9e7a9_31.subject = .yes) ∧
    review check_74e310a9e7a9_31 {e with outcome := f} = ((review check_74e310a9e7a9_31 e).1, f check_74e310a9e7a9_31.subject) :=
  ⟨recorded_iff check_74e310a9e7a9_31 e, outcome_independent check_74e310a9e7a9_31 e f⟩
example : tests check_74e310a9e7a9_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三十三条（节选）　本市鼓励节能低碳技术研发和推广，倡导建设高星级绿色建筑，大力推广超低能耗、近零能耗建筑，发展零碳建筑，提升绿色建筑品质。
工作措施与目标分列核对
-/
def check_f0914e60044f_33 : Rule :=
  ⟨"本市", ["鼓励"], "节能低碳技术研发和推广，倡导建设高星级绿色建筑，大力推广超低能耗、近零能耗建筑，发展零碳建筑，提升绿色建筑品质"⟩
theorem rule_f0914e60044f_33 (e : Evidence) (f : String → Fact) :
    ((review check_f0914e60044f_33 e).1 = .recorded ↔
      check_f0914e60044f_33.verbs ≠ [] ∧ e.scope check_f0914e60044f_33.context = .yes ∧
      e.sameSubject check_f0914e60044f_33.subject = .yes ∧
      ∀ v ∈ check_f0914e60044f_33.verbs, e.measure v check_f0914e60044f_33.subject = .yes) ∧
    review check_f0914e60044f_33 {e with outcome := f} = ((review check_f0914e60044f_33 e).1, f check_f0914e60044f_33.subject) :=
  ⟨recorded_iff check_f0914e60044f_33 e, outcome_independent check_f0914e60044f_33 e f⟩
example : tests check_f0914e60044f_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第四十五条（节选）　鼓励金融机构将绿色建筑项目纳入绿色金融重点支持范围，引导支持金融机构和企业发行绿色债券支持符合条件的绿色建筑项目。
工作措施与目标分列核对
-/
def check_f0914e60044f_45 : Rule :=
  ⟨"", ["鼓励"], "金融机构将绿色建筑项目纳入绿色金融重点支持范围，引导支持金融机构和企业发行绿色债券支持符合条件的绿色建筑项目"⟩
theorem rule_f0914e60044f_45 (e : Evidence) (f : String → Fact) :
    ((review check_f0914e60044f_45 e).1 = .recorded ↔
      check_f0914e60044f_45.verbs ≠ [] ∧ e.scope check_f0914e60044f_45.context = .yes ∧
      e.sameSubject check_f0914e60044f_45.subject = .yes ∧
      ∀ v ∈ check_f0914e60044f_45.verbs, e.measure v check_f0914e60044f_45.subject = .yes) ∧
    review check_f0914e60044f_45 {e with outcome := f} = ((review check_f0914e60044f_45 e).1, f check_f0914e60044f_45.subject) :=
  ⟨recorded_iff check_f0914e60044f_45 e, outcome_independent check_f0914e60044f_45 e f⟩
example : tests check_f0914e60044f_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第五条（节选）　本市建立和完善政府主导、行业指导、企业参与、院校自主的职业教育办学机制。
两项措施逐项核对
-/
def check_76cf1a8fa0d1_5 : Rule :=
  ⟨"本市", ["建立", "完善"], "政府主导、行业指导、企业参与、院校自主的职业教育办学机制"⟩
theorem rule_76cf1a8fa0d1_5 (e : Evidence) (f : String → Fact) :
    ((review check_76cf1a8fa0d1_5 e).1 = .recorded ↔
      check_76cf1a8fa0d1_5.verbs ≠ [] ∧ e.scope check_76cf1a8fa0d1_5.context = .yes ∧
      e.sameSubject check_76cf1a8fa0d1_5.subject = .yes ∧
      ∀ v ∈ check_76cf1a8fa0d1_5.verbs, e.measure v check_76cf1a8fa0d1_5.subject = .yes) ∧
    review check_76cf1a8fa0d1_5 {e with outcome := f} = ((review check_76cf1a8fa0d1_5 e).1, f check_76cf1a8fa0d1_5.subject) :=
  ⟨recorded_iff check_76cf1a8fa0d1_5 e, outcome_independent check_76cf1a8fa0d1_5 e f⟩
example : tests check_76cf1a8fa0d1_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十二条（节选）　本市鼓励企业、事业单位、社会团体、境内外社会组织及公民个人投资举办职业教育，对符合条件的民办职业院校给予政策支持。
工作措施与目标分列核对
-/
def check_76cf1a8fa0d1_42 : Rule :=
  ⟨"本市", ["鼓励"], "企业、事业单位、社会团体、境内外社会组织及公民个人投资举办职业教育，对符合条件的民办职业院校给予政策支持"⟩
theorem rule_76cf1a8fa0d1_42 (e : Evidence) (f : String → Fact) :
    ((review check_76cf1a8fa0d1_42 e).1 = .recorded ↔
      check_76cf1a8fa0d1_42.verbs ≠ [] ∧ e.scope check_76cf1a8fa0d1_42.context = .yes ∧
      e.sameSubject check_76cf1a8fa0d1_42.subject = .yes ∧
      ∀ v ∈ check_76cf1a8fa0d1_42.verbs, e.measure v check_76cf1a8fa0d1_42.subject = .yes) ∧
    review check_76cf1a8fa0d1_42 {e with outcome := f} = ((review check_76cf1a8fa0d1_42 e).1, f check_76cf1a8fa0d1_42.subject) :=
  ⟨recorded_iff check_76cf1a8fa0d1_42 e, outcome_independent check_76cf1a8fa0d1_42 e f⟩
example : tests check_76cf1a8fa0d1_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第三条（节选）　本市全面实行国家法定计量单位。
工作措施与目标分列核对
-/
def check_0cf9e7f12707_3 : Rule :=
  ⟨"本市全面", ["实行"], "国家法定计量单位"⟩
theorem rule_0cf9e7f12707_3 (e : Evidence) (f : String → Fact) :
    ((review check_0cf9e7f12707_3 e).1 = .recorded ↔
      check_0cf9e7f12707_3.verbs ≠ [] ∧ e.scope check_0cf9e7f12707_3.context = .yes ∧
      e.sameSubject check_0cf9e7f12707_3.subject = .yes ∧
      ∀ v ∈ check_0cf9e7f12707_3.verbs, e.measure v check_0cf9e7f12707_3.subject = .yes) ∧
    review check_0cf9e7f12707_3 {e with outcome := f} = ((review check_0cf9e7f12707_3 e).1, f check_0cf9e7f12707_3.subject) :=
  ⟨recorded_iff check_0cf9e7f12707_3 e, outcome_independent check_0cf9e7f12707_3 e f⟩
example : tests check_0cf9e7f12707_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十三条（节选）　鼓励在灌区开展水文化和农耕文化研究，支持与水文化、农耕文化相关的民间文学、民俗活动、传统表演艺术、音乐曲艺戏剧等文化的复兴与传承，以及竹编雕刻、川派盆景等传统手工技艺的振兴。
工作措施与目标分列核对
-/
def check_54ccddac04ca_23 : Rule :=
  ⟨"", ["鼓励"], "在灌区开展水文化和农耕文化研究，支持与水文化、农耕文化相关的民间文学、民俗活动、传统表演艺术、音乐曲艺戏剧等文化的复兴与传承，以及竹编雕刻、川派盆景等传统手工技艺的振兴"⟩
theorem rule_54ccddac04ca_23 (e : Evidence) (f : String → Fact) :
    ((review check_54ccddac04ca_23 e).1 = .recorded ↔
      check_54ccddac04ca_23.verbs ≠ [] ∧ e.scope check_54ccddac04ca_23.context = .yes ∧
      e.sameSubject check_54ccddac04ca_23.subject = .yes ∧
      ∀ v ∈ check_54ccddac04ca_23.verbs, e.measure v check_54ccddac04ca_23.subject = .yes) ∧
    review check_54ccddac04ca_23 {e with outcome := f} = ((review check_54ccddac04ca_23 e).1, f check_54ccddac04ca_23.subject) :=
  ⟨recorded_iff check_54ccddac04ca_23 e, outcome_independent check_54ccddac04ca_23 e f⟩
example : tests check_54ccddac04ca_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十九条（节选）　鼓励和引导社会力量参与川西林盘的保护与利用。
两项措施逐项核对
-/
def check_54ccddac04ca_29 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会力量参与川西林盘的保护与利用"⟩
theorem rule_54ccddac04ca_29 (e : Evidence) (f : String → Fact) :
    ((review check_54ccddac04ca_29 e).1 = .recorded ↔
      check_54ccddac04ca_29.verbs ≠ [] ∧ e.scope check_54ccddac04ca_29.context = .yes ∧
      e.sameSubject check_54ccddac04ca_29.subject = .yes ∧
      ∀ v ∈ check_54ccddac04ca_29.verbs, e.measure v check_54ccddac04ca_29.subject = .yes) ∧
    review check_54ccddac04ca_29 {e with outcome := f} = ((review check_54ccddac04ca_29 e).1, f check_54ccddac04ca_29.subject) :=
  ⟨recorded_iff check_54ccddac04ca_29 e, outcome_independent check_54ccddac04ca_29 e f⟩
example : tests check_54ccddac04ca_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
