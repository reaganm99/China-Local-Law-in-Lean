import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第十八条（节选）　用人单位经劳动和社会保障行政部门批准实行综合计算工时工作制的，在综合计算工时周期内，劳动者总实际工作时间超过总法定工作时间的部分，应当视为延长工作时间，并按照本条例第十五条第一项规定支付工资报酬；
同案两步履行核对
-/
def check_6a04c9e59538_18 : Rule :=
  ⟨"用人单位经劳动和社会保障行政部门批准实行综合计算工时工作制的，在综合计算工时周期内，劳动者总实际工作时间超过总法定工作时间的部分，应当", "视为延长工作时间", "并", "按照本条例第十五条第一项规定支付工资报酬", .must⟩
theorem rule_6a04c9e59538_18 (e : Evidence) :
    review check_6a04c9e59538_18 e = .met ↔ complete check_6a04c9e59538_18 e :=
  met_iff check_6a04c9e59538_18 e
example : tests check_6a04c9e59538_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三十二条（节选）　基层工会发现本单位有本条例第二十八条规定的违法行为之一的，应当及时提出意见，并向劳动和社会保障行政部门和上级工会报告。
同案两步履行核对
-/
def check_6a04c9e59538_32 : Rule :=
  ⟨"基层工会发现本单位有本条例第二十八条规定的违法行为之一的，应当", "及时提出意见", "并", "向劳动和社会保障行政部门和上级工会报告", .must⟩
theorem rule_6a04c9e59538_32 (e : Evidence) :
    review check_6a04c9e59538_32 e = .met ↔ complete check_6a04c9e59538_32 e :=
  met_iff check_6a04c9e59538_32 e
example : tests check_6a04c9e59538_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第四条（节选）　农业行政主管部门和农村审计机构开展农村集体财务审计，应当指导、帮助农村集体建立健全财务管理制度，支持村务监督小组和村民对农村集体财务进行监督。
并列行动分别核对
-/
def check_3e68379f5f17_4 : Rule :=
  ⟨"农业行政主管部门和农村审计机构开展农村集体财务审计，应当", "指导、帮助农村集体建立健全财务管理制度", "", "支持村务监督小组和村民对农村集体财务进行监督", .must⟩
theorem rule_3e68379f5f17_4 (e : Evidence) :
    review check_3e68379f5f17_4 e = .met ↔ complete check_3e68379f5f17_4 e :=
  met_iff check_3e68379f5f17_4 e
example : tests check_3e68379f5f17_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十六条（节选）　对捐赠人捐资设立基金会或者向有关基金会捐资的，该基金会应当依法定期进行审计，并向市侨务行政主管部门报告基金的管理使用情况。
同案两步履行核对
-/
def check_0d49b7259674_26 : Rule :=
  ⟨"对捐赠人捐资设立基金会或者向有关基金会捐资的，该基金会应当", "依法定期进行审计", "并", "向市侨务行政主管部门报告基金的管理使用情况", .must⟩
theorem rule_0d49b7259674_26 (e : Evidence) :
    review check_0d49b7259674_26 e = .met ↔ complete check_0d49b7259674_26 e :=
  met_iff check_0d49b7259674_26 e
example : tests check_0d49b7259674_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第八条（节选）　市容环境卫生行政主管部门、城市管理行政执法部门应当建立相关制度，依法及时处理有关投诉和举报。
并列行动分别核对
-/
def check_d60bbb56fa37_8 : Rule :=
  ⟨"市容环境卫生行政主管部门、城市管理行政执法部门应当", "建立相关制度", "", "依法及时处理有关投诉和举报", .must⟩
theorem rule_d60bbb56fa37_8 (e : Evidence) :
    review check_d60bbb56fa37_8 e = .met ↔ complete check_d60bbb56fa37_8 e :=
  met_iff check_d60bbb56fa37_8 e
example : tests check_d60bbb56fa37_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第四十五条（节选）　新建、改建、扩建的城市道路照明设施必须符合有关设计安装规程规定，并积极采用新光源、新技术、新设备。
同案两步履行核对
-/
def check_18b1a9e58074_45 : Rule :=
  ⟨"新建、改建、扩建的城市道路照明设施必须", "符合有关设计安装规程规定", "并", "积极采用新光源、新技术、新设备", .must⟩
theorem rule_18b1a9e58074_45 (e : Evidence) :
    review check_18b1a9e58074_45 e = .met ↔ complete check_18b1a9e58074_45 e :=
  met_iff check_18b1a9e58074_45 e
