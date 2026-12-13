import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第五条（节选）　农民专业合作社从事生产经营活动，应当遵守法律、法规，遵守社会公德、商业道德，诚实守信，不得侵犯成员合法权益。
对应履行行为与禁止行为
-/
def check_902dd3cdc014_5 : Rule :=
  ⟨"农民专业合作社从事生产经营活动，", "遵守法律、法规，遵守社会公德、商业道德，诚实守信", "侵犯成员合法权益"⟩
theorem rule_902dd3cdc014_5 (e : Evidence) :
    (review check_902dd3cdc014_5 e = .bothMet ↔
      e.scope check_902dd3cdc014_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_902dd3cdc014_5.required = .yes ∧ e.occurred check_902dd3cdc014_5.forbidden = .no) ∧
    (review check_902dd3cdc014_5 e = .bothFailed ↔
      e.scope check_902dd3cdc014_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_902dd3cdc014_5.required = .no ∧ e.occurred check_902dd3cdc014_5.forbidden = .yes) :=
  outcomes check_902dd3cdc014_5 e
example : tests check_902dd3cdc014_5 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第十五条（节选）　纪念地的文物保护管理经费和门票、接受的捐赠等收入，应当全部用于纪念地的保护和管理，实行严格核算、专款专用，不得挪作他用。
对应履行行为与禁止行为
-/
def check_7effc0f8ff6e_15 : Rule :=
  ⟨"纪念地的文物保护管理经费和门票、接受的捐赠等收入，", "全部用于纪念地的保护和管理，实行严格核算、专款专用", "挪作他用"⟩
theorem rule_7effc0f8ff6e_15 (e : Evidence) :
    (review check_7effc0f8ff6e_15 e = .bothMet ↔
      e.scope check_7effc0f8ff6e_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7effc0f8ff6e_15.required = .yes ∧ e.occurred check_7effc0f8ff6e_15.forbidden = .no) ∧
    (review check_7effc0f8ff6e_15 e = .bothFailed ↔
      e.scope check_7effc0f8ff6e_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7effc0f8ff6e_15.required = .no ∧ e.occurred check_7effc0f8ff6e_15.forbidden = .yes) :=
  outcomes check_7effc0f8ff6e_15 e
example : tests check_7effc0f8ff6e_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第二十七条（节选）　历史文化名城、名镇、名村和历史文化街区应当整体保护，保持传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_0e7762a63ea7_27 : Rule :=
  ⟨"历史文化名城、名镇、名村和历史文化街区", "整体保护，保持传统格局、历史风貌和空间尺度", "改变与其相互依存的自然景观和环境"⟩
theorem rule_0e7762a63ea7_27 (e : Evidence) :
    (review check_0e7762a63ea7_27 e = .bothMet ↔
      e.scope check_0e7762a63ea7_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0e7762a63ea7_27.required = .yes ∧ e.occurred check_0e7762a63ea7_27.forbidden = .no) ∧
    (review check_0e7762a63ea7_27 e = .bothFailed ↔
      e.scope check_0e7762a63ea7_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0e7762a63ea7_27.required = .no ∧ e.occurred check_0e7762a63ea7_27.forbidden = .yes) :=
  outcomes check_0e7762a63ea7_27 e
example : tests check_0e7762a63ea7_27 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十一条（节选）　商品房销售广告的经营者、发布者应当依法查验有关证明文件，对不符合本条例第二十条规定的商品房销售广告，不得提供服务。
对应履行行为与禁止行为
-/
def check_7ee3cbba4920_21 : Rule :=
  ⟨"商品房销售广告的经营者、发布者", "依法查验有关证明文件，对不符合本条例第二十条规定的商品房销售广告", "提供服务"⟩
theorem rule_7ee3cbba4920_21 (e : Evidence) :
    (review check_7ee3cbba4920_21 e = .bothMet ↔
      e.scope check_7ee3cbba4920_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7ee3cbba4920_21.required = .yes ∧ e.occurred check_7ee3cbba4920_21.forbidden = .no) ∧
    (review check_7ee3cbba4920_21 e = .bothFailed ↔
      e.scope check_7ee3cbba4920_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7ee3cbba4920_21.required = .no ∧ e.occurred check_7ee3cbba4920_21.forbidden = .yes) :=
  outcomes check_7ee3cbba4920_21 e
