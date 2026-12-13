import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十三条（节选）　鼓励利用温泉地热资源、森林资源、草原资源、沙漠资源、冰雪资源、生态农业等资源，建设生态旅游观光区、避暑度假区、康养旅游休闲型景点、健康养生养老机构等各种类型康养基地，开发观光游憩、休闲度假、康复疗养等康养旅游项目。
工作措施与目标分列核对
-/
def check_326fc78b2464_13 : Rule :=
  ⟨"", ["鼓励"], "利用温泉地热资源、森林资源、草原资源、沙漠资源、冰雪资源、生态农业等资源，建设生态旅游观光区、避暑度假区、康养旅游休闲型景点、健康养生养老机构等各种类型康养基地，开发观光游憩、休闲度假、康复疗养等康养旅游项目"⟩
theorem rule_326fc78b2464_13 (e : Evidence) (f : String → Fact) :
    ((review check_326fc78b2464_13 e).1 = .recorded ↔
      check_326fc78b2464_13.verbs ≠ [] ∧ e.scope check_326fc78b2464_13.context = .yes ∧
      e.sameSubject check_326fc78b2464_13.subject = .yes ∧
      ∀ v ∈ check_326fc78b2464_13.verbs, e.measure v check_326fc78b2464_13.subject = .yes) ∧
    review check_326fc78b2464_13 {e with outcome := f} = ((review check_326fc78b2464_13 e).1, f check_326fc78b2464_13.subject) :=
  ⟨recorded_iff check_326fc78b2464_13 e, outcome_independent check_326fc78b2464_13 e f⟩
example : tests check_326fc78b2464_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十三条（节选）　鼓励运用互联网、人工智能、大数据等数字化手段创新古城遗址活化利用模式，充分利用移动客户端、网上展馆等现代传播形式，加强数字化展示利用，推动线上与线下展览相结合，讲好中华文化故事、民族团结进步故事和博州历史故事等。
工作措施与目标分列核对
-/
def check_3c7bcf4807aa_23 : Rule :=
  ⟨"", ["鼓励"], "运用互联网、人工智能、大数据等数字化手段创新古城遗址活化利用模式，充分利用移动客户端、网上展馆等现代传播形式，加强数字化展示利用，推动线上与线下展览相结合，讲好中华文化故事、民族团结进步故事和博州历史故事等"⟩
theorem rule_3c7bcf4807aa_23 (e : Evidence) (f : String → Fact) :
    ((review check_3c7bcf4807aa_23 e).1 = .recorded ↔
      check_3c7bcf4807aa_23.verbs ≠ [] ∧ e.scope check_3c7bcf4807aa_23.context = .yes ∧
      e.sameSubject check_3c7bcf4807aa_23.subject = .yes ∧
      ∀ v ∈ check_3c7bcf4807aa_23.verbs, e.measure v check_3c7bcf4807aa_23.subject = .yes) ∧
    review check_3c7bcf4807aa_23 {e with outcome := f} = ((review check_3c7bcf4807aa_23 e).1, f check_3c7bcf4807aa_23.subject) :=
  ⟨recorded_iff check_3c7bcf4807aa_23 e, outcome_independent check_3c7bcf4807aa_23 e f⟩
example : tests check_3c7bcf4807aa_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十四条（节选）　鼓励古城遗址文化与草原生态、边境风情、民族民俗等资源融合，开发具有古城遗址历史文化特色的旅游线路和文创产品，培育文旅品牌。
工作措施与目标分列核对
-/
def check_3c7bcf4807aa_24 : Rule :=
  ⟨"", ["鼓励"], "古城遗址文化与草原生态、边境风情、民族民俗等资源融合，开发具有古城遗址历史文化特色的旅游线路和文创产品，培育文旅品牌"⟩
theorem rule_3c7bcf4807aa_24 (e : Evidence) (f : String → Fact) :
    ((review check_3c7bcf4807aa_24 e).1 = .recorded ↔
      check_3c7bcf4807aa_24.verbs ≠ [] ∧ e.scope check_3c7bcf4807aa_24.context = .yes ∧
      e.sameSubject check_3c7bcf4807aa_24.subject = .yes ∧
      ∀ v ∈ check_3c7bcf4807aa_24.verbs, e.measure v check_3c7bcf4807aa_24.subject = .yes) ∧
    review check_3c7bcf4807aa_24 {e with outcome := f} = ((review check_3c7bcf4807aa_24 e).1, f check_3c7bcf4807aa_24.subject) :=
  ⟨recorded_iff check_3c7bcf4807aa_24 e, outcome_independent check_3c7bcf4807aa_24 e f⟩
example : tests check_3c7bcf4807aa_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十七条（节选）　鼓励、引导公民、法人和其他组织参与古城遗址保护、文化服务、文旅经营，吸纳周边各族群众就业，支持发展特色民宿、非遗工坊、文创产品、民俗体验等业态，共享古城遗址保护利用成果，增进各民族交往交流交融。
两项措施逐项核对
-/
def check_3c7bcf4807aa_27 : Rule :=
  ⟨"", ["鼓励", "引导"], "公民、法人和其他组织参与古城遗址保护、文化服务、文旅经营，吸纳周边各族群众就业，支持发展特色民宿、非遗工坊、文创产品、民俗体验等业态，共享古城遗址保护利用成果，增进各民族交往交流交融"⟩
