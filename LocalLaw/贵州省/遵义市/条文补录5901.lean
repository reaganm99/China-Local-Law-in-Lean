import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三条（节选）　历史文化名城的保护遵循科学规划、保护优先、合理利用的原则，
多项原则分项复核
-/
def check_44cd8f29d895_3 : Rule :=
  ⟨"历史文化名城的保护", "遵循", "科学规划", "保护优先", ["合理利用"]⟩
theorem rule_44cd8f29d895_3 (e : Evidence) :
    review check_44cd8f29d895_3 e = .met ↔ confirmed check_44cd8f29d895_3 e :=
  met_iff check_44cd8f29d895_3 e
example : tests check_44cd8f29d895_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第三条（节选）　市辖区集中式饮用水水源保护遵循科学规划、保护优先、防治结合、确保安全、信息公开的原则。
多项原则分项复核
-/
def check_45ea263bbe27_3 : Rule :=
  ⟨"市辖区集中式饮用水水源保护", "遵循", "科学规划", "保护优先", ["防治结合", "确保安全", "信息公开"]⟩
theorem rule_45ea263bbe27_3 (e : Evidence) :
    review check_45ea263bbe27_3 e = .met ↔ confirmed check_45ea263bbe27_3 e :=
  met_iff check_45ea263bbe27_3 e
example : tests check_45ea263bbe27_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第三条（节选）　海龙屯保护坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_8fba0bbacc4f_3 : Rule :=
  ⟨"海龙屯保护", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_8fba0bbacc4f_3 (e : Evidence) :
    review check_8fba0bbacc4f_3 e = .met ↔ confirmed check_8fba0bbacc4f_3 e :=
  met_iff check_8fba0bbacc4f_3 e
example : tests check_8fba0bbacc4f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第四条（节选）　红色文化遗存保护利用，坚持中国共产党的领导，坚持尊重史实、科学认定、依法保护、赓续传承、合理利用的原则，
多项原则分项复核
-/
def check_450d4ff73c7e_4 : Rule :=
  ⟨"红色文化遗存保护利用，坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["依法保护", "赓续传承", "合理利用"]⟩
theorem rule_450d4ff73c7e_4 (e : Evidence) :
    review check_450d4ff73c7e_4 e = .met ↔ confirmed check_450d4ff73c7e_4 e :=
  met_iff check_450d4ff73c7e_4 e
example : tests check_450d4ff73c7e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第三条（节选）　红高粱生产环境保护坚持保护优先、绿色发展、科学规划、综合施策、产业振兴的原则。
多项原则分项复核
-/
def check_784c67c78cf2_3 : Rule :=
  ⟨"红高粱生产环境保护", "坚持", "保护优先", "绿色发展", ["科学规划", "综合施策", "产业振兴"]⟩
theorem rule_784c67c78cf2_3 (e : Evidence) :
    review check_784c67c78cf2_3 e = .met ↔ confirmed check_784c67c78cf2_3 e :=
  met_iff check_784c67c78cf2_3 e
example : tests check_784c67c78cf2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第三条（节选）　治理违法建设遵循统一领导、属地为主、源头预防、协调联动和依法查处的原则。
多项原则分项复核
-/
def check_a47651b214d0_3 : Rule :=
  ⟨"治理违法建设", "遵循", "统一领导", "属地为主", ["源头预防", "协调联动和依法查处"]⟩
theorem rule_a47651b214d0_3 (e : Evidence) :
    review check_a47651b214d0_3 e = .met ↔ confirmed check_a47651b214d0_3 e :=
  met_iff check_a47651b214d0_3 e
example : tests check_a47651b214d0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
