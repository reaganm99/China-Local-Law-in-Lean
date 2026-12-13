import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二十六条（节选）　自贸试验区支持和鼓励发展贸易新业态、新模式，通过以下方式推进贸易转型升级：（一）促进内陆加工贸易发展，打造产业梯度转移的国际加工基地，完善全流程产业链，提高贸易附加值；（二）促进服务贸易发展，鼓励跨国公司在区内设立总部和功能性营运中心，开展研发设计和面向全球市场、风险可控的境内外维修、检测等业务；（三）促进对外文化贸易发展，深化艺术品交易市场功能拓展和培育文化产业，开展面向全球的保税文化艺术品的展示、拍卖、交易业务；（四）促进新型贸易发展，鼓励开展转口贸易、保税展示交易、保税维修、跨境电子商务、市场采购贸易、飞机保税租赁等新业态，允许在汽车整车进口口岸的综合保税区内开展进口汽车保税存储、展示等业务，大力发展国际快递物流。
按项核对政策支持
-/
def check_13bb0ee18277_26 : Rule :=
  ⟨"自贸试验区支持和鼓励发展贸易新业态、新模式，通过以下方式推进贸易转型升级：", .support, ["促进内陆加工贸易发展，打造产业梯度转移的国际加工基地，完善全流程产业链，提高贸易附加值", "促进服务贸易发展，鼓励跨国公司在区内设立总部和功能性营运中心，开展研发设计和面向全球市场、风险可控的境内外维修、检测等业务", "促进对外文化贸易发展，深化艺术品交易市场功能拓展和培育文化产业，开展面向全球的保税文化艺术品的展示、拍卖、交易业务", "促进新型贸易发展，鼓励开展转口贸易、保税展示交易、保税维修、跨境电子商务、市场采购贸易、飞机保税租赁等新业态，允许在汽车整车进口口岸的综合保税区内开展进口汽车保税存储、展示等业务，大力发展国际快递物流"]⟩
theorem rule_13bb0ee18277_26 (i : Nat) (e : Evidence) :
    review check_13bb0ee18277_26 i e = positive check_13bb0ee18277_26.mode ↔
    e.scope check_13bb0ee18277_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13bb0ee18277_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_13bb0ee18277_26 i e
example : tests check_13bb0ee18277_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十一条（节选）　自贸试验区支持依法设立下列金融机构：（一）符合条件的境内、境外资本在区内发起和参与设立金融机构；（二）证券经营机构在区内设立分支机构或者专业子公司；（三）在区内设立货币兑换、征信等专业化机构；（四）在区内设立内外资再保险、外资健康保险、国际多式联运物流专业保险等机构；（五）在区内设立保险资产管理公司、相互制保险机构等新型保险组织，以及为保险业发展提供配套服务的保险经纪、保险代理等专业性保险服务机构。
按项核对政策支持
-/
def check_13bb0ee18277_31 : Rule :=
  ⟨"自贸试验区支持依法设立下列金融机构：", .support, ["符合条件的境内、境外资本在区内发起和参与设立金融机构", "证券经营机构在区内设立分支机构或者专业子公司", "在区内设立货币兑换、征信等专业化机构", "在区内设立内外资再保险、外资健康保险、国际多式联运物流专业保险等机构", "在区内设立保险资产管理公司、相互制保险机构等新型保险组织，以及为保险业发展提供配套服务的保险经纪、保险代理等专业性保险服务机构"]⟩
theorem rule_13bb0ee18277_31 (i : Nat) (e : Evidence) :
    review check_13bb0ee18277_31 i e = positive check_13bb0ee18277_31.mode ↔
    e.scope check_13bb0ee18277_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13bb0ee18277_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_13bb0ee18277_31 i e
example : tests check_13bb0ee18277_31 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十九条（节选）　自贸试验区应当与中新互联互通项目在以下方面实现协同发展：（一）共同推动跨境金融合作创新，探索跨境风险防控协同处置机制；（二）建设国际航空枢纽，发展航空产业和临空经济；（三）支持铁路、公路、水运、航空等多种物流方式联动的西部陆海新通道建设；（四）支持中新（重庆）国际互联网数据专用通道建设，鼓励增值电信业务先行先试。
按项核对办理要求
-/
def check_13bb0ee18277_39 : Rule :=
  ⟨"自贸试验区应当与中新互联互通项目在以下方面实现协同发展：", .duty, ["共同推动跨境金融合作创新，探索跨境风险防控协同处置机制", "建设国际航空枢纽，发展航空产业和临空经济", "支持铁路、公路、水运、航空等多种物流方式联动的西部陆海新通道建设", "支持中新（重庆）国际互联网数据专用通道建设，鼓励增值电信业务先行先试"]⟩
theorem rule_13bb0ee18277_39 (i : Nat) (e : Evidence) :
    review check_13bb0ee18277_39 i e = positive check_13bb0ee18277_39.mode ↔
    e.scope check_13bb0ee18277_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13bb0ee18277_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_13bb0ee18277_39 i e
example : tests check_13bb0ee18277_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第二十二条（节选）　承办单位应当区别不同情况，将办理结果按照下列情况进行分类，实事求是、明确具体地答复代表：（一）所提事项已经解决或者采纳的，应当将解决或者采纳的情况答复代表；（二）所提事项正在研究解决的，应当将工作计划、工作进度和完成时限等情况答复代表；（三）所提事项不具备解决条件的，应当将具体原因如实向代表说明；（四）所提事项涉及上级国家机关职权的，应当将向上级国家机关反映的情况答复代表。
按项核对办理要求
-/
def check_4dde4c1cf394_22 : Rule :=
  ⟨"承办单位应当区别不同情况，将办理结果按照下列情况进行分类，实事求是、明确具体地答复代表：", .duty, ["所提事项已经解决或者采纳的，应当将解决或者采纳的情况答复代表", "所提事项正在研究解决的，应当将工作计划、工作进度和完成时限等情况答复代表", "所提事项不具备解决条件的，应当将具体原因如实向代表说明", "所提事项涉及上级国家机关职权的，应当将向上级国家机关反映的情况答复代表"]⟩
theorem rule_4dde4c1cf394_22 (i : Nat) (e : Evidence) :
    review check_4dde4c1cf394_22 i e = positive check_4dde4c1cf394_22.mode ↔
    e.scope check_4dde4c1cf394_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4dde4c1cf394_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4dde4c1cf394_22 i e
example : tests check_4dde4c1cf394_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第十五条（节选）　议案审查委员会和有关专门委员会按照以下规定提出处理意见：（一）代表议案符合法定条件，且提出需要解决的问题的条件比较成熟，方案具体可行的，应当建议立案，并提出是否列入本次会议议程进行审议的建议；（二）代表议案符合法定条件，但其必要性、可行性需要进一步研究的，应当建议立案，并提出交有关专门委员会或者市人大常委会主任会议在闭会后审议的建议；（三）代表议案不符合法定条件的，应当提出不作为议案处理的建议。
按项核对办理规定
-/
def check_60e5784da9e6_15 : Rule :=
  ⟨"议案审查委员会和有关专门委员会按照以下规定提出处理意见：", .standard, ["代表议案符合法定条件，且提出需要解决的问题的条件比较成熟，方案具体可行的，应当建议立案，并提出是否列入本次会议议程进行审议的建议", "代表议案符合法定条件，但其必要性、可行性需要进一步研究的，应当建议立案，并提出交有关专门委员会或者市人大常委会主任会议在闭会后审议的建议", "代表议案不符合法定条件的，应当提出不作为议案处理的建议"]⟩
theorem rule_60e5784da9e6_15 (i : Nat) (e : Evidence) :
    review check_60e5784da9e6_15 i e = positive check_60e5784da9e6_15.mode ↔
    e.scope check_60e5784da9e6_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_60e5784da9e6_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_60e5784da9e6_15 i e
example : tests check_60e5784da9e6_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第四条（节选）　下列事项应当经市人大常委会讨论决定：（一）为了保证宪法、法律、行政法规，全国人民代表大会及其常务委员会决议、决定，市人民代表大会决议、决定的遵守和执行所采取的重大措施；（二）市国民经济和社会发展规划调整方案；（三）市国民经济和社会发展计划调整方案、本级预算调整方案和本级政府决算；（四）重大改革举措；（五）重大民生工程；（六）重大建设项目；（七）重点城镇建设；（八）加强全市民主法治建设的重大措施；（九）本市人大换届选举工作中的有关重大事项；（十）撤销市人民政府的不适当的决定和命令；（十一）撤销区县（自治县）人民代表大会及其常务委员会不适当的决议、决定；（十二）市人民检察院检察长因不同意检察委员会多数人的意见而报请市人大常委会决定的重大问题；（十三）确定本市永久性节庆日；（十四）授予或者撤销“荣誉市民”等荣誉称号；（十五）批准缔结或者撤销友好城市关系；（十六）组织特定问题调查委员会；（十七）法律、法规规定或者市人大常委会认为需要讨论决定的其他事项。
按项核对办理要求
-/
def check_2fd623423ffc_4 : Rule :=
  ⟨"下列事项应当经市人大常委会讨论决定：", .duty, ["为了保证宪法、法律、行政法规，全国人民代表大会及其常务委员会决议、决定，市人民代表大会决议、决定的遵守和执行所采取的重大措施", "市国民经济和社会发展规划调整方案", "市国民经济和社会发展计划调整方案、本级预算调整方案和本级政府决算", "重大改革举措", "重大民生工程", "重大建设项目", "重点城镇建设", "加强全市民主法治建设的重大措施", "本市人大换届选举工作中的有关重大事项", "撤销市人民政府的不适当的决定和命令", "撤销区县（自治县）人民代表大会及其常务委员会不适当的决议、决定", "市人民检察院检察长因不同意检察委员会多数人的意见而报请市人大常委会决定的重大问题", "确定本市永久性节庆日", "授予或者撤销“荣誉市民”等荣誉称号", "批准缔结或者撤销友好城市关系", "组织特定问题调查委员会", "法律、法规规定或者市人大常委会认为需要讨论决定的其他事项"]⟩
theorem rule_2fd623423ffc_4 (i : Nat) (e : Evidence) :
    review check_2fd623423ffc_4 i e = positive check_2fd623423ffc_4.mode ↔
    e.scope check_2fd623423ffc_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2fd623423ffc_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2fd623423ffc_4 i e
