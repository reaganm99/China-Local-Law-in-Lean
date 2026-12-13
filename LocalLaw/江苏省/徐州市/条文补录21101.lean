import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十四条（节选）　尊重、保护捐献人的捐献意愿、捐献行为和人格尊严，依法保护其合法权利。
地方治理明确措施的记录
-/
def check_ff3fe3fcde9a_24 : Rule :=
  ⟨"尊重、保护捐献人的捐献意愿、捐献行为和人格尊严，依法", ["保护"], "其合法权利"⟩
theorem rule_ff3fe3fcde9a_24 (e : Evidence) (f : String → Fact) :
    ((review check_ff3fe3fcde9a_24 e).1 = .recorded ↔
      check_ff3fe3fcde9a_24.verbs ≠ [] ∧ e.scope check_ff3fe3fcde9a_24.context = .yes ∧
      e.sameSubject check_ff3fe3fcde9a_24.subject = .yes ∧
      ∀ v ∈ check_ff3fe3fcde9a_24.verbs, e.measure v check_ff3fe3fcde9a_24.subject = .yes) ∧
    review check_ff3fe3fcde9a_24 {e with outcome := f} = ((review check_ff3fe3fcde9a_24 e).1, f check_ff3fe3fcde9a_24.subject) :=
  ⟨recorded_iff check_ff3fe3fcde9a_24 e, outcome_independent check_ff3fe3fcde9a_24 e f⟩
example : tests check_ff3fe3fcde9a_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十一条（节选）　本市建立淮海战役红色资源名录，经调查认定的淮海战役红色资源，列入名录予以保护。
地方治理明确措施的记录
-/
def check_735915ceab09_11 : Rule :=
  ⟨"本市", ["建立"], "淮海战役红色资源名录"⟩
theorem rule_735915ceab09_11 (e : Evidence) (f : String → Fact) :
    ((review check_735915ceab09_11 e).1 = .recorded ↔
      check_735915ceab09_11.verbs ≠ [] ∧ e.scope check_735915ceab09_11.context = .yes ∧
      e.sameSubject check_735915ceab09_11.subject = .yes ∧
      ∀ v ∈ check_735915ceab09_11.verbs, e.measure v check_735915ceab09_11.subject = .yes) ∧
    review check_735915ceab09_11 {e with outcome := f} = ((review check_735915ceab09_11 e).1, f check_735915ceab09_11.subject) :=
  ⟨recorded_iff check_735915ceab09_11 e, outcome_independent check_735915ceab09_11 e f⟩
example : tests check_735915ceab09_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第三十八条（节选）　本市推动与淮北市、临沂市、商丘市、宿州市等建立区域淮海战役红色资源共建共享机制，推进保护规划和保护标准相衔接，加强工作交流与合作，促进区域淮海战役红色资源保护和传承弘扬一体化高质量发展。
地方治理明确措施的记录
-/
def check_735915ceab09_38 : Rule :=
  ⟨"本市推动与淮北市、临沂市、商丘市、宿州市等建立区域淮海战役红色资源共建共享机制，", ["推进"], "保护规划和保护标准相衔接"⟩
theorem rule_735915ceab09_38 (e : Evidence) (f : String → Fact) :
    ((review check_735915ceab09_38 e).1 = .recorded ↔
      check_735915ceab09_38.verbs ≠ [] ∧ e.scope check_735915ceab09_38.context = .yes ∧
      e.sameSubject check_735915ceab09_38.subject = .yes ∧
      ∀ v ∈ check_735915ceab09_38.verbs, e.measure v check_735915ceab09_38.subject = .yes) ∧
    review check_735915ceab09_38 {e with outcome := f} = ((review check_735915ceab09_38 e).1, f check_735915ceab09_38.subject) :=
  ⟨recorded_iff check_735915ceab09_38 e, outcome_independent check_735915ceab09_38 e f⟩
example : tests check_735915ceab09_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第十条（节选）　本行政区域内的机关、团体、企业、事业单位及其他组织设立的爱国卫生工作机构或专、兼职人员，在所在地爱卫会的部署、指导下，开展本部门、本系统、本单位的爱国卫生工作。
地方治理明确措施的记录
-/
def check_e049e6c4dd10_10 : Rule :=
  ⟨"本行政区域内的机关、团体、企业、事业单位及其他组织设立的爱国卫生工作机构或专、兼职人员，在所在地爱卫会的部署、指导下，", ["开展"], "本部门、本系统、本单位的爱国卫生工作"⟩
