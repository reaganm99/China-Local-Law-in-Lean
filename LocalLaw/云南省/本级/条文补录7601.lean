import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十六条（节选）　自贸试验区应当保障外商投资企业依法平等适用国家支持企业发展的各项政策，
正向行为及其限定核对
-/
def check_91637a509686_26 : Rule :=
  ⟨"自贸试验区", .duty, none, "保障", "外商投资企业依法平等适用国家支持企业发展的各项政策"⟩
theorem rule_91637a509686_26 (e : Evidence) :
    review check_91637a509686_26 e = .fulfilled ∨ review check_91637a509686_26 e = .exercised ∨
      review check_91637a509686_26 e = .prohibited ↔ occurred check_91637a509686_26 e :=
  event_iff check_91637a509686_26 e
example : tests check_91637a509686_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第四条（节选）　工商业联合会、个体劳动者协会、私营企业协会应当维护个体工商户和私营企业的合法权益。
正向行为及其限定核对
-/
def check_0ba4a75d5e8c_4 : Rule :=
  ⟨"工商业联合会、个体劳动者协会、私营企业协会", .duty, none, "维护", "个体工商户和私营企业的合法权益"⟩
theorem rule_0ba4a75d5e8c_4 (e : Evidence) :
    review check_0ba4a75d5e8c_4 e = .fulfilled ∨ review check_0ba4a75d5e8c_4 e = .exercised ∨
      review check_0ba4a75d5e8c_4 e = .prohibited ↔ occurred check_0ba4a75d5e8c_4 e :=
  event_iff check_0ba4a75d5e8c_4 e
example : tests check_0ba4a75d5e8c_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第四十二条（节选）　中小企业及其出资人的财产权和其他合法权益受法律保护，任何单位或者个人不得侵犯中小企业财产及其合法收益，
禁止行为与对象同案核对
-/
def check_4c7f832d92d2_42 : Rule :=
  ⟨"中小企业及其出资人的财产权和其他合法权益受法律保护，任何单位或者个人", .ban, none, "侵犯", "中小企业财产及其合法收益"⟩
theorem rule_4c7f832d92d2_42 (e : Evidence) :
    review check_4c7f832d92d2_42 e = .fulfilled ∨ review check_4c7f832d92d2_42 e = .exercised ∨
      review check_4c7f832d92d2_42 e = .prohibited ↔ occurred check_4c7f832d92d2_42 e :=
  event_iff check_4c7f832d92d2_42 e
example : tests check_4c7f832d92d2_42 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第二十一条（节选）　昆明市人民政府、楚雄州人民政府应当做好本行政区域内的移民安置、社会保障、生态保护、能源替代等工作，
正向行为及其限定核对
-/
def check_59a511bca632_21 : Rule :=
  ⟨"昆明市人民政府、楚雄州人民政府", .duty, none, "做好", "本行政区域内的移民安置、社会保障、生态保护、能源替代等工作"⟩
theorem rule_59a511bca632_21 (e : Evidence) :
    review check_59a511bca632_21 e = .fulfilled ∨ review check_59a511bca632_21 e = .exercised ∨
      review check_59a511bca632_21 e = .prohibited ↔ occurred check_59a511bca632_21 e :=
  event_iff check_59a511bca632_21 e
example : tests check_59a511bca632_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第二十四条（节选）　引导和鼓励高校毕业生到农村、边远贫困地区、少数民族地区从业、创业或者志愿服务，当地政府应当保障其享受相关的优惠待遇。
正向行为及其限定核对
-/
def check_f96a3e24ac96_24 : Rule :=
  ⟨"引导和鼓励高校毕业生到农村、边远贫困地区、少数民族地区从业、创业或者志愿服务，当地政府", .duty, none, "保障", "其享受相关的优惠待遇"⟩
theorem rule_f96a3e24ac96_24 (e : Evidence) :
    review check_f96a3e24ac96_24 e = .fulfilled ∨ review check_f96a3e24ac96_24 e = .exercised ∨
      review check_f96a3e24ac96_24 e = .prohibited ↔ occurred check_f96a3e24ac96_24 e :=
  event_iff check_f96a3e24ac96_24 e
example : tests check_f96a3e24ac96_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第七条（节选）　代表提出的法规案应当提供法规草案文本及说明或者详细资料。
正向行为及其限定核对
-/
def check_e9109e2158a0_7 : Rule :=
  ⟨"代表提出的法规案", .duty, none, "提供", "法规草案文本及说明或者详细资料"⟩
theorem rule_e9109e2158a0_7 (e : Evidence) :
    review check_e9109e2158a0_7 e = .fulfilled ∨ review check_e9109e2158a0_7 e = .exercised ∨
      review check_e9109e2158a0_7 e = .prohibited ↔ occurred check_e9109e2158a0_7 e :=
  event_iff check_e9109e2158a0_7 e
example : tests check_e9109e2158a0_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_97c3cc85b930_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_97c3cc85b930_4 (e : Evidence) :
    review check_97c3cc85b930_4 e = .fulfilled ∨ review check_97c3cc85b930_4 e = .exercised ∨
      review check_97c3cc85b930_4 e = .prohibited ↔ occurred check_97c3cc85b930_4 e :=
  event_iff check_97c3cc85b930_4 e
example : tests check_97c3cc85b930_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_97c3cc85b930_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_97c3cc85b930_5 (e : Evidence) :
    review check_97c3cc85b930_5 e = .fulfilled ∨ review check_97c3cc85b930_5 e = .exercised ∨
      review check_97c3cc85b930_5 e = .prohibited ↔ occurred check_97c3cc85b930_5 e :=
  event_iff check_97c3cc85b930_5 e
example : tests check_97c3cc85b930_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第八条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_97c3cc85b930_8 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_97c3cc85b930_8 (e : Evidence) :
    review check_97c3cc85b930_8 e = .fulfilled ∨ review check_97c3cc85b930_8 e = .exercised ∨
      review check_97c3cc85b930_8 e = .prohibited ↔ occurred check_97c3cc85b930_8 e :=
  event_iff check_97c3cc85b930_8 e
example : tests check_97c3cc85b930_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第十八条（节选）　双方协商确定工资等事项应当符合国家法律、法规规定，
正向行为及其限定核对
-/
def check_0cffaca70271_18 : Rule :=
  ⟨"双方协商确定工资等事项", .duty, none, "符合", "国家法律、法规规定"⟩
theorem rule_0cffaca70271_18 (e : Evidence) :
    review check_0cffaca70271_18 e = .fulfilled ∨ review check_0cffaca70271_18 e = .exercised ∨
      review check_0cffaca70271_18 e = .prohibited ↔ occurred check_0cffaca70271_18 e :=
  event_iff check_0cffaca70271_18 e
example : tests check_0cffaca70271_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第八条（节选）　行政村应当建设适合当地群众开展健身活动的体育设施。
正向行为及其限定核对
-/
def check_700b1c6fe47b_8 : Rule :=
  ⟨"行政村", .duty, none, "建设", "适合当地群众开展健身活动的体育设施"⟩
theorem rule_700b1c6fe47b_8 (e : Evidence) :
    review check_700b1c6fe47b_8 e = .fulfilled ∨ review check_700b1c6fe47b_8 e = .exercised ∨
      review check_700b1c6fe47b_8 e = .prohibited ↔ occurred check_700b1c6fe47b_8 e :=
  event_iff check_700b1c6fe47b_8 e
example : tests check_700b1c6fe47b_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第三条（节选）　促进民族自治地方科学技术进步，应当贯彻科学技术是第一生产力的指导思想，
正向行为及其限定核对
-/
def check_7a5747c9611a_3 : Rule :=
  ⟨"促进民族自治地方科学技术进步，", .duty, none, "贯彻", "科学技术是第一生产力的指导思想"⟩
theorem rule_7a5747c9611a_3 (e : Evidence) :
    review check_7a5747c9611a_3 e = .fulfilled ∨ review check_7a5747c9611a_3 e = .exercised ∨
      review check_7a5747c9611a_3 e = .prohibited ↔ occurred check_7a5747c9611a_3 e :=
  event_iff check_7a5747c9611a_3 e
