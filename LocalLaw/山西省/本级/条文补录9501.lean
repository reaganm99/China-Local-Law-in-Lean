import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第二十一条（节选）　已实行生活垃圾分类投放的区域，单位和个人应当按照生活垃圾具体分类目录和投放规范，将生活垃圾分类投放至指定投放点的收集容器内，不得随意倾倒、抛撒、堆放或者焚烧。
对应履行行为与禁止行为
-/
def check_87fdbc05e6f0_21 : Rule :=
  ⟨"已实行生活垃圾分类投放的区域，单位和个人", "按照生活垃圾具体分类目录和投放规范，将生活垃圾分类投放至指定投放点的收集容器内", "随意倾倒、抛撒、堆放或者焚烧"⟩
theorem rule_87fdbc05e6f0_21 (e : Evidence) :
    (review check_87fdbc05e6f0_21 e = .bothMet ↔
      e.scope check_87fdbc05e6f0_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_87fdbc05e6f0_21.required = .yes ∧ e.occurred check_87fdbc05e6f0_21.forbidden = .no) ∧
    (review check_87fdbc05e6f0_21 e = .bothFailed ↔
      e.scope check_87fdbc05e6f0_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_87fdbc05e6f0_21.required = .no ∧ e.occurred check_87fdbc05e6f0_21.forbidden = .yes) :=
  outcomes check_87fdbc05e6f0_21 e
example : tests check_87fdbc05e6f0_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十五条（节选）　在高速公路上进行施工、维修、养护等作业的单位，除日常维修、养护外，应当在批准的时间、地点和范围内进行，不得擅自变更作业的时间、地点和范围。
对应履行行为与禁止行为
-/
def check_4729a5747ba5_45 : Rule :=
  ⟨"在高速公路上进行施工、维修、养护等作业的单位，除日常维修、养护外，", "在批准的时间、地点和范围内进行", "擅自变更作业的时间、地点和范围"⟩
theorem rule_4729a5747ba5_45 (e : Evidence) :
    (review check_4729a5747ba5_45 e = .bothMet ↔
      e.scope check_4729a5747ba5_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4729a5747ba5_45.required = .yes ∧ e.occurred check_4729a5747ba5_45.forbidden = .no) ∧
    (review check_4729a5747ba5_45 e = .bothFailed ↔
      e.scope check_4729a5747ba5_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4729a5747ba5_45.required = .no ∧ e.occurred check_4729a5747ba5_45.forbidden = .yes) :=
  outcomes check_4729a5747ba5_45 e
example : tests check_4729a5747ba5_45 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二十五条（节选）　被批准服现役的新兵应当按照规定时间到指定地点报到，不得拒绝、逃避征集服现役。
对应履行行为与禁止行为
-/
def check_a825328a09d5_25 : Rule :=
  ⟨"被批准服现役的新兵", "按照规定时间到指定地点报到", "拒绝、逃避征集服现役"⟩
theorem rule_a825328a09d5_25 (e : Evidence) :
    (review check_a825328a09d5_25 e = .bothMet ↔
      e.scope check_a825328a09d5_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a825328a09d5_25.required = .yes ∧ e.occurred check_a825328a09d5_25.forbidden = .no) ∧
    (review check_a825328a09d5_25 e = .bothFailed ↔
      e.scope check_a825328a09d5_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a825328a09d5_25.required = .no ∧ e.occurred check_a825328a09d5_25.forbidden = .yes) :=
  outcomes check_a825328a09d5_25 e
example : tests check_a825328a09d5_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第三十五条（节选）　旅游经营者从事旅游经营业务，应当制作和保存完整的业务档案，按照国家有关规定向旅游管理部门报送统计报表，不得提供虚假数据或者伪造统计报表。
对应履行行为与禁止行为
-/
def check_d1eefdaebe9d_35 : Rule :=
  ⟨"旅游经营者从事旅游经营业务，", "制作和保存完整的业务档案，按照国家有关规定向旅游管理部门报送统计报表", "提供虚假数据或者伪造统计报表"⟩
theorem rule_d1eefdaebe9d_35 (e : Evidence) :
    (review check_d1eefdaebe9d_35 e = .bothMet ↔
      e.scope check_d1eefdaebe9d_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d1eefdaebe9d_35.required = .yes ∧ e.occurred check_d1eefdaebe9d_35.forbidden = .no) ∧
    (review check_d1eefdaebe9d_35 e = .bothFailed ↔
      e.scope check_d1eefdaebe9d_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d1eefdaebe9d_35.required = .no ∧ e.occurred check_d1eefdaebe9d_35.forbidden = .yes) :=
  outcomes check_d1eefdaebe9d_35 e
example : tests check_d1eefdaebe9d_35 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
