import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第四十六条（节选）　本市国家机关、事业组织、社会团体和与之建立劳动合同关系的劳动者，民办非企业单位和与之形成劳动关系的劳动者，工资支付办法参照本条例执行。
参照执行与事项核对
-/
def check_6a04c9e59538_46 : Rule :=
  ⟨none, "本市国家机关、事业组织、社会团体和与之建立劳动合同关系的劳动者，民办非企业单位和与之形成劳动关系的劳动者，工资支付办法", .byReference, "本条例执行", false⟩
theorem rule_6a04c9e59538_46 (e : Evidence) :
    review check_6a04c9e59538_46 e = expected check_6a04c9e59538_46 ↔ applies check_6a04c9e59538_46 e :=
  conclusion_iff check_6a04c9e59538_46 e
example : tests check_6a04c9e59538_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第二条（节选）　本条例适用于对本市行政区域内的农村集体经济组织、村民委员会、独立核算的村民小组等农村集体的财务审计。
直接适用与事项核对
-/
def check_3e68379f5f17_2 : Rule :=
  ⟨none, "对本市行政区域内的农村集体经济组织、村民委员会、独立核算的村民小组等农村集体的财务审计", .direct, "本条例", false⟩
theorem rule_3e68379f5f17_2 (e : Evidence) :
    review check_3e68379f5f17_2 e = expected check_3e68379f5f17_2 ↔ applies check_3e68379f5f17_2 e :=
  conclusion_iff check_3e68379f5f17_2 e
example : tests check_3e68379f5f17_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第三十二条（节选）　香港、澳门同胞及外籍华人在本市行政区域内捐赠兴办公益事业，参照本条例执行。
参照执行与事项核对
-/
def check_0d49b7259674_32 : Rule :=
  ⟨none, "香港、澳门同胞及外籍华人在本市行政区域内捐赠兴办公益事业", .byReference, "本条例执行", false⟩
theorem rule_0d49b7259674_32 (e : Evidence) :
    review check_0d49b7259674_32 e = expected check_0d49b7259674_32 ↔ applies check_0d49b7259674_32 e :=
  conclusion_iff check_0d49b7259674_32 e
example : tests check_0d49b7259674_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第二十七条（节选）　外籍华人、长期居留在国外的中国公民在本市的眷属的权益，可以参照本条例执行。
可选参照与事项核对
-/
def check_7d9ddf058f06_27 : Rule :=
  ⟨none, "外籍华人、长期居留在国外的中国公民在本市的眷属的权益", .optional, "本条例执行", false⟩
theorem rule_7d9ddf058f06_27 (e : Evidence) :
    review check_7d9ddf058f06_27 e = expected check_7d9ddf058f06_27 ↔ applies check_7d9ddf058f06_27 e :=
  conclusion_iff check_7d9ddf058f06_27 e
example : tests check_7d9ddf058f06_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第二十八条（节选）　华侨、外籍华人为本市引进资金技术，华侨、外籍华人在本市的私有房屋的权益，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_7d9ddf058f06_28 : Rule :=
  ⟨none, "华侨、外籍华人为本市引进资金技术，华侨、外籍华人在本市的私有房屋的权益", .byReference, "本条例的有关规定执行", true⟩
theorem rule_7d9ddf058f06_28 (e : Evidence) :
    review check_7d9ddf058f06_28 e = expected check_7d9ddf058f06_28 ↔ applies check_7d9ddf058f06_28 e :=
  conclusion_iff check_7d9ddf058f06_28 e
example : tests check_7d9ddf058f06_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二条（节选）　本条例适用于在厦门海域从事航行、停泊、作业以及其他与海上交通安全相关的活动。
直接适用与事项核对
-/
def check_476dde04e2fc_2 : Rule :=
  ⟨none, "在厦门海域从事航行、停泊、作业以及其他与海上交通安全相关的活动", .direct, "本条例", false⟩
theorem rule_476dde04e2fc_2 (e : Evidence) :
    review check_476dde04e2fc_2 e = expected check_476dde04e2fc_2 ↔ applies check_476dde04e2fc_2 e :=
  conclusion_iff check_476dde04e2fc_2 e
example : tests check_476dde04e2fc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第五十一条（节选）　业主自行管理以及未取得产权的物业的管理，参照本规定执行。
参照执行与事项核对
-/
def check_19c266686d9d_51 : Rule :=
  ⟨none, "业主自行管理以及未取得产权的物业的管理", .byReference, "本规定执行", false⟩
theorem rule_19c266686d9d_51 (e : Evidence) :
    review check_19c266686d9d_51 e = expected check_19c266686d9d_51 ↔ applies check_19c266686d9d_51 e :=
  conclusion_iff check_19c266686d9d_51 e
example : tests check_19c266686d9d_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第三条（节选）　厦门老字号的认定、保护和管理，适用本办法。
直接适用与事项核对
-/
def check_43d34c56fa59_3 : Rule :=
  ⟨none, "厦门老字号的认定、保护和管理", .direct, "本办法", false⟩
theorem rule_43d34c56fa59_3 (e : Evidence) :
    review check_43d34c56fa59_3 e = expected check_43d34c56fa59_3 ↔ applies check_43d34c56fa59_3 e :=
  conclusion_iff check_43d34c56fa59_3 e
example : tests check_43d34c56fa59_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