example : tests check_2fd623423ffc_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第八条（节选）　市人大常委会在市人民代表大会会议举行前，进行下列准备工作：（一）决定或者授权主任会议调整并公告开会日期；（二）提出会议议程草案；（三）提出市人大常委会工作报告；（四）提出主席团成员和秘书长名单草案；（五）确认新选出代表的代表资格；（六）决定列席和旁听会议人员名单；（七）组织代表视察并听取原选举单位和人民群众的意见；（八）决定成立大会筹备处，负责会议的筹备工作；（九）会议的其他准备事项。
按项核对列明工作
-/
def check_d51fe30272d4_8 : Rule :=
  ⟨"市人大常委会在市人民代表大会会议举行前，进行下列准备工作：", .task, ["决定或者授权主任会议调整并公告开会日期", "提出会议议程草案", "提出市人大常委会工作报告", "提出主席团成员和秘书长名单草案", "确认新选出代表的代表资格", "决定列席和旁听会议人员名单", "组织代表视察并听取原选举单位和人民群众的意见", "决定成立大会筹备处，负责会议的筹备工作", "会议的其他准备事项"]⟩
theorem rule_d51fe30272d4_8 (i : Nat) (e : Evidence) :
    review check_d51fe30272d4_8 i e = positive check_d51fe30272d4_8.mode ↔
    e.scope check_d51fe30272d4_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d51fe30272d4_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d51fe30272d4_8 i e
example : tests check_d51fe30272d4_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第十九条（节选）　电力企业、其他电力设施所有人或管理人应当根据国家有关规定在下列地点设施设置安全警示标识：（一）架空电力线路穿越的人口密集地段；（二）架空电力线路穿越的人口活动频繁地区；（三）车辆、机械频繁穿越架空电力线路的地段；（四）电力线路上的变压器平台。
按项核对办理要求
-/
def check_9b38fdc929af_19 : Rule :=
  ⟨"电力企业、其他电力设施所有人或管理人应当根据国家有关规定在下列地点设施设置安全警示标识：", .duty, ["架空电力线路穿越的人口密集地段", "架空电力线路穿越的人口活动频繁地区", "车辆、机械频繁穿越架空电力线路的地段", "电力线路上的变压器平台"]⟩
theorem rule_9b38fdc929af_19 (i : Nat) (e : Evidence) :
    review check_9b38fdc929af_19 i e = positive check_9b38fdc929af_19.mode ↔
    e.scope check_9b38fdc929af_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b38fdc929af_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b38fdc929af_19 i e
example : tests check_9b38fdc929af_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第二十五条（节选）　用电计量装置应当安装在供电设施与用电设施的产权分界处，不宜在产权分界处安装的，按照下列规定执行：（一）专线供电的高压电力线路用户可以安装在供电变压器出口处；（二）公用、共用高压线路供电的电力用户可以安装在电力用户一侧。
按项核对办理要求
-/
def check_9b38fdc929af_25 : Rule :=
  ⟨"用电计量装置应当安装在供电设施与用电设施的产权分界处，不宜在产权分界处安装的，按照下列规定执行：", .duty, ["专线供电的高压电力线路用户可以安装在供电变压器出口处", "公用、共用高压线路供电的电力用户可以安装在电力用户一侧"]⟩
theorem rule_9b38fdc929af_25 (i : Nat) (e : Evidence) :
    review check_9b38fdc929af_25 i e = positive check_9b38fdc929af_25.mode ↔
    e.scope check_9b38fdc929af_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b38fdc929af_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b38fdc929af_25 i e
example : tests check_9b38fdc929af_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第四十条（节选）　窃电量按照下列方法确定：（一）按照私接用电设备额定容量乘以实际窃用时间计算；（二）按照用电计量装置额定电流值（对装有限流器的，按限流器整定电流值）所指的容量乘以实际窃用时间计算。
按项核对办理规定
-/
def check_9b38fdc929af_40 : Rule :=
  ⟨"窃电量按照下列方法确定：", .standard, ["按照私接用电设备额定容量乘以实际窃用时间计算", "按照用电计量装置额定电流值（对装有限流器的，按限流器整定电流值）所指的容量乘以实际窃用时间计算"]⟩
theorem rule_9b38fdc929af_40 (i : Nat) (e : Evidence) :
    review check_9b38fdc929af_40 i e = positive check_9b38fdc929af_40.mode ↔
    e.scope check_9b38fdc929af_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b38fdc929af_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b38fdc929af_40 i e
example : tests check_9b38fdc929af_40 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第二十七条（节选）　全民健身设施的管理责任单位按照下列规定确定：（一）政府举办的公共体育设施和国家机关内部的体育设施，由政府及其有关部门明确或者指定的单位负责管理和维护；（二）社会力量举办的公共体育设施、经营性体育设施、企业事业单位和其他组织内部的体育设施，由产权人负责管理和维护；（三）捐赠的全民健身设施，由受捐赠单位负责管理和维护。
按项核对办理规定
-/
def check_324ff434fc20_27 : Rule :=
  ⟨"全民健身设施的管理责任单位按照下列规定确定：", .standard, ["政府举办的公共体育设施和国家机关内部的体育设施，由政府及其有关部门明确或者指定的单位负责管理和维护", "社会力量举办的公共体育设施、经营性体育设施、企业事业单位和其他组织内部的体育设施，由产权人负责管理和维护", "捐赠的全民健身设施，由受捐赠单位负责管理和维护"]⟩
theorem rule_324ff434fc20_27 (i : Nat) (e : Evidence) :
    review check_324ff434fc20_27 i e = positive check_324ff434fc20_27.mode ↔
    e.scope check_324ff434fc20_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_324ff434fc20_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_324ff434fc20_27 i e
example : tests check_324ff434fc20_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三十四条（节选）　经营企业应当遵守下列运营服务规定：（一）履行线路特许经营协议；（二）执行公共汽车客运服务规范和标准；（三）配备符合有关技术规定的公共汽车客运车辆，建立车辆技术档案；（四）在车厢内规定的位置公布票价、运营线路图和运营起止时间；（五）对投入运营的车辆，客运首末站、途中站配置符合公共汽车客运服务规范和标准的服务设施和运营标识；（六）聘用符合规定条件的客运驾驶员等从业人员，定期对其进行培训和考核，并建立培训考核档案；（七）制定行车作业计划并按照计划调度车辆；（八）如实填报经营统计报表和年度会计报告；（九）按照价格部门核准的票价收费，执行国家和本市有关优惠乘车规定，提供有效车票凭证；（十）建立公共汽车客运投诉、举报制度；（十一）不得在车厢内播放、张贴有害青少年身心健康的音频、视频和图文；（十二）不得在公交公共网络上推送有损公序良俗的信息；（十三）国家和本市规定的其他运营服务规定。
按项核对办理要求
-/
def check_e8bbcef12b25_34 : Rule :=
  ⟨"经营企业应当遵守下列运营服务规定：", .duty, ["履行线路特许经营协议", "执行公共汽车客运服务规范和标准", "配备符合有关技术规定的公共汽车客运车辆，建立车辆技术档案", "在车厢内规定的位置公布票价、运营线路图和运营起止时间", "对投入运营的车辆，客运首末站、途中站配置符合公共汽车客运服务规范和标准的服务设施和运营标识", "聘用符合规定条件的客运驾驶员等从业人员，定期对其进行培训和考核，并建立培训考核档案", "制定行车作业计划并按照计划调度车辆", "如实填报经营统计报表和年度会计报告", "按照价格部门核准的票价收费，执行国家和本市有关优惠乘车规定，提供有效车票凭证", "建立公共汽车客运投诉、举报制度", "不得在车厢内播放、张贴有害青少年身心健康的音频、视频和图文", "不得在公交公共网络上推送有损公序良俗的信息", "国家和本市规定的其他运营服务规定"]⟩
theorem rule_e8bbcef12b25_34 (i : Nat) (e : Evidence) :
    review check_e8bbcef12b25_34 i e = positive check_e8bbcef12b25_34.mode ↔
    e.scope check_e8bbcef12b25_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e8bbcef12b25_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e8bbcef12b25_34 i e
example : tests check_e8bbcef12b25_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第六条（节选）　经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：（一）擅自使用与他人有一定影响的商品名称、包装、装潢、独特形状等相同或者近似的标识；（二）擅自使用他人有一定影响的企业名称（包括简称、字号等）、社会组织名称（包括简称等）、姓名（包括笔名、艺名、译名等）、其他市场主体或者组织名称（包括个体工商户、农民专业合作社、事业单位等的名称），以及代表其名称或者姓名的文字、图形、代号；（三）擅自使用他人有一定影响的域名主体部分、网站名称、网页等；（四）擅自使用与他人有一定影响的节目栏目名称、网店名称、自媒体名称或者图标、应用软件名称或者图标等相同或者近似的标识；（五）其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为。
按项核对明列禁止
-/
def check_1e0c451093a7_6 : Rule :=
  ⟨"经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：", .ban, ["擅自使用与他人有一定影响的商品名称、包装、装潢、独特形状等相同或者近似的标识", "擅自使用他人有一定影响的企业名称（包括简称、字号等）、社会组织名称（包括简称等）、姓名（包括笔名、艺名、译名等）、其他市场主体或者组织名称（包括个体工商户、农民专业合作社、事业单位等的名称），以及代表其名称或者姓名的文字、图形、代号", "擅自使用他人有一定影响的域名主体部分、网站名称、网页等", "擅自使用与他人有一定影响的节目栏目名称、网店名称、自媒体名称或者图标、应用软件名称或者图标等相同或者近似的标识", "其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为"]⟩
theorem rule_1e0c451093a7_6 (i : Nat) (e : Evidence) :
    review check_1e0c451093a7_6 i e = positive check_1e0c451093a7_6.mode ↔
    e.scope check_1e0c451093a7_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e0c451093a7_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e0c451093a7_6 i e
example : tests check_1e0c451093a7_6 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十条（节选）　任何组织和个人不得实施下列行为，帮助其他经营者对销售数量、用户评价、应用排名、搜索结果排名等进行虚假或者引人误解的商业宣传：（一）组织虚假交易、虚构评价、伪造物流单据、诱导作出指定评价；（二）为其他经营者进行虚假或者引人误解的商业宣传提供组织、策划、制作、发布等服务以及资金、场所、工具等条件；（三）其他帮助进行虚假或者引人误解的商业宣传的行为。
按项核对明列禁止
-/
def check_1e0c451093a7_10 : Rule :=
  ⟨"任何组织和个人不得实施下列行为，帮助其他经营者对销售数量、用户评价、应用排名、搜索结果排名等进行虚假或者引人误解的商业宣传：", .ban, ["组织虚假交易、虚构评价、伪造物流单据、诱导作出指定评价", "为其他经营者进行虚假或者引人误解的商业宣传提供组织、策划、制作、发布等服务以及资金、场所、工具等条件", "其他帮助进行虚假或者引人误解的商业宣传的行为"]⟩
theorem rule_1e0c451093a7_10 (i : Nat) (e : Evidence) :
    review check_1e0c451093a7_10 i e = positive check_1e0c451093a7_10.mode ↔
    e.scope check_1e0c451093a7_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e0c451093a7_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e0c451093a7_10 i e
