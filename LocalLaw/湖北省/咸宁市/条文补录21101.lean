import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第二十七条（节选）　鼓励单位和个人开展志愿服务活动，发展志愿服务组织，拓宽志愿服务领域，创新志愿服务方式，对志愿服务活动依法予以保障和激励。
地方治理明确措施的记录
-/
def check_fadb820f5d6d_27 : Rule :=
  ⟨"鼓励单位和个人开展志愿服务活动，", ["发展"], "志愿服务组织"⟩
theorem rule_fadb820f5d6d_27 (e : Evidence) (f : String → Fact) :
    ((review check_fadb820f5d6d_27 e).1 = .recorded ↔
      check_fadb820f5d6d_27.verbs ≠ [] ∧ e.scope check_fadb820f5d6d_27.context = .yes ∧
      e.sameSubject check_fadb820f5d6d_27.subject = .yes ∧
      ∀ v ∈ check_fadb820f5d6d_27.verbs, e.measure v check_fadb820f5d6d_27.subject = .yes) ∧
    review check_fadb820f5d6d_27 {e with outcome := f} = ((review check_fadb820f5d6d_27 e).1, f check_fadb820f5d6d_27.subject) :=
  ⟨recorded_iff check_fadb820f5d6d_27 e, outcome_independent check_fadb820f5d6d_27 e f⟩
example : tests check_fadb820f5d6d_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四十四条（节选）　陆水流域实行河（湖）长制，各级河（湖）长负责组织领导本行政区域内陆水流域水资源保护、河道管理、水污染防治、水环境治理、水生态修复等工作，协调解决重大问题，对相关部门和下一级河（湖）长履职情况进行督导。
地方治理明确措施的记录
-/
def check_4f9ed77475b2_44 : Rule :=
  ⟨"陆水流域实行河（湖）长制，各级河（湖）长负责组织领导本行政区域内陆水流域水资源保护、河道管理、水污染防治、水环境治理、水生态修复等工作，", ["协调"], "解决重大问题"⟩
theorem rule_4f9ed77475b2_44 (e : Evidence) (f : String → Fact) :
    ((review check_4f9ed77475b2_44 e).1 = .recorded ↔
      check_4f9ed77475b2_44.verbs ≠ [] ∧ e.scope check_4f9ed77475b2_44.context = .yes ∧
      e.sameSubject check_4f9ed77475b2_44.subject = .yes ∧
      ∀ v ∈ check_4f9ed77475b2_44.verbs, e.measure v check_4f9ed77475b2_44.subject = .yes) ∧
    review check_4f9ed77475b2_44 {e with outcome := f} = ((review check_4f9ed77475b2_44 e).1, f check_4f9ed77475b2_44.subject) :=
  ⟨recorded_iff check_4f9ed77475b2_44 e, outcome_independent check_4f9ed77475b2_44 e f⟩
example : tests check_4f9ed77475b2_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