example : tests check_7a5747c9611a_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十条（节选）　研发机构、高等院校应当建设专业化技术转移机构，
正向行为及其限定核对
-/
def check_063ba18f75c9_20 : Rule :=
  ⟨"研发机构、高等院校", .duty, none, "建设", "专业化技术转移机构"⟩
theorem rule_063ba18f75c9_20 (e : Evidence) :
    review check_063ba18f75c9_20 e = .fulfilled ∨ review check_063ba18f75c9_20 e = .exercised ∨
      review check_063ba18f75c9_20 e = .prohibited ↔ occurred check_063ba18f75c9_20 e :=
  event_iff check_063ba18f75c9_20 e
example : tests check_063ba18f75c9_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第二十八条（节选）　收集、提供网络信息应当保证其真实性和合法性；
正向行为及其限定核对
-/
def check_e153af2ce67c_28 : Rule :=
  ⟨"收集、提供网络信息", .duty, none, "保证", "其真实性和合法性"⟩
theorem rule_e153af2ce67c_28 (e : Evidence) :
    review check_e153af2ce67c_28 e = .fulfilled ∨ review check_e153af2ce67c_28 e = .exercised ∨
      review check_e153af2ce67c_28 e = .prohibited ↔ occurred check_e153af2ce67c_28 e :=
  event_iff check_e153af2ce67c_28 e
example : tests check_e153af2ce67c_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第二十二条（节选）　任何组织和个人不得侵占公益性全民健身体育运动场所，
禁止行为与对象同案核对
-/
def check_f94b97ff836f_22 : Rule :=
  ⟨"任何组织和个人", .ban, none, "侵占", "公益性全民健身体育运动场所"⟩
theorem rule_f94b97ff836f_22 (e : Evidence) :
    review check_f94b97ff836f_22 e = .fulfilled ∨ review check_f94b97ff836f_22 e = .exercised ∨
      review check_f94b97ff836f_22 e = .prohibited ↔ occurred check_f94b97ff836f_22 e :=
  event_iff check_f94b97ff836f_22 e
example : tests check_f94b97ff836f_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第三十七条（节选）　陆运、空运、水运等口岸应当建设文化旅游、民族风情和景区景点展示区，
正向行为及其限定核对
-/
def check_e2cb45fe740c_37 : Rule :=
  ⟨"陆运、空运、水运等口岸", .duty, none, "建设", "文化旅游、民族风情和景区景点展示区"⟩
theorem rule_e2cb45fe740c_37 (e : Evidence) :
    review check_e2cb45fe740c_37 e = .fulfilled ∨ review check_e2cb45fe740c_37 e = .exercised ∨
      review check_e2cb45fe740c_37 e = .prohibited ↔ occurred check_e2cb45fe740c_37 e :=
  event_iff check_e2cb45fe740c_37 e
example : tests check_e2cb45fe740c_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第四十六条（节选）　各级人民政府应当加强对公共文化服务工作的监督检查，
正向行为及其限定核对
-/
def check_e2cb45fe740c_46 : Rule :=
  ⟨"各级人民政府", .duty, none, "加强", "对公共文化服务工作的监督检查"⟩
theorem rule_e2cb45fe740c_46 (e : Evidence) :
    review check_e2cb45fe740c_46 e = .fulfilled ∨ review check_e2cb45fe740c_46 e = .exercised ∨
      review check_e2cb45fe740c_46 e = .prohibited ↔ occurred check_e2cb45fe740c_46 e :=
  event_iff check_e2cb45fe740c_46 e
example : tests check_e2cb45fe740c_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第三十条（节选）　通过互联网等信息网络销售种子的，应当依法取得种子生产经营许可证或者依法备案，
正向行为及其限定核对
-/
def check_013ccef456ad_30 : Rule :=
  ⟨"通过互联网等信息网络销售种子的，", .duty, (some "依法"), "取得", "种子生产经营许可证或者依法备案"⟩
theorem rule_013ccef456ad_30 (e : Evidence) :
    review check_013ccef456ad_30 e = .fulfilled ∨ review check_013ccef456ad_30 e = .exercised ∨
      review check_013ccef456ad_30 e = .prohibited ↔ occurred check_013ccef456ad_30 e :=
  event_iff check_013ccef456ad_30 e
example : tests check_013ccef456ad_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第二十四条（节选）　对确定保护的建筑物、构筑物或者其他设施，使用人有保持原样和安全的义务，在修缮和改建时不得影响其传统格局和历史风貌，
禁止行为与对象同案核对
-/
def check_de6d0d43c97f_24 : Rule :=
  ⟨"对确定保护的建筑物、构筑物或者其他设施，使用人有保持原样和安全的义务，在修缮和改建时", .ban, none, "影响", "其传统格局和历史风貌"⟩
theorem rule_de6d0d43c97f_24 (e : Evidence) :
    review check_de6d0d43c97f_24 e = .fulfilled ∨ review check_de6d0d43c97f_24 e = .exercised ∨
      review check_de6d0d43c97f_24 e = .prohibited ↔ occurred check_de6d0d43c97f_24 e :=
  event_iff check_de6d0d43c97f_24 e
example : tests check_de6d0d43c97f_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十九条（节选）　人大街道工委干部的培养、选拔和任用应当纳入当地干部队伍建设总体规划。
正向行为及其限定核对
-/
def check_e59ace26e153_19 : Rule :=
  ⟨"人大街道工委干部的培养、选拔和任用", .duty, none, "纳入", "当地干部队伍建设总体规划"⟩
theorem rule_e59ace26e153_19 (e : Evidence) :
    review check_e59ace26e153_19 e = .fulfilled ∨ review check_e59ace26e153_19 e = .exercised ∨
      review check_e59ace26e153_19 e = .prohibited ↔ occurred check_e59ace26e153_19 e :=
  event_iff check_e59ace26e153_19 e
example : tests check_e59ace26e153_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第十六条（节选）　新型墙体材料的质量应当符合国家标准、行业标准，
正向行为及其限定核对
-/
def check_224995b3831f_16 : Rule :=
  ⟨"新型墙体材料的质量", .duty, none, "符合", "国家标准、行业标准"⟩
theorem rule_224995b3831f_16 (e : Evidence) :
    review check_224995b3831f_16 e = .fulfilled ∨ review check_224995b3831f_16 e = .exercised ∨
      review check_224995b3831f_16 e = .prohibited ↔ occurred check_224995b3831f_16 e :=
  event_iff check_224995b3831f_16 e
example : tests check_224995b3831f_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十一条（节选）　编制各级各类发展规划草案应当做好有关发展规划之间的衔接工作。
正向行为及其限定核对
-/
def check_d41f376829e3_11 : Rule :=
  ⟨"编制各级各类发展规划草案", .duty, none, "做好", "有关发展规划之间的衔接工作"⟩
theorem rule_d41f376829e3_11 (e : Evidence) :
    review check_d41f376829e3_11 e = .fulfilled ∨ review check_d41f376829e3_11 e = .exercised ∨
      review check_d41f376829e3_11 e = .prohibited ↔ occurred check_d41f376829e3_11 e :=
  event_iff check_d41f376829e3_11 e
example : tests check_d41f376829e3_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第三十五条（节选）　重新鉴定应当委托原司法鉴定机构以外的其他司法鉴定机构进行；
正向行为及其限定核对
-/
def check_1e78d0a27883_35 : Rule :=
  ⟨"重新鉴定", .duty, none, "委托", "原司法鉴定机构以外的其他司法鉴定机构进行"⟩
theorem rule_1e78d0a27883_35 (e : Evidence) :
    review check_1e78d0a27883_35 e = .fulfilled ∨ review check_1e78d0a27883_35 e = .exercised ∨
      review check_1e78d0a27883_35 e = .prohibited ↔ occurred check_1e78d0a27883_35 e :=
  event_iff check_1e78d0a27883_35 e
example : tests check_1e78d0a27883_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第十四条（节选）　承担列入规划的地方志编纂任务的有关单位、组织，应当保障工作条件，
正向行为及其限定核对
-/
def check_d100e2576239_14 : Rule :=
  ⟨"承担列入规划的地方志编纂任务的有关单位、组织，", .duty, none, "保障", "工作条件"⟩
theorem rule_d100e2576239_14 (e : Evidence) :
    review check_d100e2576239_14 e = .fulfilled ∨ review check_d100e2576239_14 e = .exercised ∨
      review check_d100e2576239_14 e = .prohibited ↔ occurred check_d100e2576239_14 e :=
  event_iff check_d100e2576239_14 e
