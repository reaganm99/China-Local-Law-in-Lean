import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十三条（节选）　自贸试验区应当建立综合性金融监管协调机制，保障自贸试验区内的金融安全与稳定。
明确要求的主语或事项与履行记录
-/
def check_13bb0ee18277_33 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立综合性金融监管协调机制，保障自贸试验区内的金融安全与稳定"⟩
theorem rule_13bb0ee18277_33 (e : Evidence) :
    review check_13bb0ee18277_33 e = .supports ↔ e.scope check_13bb0ee18277_33.lead = .yes ∧
      e.subject check_13bb0ee18277_33.lead = .yes ∧ frameMatches check_13bb0ee18277_33 e = .yes ∧ e.excepted = .no ∧
      found check_13bb0ee18277_33 e true = true ∧ found check_13bb0ee18277_33 e false = false :=
  support_iff check_13bb0ee18277_33 e
example : tests check_13bb0ee18277_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十条（节选）　自贸试验区应当建立与国家自主创新示范区的联动发展机制，利用国家自主创新示范区的辐射政策，聚集高端科技要素和创新创业资源，探索区域科技合作新模式，建设具有创新示范和带动作用的区域性创新平台，构建完善的创新创业体系，营造大众创业、万众创新的环境。
明确要求的主语或事项与履行记录
-/
def check_13bb0ee18277_40 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立与国家自主创新示范区的联动发展机制，利用国家自主创新示范区的辐射政策，聚集高端科技要素和创新创业资源，探索区域科技合作新模式，建设具有创新示范和带动作用的区域性创新平台，构建完善的创新创业体系，营造大众创业、万众创新的环境"⟩
theorem rule_13bb0ee18277_40 (e : Evidence) :
    review check_13bb0ee18277_40 e = .supports ↔ e.scope check_13bb0ee18277_40.lead = .yes ∧
      e.subject check_13bb0ee18277_40.lead = .yes ∧ frameMatches check_13bb0ee18277_40 e = .yes ∧ e.excepted = .no ∧
      found check_13bb0ee18277_40 e true = true ∧ found check_13bb0ee18277_40 e false = false :=
  support_iff check_13bb0ee18277_40 e
set_option maxRecDepth 4096 in
example : tests check_13bb0ee18277_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十七条（节选）　自贸试验区应当通过多种形式为自然人、法人和非法人组织提供投资、贸易、金融等领域及其涉及的事中事后监管等方面的政策咨询，并组织提供优质、高效和便捷的能源、通信、交通、教育、医疗、法律等公共产品和公共服务，提升公共产品质量和公共服务水平。
明确要求的主语或事项与履行记录
-/
def check_13bb0ee18277_47 : Rule :=
  ⟨"自贸试验区", .subject, "应当通过多种形式为自然人、法人和非法人组织提供投资、贸易、金融等领域及其涉及的事中事后监管等方面的政策咨询，并组织提供优质、高效和便捷的能源、通信、交通、教育、医疗、法律等公共产品和公共服务，提升公共产品质量和公共服务水平"⟩
theorem rule_13bb0ee18277_47 (e : Evidence) :
    review check_13bb0ee18277_47 e = .supports ↔ e.scope check_13bb0ee18277_47.lead = .yes ∧
      e.subject check_13bb0ee18277_47.lead = .yes ∧ frameMatches check_13bb0ee18277_47 e = .yes ∧ e.excepted = .no ∧
      found check_13bb0ee18277_47 e true = true ∧ found check_13bb0ee18277_47 e false = false :=
  support_iff check_13bb0ee18277_47 e
set_option maxRecDepth 4096 in
example : tests check_13bb0ee18277_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十四条（节选）　从事捕捞业的公民、法人或者其他组织，必须在作业地的区县（自治县）人民政府渔业行政主管部门申请领取捕捞许可证，按照捕捞许可证规定的作业类型、场所、时限和渔具数量等进行作业，并遵守有关保护渔业资源的规定，服从渔政渔港监督管理。
明确要求的主语或事项与履行记录
-/
def check_d8770e9b5b00_14 : Rule :=
  ⟨"从事捕捞业的公民、法人或者其他组织，", .subject, "必须在作业地的区县（自治县）人民政府渔业行政主管部门申请领取捕捞许可证，按照捕捞许可证规定的作业类型、场所、时限和渔具数量等进行作业，并遵守有关保护渔业资源的规定，服从渔政渔港监督管理"⟩
