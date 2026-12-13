import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十一条（节选）　技术交易活动应当有利于加速科技成果的转化、应用和推广，遵守法律、法规和有关规定，不得损害国家利益和社会公共利益。
对应履行行为与禁止行为
-/
def check_6fa23c517bf7_41 : Rule :=
  ⟨"技术交易活动", "有利于加速科技成果的转化、应用和推广，遵守法律、法规和有关规定", "损害国家利益和社会公共利益"⟩
theorem rule_6fa23c517bf7_41 (e : Evidence) :
    (review check_6fa23c517bf7_41 e = .bothMet ↔
      e.scope check_6fa23c517bf7_41.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6fa23c517bf7_41.required = .yes ∧ e.occurred check_6fa23c517bf7_41.forbidden = .no) ∧
    (review check_6fa23c517bf7_41 e = .bothFailed ↔
      e.scope check_6fa23c517bf7_41.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6fa23c517bf7_41.required = .no ∧ e.occurred check_6fa23c517bf7_41.forbidden = .yes) :=
  outcomes check_6fa23c517bf7_41 e
example : tests check_6fa23c517bf7_41 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六十六条（节选）　有关单位和个人应当对规划资源部门就土地违法行为进行的监督检查予以支持与配合，提供工作方便，不得拒绝与阻碍土地管理监督检查人员依法执行职务。
对应履行行为与禁止行为
-/
def check_a4b35057b5bb_66 : Rule :=
  ⟨"有关单位和个人", "对规划资源部门就土地违法行为进行的监督检查予以支持与配合，提供工作方便", "拒绝与阻碍土地管理监督检查人员依法执行职务"⟩
theorem rule_a4b35057b5bb_66 (e : Evidence) :
    (review check_a4b35057b5bb_66 e = .bothMet ↔
      e.scope check_a4b35057b5bb_66.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a4b35057b5bb_66.required = .yes ∧ e.occurred check_a4b35057b5bb_66.forbidden = .no) ∧
    (review check_a4b35057b5bb_66 e = .bothFailed ↔
      e.scope check_a4b35057b5bb_66.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a4b35057b5bb_66.required = .no ∧ e.occurred check_a4b35057b5bb_66.forbidden = .yes) :=
  outcomes check_a4b35057b5bb_66 e
example : tests check_a4b35057b5bb_66 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第六条（节选）　地方金融组织开展业务活动，应当遵守法律法规，审慎经营，诚实守信，风险自担，不得损害国家利益、社会公共利益和他人合法权益。
对应履行行为与禁止行为
-/
def check_c6df7d35eabf_6 : Rule :=
  ⟨"地方金融组织开展业务活动，", "遵守法律法规，审慎经营，诚实守信，风险自担", "损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_c6df7d35eabf_6 (e : Evidence) :
    (review check_c6df7d35eabf_6 e = .bothMet ↔
      e.scope check_c6df7d35eabf_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c6df7d35eabf_6.required = .yes ∧ e.occurred check_c6df7d35eabf_6.forbidden = .no) ∧
    (review check_c6df7d35eabf_6 e = .bothFailed ↔
      e.scope check_c6df7d35eabf_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c6df7d35eabf_6.required = .no ∧ e.occurred check_c6df7d35eabf_6.forbidden = .yes) :=
  outcomes check_c6df7d35eabf_6 e
example : tests check_c6df7d35eabf_6 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第二十四条（节选）　哺乳期女职工所在的单位，应当按照国家有关规定为女职工哺乳创造必要条件，不得安排女职工从事乳母禁忌的有害作业。
对应履行行为与禁止行为
-/
def check_2f6c88a4c174_24 : Rule :=
  ⟨"哺乳期女职工所在的单位，", "按照国家有关规定为女职工哺乳创造必要条件", "安排女职工从事乳母禁忌的有害作业"⟩
theorem rule_2f6c88a4c174_24 (e : Evidence) :
    (review check_2f6c88a4c174_24 e = .bothMet ↔
      e.scope check_2f6c88a4c174_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2f6c88a4c174_24.required = .yes ∧ e.occurred check_2f6c88a4c174_24.forbidden = .no) ∧
    (review check_2f6c88a4c174_24 e = .bothFailed ↔
      e.scope check_2f6c88a4c174_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2f6c88a4c174_24.required = .no ∧ e.occurred check_2f6c88a4c174_24.forbidden = .yes) :=
  outcomes check_2f6c88a4c174_24 e
