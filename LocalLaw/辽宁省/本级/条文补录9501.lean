import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第十条（节选）　工资集体协商的双方协商代表人数应当对等，每方为三至九人，不得相互兼任。
对应履行行为与禁止行为
-/
def check_872e9c994410_10 : Rule :=
  ⟨"工资集体协商的双方协商代表人数", "对等，每方为三至九人", "相互兼任"⟩
theorem rule_872e9c994410_10 (e : Evidence) :
    (review check_872e9c994410_10 e = .bothMet ↔
      e.scope check_872e9c994410_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_872e9c994410_10.required = .yes ∧ e.occurred check_872e9c994410_10.forbidden = .no) ∧
    (review check_872e9c994410_10 e = .bothFailed ↔
      e.scope check_872e9c994410_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_872e9c994410_10.required = .no ∧ e.occurred check_872e9c994410_10.forbidden = .yes) :=
  outcomes check_872e9c994410_10 e
example : tests check_872e9c994410_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第七条（节选）　居民委员会进行工作，应当坚持群众路线，充分发扬民主，不得强迫命令。
对应履行行为与禁止行为
-/
def check_db8fea1af39f_7 : Rule :=
  ⟨"居民委员会进行工作，", "坚持群众路线，充分发扬民主", "强迫命令"⟩
theorem rule_db8fea1af39f_7 (e : Evidence) :
    (review check_db8fea1af39f_7 e = .bothMet ↔
      e.scope check_db8fea1af39f_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_db8fea1af39f_7.required = .yes ∧ e.occurred check_db8fea1af39f_7.forbidden = .no) ∧
    (review check_db8fea1af39f_7 e = .bothFailed ↔
      e.scope check_db8fea1af39f_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_db8fea1af39f_7.required = .no ∧ e.occurred check_db8fea1af39f_7.forbidden = .yes) :=
  outcomes check_db8fea1af39f_7 e
example : tests check_db8fea1af39f_7 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第五条（节选）　从事技术贸易和技术贸易服务活动，必须遵守法律、法规，遵守职业道德和社会公德，维护经济秩序和社会公共利益，不得侵害公民、法人和其他组织的合法权益。
对应履行行为与禁止行为
-/
def check_7edd109c8392_5 : Rule :=
  ⟨"从事技术贸易和技术贸易服务活动，", "遵守法律、法规，遵守职业道德和社会公德，维护经济秩序和社会公共利益", "侵害公民、法人和其他组织的合法权益"⟩
theorem rule_7edd109c8392_5 (e : Evidence) :
    (review check_7edd109c8392_5 e = .bothMet ↔
      e.scope check_7edd109c8392_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7edd109c8392_5.required = .yes ∧ e.occurred check_7edd109c8392_5.forbidden = .no) ∧
    (review check_7edd109c8392_5 e = .bothFailed ↔
      e.scope check_7edd109c8392_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7edd109c8392_5.required = .no ∧ e.occurred check_7edd109c8392_5.forbidden = .yes) :=
  outcomes check_7edd109c8392_5 e
example : tests check_7edd109c8392_5 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第八条（节选）　政府投资的水利工程建设项目所需资金应当按照国家有关规定拨付，不得由施工单位垫资建设。
对应履行行为与禁止行为
-/
def check_9e757a629462_8 : Rule :=
  ⟨"政府投资的水利工程建设项目所需资金", "按照国家有关规定拨付", "由施工单位垫资建设"⟩
theorem rule_9e757a629462_8 (e : Evidence) :
    (review check_9e757a629462_8 e = .bothMet ↔
      e.scope check_9e757a629462_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9e757a629462_8.required = .yes ∧ e.occurred check_9e757a629462_8.forbidden = .no) ∧
    (review check_9e757a629462_8 e = .bothFailed ↔
      e.scope check_9e757a629462_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9e757a629462_8.required = .no ∧ e.occurred check_9e757a629462_8.forbidden = .yes) :=
  outcomes check_9e757a629462_8 e
example : tests check_9e757a629462_8 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第二十四条（节选）　客运包车应当凭车籍所在地交通运输主管部门配发的包车客运标志牌，按照约定的时间、起始地、目的地和线路运行，并持有包车合同，不得招揽包车合同外的旅客乘车。
对应履行行为与禁止行为
-/
def check_6d5bdf5144eb_24 : Rule :=
  ⟨"客运包车", "凭车籍所在地交通运输主管部门配发的包车客运标志牌，按照约定的时间、起始地、目的地和线路运行，并持有包车合同", "招揽包车合同外的旅客乘车"⟩
theorem rule_6d5bdf5144eb_24 (e : Evidence) :
    (review check_6d5bdf5144eb_24 e = .bothMet ↔
      e.scope check_6d5bdf5144eb_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6d5bdf5144eb_24.required = .yes ∧ e.occurred check_6d5bdf5144eb_24.forbidden = .no) ∧
    (review check_6d5bdf5144eb_24 e = .bothFailed ↔
      e.scope check_6d5bdf5144eb_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6d5bdf5144eb_24.required = .no ∧ e.occurred check_6d5bdf5144eb_24.forbidden = .yes) :=
  outcomes check_6d5bdf5144eb_24 e
example : tests check_6d5bdf5144eb_24 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
