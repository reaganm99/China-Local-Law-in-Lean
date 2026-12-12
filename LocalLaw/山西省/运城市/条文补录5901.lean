import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文节选
第三条（节选）　关圣文化建筑群的保护应当遵循保护为主、抢救第一、合理利用、加强管理的方针和不改变文物原状的原则。
多项原则分项复核
-/
def check_4be78726363f_3 : Rule :=
  ⟨"关圣文化建筑群的保护应当", "遵循", "保护为主", "抢救第一", ["合理利用", "加强管理的方针和不改变文物原状"]⟩
theorem rule_4be78726363f_3 (e : Evidence) :
    review check_4be78726363f_3 e = .met ↔ confirmed check_4be78726363f_3 e :=
  met_iff check_4be78726363f_3 e
example : tests check_4be78726363f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第六条（节选）　城市建筑垃圾的管理实行减量化、资源化、无害化和谁产生、谁承担处理责任的原则。
多项原则分项复核
-/
def check_0896c1ab7523_6 : Rule :=
  ⟨"城市建筑垃圾的管理", "实行", "减量化", "资源化", ["无害化和谁产生", "谁承担处理责任"]⟩
theorem rule_0896c1ab7523_6 (e : Evidence) :
    review check_0896c1ab7523_6 e = .met ↔ confirmed check_0896c1ab7523_6 e :=
  met_iff check_0896c1ab7523_6 e
example : tests check_0896c1ab7523_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第四条（节选）　文明行为促进工作应当遵循以人为本、统筹推进、奖惩结合的原则，
多项原则分项复核
-/
def check_731e89f3927c_4 : Rule :=
  ⟨"文明行为促进工作应当", "遵循", "以人为本", "统筹推进", ["奖惩结合"]⟩
theorem rule_731e89f3927c_4 (e : Evidence) :
    review check_731e89f3927c_4 e = .met ↔ confirmed check_731e89f3927c_4 e :=
  met_iff check_731e89f3927c_4 e
example : tests check_731e89f3927c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第二十四条（节选）　遗址利用应当以确保遗址安全为前提，遵循合理、适度、可持续的原则，
多项原则分项复核
-/
def check_66cb47dcb11d_24 : Rule :=
  ⟨"遗址利用应当以确保遗址安全为前提，", "遵循", "合理", "适度", ["可持续"]⟩
theorem rule_66cb47dcb11d_24 (e : Evidence) :
    review check_66cb47dcb11d_24 e = .met ↔ confirmed check_66cb47dcb11d_24 e :=
  met_iff check_66cb47dcb11d_24 e
example : tests check_66cb47dcb11d_24 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