example : tests check_d100e2576239_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十七条（节选）　以少数民族为主要服务对象或者以少数民族名称冠称的第三产业，其厂名、店名、文字、图画、菜单、室内装饰以及歌舞表演应当尊重少数民族风俗习惯。
正向行为及其限定核对
-/
def check_68a1d5296313_17 : Rule :=
  ⟨"以少数民族为主要服务对象或者以少数民族名称冠称的第三产业，其厂名、店名、文字、图画、菜单、室内装饰以及歌舞表演", .duty, none, "尊重", "少数民族风俗习惯"⟩
theorem rule_68a1d5296313_17 (e : Evidence) :
    review check_68a1d5296313_17 e = .fulfilled ∨ review check_68a1d5296313_17 e = .exercised ∨
      review check_68a1d5296313_17 e = .prohibited ↔ occurred check_68a1d5296313_17 e :=
  event_iff check_68a1d5296313_17 e
example : tests check_68a1d5296313_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第六条（节选）　县级和乡（镇）土地利用总体规划应当确定基本农田保护区。
正向行为及其限定核对
-/
def check_9db4b5cfef9b_6 : Rule :=
  ⟨"县级和乡（镇）土地利用总体规划", .duty, none, "确定", "基本农田保护区"⟩
theorem rule_9db4b5cfef9b_6 (e : Evidence) :
    review check_9db4b5cfef9b_6 e = .fulfilled ∨ review check_9db4b5cfef9b_6 e = .exercised ∨
      review check_9db4b5cfef9b_6 e = .prohibited ↔ occurred check_9db4b5cfef9b_6 e :=
  event_iff check_9db4b5cfef9b_6 e
example : tests check_9db4b5cfef9b_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二十七条（节选）　本省生产、销售的机动车船、非道路移动机械燃料应当达到国家规定的标准。
正向行为及其限定核对
-/
def check_7174976d2d29_27 : Rule :=
  ⟨"本省生产、销售的机动车船、非道路移动机械燃料", .duty, none, "达到", "国家规定的标准"⟩
theorem rule_7174976d2d29_27 (e : Evidence) :
    review check_7174976d2d29_27 e = .fulfilled ∨ review check_7174976d2d29_27 e = .exercised ∨
      review check_7174976d2d29_27 e = .prohibited ↔ occurred check_7174976d2d29_27 e :=
  event_iff check_7174976d2d29_27 e
example : tests check_7174976d2d29_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第三十四条（节选）　矿产资源开采、露天物料堆场等应当采用防风抑尘工艺、技术和设备，
正向行为及其限定核对
-/
def check_7174976d2d29_34 : Rule :=
  ⟨"矿产资源开采、露天物料堆场等", .duty, none, "采用", "防风抑尘工艺、技术和设备"⟩
theorem rule_7174976d2d29_34 (e : Evidence) :
    review check_7174976d2d29_34 e = .fulfilled ∨ review check_7174976d2d29_34 e = .exercised ∨
      review check_7174976d2d29_34 e = .prohibited ↔ occurred check_7174976d2d29_34 e :=
  event_iff check_7174976d2d29_34 e
example : tests check_7174976d2d29_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第三十四条（节选）　失业保险机构和失业保险基金征管工作所需经费应当列入同级财政预算。
正向行为及其限定核对
-/
def check_5613db692789_34 : Rule :=
  ⟨"失业保险机构和失业保险基金征管工作所需经费", .duty, none, "列入", "同级财政预算"⟩
theorem rule_5613db692789_34 (e : Evidence) :
    review check_5613db692789_34 e = .fulfilled ∨ review check_5613db692789_34 e = .exercised ∨
      review check_5613db692789_34 e = .prohibited ↔ occurred check_5613db692789_34 e :=
  event_iff check_5613db692789_34 e
example : tests check_5613db692789_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第十八条（节选）　新建、改建、扩建、异地重建宗教活动场所的建筑物，应当体现中国传统风格或者地方特色。
正向行为及其限定核对
-/
def check_e4e4c62831a2_18 : Rule :=
  ⟨"新建、改建、扩建、异地重建宗教活动场所的建筑物，", .duty, none, "体现", "中国传统风格或者地方特色"⟩
theorem rule_e4e4c62831a2_18 (e : Evidence) :
    review check_e4e4c62831a2_18 e = .fulfilled ∨ review check_e4e4c62831a2_18 e = .exercised ∨
      review check_e4e4c62831a2_18 e = .prohibited ↔ occurred check_e4e4c62831a2_18 e :=
  event_iff check_e4e4c62831a2_18 e
example : tests check_e4e4c62831a2_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十五条（节选）　任何组织和个人进入宗教活动场所，应当尊重该宗教的信仰和习俗，
正向行为及其限定核对
-/
def check_e4e4c62831a2_25 : Rule :=
  ⟨"任何组织和个人进入宗教活动场所，", .duty, none, "尊重", "该宗教的信仰和习俗"⟩
theorem rule_e4e4c62831a2_25 (e : Evidence) :
    review check_e4e4c62831a2_25 e = .fulfilled ∨ review check_e4e4c62831a2_25 e = .exercised ∨
      review check_e4e4c62831a2_25 e = .prohibited ↔ occurred check_e4e4c62831a2_25 e :=
  event_iff check_e4e4c62831a2_25 e
example : tests check_e4e4c62831a2_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第二十一条（节选）　教育教学工作应当符合教育规律和学生身心发展特点，
正向行为及其限定核对
-/
def check_e8176409a317_21 : Rule :=
  ⟨"教育教学工作", .duty, none, "符合", "教育规律和学生身心发展特点"⟩
theorem rule_e8176409a317_21 (e : Evidence) :
    review check_e8176409a317_21 e = .fulfilled ∨ review check_e8176409a317_21 e = .exercised ∨
      review check_e8176409a317_21 e = .prohibited ↔ occurred check_e8176409a317_21 e :=
  event_iff check_e8176409a317_21 e
example : tests check_e8176409a317_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第十二条（节选）　工会干部的培养、选拔、交流、使用应当纳入各级干部工作总体规划，
正向行为及其限定核对
-/
def check_422f3b11db0d_12 : Rule :=
  ⟨"工会干部的培养、选拔、交流、使用", .duty, none, "纳入", "各级干部工作总体规划"⟩
theorem rule_422f3b11db0d_12 (e : Evidence) :
    review check_422f3b11db0d_12 e = .fulfilled ∨ review check_422f3b11db0d_12 e = .exercised ∨
      review check_422f3b11db0d_12 e = .prohibited ↔ occurred check_422f3b11db0d_12 e :=
  event_iff check_422f3b11db0d_12 e
example : tests check_422f3b11db0d_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第五条（节选）　各级人民政府及其有关部门和学校及其他教育机构，应当保障教师依法享有的权利和支持教师依法履行义务。
正向行为及其限定核对
-/
def check_de55a09ceed6_5 : Rule :=
  ⟨"各级人民政府及其有关部门和学校及其他教育机构，", .duty, none, "保障", "教师依法享有的权利和支持教师依法履行义务"⟩
theorem rule_de55a09ceed6_5 (e : Evidence) :
    review check_de55a09ceed6_5 e = .fulfilled ∨ review check_de55a09ceed6_5 e = .exercised ∨
      review check_de55a09ceed6_5 e = .prohibited ↔ occurred check_de55a09ceed6_5 e :=
  event_iff check_de55a09ceed6_5 e
example : tests check_de55a09ceed6_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第十八条（节选）　国家机关、社会团体、企业事业单位在职工分配住房、集资建房时，夫妻一方为教师的，在同等条件下应当予以优先照顾。
正向行为及其限定核对
-/
def check_de55a09ceed6_18 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位在职工分配住房、集资建房时，夫妻一方为教师的，在同等条件下", .duty, none, "予以", "优先照顾"⟩
theorem rule_de55a09ceed6_18 (e : Evidence) :
    review check_de55a09ceed6_18 e = .fulfilled ∨ review check_de55a09ceed6_18 e = .exercised ∨
      review check_de55a09ceed6_18 e = .prohibited ↔ occurred check_de55a09ceed6_18 e :=
  event_iff check_de55a09ceed6_18 e
