import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第三十六条（节选）　机动车和非机动车应当在统一设置的道路停车泊位停放，不得随意占道停放。
对应履行行为与禁止行为
-/
def check_26dac7a75827_36 : Rule :=
  ⟨"机动车和非机动车", "在统一设置的道路停车泊位停放", "随意占道停放"⟩
theorem rule_26dac7a75827_36 (e : Evidence) :
    (review check_26dac7a75827_36 e = .bothMet ↔
      e.scope check_26dac7a75827_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_26dac7a75827_36.required = .yes ∧ e.occurred check_26dac7a75827_36.forbidden = .no) ∧
    (review check_26dac7a75827_36 e = .bothFailed ↔
      e.scope check_26dac7a75827_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_26dac7a75827_36.required = .no ∧ e.occurred check_26dac7a75827_36.forbidden = .yes) :=
  outcomes check_26dac7a75827_36 e
example : tests check_26dac7a75827_36 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十九条（节选）　经营者应当按照线路经营合同约定的线路、站点、班次及其间隔时间、车辆数、车型、车辆载客限额、票价组织运营，不得擅自变更线路运营或者停运。
对应履行行为与禁止行为
-/
def check_0c395085d9ab_19 : Rule :=
  ⟨"经营者", "按照线路经营合同约定的线路、站点、班次及其间隔时间、车辆数、车型、车辆载客限额、票价组织运营", "擅自变更线路运营或者停运"⟩
theorem rule_0c395085d9ab_19 (e : Evidence) :
    (review check_0c395085d9ab_19 e = .bothMet ↔
      e.scope check_0c395085d9ab_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0c395085d9ab_19.required = .yes ∧ e.occurred check_0c395085d9ab_19.forbidden = .no) ∧
    (review check_0c395085d9ab_19 e = .bothFailed ↔
      e.scope check_0c395085d9ab_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0c395085d9ab_19.required = .no ∧ e.occurred check_0c395085d9ab_19.forbidden = .yes) :=
  outcomes check_0c395085d9ab_19 e
example : tests check_0c395085d9ab_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十七条（节选）　历史文化街区、名镇、名村应当按照保护规划，在核心保护范围内统筹其使用、交通、景观、环境等功能，除必要的基础设施和公共服务设施之外，不得进行新建、扩建活动。
对应履行行为与禁止行为
-/
def check_584f3ba643b1_17 : Rule :=
  ⟨"历史文化街区、名镇、名村", "按照保护规划，在核心保护范围内统筹其使用、交通、景观、环境等功能，除必要的基础设施和公共服务设施之外", "进行新建、扩建活动"⟩
theorem rule_584f3ba643b1_17 (e : Evidence) :
    (review check_584f3ba643b1_17 e = .bothMet ↔
      e.scope check_584f3ba643b1_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_584f3ba643b1_17.required = .yes ∧ e.occurred check_584f3ba643b1_17.forbidden = .no) ∧
    (review check_584f3ba643b1_17 e = .bothFailed ↔
      e.scope check_584f3ba643b1_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_584f3ba643b1_17.required = .no ∧ e.occurred check_584f3ba643b1_17.forbidden = .yes) :=
  outcomes check_584f3ba643b1_17 e
example : tests check_584f3ba643b1_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第二十七条（节选）　有关部门和单位以及公民、法人和其他组织依照本条例规定采集获取、开发利用地理信息资源，应当维护国家安全和社会公共安全，遵守保护国家秘密、商业秘密和个人隐私的相关规定，不得损害地理信息知识产权人的合法权益。
对应履行行为与禁止行为
-/
def check_e85c6ecd56fb_27 : Rule :=
  ⟨"有关部门和单位以及公民、法人和其他组织依照本条例规定采集获取、开发利用地理信息资源，", "维护国家安全和社会公共安全，遵守保护国家秘密、商业秘密和个人隐私的相关规定", "损害地理信息知识产权人的合法权益"⟩