theorem rule_e049e6c4dd10_10 (e : Evidence) (f : String → Fact) :
    ((review check_e049e6c4dd10_10 e).1 = .recorded ↔
      check_e049e6c4dd10_10.verbs ≠ [] ∧ e.scope check_e049e6c4dd10_10.context = .yes ∧
      e.sameSubject check_e049e6c4dd10_10.subject = .yes ∧
      ∀ v ∈ check_e049e6c4dd10_10.verbs, e.measure v check_e049e6c4dd10_10.subject = .yes) ∧
    review check_e049e6c4dd10_10 {e with outcome := f} = ((review check_e049e6c4dd10_10 e).1, f check_e049e6c4dd10_10.subject) :=
  ⟨recorded_iff check_e049e6c4dd10_10 e, outcome_independent check_e049e6c4dd10_10 e f⟩
example : tests check_e049e6c4dd10_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十九条（节选）　市、县（市）、区人民政府依托政府官网建立矛盾纠纷预防化解信息版块，统一公布相关单位、平台关于非诉讼化解矛盾纠纷的受理事项范围、办理程序、地址网址和其他便民信息。
地方治理明确措施的记录
-/
def check_a94ebaa7eec6_39 : Rule :=
  ⟨"市、县（市）、区人民政府依托政府官网建立矛盾纠纷预防化解信息版块，统一", ["公布"], "相关单位、平台关于非诉讼化解矛盾纠纷的受理事项范围、办理程序、地址网址和其他便民信息"⟩
theorem rule_a94ebaa7eec6_39 (e : Evidence) (f : String → Fact) :
    ((review check_a94ebaa7eec6_39 e).1 = .recorded ↔
      check_a94ebaa7eec6_39.verbs ≠ [] ∧ e.scope check_a94ebaa7eec6_39.context = .yes ∧
      e.sameSubject check_a94ebaa7eec6_39.subject = .yes ∧
      ∀ v ∈ check_a94ebaa7eec6_39.verbs, e.measure v check_a94ebaa7eec6_39.subject = .yes) ∧
    review check_a94ebaa7eec6_39 {e with outcome := f} = ((review check_a94ebaa7eec6_39 e).1, f check_a94ebaa7eec6_39.subject) :=
  ⟨recorded_iff check_a94ebaa7eec6_39 e, outcome_independent check_a94ebaa7eec6_39 e f⟩
example : tests check_a94ebaa7eec6_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十八条（节选）　建设具有国际竞争力的先进制造业基地，提高核心基础零部件、关键基础材料及整体产品质量，改造提升工程机械、农副产品和食品加工、煤盐化工、绿色冶金、建筑建材等传统优势产业，培育壮大新能源、电子信息、新材料、新医药、高端装备、节能环保等战略新兴产业，提升产业质量竞争力。
地方治理明确措施的记录
-/
def check_aa4c9ac8c224_18 : Rule :=
  ⟨"建设具有国际竞争力的先进制造业基地，提高核心基础零部件、关键基础材料及整体产品质量，改造提升工程机械、农副产品和食品加工、煤盐化工、绿色冶金、建筑建材等传统优势产业，", ["培育"], "壮大新能源、电子信息、新材料、新医药、高端装备、节能环保等战略新兴产业"⟩
theorem rule_aa4c9ac8c224_18 (e : Evidence) (f : String → Fact) :
    ((review check_aa4c9ac8c224_18 e).1 = .recorded ↔
      check_aa4c9ac8c224_18.verbs ≠ [] ∧ e.scope check_aa4c9ac8c224_18.context = .yes ∧
      e.sameSubject check_aa4c9ac8c224_18.subject = .yes ∧
      ∀ v ∈ check_aa4c9ac8c224_18.verbs, e.measure v check_aa4c9ac8c224_18.subject = .yes) ∧
    review check_aa4c9ac8c224_18 {e with outcome := f} = ((review check_aa4c9ac8c224_18 e).1, f check_aa4c9ac8c224_18.subject) :=
  ⟨recorded_iff check_aa4c9ac8c224_18 e, outcome_independent check_aa4c9ac8c224_18 e f⟩
example : tests check_aa4c9ac8c224_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
