import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第四条（节选）　安化黑茶文化遗产的保护、保存工作坚持保护为主、合理利用、加强管理、传承发展的原则。
多项原则分项复核
-/
def check_7b9782f5cf34_4 : Rule :=
  ⟨"安化黑茶文化遗产的保护、保存工作", "坚持", "保护为主", "合理利用", ["加强管理", "传承发展"]⟩
theorem rule_7b9782f5cf34_4 (e : Evidence) :
    review check_7b9782f5cf34_4 e = .met ↔ confirmed check_7b9782f5cf34_4 e :=
  met_iff check_7b9782f5cf34_4 e
example : tests check_7b9782f5cf34_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第三条（节选）　畜禽、水产养殖污染防治应当坚持科学规划、预防为主、防治结合、综合利用、损害担责的原则，
多项原则分项复核
-/
def check_dde632f7bb66_3 : Rule :=
  ⟨"畜禽、水产养殖污染防治应当", "坚持", "科学规划", "预防为主", ["防治结合", "综合利用", "损害担责"]⟩
theorem rule_dde632f7bb66_3 (e : Evidence) :
    review check_dde632f7bb66_3 e = .met ↔ confirmed check_dde632f7bb66_3 e :=
  met_iff check_dde632f7bb66_3 e
example : tests check_dde632f7bb66_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