example : tests check_18b1a9e58074_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第十八条（节选）　归侨、侨眷要求翻建合法所有的祖屋，要求在依法拥有使用权的庭院地及经土地房产管理部门核定的宅基地上新建或者扩建房屋自用的，在符合城乡建设规划的前提下，不受有无本市常住户口的限制，土地、规划、建设等部门应当予及时办理用地建房手续，并在建筑面积上适当照顾。
同案两步履行核对
-/
def check_7d9ddf058f06_18 : Rule :=
  ⟨"归侨、侨眷要求翻建合法所有的祖屋，要求在依法拥有使用权的庭院地及经土地房产管理部门核定的宅基地上新建或者扩建房屋自用的，在符合城乡建设规划的前提下，不受有无本市常住户口的限制，土地、规划、建设等部门应当", "予及时办理用地建房手续", "并", "在建筑面积上适当照顾", .must⟩
theorem rule_7d9ddf058f06_18 (e : Evidence) :
    review check_7d9ddf058f06_18 e = .met ↔ complete check_7d9ddf058f06_18 e :=
  met_iff check_7d9ddf058f06_18 e
example : tests check_7d9ddf058f06_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第十五条（节选）　申请人以及相关单位或者个人应当接受调查，如实提供有关情况。
并列行动分别核对
-/
def check_1ae0a8d58382_15 : Rule :=
  ⟨"申请人以及相关单位或者个人应当", "接受调查", "", "如实提供有关情况", .must⟩
theorem rule_1ae0a8d58382_15 (e : Evidence) :
    review check_1ae0a8d58382_15 e = .met ↔ complete check_1ae0a8d58382_15 e :=
  met_iff check_1ae0a8d58382_15 e
example : tests check_1ae0a8d58382_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第十七条（节选）　船舶应当根据本船的种类和吨位大小、吃水状况在公布的锚地范围内锚泊，并服从海事机构的指令。
同案两步履行核对
-/
def check_476dde04e2fc_17 : Rule :=
  ⟨"船舶应当", "根据本船的种类和吨位大小、吃水状况在公布的锚地范围内锚泊", "并", "服从海事机构的指令", .must⟩
theorem rule_476dde04e2fc_17 (e : Evidence) :
    review check_476dde04e2fc_17 e = .met ↔ complete check_476dde04e2fc_17 e :=
  met_iff check_476dde04e2fc_17 e
example : tests check_476dde04e2fc_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第三十九条（节选）　业主委员会或者其授权管理的物业服务企业应当每半年将专项维修资金的使用明细、物业共用部位与共用设施设备经营收入和支出在物业管理区域内显著位置公示十日以上，并在市建设行政主管部门网站公示半年。
同案两步履行核对
-/
def check_19c266686d9d_39 : Rule :=
  ⟨"业主委员会或者其授权管理的物业服务企业应当", "每半年将专项维修资金的使用明细、物业共用部位与共用设施设备经营收入和支出在物业管理区域内显著位置公示十日以上", "并", "在市建设行政主管部门网站公示半年", .must⟩
theorem rule_19c266686d9d_39 (e : Evidence) :
    review check_19c266686d9d_39 e = .met ↔ complete check_19c266686d9d_39 e :=
  met_iff check_19c266686d9d_39 e
example : tests check_19c266686d9d_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第十一条（节选）　实施检查的部门、机构及其工作人员进行现场检查，应当出示执法证件，并为被检查者保守商业秘密、个人隐私和个人信息。
同案两步履行核对
-/
def check_993539fdd7ec_11 : Rule :=
  ⟨"实施检查的部门、机构及其工作人员进行现场检查，应当", "出示执法证件", "并", "为被检查者保守商业秘密、个人隐私和个人信息", .must⟩
theorem rule_993539fdd7ec_11 (e : Evidence) :
    review check_993539fdd7ec_11 e = .met ↔ complete check_993539fdd7ec_11 e :=
  met_iff check_993539fdd7ec_11 e
example : tests check_993539fdd7ec_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第三十五条（节选）　产生污泥的单位和水体淤泥疏浚单位，应当按照国家规定的方式和标准对污泥进行安全处置，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧污泥。
同案履行及禁止核对
-/
def check_993539fdd7ec_35 : Rule :=
  ⟨"产生污泥的单位和水体淤泥疏浚单位，应当", "按照国家规定的方式和标准对污泥进行安全处置", "不得", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧污泥", .mustNot⟩
theorem rule_993539fdd7ec_35 (e : Evidence) :
    review check_993539fdd7ec_35 e = .met ↔ complete check_993539fdd7ec_35 e :=
  met_iff check_993539fdd7ec_35 e
example : tests check_993539fdd7ec_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
