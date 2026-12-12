import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第三条（节选）　城市供水坚持政府主导、统一规划和节约用水的原则，
并列原则分项复核
-/
def check_1245f874bc44_3 : Rule :=
  ⟨"城市供水", "坚持", "政府主导", "统一规划和节约用水", []⟩
theorem rule_1245f874bc44_3 (e : Evidence) :
    review check_1245f874bc44_3 e = .met ↔ confirmed check_1245f874bc44_3 e :=
  met_iff check_1245f874bc44_3 e
example : tests check_1245f874bc44_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
