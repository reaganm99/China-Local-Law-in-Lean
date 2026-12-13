import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第三条（节选）　农民专业合作社从事生产经营活动，应当遵守法律，遵守社会公德、商业道德，诚实守信，不得从事与章程规定无关的活动。
对应履行行为与禁止行为
-/
def check_9c84d3cee64d_3 : Rule :=
  ⟨"农民专业合作社从事生产经营活动，", "遵守法律，遵守社会公德、商业道德，诚实守信", "从事与章程规定无关的活动"⟩
theorem rule_9c84d3cee64d_3 (e : Evidence) :
    (review check_9c84d3cee64d_3 e = .bothMet ↔
      e.scope check_9c84d3cee64d_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9c84d3cee64d_3.required = .yes ∧ e.occurred check_9c84d3cee64d_3.forbidden = .no) ∧
    (review check_9c84d3cee64d_3 e = .bothFailed ↔
      e.scope check_9c84d3cee64d_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9c84d3cee64d_3.required = .no ∧ e.occurred check_9c84d3cee64d_3.forbidden = .yes) :=
  outcomes check_9c84d3cee64d_3 e
example : tests check_9c84d3cee64d_3 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十六条（节选）　国家财政直接补助或者他人捐赠形成的财产应当平均量化到每个成员，作为盈余分配的依据，不得转让。
对应履行行为与禁止行为
-/
def check_9c84d3cee64d_16 : Rule :=
  ⟨"国家财政直接补助或者他人捐赠形成的财产", "平均量化到每个成员，作为盈余分配的依据", "转让"⟩
theorem rule_9c84d3cee64d_16 (e : Evidence) :
    (review check_9c84d3cee64d_16 e = .bothMet ↔
      e.scope check_9c84d3cee64d_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9c84d3cee64d_16.required = .yes ∧ e.occurred check_9c84d3cee64d_16.forbidden = .no) ∧
    (review check_9c84d3cee64d_16 e = .bothFailed ↔
      e.scope check_9c84d3cee64d_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9c84d3cee64d_16.required = .no ∧ e.occurred check_9c84d3cee64d_16.forbidden = .yes) :=
  outcomes check_9c84d3cee64d_16 e
example : tests check_9c84d3cee64d_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十七条（节选）　地方各级人民政府应当依法接受、支持和配合自然资源督察，如实反映情况，提供有关资料，协助现场勘测、拍照、摄像等，不得拒绝、阻碍自然资源主管部门依法履行职责。
对应履行行为与禁止行为
-/
def check_151546df6503_67 : Rule :=
  ⟨"地方各级人民政府", "依法接受、支持和配合自然资源督察，如实反映情况，提供有关资料，协助现场勘测、拍照、摄像等", "拒绝、阻碍自然资源主管部门依法履行职责"⟩
theorem rule_151546df6503_67 (e : Evidence) :
    (review check_151546df6503_67 e = .bothMet ↔
      e.scope check_151546df6503_67.context = .yes ∧ e.linked = .yes ∧
      e.performed check_151546df6503_67.required = .yes ∧ e.occurred check_151546df6503_67.forbidden = .no) ∧
    (review check_151546df6503_67 e = .bothFailed ↔
      e.scope check_151546df6503_67.context = .yes ∧ e.linked = .yes ∧
      e.performed check_151546df6503_67.required = .no ∧ e.occurred check_151546df6503_67.forbidden = .yes) :=
  outcomes check_151546df6503_67 e
example : tests check_151546df6503_67 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第四十六条（节选）　各级政务服务事项办理部门应当通过全国一体化在线政务服务平台查询、校验市场主体信息，对平台已经采集的信息，不得要求申请人重复提交。
对应履行行为与禁止行为
-/
def check_09cb5b8524e2_46 : Rule :=
  ⟨"各级政务服务事项办理部门", "通过全国一体化在线政务服务平台查询、校验市场主体信息，对平台已经采集的信息", "要求申请人重复提交"⟩
theorem rule_09cb5b8524e2_46 (e : Evidence) :
    (review check_09cb5b8524e2_46 e = .bothMet ↔
      e.scope check_09cb5b8524e2_46.context = .yes ∧ e.linked = .yes ∧
      e.performed check_09cb5b8524e2_46.required = .yes ∧ e.occurred check_09cb5b8524e2_46.forbidden = .no) ∧
    (review check_09cb5b8524e2_46 e = .bothFailed ↔
      e.scope check_09cb5b8524e2_46.context = .yes ∧ e.linked = .yes ∧
      e.performed check_09cb5b8524e2_46.required = .no ∧ e.occurred check_09cb5b8524e2_46.forbidden = .yes) :=
  outcomes check_09cb5b8524e2_46 e
example : tests check_09cb5b8524e2_46 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第二十八条（节选）　国土资源行政主管部门及其土地监察人员依法行使土地监察职权，有关单位和个人应当支持与配合，并提供工作方便，不得拒绝与阻碍土地监察人员依法执行职务。
对应履行行为与禁止行为
-/
def check_adafe324f6f5_28 : Rule :=
  ⟨"国土资源行政主管部门及其土地监察人员依法行使土地监察职权，有关单位和个人", "支持与配合，并提供工作方便", "拒绝与阻碍土地监察人员依法执行职务"⟩
