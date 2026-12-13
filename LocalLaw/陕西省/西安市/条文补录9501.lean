import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十四条（节选）　从事旅游观光、宗教活动，拍摄音像资料，举办大型活动等需要利用或者使用不可移动文物的，应当保持文物原状，保护建筑物及其附属文物的安全，不得损毁、改建、添建或者拆除不可移动文物。
对应履行行为与禁止行为
-/
def check_01dfc3440344_44 : Rule :=
  ⟨"从事旅游观光、宗教活动，拍摄音像资料，举办大型活动等需要利用或者使用不可移动文物的，", "保持文物原状，保护建筑物及其附属文物的安全", "损毁、改建、添建或者拆除不可移动文物"⟩
theorem rule_01dfc3440344_44 (e : Evidence) :
    (review check_01dfc3440344_44 e = .bothMet ↔
      e.scope check_01dfc3440344_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_01dfc3440344_44.required = .yes ∧ e.occurred check_01dfc3440344_44.forbidden = .no) ∧
    (review check_01dfc3440344_44 e = .bothFailed ↔
      e.scope check_01dfc3440344_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_01dfc3440344_44.required = .no ∧ e.occurred check_01dfc3440344_44.forbidden = .yes) :=
  outcomes check_01dfc3440344_44 e
example : tests check_01dfc3440344_44 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十四条（节选）　向垃圾收集站倾倒垃圾的，必须遵守城市管理部门规定的时间、地点、方式，将垃圾倾倒在收集容器内，不得随意抛撒。
对应履行行为与禁止行为
-/
def check_1ea097c8c981_34 : Rule :=
  ⟨"向垃圾收集站倾倒垃圾的，", "遵守城市管理部门规定的时间、地点、方式，将垃圾倾倒在收集容器内", "随意抛撒"⟩
theorem rule_1ea097c8c981_34 (e : Evidence) :
    (review check_1ea097c8c981_34 e = .bothMet ↔
      e.scope check_1ea097c8c981_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_1ea097c8c981_34.required = .yes ∧ e.occurred check_1ea097c8c981_34.forbidden = .no) ∧
    (review check_1ea097c8c981_34 e = .bothFailed ↔
      e.scope check_1ea097c8c981_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_1ea097c8c981_34.required = .no ∧ e.occurred check_1ea097c8c981_34.forbidden = .yes) :=
  outcomes check_1ea097c8c981_34 e
example : tests check_1ea097c8c981_34 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第五十四条（节选）　接送幼儿园、小学、中学学生的机动车，应当在学生上下学时段，按照划定的区域在道路右侧单排停靠，即停即走，不得影响其他车辆通行。
对应履行行为与禁止行为
-/
def check_e298ba20766e_54 : Rule :=
  ⟨"接送幼儿园、小学、中学学生的机动车，", "在学生上下学时段，按照划定的区域在道路右侧单排停靠，即停即走", "影响其他车辆通行"⟩
theorem rule_e298ba20766e_54 (e : Evidence) :
    (review check_e298ba20766e_54 e = .bothMet ↔
      e.scope check_e298ba20766e_54.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e298ba20766e_54.required = .yes ∧ e.occurred check_e298ba20766e_54.forbidden = .no) ∧
    (review check_e298ba20766e_54 e = .bothFailed ↔
      e.scope check_e298ba20766e_54.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e298ba20766e_54.required = .no ∧ e.occurred check_e298ba20766e_54.forbidden = .yes) :=
  outcomes check_e298ba20766e_54 e
example : tests check_e298ba20766e_54 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第七十八条（节选）　业主、物业服务企业应当按照不动产权属证书载明的用途，或者资源规划主管部门批准的设计用途，使用物业及公共建筑和共用设施，不得擅自改变用途。
对应履行行为与禁止行为
-/
def check_299bd6a0a564_78 : Rule :=
  ⟨"业主、物业服务企业", "按照不动产权属证书载明的用途，或者资源规划主管部门批准的设计用途，使用物业及公共建筑和共用设施", "擅自改变用途"⟩
theorem rule_299bd6a0a564_78 (e : Evidence) :
    (review check_299bd6a0a564_78 e = .bothMet ↔
      e.scope check_299bd6a0a564_78.context = .yes ∧ e.linked = .yes ∧
      e.performed check_299bd6a0a564_78.required = .yes ∧ e.occurred check_299bd6a0a564_78.forbidden = .no) ∧
    (review check_299bd6a0a564_78 e = .bothFailed ↔
      e.scope check_299bd6a0a564_78.context = .yes ∧ e.linked = .yes ∧
      e.performed check_299bd6a0a564_78.required = .no ∧ e.occurred check_299bd6a0a564_78.forbidden = .yes) :=
  outcomes check_299bd6a0a564_78 e
example : tests check_299bd6a0a564_78 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第三十六条（节选）　接送幼儿园、小学、中学学生的机动车应当在学校门口靠道路右侧单排临时停车，即停即走，不得影响道路通行。
对应履行行为与禁止行为
-/
def check_7a974c3dd5b4_36 : Rule :=
  ⟨"接送幼儿园、小学、中学学生的机动车", "在学校门口靠道路右侧单排临时停车，即停即走", "影响道路通行"⟩
theorem rule_7a974c3dd5b4_36 (e : Evidence) :
    (review check_7a974c3dd5b4_36 e = .bothMet ↔
      e.scope check_7a974c3dd5b4_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7a974c3dd5b4_36.required = .yes ∧ e.occurred check_7a974c3dd5b4_36.forbidden = .no) ∧
    (review check_7a974c3dd5b4_36 e = .bothFailed ↔
      e.scope check_7a974c3dd5b4_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7a974c3dd5b4_36.required = .no ∧ e.occurred check_7a974c3dd5b4_36.forbidden = .yes) :=
  outcomes check_7a974c3dd5b4_36 e
example : tests check_7a974c3dd5b4_36 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
