import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第二十六条（节选）　对涉及公路路政管理的各种申请，公路路政管理机构应在规定的时限内作出答复。
单字义务词与主语或事项与履行记录
-/
def check_af0f8ff53a8a_26 : Rule :=
  ⟨"对涉及公路路政管理的各种申请，公路路政管理机构", .subject, "应在规定的时限内作出答复"⟩
theorem rule_af0f8ff53a8a_26 (e : Evidence) :
    review check_af0f8ff53a8a_26 e = .supports ↔ e.scope check_af0f8ff53a8a_26.lead = .yes ∧
      e.subject check_af0f8ff53a8a_26.lead = .yes ∧ frameMatches check_af0f8ff53a8a_26 e = .yes ∧ e.excepted = .no ∧
      found check_af0f8ff53a8a_26 e true = true ∧ found check_af0f8ff53a8a_26 e false = false :=
  support_iff check_af0f8ff53a8a_26 e
example : tests check_af0f8ff53a8a_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第三十二条（节选）　农业投资项目的承担单位应加强对投入资金的管理，提高农业资金的使用效益，接受有关单位或个人的监督。
单字义务词与主语或事项与履行记录
-/
def check_d4abce5eb44e_32 : Rule :=
  ⟨"农业投资项目的承担单位", .subject, "应加强对投入资金的管理，提高农业资金的使用效益，接受有关单位或个人的监督"⟩
theorem rule_d4abce5eb44e_32 (e : Evidence) :
    review check_d4abce5eb44e_32 e = .supports ↔ e.scope check_d4abce5eb44e_32.lead = .yes ∧
      e.subject check_d4abce5eb44e_32.lead = .yes ∧ frameMatches check_d4abce5eb44e_32 e = .yes ∧ e.excepted = .no ∧
      found check_d4abce5eb44e_32 e true = true ∧ found check_d4abce5eb44e_32 e false = false :=
  support_iff check_d4abce5eb44e_32 e
example : tests check_d4abce5eb44e_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十一条（节选）　村民委员会、村民小组的会计的任免，应分别经村民会议或者村民代表会议、村民小组会议讨论通过，并按国家有关规定报县（市、区）农业行政管理部门备案。
单字义务词与主语或事项与履行记录
-/
def check_ca8aee5d1914_11 : Rule :=
  ⟨"村民委员会、村民小组的会计的任免，", .subject, "应分别经村民会议或者村民代表会议、村民小组会议讨论通过，并按国家有关规定报县（市、区）农业行政管理部门备案"⟩
theorem rule_ca8aee5d1914_11 (e : Evidence) :
    review check_ca8aee5d1914_11 e = .supports ↔ e.scope check_ca8aee5d1914_11.lead = .yes ∧
      e.subject check_ca8aee5d1914_11.lead = .yes ∧ frameMatches check_ca8aee5d1914_11 e = .yes ∧ e.excepted = .no ∧
      found check_ca8aee5d1914_11 e true = true ∧ found check_ca8aee5d1914_11 e false = false :=
  support_iff check_ca8aee5d1914_11 e
example : tests check_ca8aee5d1914_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十七条（节选）　村民委员会、村民小组的有价证券由出纳保管，除在会计分类账上设立账户外，应设立证券登记簿。
单字义务词与主语或事项与履行记录
-/
def check_ca8aee5d1914_17 : Rule :=
  ⟨"村民委员会、村民小组的有价证券由出纳保管，除在会计分类账上设立账户外，", .subject, "应设立证券登记簿"⟩
theorem rule_ca8aee5d1914_17 (e : Evidence) :
    review check_ca8aee5d1914_17 e = .supports ↔ e.scope check_ca8aee5d1914_17.lead = .yes ∧
      e.subject check_ca8aee5d1914_17.lead = .yes ∧ frameMatches check_ca8aee5d1914_17 e = .yes ∧ e.excepted = .no ∧
      found check_ca8aee5d1914_17 e true = true ∧ found check_ca8aee5d1914_17 e false = false :=
  support_iff check_ca8aee5d1914_17 e
example : tests check_ca8aee5d1914_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十九条（节选）　村民委员会、村民小组的大、中型固定资产的变卖和报废处理，应分别经村民代表会议、村民小组会议讨论决定。
单字义务词与主语或事项与履行记录
-/
def check_ca8aee5d1914_19 : Rule :=
  ⟨"村民委员会、村民小组的大、中型固定资产的变卖和报废处理，", .subject, "应分别经村民代表会议、村民小组会议讨论决定"⟩
