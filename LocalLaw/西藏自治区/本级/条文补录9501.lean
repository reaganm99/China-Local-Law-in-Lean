import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第二十八条（节选）　项目法人、勘察、设计、施工、监理、咨询、试验检测等从业单位及人员应当按照合同对工程质量负责，承担相应的工程质量责任，接受监督检查，不得拒绝和阻挠。
对应履行行为与禁止行为
-/
def check_e82a8b2dd0b1_28 : Rule :=
  ⟨"项目法人、勘察、设计、施工、监理、咨询、试验检测等从业单位及人员", "按照合同对工程质量负责，承担相应的工程质量责任，接受监督检查", "拒绝和阻挠"⟩
theorem rule_e82a8b2dd0b1_28 (e : Evidence) :
    (review check_e82a8b2dd0b1_28 e = .bothMet ↔
      e.scope check_e82a8b2dd0b1_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e82a8b2dd0b1_28.required = .yes ∧ e.occurred check_e82a8b2dd0b1_28.forbidden = .no) ∧
    (review check_e82a8b2dd0b1_28 e = .bothFailed ↔
      e.scope check_e82a8b2dd0b1_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e82a8b2dd0b1_28.required = .no ∧ e.occurred check_e82a8b2dd0b1_28.forbidden = .yes) :=
  outcomes check_e82a8b2dd0b1_28 e
example : tests check_e82a8b2dd0b1_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第三十三条（节选）　被检查的组织和个人应当予以配合，如实反映情况，提供有关资料，不得拒绝、阻挠。
对应履行行为与禁止行为
-/
def check_6c815ebee569_33 : Rule :=
  ⟨"被检查的组织和个人", "予以配合，如实反映情况，提供有关资料", "拒绝、阻挠"⟩
theorem rule_6c815ebee569_33 (e : Evidence) :
    (review check_6c815ebee569_33 e = .bothMet ↔
      e.scope check_6c815ebee569_33.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6c815ebee569_33.required = .yes ∧ e.occurred check_6c815ebee569_33.forbidden = .no) ∧
    (review check_6c815ebee569_33 e = .bothFailed ↔
      e.scope check_6c815ebee569_33.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6c815ebee569_33.required = .no ∧ e.occurred check_6c815ebee569_33.forbidden = .yes) :=
  outcomes check_6c815ebee569_33 e
example : tests check_6c815ebee569_33 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第四十三条（节选）　城市公共汽车进出站台应当靠右边按序、单排停靠，不得在站外上、下乘客。
对应履行行为与禁止行为
-/
def check_cd73cbb174f5_43 : Rule :=
  ⟨"城市公共汽车进出站台", "靠右边按序、单排停靠", "在站外上、下乘客"⟩
theorem rule_cd73cbb174f5_43 (e : Evidence) :
    (review check_cd73cbb174f5_43 e = .bothMet ↔
      e.scope check_cd73cbb174f5_43.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cd73cbb174f5_43.required = .yes ∧ e.occurred check_cd73cbb174f5_43.forbidden = .no) ∧
    (review check_cd73cbb174f5_43 e = .bothFailed ↔
      e.scope check_cd73cbb174f5_43.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cd73cbb174f5_43.required = .no ∧ e.occurred check_cd73cbb174f5_43.forbidden = .yes) :=
  outcomes check_cd73cbb174f5_43 e
example : tests check_cd73cbb174f5_43 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