example : tests check_de55a09ceed6_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第二十二条（节选）　上级人民政府及其有关行政部门对民族自治地方的社会保障事业应当给予重点扶持，
正向行为及其限定核对
-/
def check_f6470282491c_22 : Rule :=
  ⟨"上级人民政府及其有关行政部门对民族自治地方的社会保障事业", .duty, none, "给予", "重点扶持"⟩
theorem rule_f6470282491c_22 (e : Evidence) :
    review check_f6470282491c_22 e = .fulfilled ∨ review check_f6470282491c_22 e = .exercised ∨
      review check_f6470282491c_22 e = .prohibited ↔ occurred check_f6470282491c_22 e :=
  event_iff check_f6470282491c_22 e
example : tests check_f6470282491c_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第二十八条（节选）　上级财政、林业等行政部门对民族自治地方的林业基础设施建设、野生动植物的保护管理、林业生态建设、森林资源培育和开发，应当给予重点扶持。
正向行为及其限定核对
-/
def check_f6470282491c_28 : Rule :=
  ⟨"上级财政、林业等行政部门对民族自治地方的林业基础设施建设、野生动植物的保护管理、林业生态建设、森林资源培育和开发，", .duty, none, "给予", "重点扶持"⟩
theorem rule_f6470282491c_28 (e : Evidence) :
    review check_f6470282491c_28 e = .fulfilled ∨ review check_f6470282491c_28 e = .exercised ∨
      review check_f6470282491c_28 e = .prohibited ↔ occurred check_f6470282491c_28 e :=
  event_iff check_f6470282491c_28 e
example : tests check_f6470282491c_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第十二条（节选）　跨流域调水和开发、利用湖泊水资源，应当进行水资源综合科学考察和调查评价。
正向行为及其限定核对
-/
def check_69744c08ff10_12 : Rule :=
  ⟨"跨流域调水和开发、利用湖泊水资源，", .duty, none, "进行", "水资源综合科学考察和调查评价"⟩
theorem rule_69744c08ff10_12 (e : Evidence) :
    review check_69744c08ff10_12 e = .fulfilled ∨ review check_69744c08ff10_12 e = .exercised ∨
      review check_69744c08ff10_12 e = .prohibited ↔ occurred check_69744c08ff10_12 e :=
  event_iff check_69744c08ff10_12 e
example : tests check_69744c08ff10_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十二条（节选）　广播、电视、报刊、互联网等新闻媒体应当宣传正确的家庭教育知识，
正向行为及其限定核对
-/
def check_d0a85bb772f3_32 : Rule :=
  ⟨"广播、电视、报刊、互联网等新闻媒体", .duty, none, "宣传", "正确的家庭教育知识"⟩
theorem rule_d0a85bb772f3_32 (e : Evidence) :
    review check_d0a85bb772f3_32 e = .fulfilled ∨ review check_d0a85bb772f3_32 e = .exercised ∨
      review check_d0a85bb772f3_32 e = .prohibited ↔ occurred check_d0a85bb772f3_32 e :=
  event_iff check_d0a85bb772f3_32 e
example : tests check_d0a85bb772f3_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第十九条（节选）　公开使用少数民族语言文字的文学艺术作品、音像制品、表演、广告、商业牌匾等，应当使用规范的少数民族语言文字。
正向行为及其限定核对
-/
def check_8eb53944d164_19 : Rule :=
  ⟨"公开使用少数民族语言文字的文学艺术作品、音像制品、表演、广告、商业牌匾等，", .duty, none, "使用", "规范的少数民族语言文字"⟩
theorem rule_8eb53944d164_19 (e : Evidence) :
    review check_8eb53944d164_19 e = .fulfilled ∨ review check_8eb53944d164_19 e = .exercised ∨
      review check_8eb53944d164_19 e = .prohibited ↔ occurred check_8eb53944d164_19 e :=
  event_iff check_8eb53944d164_19 e
example : tests check_8eb53944d164_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十七条（节选）　工会劳动法律监督委员会不履行监督职责的，上级工会劳动法律监督委员会应当督促其履行，
正向行为及其限定核对
-/
def check_b1b055269ebd_17 : Rule :=
  ⟨"工会劳动法律监督委员会不履行监督职责的，上级工会劳动法律监督委员会", .duty, none, "督促", "其履行"⟩
theorem rule_b1b055269ebd_17 (e : Evidence) :
    review check_b1b055269ebd_17 e = .fulfilled ∨ review check_b1b055269ebd_17 e = .exercised ∨
      review check_b1b055269ebd_17 e = .prohibited ↔ occurred check_b1b055269ebd_17 e :=
  event_iff check_b1b055269ebd_17 e
example : tests check_b1b055269ebd_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第二十条（节选）　广播电视机构的合办栏目和联办节目应当保证正确的舆论导向，
正向行为及其限定核对
-/
def check_729dd2e81900_20 : Rule :=
  ⟨"广播电视机构的合办栏目和联办节目", .duty, none, "保证", "正确的舆论导向"⟩
theorem rule_729dd2e81900_20 (e : Evidence) :
    review check_729dd2e81900_20 e = .fulfilled ∨ review check_729dd2e81900_20 e = .exercised ∨
      review check_729dd2e81900_20 e = .prohibited ↔ occurred check_729dd2e81900_20 e :=
  event_iff check_729dd2e81900_20 e
example : tests check_729dd2e81900_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第二十一条（节选）　制作、播放广播电视节目，应当使用规范的语言文字和法定计量单位。
正向行为及其限定核对
-/
def check_729dd2e81900_21 : Rule :=
  ⟨"制作、播放广播电视节目，", .duty, none, "使用", "规范的语言文字和法定计量单位"⟩
theorem rule_729dd2e81900_21 (e : Evidence) :
    review check_729dd2e81900_21 e = .fulfilled ∨ review check_729dd2e81900_21 e = .exercised ∨
      review check_729dd2e81900_21 e = .prohibited ↔ occurred check_729dd2e81900_21 e :=
  event_iff check_729dd2e81900_21 e
example : tests check_729dd2e81900_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第二十二条（节选）　广播电视传输网络建设规划应当纳入城市建设总体规划。
正向行为及其限定核对
-/
def check_729dd2e81900_22 : Rule :=
  ⟨"广播电视传输网络建设规划", .duty, none, "纳入", "城市建设总体规划"⟩
theorem rule_729dd2e81900_22 (e : Evidence) :
    review check_729dd2e81900_22 e = .fulfilled ∨ review check_729dd2e81900_22 e = .exercised ∨
      review check_729dd2e81900_22 e = .prohibited ↔ occurred check_729dd2e81900_22 e :=
  event_iff check_729dd2e81900_22 e
example : tests check_729dd2e81900_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十五条（节选）　发包方发包建设工程，应当选择具有符合工程要求相应资质的勘察、设计、施工承包单位。
正向行为及其限定核对
-/
def check_5ef6de54a6c4_15 : Rule :=
  ⟨"发包方发包建设工程，", .duty, none, "选择", "具有符合工程要求相应资质的勘察、设计、施工承包单位"⟩
theorem rule_5ef6de54a6c4_15 (e : Evidence) :
    review check_5ef6de54a6c4_15 e = .fulfilled ∨ review check_5ef6de54a6c4_15 e = .exercised ∨
      review check_5ef6de54a6c4_15 e = .prohibited ↔ occurred check_5ef6de54a6c4_15 e :=
  event_iff check_5ef6de54a6c4_15 e
example : tests check_5ef6de54a6c4_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第十三条（节选）　工程质量监督员、检测试验员应当取得省建设行政主管部门核发的建设工程监督证、检测证，
正向行为及其限定核对
-/
def check_4b13c7f8c6f2_13 : Rule :=
  ⟨"工程质量监督员、检测试验员", .duty, none, "取得", "省建设行政主管部门核发的建设工程监督证、检测证"⟩
theorem rule_4b13c7f8c6f2_13 (e : Evidence) :
    review check_4b13c7f8c6f2_13 e = .fulfilled ∨ review check_4b13c7f8c6f2_13 e = .exercised ∨
      review check_4b13c7f8c6f2_13 e = .prohibited ↔ occurred check_4b13c7f8c6f2_13 e :=
  event_iff check_4b13c7f8c6f2_13 e