theorem rule_ca8aee5d1914_19 (e : Evidence) :
    review check_ca8aee5d1914_19 e = .supports ↔ e.scope check_ca8aee5d1914_19.lead = .yes ∧
      e.subject check_ca8aee5d1914_19.lead = .yes ∧ frameMatches check_ca8aee5d1914_19 e = .yes ∧ e.excepted = .no ∧
      found check_ca8aee5d1914_19 e true = true ∧ found check_ca8aee5d1914_19 e false = false :=
  support_iff check_ca8aee5d1914_19 e
example : tests check_ca8aee5d1914_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十二条（节选）　收益分配方案应经村民会议或村民小组会议讨论通过。
单字义务词与主语或事项与履行记录
-/
def check_ca8aee5d1914_22 : Rule :=
  ⟨"收益分配方案", .subject, "应经村民会议或村民小组会议讨论通过"⟩
theorem rule_ca8aee5d1914_22 (e : Evidence) :
    review check_ca8aee5d1914_22 e = .supports ↔ e.scope check_ca8aee5d1914_22.lead = .yes ∧
      e.subject check_ca8aee5d1914_22.lead = .yes ∧ frameMatches check_ca8aee5d1914_22 e = .yes ∧ e.excepted = .no ∧
      found check_ca8aee5d1914_22 e true = true ∧ found check_ca8aee5d1914_22 e false = false :=
  support_iff check_ca8aee5d1914_22 e
example : tests check_ca8aee5d1914_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第五十三条（节选）　建设工程规划许可证（建筑类）核发后，建设工程放线前，城乡规划主管部门应在施工现场醒目位置设置公告牌，公告建设工程规划许可证及附图，直至建设工程规划核实完成。
单字义务词与办理场合与履行记录
-/
def check_61601bbe5521_53 : Rule :=
  ⟨"建设工程规划许可证（建筑类）核发后，建设工程放线前，城乡规划主管部门", .event, "应在施工现场醒目位置设置公告牌，公告建设工程规划许可证及附图，直至建设工程规划核实完成"⟩
theorem rule_61601bbe5521_53 (e : Evidence) :
    review check_61601bbe5521_53 e = .supports ↔ e.scope check_61601bbe5521_53.lead = .yes ∧
      e.subject check_61601bbe5521_53.lead = .yes ∧ frameMatches check_61601bbe5521_53 e = .yes ∧ e.excepted = .no ∧
      found check_61601bbe5521_53 e true = true ∧ found check_61601bbe5521_53 e false = false :=
  support_iff check_61601bbe5521_53 e
example : tests check_61601bbe5521_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十一条（节选）　如有遗失，应及时向不动产登记机构申请补发。
单字义务词与主语或事项与履行记录
-/
def check_412aa4014a8c_11 : Rule :=
  ⟨"如有遗失，", .subject, "应及时向不动产登记机构申请补发"⟩
theorem rule_412aa4014a8c_11 (e : Evidence) :
    review check_412aa4014a8c_11 e = .supports ↔ e.scope check_412aa4014a8c_11.lead = .yes ∧
      e.subject check_412aa4014a8c_11.lead = .yes ∧ frameMatches check_412aa4014a8c_11 e = .yes ∧ e.excepted = .no ∧
      found check_412aa4014a8c_11 e true = true ∧ found check_412aa4014a8c_11 e false = false :=
  support_iff check_412aa4014a8c_11 e
example : tests check_412aa4014a8c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十一条（节选）　出租人在租赁合同期满前要求收回公有房屋的，应事先商得承租人同意。
单字义务词与前件与履行记录
-/
def check_412aa4014a8c_21 : Rule :=
  ⟨"出租人在租赁合同期满前要求收回公有房屋的，", .condition, "应事先商得承租人同意"⟩
theorem rule_412aa4014a8c_21 (e : Evidence) :
    review check_412aa4014a8c_21 e = .supports ↔ e.scope check_412aa4014a8c_21.lead = .yes ∧
      e.subject check_412aa4014a8c_21.lead = .yes ∧ frameMatches check_412aa4014a8c_21 e = .yes ∧ e.excepted = .no ∧
      found check_412aa4014a8c_21 e true = true ∧ found check_412aa4014a8c_21 e false = false :=
  support_iff check_412aa4014a8c_21 e
example : tests check_412aa4014a8c_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十八条（节选）　房产经营单位建造的商品房出租、出售前应进行产权登记备案。
单字义务词与主语或事项与履行记录
-/
def check_412aa4014a8c_28 : Rule :=
  ⟨"房产经营单位建造的商品房出租、出售前", .subject, "应进行产权登记备案"⟩
