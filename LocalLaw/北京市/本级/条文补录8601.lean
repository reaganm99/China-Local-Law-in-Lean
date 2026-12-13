import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第二十六条（节选）　除公路防护、养护需要外，禁止在公路建筑控制区内建设建筑物和地面构筑物。
禁止事项明示除外核对
-/
def check_45c91a7b44e6_26 : Rule :=
  ⟨"", .ban, "在公路建筑控制区内建设建筑物和地面构筑物", "公路防护、养护需要"⟩
theorem rule_45c91a7b44e6_26 (e : Evidence) :
    (review check_45c91a7b44e6_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_45c91a7b44e6_26.exception = .yes) ∧
    (review check_45c91a7b44e6_26 e = ordinary check_45c91a7b44e6_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_45c91a7b44e6_26.exception = .no ∧ e.happened check_45c91a7b44e6_26.action = .yes) :=
  ⟨exception_iff check_45c91a7b44e6_26 e, main_iff check_45c91a7b44e6_26 e⟩
example : tests check_45c91a7b44e6_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第六条（节选）　申请书必须加盖该组织的公章。依照《中华人民共和国集会游行示威法》有关规定不需要申请的除外。
义务事项明示除外核对
-/
def check_9b2965b41970_6 : Rule :=
  ⟨"申请书", .duty, "加盖该组织的公章", "依照《中华人民共和国集会游行示威法》有关规定不需要申请的"⟩
theorem rule_9b2965b41970_6 (e : Evidence) :
    (review check_9b2965b41970_6 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9b2965b41970_6.exception = .yes) ∧
    (review check_9b2965b41970_6 e = ordinary check_9b2965b41970_6.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9b2965b41970_6.exception = .no ∧ e.happened check_9b2965b41970_6.action = .yes) :=
  ⟨exception_iff check_9b2965b41970_6 e, main_iff check_9b2965b41970_6 e⟩
example : tests check_9b2965b41970_6 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