example : tests check_4b13c7f8c6f2_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第十七条（节选）　房地产开发企业出售的房屋，应当符合设计要求，
正向行为及其限定核对
-/
def check_4b13c7f8c6f2_17 : Rule :=
  ⟨"房地产开发企业出售的房屋，", .duty, none, "符合", "设计要求"⟩
theorem rule_4b13c7f8c6f2_17 (e : Evidence) :
    review check_4b13c7f8c6f2_17 e = .fulfilled ∨ review check_4b13c7f8c6f2_17 e = .exercised ∨
      review check_4b13c7f8c6f2_17 e = .prohibited ↔ occurred check_4b13c7f8c6f2_17 e :=
  event_iff check_4b13c7f8c6f2_17 e
example : tests check_4b13c7f8c6f2_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第二十五条（节选）　接受分包的单位应当具备相应的资质，
正向行为及其限定核对
-/
def check_4b13c7f8c6f2_25 : Rule :=
  ⟨"接受分包的单位", .duty, none, "具备", "相应的资质"⟩
theorem rule_4b13c7f8c6f2_25 (e : Evidence) :
    review check_4b13c7f8c6f2_25 e = .fulfilled ∨ review check_4b13c7f8c6f2_25 e = .exercised ∨
      review check_4b13c7f8c6f2_25 e = .prohibited ↔ occurred check_4b13c7f8c6f2_25 e :=
  event_iff check_4b13c7f8c6f2_25 e
example : tests check_4b13c7f8c6f2_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第三十一条（节选）　建设监理单位不得转让监理业务，
禁止行为与对象同案核对
-/
def check_4b13c7f8c6f2_31 : Rule :=
  ⟨"建设监理单位", .ban, none, "转让", "监理业务"⟩
theorem rule_4b13c7f8c6f2_31 (e : Evidence) :
    review check_4b13c7f8c6f2_31 e = .fulfilled ∨ review check_4b13c7f8c6f2_31 e = .exercised ∨
      review check_4b13c7f8c6f2_31 e = .prohibited ↔ occurred check_4b13c7f8c6f2_31 e :=
  event_iff check_4b13c7f8c6f2_31 e
example : tests check_4b13c7f8c6f2_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第二十五条（节选）　投标人或者其委托代理人应当出席开标会，
正向行为及其限定核对
-/
def check_9f542fa7761f_25 : Rule :=
  ⟨"投标人或者其委托代理人", .duty, none, "出席", "开标会"⟩
theorem rule_9f542fa7761f_25 (e : Evidence) :
    review check_9f542fa7761f_25 e = .fulfilled ∨ review check_9f542fa7761f_25 e = .exercised ∨
      review check_9f542fa7761f_25 e = .prohibited ↔ occurred check_9f542fa7761f_25 e :=
  event_iff check_9f542fa7761f_25 e
example : tests check_9f542fa7761f_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十六条（节选）　省无线电管理机构对供需矛盾突出的无线电频段，应当采用招标、拍卖等市场运作的方式分配无线电频率资源。
正向行为及其限定核对
-/
def check_7de1530649c5_26 : Rule :=
  ⟨"省无线电管理机构对供需矛盾突出的无线电频段，", .duty, none, "采用", "招标、拍卖等市场运作的方式分配无线电频率资源"⟩
theorem rule_7de1530649c5_26 (e : Evidence) :
    review check_7de1530649c5_26 e = .fulfilled ∨ review check_7de1530649c5_26 e = .exercised ∨
      review check_7de1530649c5_26 e = .prohibited ↔ occurred check_7de1530649c5_26 e :=
  event_iff check_7de1530649c5_26 e
example : tests check_7de1530649c5_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第十六条（节选）　禁止破坏水库大坝，
禁止行为与对象同案核对
-/
def check_bd7f344690f6_16 : Rule :=
  ⟨"", .ban, none, "破坏", "水库大坝"⟩
theorem rule_bd7f344690f6_16 (e : Evidence) :
    review check_bd7f344690f6_16 e = .fulfilled ∨ review check_bd7f344690f6_16 e = .exercised ∨
      review check_bd7f344690f6_16 e = .prohibited ↔ occurred check_bd7f344690f6_16 e :=
  event_iff check_bd7f344690f6_16 e
example : tests check_bd7f344690f6_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三十二条（节选）　区人民政府可以确定特定路段、时段，
可选行为及其限定核对
-/
def check_9374027db797_32 : Rule :=
  ⟨"区人民政府", .option, none, "确定", "特定路段、时段"⟩
theorem rule_9374027db797_32 (e : Evidence) :
    review check_9374027db797_32 e = .fulfilled ∨ review check_9374027db797_32 e = .exercised ∨
      review check_9374027db797_32 e = .prohibited ↔ occurred check_9374027db797_32 e :=
  event_iff check_9374027db797_32 e
example : tests check_9374027db797_32 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三十七条（节选）　物业服务企业和社区组织应当加强居住区内装饰、装修等行为的管理，
正向行为及其限定核对
-/
def check_9374027db797_37 : Rule :=
  ⟨"物业服务企业和社区组织", .duty, none, "加强", "居住区内装饰、装修等行为的管理"⟩
theorem rule_9374027db797_37 (e : Evidence) :
    review check_9374027db797_37 e = .fulfilled ∨ review check_9374027db797_37 e = .exercised ∨
      review check_9374027db797_37 e = .prohibited ↔ occurred check_9374027db797_37 e :=
  event_iff check_9374027db797_37 e
example : tests check_9374027db797_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十条（节选）　从事车辆清洗、修理以及废品收购和废弃物接纳作业的单位和个人，应当保持工作场所周围环境卫生整洁，
正向行为及其限定核对
-/
def check_1b5e79f708cb_30 : Rule :=
  ⟨"从事车辆清洗、修理以及废品收购和废弃物接纳作业的单位和个人，", .duty, none, "保持", "工作场所周围环境卫生整洁"⟩
theorem rule_1b5e79f708cb_30 (e : Evidence) :
    review check_1b5e79f708cb_30 e = .fulfilled ∨ review check_1b5e79f708cb_30 e = .exercised ∨
      review check_1b5e79f708cb_30 e = .prohibited ↔ occurred check_1b5e79f708cb_30 e :=
  event_iff check_1b5e79f708cb_30 e
example : tests check_1b5e79f708cb_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第十五条（节选）　提名可以采取单独、联名或者自我提名的方式进行，
可选行为及其限定核对
-/
def check_b17795a7fa49_15 : Rule :=
  ⟨"提名", .option, none, "采取", "单独、联名或者自我提名的方式进行"⟩
theorem rule_b17795a7fa49_15 (e : Evidence) :
    review check_b17795a7fa49_15 e = .fulfilled ∨ review check_b17795a7fa49_15 e = .exercised ∨
      review check_b17795a7fa49_15 e = .prohibited ↔ occurred check_b17795a7fa49_15 e :=
  event_iff check_b17795a7fa49_15 e
example : tests check_b17795a7fa49_15 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十条（节选）　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，
正向行为及其限定核对
-/
def check_771023c484ae_10 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", .duty, none, "确定", "档案机构或者档案工作人员"⟩
theorem rule_771023c484ae_10 (e : Evidence) :
    review check_771023c484ae_10 e = .fulfilled ∨ review check_771023c484ae_10 e = .exercised ∨
      review check_771023c484ae_10 e = .prohibited ↔ occurred check_771023c484ae_10 e :=
  event_iff check_771023c484ae_10 e
example : tests check_771023c484ae_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第四十六条（节选）　林业行政主管部门可以依法委托天然林保护工程区域内承担森林资源管护任务的国有森林管护单位行使本条例规定由县级林业行政主管部门行使的行政管理职责和行政处罚权。
可选行为及其限定核对
-/
def check_92400f06f3dc_46 : Rule :=
  ⟨"林业行政主管部门", .option, (some "依法"), "委托", "天然林保护工程区域内承担森林资源管护任务的国有森林管护单位行使本条例规定由县级林业行政主管部门行使的行政管理职责和行政处罚权"⟩
theorem rule_92400f06f3dc_46 (e : Evidence) :
    review check_92400f06f3dc_46 e = .fulfilled ∨ review check_92400f06f3dc_46 e = .exercised ∨
      review check_92400f06f3dc_46 e = .prohibited ↔ occurred check_92400f06f3dc_46 e :=
  event_iff check_92400f06f3dc_46 e