theorem rule_d8770e9b5b00_14 (e : Evidence) :
    review check_d8770e9b5b00_14 e = .supports ↔ e.scope check_d8770e9b5b00_14.lead = .yes ∧
      e.subject check_d8770e9b5b00_14.lead = .yes ∧ frameMatches check_d8770e9b5b00_14 e = .yes ∧ e.excepted = .no ∧
      found check_d8770e9b5b00_14 e true = true ∧ found check_d8770e9b5b00_14 e false = false :=
  support_iff check_d8770e9b5b00_14 e
example : tests check_d8770e9b5b00_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五十五条（节选）　旅游建设项目的安全设施应当与主体工程同时设计、同时施工、同时投入使用。
明确要求的主语或事项与履行记录
-/
def check_f9de6045d20c_55 : Rule :=
  ⟨"旅游建设项目的安全设施", .subject, "应当与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_f9de6045d20c_55 (e : Evidence) :
    review check_f9de6045d20c_55 e = .supports ↔ e.scope check_f9de6045d20c_55.lead = .yes ∧
      e.subject check_f9de6045d20c_55.lead = .yes ∧ frameMatches check_f9de6045d20c_55 e = .yes ∧ e.excepted = .no ∧
      found check_f9de6045d20c_55 e true = true ∧ found check_f9de6045d20c_55 e false = false :=
  support_iff check_f9de6045d20c_55 e
example : tests check_f9de6045d20c_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第十九条（节选）　森林、林木、林地的经营单位和个人，自然保护区、森林公园、林区内景区景点的经营管理单位，应当在其经营区域内设置森林防火警示宣传标志，营造生物防火林带或者开设防火隔离带，并配备必要的灭火器材。
明确要求的主语或事项与履行记录
-/
def check_d4537728a74d_19 : Rule :=
  ⟨"森林、林木、林地的经营单位和个人，自然保护区、森林公园、林区内景区景点的经营管理单位，", .subject, "应当在其经营区域内设置森林防火警示宣传标志，营造生物防火林带或者开设防火隔离带，并配备必要的灭火器材"⟩
theorem rule_d4537728a74d_19 (e : Evidence) :
    review check_d4537728a74d_19 e = .supports ↔ e.scope check_d4537728a74d_19.lead = .yes ∧
      e.subject check_d4537728a74d_19.lead = .yes ∧ frameMatches check_d4537728a74d_19 e = .yes ∧ e.excepted = .no ∧
      found check_d4537728a74d_19 e true = true ∧ found check_d4537728a74d_19 e false = false :=
  support_iff check_d4537728a74d_19 e
example : tests check_d4537728a74d_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十七条（节选）　发生森林火灾时，森林防火指挥机构或者乡（镇）人民政府应当按照规定启动森林火灾应急预案或者应急处置办法，根据火灾现场情况，合理确定扑救方案，组织人员、调集所需物资并指定负责人及时到达森林火灾现场具体指挥森林火灾的扑救。
明确要求的办理场合与履行记录
-/
def check_d4537728a74d_37 : Rule :=
  ⟨"发生森林火灾时，森林防火指挥机构或者乡（镇）人民政府", .event, "应当按照规定启动森林火灾应急预案或者应急处置办法，根据火灾现场情况，合理确定扑救方案，组织人员、调集所需物资并指定负责人及时到达森林火灾现场具体指挥森林火灾的扑救"⟩
theorem rule_d4537728a74d_37 (e : Evidence) :
    review check_d4537728a74d_37 e = .supports ↔ e.scope check_d4537728a74d_37.lead = .yes ∧
      e.subject check_d4537728a74d_37.lead = .yes ∧ frameMatches check_d4537728a74d_37 e = .yes ∧ e.excepted = .no ∧
      found check_d4537728a74d_37 e true = true ∧ found check_d4537728a74d_37 e false = false :=
  support_iff check_d4537728a74d_37 e
example : tests check_d4537728a74d_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第十六条（节选）　高层建筑、易燃易爆物资仓储场所、电力设施、电子设备、计算机网络和其它需要防雷的建筑和设施，应当按照国家或市的规定采取防雷措施。
明确要求的主语或事项与履行记录
-/
def check_bedca01ab4e9_16 : Rule :=
  ⟨"高层建筑、易燃易爆物资仓储场所、电力设施、电子设备、计算机网络和其它需要防雷的建筑和设施，", .subject, "应当按照国家或市的规定采取防雷措施"⟩