example : tests check_1e0c451093a7_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十四条（节选）　经营者不得实施下列编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品声誉的行为：（一）刊登、发布含有虚假或者误导性信息的对比性、声明性广告；（二）组织、指使他人以消费者名义散布对竞争对手及其商品的恶意评价；（三）针对竞争对手及其商品公开发出含有虚假或者误导性信息的评论、风险提示、告客户书、警示函、律师函等；（四）针对竞争对手，以虚假或者误导性信息向国家机关、行业协会、消费者组织等进行举报、投诉并向社会公布举报、投诉情况，或者就该信息进行公开举报、投诉；（五）针对竞争对手的实际控制人、高级管理人员，公开发出含有虚假或者误导性信息的评论、风险提示、告客户书、警示函、律师函等，造成竞争对手商业信誉、商品声誉损害；（六）其他损害竞争对手商业信誉、商品声誉的行为。
按项核对明列禁止
-/
def check_1e0c451093a7_14 : Rule :=
  ⟨"经营者不得实施下列编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品声誉的行为：", .ban, ["刊登、发布含有虚假或者误导性信息的对比性、声明性广告", "组织、指使他人以消费者名义散布对竞争对手及其商品的恶意评价", "针对竞争对手及其商品公开发出含有虚假或者误导性信息的评论、风险提示、告客户书、警示函、律师函等", "针对竞争对手，以虚假或者误导性信息向国家机关、行业协会、消费者组织等进行举报、投诉并向社会公布举报、投诉情况，或者就该信息进行公开举报、投诉", "针对竞争对手的实际控制人、高级管理人员，公开发出含有虚假或者误导性信息的评论、风险提示、告客户书、警示函、律师函等，造成竞争对手商业信誉、商品声誉损害", "其他损害竞争对手商业信誉、商品声誉的行为"]⟩
theorem rule_1e0c451093a7_14 (i : Nat) (e : Evidence) :
    review check_1e0c451093a7_14 i e = positive check_1e0c451093a7_14.mode ↔
    e.scope check_1e0c451093a7_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e0c451093a7_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e0c451093a7_14 i e
example : tests check_1e0c451093a7_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第四十四条（节选）　司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人定期开展监督、检查，并将检查结果向社会公布：（一）遵守司法鉴定管理法律法规的情况；（二）制定和执行司法鉴定管理制度的情况；（三）实施司法鉴定程序和执行司法鉴定标准、技术规范的情况；（四）遵守司法鉴定职业道德和执业纪律的情况；（五）开展司法鉴定业务和鉴定质量的情况；（六）司法鉴定机构的人员、场地、仪器、设备等配备情况；（七）法律法规规定的其他事项。
按项核对办理要求
-/
def check_7ec003e486ca_44 : Rule :=
  ⟨"司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人定期开展监督、检查，并将检查结果向社会公布：", .duty, ["遵守司法鉴定管理法律法规的情况", "制定和执行司法鉴定管理制度的情况", "实施司法鉴定程序和执行司法鉴定标准、技术规范的情况", "遵守司法鉴定职业道德和执业纪律的情况", "开展司法鉴定业务和鉴定质量的情况", "司法鉴定机构的人员、场地、仪器、设备等配备情况", "法律法规规定的其他事项"]⟩
theorem rule_7ec003e486ca_44 (i : Nat) (e : Evidence) :
    review check_7ec003e486ca_44 i e = positive check_7ec003e486ca_44.mode ↔
    e.scope check_7ec003e486ca_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ec003e486ca_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ec003e486ca_44 i e
example : tests check_7ec003e486ca_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第六条（节选）　人大常委会依照下列规定任免本级国家权力机关的人员：（一）在人民代表大会闭会期间，根据本级人大常委会主任会议的提名，任免人民代表大会专门委员会的个别副主任委员、部分委员；（二）根据本级人大常委会主任会议的提名，任免人大常委会副秘书长，办公厅（室）、研究室、信访办公室主任、副主任，工作委员会主任、副主任、委员；（三）根据本级人大常委会主任会议的提名，任免人大常委会代表资格审查委员会主任委员、副主任委员、委员；（四）根据本级人大常委会主任会议的提名，通过特定问题调查委员会的主任委员、副主任委员、委员；（五）根据区县（自治县）人大常委会主任会议的提名，任免本级人民代表大会专门委员会办公室主任、副主任，人大常委会街道工作委员会主任、副主任、委员；（六）其他应当由本级人大常委会任免的人员。
按项核对办理规定
-/
def check_d247b3f1c772_6 : Rule :=
  ⟨"人大常委会依照下列规定任免本级国家权力机关的人员：", .standard, ["在人民代表大会闭会期间，根据本级人大常委会主任会议的提名，任免人民代表大会专门委员会的个别副主任委员、部分委员", "根据本级人大常委会主任会议的提名，任免人大常委会副秘书长，办公厅（室）、研究室、信访办公室主任、副主任，工作委员会主任、副主任、委员", "根据本级人大常委会主任会议的提名，任免人大常委会代表资格审查委员会主任委员、副主任委员、委员", "根据本级人大常委会主任会议的提名，通过特定问题调查委员会的主任委员、副主任委员、委员", "根据区县（自治县）人大常委会主任会议的提名，任免本级人民代表大会专门委员会办公室主任、副主任，人大常委会街道工作委员会主任、副主任、委员", "其他应当由本级人大常委会任免的人员"]⟩
theorem rule_d247b3f1c772_6 (i : Nat) (e : Evidence) :
    review check_d247b3f1c772_6 i e = positive check_d247b3f1c772_6.mode ↔
    e.scope check_d247b3f1c772_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d247b3f1c772_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d247b3f1c772_6 i e
example : tests check_d247b3f1c772_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第九条（节选）　市人大常委会依照下列规定决定任免、任免、批准任免国家审判机关、检察机关的人员：（一）根据市人大常委会主任会议的提名，决定任免中级人民法院院长，任免成渝金融法院院长；（二）根据市高级人民法院院长的提名，任免市高级人民法院和中级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，重庆两江新区人民法院（重庆自由贸易试验区人民法院）和重庆铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员；（三）根据成渝金融法院院长的提名，任免成渝金融法院副院长、审判委员会委员、庭长、副庭长、审判员；（四）根据市人民检察院检察长的提名，任免市人民检察院副检察长、检察委员会委员、检察员，决定任免人民检察院分院检察长，任免人民检察院分院副检察长、检察委员会委员、检察员，重庆市两江地区人民检察院（重庆铁路运输检察院）检察长、副检察长、检察委员会委员、检察员；（五）根据市人民检察院检察长的提请，批准任免区县（自治县）人民检察院检察长；（六）其他应当由市人大常委会决定任免、任免的人员。
按项核对办理规定
-/
def check_d247b3f1c772_9 : Rule :=
  ⟨"市人大常委会依照下列规定决定任免、任免、批准任免国家审判机关、检察机关的人员：", .standard, ["根据市人大常委会主任会议的提名，决定任免中级人民法院院长，任免成渝金融法院院长", "根据市高级人民法院院长的提名，任免市高级人民法院和中级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，重庆两江新区人民法院（重庆自由贸易试验区人民法院）和重庆铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员", "根据成渝金融法院院长的提名，任免成渝金融法院副院长、审判委员会委员、庭长、副庭长、审判员", "根据市人民检察院检察长的提名，任免市人民检察院副检察长、检察委员会委员、检察员，决定任免人民检察院分院检察长，任免人民检察院分院副检察长、检察委员会委员、检察员，重庆市两江地区人民检察院（重庆铁路运输检察院）检察长、副检察长、检察委员会委员、检察员", "根据市人民检察院检察长的提请，批准任免区县（自治县）人民检察院检察长", "其他应当由市人大常委会决定任免、任免的人员"]⟩
theorem rule_d247b3f1c772_9 (i : Nat) (e : Evidence) :
    review check_d247b3f1c772_9 i e = positive check_d247b3f1c772_9.mode ↔
    e.scope check_d247b3f1c772_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d247b3f1c772_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d247b3f1c772_9 i e
example : tests check_d247b3f1c772_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第十条（节选）　区县（自治县）人大常委会依照下列规定任免本级国家审判机关、检察机关的人员：（一）根据区县（自治县）人民法院院长的提名，任免人民法院副院长、审判委员会委员、庭长、副庭长、审判员、人民陪审员；（二）根据区县（自治县）人民检察院检察长的提名，任免人民检察院副检察长、检察委员会委员、检察员；（三）其他应当由区县（自治县）人大常委会任免的人员。
按项核对办理规定
-/
def check_d247b3f1c772_10 : Rule :=
  ⟨"区县（自治县）人大常委会依照下列规定任免本级国家审判机关、检察机关的人员：", .standard, ["根据区县（自治县）人民法院院长的提名，任免人民法院副院长、审判委员会委员、庭长、副庭长、审判员、人民陪审员", "根据区县（自治县）人民检察院检察长的提名，任免人民检察院副检察长、检察委员会委员、检察员", "其他应当由区县（自治县）人大常委会任免的人员"]⟩
theorem rule_d247b3f1c772_10 (i : Nat) (e : Evidence) :
    review check_d247b3f1c772_10 i e = positive check_d247b3f1c772_10.mode ↔
    e.scope check_d247b3f1c772_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d247b3f1c772_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d247b3f1c772_10 i e
example : tests check_d247b3f1c772_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第十条（节选）　下列规范性文件，应当报送区县（自治县）人大常委会备案：（一）区县（自治县）人民政府及其办公室制定的行政规范性文件；（二）区县（自治县）监察委员会制定的监察规范性文件；（三）区县（自治县）人民法院、人民检察院制定的司法规范性文件；（四）乡镇人民代表大会制定的规范性文件；（五）依法应当报送区县（自治县）人大常委会备案的其他规范性文件。
按项核对办理要求
-/
def check_db50c4654fe3_10 : Rule :=
  ⟨"下列规范性文件，应当报送区县（自治县）人大常委会备案：", .duty, ["区县（自治县）人民政府及其办公室制定的行政规范性文件", "区县（自治县）监察委员会制定的监察规范性文件", "区县（自治县）人民法院、人民检察院制定的司法规范性文件", "乡镇人民代表大会制定的规范性文件", "依法应当报送区县（自治县）人大常委会备案的其他规范性文件"]⟩
theorem rule_db50c4654fe3_10 (i : Nat) (e : Evidence) :
    review check_db50c4654fe3_10 i e = positive check_db50c4654fe3_10.mode ↔
    e.scope check_db50c4654fe3_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db50c4654fe3_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_db50c4654fe3_10 i e
