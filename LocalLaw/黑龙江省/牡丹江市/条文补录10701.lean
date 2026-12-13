import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第六十条（节选）　起草地方性法规草案，应当深入开展调查研究，广泛听取各方面的意见，准确掌握实际情况，真实反映公民、法人和其他组织的利益和诉求。
主语或事项与履行记录
-/
def check_6a4070e826e5_60 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入开展调查研究，广泛听取各方面的意见，准确掌握实际情况，真实反映公民、法人和其他组织的利益和诉求"⟩
theorem rule_6a4070e826e5_60 (e : Evidence) :
    review check_6a4070e826e5_60 e = .supports ↔ e.scope check_6a4070e826e5_60.lead = .yes ∧
      e.subject check_6a4070e826e5_60.lead = .yes ∧ frameMatches check_6a4070e826e5_60 e = .yes ∧ e.excepted = .no ∧
      found check_6a4070e826e5_60 e true = true ∧ found check_6a4070e826e5_60 e false = false :=
  support_iff check_6a4070e826e5_60 e
example : tests check_6a4070e826e5_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第六十二条（节选）　地方性法规草案涉及两个以上部门权限的，市人民政府、市人民代表大会各专门委员会等提案人，应当在提出地方性法规案前做好协调工作。
前件与履行记录
-/
def check_6a4070e826e5_62 : Rule :=
  ⟨"地方性法规草案涉及两个以上部门权限的，市人民政府、市人民代表大会各专门委员会等提案人，", .condition, "应当在提出地方性法规案前做好协调工作"⟩
theorem rule_6a4070e826e5_62 (e : Evidence) :
    review check_6a4070e826e5_62 e = .supports ↔ e.scope check_6a4070e826e5_62.lead = .yes ∧
      e.subject check_6a4070e826e5_62.lead = .yes ∧ frameMatches check_6a4070e826e5_62 e = .yes ∧ e.excepted = .no ∧
      found check_6a4070e826e5_62 e true = true ∧ found check_6a4070e826e5_62 e false = false :=
  support_iff check_6a4070e826e5_62 e
example : tests check_6a4070e826e5_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第三十八条（节选）　常务委员会组成人员在全体会议、联组会议和分组会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_10f051256158_38 : Rule :=
  ⟨"常务委员会组成人员在全体会议、联组会议和分组会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_10f051256158_38 (e : Evidence) :
    review check_10f051256158_38 e = .supports ↔ e.scope check_10f051256158_38.lead = .yes ∧
      e.subject check_10f051256158_38.lead = .yes ∧ frameMatches check_10f051256158_38 e = .yes ∧ e.excepted = .no ∧
      found check_10f051256158_38 e true = true ∧ found check_10f051256158_38 e false = false :=
  support_iff check_10f051256158_38 e
example : tests check_10f051256158_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五十九条（节选）　代表在市人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_4644d65bf309_59 : Rule :=
  ⟨"代表在市人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_4644d65bf309_59 (e : Evidence) :
    review check_4644d65bf309_59 e = .supports ↔ e.scope check_4644d65bf309_59.lead = .yes ∧
      e.subject check_4644d65bf309_59.lead = .yes ∧ frameMatches check_4644d65bf309_59 e = .yes ∧ e.excepted = .no ∧
      found check_4644d65bf309_59 e true = true ∧ found check_4644d65bf309_59 e false = false :=
  support_iff check_4644d65bf309_59 e
example : tests check_4644d65bf309_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第八条（节选）　公民应当积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
主语或事项与履行记录
-/
def check_dddb7f1c173c_8 : Rule :=
  ⟨"公民", .subject, "应当积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"⟩
theorem rule_dddb7f1c173c_8 (e : Evidence) :
    review check_dddb7f1c173c_8 e = .supports ↔ e.scope check_dddb7f1c173c_8.lead = .yes ∧
      e.subject check_dddb7f1c173c_8.lead = .yes ∧ frameMatches check_dddb7f1c173c_8 e = .yes ∧ e.excepted = .no ∧
      found check_dddb7f1c173c_8 e true = true ∧ found check_dddb7f1c173c_8 e false = false :=
  support_iff check_dddb7f1c173c_8 e
set_option maxRecDepth 4096 in
example : tests check_dddb7f1c173c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第十三条（节选）　名录应当载明红色文化遗存的名称、类型、产权归属、文化内涵、历史价值、地理位置等内容。
主语或事项与履行记录
-/
def check_a2f0d393d55a_13 : Rule :=
  ⟨"名录", .subject, "应当载明红色文化遗存的名称、类型、产权归属、文化内涵、历史价值、地理位置等内容"⟩
theorem rule_a2f0d393d55a_13 (e : Evidence) :
    review check_a2f0d393d55a_13 e = .supports ↔ e.scope check_a2f0d393d55a_13.lead = .yes ∧
      e.subject check_a2f0d393d55a_13.lead = .yes ∧ frameMatches check_a2f0d393d55a_13 e = .yes ∧ e.excepted = .no ∧
      found check_a2f0d393d55a_13 e true = true ∧ found check_a2f0d393d55a_13 e false = false :=
  support_iff check_a2f0d393d55a_13 e
example : tests check_a2f0d393d55a_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
