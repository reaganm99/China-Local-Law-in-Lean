import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第七十二条（节选）　县级以上地方人民政府有关部门对中小企业实施监督检查应当依法进行，并控制在必要、合理的限度内，不得妨碍中小企业正常的生产经营活动。
对应履行行为与禁止行为
-/
def check_9d2013bf8d66_72 : Rule :=
  ⟨"县级以上地方人民政府有关部门对中小企业实施监督检查", "依法进行，并控制在必要、合理的限度内", "妨碍中小企业正常的生产经营活动"⟩
theorem rule_9d2013bf8d66_72 (e : Evidence) :
    (review check_9d2013bf8d66_72 e = .bothMet ↔
      e.scope check_9d2013bf8d66_72.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9d2013bf8d66_72.required = .yes ∧ e.occurred check_9d2013bf8d66_72.forbidden = .no) ∧
    (review check_9d2013bf8d66_72 e = .bothFailed ↔
      e.scope check_9d2013bf8d66_72.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9d2013bf8d66_72.required = .no ∧ e.occurred check_9d2013bf8d66_72.forbidden = .yes) :=
  outcomes check_9d2013bf8d66_72 e
example : tests check_9d2013bf8d66_72 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第六条（节选）　地方各级人民政府及其工作人员在推行计划生育工作中应当依法行政，文明执法，不得侵犯公民的合法权益。
对应履行行为与禁止行为
-/
def check_eb2e8e50a99c_6 : Rule :=
  ⟨"地方各级人民政府及其工作人员在推行计划生育工作中", "依法行政，文明执法", "侵犯公民的合法权益"⟩
theorem rule_eb2e8e50a99c_6 (e : Evidence) :
    (review check_eb2e8e50a99c_6 e = .bothMet ↔
      e.scope check_eb2e8e50a99c_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_eb2e8e50a99c_6.required = .yes ∧ e.occurred check_eb2e8e50a99c_6.forbidden = .no) ∧
    (review check_eb2e8e50a99c_6 e = .bothFailed ↔
      e.scope check_eb2e8e50a99c_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_eb2e8e50a99c_6.required = .no ∧ e.occurred check_eb2e8e50a99c_6.forbidden = .yes) :=
  outcomes check_eb2e8e50a99c_6 e
example : tests check_eb2e8e50a99c_6 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第十三条（节选）　动用地下水储备，应当优先保障城乡居民生活用水，合理安排生产用水，严格履行国家规定的报批程序并按照动用地下水储备预案实施，不得随意更改用水目的、扩大供水范围。
对应履行行为与禁止行为
-/
def check_3aa230e66e8c_13 : Rule :=
  ⟨"动用地下水储备，", "优先保障城乡居民生活用水，合理安排生产用水，严格履行国家规定的报批程序并按照动用地下水储备预案实施", "随意更改用水目的、扩大供水范围"⟩
theorem rule_3aa230e66e8c_13 (e : Evidence) :
    (review check_3aa230e66e8c_13 e = .bothMet ↔
      e.scope check_3aa230e66e8c_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3aa230e66e8c_13.required = .yes ∧ e.occurred check_3aa230e66e8c_13.forbidden = .no) ∧
    (review check_3aa230e66e8c_13 e = .bothFailed ↔
      e.scope check_3aa230e66e8c_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3aa230e66e8c_13.required = .no ∧ e.occurred check_3aa230e66e8c_13.forbidden = .yes) :=
  outcomes check_3aa230e66e8c_13 e
example : tests check_3aa230e66e8c_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第五条（节选）　广告内容应当真实、合法，以健康的表现形式表达，符合社会主义核心价值观的要求，弘扬中华民族优秀传统文化，不得违背公序良俗。
对应履行行为与禁止行为
-/
def check_48cf6f57df5d_5 : Rule :=
  ⟨"广告内容", "真实、合法，以健康的表现形式表达，符合社会主义核心价值观的要求，弘扬中华民族优秀传统文化", "违背公序良俗"⟩
theorem rule_48cf6f57df5d_5 (e : Evidence) :
    (review check_48cf6f57df5d_5 e = .bothMet ↔
      e.scope check_48cf6f57df5d_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_48cf6f57df5d_5.required = .yes ∧ e.occurred check_48cf6f57df5d_5.forbidden = .no) ∧
    (review check_48cf6f57df5d_5 e = .bothFailed ↔
      e.scope check_48cf6f57df5d_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_48cf6f57df5d_5.required = .no ∧ e.occurred check_48cf6f57df5d_5.forbidden = .yes) :=
  outcomes check_48cf6f57df5d_5 e
example : tests check_48cf6f57df5d_5 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第十八条（节选）　金融机构在授信、信贷管理、风控管理、服务收费等方面应当平等对待民营经济组织，不得因所有制形式不同设置或者变相设置不平等标准或者条件。
对应履行行为与禁止行为
-/
def check_4db926376db4_18 : Rule :=
  ⟨"金融机构在授信、信贷管理、风控管理、服务收费等方面", "平等对待民营经济组织", "因所有制形式不同设置或者变相设置不平等标准或者条件"⟩