theorem rule_bedca01ab4e9_16 (e : Evidence) :
    review check_bedca01ab4e9_16 e = .supports ↔ e.scope check_bedca01ab4e9_16.lead = .yes ∧
      e.subject check_bedca01ab4e9_16.lead = .yes ∧ frameMatches check_bedca01ab4e9_16 e = .yes ∧ e.excepted = .no ∧
      found check_bedca01ab4e9_16 e true = true ∧ found check_bedca01ab4e9_16 e false = false :=
  support_iff check_bedca01ab4e9_16 e
example : tests check_bedca01ab4e9_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第三十六条（节选）　基础测绘成果和政府投资完成的其他测绘地理信息成果，用于国家机关决策、国防建设和公共服务的，应当无偿提供。
明确要求的前件与履行记录
-/
def check_df27ece25c7e_36 : Rule :=
  ⟨"基础测绘成果和政府投资完成的其他测绘地理信息成果，用于国家机关决策、国防建设和公共服务的，", .condition, "应当无偿提供"⟩
theorem rule_df27ece25c7e_36 (e : Evidence) :
    review check_df27ece25c7e_36 e = .supports ↔ e.scope check_df27ece25c7e_36.lead = .yes ∧
      e.subject check_df27ece25c7e_36.lead = .yes ∧ frameMatches check_df27ece25c7e_36 e = .yes ∧ e.excepted = .no ∧
      found check_df27ece25c7e_36 e true = true ∧ found check_df27ece25c7e_36 e false = false :=
  support_iff check_df27ece25c7e_36 e
example : tests check_df27ece25c7e_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十五条（节选）　烟草制品零售点的设置应当合理，其具体设置条件由所在区县（自治县）烟草专卖行政主管部门根据实际确定。
明确要求的主语或事项与履行记录
-/
def check_a833291cc530_15 : Rule :=
  ⟨"烟草制品零售点的设置", .subject, "应当合理，其具体设置条件由所在区县（自治县）烟草专卖行政主管部门根据实际确定"⟩
theorem rule_a833291cc530_15 (e : Evidence) :
    review check_a833291cc530_15 e = .supports ↔ e.scope check_a833291cc530_15.lead = .yes ∧
      e.subject check_a833291cc530_15.lead = .yes ∧ frameMatches check_a833291cc530_15 e = .yes ∧ e.excepted = .no ∧
      found check_a833291cc530_15 e true = true ∧ found check_a833291cc530_15 e false = false :=
  support_iff check_a833291cc530_15 e
example : tests check_a833291cc530_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第十一条（节选）　对不再继续运营的电动自行车充换电设施，建设运营主体应当及时拆除相关设施设备。
明确要求的主语或事项与履行记录
-/
def check_f728c9b64678_11 : Rule :=
  ⟨"对不再继续运营的电动自行车充换电设施，建设运营主体", .subject, "应当及时拆除相关设施设备"⟩
theorem rule_f728c9b64678_11 (e : Evidence) :
    review check_f728c9b64678_11 e = .supports ↔ e.scope check_f728c9b64678_11.lead = .yes ∧
      e.subject check_f728c9b64678_11.lead = .yes ∧ frameMatches check_f728c9b64678_11 e = .yes ∧ e.excepted = .no ∧
      found check_f728c9b64678_11 e true = true ∧ found check_f728c9b64678_11 e false = false :=
  support_iff check_f728c9b64678_11 e
example : tests check_f728c9b64678_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十五条（节选）　林木良种引种者应当在本市两个以上区县、三个以上具有显著生态差异的区域试验点开展品种适应性试验。
明确要求的主语或事项与履行记录
-/
def check_a6e075c21a58_15 : Rule :=
  ⟨"林木良种引种者", .subject, "应当在本市两个以上区县、三个以上具有显著生态差异的区域试验点开展品种适应性试验"⟩
theorem rule_a6e075c21a58_15 (e : Evidence) :
    review check_a6e075c21a58_15 e = .supports ↔ e.scope check_a6e075c21a58_15.lead = .yes ∧
      e.subject check_a6e075c21a58_15.lead = .yes ∧ frameMatches check_a6e075c21a58_15 e = .yes ∧ e.excepted = .no ∧
      found check_a6e075c21a58_15 e true = true ∧ found check_a6e075c21a58_15 e false = false :=
  support_iff check_a6e075c21a58_15 e
