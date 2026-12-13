import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十六条（节选）　市政务服务管理部门应当负责统筹、指导政务服务工作，组织有关部门编制政务服务清单和办事指南，并向社会公开，明确有关事项办理条件、办事材料、办理流程、容缺受理等内容，没有法律、法规、规章依据，不得增设政务服务事项的办理条件和环节。
对应履行行为与禁止行为
-/
def check_b99e924cb398_16 : Rule :=
  ⟨"市政务服务管理部门", "负责统筹、指导政务服务工作，组织有关部门编制政务服务清单和办事指南，并向社会公开，明确有关事项办理条件、办事材料、办理流程、容缺受理等内容，没有法律、法规、规章依据", "增设政务服务事项的办理条件和环节"⟩
theorem rule_b99e924cb398_16 (e : Evidence) :
    (review check_b99e924cb398_16 e = .bothMet ↔
      e.scope check_b99e924cb398_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b99e924cb398_16.required = .yes ∧ e.occurred check_b99e924cb398_16.forbidden = .no) ∧
    (review check_b99e924cb398_16 e = .bothFailed ↔
      e.scope check_b99e924cb398_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b99e924cb398_16.required = .no ∧ e.occurred check_b99e924cb398_16.forbidden = .yes) :=
  outcomes check_b99e924cb398_16 e
example : tests check_b99e924cb398_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三十条（节选）　转让方、受让方应当在转让合同中明确配套建设基础设施和公共服务设施的义务，并不得改变规划确定的使用性质。
对应履行行为与禁止行为
-/
def check_17f0adbb0342_30 : Rule :=
  ⟨"转让方、受让方", "在转让合同中明确配套建设基础设施和公共服务设施的义务", "改变规划确定的使用性质"⟩
theorem rule_17f0adbb0342_30 (e : Evidence) :
    (review check_17f0adbb0342_30 e = .bothMet ↔
      e.scope check_17f0adbb0342_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_17f0adbb0342_30.required = .yes ∧ e.occurred check_17f0adbb0342_30.forbidden = .no) ∧
    (review check_17f0adbb0342_30 e = .bothFailed ↔
      e.scope check_17f0adbb0342_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_17f0adbb0342_30.required = .no ∧ e.occurred check_17f0adbb0342_30.forbidden = .yes) :=
  outcomes check_17f0adbb0342_30 e
example : tests check_17f0adbb0342_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十一条（节选）　包公祠、包公墓、清风阁等历史人文景观资源，其地域视线范围内的新建、改建、扩建建设项目，应当进行景观影响分析，不得破坏景观。
对应履行行为与禁止行为
-/
def check_f0ff3d26269a_11 : Rule :=
  ⟨"包公祠、包公墓、清风阁等历史人文景观资源，其地域视线范围内的新建、改建、扩建建设项目，", "进行景观影响分析", "破坏景观"⟩
theorem rule_f0ff3d26269a_11 (e : Evidence) :
    (review check_f0ff3d26269a_11 e = .bothMet ↔
      e.scope check_f0ff3d26269a_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f0ff3d26269a_11.required = .yes ∧ e.occurred check_f0ff3d26269a_11.forbidden = .no) ∧
    (review check_f0ff3d26269a_11 e = .bothFailed ↔
      e.scope check_f0ff3d26269a_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f0ff3d26269a_11.required = .no ∧ e.occurred check_f0ff3d26269a_11.forbidden = .yes) :=
  outcomes check_f0ff3d26269a_11 e
example : tests check_f0ff3d26269a_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