example : tests check_db50c4654fe3_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第二十四条（节选）　对规范性文件进行审查，应当重点审查规范性文件是否存在下列情形：（一）与党中央重大决策部署不相符或者与国家重大改革方向不一致；（二）明显违背社会主义核心价值观和公序良俗；（三）超越权限，减损公民、法人和其他组织权利或者增加其义务；（四）违反法律、法规和上级或者本级人民代表大会及其常务委员会的决议、决定规定；（五）与法律、法规规定明显不一致，抵消、改变或者规避法律、法规规定；（六）违反法定程序；（七）采取的措施与其目的不符合比例原则；（八）因现实情况发生重大变化而不宜继续施行；（九）其他违反法律、法规或者明显不适当的情形。
按项核对办理要求
-/
def check_db50c4654fe3_24 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查规范性文件是否存在下列情形：", .duty, ["与党中央重大决策部署不相符或者与国家重大改革方向不一致", "明显违背社会主义核心价值观和公序良俗", "超越权限，减损公民、法人和其他组织权利或者增加其义务", "违反法律、法规和上级或者本级人民代表大会及其常务委员会的决议、决定规定", "与法律、法规规定明显不一致，抵消、改变或者规避法律、法规规定", "违反法定程序", "采取的措施与其目的不符合比例原则", "因现实情况发生重大变化而不宜继续施行", "其他违反法律、法规或者明显不适当的情形"]⟩
theorem rule_db50c4654fe3_24 (i : Nat) (e : Evidence) :
    review check_db50c4654fe3_24 i e = positive check_db50c4654fe3_24.mode ↔
    e.scope check_db50c4654fe3_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db50c4654fe3_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_db50c4654fe3_24 i e
example : tests check_db50c4654fe3_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第二十一条（节选）　办理下列土地房屋登记，登记机构应当实地查看:（一）集体土地所有权、土地使用权、房屋所有权初始登记和集体土地所有权变更登记；（二）在建工程抵押权登记；（三）因土地房屋灭失导致的注销登记；（四）需要实地查看的其他情形。
按项核对办理要求
-/
def check_093e81c0475a_21 : Rule :=
  ⟨"办理下列土地房屋登记，登记机构应当实地查看:", .duty, ["集体土地所有权、土地使用权、房屋所有权初始登记和集体土地所有权变更登记", "在建工程抵押权登记", "因土地房屋灭失导致的注销登记", "需要实地查看的其他情形"]⟩
theorem rule_093e81c0475a_21 (i : Nat) (e : Evidence) :
    review check_093e81c0475a_21 i e = positive check_093e81c0475a_21.mode ↔
    e.scope check_093e81c0475a_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_093e81c0475a_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_093e81c0475a_21 i e
example : tests check_093e81c0475a_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第二十条（节选）　下列范围内必须使用标准地名：（一）地名标志、交通标志、广告牌匾等标识；（二）通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息；（三）法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件；（四）辞书等工具类以及教材教辅等学习类公开出版物；（五）向社会公开的地图；（六）法律、行政法规规定应当使用标准地名的其他情形。
按项核对办理要求
-/
def check_57ba35863e8a_20 : Rule :=
  ⟨"下列范围内必须使用标准地名：", .duty, ["地名标志、交通标志、广告牌匾等标识", "通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息", "法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件", "辞书等工具类以及教材教辅等学习类公开出版物", "向社会公开的地图", "法律、行政法规规定应当使用标准地名的其他情形"]⟩
theorem rule_57ba35863e8a_20 (i : Nat) (e : Evidence) :
    review check_57ba35863e8a_20 i e = positive check_57ba35863e8a_20.mode ↔
    e.scope check_57ba35863e8a_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_57ba35863e8a_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_57ba35863e8a_20 i e
example : tests check_57ba35863e8a_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第三十二条（节选）　办理移植城市园林公共绿地内树木，砍伐城市园林树木，占用和临时占用城市园林绿地审批时，应当按照以下要求提供材料：（一）工程建设项目应当提交规划自然资源部门的行政许可文件和图纸，以及现场示意图或者定位图。（二）非工程建设项目应当提交项目主管部门的意见，以及现场示意图或者定位图。
按项核对办理要求
-/
def check_11d468cecb90_32 : Rule :=
  ⟨"办理移植城市园林公共绿地内树木，砍伐城市园林树木，占用和临时占用城市园林绿地审批时，应当按照以下要求提供材料：", .duty, ["工程建设项目应当提交规划自然资源部门的行政许可文件和图纸，以及现场示意图或者定位图", "非工程建设项目应当提交项目主管部门的意见，以及现场示意图或者定位图"]⟩
theorem rule_11d468cecb90_32 (i : Nat) (e : Evidence) :
    review check_11d468cecb90_32 i e = positive check_11d468cecb90_32.mode ↔
    e.scope check_11d468cecb90_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11d468cecb90_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_11d468cecb90_32 i e
example : tests check_11d468cecb90_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第六十一条（节选）　禁止在下列地点新建、改建、扩建产生油烟、异味、废气的餐饮服务、加工服务、服装干洗、机动车维修等项目：（一）居民住宅楼；（二）未配套设立专用烟道的商住综合楼；（三）商住综合楼内与居住层相邻的商业楼层。
按项核对明列禁止
-/
def check_01c5111672d9_61 : Rule :=
  ⟨"禁止在下列地点新建、改建、扩建产生油烟、异味、废气的餐饮服务、加工服务、服装干洗、机动车维修等项目：", .ban, ["居民住宅楼", "未配套设立专用烟道的商住综合楼", "商住综合楼内与居住层相邻的商业楼层"]⟩
theorem rule_01c5111672d9_61 (i : Nat) (e : Evidence) :
    review check_01c5111672d9_61 i e = positive check_01c5111672d9_61.mode ↔
    e.scope check_01c5111672d9_61.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01c5111672d9_61 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_01c5111672d9_61 i e
example : tests check_01c5111672d9_61 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十六条（节选）　归侨学生、归侨子女、华侨子女在本市升学按以下规定给予照顾：（一）华侨子女在本市监护人居住地入托、读幼儿园、小学、中学的，在办理手续和收费上应视同本市市民子女对待；（二）报考各类高等院校、中等职业学校和中学的，按国家和本市有关规定给予照顾。
按项核对办理规定
-/
def check_9c2f813d52fd_16 : Rule :=
  ⟨"归侨学生、归侨子女、华侨子女在本市升学按以下规定给予照顾：", .standard, ["华侨子女在本市监护人居住地入托、读幼儿园、小学、中学的，在办理手续和收费上应视同本市市民子女对待", "报考各类高等院校、中等职业学校和中学的，按国家和本市有关规定给予照顾"]⟩
theorem rule_9c2f813d52fd_16 (i : Nat) (e : Evidence) :
    review check_9c2f813d52fd_16 i e = positive check_9c2f813d52fd_16.mode ↔
    e.scope check_9c2f813d52fd_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c2f813d52fd_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c2f813d52fd_16 i e
example : tests check_9c2f813d52fd_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十五条（节选）　下列事项，应当召开村民小组会议进行：（一）选举、罢免和补选村民小组组长，审议村民小组组长的辞职请求；（二）审议本组村民代表的辞职请求，推选或者取消本组的村民代表；（三）评议村民小组组长的工作；（四）撤销或者变更村民小组组长不适当的决定；（五）法律、法规规定村民小组讨论决定的其他事项。
按项核对办理要求
-/
def check_ec5f7c1f0bbc_25 : Rule :=
  ⟨"下列事项，应当召开村民小组会议进行：", .duty, ["选举、罢免和补选村民小组组长，审议村民小组组长的辞职请求", "审议本组村民代表的辞职请求，推选或者取消本组的村民代表", "评议村民小组组长的工作", "撤销或者变更村民小组组长不适当的决定", "法律、法规规定村民小组讨论决定的其他事项"]⟩
theorem rule_ec5f7c1f0bbc_25 (i : Nat) (e : Evidence) :
    review check_ec5f7c1f0bbc_25 i e = positive check_ec5f7c1f0bbc_25.mode ↔
    e.scope check_ec5f7c1f0bbc_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec5f7c1f0bbc_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec5f7c1f0bbc_25 i e
example : tests check_ec5f7c1f0bbc_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十九条（节选）　村务公开按照下列程序进行：（一）村民委员会依法提出村务公开的具体方案；（二）村务监督委员会对方案进行审查并提出意见；（三）村民委员会会议讨论确定公开方案；（四）村民委员会按照规定的形式和时间公布公开方案确定的内容，并报乡、民族乡、镇人民政府备案。
按项核对办理规定
-/
def check_ec5f7c1f0bbc_29 : Rule :=
  ⟨"村务公开按照下列程序进行：", .standard, ["村民委员会依法提出村务公开的具体方案", "村务监督委员会对方案进行审查并提出意见", "村民委员会会议讨论确定公开方案", "村民委员会按照规定的形式和时间公布公开方案确定的内容，并报乡、民族乡、镇人民政府备案"]⟩
theorem rule_ec5f7c1f0bbc_29 (i : Nat) (e : Evidence) :
    review check_ec5f7c1f0bbc_29 i e = positive check_ec5f7c1f0bbc_29.mode ↔
    e.scope check_ec5f7c1f0bbc_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec5f7c1f0bbc_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec5f7c1f0bbc_29 i e
example : tests check_ec5f7c1f0bbc_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第二十一条（节选）　市、区县（自治县）教育等部门应当开展下列工作，推动川剧进校园：（一）将川剧纳入美育教育体系，因地制宜开展川剧教育活动；（二）支持学校建立多种类型的川剧兴趣小组、校园川剧社团、川剧工作坊等，支持建立川剧传承艺术特色学校；（三）支持有条件的学校聘请校外川剧从业人员担任兼职艺术教师；（四）支持川剧艺术表演团体以及从业人员到学校开展演出、讲座活动；（五）支持学校采取多种形式，组织学生免费欣赏优秀川剧演出；（六）支持搭建川剧教育、教学、科研成果展示平台，举办中小学川剧传习普及展演活动。
按项核对办理要求
-/
def check_4efb20da22f9_21 : Rule :=
  ⟨"市、区县（自治县）教育等部门应当开展下列工作，推动川剧进校园：", .duty, ["将川剧纳入美育教育体系，因地制宜开展川剧教育活动", "支持学校建立多种类型的川剧兴趣小组、校园川剧社团、川剧工作坊等，支持建立川剧传承艺术特色学校", "支持有条件的学校聘请校外川剧从业人员担任兼职艺术教师", "支持川剧艺术表演团体以及从业人员到学校开展演出、讲座活动", "支持学校采取多种形式，组织学生免费欣赏优秀川剧演出", "支持搭建川剧教育、教学、科研成果展示平台，举办中小学川剧传习普及展演活动"]⟩
theorem rule_4efb20da22f9_21 (i : Nat) (e : Evidence) :
    review check_4efb20da22f9_21 i e = positive check_4efb20da22f9_21.mode ↔
    e.scope check_4efb20da22f9_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4efb20da22f9_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4efb20da22f9_21 i e
