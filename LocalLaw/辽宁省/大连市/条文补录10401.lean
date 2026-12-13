import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第二十七条（节选）　鼓励发展互联网金融，支持互联网金融平台、产品和服务创新，促进从业机构相互合作，支持互联网支付、网络借贷、股权众筹融资等互联网金融业务发展。
工作措施与目标分列核对
-/
def check_69e62f032dd4_27 : Rule :=
  ⟨"", ["鼓励"], "发展互联网金融，支持互联网金融平台、产品和服务创新，促进从业机构相互合作，支持互联网支付、网络借贷、股权众筹融资等互联网金融业务发展"⟩
theorem rule_69e62f032dd4_27 (e : Evidence) (f : String → Fact) :
    ((review check_69e62f032dd4_27 e).1 = .recorded ↔
      check_69e62f032dd4_27.verbs ≠ [] ∧ e.scope check_69e62f032dd4_27.context = .yes ∧
      e.sameSubject check_69e62f032dd4_27.subject = .yes ∧
      ∀ v ∈ check_69e62f032dd4_27.verbs, e.measure v check_69e62f032dd4_27.subject = .yes) ∧
    review check_69e62f032dd4_27 {e with outcome := f} = ((review check_69e62f032dd4_27 e).1, f check_69e62f032dd4_27.subject) :=
  ⟨recorded_iff check_69e62f032dd4_27 e, outcome_independent check_69e62f032dd4_27 e f⟩
example : tests check_69e62f032dd4_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十七条（节选）　鼓励企业、高等院校、研究开发机构等在合作创新区设立创新创业孵化服务机构，建设专业技术平台，为创新创业主体提供技术资源支持、信息资源整合以及融资对接等创新创业服务。
工作措施与目标分列核对
-/
def check_45c98f39f27d_17 : Rule :=
  ⟨"", ["鼓励"], "企业、高等院校、研究开发机构等在合作创新区设立创新创业孵化服务机构，建设专业技术平台，为创新创业主体提供技术资源支持、信息资源整合以及融资对接等创新创业服务"⟩
theorem rule_45c98f39f27d_17 (e : Evidence) (f : String → Fact) :
    ((review check_45c98f39f27d_17 e).1 = .recorded ↔
      check_45c98f39f27d_17.verbs ≠ [] ∧ e.scope check_45c98f39f27d_17.context = .yes ∧
      e.sameSubject check_45c98f39f27d_17.subject = .yes ∧
      ∀ v ∈ check_45c98f39f27d_17.verbs, e.measure v check_45c98f39f27d_17.subject = .yes) ∧
    review check_45c98f39f27d_17 {e with outcome := f} = ((review check_45c98f39f27d_17 e).1, f check_45c98f39f27d_17.subject) :=
  ⟨recorded_iff check_45c98f39f27d_17 e, outcome_independent check_45c98f39f27d_17 e f⟩
example : tests check_45c98f39f27d_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第四条（节选）　鼓励和扶持供热用热科学技术研究，推广先进节能环保供热用热技术，推行新能源供热、集中供热和计量用热，加强供热信息化建设，提高供热用热管理水平。
两项措施逐项核对
-/
def check_374104cb7bb5_4 : Rule :=
  ⟨"", ["鼓励", "扶持"], "供热用热科学技术研究，推广先进节能环保供热用热技术，推行新能源供热、集中供热和计量用热，加强供热信息化建设，提高供热用热管理水平"⟩
theorem rule_374104cb7bb5_4 (e : Evidence) (f : String → Fact) :
    ((review check_374104cb7bb5_4 e).1 = .recorded ↔
      check_374104cb7bb5_4.verbs ≠ [] ∧ e.scope check_374104cb7bb5_4.context = .yes ∧
      e.sameSubject check_374104cb7bb5_4.subject = .yes ∧
      ∀ v ∈ check_374104cb7bb5_4.verbs, e.measure v check_374104cb7bb5_4.subject = .yes) ∧
    review check_374104cb7bb5_4 {e with outcome := f} = ((review check_374104cb7bb5_4 e).1, f check_374104cb7bb5_4.subject) :=
  ⟨recorded_iff check_374104cb7bb5_4 e, outcome_independent check_374104cb7bb5_4 e f⟩
example : tests check_374104cb7bb5_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十八条（节选）　本市实行历史文化名城保护责任人制度。
工作措施与目标分列核对
-/
def check_2028b2c6187d_28 : Rule :=
  ⟨"本市", ["实行"], "历史文化名城保护责任人制度"⟩