example : tests check_7ee3cbba4920_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十三条（节选）　实施土壤污染风险管控、修复活动，应当因地制宜、科学合理，制定便于操作、安全有效的方案，明确管控要求、防治措施、修复目标，并不得对土壤、地下水和周边环境造成新的污染。
对应履行行为与禁止行为
-/
def check_3bab600ae07f_33 : Rule :=
  ⟨"实施土壤污染风险管控、修复活动，", "因地制宜、科学合理，制定便于操作、安全有效的方案，明确管控要求、防治措施、修复目标", "对土壤、地下水和周边环境造成新的污染"⟩
theorem rule_3bab600ae07f_33 (e : Evidence) :
    (review check_3bab600ae07f_33 e = .bothMet ↔
      e.scope check_3bab600ae07f_33.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3bab600ae07f_33.required = .yes ∧ e.occurred check_3bab600ae07f_33.forbidden = .no) ∧
    (review check_3bab600ae07f_33 e = .bothFailed ↔
      e.scope check_3bab600ae07f_33.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3bab600ae07f_33.required = .no ∧ e.occurred check_3bab600ae07f_33.forbidden = .yes) :=
  outcomes check_3bab600ae07f_33 e
example : tests check_3bab600ae07f_33 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十七条（节选）　任何组织和个人进入宗教活动场所和临时活动地点，或者参加宗教活动，应当尊重该宗教的信仰和习俗，遵守有关规定，不得干扰正常的宗教活动。
对应履行行为与禁止行为
-/
def check_7c497a7af6eb_37 : Rule :=
  ⟨"任何组织和个人进入宗教活动场所和临时活动地点，或者参加宗教活动，", "尊重该宗教的信仰和习俗，遵守有关规定", "干扰正常的宗教活动"⟩
theorem rule_7c497a7af6eb_37 (e : Evidence) :
    (review check_7c497a7af6eb_37 e = .bothMet ↔
      e.scope check_7c497a7af6eb_37.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7c497a7af6eb_37.required = .yes ∧ e.occurred check_7c497a7af6eb_37.forbidden = .no) ∧
    (review check_7c497a7af6eb_37 e = .bothFailed ↔
      e.scope check_7c497a7af6eb_37.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7c497a7af6eb_37.required = .no ∧ e.occurred check_7c497a7af6eb_37.forbidden = .yes) :=
  outcomes check_7c497a7af6eb_37 e
example : tests check_7c497a7af6eb_37 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第三条（节选）　气候资源保护和开发利用，应当遵循自然生态规律，坚持统筹规划、保护优先、趋利避害、合理开发、科学利用的原则，预防、控制和减轻人类活动对气候以及自然生态的不利影响，不得损害国家利益、社会公共利益和他人合法权益。
对应履行行为与禁止行为
-/
def check_a4432ed75afa_3 : Rule :=
  ⟨"气候资源保护和开发利用，", "遵循自然生态规律，坚持统筹规划、保护优先、趋利避害、合理开发、科学利用的原则，预防、控制和减轻人类活动对气候以及自然生态的不利影响", "损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_a4432ed75afa_3 (e : Evidence) :
    (review check_a4432ed75afa_3 e = .bothMet ↔
      e.scope check_a4432ed75afa_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a4432ed75afa_3.required = .yes ∧ e.occurred check_a4432ed75afa_3.forbidden = .no) ∧
    (review check_a4432ed75afa_3 e = .bothFailed ↔
      e.scope check_a4432ed75afa_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a4432ed75afa_3.required = .no ∧ e.occurred check_a4432ed75afa_3.forbidden = .yes) :=
  outcomes check_a4432ed75afa_3 e
example : tests check_a4432ed75afa_3 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第四十七条（节选）　被检查的单位和个人应当配合，如实提供有关文件、资料，不得隐瞒、拒绝和阻碍。
对应履行行为与禁止行为
-/
def check_c01ec17fe3ce_47 : Rule :=
  ⟨"被检查的单位和个人", "配合，如实提供有关文件、资料", "隐瞒、拒绝和阻碍"⟩
theorem rule_c01ec17fe3ce_47 (e : Evidence) :
    (review check_c01ec17fe3ce_47 e = .bothMet ↔
      e.scope check_c01ec17fe3ce_47.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c01ec17fe3ce_47.required = .yes ∧ e.occurred check_c01ec17fe3ce_47.forbidden = .no) ∧
    (review check_c01ec17fe3ce_47 e = .bothFailed ↔
      e.scope check_c01ec17fe3ce_47.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c01ec17fe3ce_47.required = .no ∧ e.occurred check_c01ec17fe3ce_47.forbidden = .yes) :=
  outcomes check_c01ec17fe3ce_47 e