example : tests check_4efb20da22f9_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第二十四条（节选）　市、区县（自治县）文化和旅游主管部门应当通过下列方式推动川剧与旅游深度融合发展，优化资源配置，发挥社会力量和市场机制作用：（一）鼓励和支持合理利用优秀人文资源和优质自然资源，推出具有川剧艺术特色的旅游演艺项目、沉浸式体验场景和主题旅游线路、研学旅游产品；（二）鼓励和支持川剧艺术表演团体创新演出观念，结合现有剧场、历史建筑、旅游景区、公共文化服务场所打造演艺新空间；（三）组织川剧艺术表演团队结合节庆、民俗、赛事、会展等活动，展示展演川剧艺术；（四）鼓励培育川剧旅游品牌，将川剧纳入旅游资源宣传推广，充分利用特技绝活等传播推广川剧文化；（五）鼓励开发具有川剧艺术特色和市场潜力的文化创意产品与服务；（六）其他推动川剧与旅游融合的产品与服务。
按项核对办理要求
-/
def check_4efb20da22f9_24 : Rule :=
  ⟨"市、区县（自治县）文化和旅游主管部门应当通过下列方式推动川剧与旅游深度融合发展，优化资源配置，发挥社会力量和市场机制作用：", .duty, ["鼓励和支持合理利用优秀人文资源和优质自然资源，推出具有川剧艺术特色的旅游演艺项目、沉浸式体验场景和主题旅游线路、研学旅游产品", "鼓励和支持川剧艺术表演团体创新演出观念，结合现有剧场、历史建筑、旅游景区、公共文化服务场所打造演艺新空间", "组织川剧艺术表演团队结合节庆、民俗、赛事、会展等活动，展示展演川剧艺术", "鼓励培育川剧旅游品牌，将川剧纳入旅游资源宣传推广，充分利用特技绝活等传播推广川剧文化", "鼓励开发具有川剧艺术特色和市场潜力的文化创意产品与服务", "其他推动川剧与旅游融合的产品与服务"]⟩
theorem rule_4efb20da22f9_24 (i : Nat) (e : Evidence) :
    review check_4efb20da22f9_24 i e = positive check_4efb20da22f9_24.mode ↔
    e.scope check_4efb20da22f9_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4efb20da22f9_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4efb20da22f9_24 i e
example : tests check_4efb20da22f9_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第二十五条（节选）　鼓励公民、法人和其他组织通过下列方式参与川剧保护传承：（一）依法设立川剧艺术表演团体或者群众性川剧组织；（二）开展川剧演出展示、传承普及推广等活动；（三）捐赠川剧相关文献档案、影音资料、实物，赞助川剧活动、提供设施场地等；（四）整理、翻译、出版川剧文献、典籍、影像等；（五）其他参与川剧保护传承的活动。
按项核对政策支持
-/
def check_4efb20da22f9_25 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过下列方式参与川剧保护传承：", .support, ["依法设立川剧艺术表演团体或者群众性川剧组织", "开展川剧演出展示、传承普及推广等活动", "捐赠川剧相关文献档案、影音资料、实物，赞助川剧活动、提供设施场地等", "整理、翻译、出版川剧文献、典籍、影像等", "其他参与川剧保护传承的活动"]⟩
theorem rule_4efb20da22f9_25 (i : Nat) (e : Evidence) :
    review check_4efb20da22f9_25 i e = positive check_4efb20da22f9_25.mode ↔
    e.scope check_4efb20da22f9_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4efb20da22f9_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4efb20da22f9_25 i e
example : tests check_4efb20da22f9_25 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十二条（节选）　水域市容环境卫生责任区的责任单位按照下列规定具体划分：（一）公共水域和江河的滩涂、岸坡等公共场地，由市或者区县（自治县）环境卫生管理单位负责；（二）港口、客货码头作业范围水域，由经营单位负责；（三）江河沿岸各类设施所在水域，由设施经营者或者所有者负责；（四）各类船舶上的垃圾、粪便、污水的收集、运输和处理，由船舶经营者或者所有者负责。
按项核对办理规定
-/
def check_2d3be3925d68_12 : Rule :=
  ⟨"水域市容环境卫生责任区的责任单位按照下列规定具体划分：", .standard, ["公共水域和江河的滩涂、岸坡等公共场地，由市或者区县（自治县）环境卫生管理单位负责", "港口、客货码头作业范围水域，由经营单位负责", "江河沿岸各类设施所在水域，由设施经营者或者所有者负责", "各类船舶上的垃圾、粪便、污水的收集、运输和处理，由船舶经营者或者所有者负责"]⟩
theorem rule_2d3be3925d68_12 (i : Nat) (e : Evidence) :
    review check_2d3be3925d68_12 i e = positive check_2d3be3925d68_12.mode ↔
    e.scope check_2d3be3925d68_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d3be3925d68_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d3be3925d68_12 i e
example : tests check_2d3be3925d68_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第十一条（节选）　从事建筑活动的下列企事业单位，应当向县级以上住房城乡建设主管部门申请资质等级，经国家有关部门或者住房城乡市建设主管部门审查合格，取得相应的资质证书后，方可在其资质等级许可的范围内从事建筑活动：（一）建筑工程勘察、设计单位；（二）建筑企业（包括房屋等土木建筑工程，线路管道和设备安装工程，室内外装饰、装修工程，大型维修工程，以及相关的建筑构配件和预拌混凝土生产等企业）；（三）工程监理单位、工程质量检测机构；（四）法律、法规和规章规定的其他单位。
按项核对办理要求
-/
def check_9502480e74c6_11 : Rule :=
  ⟨"从事建筑活动的下列企事业单位，应当向县级以上住房城乡建设主管部门申请资质等级，经国家有关部门或者住房城乡市建设主管部门审查合格，取得相应的资质证书后，方可在其资质等级许可的范围内从事建筑活动：", .duty, ["建筑工程勘察、设计单位", "建筑企业（包括房屋等土木建筑工程，线路管道和设备安装工程，室内外装饰、装修工程，大型维修工程，以及相关的建筑构配件和预拌混凝土生产等企业）", "工程监理单位、工程质量检测机构", "法律、法规和规章规定的其他单位"]⟩
theorem rule_9502480e74c6_11 (i : Nat) (e : Evidence) :
    review check_9502480e74c6_11 i e = positive check_9502480e74c6_11.mode ↔
    e.scope check_9502480e74c6_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9502480e74c6_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9502480e74c6_11 i e
example : tests check_9502480e74c6_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第十四条（节选）　下列建设工程勘察、设计应当实行招标发包：（一）大型基础设施、公用事业等关系社会公共利益、公众安全的；（二）全部或者部分使用国有资金投资或者国家融资的；（三）使用国际组织或者外国政府贷款、援助资金的。
按项核对办理要求
-/
def check_5bd4a108cdc1_14 : Rule :=
  ⟨"下列建设工程勘察、设计应当实行招标发包：", .duty, ["大型基础设施、公用事业等关系社会公共利益、公众安全的", "全部或者部分使用国有资金投资或者国家融资的", "使用国际组织或者外国政府贷款、援助资金的"]⟩
theorem rule_5bd4a108cdc1_14 (i : Nat) (e : Evidence) :
    review check_5bd4a108cdc1_14 i e = positive check_5bd4a108cdc1_14.mode ↔
    e.scope check_5bd4a108cdc1_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5bd4a108cdc1_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5bd4a108cdc1_14 i e
example : tests check_5bd4a108cdc1_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第十八条（节选）　应当招标发包申请直接发包，或者应当公开招标发包申请邀请招标发包的，应当在建设工程勘察、设计招标和发包前，向有关行政主管部门提供下列材料：（一）发包方式核准申请表或招标方式核准申请书；（二）建设工程选址意见书及附件；（三）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_5bd4a108cdc1_18 : Rule :=
  ⟨"应当招标发包申请直接发包，或者应当公开招标发包申请邀请招标发包的，应当在建设工程勘察、设计招标和发包前，向有关行政主管部门提供下列材料：", .duty, ["发包方式核准申请表或招标方式核准申请书", "建设工程选址意见书及附件", "法律、法规规定的其他材料"]⟩
theorem rule_5bd4a108cdc1_18 (i : Nat) (e : Evidence) :
    review check_5bd4a108cdc1_18 i e = positive check_5bd4a108cdc1_18.mode ↔
    e.scope check_5bd4a108cdc1_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5bd4a108cdc1_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5bd4a108cdc1_18 i e
example : tests check_5bd4a108cdc1_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第二十一条（节选）　户外广告不得含有下列内容：（一）违背社会公德和良好风尚的；（二）惊扰社会公众的；（三）损害未成年人身心健康的；（四）法律、法规规定不得含有的其他内容。
按项核对明列禁止
-/
def check_48c03fe9e630_21 : Rule :=
  ⟨"户外广告不得含有下列内容：", .ban, ["违背社会公德和良好风尚的", "惊扰社会公众的", "损害未成年人身心健康的", "法律、法规规定不得含有的其他内容"]⟩
theorem rule_48c03fe9e630_21 (i : Nat) (e : Evidence) :
    review check_48c03fe9e630_21 i e = positive check_48c03fe9e630_21.mode ↔
    e.scope check_48c03fe9e630_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48c03fe9e630_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48c03fe9e630_21 i e
example : tests check_48c03fe9e630_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十四条（节选）　维护乡风文明方面，遵守下列行为规范：（一）遵守村规民约，邻里和谐互助，共建平安乡村；（二）崇尚勤劳致富，抵制好逸恶劳、人情攀比；（三）保持房前屋后干净整洁，不违规焚烧秸秆；（四）保护乡村风貌，维护乡村良俗，传承乡村文脉；（五）其他维护乡风文明的行为规范。
按项核对办理规定
-/
def check_5d1e7e210deb_14 : Rule :=
  ⟨"维护乡风文明方面，遵守下列行为规范：", .standard, ["遵守村规民约，邻里和谐互助，共建平安乡村", "崇尚勤劳致富，抵制好逸恶劳、人情攀比", "保持房前屋后干净整洁，不违规焚烧秸秆", "保护乡村风貌，维护乡村良俗，传承乡村文脉", "其他维护乡风文明的行为规范"]⟩
theorem rule_5d1e7e210deb_14 (i : Nat) (e : Evidence) :
    review check_5d1e7e210deb_14 i e = positive check_5d1e7e210deb_14.mode ↔
    e.scope check_5d1e7e210deb_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d1e7e210deb_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d1e7e210deb_14 i e
example : tests check_5d1e7e210deb_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十八条（节选）　文明观赏方面，遵守下列行为规范：（一）遵守观赏礼仪，尊重运动员、教练员、裁判员、演职人员和其他观众，文明喝彩助威；（二）听从现场管理，不违规拍照、录音、录像；（三）爱护场馆设施、展品；（四）其他文明观赏的行为规范。
按项核对办理规定
-/
def check_5d1e7e210deb_18 : Rule :=
  ⟨"文明观赏方面，遵守下列行为规范：", .standard, ["遵守观赏礼仪，尊重运动员、教练员、裁判员、演职人员和其他观众，文明喝彩助威", "听从现场管理，不违规拍照、录音、录像", "爱护场馆设施、展品", "其他文明观赏的行为规范"]⟩
