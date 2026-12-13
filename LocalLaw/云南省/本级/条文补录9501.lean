import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第五十四条（节选）　农村村民建造住宅，应当严格按照批准面积和建房标准建设，不得未批先建、超面积使用宅基地。
对应履行行为与禁止行为
-/
def check_05f6355fd45e_54 : Rule :=
  ⟨"农村村民建造住宅，", "严格按照批准面积和建房标准建设", "未批先建、超面积使用宅基地"⟩
theorem rule_05f6355fd45e_54 (e : Evidence) :
    (review check_05f6355fd45e_54 e = .bothMet ↔
      e.scope check_05f6355fd45e_54.context = .yes ∧ e.linked = .yes ∧
      e.performed check_05f6355fd45e_54.required = .yes ∧ e.occurred check_05f6355fd45e_54.forbidden = .no) ∧
    (review check_05f6355fd45e_54 e = .bothFailed ↔
      e.scope check_05f6355fd45e_54.context = .yes ∧ e.linked = .yes ∧
      e.performed check_05f6355fd45e_54.required = .no ∧ e.occurred check_05f6355fd45e_54.forbidden = .yes) :=
  outcomes check_05f6355fd45e_54 e
example : tests check_05f6355fd45e_54 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第二十六条（节选）　女职工在经期、孕期、产期、哺乳期间，用人单位应当按规定减轻劳动定额，降低劳动时间和强度，不得安排国家规定的第三级体力劳动强度的劳动或者禁忌性劳动。
对应履行行为与禁止行为
-/
def check_8db231baf677_26 : Rule :=
  ⟨"女职工在经期、孕期、产期、哺乳期间，用人单位", "按规定减轻劳动定额，降低劳动时间和强度", "安排国家规定的第三级体力劳动强度的劳动或者禁忌性劳动"⟩
theorem rule_8db231baf677_26 (e : Evidence) :
    (review check_8db231baf677_26 e = .bothMet ↔
      e.scope check_8db231baf677_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8db231baf677_26.required = .yes ∧ e.occurred check_8db231baf677_26.forbidden = .no) ∧
    (review check_8db231baf677_26 e = .bothFailed ↔
      e.scope check_8db231baf677_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8db231baf677_26.required = .no ∧ e.occurred check_8db231baf677_26.forbidden = .yes) :=
  outcomes check_8db231baf677_26 e
example : tests check_8db231baf677_26 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十七条（节选）　对手续齐全，符合规定的，住房城乡建设行政主管部门应当在7天以内核发《施工许可证》，不得无故拖延。
对应履行行为与禁止行为
-/
def check_5ef6de54a6c4_17 : Rule :=
  ⟨"对手续齐全，符合规定的，住房城乡建设行政主管部门", "在7天以内核发《施工许可证》", "无故拖延"⟩
theorem rule_5ef6de54a6c4_17 (e : Evidence) :
    (review check_5ef6de54a6c4_17 e = .bothMet ↔
      e.scope check_5ef6de54a6c4_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5ef6de54a6c4_17.required = .yes ∧ e.occurred check_5ef6de54a6c4_17.forbidden = .no) ∧
    (review check_5ef6de54a6c4_17 e = .bothFailed ↔
      e.scope check_5ef6de54a6c4_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5ef6de54a6c4_17.required = .no ∧ e.occurred check_5ef6de54a6c4_17.forbidden = .yes) :=
  outcomes check_5ef6de54a6c4_17 e
example : tests check_5ef6de54a6c4_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十八条（节选）　承包方承接建设工程任务，必须自行组织完成，不得以任何名义转包工程。
对应履行行为与禁止行为
-/
def check_5ef6de54a6c4_18 : Rule :=
  ⟨"承包方承接建设工程任务，", "自行组织完成", "以任何名义转包工程"⟩
