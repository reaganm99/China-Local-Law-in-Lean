import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第十六条（节选）　鼓励职业院校（含高等和中等学校、技工院校）与侨乡广府菜企业建立校企合作模式，对口培养市场需要的人才。
工作措施与目标分列核对
-/
def check_a0ddec8975c2_16 : Rule :=
  ⟨"", ["鼓励"], "职业院校（含高等和中等学校、技工院校）与侨乡广府菜企业建立校企合作模式，对口培养市场需要的人才"⟩
theorem rule_a0ddec8975c2_16 (e : Evidence) (f : String → Fact) :
    ((review check_a0ddec8975c2_16 e).1 = .recorded ↔
      check_a0ddec8975c2_16.verbs ≠ [] ∧ e.scope check_a0ddec8975c2_16.context = .yes ∧
      e.sameSubject check_a0ddec8975c2_16.subject = .yes ∧
      ∀ v ∈ check_a0ddec8975c2_16.verbs, e.measure v check_a0ddec8975c2_16.subject = .yes) ∧
    review check_a0ddec8975c2_16 {e with outcome := f} = ((review check_a0ddec8975c2_16 e).1, f check_a0ddec8975c2_16.subject) :=
  ⟨recorded_iff check_a0ddec8975c2_16 e, outcome_independent check_a0ddec8975c2_16 e f⟩
example : tests check_a0ddec8975c2_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第十七条（节选）　鼓励和支持相关行业组织、企业建立侨乡广府菜全产业链信息服务平台，及时提供产品供给与市场需求信息，推动企业参与国内市场竞争，开拓国际市场。
两项措施逐项核对
-/
def check_a0ddec8975c2_17 : Rule :=
  ⟨"", ["鼓励", "支持"], "相关行业组织、企业建立侨乡广府菜全产业链信息服务平台，及时提供产品供给与市场需求信息，推动企业参与国内市场竞争，开拓国际市场"⟩
theorem rule_a0ddec8975c2_17 (e : Evidence) (f : String → Fact) :
    ((review check_a0ddec8975c2_17 e).1 = .recorded ↔
      check_a0ddec8975c2_17.verbs ≠ [] ∧ e.scope check_a0ddec8975c2_17.context = .yes ∧
      e.sameSubject check_a0ddec8975c2_17.subject = .yes ∧
      ∀ v ∈ check_a0ddec8975c2_17.verbs, e.measure v check_a0ddec8975c2_17.subject = .yes) ∧
    review check_a0ddec8975c2_17 {e with outcome := f} = ((review check_a0ddec8975c2_17 e).1, f check_a0ddec8975c2_17.subject) :=
  ⟨recorded_iff check_a0ddec8975c2_17 e, outcome_independent check_a0ddec8975c2_17 e f⟩
example : tests check_a0ddec8975c2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第六十二条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_3fd52927ae36_62 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_3fd52927ae36_62 (e : Evidence) (f : String → Fact) :
    ((review check_3fd52927ae36_62 e).1 = .recorded ↔
      check_3fd52927ae36_62.verbs ≠ [] ∧ e.scope check_3fd52927ae36_62.context = .yes ∧
      e.sameSubject check_3fd52927ae36_62.subject = .yes ∧
      ∀ v ∈ check_3fd52927ae36_62.verbs, e.measure v check_3fd52927ae36_62.subject = .yes) ∧
    review check_3fd52927ae36_62 {e with outcome := f} = ((review check_3fd52927ae36_62 e).1, f check_3fd52927ae36_62.subject) :=
  ⟨recorded_iff check_3fd52927ae36_62 e, outcome_independent check_3fd52927ae36_62 e f⟩
example : tests check_3fd52927ae36_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第十条（节选）　鼓励赤坎华侨古镇等华侨华人文化资源集聚区申报举办华侨华人文化交流合作重要会议，开展研学交流、文体赛事等重大活动，促进文化资源活化利用。
工作措施与目标分列核对
-/
def check_145441482432_10 : Rule :=
  ⟨"", ["鼓励"], "赤坎华侨古镇等华侨华人文化资源集聚区申报举办华侨华人文化交流合作重要会议，开展研学交流、文体赛事等重大活动，促进文化资源活化利用"⟩
theorem rule_145441482432_10 (e : Evidence) (f : String → Fact) :
    ((review check_145441482432_10 e).1 = .recorded ↔
      check_145441482432_10.verbs ≠ [] ∧ e.scope check_145441482432_10.context = .yes ∧
      e.sameSubject check_145441482432_10.subject = .yes ∧
      ∀ v ∈ check_145441482432_10.verbs, e.measure v check_145441482432_10.subject = .yes) ∧
    review check_145441482432_10 {e with outcome := f} = ((review check_145441482432_10 e).1, f check_145441482432_10.subject) :=
  ⟨recorded_iff check_145441482432_10 e, outcome_independent check_145441482432_10 e f⟩
example : tests check_145441482432_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十四条（节选）　本市推行覆盖城乡、均衡合理、普惠便利的居家社区养老服务制度，建立健全无偿、低偿、有偿的居家社区养老服务机制。
工作措施与目标分列核对
-/
def check_84d14424f208_14 : Rule :=
  ⟨"本市", ["推行"], "覆盖城乡、均衡合理、普惠便利的居家社区养老服务制度，建立健全无偿、低偿、有偿的居家社区养老服务机制"⟩
theorem rule_84d14424f208_14 (e : Evidence) (f : String → Fact) :
    ((review check_84d14424f208_14 e).1 = .recorded ↔
      check_84d14424f208_14.verbs ≠ [] ∧ e.scope check_84d14424f208_14.context = .yes ∧
      e.sameSubject check_84d14424f208_14.subject = .yes ∧
      ∀ v ∈ check_84d14424f208_14.verbs, e.measure v check_84d14424f208_14.subject = .yes) ∧
    review check_84d14424f208_14 {e with outcome := f} = ((review check_84d14424f208_14 e).1, f check_84d14424f208_14.subject) :=
  ⟨recorded_iff check_84d14424f208_14 e, outcome_independent check_84d14424f208_14 e f⟩
example : tests check_84d14424f208_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第二十五条（节选）　鼓励科研机构、企业和个人建立产学研合作机制，创新新会柑种植和新会陈皮生产等技术，为新会陈皮保护提供技术支持。
工作措施与目标分列核对
-/
def check_ff05701a1763_25 : Rule :=
  ⟨"", ["鼓励"], "科研机构、企业和个人建立产学研合作机制，创新新会柑种植和新会陈皮生产等技术，为新会陈皮保护提供技术支持"⟩
theorem rule_ff05701a1763_25 (e : Evidence) (f : String → Fact) :
    ((review check_ff05701a1763_25 e).1 = .recorded ↔
      check_ff05701a1763_25.verbs ≠ [] ∧ e.scope check_ff05701a1763_25.context = .yes ∧
      e.sameSubject check_ff05701a1763_25.subject = .yes ∧
      ∀ v ∈ check_ff05701a1763_25.verbs, e.measure v check_ff05701a1763_25.subject = .yes) ∧
    review check_ff05701a1763_25 {e with outcome := f} = ((review check_ff05701a1763_25 e).1, f check_ff05701a1763_25.subject) :=
  ⟨recorded_iff check_ff05701a1763_25 e, outcome_independent check_ff05701a1763_25 e f⟩
example : tests check_ff05701a1763_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