theorem rule_2028b2c6187d_28 (e : Evidence) (f : String → Fact) :
    ((review check_2028b2c6187d_28 e).1 = .recorded ↔
      check_2028b2c6187d_28.verbs ≠ [] ∧ e.scope check_2028b2c6187d_28.context = .yes ∧
      e.sameSubject check_2028b2c6187d_28.subject = .yes ∧
      ∀ v ∈ check_2028b2c6187d_28.verbs, e.measure v check_2028b2c6187d_28.subject = .yes) ∧
    review check_2028b2c6187d_28 {e with outcome := f} = ((review check_2028b2c6187d_28 e).1, f check_2028b2c6187d_28.subject) :=
  ⟨recorded_iff check_2028b2c6187d_28 e, outcome_independent check_2028b2c6187d_28 e f⟩
example : tests check_2028b2c6187d_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第六十五条（节选）　本市建立国土空间规划层级监督机制。
工作措施与目标分列核对
-/
def check_a10de80f26eb_65 : Rule :=
  ⟨"本市", ["建立"], "国土空间规划层级监督机制"⟩
theorem rule_a10de80f26eb_65 (e : Evidence) (f : String → Fact) :
    ((review check_a10de80f26eb_65 e).1 = .recorded ↔
      check_a10de80f26eb_65.verbs ≠ [] ∧ e.scope check_a10de80f26eb_65.context = .yes ∧
      e.sameSubject check_a10de80f26eb_65.subject = .yes ∧
      ∀ v ∈ check_a10de80f26eb_65.verbs, e.measure v check_a10de80f26eb_65.subject = .yes) ∧
    review check_a10de80f26eb_65 {e with outcome := f} = ((review check_a10de80f26eb_65 e).1, f check_a10de80f26eb_65.subject) :=
  ⟨recorded_iff check_a10de80f26eb_65 e, outcome_independent check_a10de80f26eb_65 e f⟩
example : tests check_a10de80f26eb_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第三十三条（节选）　鼓励驻区行政事业单位、公益团体、企业等广泛参与社区服务，支持引导其向辖区居民开放停车场地、文体设施、会议活动场地等资源。
工作措施与目标分列核对
-/
def check_39094a5725f9_33 : Rule :=
  ⟨"", ["鼓励"], "驻区行政事业单位、公益团体、企业等广泛参与社区服务，支持引导其向辖区居民开放停车场地、文体设施、会议活动场地等资源"⟩
theorem rule_39094a5725f9_33 (e : Evidence) (f : String → Fact) :
    ((review check_39094a5725f9_33 e).1 = .recorded ↔
      check_39094a5725f9_33.verbs ≠ [] ∧ e.scope check_39094a5725f9_33.context = .yes ∧
      e.sameSubject check_39094a5725f9_33.subject = .yes ∧
      ∀ v ∈ check_39094a5725f9_33.verbs, e.measure v check_39094a5725f9_33.subject = .yes) ∧
    review check_39094a5725f9_33 {e with outcome := f} = ((review check_39094a5725f9_33 e).1, f check_39094a5725f9_33.subject) :=
  ⟨recorded_iff check_39094a5725f9_33 e, outcome_independent check_39094a5725f9_33 e f⟩
example : tests check_39094a5725f9_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第四十条（节选）　鼓励旅游经营者开展信息化建设，支持旅游经营者与市旅游信息公共服务平台实现数据交换和信息共享。
工作措施与目标分列核对
-/
def check_fbac4d2b03b2_40 : Rule :=
  ⟨"", ["鼓励"], "旅游经营者开展信息化建设，支持旅游经营者与市旅游信息公共服务平台实现数据交换和信息共享"⟩
theorem rule_fbac4d2b03b2_40 (e : Evidence) (f : String → Fact) :
    ((review check_fbac4d2b03b2_40 e).1 = .recorded ↔
      check_fbac4d2b03b2_40.verbs ≠ [] ∧ e.scope check_fbac4d2b03b2_40.context = .yes ∧
      e.sameSubject check_fbac4d2b03b2_40.subject = .yes ∧
      ∀ v ∈ check_fbac4d2b03b2_40.verbs, e.measure v check_fbac4d2b03b2_40.subject = .yes) ∧
    review check_fbac4d2b03b2_40 {e with outcome := f} = ((review check_fbac4d2b03b2_40 e).1, f check_fbac4d2b03b2_40.subject) :=
  ⟨recorded_iff check_fbac4d2b03b2_40 e, outcome_independent check_fbac4d2b03b2_40 e f⟩
