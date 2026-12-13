import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第六十条（节选）　住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，应当交存专项维修资金。但是一个业主所有且与其他物业不具有共用部位、共用设施设备的除外。
义务事项明示除外核对
-/
def check_60b93c32470a_60 : Rule :=
  ⟨"住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，", .duty, "交存专项维修资金", "一个业主所有且与其他物业不具有共用部位、共用设施设备的"⟩
theorem rule_60b93c32470a_60 (e : Evidence) :
    (review check_60b93c32470a_60 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_60b93c32470a_60.exception = .yes) ∧
    (review check_60b93c32470a_60 e = ordinary check_60b93c32470a_60.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_60b93c32470a_60.exception = .no ∧ e.happened check_60b93c32470a_60.action = .yes) :=
  ⟨exception_iff check_60b93c32470a_60 e, main_iff check_60b93c32470a_60 e⟩
example : tests check_60b93c32470a_60 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第三十三条（节选）　被征收人选择房屋产权调换的，市、区人民政府提供的用于产权调换房屋的建筑面积应当不小于被征收房屋的建筑面积，但被征收人要求小于被征收房屋建筑面积的除外。
义务事项明示除外核对
-/
def check_bd5c2bb2fe08_33 : Rule :=
  ⟨"被征收人选择房屋产权调换的，市、区人民政府提供的用于产权调换房屋的建筑面积", .duty, "不小于被征收房屋的建筑面积", "被征收人要求小于被征收房屋建筑面积的"⟩
theorem rule_bd5c2bb2fe08_33 (e : Evidence) :
    (review check_bd5c2bb2fe08_33 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_bd5c2bb2fe08_33.exception = .yes) ∧
    (review check_bd5c2bb2fe08_33 e = ordinary check_bd5c2bb2fe08_33.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_bd5c2bb2fe08_33.exception = .no ∧ e.happened check_bd5c2bb2fe08_33.action = .yes) :=
  ⟨exception_iff check_bd5c2bb2fe08_33 e, main_iff check_bd5c2bb2fe08_33 e⟩
example : tests check_bd5c2bb2fe08_33 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
