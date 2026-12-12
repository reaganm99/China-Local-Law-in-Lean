import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第三条（节选）　制定和实施城乡规划，应当突出山、水、城、林交融一体的城市特色，遵循以人为本、城乡统筹、因地制宜、合理布局、节约用地、集约发展的原则，
多项原则分项复核
-/
def check_8f1c9dab5d9a_3 : Rule :=
  ⟨"制定和实施城乡规划，应当突出山、水、城、林交融一体的城市特色，", "遵循", "以人为本", "城乡统筹", ["因地制宜", "合理布局", "节约用地", "集约发展"]⟩
theorem rule_8f1c9dab5d9a_3 (e : Evidence) :
    review check_8f1c9dab5d9a_3 e = .met ↔ confirmed check_8f1c9dab5d9a_3 e :=
  met_iff check_8f1c9dab5d9a_3 e
example : tests check_8f1c9dab5d9a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第三条（节选）　文明行为促进工作应当构建党委统一领导、政府组织推进、部门各负其责、全社会共同参与的工作机制，坚持以人为本、共建共享、突出重点、统筹推进、奖惩结合的原则。
多项原则分项复核
-/
def check_b46706248e9c_3 : Rule :=
  ⟨"文明行为促进工作应当构建党委统一领导、政府组织推进、部门各负其责、全社会共同参与的工作机制，", "坚持", "以人为本", "共建共享", ["突出重点", "统筹推进", "奖惩结合"]⟩
theorem rule_b46706248e9c_3 (e : Evidence) :
    review check_b46706248e9c_3 e = .met ↔ confirmed check_b46706248e9c_3 e :=
  met_iff check_b46706248e9c_3 e
example : tests check_b46706248e9c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第四条（节选）　淮海战役红色资源保护，坚持中国共产党的领导，坚持尊重史实、严格保护、规范管理、永续传承的原则，
多项原则分项复核
-/
def check_d47625cdd606_4 : Rule :=
  ⟨"淮海战役红色资源保护，坚持中国共产党的领导，", "坚持", "尊重史实", "严格保护", ["规范管理", "永续传承"]⟩
theorem rule_d47625cdd606_4 (e : Evidence) :
    review check_d47625cdd606_4 e = .met ↔ confirmed check_d47625cdd606_4 e :=
  met_iff check_d47625cdd606_4 e
example : tests check_d47625cdd606_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
