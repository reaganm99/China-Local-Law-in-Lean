import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十条（节选）　加强涉外律师、公证、司法鉴定、仲裁、调解等法律服务体系建设，建立多元化涉外纠纷解决机制，提升涉外法律服务能力。
地方行动与政策成效分开记录
-/
def check_7ab13944d29f_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "涉外律师、公证、司法鉴定、仲裁、调解等法律服务体系建设，建立多元化涉外纠纷解决机制，提升涉外法律服务能力"⟩
theorem rule_7ab13944d29f_10 (e : Evidence) (f : String → Fact) :
    ((review check_7ab13944d29f_10 e).1 = .recorded ↔
      check_7ab13944d29f_10.verbs ≠ [] ∧ e.scope check_7ab13944d29f_10.context = .yes ∧
      e.sameSubject check_7ab13944d29f_10.subject = .yes ∧
      ∀ v ∈ check_7ab13944d29f_10.verbs, e.measure v check_7ab13944d29f_10.subject = .yes) ∧
    review check_7ab13944d29f_10 {e with outcome := f} = ((review check_7ab13944d29f_10 e).1, f check_7ab13944d29f_10.subject) :=
  ⟨recorded_iff check_7ab13944d29f_10 e, outcome_independent check_7ab13944d29f_10 e f⟩
example : tests check_7ab13944d29f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二十九条（节选）　建立健全人才国际合作交流机制和国际化人才引进制度，加快专业化海外人才引进平台建设。
地方行动与政策成效分开记录
-/
def check_7ab13944d29f_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "人才国际合作交流机制和国际化人才引进制度，加快专业化海外人才引进平台建设"⟩
theorem rule_7ab13944d29f_29 (e : Evidence) (f : String → Fact) :
    ((review check_7ab13944d29f_29 e).1 = .recorded ↔
      check_7ab13944d29f_29.verbs ≠ [] ∧ e.scope check_7ab13944d29f_29.context = .yes ∧
      e.sameSubject check_7ab13944d29f_29.subject = .yes ∧
      ∀ v ∈ check_7ab13944d29f_29.verbs, e.measure v check_7ab13944d29f_29.subject = .yes) ∧
    review check_7ab13944d29f_29 {e with outcome := f} = ((review check_7ab13944d29f_29 e).1, f check_7ab13944d29f_29.subject) :=
  ⟨recorded_iff check_7ab13944d29f_29 e, outcome_independent check_7ab13944d29f_29 e f⟩
example : tests check_7ab13944d29f_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十四条（节选）　健全威海市市长国际经济咨询委员会制度，为城市国际化建设提供高端智力支持。
地方行动与政策成效分开记录
-/
def check_7ab13944d29f_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "威海市市长国际经济咨询委员会制度，为城市国际化建设提供高端智力支持"⟩
theorem rule_7ab13944d29f_44 (e : Evidence) (f : String → Fact) :
    ((review check_7ab13944d29f_44 e).1 = .recorded ↔
      check_7ab13944d29f_44.verbs ≠ [] ∧ e.scope check_7ab13944d29f_44.context = .yes ∧
      e.sameSubject check_7ab13944d29f_44.subject = .yes ∧
      ∀ v ∈ check_7ab13944d29f_44.verbs, e.measure v check_7ab13944d29f_44.subject = .yes) ∧
    review check_7ab13944d29f_44 {e with outcome := f} = ((review check_7ab13944d29f_44 e).1, f check_7ab13944d29f_44.subject) :=
  ⟨recorded_iff check_7ab13944d29f_44 e, outcome_independent check_7ab13944d29f_44 e f⟩