example : tests check_a6e075c21a58_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十条（节选）　专业应急救援人员应当具备相应的身体条件、专业技能、心理素质和敬业奉献精神，取得国家规定的应急救援职业资格。
明确要求的主语或事项与履行记录
-/
def check_423c1931157d_30 : Rule :=
  ⟨"专业应急救援人员", .subject, "应当具备相应的身体条件、专业技能、心理素质和敬业奉献精神，取得国家规定的应急救援职业资格"⟩
theorem rule_423c1931157d_30 (e : Evidence) :
    review check_423c1931157d_30 e = .supports ↔ e.scope check_423c1931157d_30.lead = .yes ∧
      e.subject check_423c1931157d_30.lead = .yes ∧ frameMatches check_423c1931157d_30 e = .yes ∧ e.excepted = .no ∧
      found check_423c1931157d_30 e true = true ∧ found check_423c1931157d_30 e false = false :=
  support_iff check_423c1931157d_30 e
example : tests check_423c1931157d_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十八条（节选）　医疗卫生机构应当按照国家有关规定，为婚姻登记当事人、孕产妇及其配偶提供艾滋病、梅毒、乙肝等相关防治咨询和检测服务；
明确要求的主语或事项与履行记录
-/
def check_bf2be12d91e4_38 : Rule :=
  ⟨"医疗卫生机构", .subject, "应当按照国家有关规定，为婚姻登记当事人、孕产妇及其配偶提供艾滋病、梅毒、乙肝等相关防治咨询和检测服务"⟩
theorem rule_bf2be12d91e4_38 (e : Evidence) :
    review check_bf2be12d91e4_38 e = .supports ↔ e.scope check_bf2be12d91e4_38.lead = .yes ∧
      e.subject check_bf2be12d91e4_38.lead = .yes ∧ frameMatches check_bf2be12d91e4_38 e = .yes ∧ e.excepted = .no ∧
      found check_bf2be12d91e4_38 e true = true ∧ found check_bf2be12d91e4_38 e false = false :=
  support_iff check_bf2be12d91e4_38 e
example : tests check_bf2be12d91e4_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第二十九条（节选）　住宅区或者单位内部供社会车辆通行的道路，应当设置交通标志、标线及其他交通安全设施，并接受公安机关交通管理部门指导和监督。
明确要求的主语或事项与履行记录
-/
def check_01e10a361e8c_29 : Rule :=
  ⟨"住宅区或者单位内部供社会车辆通行的道路，", .subject, "应当设置交通标志、标线及其他交通安全设施，并接受公安机关交通管理部门指导和监督"⟩
theorem rule_01e10a361e8c_29 (e : Evidence) :
    review check_01e10a361e8c_29 e = .supports ↔ e.scope check_01e10a361e8c_29.lead = .yes ∧
      e.subject check_01e10a361e8c_29.lead = .yes ∧ frameMatches check_01e10a361e8c_29 e = .yes ∧ e.excepted = .no ∧
      found check_01e10a361e8c_29 e true = true ∧ found check_01e10a361e8c_29 e false = false :=
  support_iff check_01e10a361e8c_29 e
example : tests check_01e10a361e8c_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十一条（节选）　对遗体和人体器官捐献的社会宣传和新闻报道，应当尊重捐受双方及其配偶、父母、子女的意愿，遵守有关遗体和人体器官捐献信息管理的规定，保护当事人隐私不受侵犯。
明确要求的主语或事项与履行记录
-/
def check_68808a260b78_41 : Rule :=
  ⟨"对遗体和人体器官捐献的社会宣传和新闻报道，", .subject, "应当尊重捐受双方及其配偶、父母、子女的意愿，遵守有关遗体和人体器官捐献信息管理的规定，保护当事人隐私不受侵犯"⟩
theorem rule_68808a260b78_41 (e : Evidence) :
    review check_68808a260b78_41 e = .supports ↔ e.scope check_68808a260b78_41.lead = .yes ∧
      e.subject check_68808a260b78_41.lead = .yes ∧ frameMatches check_68808a260b78_41 e = .yes ∧ e.excepted = .no ∧
      found check_68808a260b78_41 e true = true ∧ found check_68808a260b78_41 e false = false :=
  support_iff check_68808a260b78_41 e
example : tests check_68808a260b78_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