theorem rule_e85c6ecd56fb_27 (e : Evidence) :
    (review check_e85c6ecd56fb_27 e = .bothMet ↔
      e.scope check_e85c6ecd56fb_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e85c6ecd56fb_27.required = .yes ∧ e.occurred check_e85c6ecd56fb_27.forbidden = .no) ∧
    (review check_e85c6ecd56fb_27 e = .bothFailed ↔
      e.scope check_e85c6ecd56fb_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e85c6ecd56fb_27.required = .no ∧ e.occurred check_e85c6ecd56fb_27.forbidden = .yes) :=
  outcomes check_e85c6ecd56fb_27 e
example : tests check_e85c6ecd56fb_27 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第十三条（节选）　宗教活动场所应当对燃香、燃烛等行为进行管理和规范，不得在殿堂内设置开放式燃香、燃烛点。
对应履行行为与禁止行为
-/
def check_674c77bc9eb8_13 : Rule :=
  ⟨"宗教活动场所", "对燃香、燃烛等行为进行管理和规范", "在殿堂内设置开放式燃香、燃烛点"⟩
theorem rule_674c77bc9eb8_13 (e : Evidence) :
    (review check_674c77bc9eb8_13 e = .bothMet ↔
      e.scope check_674c77bc9eb8_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_674c77bc9eb8_13.required = .yes ∧ e.occurred check_674c77bc9eb8_13.forbidden = .no) ∧
    (review check_674c77bc9eb8_13 e = .bothFailed ↔
      e.scope check_674c77bc9eb8_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_674c77bc9eb8_13.required = .no ∧ e.occurred check_674c77bc9eb8_13.forbidden = .yes) :=
  outcomes check_674c77bc9eb8_13 e
example : tests check_674c77bc9eb8_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第七十一条（节选）　市容环境卫生行政主管部门、综合行政执法部门和其他有关行政主管部门及其工作人员应当依法履行职责，遵守法定程序，不得损害公民、法人或者其他组织的合法权益。
对应履行行为与禁止行为
-/
def check_df9634484fae_71 : Rule :=
  ⟨"市容环境卫生行政主管部门、综合行政执法部门和其他有关行政主管部门及其工作人员", "依法履行职责，遵守法定程序", "损害公民、法人或者其他组织的合法权益"⟩
theorem rule_df9634484fae_71 (e : Evidence) :
    (review check_df9634484fae_71 e = .bothMet ↔
      e.scope check_df9634484fae_71.context = .yes ∧ e.linked = .yes ∧
      e.performed check_df9634484fae_71.required = .yes ∧ e.occurred check_df9634484fae_71.forbidden = .no) ∧
    (review check_df9634484fae_71 e = .bothFailed ↔
      e.scope check_df9634484fae_71.context = .yes ∧ e.linked = .yes ∧
      e.performed check_df9634484fae_71.required = .no ∧ e.occurred check_df9634484fae_71.forbidden = .yes) :=
  outcomes check_df9634484fae_71 e
example : tests check_df9634484fae_71 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第五十二条（节选）　市政设施主管部门和其他主管部门及其工作人员应当依法履行职责，遵守法定程序，不得损害公民、法人或者其他组织的合法权益。
对应履行行为与禁止行为
-/
def check_d9814042bbfa_52 : Rule :=
  ⟨"市政设施主管部门和其他主管部门及其工作人员", "依法履行职责，遵守法定程序", "损害公民、法人或者其他组织的合法权益"⟩
theorem rule_d9814042bbfa_52 (e : Evidence) :
    (review check_d9814042bbfa_52 e = .bothMet ↔
      e.scope check_d9814042bbfa_52.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d9814042bbfa_52.required = .yes ∧ e.occurred check_d9814042bbfa_52.forbidden = .no) ∧
    (review check_d9814042bbfa_52 e = .bothFailed ↔
      e.scope check_d9814042bbfa_52.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d9814042bbfa_52.required = .no ∧ e.occurred check_d9814042bbfa_52.forbidden = .yes) :=
  outcomes check_d9814042bbfa_52 e
example : tests check_d9814042bbfa_52 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
