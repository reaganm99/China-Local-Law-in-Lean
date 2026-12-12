import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第二十三条（节选）　任何单位和个人不得在村庄内实施下列行为：（一）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；（二）随意在建筑物、构筑物、地面等公共设施上涂写、刻画、喷涂、粘贴；（三）公共场所随地吐痰、便溺，乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物；（四）破坏公厕卫生；（五）其他影响村容村貌和清洁卫生的行为。
逐项禁令核对
-/
def check_93011bd100b7_23 : Rule := ⟨.prohibition, "任何单位和个人不得在村庄内实施下列行为：", ["随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾", "随意在建筑物、构筑物、地面等公共设施上涂写、刻画、喷涂、粘贴", "公共场所随地吐痰、便溺，乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物", "破坏公厕卫生", "其他影响村容村貌和清洁卫生的行为"]⟩
theorem rule_93011bd100b7_23 (e : Evidence) (k : Nat) (s : String) (h : check_93011bd100b7_23.items[k]? = some s) :
    (review check_93011bd100b7_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_93011bd100b7_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_93011bd100b7_23 e k s h, applicable check_93011bd100b7_23 e k s h⟩
example : probes check_93011bd100b7_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
