import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第十九条（节选）　农村自建房实行一户一宅、退旧建新的原则，
并列原则分项复核
-/
def check_772b33a82ed0_19 : Rule :=
  ⟨"农村自建房", "实行", "一户一宅", "退旧建新", []⟩
theorem rule_772b33a82ed0_19 (e : Evidence) :
    review check_772b33a82ed0_19 e = .met ↔ confirmed check_772b33a82ed0_19 e :=
  met_iff check_772b33a82ed0_19 e
example : tests check_772b33a82ed0_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第五条（节选）　县级以上人民政府按照属地管理、分级负责的原则，
并列原则分项复核
-/
def check_057b76f6d51c_5 : Rule :=
  ⟨"县级以上人民政府", "按照", "属地管理", "分级负责", []⟩
theorem rule_057b76f6d51c_5 (e : Evidence) :
    review check_057b76f6d51c_5 e = .met ↔ confirmed check_057b76f6d51c_5 e :=
  met_iff check_057b76f6d51c_5 e
example : tests check_057b76f6d51c_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
