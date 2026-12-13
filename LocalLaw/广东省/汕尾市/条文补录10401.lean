import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第十八条（节选）　鼓励、引导金融机构增加对中小微企业的信贷投放，开发、推广惠及中小微企业的金融产品和服务项目，合理增加中长期贷款和信用贷款支持，提高企业融资获得率。
两项措施逐项核对
-/
def check_485ca466dd1f_18 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构增加对中小微企业的信贷投放，开发、推广惠及中小微企业的金融产品和服务项目，合理增加中长期贷款和信用贷款支持，提高企业融资获得率"⟩
theorem rule_485ca466dd1f_18 (e : Evidence) (f : String → Fact) :
    ((review check_485ca466dd1f_18 e).1 = .recorded ↔
      check_485ca466dd1f_18.verbs ≠ [] ∧ e.scope check_485ca466dd1f_18.context = .yes ∧
      e.sameSubject check_485ca466dd1f_18.subject = .yes ∧
      ∀ v ∈ check_485ca466dd1f_18.verbs, e.measure v check_485ca466dd1f_18.subject = .yes) ∧
    review check_485ca466dd1f_18 {e with outcome := f} = ((review check_485ca466dd1f_18 e).1, f check_485ca466dd1f_18.subject) :=
  ⟨recorded_iff check_485ca466dd1f_18 e, outcome_independent check_485ca466dd1f_18 e f⟩
example : tests check_485ca466dd1f_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十九条（节选）　本市建立健全与深圳市、深汕特别合作区产业转移协同发展机制，增强产业承载能力，打造产业转移承接地、产业链延伸区和产业集群配套基地。
工作措施与目标分列核对
-/
def check_485ca466dd1f_29 : Rule :=
  ⟨"本市", ["建立"], "健全与深圳市、深汕特别合作区产业转移协同发展机制，增强产业承载能力，打造产业转移承接地、产业链延伸区和产业集群配套基地"⟩
theorem rule_485ca466dd1f_29 (e : Evidence) (f : String → Fact) :
    ((review check_485ca466dd1f_29 e).1 = .recorded ↔
      check_485ca466dd1f_29.verbs ≠ [] ∧ e.scope check_485ca466dd1f_29.context = .yes ∧
      e.sameSubject check_485ca466dd1f_29.subject = .yes ∧
      ∀ v ∈ check_485ca466dd1f_29.verbs, e.measure v check_485ca466dd1f_29.subject = .yes) ∧
    review check_485ca466dd1f_29 {e with outcome := f} = ((review check_485ca466dd1f_29 e).1, f check_485ca466dd1f_29.subject) :=
  ⟨recorded_iff check_485ca466dd1f_29 e, outcome_independent check_485ca466dd1f_29 e f⟩
example : tests check_485ca466dd1f_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五十七条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_689b32c685c6_57 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_689b32c685c6_57 (e : Evidence) (f : String → Fact) :
    ((review check_689b32c685c6_57 e).1 = .recorded ↔
      check_689b32c685c6_57.verbs ≠ [] ∧ e.scope check_689b32c685c6_57.context = .yes ∧
      e.sameSubject check_689b32c685c6_57.subject = .yes ∧
      ∀ v ∈ check_689b32c685c6_57.verbs, e.measure v check_689b32c685c6_57.subject = .yes) ∧
    review check_689b32c685c6_57 {e with outcome := f} = ((review check_689b32c685c6_57 e).1, f check_689b32c685c6_57.subject) :=
  ⟨recorded_iff check_689b32c685c6_57 e, outcome_independent check_689b32c685c6_57 e f⟩
example : tests check_689b32c685c6_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第十条（节选）　鼓励、支持市容和环境卫生方面的科学技术研究，推广使用先进设备和技术，引导社会资本参与环境卫生设施的建设经营，推进市容和环境卫生服务市场化、专业化。
两项措施逐项核对
-/
def check_54e14f82404f_10 : Rule :=
  ⟨"", ["鼓励", "支持"], "市容和环境卫生方面的科学技术研究，推广使用先进设备和技术，引导社会资本参与环境卫生设施的建设经营，推进市容和环境卫生服务市场化、专业化"⟩
theorem rule_54e14f82404f_10 (e : Evidence) (f : String → Fact) :
    ((review check_54e14f82404f_10 e).1 = .recorded ↔
      check_54e14f82404f_10.verbs ≠ [] ∧ e.scope check_54e14f82404f_10.context = .yes ∧
      e.sameSubject check_54e14f82404f_10.subject = .yes ∧
      ∀ v ∈ check_54e14f82404f_10.verbs, e.measure v check_54e14f82404f_10.subject = .yes) ∧
    review check_54e14f82404f_10 {e with outcome := f} = ((review check_54e14f82404f_10 e).1, f check_54e14f82404f_10.subject) :=
  ⟨recorded_iff check_54e14f82404f_10 e, outcome_independent check_54e14f82404f_10 e f⟩
example : tests check_54e14f82404f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第三十四条（节选）　鼓励保险机构提供居住出租房屋安全管理需要的保险产品和服务，鼓励居住出租房屋租赁当事人购买安全责任保险。
工作措施与目标分列核对
-/
def check_1f7a8b958c6a_34 : Rule :=
  ⟨"", ["鼓励"], "保险机构提供居住出租房屋安全管理需要的保险产品和服务，鼓励居住出租房屋租赁当事人购买安全责任保险"⟩
theorem rule_1f7a8b958c6a_34 (e : Evidence) (f : String → Fact) :
    ((review check_1f7a8b958c6a_34 e).1 = .recorded ↔
      check_1f7a8b958c6a_34.verbs ≠ [] ∧ e.scope check_1f7a8b958c6a_34.context = .yes ∧
      e.sameSubject check_1f7a8b958c6a_34.subject = .yes ∧
      ∀ v ∈ check_1f7a8b958c6a_34.verbs, e.measure v check_1f7a8b958c6a_34.subject = .yes) ∧
    review check_1f7a8b958c6a_34 {e with outcome := f} = ((review check_1f7a8b958c6a_34 e).1, f check_1f7a8b958c6a_34.subject) :=
  ⟨recorded_iff check_1f7a8b958c6a_34 e, outcome_independent check_1f7a8b958c6a_34 e f⟩
example : tests check_1f7a8b958c6a_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第二十条（节选）　鼓励在寺庙观庵等场所规范设立公益性骨灰存放处，提倡骨灰树葬和海葬。
工作措施与目标分列核对
-/
def check_d1635d5953e7_20 : Rule :=
  ⟨"", ["鼓励"], "在寺庙观庵等场所规范设立公益性骨灰存放处，提倡骨灰树葬和海葬"⟩
theorem rule_d1635d5953e7_20 (e : Evidence) (f : String → Fact) :
    ((review check_d1635d5953e7_20 e).1 = .recorded ↔
      check_d1635d5953e7_20.verbs ≠ [] ∧ e.scope check_d1635d5953e7_20.context = .yes ∧
      e.sameSubject check_d1635d5953e7_20.subject = .yes ∧
      ∀ v ∈ check_d1635d5953e7_20.verbs, e.measure v check_d1635d5953e7_20.subject = .yes) ∧
    review check_d1635d5953e7_20 {e with outcome := f} = ((review check_d1635d5953e7_20 e).1, f check_d1635d5953e7_20.subject) :=
  ⟨recorded_iff check_d1635d5953e7_20 e, outcome_independent check_d1635d5953e7_20 e f⟩
example : tests check_d1635d5953e7_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