theorem rule_412aa4014a8c_28 (e : Evidence) :
    review check_412aa4014a8c_28 e = .supports ↔ e.scope check_412aa4014a8c_28.lead = .yes ∧
      e.subject check_412aa4014a8c_28.lead = .yes ∧ frameMatches check_412aa4014a8c_28 e = .yes ∧ e.excepted = .no ∧
      found check_412aa4014a8c_28 e true = true ∧ found check_412aa4014a8c_28 e false = false :=
  support_iff check_412aa4014a8c_28 e
example : tests check_412aa4014a8c_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第三十一条（节选）　公有房屋交易应按有关规定经具有房屋评估资格的评估机构评估价值。
单字义务词与主语或事项与履行记录
-/
def check_412aa4014a8c_31 : Rule :=
  ⟨"公有房屋交易", .subject, "应按有关规定经具有房屋评估资格的评估机构评估价值"⟩
theorem rule_412aa4014a8c_31 (e : Evidence) :
    review check_412aa4014a8c_31 e = .supports ↔ e.scope check_412aa4014a8c_31.lead = .yes ∧
      e.subject check_412aa4014a8c_31.lead = .yes ∧ frameMatches check_412aa4014a8c_31 e = .yes ∧ e.excepted = .no ∧
      found check_412aa4014a8c_31 e true = true ∧ found check_412aa4014a8c_31 e false = false :=
  support_iff check_412aa4014a8c_31 e
example : tests check_412aa4014a8c_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十六条（节选）　已出租的房地产设定抵押时，抵押人应将租赁情况告知抵押权人，将抵押情况告知承租人。
单字义务词与办理场合与履行记录
-/
def check_1f60d6f30c91_26 : Rule :=
  ⟨"已出租的房地产设定抵押时，抵押人", .event, "应将租赁情况告知抵押权人，将抵押情况告知承租人"⟩
theorem rule_1f60d6f30c91_26 (e : Evidence) :
    review check_1f60d6f30c91_26 e = .supports ↔ e.scope check_1f60d6f30c91_26.lead = .yes ∧
      e.subject check_1f60d6f30c91_26.lead = .yes ∧ frameMatches check_1f60d6f30c91_26 e = .yes ∧ e.excepted = .no ∧
      found check_1f60d6f30c91_26 e true = true ∧ found check_1f60d6f30c91_26 e false = false :=
  support_iff check_1f60d6f30c91_26 e
example : tests check_1f60d6f30c91_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三十五条（节选）　委托人应根据被拍卖的房地产的具体情况确定保留价，并向竞买人提供被拍卖房地产的基本状况及有关资料文件。
单字义务词与主语或事项与履行记录
-/
def check_1f60d6f30c91_35 : Rule :=
  ⟨"委托人", .subject, "应根据被拍卖的房地产的具体情况确定保留价，并向竞买人提供被拍卖房地产的基本状况及有关资料文件"⟩
theorem rule_1f60d6f30c91_35 (e : Evidence) :
    review check_1f60d6f30c91_35 e = .supports ↔ e.scope check_1f60d6f30c91_35.lead = .yes ∧
      e.subject check_1f60d6f30c91_35.lead = .yes ∧ frameMatches check_1f60d6f30c91_35 e = .yes ∧ e.excepted = .no ∧
      found check_1f60d6f30c91_35 e true = true ∧ found check_1f60d6f30c91_35 e false = false :=
  support_iff check_1f60d6f30c91_35 e
example : tests check_1f60d6f30c91_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三条（节选）　凡在本市市辖各区（不含上街区，下同）行政区域内和新郑机场范围内的客运出租汽车经营者、从业人员和乘客，以及与客运出租汽车经营相关的单位、个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_ab3eb89e0c19_3 : Rule :=
  ⟨"凡在本市市辖各区（不含上街区，下同）行政区域内和新郑机场范围内的客运出租汽车经营者、从业人员和乘客，以及与客运出租汽车经营相关的单位、个人，均", .subject, "应遵守本条例"⟩
theorem rule_ab3eb89e0c19_3 (e : Evidence) :
    review check_ab3eb89e0c19_3 e = .supports ↔ e.scope check_ab3eb89e0c19_3.lead = .yes ∧
      e.subject check_ab3eb89e0c19_3.lead = .yes ∧ frameMatches check_ab3eb89e0c19_3 e = .yes ∧ e.excepted = .no ∧
      found check_ab3eb89e0c19_3 e true = true ∧ found check_ab3eb89e0c19_3 e false = false :=
  support_iff check_ab3eb89e0c19_3 e