theorem rule_adafe324f6f5_28 (e : Evidence) :
    (review check_adafe324f6f5_28 e = .bothMet ↔
      e.scope check_adafe324f6f5_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_adafe324f6f5_28.required = .yes ∧ e.occurred check_adafe324f6f5_28.forbidden = .no) ∧
    (review check_adafe324f6f5_28 e = .bothFailed ↔
      e.scope check_adafe324f6f5_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_adafe324f6f5_28.required = .no ∧ e.occurred check_adafe324f6f5_28.forbidden = .yes) :=
  outcomes check_adafe324f6f5_28 e
example : tests check_adafe324f6f5_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第三十五条（节选）　广播、电视、报刊、网络等媒体发布金融类广告，应当依法查验广告主或者广告经营者的相关证明文件，核实广告内容，不得发布涉嫌非法集资、金融诈骗、金融虚假广告的信息。
对应履行行为与禁止行为
-/
def check_11fdf6b33132_35 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体发布金融类广告，", "依法查验广告主或者广告经营者的相关证明文件，核实广告内容", "发布涉嫌非法集资、金融诈骗、金融虚假广告的信息"⟩
theorem rule_11fdf6b33132_35 (e : Evidence) :
    (review check_11fdf6b33132_35 e = .bothMet ↔
      e.scope check_11fdf6b33132_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_11fdf6b33132_35.required = .yes ∧ e.occurred check_11fdf6b33132_35.forbidden = .no) ∧
    (review check_11fdf6b33132_35 e = .bothFailed ↔
      e.scope check_11fdf6b33132_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_11fdf6b33132_35.required = .no ∧ e.occurred check_11fdf6b33132_35.forbidden = .yes) :=
  outcomes check_11fdf6b33132_35 e
example : tests check_11fdf6b33132_35 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第五十六条（节选）　机动车维修、五金加工、广告制作、服装干洗等经营活动，应当按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境，不得在露天进行喷涂作业。
对应履行行为与禁止行为
-/
def check_f8489137bad8_56 : Rule :=
  ⟨"机动车维修、五金加工、广告制作、服装干洗等经营活动，", "按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境", "在露天进行喷涂作业"⟩
theorem rule_f8489137bad8_56 (e : Evidence) :
    (review check_f8489137bad8_56 e = .bothMet ↔
      e.scope check_f8489137bad8_56.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f8489137bad8_56.required = .yes ∧ e.occurred check_f8489137bad8_56.forbidden = .no) ∧
    (review check_f8489137bad8_56 e = .bothFailed ↔
      e.scope check_f8489137bad8_56.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f8489137bad8_56.required = .no ∧ e.occurred check_f8489137bad8_56.forbidden = .yes) :=
  outcomes check_f8489137bad8_56 e
example : tests check_f8489137bad8_56 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第十五条（节选）　在本省行政区域内进行的建设工程，除依法不宜进行招标的外，应当采取招标方式发包，不得指定单位承包。
对应履行行为与禁止行为
-/
def check_c7d575a98049_15 : Rule :=
  ⟨"在本省行政区域内进行的建设工程，除依法不宜进行招标的外，", "采取招标方式发包", "指定单位承包"⟩
theorem rule_c7d575a98049_15 (e : Evidence) :
    (review check_c7d575a98049_15 e = .bothMet ↔
      e.scope check_c7d575a98049_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c7d575a98049_15.required = .yes ∧ e.occurred check_c7d575a98049_15.forbidden = .no) ∧
    (review check_c7d575a98049_15 e = .bothFailed ↔
      e.scope check_c7d575a98049_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c7d575a98049_15.required = .no ∧ e.occurred check_c7d575a98049_15.forbidden = .yes) :=
  outcomes check_c7d575a98049_15 e
example : tests check_c7d575a98049_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第十六条（节选）　参加生态环境影响评价论证、审查的专家应当认真负责，如实作出论证和审查意见，不得弄虚作假。
对应履行行为与禁止行为
-/
def check_138321ee86d2_16 : Rule :=
  ⟨"参加生态环境影响评价论证、审查的专家", "认真负责，如实作出论证和审查意见", "弄虚作假"⟩
theorem rule_138321ee86d2_16 (e : Evidence) :
    (review check_138321ee86d2_16 e = .bothMet ↔
      e.scope check_138321ee86d2_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_138321ee86d2_16.required = .yes ∧ e.occurred check_138321ee86d2_16.forbidden = .no) ∧
    (review check_138321ee86d2_16 e = .bothFailed ↔
      e.scope check_138321ee86d2_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_138321ee86d2_16.required = .no ∧ e.occurred check_138321ee86d2_16.forbidden = .yes) :=
  outcomes check_138321ee86d2_16 e
example : tests check_138321ee86d2_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