example : tests check_fbac4d2b03b2_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第十六条（节选）　鼓励散坟迁入公益性公墓安葬。
工作措施与目标分列核对
-/
def check_e2dbbb55ca39_16 : Rule :=
  ⟨"", ["鼓励"], "散坟迁入公益性公墓安葬"⟩
theorem rule_e2dbbb55ca39_16 (e : Evidence) (f : String → Fact) :
    ((review check_e2dbbb55ca39_16 e).1 = .recorded ↔
      check_e2dbbb55ca39_16.verbs ≠ [] ∧ e.scope check_e2dbbb55ca39_16.context = .yes ∧
      e.sameSubject check_e2dbbb55ca39_16.subject = .yes ∧
      ∀ v ∈ check_e2dbbb55ca39_16.verbs, e.measure v check_e2dbbb55ca39_16.subject = .yes) ∧
    review check_e2dbbb55ca39_16 {e with outcome := f} = ((review check_e2dbbb55ca39_16 e).1, f check_e2dbbb55ca39_16.subject) :=
  ⟨recorded_iff check_e2dbbb55ca39_16 e, outcome_independent check_e2dbbb55ca39_16 e f⟩
example : tests check_e2dbbb55ca39_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十九条（节选）　本市实行生活垃圾分类社会督导员制度。
工作措施与目标分列核对
-/
def check_4f9a76a581cd_29 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类社会督导员制度"⟩
theorem rule_4f9a76a581cd_29 (e : Evidence) (f : String → Fact) :
    ((review check_4f9a76a581cd_29 e).1 = .recorded ↔
      check_4f9a76a581cd_29.verbs ≠ [] ∧ e.scope check_4f9a76a581cd_29.context = .yes ∧
      e.sameSubject check_4f9a76a581cd_29.subject = .yes ∧
      ∀ v ∈ check_4f9a76a581cd_29.verbs, e.measure v check_4f9a76a581cd_29.subject = .yes) ∧
    review check_4f9a76a581cd_29 {e with outcome := f} = ((review check_4f9a76a581cd_29 e).1, f check_4f9a76a581cd_29.subject) :=
  ⟨recorded_iff check_4f9a76a581cd_29 e, outcome_independent check_4f9a76a581cd_29 e f⟩
example : tests check_4f9a76a581cd_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第四十九条（节选）　鼓励、支持在公共绿地、公益林的土壤改良中优先使用厨余垃圾资源化利用产品，支持符合国家标准的厨余垃圾资源化利用产品在农业生产领域推广应用。
两项措施逐项核对
-/
def check_4f9a76a581cd_49 : Rule :=
  ⟨"", ["鼓励", "支持"], "在公共绿地、公益林的土壤改良中优先使用厨余垃圾资源化利用产品，支持符合国家标准的厨余垃圾资源化利用产品在农业生产领域推广应用"⟩
theorem rule_4f9a76a581cd_49 (e : Evidence) (f : String → Fact) :
    ((review check_4f9a76a581cd_49 e).1 = .recorded ↔
      check_4f9a76a581cd_49.verbs ≠ [] ∧ e.scope check_4f9a76a581cd_49.context = .yes ∧
      e.sameSubject check_4f9a76a581cd_49.subject = .yes ∧
      ∀ v ∈ check_4f9a76a581cd_49.verbs, e.measure v check_4f9a76a581cd_49.subject = .yes) ∧
    review check_4f9a76a581cd_49 {e with outcome := f} = ((review check_4f9a76a581cd_49 e).1, f check_4f9a76a581cd_49.subject) :=
  ⟨recorded_iff check_4f9a76a581cd_49 e, outcome_independent check_4f9a76a581cd_49 e f⟩
example : tests check_4f9a76a581cd_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第十九条（节选）　公共信用信息工作机构采取公开、查询和政务共享三种方式，免费向社会披露公共信用信息。
工作措施与目标分列核对
-/
def check_d15e3820234d_19 : Rule :=
  ⟨"公共信用信息工作机构", ["采取"], "公开、查询和政务共享三种方式，免费向社会披露公共信用信息"⟩
