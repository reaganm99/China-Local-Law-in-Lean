import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十条（节选）　行政管理部门按照职权行使日常行政检查，应当有两名以上行政执法人员参加，并出示行政执法证，不得影响企业的正常生产经营活动。
对应履行行为与禁止行为
-/
def check_55bb1cc815a9_30 : Rule :=
  ⟨"行政管理部门按照职权行使日常行政检查，", "有两名以上行政执法人员参加，并出示行政执法证", "影响企业的正常生产经营活动"⟩
theorem rule_55bb1cc815a9_30 (e : Evidence) :
    (review check_55bb1cc815a9_30 e = .bothMet ↔
      e.scope check_55bb1cc815a9_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_55bb1cc815a9_30.required = .yes ∧ e.occurred check_55bb1cc815a9_30.forbidden = .no) ∧
    (review check_55bb1cc815a9_30 e = .bothFailed ↔
      e.scope check_55bb1cc815a9_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_55bb1cc815a9_30.required = .no ∧ e.occurred check_55bb1cc815a9_30.forbidden = .yes) :=
  outcomes check_55bb1cc815a9_30 e
example : tests check_55bb1cc815a9_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十五条（节选）　业主、物业使用人应当按照规划行政管理部门批准或者不动产登记簿载明的用途使用住宅，不得擅自改变其使用性质。
对应履行行为与禁止行为
-/
def check_5a700e25ed78_45 : Rule :=
  ⟨"业主、物业使用人", "按照规划行政管理部门批准或者不动产登记簿载明的用途使用住宅", "擅自改变其使用性质"⟩
theorem rule_5a700e25ed78_45 (e : Evidence) :
    (review check_5a700e25ed78_45 e = .bothMet ↔
      e.scope check_5a700e25ed78_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5a700e25ed78_45.required = .yes ∧ e.occurred check_5a700e25ed78_45.forbidden = .no) ∧
    (review check_5a700e25ed78_45 e = .bothFailed ↔
      e.scope check_5a700e25ed78_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5a700e25ed78_45.required = .no ∧ e.occurred check_5a700e25ed78_45.forbidden = .yes) :=
  outcomes check_5a700e25ed78_45 e
example : tests check_5a700e25ed78_45 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第二十六条（节选）　城市轨道交通经营单位利用轨道交通设施设备发布广告的内容应当合法、真实，符合社会主义核心价值观的要求，不得违背公序良俗。
对应履行行为与禁止行为
-/
def check_5c8ff840c3c6_26 : Rule :=
  ⟨"城市轨道交通经营单位利用轨道交通设施设备发布广告的内容", "合法、真实，符合社会主义核心价值观的要求", "违背公序良俗"⟩
theorem rule_5c8ff840c3c6_26 (e : Evidence) :
    (review check_5c8ff840c3c6_26 e = .bothMet ↔
      e.scope check_5c8ff840c3c6_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5c8ff840c3c6_26.required = .yes ∧ e.occurred check_5c8ff840c3c6_26.forbidden = .no) ∧
    (review check_5c8ff840c3c6_26 e = .bothFailed ↔
      e.scope check_5c8ff840c3c6_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5c8ff840c3c6_26.required = .no ∧ e.occurred check_5c8ff840c3c6_26.forbidden = .yes) :=
  outcomes check_5c8ff840c3c6_26 e
example : tests check_5c8ff840c3c6_26 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