example : tests check_92400f06f3dc_46 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第六条（节选）　文化、新闻出版、广播电视等部门应当做好殡葬改革宣传教育工作。
正向行为及其限定核对
-/
def check_4491ad461c80_6 : Rule :=
  ⟨"文化、新闻出版、广播电视等部门", .duty, none, "做好", "殡葬改革宣传教育工作"⟩
theorem rule_4491ad461c80_6 (e : Evidence) :
    review check_4491ad461c80_6 e = .fulfilled ∨ review check_4491ad461c80_6 e = .exercised ∨
      review check_4491ad461c80_6 e = .prohibited ↔ occurred check_4491ad461c80_6 e :=
  event_iff check_4491ad461c80_6 e
example : tests check_4491ad461c80_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第五条（节选）　民族乡应当保证宪法、法律和法规在本乡的遵守执行，
正向行为及其限定核对
-/
def check_31b103bfedbe_5 : Rule :=
  ⟨"民族乡", .duty, none, "保证", "宪法、法律和法规在本乡的遵守执行"⟩
theorem rule_31b103bfedbe_5 (e : Evidence) :
    review check_31b103bfedbe_5 e = .fulfilled ∨ review check_31b103bfedbe_5 e = .exercised ∨
      review check_31b103bfedbe_5 e = .prohibited ↔ occurred check_31b103bfedbe_5 e :=
  event_iff check_31b103bfedbe_5 e
example : tests check_31b103bfedbe_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第二十条（节选）　各级气象台（站）应当提高灾害性天气的监测、预报水平和服务质量，
正向行为及其限定核对
-/
def check_c062fce615cc_20 : Rule :=
  ⟨"各级气象台（站）", .duty, none, "提高", "灾害性天气的监测、预报水平和服务质量"⟩
theorem rule_c062fce615cc_20 (e : Evidence) :
    review check_c062fce615cc_20 e = .fulfilled ∨ review check_c062fce615cc_20 e = .exercised ∨
      review check_c062fce615cc_20 e = .prohibited ↔ occurred check_c062fce615cc_20 e :=
  event_iff check_c062fce615cc_20 e
example : tests check_c062fce615cc_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第十二条（节选）　大中型水利工程和小型水库应当确定工程管理单位。
正向行为及其限定核对
-/
def check_9b95c1a0a03f_12 : Rule :=
  ⟨"大中型水利工程和小型水库", .duty, none, "确定", "工程管理单位"⟩
theorem rule_9b95c1a0a03f_12 (e : Evidence) :
    review check_9b95c1a0a03f_12 e = .fulfilled ∨ review check_9b95c1a0a03f_12 e = .exercised ∨
      review check_9b95c1a0a03f_12 e = .prohibited ↔ occurred check_9b95c1a0a03f_12 e :=
  event_iff check_9b95c1a0a03f_12 e
example : tests check_9b95c1a0a03f_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第十六条（节选）　旅游观光项目应当符合泸沽湖保护相关规划的要求，
正向行为及其限定核对
-/
def check_73344a18beca_16 : Rule :=
  ⟨"旅游观光项目", .duty, none, "符合", "泸沽湖保护相关规划的要求"⟩
theorem rule_73344a18beca_16 (e : Evidence) :
    review check_73344a18beca_16 e = .fulfilled ∨ review check_73344a18beca_16 e = .exercised ∨
      review check_73344a18beca_16 e = .prohibited ↔ occurred check_73344a18beca_16 e :=
  event_iff check_73344a18beca_16 e
example : tests check_73344a18beca_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五十九条（节选）　省、市、县人民政府及其有关部门在湖泊保护治理工作中，应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，
正向行为及其限定核对
-/
def check_73344a18beca_59 : Rule :=
  ⟨"省、市、县人民政府及其有关部门在湖泊保护治理工作中，", .duty, (some "自觉"), "接受", "生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督"⟩
theorem rule_73344a18beca_59 (e : Evidence) :
    review check_73344a18beca_59 e = .fulfilled ∨ review check_73344a18beca_59 e = .exercised ∨
      review check_73344a18beca_59 e = .prohibited ↔ occurred check_73344a18beca_59 e :=
  event_iff check_73344a18beca_59 e
example : tests check_73344a18beca_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第五条（节选）　在本省行政区域内从事测绘活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_b472300564e1_5 : Rule :=
  ⟨"在本省行政区域内从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_b472300564e1_5 (e : Evidence) :
    review check_b472300564e1_5 e = .fulfilled ∨ review check_b472300564e1_5 e = .exercised ∨
      review check_b472300564e1_5 e = .prohibited ↔ occurred check_b472300564e1_5 e :=
  event_iff check_b472300564e1_5 e
example : tests check_b472300564e1_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第十三条（节选）　经营者提供的奖品、赠品、免费服务应当保证质量和安全，
正向行为及其限定核对
-/
def check_213c6e873c81_13 : Rule :=
  ⟨"经营者提供的奖品、赠品、免费服务", .duty, none, "保证", "质量和安全"⟩
theorem rule_213c6e873c81_13 (e : Evidence) :
    review check_213c6e873c81_13 e = .fulfilled ∨ review check_213c6e873c81_13 e = .exercised ∨
      review check_213c6e873c81_13 e = .prohibited ↔ occurred check_213c6e873c81_13 e :=
  event_iff check_213c6e873c81_13 e
example : tests check_213c6e873c81_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第三十二条（节选）　接受燃气经营企业委托提供燃气专项服务的企业，应当具备满足该项服务的设备设施、管理制度，
正向行为及其限定核对
-/
def check_945afbc0a546_32 : Rule :=
  ⟨"接受燃气经营企业委托提供燃气专项服务的企业，", .duty, none, "具备", "满足该项服务的设备设施、管理制度"⟩
theorem rule_945afbc0a546_32 (e : Evidence) :
    review check_945afbc0a546_32 e = .fulfilled ∨ review check_945afbc0a546_32 e = .exercised ∨
      review check_945afbc0a546_32 e = .prohibited ↔ occurred check_945afbc0a546_32 e :=
  event_iff check_945afbc0a546_32 e
example : tests check_945afbc0a546_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第四十二条（节选）　从事燃气燃烧器具安装、维修的单位应当依法取得燃气燃烧器具安装维修资质；
正向行为及其限定核对
-/
def check_945afbc0a546_42 : Rule :=
  ⟨"从事燃气燃烧器具安装、维修的单位", .duty, (some "依法"), "取得", "燃气燃烧器具安装维修资质"⟩
theorem rule_945afbc0a546_42 (e : Evidence) :
    review check_945afbc0a546_42 e = .fulfilled ∨ review check_945afbc0a546_42 e = .exercised ∨
      review check_945afbc0a546_42 e = .prohibited ↔ occurred check_945afbc0a546_42 e :=
  event_iff check_945afbc0a546_42 e
example : tests check_945afbc0a546_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第六条（节选）　城市管理中涉及社会公众重大利益的事项，市、区人民政府及有关部门应当采取论证会、听证会或者其他方式征求专家和公众的意见。
正向行为及其限定核对
-/
def check_b9e686adc1df_6 : Rule :=
  ⟨"城市管理中涉及社会公众重大利益的事项，市、区人民政府及有关部门", .duty, none, "采取", "论证会、听证会或者其他方式征求专家和公众的意见"⟩
theorem rule_b9e686adc1df_6 (e : Evidence) :
    review check_b9e686adc1df_6 e = .fulfilled ∨ review check_b9e686adc1df_6 e = .exercised ∨
      review check_b9e686adc1df_6 e = .prohibited ↔ occurred check_b9e686adc1df_6 e :=
  event_iff check_b9e686adc1df_6 e
example : tests check_b9e686adc1df_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第三十六条（节选）　设施产权人应当配合审批或者核准部门排除妨碍。
正向行为及其限定核对
-/
def check_b5cedd6ce132_36 : Rule :=
  ⟨"设施产权人", .duty, none, "配合", "审批或者核准部门排除妨碍"⟩
