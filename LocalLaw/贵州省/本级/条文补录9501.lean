import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第二十一条（节选）　建设单位、物业服务企业或者其他管理人应当为信息基础设施运营者使用区域内地下通信管道、配线管网、通信机房等设施提供平等的接入和使用条件，不得限制用户自由选择信息服务业务和信息基础设施运营者的权利。
对应履行行为与禁止行为
-/
def check_ab2b47c563df_21 : Rule :=
  ⟨"建设单位、物业服务企业或者其他管理人", "为信息基础设施运营者使用区域内地下通信管道、配线管网、通信机房等设施提供平等的接入和使用条件", "限制用户自由选择信息服务业务和信息基础设施运营者的权利"⟩
theorem rule_ab2b47c563df_21 (e : Evidence) :
    (review check_ab2b47c563df_21 e = .bothMet ↔
      e.scope check_ab2b47c563df_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ab2b47c563df_21.required = .yes ∧ e.occurred check_ab2b47c563df_21.forbidden = .no) ∧
    (review check_ab2b47c563df_21 e = .bothFailed ↔
      e.scope check_ab2b47c563df_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ab2b47c563df_21.required = .no ∧ e.occurred check_ab2b47c563df_21.forbidden = .yes) :=
  outcomes check_ab2b47c563df_21 e
example : tests check_ab2b47c563df_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十一条（节选）　捐赠建设工程项目结余款项应当按照捐赠人意愿处理，超出原捐赠数额的工程支出部分，不得要求捐赠人追加。
对应履行行为与禁止行为
-/
def check_003ff34e21d9_11 : Rule :=
  ⟨"捐赠建设工程项目结余款项", "按照捐赠人意愿处理，超出原捐赠数额的工程支出部分", "要求捐赠人追加"⟩
theorem rule_003ff34e21d9_11 (e : Evidence) :
    (review check_003ff34e21d9_11 e = .bothMet ↔
      e.scope check_003ff34e21d9_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_003ff34e21d9_11.required = .yes ∧ e.occurred check_003ff34e21d9_11.forbidden = .no) ∧
    (review check_003ff34e21d9_11 e = .bothFailed ↔
      e.scope check_003ff34e21d9_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_003ff34e21d9_11.required = .no ∧ e.occurred check_003ff34e21d9_11.forbidden = .yes) :=
  outcomes check_003ff34e21d9_11 e
example : tests check_003ff34e21d9_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十四条（节选）　建筑及安装工程费中的社会保障费、安全作业环境及安全施工措施费按照国家和本省规定计算，应当在工程概算、预算、招标标底、报价中单独列项，或者在工程总价中列项，不得作为竞争性费用。
对应履行行为与禁止行为
-/
def check_314e16b7b217_54 : Rule :=
  ⟨"建筑及安装工程费中的社会保障费、安全作业环境及安全施工措施费按照国家和本省规定计算，", "在工程概算、预算、招标标底、报价中单独列项，或者在工程总价中列项", "作为竞争性费用"⟩
theorem rule_314e16b7b217_54 (e : Evidence) :
    (review check_314e16b7b217_54 e = .bothMet ↔
      e.scope check_314e16b7b217_54.context = .yes ∧ e.linked = .yes ∧
      e.performed check_314e16b7b217_54.required = .yes ∧ e.occurred check_314e16b7b217_54.forbidden = .no) ∧
    (review check_314e16b7b217_54 e = .bothFailed ↔
      e.scope check_314e16b7b217_54.context = .yes ∧ e.linked = .yes ∧
      e.performed check_314e16b7b217_54.required = .no ∧ e.occurred check_314e16b7b217_54.forbidden = .yes) :=
  outcomes check_314e16b7b217_54 e
example : tests check_314e16b7b217_54 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
