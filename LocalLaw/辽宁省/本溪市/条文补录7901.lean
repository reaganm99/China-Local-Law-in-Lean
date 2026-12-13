import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二条（节选）　本条例所称山体，是指符合下列条件之一的自然山脉和丘陵：（一）体现城市自然生态特征、展现城市特点和塑造城市景观；（二）具有防洪排涝、饮用水水源保护、生态保护等功能；（三）其他具有特殊生态、经济、社会和文化价值需要保护的。
择一事由和适用性核对
-/
def check_3672ba66ac04_2 : Rule :=
  ⟨"本条例所称山体，是指符合下列条件之一的自然山脉和丘陵：", .trigger, "体现城市自然生态特征、展现城市特点和塑造城市景观", "具有防洪排涝、饮用水水源保护、生态保护等功能", ["其他具有特殊生态、经济、社会和文化价值需要保护的"]⟩
theorem rule_3672ba66ac04_2 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3672ba66ac04_2 s xs = hit check_3672ba66ac04_2.mode ↔
      s = .yes ∧ xs.length = count check_3672ba66ac04_2 ∧ witness check_3672ba66ac04_2.mode ∈ xs :=
  hit_iff check_3672ba66ac04_2 s xs
example : tests check_3672ba66ac04_2 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第三十一条（节选）　房屋室内装饰装修活动中发生争议的，可以通过以下途径解决：（一）向市房产行政主管部门投诉；（二）装饰装修合同中有仲裁约定的，按约定申请仲裁；（三）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_41179af19f2f_31 : Rule :=
  ⟨"房屋室内装饰装修活动中发生争议的，可以通过以下途径解决：", .option, "向市房产行政主管部门投诉", "装饰装修合同中有仲裁约定的，按约定申请仲裁", ["向人民法院提起诉讼"]⟩
theorem rule_41179af19f2f_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_41179af19f2f_31 s xs = hit check_41179af19f2f_31.mode ↔
      s = .yes ∧ xs.length = count check_41179af19f2f_31 ∧ witness check_41179af19f2f_31.mode ∈ xs :=
  hit_iff check_41179af19f2f_31 s xs
example : tests check_41179af19f2f_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十七条（节选）　在城镇举办丧事，还应遵守下列规定：（一）禁止在户外搭灵棚、设灵堂；（二）禁止高音播放或者吹奏祭奠乐曲；（三）禁止在城区内焚烧花圈、遗物等。
逐项履行和适用性核对
-/
def check_8e4aec44149c_27 : Rule :=
  ⟨"在城镇举办丧事，还应遵守下列规定：", .joint, "禁止在户外搭灵棚、设灵堂", "禁止高音播放或者吹奏祭奠乐曲", ["禁止在城区内焚烧花圈、遗物等"]⟩
theorem rule_8e4aec44149c_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8e4aec44149c_27 s xs = hit check_8e4aec44149c_27.mode ↔
      s = .yes ∧ xs.length = count check_8e4aec44149c_27 ∧ witness check_8e4aec44149c_27.mode ∈ xs :=
  hit_iff check_8e4aec44149c_27 s xs
example : tests check_8e4aec44149c_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第三十七条（节选）　殡仪服务单位应当公布办事制度，规范服务人员职业行为，并遵守下列规定：（一）殡仪服务单位应当按照同丧事承办人约定的时间、地点接运遗体；（二）殡仪服务人员不得刁难丧户；（三）禁止向丧户索要或收受钱物；（四）严格遵守收费项目和收费标准；（五）未经丧事承办人同意，不得增加收费服务项目；（六）禁止从事封建迷信活动。
逐项履行和适用性核对
-/
def check_8e4aec44149c_37 : Rule :=
  ⟨"殡仪服务单位应当公布办事制度，规范服务人员职业行为，并遵守下列规定：", .joint, "殡仪服务单位应当按照同丧事承办人约定的时间、地点接运遗体", "殡仪服务人员不得刁难丧户", ["禁止向丧户索要或收受钱物",
   "严格遵守收费项目和收费标准",
   "未经丧事承办人同意，不得增加收费服务项目",
   "禁止从事封建迷信活动"]⟩
theorem rule_8e4aec44149c_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8e4aec44149c_37 s xs = hit check_8e4aec44149c_37.mode ↔
      s = .yes ∧ xs.length = count check_8e4aec44149c_37 ∧ witness check_8e4aec44149c_37.mode ∈ xs :=
  hit_iff check_8e4aec44149c_37 s xs
example : tests check_8e4aec44149c_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第二十条（节选）　符合下列条件之一的，应当召开首次业主大会：（一）业主已入住面积的比例达到50%以上；（二）业主已入住户数的比例达到50%以上。
择一事由和适用性核对
-/
def check_aebbb4524b01_20 : Rule :=
  ⟨"符合下列条件之一的，应当召开首次业主大会：", .trigger, "业主已入住面积的比例达到50%以上", "业主已入住户数的比例达到50%以上", []⟩
theorem rule_aebbb4524b01_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_aebbb4524b01_20 s xs = hit check_aebbb4524b01_20.mode ↔
      s = .yes ∧ xs.length = count check_aebbb4524b01_20 ∧ witness check_aebbb4524b01_20.mode ∈ xs :=
  hit_iff check_aebbb4524b01_20 s xs
example : tests check_aebbb4524b01_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
