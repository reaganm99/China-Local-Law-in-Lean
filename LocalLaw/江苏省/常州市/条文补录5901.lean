import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第三条（节选）　三星村遗址保护工作应当坚持保护为主、抢救第一、加强管理、合理利用、融合发展的原则，
多项原则分项复核
-/
def check_2b711e4313dd_3 : Rule :=
  ⟨"三星村遗址保护工作应当", "坚持", "保护为主", "抢救第一", ["加强管理", "合理利用", "融合发展"]⟩
theorem rule_2b711e4313dd_3 (e : Evidence) :
    review check_2b711e4313dd_3 e = .met ↔ confirmed check_2b711e4313dd_3 e :=
  met_iff check_2b711e4313dd_3 e
example : tests check_2b711e4313dd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三条（节选）　优化营商环境坚持中国共产党的领导，坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_1b1079f1390b_3 : Rule :=
  ⟨"优化营商环境坚持中国共产党的领导，", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_1b1079f1390b_3 (e : Evidence) :
    review check_1b1079f1390b_3 e = .met ↔ confirmed check_1b1079f1390b_3 e :=
  met_iff check_1b1079f1390b_3 e
example : tests check_1b1079f1390b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第三条（节选）　地下管线应当实行全生命周期管理，遵循政府主导、综合协调、规划引领、统筹建设、信息共享、保障安全的原则。
多项原则分项复核
-/
def check_365cc74902ec_3 : Rule :=
  ⟨"地下管线应当实行全生命周期管理，", "遵循", "政府主导", "综合协调", ["规划引领", "统筹建设", "信息共享", "保障安全"]⟩
theorem rule_365cc74902ec_3 (e : Evidence) :
    review check_365cc74902ec_3 e = .met ↔ confirmed check_365cc74902ec_3 e :=
  met_iff check_365cc74902ec_3 e
example : tests check_365cc74902ec_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第三条（节选）　天目湖保护应当坚持生态环境保护优先，遵循统一规划、综合防治、科学利用、可持续发展的原则。
多项原则分项复核
-/
def check_766cd8f4d8c7_3 : Rule :=
  ⟨"天目湖保护应当坚持生态环境保护优先，", "遵循", "统一规划", "综合防治", ["科学利用", "可持续发展"]⟩
theorem rule_766cd8f4d8c7_3 (e : Evidence) :
    review check_766cd8f4d8c7_3 e = .met ↔ confirmed check_766cd8f4d8c7_3 e :=
  met_iff check_766cd8f4d8c7_3 e
example : tests check_766cd8f4d8c7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第三条（节选）　租赁厂房安全管理应当以人为本，坚持安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_ea3d823dac28_3 : Rule :=
  ⟨"租赁厂房安全管理应当以人为本，", "坚持", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_ea3d823dac28_3 (e : Evidence) :
    review check_ea3d823dac28_3 e = .met ↔ confirmed check_ea3d823dac28_3 e :=
  met_iff check_ea3d823dac28_3 e
example : tests check_ea3d823dac28_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第三条（节选）　道路交通安全工作坚持以人为本，遵循安全第一、预防为主、协同共管、高效便民的原则。
多项原则分项复核
-/
def check_924585373bff_3 : Rule :=
  ⟨"道路交通安全工作坚持以人为本，", "遵循", "安全第一", "预防为主", ["协同共管", "高效便民"]⟩
theorem rule_924585373bff_3 (e : Evidence) :
    review check_924585373bff_3 e = .met ↔ confirmed check_924585373bff_3 e :=
  met_iff check_924585373bff_3 e
example : tests check_924585373bff_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第九条（节选）　本市按照政府投入引导、鼓励社会捐赠的原则，
并列原则分项复核
-/
def check_ed37d0668b9d_9 : Rule :=
  ⟨"本市", "按照", "政府投入引导", "鼓励社会捐赠", []⟩
theorem rule_ed37d0668b9d_9 (e : Evidence) :
    review check_ed37d0668b9d_9 e = .met ↔ confirmed check_ed37d0668b9d_9 e :=
  met_iff check_ed37d0668b9d_9 e
example : tests check_ed37d0668b9d_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
