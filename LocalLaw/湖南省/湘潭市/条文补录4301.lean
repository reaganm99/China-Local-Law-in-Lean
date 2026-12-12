import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第五条（节选）　村（居）民委员会应当做好下列工作：（一）宣传居家养老服务有关法律政策，教育村（居）民履行依法应尽的义务；（二）反映老年人的需求，维护老年人合法权益，为老年人服务；（三）督促不履行赡养、扶养义务的赡养人、扶养人履行义务；（四）调解养老民间纠纷；（五）依法做好基层群众性自治组织保障老年人合法权益的其他工作，并协助乡镇人民政府或者街道办事处做好居家养老服务其他相关工作。
逐项履行核对
-/
def check_1dd55f92e894_5 : Rule := ⟨.duty, "村（居）民委员会应当做好下列工作：", ["宣传居家养老服务有关法律政策，教育村（居）民履行依法应尽的义务", "反映老年人的需求，维护老年人合法权益，为老年人服务", "督促不履行赡养、扶养义务的赡养人、扶养人履行义务", "调解养老民间纠纷", "依法做好基层群众性自治组织保障老年人合法权益的其他工作，并协助乡镇人民政府或者街道办事处做好居家养老服务其他相关工作"]⟩
theorem rule_1dd55f92e894_5 (e : Evidence) (k : Nat) (s : String) (h : check_1dd55f92e894_5.items[k]? = some s) :
    (review check_1dd55f92e894_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1dd55f92e894_5 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1dd55f92e894_5 e k s h, applicable check_1dd55f92e894_5 e k s h⟩
example : probes check_1dd55f92e894_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第二十四条（节选）　禁止在灌区水库和渠道内从事下列破坏水生态和水环境的行为：（一）排放生活污水、工业废液，倾倒废渣、垃圾的；（二）电鱼、毒鱼、炸鱼等破坏水生态和污染水体的。
逐项禁令核对
-/
def check_21aae30947d7_24 : Rule := ⟨.prohibition, "禁止在灌区水库和渠道内从事下列破坏水生态和水环境的行为：", ["排放生活污水、工业废液，倾倒废渣、垃圾的", "电鱼、毒鱼、炸鱼等破坏水生态和污染水体的"]⟩
theorem rule_21aae30947d7_24 (e : Evidence) (k : Nat) (s : String) (h : check_21aae30947d7_24.items[k]? = some s) :
    (review check_21aae30947d7_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_21aae30947d7_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_21aae30947d7_24 e k s h, applicable check_21aae30947d7_24 e k s h⟩
example : probes check_21aae30947d7_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