theorem rule_5d1e7e210deb_18 (i : Nat) (e : Evidence) :
    review check_5d1e7e210deb_18 i e = positive check_5d1e7e210deb_18.mode ↔
    e.scope check_5d1e7e210deb_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d1e7e210deb_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d1e7e210deb_18 i e
example : tests check_5d1e7e210deb_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第二十一条（节选）　维护校园文明方面，遵守下列行为规范：（一）坚持立德树人，培养优良校风、教风、学风，促进文明行为习惯养成；（二）遵守教师职业道德规范，不歧视、侮辱、体罚学生；（三）遵守学生守则，尊敬师长，不欺凌同学；（四）维护校园安宁，不聚众滋事，不扰乱教育教学秩序；（五）其他维护校园文明的行为规范。
按项核对办理规定
-/
def check_5d1e7e210deb_21 : Rule :=
  ⟨"维护校园文明方面，遵守下列行为规范：", .standard, ["坚持立德树人，培养优良校风、教风、学风，促进文明行为习惯养成", "遵守教师职业道德规范，不歧视、侮辱、体罚学生", "遵守学生守则，尊敬师长，不欺凌同学", "维护校园安宁，不聚众滋事，不扰乱教育教学秩序", "其他维护校园文明的行为规范"]⟩
theorem rule_5d1e7e210deb_21 (i : Nat) (e : Evidence) :
    review check_5d1e7e210deb_21 i e = positive check_5d1e7e210deb_21.mode ↔
    e.scope check_5d1e7e210deb_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d1e7e210deb_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d1e7e210deb_21 i e
example : tests check_5d1e7e210deb_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第二十四条（节选）　诚实守信方面，遵守下列行为规范：（一）信守承诺，自觉履行法定和约定义务；（二）诚信经营，不虚假宣传，不制假售假；（三）自觉履行生效法律文书；（四）其他诚实守信的文明行为规范。
按项核对办理规定
-/
def check_5d1e7e210deb_24 : Rule :=
  ⟨"诚实守信方面，遵守下列行为规范：", .standard, ["信守承诺，自觉履行法定和约定义务", "诚信经营，不虚假宣传，不制假售假", "自觉履行生效法律文书", "其他诚实守信的文明行为规范"]⟩
theorem rule_5d1e7e210deb_24 (i : Nat) (e : Evidence) :
    review check_5d1e7e210deb_24 i e = positive check_5d1e7e210deb_24.mode ↔
    e.scope check_5d1e7e210deb_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d1e7e210deb_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d1e7e210deb_24 i e
example : tests check_5d1e7e210deb_24 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十二条（节选）　直接形成的对国家和社会具有保存价值的下列材料，应当纳入归档范围：（一）反映机关、团体组织沿革和主要职能活动的；（二）反映国有企业事业单位主要研发、建设、生产、经营和服务活动，以及维护国有企业事业单位权益和职工权益的；（三）反映基层群众性自治组织城乡社区治理、服务活动的；（四）反映历史上各时期国家治理活动、经济科技发展、社会历史面貌、文化习俗、生态环境的；（五）法律、行政法规规定应当归档的。
按项核对办理要求
-/
def check_c2fc4ef72123_12 : Rule :=
  ⟨"直接形成的对国家和社会具有保存价值的下列材料，应当纳入归档范围：", .duty, ["反映机关、团体组织沿革和主要职能活动的", "反映国有企业事业单位主要研发、建设、生产、经营和服务活动，以及维护国有企业事业单位权益和职工权益的", "反映基层群众性自治组织城乡社区治理、服务活动的", "反映历史上各时期国家治理活动、经济科技发展、社会历史面貌、文化习俗、生态环境的", "法律、行政法规规定应当归档的"]⟩
theorem rule_c2fc4ef72123_12 (i : Nat) (e : Evidence) :
    review check_c2fc4ef72123_12 i e = positive check_c2fc4ef72123_12.mode ↔
    e.scope check_c2fc4ef72123_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2fc4ef72123_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2fc4ef72123_12 i e
example : tests check_c2fc4ef72123_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第二十条（节选）　禁止单位和个人在下列地区建造坟墓：（一）耕地、林地；（二）城市公园、风景名胜区、文物保护区；（三）水库、河流堤坝、水源保护区五百米以内；（四）铁路、公路主干线两侧。
按项核对明列禁止
-/
def check_30103694f75a_20 : Rule :=
  ⟨"禁止单位和个人在下列地区建造坟墓：", .ban, ["耕地、林地", "城市公园、风景名胜区、文物保护区", "水库、河流堤坝、水源保护区五百米以内", "铁路、公路主干线两侧"]⟩
theorem rule_30103694f75a_20 (i : Nat) (e : Evidence) :
    review check_30103694f75a_20 i e = positive check_30103694f75a_20.mode ↔
    e.scope check_30103694f75a_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30103694f75a_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_30103694f75a_20 i e
example : tests check_30103694f75a_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十三条（节选）　地方金融管理部门应当加强与国务院金融管理部门在渝机构以及有关部门的协作，推动金融机构做好以下工作：（一）发布信贷政策、金融产品、优惠政策等信息；（二）根据民营经济组织行业类别、融资特点开发多元化、多层次、精准适配的金融产品，加大对科技创新、绿色低碳等重点领域民营经济组织的支持力度；（三）在风险可控前提下简化贷款审批条件和程序，合理确定贷款期限；（四）优化民营经济组织授信评价流程；（五）依法接受符合贷款业务需要的担保方式，提供应收账款、仓单、提单、股权、知识产权等权利质押贷款；（六）合理调整民营经济组织信用贷款规模，发展免担保、免抵押信用贷款业务；（七）对暂时有困难但产品有市场、项目有发展前景、技术有市场竞争力的民营经济组织，推进贷款接续，不盲目停贷、压贷、抽贷、断贷。
按项核对列明工作
-/
def check_b9136bcbbbc2_23 : Rule :=
  ⟨"地方金融管理部门应当加强与国务院金融管理部门在渝机构以及有关部门的协作，推动金融机构做好以下工作：", .task, ["发布信贷政策、金融产品、优惠政策等信息", "根据民营经济组织行业类别、融资特点开发多元化、多层次、精准适配的金融产品，加大对科技创新、绿色低碳等重点领域民营经济组织的支持力度", "在风险可控前提下简化贷款审批条件和程序，合理确定贷款期限", "优化民营经济组织授信评价流程", "依法接受符合贷款业务需要的担保方式，提供应收账款、仓单、提单、股权、知识产权等权利质押贷款", "合理调整民营经济组织信用贷款规模，发展免担保、免抵押信用贷款业务", "对暂时有困难但产品有市场、项目有发展前景、技术有市场竞争力的民营经济组织，推进贷款接续，不盲目停贷、压贷、抽贷、断贷"]⟩
theorem rule_b9136bcbbbc2_23 (i : Nat) (e : Evidence) :
    review check_b9136bcbbbc2_23 i e = positive check_b9136bcbbbc2_23.mode ↔
    e.scope check_b9136bcbbbc2_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9136bcbbbc2_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b9136bcbbbc2_23 i e
example : tests check_b9136bcbbbc2_23 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十二条（节选）　禁止在下列区域内建立畜禽养殖场、发展养殖专业户：（一）饮用水水源保护区、风景名胜区、湿地公园、森林公园；（二）自然保护区的核心保护区；（三）中心城区各街道辖区，其他区县（自治县）的城市建成区以及绕城高速公路环线以内的其他区域，以及除前述区域以外的其他城镇居民区、文化教育科学研究区等人口集中区域；（四）长江干流和重要支流水域及其两百米内的陆域；（五）法律、法规规定需特殊保护的其他区域。
按项核对明列禁止
-/
def check_a2ce1adef102_42 : Rule :=
  ⟨"禁止在下列区域内建立畜禽养殖场、发展养殖专业户：", .ban, ["饮用水水源保护区、风景名胜区、湿地公园、森林公园", "自然保护区的核心保护区", "中心城区各街道辖区，其他区县（自治县）的城市建成区以及绕城高速公路环线以内的其他区域，以及除前述区域以外的其他城镇居民区、文化教育科学研究区等人口集中区域", "长江干流和重要支流水域及其两百米内的陆域", "法律、法规规定需特殊保护的其他区域"]⟩
theorem rule_a2ce1adef102_42 (i : Nat) (e : Evidence) :
    review check_a2ce1adef102_42 i e = positive check_a2ce1adef102_42.mode ↔
    e.scope check_a2ce1adef102_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a2ce1adef102_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a2ce1adef102_42 i e
example : tests check_a2ce1adef102_42 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第十一条（节选）　价格认定按照下列程序进行：（一）提出协助；（二）受理；（三）调查、勘验、测算、论证等；（四）作出结论；（五）送达。
按项核对办理规定
-/
def check_8bf2674a0b5d_11 : Rule :=
  ⟨"价格认定按照下列程序进行：", .standard, ["提出协助", "受理", "调查、勘验、测算、论证等", "作出结论", "送达"]⟩
theorem rule_8bf2674a0b5d_11 (i : Nat) (e : Evidence) :
    review check_8bf2674a0b5d_11 i e = positive check_8bf2674a0b5d_11.mode ↔
    e.scope check_8bf2674a0b5d_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8bf2674a0b5d_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8bf2674a0b5d_11 i e
example : tests check_8bf2674a0b5d_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第二十条（节选）　价格认定结论书应当包括以下内容，并加盖价格认定机构印章：（一）提出机关、提出日期、提出机关提交的材料；（二）价格认定财物或者标的、目的、范围和内容；（三）价格认定基准日期；（四）价格认定依据；（五）价格认定方法和过程；（六）价格认定结论；（七）对价格认定结论提出异议的途径；（八）其他需要说明的事项；（九）作出价格认定结论的日期。
按项核对办理要求
-/
def check_8bf2674a0b5d_20 : Rule :=
  ⟨"价格认定结论书应当包括以下内容，并加盖价格认定机构印章：", .duty, ["提出机关、提出日期、提出机关提交的材料", "价格认定财物或者标的、目的、范围和内容", "价格认定基准日期", "价格认定依据", "价格认定方法和过程", "价格认定结论", "对价格认定结论提出异议的途径", "其他需要说明的事项", "作出价格认定结论的日期"]⟩
theorem rule_8bf2674a0b5d_20 (i : Nat) (e : Evidence) :
    review check_8bf2674a0b5d_20 i e = positive check_8bf2674a0b5d_20.mode ↔
    e.scope check_8bf2674a0b5d_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8bf2674a0b5d_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8bf2674a0b5d_20 i e