example : tests check_2f6c88a4c174_24 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第四十五条（节选）　工业企业排放工业废水，应当接入城镇污水管网进行污水集中处理，不得非法倾倒、偷排工业废水。
对应履行行为与禁止行为
-/
def check_6796228f520e_45 : Rule :=
  ⟨"工业企业排放工业废水，", "接入城镇污水管网进行污水集中处理", "非法倾倒、偷排工业废水"⟩
theorem rule_6796228f520e_45 (e : Evidence) :
    (review check_6796228f520e_45 e = .bothMet ↔
      e.scope check_6796228f520e_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6796228f520e_45.required = .yes ∧ e.occurred check_6796228f520e_45.forbidden = .no) ∧
    (review check_6796228f520e_45 e = .bothFailed ↔
      e.scope check_6796228f520e_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6796228f520e_45.required = .no ∧ e.occurred check_6796228f520e_45.forbidden = .yes) :=
  outcomes check_6796228f520e_45 e
example : tests check_6796228f520e_45 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第三十二条（节选）　气瓶充装单位应当使用气瓶信息化系统，按照有关规定在气瓶上设置条码、二维码或者射频标签等信息标识，不得充装没有信息标识的气瓶。
对应履行行为与禁止行为
-/
def check_d171608ee244_32 : Rule :=
  ⟨"气瓶充装单位", "使用气瓶信息化系统，按照有关规定在气瓶上设置条码、二维码或者射频标签等信息标识", "充装没有信息标识的气瓶"⟩
theorem rule_d171608ee244_32 (e : Evidence) :
    (review check_d171608ee244_32 e = .bothMet ↔
      e.scope check_d171608ee244_32.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d171608ee244_32.required = .yes ∧ e.occurred check_d171608ee244_32.forbidden = .no) ∧
    (review check_d171608ee244_32 e = .bothFailed ↔
      e.scope check_d171608ee244_32.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d171608ee244_32.required = .no ∧ e.occurred check_d171608ee244_32.forbidden = .yes) :=
  outcomes check_d171608ee244_32 e
example : tests check_d171608ee244_32 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十四条（节选）　能源、工业、交通、建筑等重点领域，以及钢铁、建材、有色、化工、石化、电力等重点行业，应当采取措施控制和减少碳排放，符合国家和本市规定的碳排放强度要求，并且不得超过规定的碳排放总量控制指标。
对应履行行为与禁止行为
-/
def check_c4127df071bb_44 : Rule :=
  ⟨"能源、工业、交通、建筑等重点领域，以及钢铁、建材、有色、化工、石化、电力等重点行业，", "采取措施控制和减少碳排放，符合国家和本市规定的碳排放强度要求", "超过规定的碳排放总量控制指标"⟩
theorem rule_c4127df071bb_44 (e : Evidence) :
    (review check_c4127df071bb_44 e = .bothMet ↔
      e.scope check_c4127df071bb_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c4127df071bb_44.required = .yes ∧ e.occurred check_c4127df071bb_44.forbidden = .no) ∧
    (review check_c4127df071bb_44 e = .bothFailed ↔
      e.scope check_c4127df071bb_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c4127df071bb_44.required = .no ∧ e.occurred check_c4127df071bb_44.forbidden = .yes) :=
  outcomes check_c4127df071bb_44 e
example : tests check_c4127df071bb_44 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第三十七条（节选）　入网餐饮服务提供者应当具有实体经营门店，并按照许可证载明的主体业态、经营项目从事经营活动，不得超范围经营。
对应履行行为与禁止行为
-/
def check_19272fb95564_37 : Rule :=
  ⟨"入网餐饮服务提供者", "具有实体经营门店，并按照许可证载明的主体业态、经营项目从事经营活动", "超范围经营"⟩
theorem rule_19272fb95564_37 (e : Evidence) :
    (review check_19272fb95564_37 e = .bothMet ↔
      e.scope check_19272fb95564_37.context = .yes ∧ e.linked = .yes ∧
      e.performed check_19272fb95564_37.required = .yes ∧ e.occurred check_19272fb95564_37.forbidden = .no) ∧
    (review check_19272fb95564_37 e = .bothFailed ↔
      e.scope check_19272fb95564_37.context = .yes ∧ e.linked = .yes ∧
      e.performed check_19272fb95564_37.required = .no ∧ e.occurred check_19272fb95564_37.forbidden = .yes) :=
  outcomes check_19272fb95564_37 e
example : tests check_19272fb95564_37 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