theorem rule_5ef6de54a6c4_18 (e : Evidence) :
    (review check_5ef6de54a6c4_18 e = .bothMet ↔
      e.scope check_5ef6de54a6c4_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5ef6de54a6c4_18.required = .yes ∧ e.occurred check_5ef6de54a6c4_18.forbidden = .no) ∧
    (review check_5ef6de54a6c4_18 e = .bothFailed ↔
      e.scope check_5ef6de54a6c4_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5ef6de54a6c4_18.required = .no ∧ e.occurred check_5ef6de54a6c4_18.forbidden = .yes) :=
  outcomes check_5ef6de54a6c4_18 e
example : tests check_5ef6de54a6c4_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第八条（节选）　赡养人应当履行对老年人生活上照料的义务，不得违背老年人意愿将老年夫妻分开居住赡养。
对应履行行为与禁止行为
-/
def check_7f478852bd49_8 : Rule :=
  ⟨"赡养人", "履行对老年人生活上照料的义务", "违背老年人意愿将老年夫妻分开居住赡养"⟩
theorem rule_7f478852bd49_8 (e : Evidence) :
    (review check_7f478852bd49_8 e = .bothMet ↔
      e.scope check_7f478852bd49_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7f478852bd49_8.required = .yes ∧ e.occurred check_7f478852bd49_8.forbidden = .no) ∧
    (review check_7f478852bd49_8 e = .bothFailed ↔
      e.scope check_7f478852bd49_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7f478852bd49_8.required = .no ∧ e.occurred check_7f478852bd49_8.forbidden = .yes) :=
  outcomes check_7f478852bd49_8 e
example : tests check_7f478852bd49_8 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第十一条（节选）　单位职工和城乡居民使用企业生产或者转供的电、煤、煤气、天然气、石油液化气等能源，应当按照国家规定计量交费，不得无偿使用。
对应履行行为与禁止行为
-/
def check_cd5dce7ffe4d_11 : Rule :=
  ⟨"单位职工和城乡居民使用企业生产或者转供的电、煤、煤气、天然气、石油液化气等能源，", "按照国家规定计量交费", "无偿使用"⟩
theorem rule_cd5dce7ffe4d_11 (e : Evidence) :
    (review check_cd5dce7ffe4d_11 e = .bothMet ↔
      e.scope check_cd5dce7ffe4d_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cd5dce7ffe4d_11.required = .yes ∧ e.occurred check_cd5dce7ffe4d_11.forbidden = .no) ∧
    (review check_cd5dce7ffe4d_11 e = .bothFailed ↔
      e.scope check_cd5dce7ffe4d_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cd5dce7ffe4d_11.required = .no ∧ e.occurred check_cd5dce7ffe4d_11.forbidden = .yes) :=
  outcomes check_cd5dce7ffe4d_11 e
example : tests check_cd5dce7ffe4d_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第十二条（节选）　单位和住宅小区物业管理服务机构应当在楼房地面首层或者院落的主要出入口设置接收邮件的设施或者场所，为邮政企业投递邮件提供便利，并不得收取任何费用。
对应履行行为与禁止行为
-/
def check_5332dcce0624_12 : Rule :=
  ⟨"单位和住宅小区物业管理服务机构", "在楼房地面首层或者院落的主要出入口设置接收邮件的设施或者场所，为邮政企业投递邮件提供便利", "收取任何费用"⟩
theorem rule_5332dcce0624_12 (e : Evidence) :
    (review check_5332dcce0624_12 e = .bothMet ↔
      e.scope check_5332dcce0624_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5332dcce0624_12.required = .yes ∧ e.occurred check_5332dcce0624_12.forbidden = .no) ∧
    (review check_5332dcce0624_12 e = .bothFailed ↔
      e.scope check_5332dcce0624_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5332dcce0624_12.required = .no ∧ e.occurred check_5332dcce0624_12.forbidden = .yes) :=
  outcomes check_5332dcce0624_12 e
example : tests check_5332dcce0624_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
