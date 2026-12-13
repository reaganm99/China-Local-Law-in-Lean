import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第二十条（节选）　古茶树利用，可以采取合资、合作、租赁、承包、转让等方式。
可选行为及其限定核对
-/
def check_b9e8f28ef4ae_20 : Rule :=
  ⟨"古茶树利用，", .option, none, "采取", "合资、合作、租赁、承包、转让等方式"⟩
theorem rule_b9e8f28ef4ae_20 (e : Evidence) :
    review check_b9e8f28ef4ae_20 e = .fulfilled ∨ review check_b9e8f28ef4ae_20 e = .exercised ∨
      review check_b9e8f28ef4ae_20 e = .prohibited ↔ occurred check_b9e8f28ef4ae_20 e :=
  event_iff check_b9e8f28ef4ae_20 e
example : tests check_b9e8f28ef4ae_20 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第十八条（节选）　清洁设施产权单位或者管理单位应当加强设施管理并定期保洁、维修、更新，
正向行为及其限定核对
-/
def check_8ddda9670c42_18 : Rule :=
  ⟨"清洁设施产权单位或者管理单位", .duty, none, "加强", "设施管理并定期保洁、维修、更新"⟩
theorem rule_8ddda9670c42_18 (e : Evidence) :
    review check_8ddda9670c42_18 e = .fulfilled ∨ review check_8ddda9670c42_18 e = .exercised ∨
      review check_8ddda9670c42_18 e = .prohibited ↔ occurred check_8ddda9670c42_18 e :=
  event_iff check_8ddda9670c42_18 e
example : tests check_8ddda9670c42_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第二十四条（节选）　餐饮服务经营者和机关、企业事业单位食堂等产生的餐厨垃圾，应当委托专业清洁服务单位收集、运输、无害化处理。
正向行为及其限定核对
-/
def check_8ddda9670c42_24 : Rule :=
  ⟨"餐饮服务经营者和机关、企业事业单位食堂等产生的餐厨垃圾，", .duty, none, "委托", "专业清洁服务单位收集、运输、无害化处理"⟩
theorem rule_8ddda9670c42_24 (e : Evidence) :
    review check_8ddda9670c42_24 e = .fulfilled ∨ review check_8ddda9670c42_24 e = .exercised ∨
      review check_8ddda9670c42_24 e = .prohibited ↔ occurred check_8ddda9670c42_24 e :=
  event_iff check_8ddda9670c42_24 e
example : tests check_8ddda9670c42_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第十一条（节选）　城市绿化应当保持植物群落的多样性和合理性，
正向行为及其限定核对
-/
def check_977cd93c1be2_11 : Rule :=
  ⟨"城市绿化", .duty, none, "保持", "植物群落的多样性和合理性"⟩
theorem rule_977cd93c1be2_11 (e : Evidence) :
    review check_977cd93c1be2_11 e = .fulfilled ∨ review check_977cd93c1be2_11 e = .exercised ∨
      review check_977cd93c1be2_11 e = .prohibited ↔ occurred check_977cd93c1be2_11 e :=
  event_iff check_977cd93c1be2_11 e
example : tests check_977cd93c1be2_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第二十一条（节选）　市、县（区）人民政府应当加强对保护区建设项目和设施的监督管理，
正向行为及其限定核对
-/
def check_4911e91e39dc_21 : Rule :=
  ⟨"市、县（区）人民政府", .duty, none, "加强", "对保护区建设项目和设施的监督管理"⟩
theorem rule_4911e91e39dc_21 (e : Evidence) :
    review check_4911e91e39dc_21 e = .fulfilled ∨ review check_4911e91e39dc_21 e = .exercised ∨
      review check_4911e91e39dc_21 e = .prohibited ↔ occurred check_4911e91e39dc_21 e :=
  event_iff check_4911e91e39dc_21 e
example : tests check_4911e91e39dc_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第十六条（节选）　县、镇人民政府应当加强对鲁史古镇文化的研究、保护、宣传和开发，
正向行为及其限定核对
-/
def check_eee20221e20c_16 : Rule :=
  ⟨"县、镇人民政府", .duty, none, "加强", "对鲁史古镇文化的研究、保护、宣传和开发"⟩
theorem rule_eee20221e20c_16 (e : Evidence) :
    review check_eee20221e20c_16 e = .fulfilled ∨ review check_eee20221e20c_16 e = .exercised ∨
      review check_eee20221e20c_16 e = .prohibited ↔ occurred check_eee20221e20c_16 e :=
  event_iff check_eee20221e20c_16 e
example : tests check_eee20221e20c_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