example : tests check_ab3eb89e0c19_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第十四条（节选）　客运出租汽车经营者歇业的，应到客运出租汽车管理机构办理出租汽车经营资格证、车辆运营证注销手续。
单字义务词与前件与履行记录
-/
def check_ab3eb89e0c19_14 : Rule :=
  ⟨"客运出租汽车经营者歇业的，", .condition, "应到客运出租汽车管理机构办理出租汽车经营资格证、车辆运营证注销手续"⟩
theorem rule_ab3eb89e0c19_14 (e : Evidence) :
    review check_ab3eb89e0c19_14 e = .supports ↔ e.scope check_ab3eb89e0c19_14.lead = .yes ∧
      e.subject check_ab3eb89e0c19_14.lead = .yes ∧ frameMatches check_ab3eb89e0c19_14 e = .yes ∧ e.excepted = .no ∧
      found check_ab3eb89e0c19_14 e true = true ∧ found check_ab3eb89e0c19_14 e false = false :=
  support_iff check_ab3eb89e0c19_14 e
example : tests check_ab3eb89e0c19_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第八条（节选）　司法机关、行政执法机关、仲裁机构需要对涉案物品进行价格鉴证的，应委托同级涉案物品价格鉴证机构鉴证。
单字义务词与前件与履行记录
-/
def check_0db41c3d6b38_8 : Rule :=
  ⟨"司法机关、行政执法机关、仲裁机构需要对涉案物品进行价格鉴证的，", .condition, "应委托同级涉案物品价格鉴证机构鉴证"⟩
theorem rule_0db41c3d6b38_8 (e : Evidence) :
    review check_0db41c3d6b38_8 e = .supports ↔ e.scope check_0db41c3d6b38_8.lead = .yes ∧
      e.subject check_0db41c3d6b38_8.lead = .yes ∧ frameMatches check_0db41c3d6b38_8 e = .yes ∧ e.excepted = .no ∧
      found check_0db41c3d6b38_8 e true = true ∧ found check_0db41c3d6b38_8 e false = false :=
  support_iff check_0db41c3d6b38_8 e
example : tests check_0db41c3d6b38_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第十九条（节选）　涉案物品价格鉴证机构进行价格鉴证，应严格执行国家、省有关涉案物品价格鉴证程序和操作规范的规定。
单字义务词与主语或事项与履行记录
-/
def check_0db41c3d6b38_19 : Rule :=
  ⟨"涉案物品价格鉴证机构进行价格鉴证，", .subject, "应严格执行国家、省有关涉案物品价格鉴证程序和操作规范的规定"⟩
theorem rule_0db41c3d6b38_19 (e : Evidence) :
    review check_0db41c3d6b38_19 e = .supports ↔ e.scope check_0db41c3d6b38_19.lead = .yes ∧
      e.subject check_0db41c3d6b38_19.lead = .yes ∧ frameMatches check_0db41c3d6b38_19 e = .yes ∧ e.excepted = .no ∧
      found check_0db41c3d6b38_19 e true = true ∧ found check_0db41c3d6b38_19 e false = false :=
  support_iff check_0db41c3d6b38_19 e
example : tests check_0db41c3d6b38_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二十九条（节选）　燃气计量装置发生故障，燃气企业应及时进行处理。
单字义务词与主语或事项与履行记录
-/
def check_c436ee3d9097_29 : Rule :=
  ⟨"燃气计量装置发生故障，燃气企业", .subject, "应及时进行处理"⟩
theorem rule_c436ee3d9097_29 (e : Evidence) :
    review check_c436ee3d9097_29 e = .supports ↔ e.scope check_c436ee3d9097_29.lead = .yes ∧
      e.subject check_c436ee3d9097_29.lead = .yes ∧ frameMatches check_c436ee3d9097_29 e = .yes ∧ e.excepted = .no ∧
      found check_c436ee3d9097_29 e true = true ∧ found check_c436ee3d9097_29 e false = false :=
  support_iff check_c436ee3d9097_29 e
example : tests check_c436ee3d9097_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第三十九条（节选）　安装以管道燃气为燃料的燃气器具（不含家庭用燃气灶具），应由具有资质证书的单位安装，并给用户出具安装合格证书。
单字义务词与主语或事项与履行记录
-/
def check_c436ee3d9097_39 : Rule :=
  ⟨"安装以管道燃气为燃料的燃气器具（不含家庭用燃气灶具），", .subject, "应由具有资质证书的单位安装，并给用户出具安装合格证书"⟩