theorem rule_d15e3820234d_19 (e : Evidence) (f : String → Fact) :
    ((review check_d15e3820234d_19 e).1 = .recorded ↔
      check_d15e3820234d_19.verbs ≠ [] ∧ e.scope check_d15e3820234d_19.context = .yes ∧
      e.sameSubject check_d15e3820234d_19.subject = .yes ∧
      ∀ v ∈ check_d15e3820234d_19.verbs, e.measure v check_d15e3820234d_19.subject = .yes) ∧
    review check_d15e3820234d_19 {e with outcome := f} = ((review check_d15e3820234d_19 e).1, f check_d15e3820234d_19.subject) :=
  ⟨recorded_iff check_d15e3820234d_19 e, outcome_independent check_d15e3820234d_19 e f⟩
example : tests check_d15e3820234d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第二十七条（节选）　本市建立行政机关、司法机关、法律法规授权的具有管理公共事务职能的组织以及群团组织等共同参与的跨部门、跨行业、跨领域的守信联合激励和失信联合惩戒机制。
工作措施与目标分列核对
-/
def check_d15e3820234d_27 : Rule :=
  ⟨"本市", ["建立"], "行政机关、司法机关、法律法规授权的具有管理公共事务职能的组织以及群团组织等共同参与的跨部门、跨行业、跨领域的守信联合激励和失信联合惩戒机制"⟩
theorem rule_d15e3820234d_27 (e : Evidence) (f : String → Fact) :
    ((review check_d15e3820234d_27 e).1 = .recorded ↔
      check_d15e3820234d_27.verbs ≠ [] ∧ e.scope check_d15e3820234d_27.context = .yes ∧
      e.sameSubject check_d15e3820234d_27.subject = .yes ∧
      ∀ v ∈ check_d15e3820234d_27.verbs, e.measure v check_d15e3820234d_27.subject = .yes) ∧
    review check_d15e3820234d_27 {e with outcome := f} = ((review check_d15e3820234d_27 e).1, f check_d15e3820234d_27.subject) :=
  ⟨recorded_iff check_d15e3820234d_27 e, outcome_independent check_d15e3820234d_27 e f⟩
example : tests check_d15e3820234d_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第二十六条（节选）　支持行业协会商会依法参与相关政策、规划和标准制定。
工作措施与目标分列核对
-/
def check_7ac28435bc4a_26 : Rule :=
  ⟨"", ["支持"], "行业协会商会依法参与相关政策、规划和标准制定"⟩
theorem rule_7ac28435bc4a_26 (e : Evidence) (f : String → Fact) :
    ((review check_7ac28435bc4a_26 e).1 = .recorded ↔
      check_7ac28435bc4a_26.verbs ≠ [] ∧ e.scope check_7ac28435bc4a_26.context = .yes ∧
      e.sameSubject check_7ac28435bc4a_26.subject = .yes ∧
      ∀ v ∈ check_7ac28435bc4a_26.verbs, e.measure v check_7ac28435bc4a_26.subject = .yes) ∧
    review check_7ac28435bc4a_26 {e with outcome := f} = ((review check_7ac28435bc4a_26 e).1, f check_7ac28435bc4a_26.subject) :=
  ⟨recorded_iff check_7ac28435bc4a_26 e, outcome_independent check_7ac28435bc4a_26 e f⟩
example : tests check_7ac28435bc4a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第二十二条（节选）　鼓励和引导金融机构创新金融产品和服务，对符合条件的港口、船舶、物流企业给予信贷、担保、基金投资、保险、租赁等支持。
两项措施逐项核对
-/
def check_073d63c669fb_22 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构创新金融产品和服务，对符合条件的港口、船舶、物流企业给予信贷、担保、基金投资、保险、租赁等支持"⟩
theorem rule_073d63c669fb_22 (e : Evidence) (f : String → Fact) :
    ((review check_073d63c669fb_22 e).1 = .recorded ↔
      check_073d63c669fb_22.verbs ≠ [] ∧ e.scope check_073d63c669fb_22.context = .yes ∧
      e.sameSubject check_073d63c669fb_22.subject = .yes ∧
      ∀ v ∈ check_073d63c669fb_22.verbs, e.measure v check_073d63c669fb_22.subject = .yes) ∧
    review check_073d63c669fb_22 {e with outcome := f} = ((review check_073d63c669fb_22 e).1, f check_073d63c669fb_22.subject) :=
  ⟨recorded_iff check_073d63c669fb_22 e, outcome_independent check_073d63c669fb_22 e f⟩
example : tests check_073d63c669fb_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
