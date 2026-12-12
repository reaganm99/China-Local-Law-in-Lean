import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第四条（节选）　国土绿化以植树造林为主,坚持生态效益优先、统一规划、分步实施的原则。
多项原则分项复核
-/
def check_4eb250060ce2_4 : Rule :=
  ⟨"国土绿化以植树造林为主,", "坚持", "生态效益优先", "统一规划", ["分步实施"]⟩
theorem rule_4eb250060ce2_4 (e : Evidence) :
    review check_4eb250060ce2_4 e = .met ↔ confirmed check_4eb250060ce2_4 e :=
  met_iff check_4eb250060ce2_4 e
example : tests check_4eb250060ce2_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第四条（节选）　城乡建设档案工作实行统筹规划、集中保管、层级管理和谁形成谁负责的原则，
多项原则分项复核
-/
def check_acc2d22a4989_4 : Rule :=
  ⟨"城乡建设档案工作", "实行", "统筹规划", "集中保管", ["层级管理和谁形成谁负责"]⟩
theorem rule_acc2d22a4989_4 (e : Evidence) :
    review check_acc2d22a4989_4 e = .met ↔ confirmed check_acc2d22a4989_4 e :=
  met_iff check_acc2d22a4989_4 e
example : tests check_acc2d22a4989_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第三条（节选）　水土保持工作践行绿水青山就是金山银山的理念，遵循预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，坚持谁开发利用水土资源谁负责保护、谁造成水土流失谁负责治理和补偿的原则。
并列原则分项复核
-/
def check_24f50eb6686a_3 : Rule :=
  ⟨"水土保持工作践行绿水青山就是金山银山的理念，遵循预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，", "坚持", "谁开发利用水土资源谁负责保护", "谁造成水土流失谁负责治理和补偿", []⟩
theorem rule_24f50eb6686a_3 (e : Evidence) :
    review check_24f50eb6686a_3 e = .met ↔ confirmed check_24f50eb6686a_3 e :=
  met_iff check_24f50eb6686a_3 e
example : tests check_24f50eb6686a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第三条（节选）　水库保护管理工作应当坚持统筹规划、综合利用、防治结合、保护与开发并举的原则，
多项原则分项复核
-/
def check_8036a5a74981_3 : Rule :=
  ⟨"水库保护管理工作应当", "坚持", "统筹规划", "综合利用", ["防治结合", "保护与开发并举"]⟩
theorem rule_8036a5a74981_3 (e : Evidence) :
    review check_8036a5a74981_3 e = .met ↔ confirmed check_8036a5a74981_3 e :=
  met_iff check_8036a5a74981_3 e
example : tests check_8036a5a74981_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