theorem rule_3c7bcf4807aa_27 (e : Evidence) (f : String → Fact) :
    ((review check_3c7bcf4807aa_27 e).1 = .recorded ↔
      check_3c7bcf4807aa_27.verbs ≠ [] ∧ e.scope check_3c7bcf4807aa_27.context = .yes ∧
      e.sameSubject check_3c7bcf4807aa_27.subject = .yes ∧
      ∀ v ∈ check_3c7bcf4807aa_27.verbs, e.measure v check_3c7bcf4807aa_27.subject = .yes) ∧
    review check_3c7bcf4807aa_27 {e with outcome := f} = ((review check_3c7bcf4807aa_27 e).1, f check_3c7bcf4807aa_27.subject) :=
  ⟨recorded_iff check_3c7bcf4807aa_27 e, outcome_independent check_3c7bcf4807aa_27 e f⟩
example : tests check_3c7bcf4807aa_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十八条（节选）　鼓励跨区域协同合作，联合丝绸之路沿线、新疆境内同类大遗址文博单位开展文物联展、学术研讨、文化交流活动，共建中华文化展示平台、民族团结进步交流平台和文旅合作平台等。
工作措施与目标分列核对
-/
def check_3c7bcf4807aa_28 : Rule :=
  ⟨"", ["鼓励"], "跨区域协同合作，联合丝绸之路沿线、新疆境内同类大遗址文博单位开展文物联展、学术研讨、文化交流活动，共建中华文化展示平台、民族团结进步交流平台和文旅合作平台等"⟩
theorem rule_3c7bcf4807aa_28 (e : Evidence) (f : String → Fact) :
    ((review check_3c7bcf4807aa_28 e).1 = .recorded ↔
      check_3c7bcf4807aa_28.verbs ≠ [] ∧ e.scope check_3c7bcf4807aa_28.context = .yes ∧
      e.sameSubject check_3c7bcf4807aa_28.subject = .yes ∧
      ∀ v ∈ check_3c7bcf4807aa_28.verbs, e.measure v check_3c7bcf4807aa_28.subject = .yes) ∧
    review check_3c7bcf4807aa_28 {e with outcome := f} = ((review check_3c7bcf4807aa_28 e).1, f check_3c7bcf4807aa_28.subject) :=
  ⟨recorded_iff check_3c7bcf4807aa_28 e, outcome_independent check_3c7bcf4807aa_28 e f⟩
example : tests check_3c7bcf4807aa_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十三条（节选）　鼓励综保区内企业持续加大研发投入、承担科技计划项目、建设重大创新平台提升科技创新能力。
工作措施与目标分列核对
-/
def check_f42c88df1007_23 : Rule :=
  ⟨"", ["鼓励"], "综保区内企业持续加大研发投入、承担科技计划项目、建设重大创新平台提升科技创新能力"⟩
theorem rule_f42c88df1007_23 (e : Evidence) (f : String → Fact) :
    ((review check_f42c88df1007_23 e).1 = .recorded ↔
      check_f42c88df1007_23.verbs ≠ [] ∧ e.scope check_f42c88df1007_23.context = .yes ∧
      e.sameSubject check_f42c88df1007_23.subject = .yes ∧
      ∀ v ∈ check_f42c88df1007_23.verbs, e.measure v check_f42c88df1007_23.subject = .yes) ∧
    review check_f42c88df1007_23 {e with outcome := f} = ((review check_f42c88df1007_23 e).1, f check_f42c88df1007_23.subject) :=
  ⟨recorded_iff check_f42c88df1007_23 e, outcome_independent check_f42c88df1007_23 e f⟩
example : tests check_f42c88df1007_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十七条（节选）　支持综保区发展科技咨询、现代物流、知识产权服务、金融服务、法律服务、资产评估、信用评级、人力资源服务等服务业，为综保区的生产经营和创新创业活动提供服务。
工作措施与目标分列核对
-/
def check_f42c88df1007_27 : Rule :=
  ⟨"", ["支持"], "综保区发展科技咨询、现代物流、知识产权服务、金融服务、法律服务、资产评估、信用评级、人力资源服务等服务业，为综保区的生产经营和创新创业活动提供服务"⟩
theorem rule_f42c88df1007_27 (e : Evidence) (f : String → Fact) :
    ((review check_f42c88df1007_27 e).1 = .recorded ↔
      check_f42c88df1007_27.verbs ≠ [] ∧ e.scope check_f42c88df1007_27.context = .yes ∧
      e.sameSubject check_f42c88df1007_27.subject = .yes ∧
      ∀ v ∈ check_f42c88df1007_27.verbs, e.measure v check_f42c88df1007_27.subject = .yes) ∧
    review check_f42c88df1007_27 {e with outcome := f} = ((review check_f42c88df1007_27 e).1, f check_f42c88df1007_27.subject) :=
  ⟨recorded_iff check_f42c88df1007_27 e, outcome_independent check_f42c88df1007_27 e f⟩
example : tests check_f42c88df1007_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