theorem rule_b5cedd6ce132_36 (e : Evidence) :
    review check_b5cedd6ce132_36 e = .fulfilled ∨ review check_b5cedd6ce132_36 e = .exercised ∨
      review check_b5cedd6ce132_36 e = .prohibited ↔ occurred check_b5cedd6ce132_36 e :=
  event_iff check_b5cedd6ce132_36 e
example : tests check_b5cedd6ce132_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四十九条（节选）　各级人民政府及其部门、人民法院、人民检察院以及有关人民团体、基层群众性自治组织、其他组织开展矛盾纠纷多元化解工作应当自觉接受社会监督。
正向行为及其限定核对
-/
def check_107e7062defb_49 : Rule :=
  ⟨"各级人民政府及其部门、人民法院、人民检察院以及有关人民团体、基层群众性自治组织、其他组织开展矛盾纠纷多元化解工作", .duty, (some "自觉"), "接受", "社会监督"⟩
theorem rule_107e7062defb_49 (e : Evidence) :
    review check_107e7062defb_49 e = .fulfilled ∨ review check_107e7062defb_49 e = .exercised ∨
      review check_107e7062defb_49 e = .prohibited ↔ occurred check_107e7062defb_49 e :=
  event_iff check_107e7062defb_49 e
example : tests check_107e7062defb_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第四条（节选）　符合本条例第三条规定的缴费单位和缴费个人应当依法参加社会保险，
正向行为及其限定核对
-/
def check_86cf78450574_4 : Rule :=
  ⟨"符合本条例第三条规定的缴费单位和缴费个人", .duty, (some "依法"), "参加", "社会保险"⟩
theorem rule_86cf78450574_4 (e : Evidence) :
    review check_86cf78450574_4 e = .fulfilled ∨ review check_86cf78450574_4 e = .exercised ∨
      review check_86cf78450574_4 e = .prohibited ↔ occurred check_86cf78450574_4 e :=
  event_iff check_86cf78450574_4 e
example : tests check_86cf78450574_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十二条（节选）　各级人民政府的民族事务、宗教部门应当做好民族、宗教政策的宣传教育工作；
正向行为及其限定核对
-/
def check_7782c8f83ee5_12 : Rule :=
  ⟨"各级人民政府的民族事务、宗教部门", .duty, none, "做好", "民族、宗教政策的宣传教育工作"⟩
theorem rule_7782c8f83ee5_12 (e : Evidence) :
    review check_7782c8f83ee5_12 e = .fulfilled ∨ review check_7782c8f83ee5_12 e = .exercised ∨
      review check_7782c8f83ee5_12 e = .prohibited ↔ occurred check_7782c8f83ee5_12 e :=
  event_iff check_7782c8f83ee5_12 e
example : tests check_7782c8f83ee5_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十四条（节选）　各级人民政府的教育部门和各类学校应当做好学生的思想品德教育和法制教育工作，
正向行为及其限定核对
-/
def check_7782c8f83ee5_14 : Rule :=
  ⟨"各级人民政府的教育部门和各类学校", .duty, none, "做好", "学生的思想品德教育和法制教育工作"⟩
theorem rule_7782c8f83ee5_14 (e : Evidence) :
    review check_7782c8f83ee5_14 e = .fulfilled ∨ review check_7782c8f83ee5_14 e = .exercised ∨
      review check_7782c8f83ee5_14 e = .prohibited ↔ occurred check_7782c8f83ee5_14 e :=
  event_iff check_7782c8f83ee5_14 e
example : tests check_7782c8f83ee5_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第十八条（节选）　自治州、自治县应当使用国家通用语言文字和当地少数民族语言文字开展禁毒宣传，
正向行为及其限定核对
-/
def check_0b7bf317dc4a_18 : Rule :=
  ⟨"自治州、自治县", .duty, none, "使用", "国家通用语言文字和当地少数民族语言文字开展禁毒宣传"⟩
theorem rule_0b7bf317dc4a_18 (e : Evidence) :
    review check_0b7bf317dc4a_18 e = .fulfilled ∨ review check_0b7bf317dc4a_18 e = .exercised ∨
      review check_0b7bf317dc4a_18 e = .prohibited ↔ occurred check_0b7bf317dc4a_18 e :=
  event_iff check_0b7bf317dc4a_18 e
example : tests check_0b7bf317dc4a_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第三条（节选）　国家机关、企业事业单位、社会团体、民办非企业应当尊重劳动、尊重知识、尊重人才、尊重创造，
正向行为及其限定核对
-/
def check_44be6c3b5df0_3 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、民办非企业", .duty, none, "尊重", "劳动、尊重知识、尊重人才、尊重创造"⟩
theorem rule_44be6c3b5df0_3 (e : Evidence) :
    review check_44be6c3b5df0_3 e = .fulfilled ∨ review check_44be6c3b5df0_3 e = .exercised ∨
      review check_44be6c3b5df0_3 e = .prohibited ↔ occurred check_44be6c3b5df0_3 e :=
  event_iff check_44be6c3b5df0_3 e
example : tests check_44be6c3b5df0_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十一条（节选）　生态保护缓冲区禁止扩大建设规模和村庄建设用地规模。
禁止行为与对象同案核对
-/
def check_aa0082819e1f_21 : Rule :=
  ⟨"生态保护缓冲区", .ban, none, "扩大", "建设规模和村庄建设用地规模"⟩
theorem rule_aa0082819e1f_21 (e : Evidence) :
    review check_aa0082819e1f_21 e = .fulfilled ∨ review check_aa0082819e1f_21 e = .exercised ∨
      review check_aa0082819e1f_21 e = .prohibited ↔ occurred check_aa0082819e1f_21 e :=
  event_iff check_aa0082819e1f_21 e
example : tests check_aa0082819e1f_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第五十三条（节选）　绿色发展区应当优化种植业结构，
正向行为及其限定核对
-/
def check_aa0082819e1f_53 : Rule :=
  ⟨"绿色发展区", .duty, none, "优化", "种植业结构"⟩
theorem rule_aa0082819e1f_53 (e : Evidence) :
    review check_aa0082819e1f_53 e = .fulfilled ∨ review check_aa0082819e1f_53 e = .exercised ∨
      review check_aa0082819e1f_53 e = .prohibited ↔ occurred check_aa0082819e1f_53 e :=
  event_iff check_aa0082819e1f_53 e
example : tests check_aa0082819e1f_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第十七条（节选）　考评人员在履行职务时应当实行回避制度。
正向行为及其限定核对
-/
def check_e4a7f96d9fec_17 : Rule :=
  ⟨"考评人员在履行职务时", .duty, none, "实行", "回避制度"⟩
theorem rule_e4a7f96d9fec_17 (e : Evidence) :
    review check_e4a7f96d9fec_17 e = .fulfilled ∨ review check_e4a7f96d9fec_17 e = .exercised ∨
      review check_e4a7f96d9fec_17 e = .prohibited ↔ occurred check_e4a7f96d9fec_17 e :=
  event_iff check_e4a7f96d9fec_17 e
example : tests check_e4a7f96d9fec_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第三条（节选）　实施职业教育必须贯彻国家教育方针，
正向行为及其限定核对
-/
def check_89cfef37425b_3 : Rule :=
  ⟨"实施职业教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_89cfef37425b_3 (e : Evidence) :
    review check_89cfef37425b_3 e = .fulfilled ∨ review check_89cfef37425b_3 e = .exercised ∨
      review check_89cfef37425b_3 e = .prohibited ↔ occurred check_89cfef37425b_3 e :=
  event_iff check_89cfef37425b_3 e
example : tests check_89cfef37425b_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第二十二条（节选）　职业学校、职业培训机构应当实行产教结合，
正向行为及其限定核对
-/
def check_89cfef37425b_22 : Rule :=
  ⟨"职业学校、职业培训机构", .duty, none, "实行", "产教结合"⟩
theorem rule_89cfef37425b_22 (e : Evidence) :
    review check_89cfef37425b_22 e = .fulfilled ∨ review check_89cfef37425b_22 e = .exercised ∨
      review check_89cfef37425b_22 e = .prohibited ↔ occurred check_89cfef37425b_22 e :=
  event_iff check_89cfef37425b_22 e
example : tests check_89cfef37425b_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第九条（节选）　建立劳动人事关系应当订立劳动人事合同。
正向行为及其限定核对
-/
def check_64f566872831_9 : Rule :=
  ⟨"建立劳动人事关系", .duty, none, "订立", "劳动人事合同"⟩