example : tests check_c01ec17fe3ce_47 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十四条（节选）　海域使用权人应当自取得海域使用权证书之日起一年内开发利用海域，不得闲置海域。
对应履行行为与禁止行为
-/
def check_26f07fd0c6c7_24 : Rule :=
  ⟨"海域使用权人", "自取得海域使用权证书之日起一年内开发利用海域", "闲置海域"⟩
theorem rule_26f07fd0c6c7_24 (e : Evidence) :
    (review check_26f07fd0c6c7_24 e = .bothMet ↔
      e.scope check_26f07fd0c6c7_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_26f07fd0c6c7_24.required = .yes ∧ e.occurred check_26f07fd0c6c7_24.forbidden = .no) ∧
    (review check_26f07fd0c6c7_24 e = .bothFailed ↔
      e.scope check_26f07fd0c6c7_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_26f07fd0c6c7_24.required = .no ∧ e.occurred check_26f07fd0c6c7_24.forbidden = .yes) :=
  outcomes check_26f07fd0c6c7_24 e
example : tests check_26f07fd0c6c7_24 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第三十二条（节选）　经营者收集和使用消费者个人信息应当依法进行，不得非法加工、公开、出售或者向他人提供个人信息。
对应履行行为与禁止行为
-/
def check_4ff885f9e29d_32 : Rule :=
  ⟨"经营者收集和使用消费者个人信息", "依法进行", "非法加工、公开、出售或者向他人提供个人信息"⟩
theorem rule_4ff885f9e29d_32 (e : Evidence) :
    (review check_4ff885f9e29d_32 e = .bothMet ↔
      e.scope check_4ff885f9e29d_32.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4ff885f9e29d_32.required = .yes ∧ e.occurred check_4ff885f9e29d_32.forbidden = .no) ∧
    (review check_4ff885f9e29d_32 e = .bothFailed ↔
      e.scope check_4ff885f9e29d_32.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4ff885f9e29d_32.required = .no ∧ e.occurred check_4ff885f9e29d_32.forbidden = .yes) :=
  outcomes check_4ff885f9e29d_32 e
example : tests check_4ff885f9e29d_32 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第十条（节选）　在休闲度假、运动观光功能区域内，应当合理控制人口规模和旅游承载量，不得新建、改建、扩建破坏生态环境的项目。
对应履行行为与禁止行为
-/
def check_14f0b1457cd0_10 : Rule :=
  ⟨"在休闲度假、运动观光功能区域内，", "合理控制人口规模和旅游承载量", "新建、改建、扩建破坏生态环境的项目"⟩
theorem rule_14f0b1457cd0_10 (e : Evidence) :
    (review check_14f0b1457cd0_10 e = .bothMet ↔
      e.scope check_14f0b1457cd0_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_14f0b1457cd0_10.required = .yes ∧ e.occurred check_14f0b1457cd0_10.forbidden = .no) ∧
    (review check_14f0b1457cd0_10 e = .bothFailed ↔
      e.scope check_14f0b1457cd0_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_14f0b1457cd0_10.required = .no ∧ e.occurred check_14f0b1457cd0_10.forbidden = .yes) :=
  outcomes check_14f0b1457cd0_10 e
example : tests check_14f0b1457cd0_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第三十二条（节选）　在齐长城参观游览区建设基础设施，应当减少设置固定或者永久设施，并不得对齐长城及其历史风貌、周边自然景观造成破坏。
对应履行行为与禁止行为
-/
def check_9b110b0239be_32 : Rule :=
  ⟨"在齐长城参观游览区建设基础设施，", "减少设置固定或者永久设施", "对齐长城及其历史风貌、周边自然景观造成破坏"⟩
theorem rule_9b110b0239be_32 (e : Evidence) :
    (review check_9b110b0239be_32 e = .bothMet ↔
      e.scope check_9b110b0239be_32.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9b110b0239be_32.required = .yes ∧ e.occurred check_9b110b0239be_32.forbidden = .no) ∧
    (review check_9b110b0239be_32 e = .bothFailed ↔
      e.scope check_9b110b0239be_32.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9b110b0239be_32.required = .no ∧ e.occurred check_9b110b0239be_32.forbidden = .yes) :=
  outcomes check_9b110b0239be_32 e
example : tests check_9b110b0239be_32 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