example : tests check_7ab13944d29f_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十二条（节选）　建立社区高龄独居老年人巡访制度，通过政府购买服务等方式，委托养老服务综合信息平台或者其他养老专业服务机构，采取上门巡访、电话查访等方式，每两天对社区高龄独居老年人的生活状况进行一次查巡。
地方行动与政策成效分开记录
-/
def check_f9d788f9021c_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "社区高龄独居老年人巡访制度，通过政府购买服务等方式，委托养老服务综合信息平台或者其他养老专业服务机构，采取上门巡访、电话查访等方式，每两天对社区高龄独居老年人的生活状况进行一次查巡"⟩
theorem rule_f9d788f9021c_22 (e : Evidence) (f : String → Fact) :
    ((review check_f9d788f9021c_22 e).1 = .recorded ↔
      check_f9d788f9021c_22.verbs ≠ [] ∧ e.scope check_f9d788f9021c_22.context = .yes ∧
      e.sameSubject check_f9d788f9021c_22.subject = .yes ∧
      ∀ v ∈ check_f9d788f9021c_22.verbs, e.measure v check_f9d788f9021c_22.subject = .yes) ∧
    review check_f9d788f9021c_22 {e with outcome := f} = ((review check_f9d788f9021c_22 e).1, f check_f9d788f9021c_22.subject) :=
  ⟨recorded_iff check_f9d788f9021c_22 e, outcome_independent check_f9d788f9021c_22 e f⟩
example : tests check_f9d788f9021c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第二十一条（节选）　鼓励公民、法人和其他组织为扑救森林火灾提供物资、资金、技术支持、志愿服务和捐赠。
地方行动与政策成效分开记录
-/
def check_58940e2b3e6b_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民、法人和其他组织为扑救森林火灾提供物资、资金、技术支持、志愿服务和捐赠"⟩
theorem rule_58940e2b3e6b_21 (e : Evidence) (f : String → Fact) :
    ((review check_58940e2b3e6b_21 e).1 = .recorded ↔
      check_58940e2b3e6b_21.verbs ≠ [] ∧ e.scope check_58940e2b3e6b_21.context = .yes ∧
      e.sameSubject check_58940e2b3e6b_21.subject = .yes ∧
      ∀ v ∈ check_58940e2b3e6b_21.verbs, e.measure v check_58940e2b3e6b_21.subject = .yes) ∧
    review check_58940e2b3e6b_21 {e with outcome := f} = ((review check_58940e2b3e6b_21 e).1, f check_58940e2b3e6b_21.subject) :=
  ⟨recorded_iff check_58940e2b3e6b_21 e, outcome_independent check_58940e2b3e6b_21 e f⟩
example : tests check_58940e2b3e6b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十一条（节选）　加快新型智慧城市制度构建。
地方行动与政策成效分开记录
-/
def check_a351da003a05_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "新型智慧城市制度构建"⟩
theorem rule_a351da003a05_21 (e : Evidence) (f : String → Fact) :
    ((review check_a351da003a05_21 e).1 = .recorded ↔
      check_a351da003a05_21.verbs ≠ [] ∧ e.scope check_a351da003a05_21.context = .yes ∧
      e.sameSubject check_a351da003a05_21.subject = .yes ∧
      ∀ v ∈ check_a351da003a05_21.verbs, e.measure v check_a351da003a05_21.subject = .yes) ∧
    review check_a351da003a05_21 {e with outcome := f} = ((review check_a351da003a05_21 e).1, f check_a351da003a05_21.subject) :=
  ⟨recorded_iff check_a351da003a05_21 e, outcome_independent check_a351da003a05_21 e f⟩
example : tests check_a351da003a05_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十四条（节选）　完善文化遗产管理机制。
地方行动与政策成效分开记录
-/
def check_a351da003a05_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "文化遗产管理机制"⟩
theorem rule_a351da003a05_24 (e : Evidence) (f : String → Fact) :
    ((review check_a351da003a05_24 e).1 = .recorded ↔
      check_a351da003a05_24.verbs ≠ [] ∧ e.scope check_a351da003a05_24.context = .yes ∧
      e.sameSubject check_a351da003a05_24.subject = .yes ∧
      ∀ v ∈ check_a351da003a05_24.verbs, e.measure v check_a351da003a05_24.subject = .yes) ∧
    review check_a351da003a05_24 {e with outcome := f} = ((review check_a351da003a05_24 e).1, f check_a351da003a05_24.subject) :=
  ⟨recorded_iff check_a351da003a05_24 e, outcome_independent check_a351da003a05_24 e f⟩
example : tests check_a351da003a05_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