example : tests check_8bf2674a0b5d_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第十二条（节选）　使用港口岸线应当符合港口总体规划、港区控制性详细规划以及国家规定的其他要求，并按照下列规定取得港口岸线使用许可：（一）申请使用港口深水岸线建设港口设施的，按照国家规定由市交通主管部门征求市发展改革部门和市三峡水库管理部门意见后，自受理之日起二十个工作日内转报国务院交通行政部门审批；（二）在规划四级及其以上航道内建设港口设施使用港口非深水岸线或者其他用途使用港口岸线的，由市港航管理机构自受理之日起二十个工作日内作出决定，并报市交通主管部门备案；（三）在规划四级以下航道内建设港口设施或者其他用途使用港口岸线的，由港口岸线所在地的交通主管部门，自受理之日起二十个工作日内作出决定，并报市港航管理机构备案。
按项核对办理要求
-/
def check_cc0e1a55e400_12 : Rule :=
  ⟨"使用港口岸线应当符合港口总体规划、港区控制性详细规划以及国家规定的其他要求，并按照下列规定取得港口岸线使用许可：", .duty, ["申请使用港口深水岸线建设港口设施的，按照国家规定由市交通主管部门征求市发展改革部门和市三峡水库管理部门意见后，自受理之日起二十个工作日内转报国务院交通行政部门审批", "在规划四级及其以上航道内建设港口设施使用港口非深水岸线或者其他用途使用港口岸线的，由市港航管理机构自受理之日起二十个工作日内作出决定，并报市交通主管部门备案", "在规划四级以下航道内建设港口设施或者其他用途使用港口岸线的，由港口岸线所在地的交通主管部门，自受理之日起二十个工作日内作出决定，并报市港航管理机构备案"]⟩
theorem rule_cc0e1a55e400_12 (i : Nat) (e : Evidence) :
    review check_cc0e1a55e400_12 i e = positive check_cc0e1a55e400_12.mode ↔
    e.scope check_cc0e1a55e400_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cc0e1a55e400_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cc0e1a55e400_12 i e
example : tests check_cc0e1a55e400_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第九条（节选）　物业管理区域按照下列规定划定：（一）新建物业项目，包括分期建设或者两个以上单位共同开发建设的项目，应当按照其建设项目确定的用地范围，划分为一个物业管理区域。（二）新建物业项目内住宅和非住宅等不同物业类型，具有独立的配套设施设备并能够独立管理的，可以划分为不同的物业管理区域。（三）原有物业项目内，已分割成两个以上相对封闭区域的，在明确配套设施设备管理、维护责任的情况下，可以划分为不同的物业管理区域。（四）原有建筑规模较小的相邻物业项目，可以合并为一个物业管理区域。
按项核对办理规定
-/
def check_53b44a05d5c7_9 : Rule :=
  ⟨"物业管理区域按照下列规定划定：", .standard, ["新建物业项目，包括分期建设或者两个以上单位共同开发建设的项目，应当按照其建设项目确定的用地范围，划分为一个物业管理区域", "新建物业项目内住宅和非住宅等不同物业类型，具有独立的配套设施设备并能够独立管理的，可以划分为不同的物业管理区域", "原有物业项目内，已分割成两个以上相对封闭区域的，在明确配套设施设备管理、维护责任的情况下，可以划分为不同的物业管理区域", "原有建筑规模较小的相邻物业项目，可以合并为一个物业管理区域"]⟩
theorem rule_53b44a05d5c7_9 (i : Nat) (e : Evidence) :
    review check_53b44a05d5c7_9 i e = positive check_53b44a05d5c7_9.mode ↔
    e.scope check_53b44a05d5c7_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53b44a05d5c7_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53b44a05d5c7_9 i e
example : tests check_53b44a05d5c7_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十四条（节选）　业主大会成立前，需要利用共有部位、共有设施设备进行经营的，应当在前期物业服务合同或者管理规约中约定下列事项：（一）可以开展经营的场地范围；（二）电梯、电梯外大堂等部位设置广告的标准及要求；（三）不同类型、区域的场地有偿利用的最低收费标准；（四）物业服务企业管理服务费用的标准，比例不得超过所得收入的百分之三十；（五）公共收益的财务管理要求；（六）相关的合同、会计凭证的建档保管、公示及查询办法；（七）公共收益收支情况的定期公示与审计办法；（八）对可能影响业主公共利益的经营性活动的禁止性要求。
按项核对办理要求
-/
def check_53b44a05d5c7_84 : Rule :=
  ⟨"业主大会成立前，需要利用共有部位、共有设施设备进行经营的，应当在前期物业服务合同或者管理规约中约定下列事项：", .duty, ["可以开展经营的场地范围", "电梯、电梯外大堂等部位设置广告的标准及要求", "不同类型、区域的场地有偿利用的最低收费标准", "物业服务企业管理服务费用的标准，比例不得超过所得收入的百分之三十", "公共收益的财务管理要求", "相关的合同、会计凭证的建档保管、公示及查询办法", "公共收益收支情况的定期公示与审计办法", "对可能影响业主公共利益的经营性活动的禁止性要求"]⟩
theorem rule_53b44a05d5c7_84 (i : Nat) (e : Evidence) :
    review check_53b44a05d5c7_84 i e = positive check_53b44a05d5c7_84.mode ↔
    e.scope check_53b44a05d5c7_84.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53b44a05d5c7_84 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53b44a05d5c7_84 i e
example : tests check_53b44a05d5c7_84 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十六条（节选）　保修期满后物业维修、更新、改造的费用，按照下列规定承担：（一）专有部分的维修、更新、改造费用，由专有部分业主承担；（二）部分共有部分的维修、更新、改造费用，由部分共有的业主分担；（三）全体共有部分的维修、更新、改造费用，由全体业主分担。
按项核对办理规定
-/
def check_53b44a05d5c7_86 : Rule :=
  ⟨"保修期满后物业维修、更新、改造的费用，按照下列规定承担：", .standard, ["专有部分的维修、更新、改造费用，由专有部分业主承担", "部分共有部分的维修、更新、改造费用，由部分共有的业主分担", "全体共有部分的维修、更新、改造费用，由全体业主分担"]⟩
theorem rule_53b44a05d5c7_86 (i : Nat) (e : Evidence) :
    review check_53b44a05d5c7_86 i e = positive check_53b44a05d5c7_86.mode ↔
    e.scope check_53b44a05d5c7_86.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53b44a05d5c7_86 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53b44a05d5c7_86 i e
example : tests check_53b44a05d5c7_86 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第二十六条（节选）　餐厨垃圾产生单位应当定期向所在地的区县（自治县）城市管理主管部门申报餐厨垃圾的种类、数量等基本情况，并按照下列规定投放餐厨垃圾：（一）设置符合标准的餐厨垃圾收集专用容器，保持收集容器完好、密闭、整洁，按照约定时间将收集容器放置于指定收集地点，并保持容器摆放用地周边干净、整洁，其他时间段应当将收集容器放置于单位内；（二）按照环境保护管理的有关规定，安装油水分离器或者隔油池等污染防治设施；（三）将餐厨垃圾交给符合规定的收集、运输单位。
按项核对办理要求
-/
def check_087a2ec4ec71_26 : Rule :=
  ⟨"餐厨垃圾产生单位应当定期向所在地的区县（自治县）城市管理主管部门申报餐厨垃圾的种类、数量等基本情况，并按照下列规定投放餐厨垃圾：", .duty, ["设置符合标准的餐厨垃圾收集专用容器，保持收集容器完好、密闭、整洁，按照约定时间将收集容器放置于指定收集地点，并保持容器摆放用地周边干净、整洁，其他时间段应当将收集容器放置于单位内", "按照环境保护管理的有关规定，安装油水分离器或者隔油池等污染防治设施", "将餐厨垃圾交给符合规定的收集、运输单位"]⟩
theorem rule_087a2ec4ec71_26 (i : Nat) (e : Evidence) :
    review check_087a2ec4ec71_26 i e = positive check_087a2ec4ec71_26.mode ↔
    e.scope check_087a2ec4ec71_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_087a2ec4ec71_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_087a2ec4ec71_26 i e
example : tests check_087a2ec4ec71_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第三条（节选）　矛盾纠纷多元化解工作遵循下列原则：（一）尊重当事人意愿，鼓励先行和解、调解；（二）公平、公正、便民、高效；（三）不得违反法律法规、国家政策，不得违背公序良俗；（四）预防与化解相结合，注重实质性解决争议。
按项核对办理规定
-/
def check_1200e13e8daf_3 : Rule :=
  ⟨"矛盾纠纷多元化解工作遵循下列原则：", .standard, ["尊重当事人意愿，鼓励先行和解、调解", "公平、公正、便民、高效", "不得违反法律法规、国家政策，不得违背公序良俗", "预防与化解相结合，注重实质性解决争议"]⟩
theorem rule_1200e13e8daf_3 (i : Nat) (e : Evidence) :
    review check_1200e13e8daf_3 i e = positive check_1200e13e8daf_3.mode ↔
    e.scope check_1200e13e8daf_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1200e13e8daf_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1200e13e8daf_3 i e
example : tests check_1200e13e8daf_3 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十四条（节选）　本市实行以下有利于节能的价格政策，引导用能单位和个人节能：（一）对电力用户实行峰谷分时电价、季节性电价、可中断负荷电价制度，鼓励电力用户合理调整用电负荷；（二）对钢铁、有色金属、建材、化工和其他主要耗能行业的企业，分淘汰、限制、允许和鼓励类实行差别电价政策；（三）对高耗能行业的企业按照规定实行阶梯电价政策；（四）对能源消耗超过国家强制性单位产品能耗限额标准的企业，实行惩罚性电价政策；（五）对居民实行阶梯电价和阶梯气价政策；（六）其他依法确定有利于节能的价格政策。
按项核对政策支持
-/
def check_e23e4cd68bef_34 : Rule :=
  ⟨"本市实行以下有利于节能的价格政策，引导用能单位和个人节能：", .support, ["对电力用户实行峰谷分时电价、季节性电价、可中断负荷电价制度，鼓励电力用户合理调整用电负荷", "对钢铁、有色金属、建材、化工和其他主要耗能行业的企业，分淘汰、限制、允许和鼓励类实行差别电价政策", "对高耗能行业的企业按照规定实行阶梯电价政策", "对能源消耗超过国家强制性单位产品能耗限额标准的企业，实行惩罚性电价政策", "对居民实行阶梯电价和阶梯气价政策", "其他依法确定有利于节能的价格政策"]⟩
theorem rule_e23e4cd68bef_34 (i : Nat) (e : Evidence) :
    review check_e23e4cd68bef_34 i e = positive check_e23e4cd68bef_34.mode ↔
    e.scope check_e23e4cd68bef_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e23e4cd68bef_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e23e4cd68bef_34 i e