theorem rule_c436ee3d9097_39 (e : Evidence) :
    review check_c436ee3d9097_39 e = .supports ↔ e.scope check_c436ee3d9097_39.lead = .yes ∧
      e.subject check_c436ee3d9097_39.lead = .yes ∧ frameMatches check_c436ee3d9097_39 e = .yes ∧ e.excepted = .no ∧
      found check_c436ee3d9097_39 e true = true ∧ found check_c436ee3d9097_39 e false = false :=
  support_iff check_c436ee3d9097_39 e
example : tests check_c436ee3d9097_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十四条（节选）　县（市）、区矿产资源主管部门核发的《采矿许可证》，应向市矿产资源主管部门备案。
单字义务词与主语或事项与履行记录
-/
def check_6360480652f7_14 : Rule :=
  ⟨"县（市）、区矿产资源主管部门核发的《采矿许可证》，", .subject, "应向市矿产资源主管部门备案"⟩
theorem rule_6360480652f7_14 (e : Evidence) :
    review check_6360480652f7_14 e = .supports ↔ e.scope check_6360480652f7_14.lead = .yes ∧
      e.subject check_6360480652f7_14.lead = .yes ∧ frameMatches check_6360480652f7_14 e = .yes ∧ e.excepted = .no ∧
      found check_6360480652f7_14 e true = true ∧ found check_6360480652f7_14 e false = false :=
  support_iff check_6360480652f7_14 e
example : tests check_6360480652f7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十五条（节选）　市、县（市）、区人民政府应把财政科技经费投入列入同级财政预决算，确定科学技术投入重点，协调有关部门合理配置科技资金，保证资金及时到位。
单字义务词与主语或事项与履行记录
-/
def check_f1bcee1d83e9_25 : Rule :=
  ⟨"市、县（市）、区人民政府", .subject, "应把财政科技经费投入列入同级财政预决算，确定科学技术投入重点，协调有关部门合理配置科技资金，保证资金及时到位"⟩
theorem rule_f1bcee1d83e9_25 (e : Evidence) :
    review check_f1bcee1d83e9_25 e = .supports ↔ e.scope check_f1bcee1d83e9_25.lead = .yes ∧
      e.subject check_f1bcee1d83e9_25.lead = .yes ∧ frameMatches check_f1bcee1d83e9_25 e = .yes ∧ e.excepted = .no ∧
      found check_f1bcee1d83e9_25 e true = true ∧ found check_f1bcee1d83e9_25 e false = false :=
  support_iff check_f1bcee1d83e9_25 e
example : tests check_f1bcee1d83e9_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十三条（节选）　企业事业组织应加强对科学技术投入资金的管理，接受政府有关部门和金融机构的监督，确保科技资金的合理使用，提高科技资金的使用效益。
单字义务词与主语或事项与履行记录
-/
def check_f1bcee1d83e9_33 : Rule :=
  ⟨"企业事业组织", .subject, "应加强对科学技术投入资金的管理，接受政府有关部门和金融机构的监督，确保科技资金的合理使用，提高科技资金的使用效益"⟩
theorem rule_f1bcee1d83e9_33 (e : Evidence) :
    review check_f1bcee1d83e9_33 e = .supports ↔ e.scope check_f1bcee1d83e9_33.lead = .yes ∧
      e.subject check_f1bcee1d83e9_33.lead = .yes ∧ frameMatches check_f1bcee1d83e9_33 e = .yes ∧ e.excepted = .no ∧
      found check_f1bcee1d83e9_33 e true = true ∧ found check_f1bcee1d83e9_33 e false = false :=
  support_iff check_f1bcee1d83e9_33 e
example : tests check_f1bcee1d83e9_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十八条（节选）　各级人民政府及其有关部门应建立科普示范基地，开展科普活动。
单字义务词与主语或事项与履行记录
-/
def check_0ed205d25778_28 : Rule :=
  ⟨"各级人民政府及其有关部门", .subject, "应建立科普示范基地，开展科普活动"⟩
theorem rule_0ed205d25778_28 (e : Evidence) :
    review check_0ed205d25778_28 e = .supports ↔ e.scope check_0ed205d25778_28.lead = .yes ∧
      e.subject check_0ed205d25778_28.lead = .yes ∧ frameMatches check_0ed205d25778_28 e = .yes ∧ e.excepted = .no ∧
      found check_0ed205d25778_28 e true = true ∧ found check_0ed205d25778_28 e false = false :=
  support_iff check_0ed205d25778_28 e
example : tests check_0ed205d25778_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
