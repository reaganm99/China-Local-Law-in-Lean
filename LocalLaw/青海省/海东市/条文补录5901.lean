import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四条（节选）　城市管理应当遵循以人为本、绿色发展、依法管理、服务优先、综合治理的原则。
多项原则分项复核
-/
def check_acc75c4018f7_4 : Rule :=
  ⟨"城市管理应当", "遵循", "以人为本", "绿色发展", ["依法管理", "服务优先", "综合治理"]⟩
theorem rule_acc75c4018f7_4 (e : Evidence) :
    review check_acc75c4018f7_4 e = .met ↔ confirmed check_acc75c4018f7_4 e :=
  met_iff check_acc75c4018f7_4 e
example : tests check_acc75c4018f7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三条（节选）　平安建设坚持中国共产党的领导，坚持以人民为中心，坚持遵循总体国家安全观，统筹发展和安全，坚持系统治理、依法治理、综合治理、源头治理和专项治理的原则。
多项原则分项复核
-/
def check_f044ec505346_3 : Rule :=
  ⟨"平安建设坚持中国共产党的领导，坚持以人民为中心，坚持遵循总体国家安全观，统筹发展和安全，", "坚持", "系统治理", "依法治理", ["综合治理", "源头治理和专项治理"]⟩
theorem rule_f044ec505346_3 (e : Evidence) :
    review check_f044ec505346_3 e = .met ↔ confirmed check_f044ec505346_3 e :=
  met_iff check_f044ec505346_3 e
example : tests check_f044ec505346_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