theorem rule_64f566872831_9 (e : Evidence) :
    review check_64f566872831_9 e = .fulfilled ∨ review check_64f566872831_9 e = .exercised ∨
      review check_64f566872831_9 e = .prohibited ↔ occurred check_64f566872831_9 e :=
  event_iff check_64f566872831_9 e
example : tests check_64f566872831_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第三十五条（节选）　在赤水河流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行生态环境影响评价，
正向行为及其限定核对
-/
def check_b8ffb56a6d1d_35 : Rule :=
  ⟨"在赤水河流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，", .duty, (some "依法"), "进行", "生态环境影响评价"⟩
theorem rule_b8ffb56a6d1d_35 (e : Evidence) :
    review check_b8ffb56a6d1d_35 e = .fulfilled ∨ review check_b8ffb56a6d1d_35 e = .exercised ∨
      review check_b8ffb56a6d1d_35 e = .prohibited ↔ occurred check_b8ffb56a6d1d_35 e :=
  event_iff check_b8ffb56a6d1d_35 e
example : tests check_b8ffb56a6d1d_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第十六条（节选）　在道路上学习驾驶的学员，应当依法取得机动车驾驶技能准考证明。
正向行为及其限定核对
-/
def check_3448b42a8954_16 : Rule :=
  ⟨"在道路上学习驾驶的学员，", .duty, (some "依法"), "取得", "机动车驾驶技能准考证明"⟩
theorem rule_3448b42a8954_16 (e : Evidence) :
    review check_3448b42a8954_16 e = .fulfilled ∨ review check_3448b42a8954_16 e = .exercised ∨
      review check_3448b42a8954_16 e = .prohibited ↔ occurred check_3448b42a8954_16 e :=
  event_iff check_3448b42a8954_16 e
example : tests check_3448b42a8954_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第四十一条（节选）　信封、明信片、信报箱和包装箱等邮政用品用具的生产，应当符合国家或者行业标准，
正向行为及其限定核对
-/
def check_5332dcce0624_41 : Rule :=
  ⟨"信封、明信片、信报箱和包装箱等邮政用品用具的生产，", .duty, none, "符合", "国家或者行业标准"⟩
theorem rule_5332dcce0624_41 (e : Evidence) :
    review check_5332dcce0624_41 e = .fulfilled ∨ review check_5332dcce0624_41 e = .exercised ∨
      review check_5332dcce0624_41 e = .prohibited ↔ occurred check_5332dcce0624_41 e :=
  event_iff check_5332dcce0624_41 e
example : tests check_5332dcce0624_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第十九条（节选）　入湖河道保护治理应当服从国土空间规划、流域综合规划和有关专项规划，
正向行为及其限定核对
-/
def check_4579c6346962_19 : Rule :=
  ⟨"入湖河道保护治理", .duty, none, "服从", "国土空间规划、流域综合规划和有关专项规划"⟩
theorem rule_4579c6346962_19 (e : Evidence) :
    review check_4579c6346962_19 e = .fulfilled ∨ review check_4579c6346962_19 e = .exercised ∨
      review check_4579c6346962_19 e = .prohibited ↔ occurred check_4579c6346962_19 e :=
  event_iff check_4579c6346962_19 e
example : tests check_4579c6346962_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第二十六条（节选）　建设工程抗震设防应当纳入基本建设审批程序。
正向行为及其限定核对
-/
def check_d4cbab675a47_26 : Rule :=
  ⟨"建设工程抗震设防", .duty, none, "纳入", "基本建设审批程序"⟩
theorem rule_d4cbab675a47_26 (e : Evidence) :
    review check_d4cbab675a47_26 e = .fulfilled ∨ review check_d4cbab675a47_26 e = .exercised ∨
      review check_d4cbab675a47_26 e = .prohibited ↔ occurred check_d4cbab675a47_26 e :=
  event_iff check_d4cbab675a47_26 e
example : tests check_d4cbab675a47_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第五十六条（节选）　阳宗海保护区应当提高用水效率，
正向行为及其限定核对
-/
def check_a6c1c93fcfac_56 : Rule :=
  ⟨"阳宗海保护区", .duty, none, "提高", "用水效率"⟩
theorem rule_a6c1c93fcfac_56 (e : Evidence) :
    review check_a6c1c93fcfac_56 e = .fulfilled ∨ review check_a6c1c93fcfac_56 e = .exercised ∨
      review check_a6c1c93fcfac_56 e = .prohibited ↔ occurred check_a6c1c93fcfac_56 e :=
  event_iff check_a6c1c93fcfac_56 e
example : tests check_a6c1c93fcfac_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第三十七条（节选）　非物质文化遗产保护机构可以依法接受组织或者个人捐赠资金、资料和实物，
可选行为及其限定核对
-/
def check_f5ea3bef7e3b_37 : Rule :=
  ⟨"非物质文化遗产保护机构", .option, (some "依法"), "接受", "组织或者个人捐赠资金、资料和实物"⟩
theorem rule_f5ea3bef7e3b_37 (e : Evidence) :
    review check_f5ea3bef7e3b_37 e = .fulfilled ∨ review check_f5ea3bef7e3b_37 e = .exercised ∨
      review check_f5ea3bef7e3b_37 e = .prohibited ↔ occurred check_f5ea3bef7e3b_37 e :=
  event_iff check_f5ea3bef7e3b_37 e
example : tests check_f5ea3bef7e3b_37 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第四条（节选）　非税收入是财政收入的重要组成部分，应当纳入财政预算管理。
正向行为及其限定核对
-/
def check_177328e32259_4 : Rule :=
  ⟨"非税收入是财政收入的重要组成部分，", .duty, none, "纳入", "财政预算管理"⟩
theorem rule_177328e32259_4 (e : Evidence) :
    review check_177328e32259_4 e = .fulfilled ∨ review check_177328e32259_4 e = .exercised ∨
      review check_177328e32259_4 e = .prohibited ↔ occurred check_177328e32259_4 e :=
  event_iff check_177328e32259_4 e
example : tests check_177328e32259_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十八条（节选）　符合风景名胜区规划的经营性建设项目用地，应当依法采用招标、拍卖、挂牌的方式出让。
正向行为及其限定核对
-/
def check_4527826d65d0_18 : Rule :=
  ⟨"符合风景名胜区规划的经营性建设项目用地，", .duty, (some "依法"), "采用", "招标、拍卖、挂牌的方式出让"⟩
theorem rule_4527826d65d0_18 (e : Evidence) :
    review check_4527826d65d0_18 e = .fulfilled ∨ review check_4527826d65d0_18 e = .exercised ∨
      review check_4527826d65d0_18 e = .prohibited ↔ occurred check_4527826d65d0_18 e :=
  event_iff check_4527826d65d0_18 e
example : tests check_4527826d65d0_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第三十条（节选）　风景名胜区内的单位、居民和进入风景名胜区的游客，应当服从风景名胜区管理机构的管理，
正向行为及其限定核对
-/
def check_4527826d65d0_30 : Rule :=
  ⟨"风景名胜区内的单位、居民和进入风景名胜区的游客，", .duty, none, "服从", "风景名胜区管理机构的管理"⟩
theorem rule_4527826d65d0_30 (e : Evidence) :
    review check_4527826d65d0_30 e = .fulfilled ∨ review check_4527826d65d0_30 e = .exercised ∨
      review check_4527826d65d0_30 e = .prohibited ↔ occurred check_4527826d65d0_30 e :=
  event_iff check_4527826d65d0_30 e
example : tests check_4527826d65d0_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第三十一条（节选）　在风景名胜区内的单位，所排废水应当进行污水处理，
正向行为及其限定核对
-/
def check_4527826d65d0_31 : Rule :=
  ⟨"在风景名胜区内的单位，所排废水", .duty, none, "进行", "污水处理"⟩
theorem rule_4527826d65d0_31 (e : Evidence) :
    review check_4527826d65d0_31 e = .fulfilled ∨ review check_4527826d65d0_31 e = .exercised ∨
      review check_4527826d65d0_31 e = .prohibited ↔ occurred check_4527826d65d0_31 e :=
  event_iff check_4527826d65d0_31 e
example : tests check_4527826d65d0_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