theorem rule_4db926376db4_18 (e : Evidence) :
    (review check_4db926376db4_18 e = .bothMet ↔
      e.scope check_4db926376db4_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4db926376db4_18.required = .yes ∧ e.occurred check_4db926376db4_18.forbidden = .no) ∧
    (review check_4db926376db4_18 e = .bothFailed ↔
      e.scope check_4db926376db4_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4db926376db4_18.required = .no ∧ e.occurred check_4db926376db4_18.forbidden = .yes) :=
  outcomes check_4db926376db4_18 e
example : tests check_4db926376db4_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第四十五条（节选）　专利代理师应当根据专利代理机构的指派承办专利代理业务，不得自行接受委托。
对应履行行为与禁止行为
-/
def check_62f02681b3e1_45 : Rule :=
  ⟨"专利代理师", "根据专利代理机构的指派承办专利代理业务", "自行接受委托"⟩
theorem rule_62f02681b3e1_45 (e : Evidence) :
    (review check_62f02681b3e1_45 e = .bothMet ↔
      e.scope check_62f02681b3e1_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_62f02681b3e1_45.required = .yes ∧ e.occurred check_62f02681b3e1_45.forbidden = .no) ∧
    (review check_62f02681b3e1_45 e = .bothFailed ↔
      e.scope check_62f02681b3e1_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_62f02681b3e1_45.required = .no ∧ e.occurred check_62f02681b3e1_45.forbidden = .yes) :=
  outcomes check_62f02681b3e1_45 e
example : tests check_62f02681b3e1_45 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第十六条（节选）　供水、供电、供气、供热等经营者，应当按照最终用户使用的计量器具显示的量值，作为结算的依据，不得转嫁户外管线或者其他设施的能源损耗和损失。
对应履行行为与禁止行为
-/
def check_cd12087beec2_16 : Rule :=
  ⟨"供水、供电、供气、供热等经营者，", "按照最终用户使用的计量器具显示的量值，作为结算的依据", "转嫁户外管线或者其他设施的能源损耗和损失"⟩
theorem rule_cd12087beec2_16 (e : Evidence) :
    (review check_cd12087beec2_16 e = .bothMet ↔
      e.scope check_cd12087beec2_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cd12087beec2_16.required = .yes ∧ e.occurred check_cd12087beec2_16.forbidden = .no) ∧
    (review check_cd12087beec2_16 e = .bothFailed ↔
      e.scope check_cd12087beec2_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cd12087beec2_16.required = .no ∧ e.occurred check_cd12087beec2_16.forbidden = .yes) :=
  outcomes check_cd12087beec2_16 e
example : tests check_cd12087beec2_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二十条（节选）　在珍贵景物周围和重要景点上，除必须的保护设施外，不得增建其他工程设施。
对应履行行为与禁止行为
-/
def check_2f536304f663_20 : Rule :=
  ⟨"在珍贵景物周围和重要景点上，除", "的保护设施外", "增建其他工程设施"⟩
theorem rule_2f536304f663_20 (e : Evidence) :
    (review check_2f536304f663_20 e = .bothMet ↔
      e.scope check_2f536304f663_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2f536304f663_20.required = .yes ∧ e.occurred check_2f536304f663_20.forbidden = .no) ∧
    (review check_2f536304f663_20 e = .bothFailed ↔
      e.scope check_2f536304f663_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2f536304f663_20.required = .no ∧ e.occurred check_2f536304f663_20.forbidden = .yes) :=
  outcomes check_2f536304f663_20 e
example : tests check_2f536304f663_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第三十九条（节选）　特殊食品的标签、说明书应当符合国家有关规定，不得含有虚假或者引人误解的内容。
对应履行行为与禁止行为
-/
def check_62d68ff1a1b0_39 : Rule :=
  ⟨"特殊食品的标签、说明书", "符合国家有关规定", "含有虚假或者引人误解的内容"⟩
theorem rule_62d68ff1a1b0_39 (e : Evidence) :
    (review check_62d68ff1a1b0_39 e = .bothMet ↔
      e.scope check_62d68ff1a1b0_39.context = .yes ∧ e.linked = .yes ∧
      e.performed check_62d68ff1a1b0_39.required = .yes ∧ e.occurred check_62d68ff1a1b0_39.forbidden = .no) ∧
    (review check_62d68ff1a1b0_39 e = .bothFailed ↔
      e.scope check_62d68ff1a1b0_39.context = .yes ∧ e.linked = .yes ∧
      e.performed check_62d68ff1a1b0_39.required = .no ∧ e.occurred check_62d68ff1a1b0_39.forbidden = .yes) :=
  outcomes check_62d68ff1a1b0_39 e
example : tests check_62d68ff1a1b0_39 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