example : tests check_e23e4cd68bef_34 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十条（节选）　教育部门应当对见义勇为人员以及因见义勇为死亡或者致残人员的子女给予下列优待：（一）在同等条件下优先安排进入公办幼儿园；（二）义务教育阶段，按照就近入学的原则安排在公办学校就读；（三）参加中考、高考的，按照国家和本市相关规定给予优待。
按项核对办理要求
-/
def check_96d0ed89e8f3_20 : Rule :=
  ⟨"教育部门应当对见义勇为人员以及因见义勇为死亡或者致残人员的子女给予下列优待：", .duty, ["在同等条件下优先安排进入公办幼儿园", "义务教育阶段，按照就近入学的原则安排在公办学校就读", "参加中考、高考的，按照国家和本市相关规定给予优待"]⟩
theorem rule_96d0ed89e8f3_20 (i : Nat) (e : Evidence) :
    review check_96d0ed89e8f3_20 i e = positive check_96d0ed89e8f3_20.mode ↔
    e.scope check_96d0ed89e8f3_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96d0ed89e8f3_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_96d0ed89e8f3_20 i e
example : tests check_96d0ed89e8f3_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第三十二条（节选）　经清理，对规范性文件应当区分下列情形作出处理：（一）规范性文件不存在合法性、适当性等问题且仍需适用的，规范性文件继续实施；（二）规范性文件的部分规定存在合法性、适当性等问题，但需要继续适用的，由制定机关依法予以修改；（三）规范性文件不需要继续适用或者存在合法性、适当性等问题但无修改必要的，由制定机关依法予以废止。
按项核对办理要求
-/
def check_4b078fa4f571_32 : Rule :=
  ⟨"经清理，对规范性文件应当区分下列情形作出处理：", .duty, ["规范性文件不存在合法性、适当性等问题且仍需适用的，规范性文件继续实施", "规范性文件的部分规定存在合法性、适当性等问题，但需要继续适用的，由制定机关依法予以修改", "规范性文件不需要继续适用或者存在合法性、适当性等问题但无修改必要的，由制定机关依法予以废止"]⟩
theorem rule_4b078fa4f571_32 (i : Nat) (e : Evidence) :
    review check_4b078fa4f571_32 i e = positive check_4b078fa4f571_32.mode ↔
    e.scope check_4b078fa4f571_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b078fa4f571_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4b078fa4f571_32 i e
example : tests check_4b078fa4f571_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十八条（节选）　水表、电能表、天然气表、煤气表按以下规定实行首次强制检定：（一）经营者在本市销售的，由该经营者向本市质量技术监督行政管理部门申请检定；（二）从本市以外采购并直接在本市安装、使用的，由采购者向本市质量技术监督行政管理部门申请检定；（三）本市对同一只水表、电能表、天然气表、煤气表的首次强制检定只进行一次，不得重复检定。
按项核对办理规定
-/
def check_450c84cac489_28 : Rule :=
  ⟨"水表、电能表、天然气表、煤气表按以下规定实行首次强制检定：", .standard, ["经营者在本市销售的，由该经营者向本市质量技术监督行政管理部门申请检定", "从本市以外采购并直接在本市安装、使用的，由采购者向本市质量技术监督行政管理部门申请检定", "本市对同一只水表、电能表、天然气表、煤气表的首次强制检定只进行一次，不得重复检定"]⟩
theorem rule_450c84cac489_28 (i : Nat) (e : Evidence) :
    review check_450c84cac489_28 i e = positive check_450c84cac489_28.mode ↔
    e.scope check_450c84cac489_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_450c84cac489_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_450c84cac489_28 i e
example : tests check_450c84cac489_28 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三十九条（节选）　机动车在没有限速标志、标线的道路上行驶不得超过下列最高行驶速度：（一）没有道路中心线的道路，城市道路为每小时三十公里，公路为每小时四十公里；（二）同方向只有一条机动车道的道路，城市道路为每小时五十公里，公路和封闭的机动车专用道路为每小时七十公里；（三）同方向划有两条以上机动车道的道路，城市道路为每小时七十公里，公路和封闭的机动车专用道路为每小时八十公里。
按项核对明列禁止
-/
def check_01e10a361e8c_39 : Rule :=
  ⟨"机动车在没有限速标志、标线的道路上行驶不得超过下列最高行驶速度：", .ban, ["没有道路中心线的道路，城市道路为每小时三十公里，公路为每小时四十公里", "同方向只有一条机动车道的道路，城市道路为每小时五十公里，公路和封闭的机动车专用道路为每小时七十公里", "同方向划有两条以上机动车道的道路，城市道路为每小时七十公里，公路和封闭的机动车专用道路为每小时八十公里"]⟩
theorem rule_01e10a361e8c_39 (i : Nat) (e : Evidence) :
    review check_01e10a361e8c_39 i e = positive check_01e10a361e8c_39.mode ↔
    e.scope check_01e10a361e8c_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01e10a361e8c_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_01e10a361e8c_39 i e
example : tests check_01e10a361e8c_39 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十九条（节选）　遗体接受单位接到通知后，应当派遣工作人员在十二个小时内到达现场，并按照下列程序接受遗体：（一）出示遗体接受单位的工作证件；（二）核实捐献人的身份信息和死亡证明；（三）完成遗体交接，开具遗体捐献证明，通知原登记机构。
按项核对办理要求
-/
def check_68808a260b78_19 : Rule :=
  ⟨"遗体接受单位接到通知后，应当派遣工作人员在十二个小时内到达现场，并按照下列程序接受遗体：", .duty, ["出示遗体接受单位的工作证件", "核实捐献人的身份信息和死亡证明", "完成遗体交接，开具遗体捐献证明，通知原登记机构"]⟩
theorem rule_68808a260b78_19 (i : Nat) (e : Evidence) :
    review check_68808a260b78_19 i e = positive check_68808a260b78_19.mode ↔
    e.scope check_68808a260b78_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68808a260b78_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_68808a260b78_19 i e
example : tests check_68808a260b78_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第二十九条（节选）　文化主管部门根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和保护单位开展传承、传播活动：（一）提供必要的传承场所；（二）提供必要的经费资助其开展授徒、传艺、交流等活动；（三）支持其参与社会公益性活动；（四）资助有关技艺资料的整理、出版；（五）资助非物质文化遗产传承基地建设；（六）指导其依法保护享有的知识产权；（七）支持其开展传承、传播活动的其他措施。
按项核对政策支持
-/
def check_004e049e1fa0_29 : Rule :=
  ⟨"文化主管部门根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和保护单位开展传承、传播活动：", .support, ["提供必要的传承场所", "提供必要的经费资助其开展授徒、传艺、交流等活动", "支持其参与社会公益性活动", "资助有关技艺资料的整理、出版", "资助非物质文化遗产传承基地建设", "指导其依法保护享有的知识产权", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_004e049e1fa0_29 (i : Nat) (e : Evidence) :
    review check_004e049e1fa0_29 i e = positive check_004e049e1fa0_29.mode ↔
    e.scope check_004e049e1fa0_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_004e049e1fa0_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_004e049e1fa0_29 i e
example : tests check_004e049e1fa0_29 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二十五条（节选）　市、区县（自治县）政府财政、税务、金融、统计、国资、人力社保等部门应当及时将下列预算相关资料抄送本级人大财经委、人大常委会预算工委：（一）预算支出政策的相关文件；（二）每月预算执行分析情况；（三）部门预决算和对下级政府转移支付的批复情况；（四）半年及年度政府采购情况；（五）年度绩效目标编制、执行及评价情况；（六）预算监督管理中发现的问题处理情况；（七）预算信息公开情况；（八）国有资本管理和营运情况；（九）社会保险基金收支管理和保值、增值情况；（十）税务、金融、统计方面的资料；（十一）其他与预算执行相关的资料。
按项核对办理要求
-/
def check_cba3fcc5f6a4_25 : Rule :=
  ⟨"市、区县（自治县）政府财政、税务、金融、统计、国资、人力社保等部门应当及时将下列预算相关资料抄送本级人大财经委、人大常委会预算工委：", .duty, ["预算支出政策的相关文件", "每月预算执行分析情况", "部门预决算和对下级政府转移支付的批复情况", "半年及年度政府采购情况", "年度绩效目标编制、执行及评价情况", "预算监督管理中发现的问题处理情况", "预算信息公开情况", "国有资本管理和营运情况", "社会保险基金收支管理和保值、增值情况", "税务、金融、统计方面的资料", "其他与预算执行相关的资料"]⟩
theorem rule_cba3fcc5f6a4_25 (i : Nat) (e : Evidence) :
    review check_cba3fcc5f6a4_25 i e = positive check_cba3fcc5f6a4_25.mode ↔
    e.scope check_cba3fcc5f6a4_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cba3fcc5f6a4_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cba3fcc5f6a4_25 i e
example : tests check_cba3fcc5f6a4_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第二十九条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）进行影视拍摄或举办集会、游乐、体育、文化等大型活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_582f013a7e63_29 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "进行影视拍摄或举办集会、游乐、体育、文化等大型活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_582f013a7e63_29 (i : Nat) (e : Evidence) :
    review check_582f013a7e63_29 i e = positive check_582f013a7e63_29.mode ↔
    e.scope check_582f013a7e63_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_582f013a7e63_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_582f013a7e63_29 i e
example : tests check_582f013a7e63_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第二十三条（节选）　商务部门应当会同文化旅游、市场监管、知识产权等部门采取下列措施，加强重庆火锅品牌建设，提升重庆火锅品牌的知名度和影响力：（一）支持申请重庆火锅相关商标、地理标志，申报“中华老字号”“重庆老字号”；（二）培育重庆火锅品牌企业、品牌门店、品牌街区、品牌活动；（三）支持打造重庆火锅区域品牌，创设、推广区域品牌形象标识；（四）加强重庆火锅知识产权保护，依法查处侵权行为。
按项核对办理要求
-/
def check_e17ec1af8ed5_23 : Rule :=
  ⟨"商务部门应当会同文化旅游、市场监管、知识产权等部门采取下列措施，加强重庆火锅品牌建设，提升重庆火锅品牌的知名度和影响力：", .duty, ["支持申请重庆火锅相关商标、地理标志，申报“中华老字号”“重庆老字号”", "培育重庆火锅品牌企业、品牌门店、品牌街区、品牌活动", "支持打造重庆火锅区域品牌，创设、推广区域品牌形象标识", "加强重庆火锅知识产权保护，依法查处侵权行为"]⟩
theorem rule_e17ec1af8ed5_23 (i : Nat) (e : Evidence) :
    review check_e17ec1af8ed5_23 i e = positive check_e17ec1af8ed5_23.mode ↔
    e.scope check_e17ec1af8ed5_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e17ec1af8ed5_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e17ec1af8ed5_23 i e
example : tests check_e17ec1af8ed5_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
