import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十一条（节选）　海关应当为区内的下列贸易业务建立便利化的监管制度：（一）转口贸易；（二）海运货物直接运输；（三）中资非五星旗船沿海捎带业务；（四）超大超限货物；（五）企业研发所需进口设备及材料；（六）其他可以实行便利化监管制度的贸易业务。
连续编号分项核对·列举事项的分项归属
-/
def check_717d784f77f3_21 : Rule :=
  ⟨"海关应当为区内的下列贸易业务建立便利化的监管制度：", .candidate, ["转口贸易", "海运货物直接运输", "中资非五星旗船沿海捎带业务", "超大超限货物", "企业研发所需进口设备及材料", "其他可以实行便利化监管制度的贸易业务"]⟩
theorem rule_717d784f77f3_21 (e : Evidence) :
    confirmed check_717d784f77f3_21 e = true ↔ e.sameCase = true ∧ e.common check_717d784f77f3_21.head = .yes ∧
      (∃ s ∈ check_717d784f77f3_21.items, matched check_717d784f77f3_21 e s = true) ∧
      (requiresAll check_717d784f77f3_21.mode = true → ∀ s ∈ check_717d784f77f3_21.items, accounted check_717d784f77f3_21 e s = true) :=
  confirmed_iff check_717d784f77f3_21 e
set_option maxRecDepth 4096 in
example : tests check_717d784f77f3_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十条（节选）　工程保护范围按照下列标准划定：（一）大伙房水库、观音阁水库、葠窝水库、汤河水库、清河水库、柴河水库、闹德海水库、白石水库工程管理范围边界向外延伸至库区分水岭脊线以内的区域以及水库回水方向工程管理范围向外延伸至二千米（不超过分水岭脊线）以内的区域；水库坝下工程管理范围边界向外延伸至二百米以内的区域；（二）石佛寺水库工程管理范围边界向外延伸至二百米以内的区域以及水库回水方向工程管理范围向外延伸至二千米以内的区域；（三）西江水库、凤鸣水库，有堤坝段由工程管理范围边界向外延伸至一百米以内的区域，无堤坝段由工程管理范围边界向外延伸至分水岭脊线以内的区域；（四）输水隧洞、地下输水管道上方地面和从其两侧边界向外延伸至五十米以内的地表范围，以及从输水隧洞、地下输水管道外周向外延伸至五十米范围内的地下空间；穿越河道的，由输水隧洞、地下输水管道上方两侧外边界向河道上游延伸至一千米、下游延伸至二千米以内的区域；（五）使用现有河道作为输水渠道的，由使用河段的工程管理范围边界向河道上游延伸至一千米以内的区域；（六）取水口、泵站、电站、配水站、阀井、检修道等其他工程附属设施，由工程管理范围边界向外延伸至五十米以内的区域；（七）通信光缆、输变电线路等工程附属设施的保护范围依照有关规定确定。
连续编号分项核对·列举事项的分项归属
-/
def check_16a55e2d1ea0_10 : Rule :=
  ⟨"工程保护范围按照下列标准划定：", .candidate, ["大伙房水库、观音阁水库、葠窝水库、汤河水库、清河水库、柴河水库、闹德海水库、白石水库工程管理范围边界向外延伸至库区分水岭脊线以内的区域以及水库回水方向工程管理范围向外延伸至二千米（不超过分水岭脊线）以内的区域；水库坝下工程管理范围边界向外延伸至二百米以内的区域", "石佛寺水库工程管理范围边界向外延伸至二百米以内的区域以及水库回水方向工程管理范围向外延伸至二千米以内的区域", "西江水库、凤鸣水库，有堤坝段由工程管理范围边界向外延伸至一百米以内的区域，无堤坝段由工程管理范围边界向外延伸至分水岭脊线以内的区域", "输水隧洞、地下输水管道上方地面和从其两侧边界向外延伸至五十米以内的地表范围，以及从输水隧洞、地下输水管道外周向外延伸至五十米范围内的地下空间；穿越河道的，由输水隧洞、地下输水管道上方两侧外边界向河道上游延伸至一千米、下游延伸至二千米以内的区域", "使用现有河道作为输水渠道的，由使用河段的工程管理范围边界向河道上游延伸至一千米以内的区域", "取水口、泵站、电站、配水站、阀井、检修道等其他工程附属设施，由工程管理范围边界向外延伸至五十米以内的区域", "通信光缆、输变电线路等工程附属设施的保护范围依照有关规定确定"]⟩
theorem rule_16a55e2d1ea0_10 (e : Evidence) :
    confirmed check_16a55e2d1ea0_10 e = true ↔ e.sameCase = true ∧ e.common check_16a55e2d1ea0_10.head = .yes ∧
      (∃ s ∈ check_16a55e2d1ea0_10.items, matched check_16a55e2d1ea0_10 e s = true) ∧
      (requiresAll check_16a55e2d1ea0_10.mode = true → ∀ s ∈ check_16a55e2d1ea0_10.items, accounted check_16a55e2d1ea0_10 e s = true) :=
  confirmed_iff check_16a55e2d1ea0_10 e
set_option maxRecDepth 4096 in
example : tests check_16a55e2d1ea0_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第八条（节选）　中医药主管部门应当采取下列措施，加强社区卫生服务中心、乡镇卫生院、社区卫生服务站和村卫生室等基层医疗卫生机构的中医药服务能力建设：（一）支持具备条件的中医医疗机构牵头与基层医疗卫生机构组建医疗联合体；（二）将中医药融入家庭医生签约服务；（三）鼓励中医医师在基层医疗卫生机构多点执业；（四）鼓励退休中医医师到基层医疗卫生机构服务；（五）对全科医生和乡村医生进行中医药知识与技能培训。
连续编号分项核对·列举事项的分项归属
-/
def check_83c1cf6cfbdb_8 : Rule :=
  ⟨"中医药主管部门应当采取下列措施，加强社区卫生服务中心、乡镇卫生院、社区卫生服务站和村卫生室等基层医疗卫生机构的中医药服务能力建设：", .candidate, ["支持具备条件的中医医疗机构牵头与基层医疗卫生机构组建医疗联合体", "将中医药融入家庭医生签约服务", "鼓励中医医师在基层医疗卫生机构多点执业", "鼓励退休中医医师到基层医疗卫生机构服务", "对全科医生和乡村医生进行中医药知识与技能培训"]⟩
theorem rule_83c1cf6cfbdb_8 (e : Evidence) :
    confirmed check_83c1cf6cfbdb_8 e = true ↔ e.sameCase = true ∧ e.common check_83c1cf6cfbdb_8.head = .yes ∧
      (∃ s ∈ check_83c1cf6cfbdb_8.items, matched check_83c1cf6cfbdb_8 e s = true) ∧
      (requiresAll check_83c1cf6cfbdb_8.mode = true → ∀ s ∈ check_83c1cf6cfbdb_8.items, accounted check_83c1cf6cfbdb_8 e s = true) :=
  confirmed_iff check_83c1cf6cfbdb_8 e
set_option maxRecDepth 4096 in
example : tests check_83c1cf6cfbdb_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第八条（节选）　下列情况不应当作为代表建议、批评和意见提出：（一）涉及解决代表本人及其亲属个人问题的；（二）代转人民群众来信的；（三）属于学术探讨、产品推介的；（四）没有实际内容的。
连续编号分项核对·列举事项的分项归属
-/
def check_e9a340d2d2fb_8 : Rule :=
  ⟨"下列情况不应当作为代表建议、批评和意见提出：", .candidate, ["涉及解决代表本人及其亲属个人问题的", "代转人民群众来信的", "属于学术探讨、产品推介的", "没有实际内容的"]⟩
theorem rule_e9a340d2d2fb_8 (e : Evidence) :
    confirmed check_e9a340d2d2fb_8 e = true ↔ e.sameCase = true ∧ e.common check_e9a340d2d2fb_8.head = .yes ∧
      (∃ s ∈ check_e9a340d2d2fb_8.items, matched check_e9a340d2d2fb_8 e s = true) ∧
      (requiresAll check_e9a340d2d2fb_8.mode = true → ∀ s ∈ check_e9a340d2d2fb_8.items, accounted check_e9a340d2d2fb_8 e s = true) :=
  confirmed_iff check_e9a340d2d2fb_8 e
set_option maxRecDepth 4096 in
example : tests check_e9a340d2d2fb_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第九条（节选）　各专门委员会或者议案审查委员会对代表议案进行审议后，应视议案内容，分别提出以下处理意见：（一）建议列入本次省人民代表大会会议议程；（二）建议交由省人民代表大会专门委员会审议并提出处理意见；（三）建议作为代表建议、批评和意见处理。
连续编号分项核对·列举事项的分项归属
-/
def check_a0b54798f6c9_9 : Rule :=
  ⟨"各专门委员会或者议案审查委员会对代表议案进行审议后，应视议案内容，分别提出以下处理意见：", .candidate, ["建议列入本次省人民代表大会会议议程", "建议交由省人民代表大会专门委员会审议并提出处理意见", "建议作为代表建议、批评和意见处理"]⟩
theorem rule_a0b54798f6c9_9 (e : Evidence) :
    confirmed check_a0b54798f6c9_9 e = true ↔ e.sameCase = true ∧ e.common check_a0b54798f6c9_9.head = .yes ∧
      (∃ s ∈ check_a0b54798f6c9_9.items, matched check_a0b54798f6c9_9 e s = true) ∧
      (requiresAll check_a0b54798f6c9_9.mode = true → ∀ s ∈ check_a0b54798f6c9_9.items, accounted check_a0b54798f6c9_9 e s = true) :=
  confirmed_iff check_a0b54798f6c9_9 e
set_option maxRecDepth 4096 in
example : tests check_a0b54798f6c9_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第七条（节选）　根据省高级人民法院院长的提请，常务委员会任免下列人员：（一）省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员；（二）沈阳铁路运输中级法院和沈阳铁路运输法院、大连铁路运输法院、丹东铁路运输法院、锦州铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员；（三）辽河中级人民法院和辽河人民法院院长、副院长、审判委员会委员、庭长、副庭长、审判员。
连续编号分项核对·列举事项的分项归属
-/
def check_8b1f4985a375_7 : Rule :=
  ⟨"根据省高级人民法院院长的提请，常务委员会任免下列人员：", .candidate, ["省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员", "沈阳铁路运输中级法院和沈阳铁路运输法院、大连铁路运输法院、丹东铁路运输法院、锦州铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员", "辽河中级人民法院和辽河人民法院院长、副院长、审判委员会委员、庭长、副庭长、审判员"]⟩
theorem rule_8b1f4985a375_7 (e : Evidence) :
    confirmed check_8b1f4985a375_7 e = true ↔ e.sameCase = true ∧ e.common check_8b1f4985a375_7.head = .yes ∧
      (∃ s ∈ check_8b1f4985a375_7.items, matched check_8b1f4985a375_7 e s = true) ∧
      (requiresAll check_8b1f4985a375_7.mode = true → ∀ s ∈ check_8b1f4985a375_7.items, accounted check_8b1f4985a375_7 e s = true) :=
  confirmed_iff check_8b1f4985a375_7 e
set_option maxRecDepth 4096 in
example : tests check_8b1f4985a375_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第八条（节选）　根据省人民检察院检察长的提请，常务委员会任免下列人员：（一）省人民检察院副检察长、检察委员会委员、检察员；（二）省人民检察院沈阳铁路运输分院和沈阳铁路运输检察院、大连铁路运输检察院、丹东铁路运输检察院、锦州铁路运输检察院检察长、副检察长、检察委员会委员、检察员；（三）省人民检察院辽河分院和辽河人民检察院检察长、副检察长、检察委员会委员、检察员。
连续编号分项核对·列举事项的分项归属
-/
def check_8b1f4985a375_8 : Rule :=
  ⟨"根据省人民检察院检察长的提请，常务委员会任免下列人员：", .candidate, ["省人民检察院副检察长、检察委员会委员、检察员", "省人民检察院沈阳铁路运输分院和沈阳铁路运输检察院、大连铁路运输检察院、丹东铁路运输检察院、锦州铁路运输检察院检察长、副检察长、检察委员会委员、检察员", "省人民检察院辽河分院和辽河人民检察院检察长、副检察长、检察委员会委员、检察员"]⟩
theorem rule_8b1f4985a375_8 (e : Evidence) :
    confirmed check_8b1f4985a375_8 e = true ↔ e.sameCase = true ∧ e.common check_8b1f4985a375_8.head = .yes ∧
      (∃ s ∈ check_8b1f4985a375_8.items, matched check_8b1f4985a375_8 e s = true) ∧
      (requiresAll check_8b1f4985a375_8.mode = true → ∀ s ∈ check_8b1f4985a375_8.items, accounted check_8b1f4985a375_8 e s = true) :=
  confirmed_iff check_8b1f4985a375_8 e
set_option maxRecDepth 4096 in
example : tests check_8b1f4985a375_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第五条（节选）　下列重大事项，应当向省人民代表大会常务委员会报告，省人民代表大会常务委员会会议审议后可以依法作出决定、决议，也可以将审议中的意见建议转送有关国家机关研究办理：（一）执行省人民代表大会及其常务委员会决定、决议的情况；（二）办理省人民代表大会代表提出的建议、批评和意见的情况；（三）执行法律、行政法规、地方性法规和开展重要的执法检查的情况；（四）省区域内重大发展战略的确定和实施情况；（五）重大突发事件，给国家、集体和人民生命财产造成重大损害的事故，严重自然灾害及其处理情况；（六）地方政府举借政府债务；（七）由省本级财政性资金投入的重大或者重要公共设施建设项目工程的立项前期决策和建设情况；（八）国有资产监督、管理的重要情况；（九）环境状况和环境保护目标完成情况以及重大环境事件；（十）省域城镇体系规划及其修改方案，省域城镇体系规划、跨设区的市行政区域的城镇体系规划的实施情况；（十一）全省扶贫、救助、特大灾害赈灾等专项资金的使用情况；（十二）省级统筹管理的社会保险基金和省直住房公积金的缴存使用情况；（十三）地方国家机关廉政建设情况以及对省人民代表大会及其常务委员会选举或者任命的人员违法违纪的处理情况；（十四）对全省经济和社会发展有重大影响的外事交往活动；（十五）省人民代表大会常务委员会认为应当报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_0912efa70dc0_5 : Rule :=
  ⟨"下列重大事项，应当向省人民代表大会常务委员会报告，省人民代表大会常务委员会会议审议后可以依法作出决定、决议，也可以将审议中的意见建议转送有关国家机关研究办理：", .candidate, ["执行省人民代表大会及其常务委员会决定、决议的情况", "办理省人民代表大会代表提出的建议、批评和意见的情况", "执行法律、行政法规、地方性法规和开展重要的执法检查的情况", "省区域内重大发展战略的确定和实施情况", "重大突发事件，给国家、集体和人民生命财产造成重大损害的事故，严重自然灾害及其处理情况", "地方政府举借政府债务", "由省本级财政性资金投入的重大或者重要公共设施建设项目工程的立项前期决策和建设情况", "国有资产监督、管理的重要情况", "环境状况和环境保护目标完成情况以及重大环境事件", "省域城镇体系规划及其修改方案，省域城镇体系规划、跨设区的市行政区域的城镇体系规划的实施情况", "全省扶贫、救助、特大灾害赈灾等专项资金的使用情况", "省级统筹管理的社会保险基金和省直住房公积金的缴存使用情况", "地方国家机关廉政建设情况以及对省人民代表大会及其常务委员会选举或者任命的人员违法违纪的处理情况", "对全省经济和社会发展有重大影响的外事交往活动", "省人民代表大会常务委员会认为应当报告的其他事项"]⟩
theorem rule_0912efa70dc0_5 (e : Evidence) :
    confirmed check_0912efa70dc0_5 e = true ↔ e.sameCase = true ∧ e.common check_0912efa70dc0_5.head = .yes ∧
      (∃ s ∈ check_0912efa70dc0_5.items, matched check_0912efa70dc0_5 e s = true) ∧
      (requiresAll check_0912efa70dc0_5.mode = true → ∀ s ∈ check_0912efa70dc0_5.items, accounted check_0912efa70dc0_5 e s = true) :=
  confirmed_iff check_0912efa70dc0_5 e
set_option maxRecDepth 4096 in
example : tests check_0912efa70dc0_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第二十一条（节选）　协商事项综合参考下列因素确定：（一）行业、区域协商确定的行业、区域职工工资增降幅度、平均工资水平、最低工资标准；（二）地区、行业、企业的人工成本水平；（三）行业、企业劳动生产率和经济效益；（四）上年度本行业、企业职工工资总额和职工平均工资水平；（五）地区城镇居民消费价格指数；（六）当地政府发布的工资指导线、劳动力市场工资指导价位；（七）国际国内市场变化情况，行业和企业经营及效益状况预测；（八）其他与工资集体协商有关的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_872e9c994410_21 : Rule :=
  ⟨"协商事项综合参考下列因素确定：", .candidate, ["行业、区域协商确定的行业、区域职工工资增降幅度、平均工资水平、最低工资标准", "地区、行业、企业的人工成本水平", "行业、企业劳动生产率和经济效益", "上年度本行业、企业职工工资总额和职工平均工资水平", "地区城镇居民消费价格指数", "当地政府发布的工资指导线、劳动力市场工资指导价位", "国际国内市场变化情况，行业和企业经营及效益状况预测", "其他与工资集体协商有关的情况"]⟩
theorem rule_872e9c994410_21 (e : Evidence) :
    confirmed check_872e9c994410_21 e = true ↔ e.sameCase = true ∧ e.common check_872e9c994410_21.head = .yes ∧
      (∃ s ∈ check_872e9c994410_21.items, matched check_872e9c994410_21 e s = true) ∧
      (requiresAll check_872e9c994410_21.mode = true → ∀ s ∈ check_872e9c994410_21.items, accounted check_872e9c994410_21 e s = true) :=
  confirmed_iff check_872e9c994410_21 e
set_option maxRecDepth 4096 in
example : tests check_872e9c994410_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第四十六条（节选）　营商环境建设主管部门可以通过下列方式开展营商环境监督工作，各级机关和有关部门、单位及其工作人员应当积极配合：（一）组织开展明察暗访、督查、专项检查；（二）受理投诉举报，开展调查、协调，调取有关资料；（三）会同相关部门共同督查；（四）约谈有关单位负责人及其工作人员；（五）通报、曝光损害营商环境典型案例；（六）配合有关部门对损害营商环境的部门、单位和个人进行追责。
连续编号分项核对·列举事项的分项归属
-/
def check_40647c718fb4_46 : Rule :=
  ⟨"营商环境建设主管部门可以通过下列方式开展营商环境监督工作，各级机关和有关部门、单位及其工作人员应当积极配合：", .candidate, ["组织开展明察暗访、督查、专项检查", "受理投诉举报，开展调查、协调，调取有关资料", "会同相关部门共同督查", "约谈有关单位负责人及其工作人员", "通报、曝光损害营商环境典型案例", "配合有关部门对损害营商环境的部门、单位和个人进行追责"]⟩
theorem rule_40647c718fb4_46 (e : Evidence) :
    confirmed check_40647c718fb4_46 e = true ↔ e.sameCase = true ∧ e.common check_40647c718fb4_46.head = .yes ∧
      (∃ s ∈ check_40647c718fb4_46.items, matched check_40647c718fb4_46 e s = true) ∧
      (requiresAll check_40647c718fb4_46.mode = true → ∀ s ∈ check_40647c718fb4_46.items, accounted check_40647c718fb4_46 e s = true) :=
  confirmed_iff check_40647c718fb4_46 e
set_option maxRecDepth 4096 in
example : tests check_40647c718fb4_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十一条（节选）　招聘辅警时，同等条件下优先聘用下列人员：（一）烈士遗属、因公牺牲军人和人民警察遗属；（二）退役军人、退出国家综合性消防救援队伍的救援人员；（三）见义勇为人员；（四）公安类或者法学类专业毕业生；（五）具有岗位所需的专业资质和专业技能的人员；（六）国家和本省规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_5a79a9060513_11 : Rule :=
  ⟨"招聘辅警时，同等条件下优先聘用下列人员：", .candidate, ["烈士遗属、因公牺牲军人和人民警察遗属", "退役军人、退出国家综合性消防救援队伍的救援人员", "见义勇为人员", "公安类或者法学类专业毕业生", "具有岗位所需的专业资质和专业技能的人员", "国家和本省规定的其他情形"]⟩
theorem rule_5a79a9060513_11 (e : Evidence) :
    confirmed check_5a79a9060513_11 e = true ↔ e.sameCase = true ∧ e.common check_5a79a9060513_11.head = .yes ∧
      (∃ s ∈ check_5a79a9060513_11.items, matched check_5a79a9060513_11 e s = true) ∧
      (requiresAll check_5a79a9060513_11.mode = true → ∀ s ∈ check_5a79a9060513_11.items, accounted check_5a79a9060513_11 e s = true) :=
  confirmed_iff check_5a79a9060513_11 e
set_option maxRecDepth 4096 in
example : tests check_5a79a9060513_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第三十三条（节选）　公路建设资金通过下列渠道和方式筹集：（一）财政拨款，包括依法征税筹集的公路建设专项资金转为的财政拨款；（二）依法向国内外金融机构或者外国政府贷款；（三）国内外经济组织的投资；（四）开发、经营公路的公司依法发行股票、公司债券；（五）依法出让公路收费权的收入；（六）企业和个人自愿集资；（七）法律或者国务院规定的其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_fd7c93069473_33 : Rule :=
  ⟨"公路建设资金通过下列渠道和方式筹集：", .candidate, ["财政拨款，包括依法征税筹集的公路建设专项资金转为的财政拨款", "依法向国内外金融机构或者外国政府贷款", "国内外经济组织的投资", "开发、经营公路的公司依法发行股票、公司债券", "依法出让公路收费权的收入", "企业和个人自愿集资", "法律或者国务院规定的其他方式"]⟩
theorem rule_fd7c93069473_33 (e : Evidence) :
    confirmed check_fd7c93069473_33 e = true ↔ e.sameCase = true ∧ e.common check_fd7c93069473_33.head = .yes ∧
      (∃ s ∈ check_fd7c93069473_33.items, matched check_fd7c93069473_33 e s = true) ∧
      (requiresAll check_fd7c93069473_33.mode = true → ∀ s ∈ check_fd7c93069473_33.items, accounted check_fd7c93069473_33 e s = true) :=
  confirmed_iff check_fd7c93069473_33 e
set_option maxRecDepth 4096 in
example : tests check_fd7c93069473_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第十三条（节选）　市、县公安机关应当会同有关部门以及动物保护组织确定犬只收容场所，由公安机关组织收容下列犬只：（一）走失犬只；（二）流浪犬只；（三）单位和个人自愿送交的犬只；（四）被依法强制收容的犬只。
连续编号分项核对·列举事项的分项归属
-/
def check_484b83c44705_13 : Rule :=
  ⟨"市、县公安机关应当会同有关部门以及动物保护组织确定犬只收容场所，由公安机关组织收容下列犬只：", .candidate, ["走失犬只", "流浪犬只", "单位和个人自愿送交的犬只", "被依法强制收容的犬只"]⟩
theorem rule_484b83c44705_13 (e : Evidence) :
    confirmed check_484b83c44705_13 e = true ↔ e.sameCase = true ∧ e.common check_484b83c44705_13.head = .yes ∧
      (∃ s ∈ check_484b83c44705_13.items, matched check_484b83c44705_13 e s = true) ∧
      (requiresAll check_484b83c44705_13.mode = true → ∀ s ∈ check_484b83c44705_13.items, accounted check_484b83c44705_13 e s = true) :=
  confirmed_iff check_484b83c44705_13 e
set_option maxRecDepth 4096 in
example : tests check_484b83c44705_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第二十条（节选）　鼓励养老服务机构等为居家的老年人提供下列服务：（一）日间照料、短期替代照护服务；（二）就餐、送餐等助餐服务；（三）就医陪诊、代取药品等助医服务；（四）探访关爱、心理健康等精神慰藉服务；（五）助浴、助洁、助行、助急等其他服务。
连续编号分项核对·列举事项的分项归属
-/
def check_a83ad8cdf931_20 : Rule :=
  ⟨"鼓励养老服务机构等为居家的老年人提供下列服务：", .candidate, ["日间照料、短期替代照护服务", "就餐、送餐等助餐服务", "就医陪诊、代取药品等助医服务", "探访关爱、心理健康等精神慰藉服务", "助浴、助洁、助行、助急等其他服务"]⟩
theorem rule_a83ad8cdf931_20 (e : Evidence) :
    confirmed check_a83ad8cdf931_20 e = true ↔ e.sameCase = true ∧ e.common check_a83ad8cdf931_20.head = .yes ∧
      (∃ s ∈ check_a83ad8cdf931_20.items, matched check_a83ad8cdf931_20 e s = true) ∧
      (requiresAll check_a83ad8cdf931_20.mode = true → ∀ s ∈ check_a83ad8cdf931_20.items, accounted check_a83ad8cdf931_20 e s = true) :=
  confirmed_iff check_a83ad8cdf931_20 e
set_option maxRecDepth 4096 in
example : tests check_a83ad8cdf931_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十三条（节选）　基层医疗卫生机构应当按照国家和本省有关规定，开展老年人健康管理和常见病预防工作，为符合条件的老年人提供下列服务：（一）建立健康档案、定期免费体检等基本公共卫生服务；（二）健康指导、慢性病管理等家庭医生签约服务；（三）提供上门巡诊、设立家庭病床、居家护理等服务。
连续编号分项核对·列举事项的分项归属
-/
def check_a83ad8cdf931_43 : Rule :=
  ⟨"基层医疗卫生机构应当按照国家和本省有关规定，开展老年人健康管理和常见病预防工作，为符合条件的老年人提供下列服务：", .candidate, ["建立健康档案、定期免费体检等基本公共卫生服务", "健康指导、慢性病管理等家庭医生签约服务", "提供上门巡诊、设立家庭病床、居家护理等服务"]⟩
theorem rule_a83ad8cdf931_43 (e : Evidence) :
    confirmed check_a83ad8cdf931_43 e = true ↔ e.sameCase = true ∧ e.common check_a83ad8cdf931_43.head = .yes ∧
      (∃ s ∈ check_a83ad8cdf931_43.items, matched check_a83ad8cdf931_43 e s = true) ∧
      (requiresAll check_a83ad8cdf931_43.mode = true → ∀ s ∈ check_a83ad8cdf931_43.items, accounted check_a83ad8cdf931_43 e s = true) :=
  confirmed_iff check_a83ad8cdf931_43 e
set_option maxRecDepth 4096 in
example : tests check_a83ad8cdf931_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第五条（节选）　集体资产范围：（一）集体所有的土地和法律规定为集体所有的森林、山岭、草原、荒地、滩涂、水面等自然资源；（二）农村集体经济组织投资或者投劳形成的机械设备、建筑物、道路桥涵、农村水利设施、水土保持设施和教育、文化、卫生、体育设施以及动物、植物；（三）农村集体经济组织投资兴办或者出资兼并的企业资产，联营企业、股份合作企业、中外合资企业、中外合作企业中农村集体经济组织按照协议占有的资产份额；（四）国家无偿资助和对农村集体经济组织及其所属企业减免税形成的资产；（五）农村集体经济组织出资购买的股票、债券等有价证券；（六）农村集体经济组织所有的现金、存款等货币资产；（七）农村集体经济组织所有的著作权、专利权和商标专用权等无形资产；（八）依法属于农村集体经济组织所有的其他资产。
连续编号分项核对·列举事项的分项归属
-/
def check_5695f3c00412_5 : Rule :=
  ⟨"集体资产范围：", .candidate, ["集体所有的土地和法律规定为集体所有的森林、山岭、草原、荒地、滩涂、水面等自然资源", "农村集体经济组织投资或者投劳形成的机械设备、建筑物、道路桥涵、农村水利设施、水土保持设施和教育、文化、卫生、体育设施以及动物、植物", "农村集体经济组织投资兴办或者出资兼并的企业资产，联营企业、股份合作企业、中外合资企业、中外合作企业中农村集体经济组织按照协议占有的资产份额", "国家无偿资助和对农村集体经济组织及其所属企业减免税形成的资产", "农村集体经济组织出资购买的股票、债券等有价证券", "农村集体经济组织所有的现金、存款等货币资产", "农村集体经济组织所有的著作权、专利权和商标专用权等无形资产", "依法属于农村集体经济组织所有的其他资产"]⟩
theorem rule_5695f3c00412_5 (e : Evidence) :
    confirmed check_5695f3c00412_5 e = true ↔ e.sameCase = true ∧ e.common check_5695f3c00412_5.head = .yes ∧
      (∃ s ∈ check_5695f3c00412_5.items, matched check_5695f3c00412_5 e s = true) ∧
      (requiresAll check_5695f3c00412_5.mode = true → ∀ s ∈ check_5695f3c00412_5.items, accounted check_5695f3c00412_5 e s = true) :=
  confirmed_iff check_5695f3c00412_5 e
set_option maxRecDepth 4096 in
example : tests check_5695f3c00412_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第十二条（节选）　劳动保障行政部门对下列事项实施监察：（一）招收、聘用职工情况；（二）劳动合同和集体合同订立、履行情况；（三）遵守工作时间和休息、休假制度情况；（四）工资报酬的支付和最低工资保障情况；（五）参加社会保险和缴纳社会保险费以及保障职工享受社会保险权利情况；（六）女职工、未成年工和残疾职工特殊劳动保护情况；（七）职业技能培训情况；（八）遵守职业介绍、职业培训规定情况；（九）承办对外劳务合作、境外承包工程和公民个人出境就业的机构维护境外就业人员合法权益情况；（十）法律、法规规定的有关劳动监察的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_507fe8d4dca0_12 : Rule :=
  ⟨"劳动保障行政部门对下列事项实施监察：", .candidate, ["招收、聘用职工情况", "劳动合同和集体合同订立、履行情况", "遵守工作时间和休息、休假制度情况", "工资报酬的支付和最低工资保障情况", "参加社会保险和缴纳社会保险费以及保障职工享受社会保险权利情况", "女职工、未成年工和残疾职工特殊劳动保护情况", "职业技能培训情况", "遵守职业介绍、职业培训规定情况", "承办对外劳务合作、境外承包工程和公民个人出境就业的机构维护境外就业人员合法权益情况", "法律、法规规定的有关劳动监察的其他事项"]⟩
theorem rule_507fe8d4dca0_12 (e : Evidence) :
    confirmed check_507fe8d4dca0_12 e = true ↔ e.sameCase = true ∧ e.common check_507fe8d4dca0_12.head = .yes ∧
      (∃ s ∈ check_507fe8d4dca0_12.items, matched check_507fe8d4dca0_12 e s = true) ∧
      (requiresAll check_507fe8d4dca0_12.mode = true → ∀ s ∈ check_507fe8d4dca0_12.items, accounted check_507fe8d4dca0_12 e s = true) :=
  confirmed_iff check_507fe8d4dca0_12 e
set_option maxRecDepth 4096 in
example : tests check_507fe8d4dca0_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第十五条（节选）　海警、公安、工商、食品药品监督等行政管理部门在履行反走私工作职责时，可以行使下列职权：（一）询问有关当事人；（二）查阅、复制当事人与无合法来源凭证的进口商品有关的合同、发票、账簿等资料；（三）对无合法来源凭证的进口商品及其储存场所和运输王具实施现场检查，可以根据需要采取查封、扣押措施；（四）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_cbac84cf4eac_15 : Rule :=
  ⟨"海警、公安、工商、食品药品监督等行政管理部门在履行反走私工作职责时，可以行使下列职权：", .candidate, ["询问有关当事人", "查阅、复制当事人与无合法来源凭证的进口商品有关的合同、发票、账簿等资料", "对无合法来源凭证的进口商品及其储存场所和运输王具实施现场检查，可以根据需要采取查封、扣押措施", "法律、法规规定的其他职权"]⟩
theorem rule_cbac84cf4eac_15 (e : Evidence) :
    confirmed check_cbac84cf4eac_15 e = true ↔ e.sameCase = true ∧ e.common check_cbac84cf4eac_15.head = .yes ∧
      (∃ s ∈ check_cbac84cf4eac_15.items, matched check_cbac84cf4eac_15 e s = true) ∧
      (requiresAll check_cbac84cf4eac_15.mode = true → ∀ s ∈ check_cbac84cf4eac_15.items, accounted check_cbac84cf4eac_15 e s = true) :=
  confirmed_iff check_cbac84cf4eac_15 e
set_option maxRecDepth 4096 in
example : tests check_cbac84cf4eac_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第三十七条（节选）　下列燃气用户应当安装使用可燃气体报警装置：（一）餐饮经营者；（二）在室内公共场所使用燃气的；（三）在符合用气条件的地下或者半地下建筑物内使用管道燃气的。
连续编号分项核对·列举事项的分项归属
-/
def check_94644be9d427_37 : Rule :=
  ⟨"下列燃气用户应当安装使用可燃气体报警装置：", .candidate, ["餐饮经营者", "在室内公共场所使用燃气的", "在符合用气条件的地下或者半地下建筑物内使用管道燃气的"]⟩
theorem rule_94644be9d427_37 (e : Evidence) :
    confirmed check_94644be9d427_37 e = true ↔ e.sameCase = true ∧ e.common check_94644be9d427_37.head = .yes ∧
      (∃ s ∈ check_94644be9d427_37.items, matched check_94644be9d427_37 e s = true) ∧
      (requiresAll check_94644be9d427_37.mode = true → ∀ s ∈ check_94644be9d427_37.items, accounted check_94644be9d427_37 e s = true) :=
  confirmed_iff check_94644be9d427_37 e
set_option maxRecDepth 4096 in
example : tests check_94644be9d427_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第十六条（节选）　绿地建设按照下列规定分工负责：（一）城镇人民政府投资的公园绿地、道路广场绿地、市政设施绿地、防护绿地等，由城镇绿化行政主管部门或者镇人民政府组织建设；（二）单位附属绿地，由该单位建设；（三）居住区绿地，由建设单位建设；（四）铁路、公路、机场、河道等管理范围内的防护绿地，由相应的主管部门组织建设；（五）生产绿地，由其经营单位建设。
连续编号分项核对·列举事项的分项归属
-/
def check_6dc80aa549da_16 : Rule :=
  ⟨"绿地建设按照下列规定分工负责：", .candidate, ["城镇人民政府投资的公园绿地、道路广场绿地、市政设施绿地、防护绿地等，由城镇绿化行政主管部门或者镇人民政府组织建设", "单位附属绿地，由该单位建设", "居住区绿地，由建设单位建设", "铁路、公路、机场、河道等管理范围内的防护绿地，由相应的主管部门组织建设", "生产绿地，由其经营单位建设"]⟩
theorem rule_6dc80aa549da_16 (e : Evidence) :
    confirmed check_6dc80aa549da_16 e = true ↔ e.sameCase = true ∧ e.common check_6dc80aa549da_16.head = .yes ∧
      (∃ s ∈ check_6dc80aa549da_16.items, matched check_6dc80aa549da_16 e s = true) ∧
      (requiresAll check_6dc80aa549da_16.mode = true → ∀ s ∈ check_6dc80aa549da_16.items, accounted check_6dc80aa549da_16 e s = true) :=
  confirmed_iff check_6dc80aa549da_16 e
set_option maxRecDepth 4096 in
example : tests check_6dc80aa549da_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第十三条（节选）　下列区域为大伙房水库输水工程管理范围：（一）西江水库、凤鸣水库、大伙房水库的大坝至库区土地征收线以下的水域和陆地，以及坝下征收的土地；（二）新宾满族自治县输水隧洞出口至大伙房水库的苏子河河段，其中有堤防的，为两岸堤防、护堤地及堤防之间的水域、沙洲、滩地、行洪区，无堤防的，以设计洪水位为准；（三）输水隧洞（含支洞、竖井）、地下输水管道；（四）输水工程引水口及输水隧洞出口，稳压塔、加压站、闸阀井、配水站、接管点、调节池等设施，输水工程专用道路，输变电线路、变电站和通信设施，输水工程安全监测、水文和水土保持监测设施，输水工程管理用房、纪念馆、标志物和其他附属设施等征收的土地（以下简称其他输水工程设施征收土地）。
连续编号分项核对·列举事项的分项归属
-/
def check_f03923fd2e64_13 : Rule :=
  ⟨"下列区域为大伙房水库输水工程管理范围：", .candidate, ["西江水库、凤鸣水库、大伙房水库的大坝至库区土地征收线以下的水域和陆地，以及坝下征收的土地", "新宾满族自治县输水隧洞出口至大伙房水库的苏子河河段，其中有堤防的，为两岸堤防、护堤地及堤防之间的水域、沙洲、滩地、行洪区，无堤防的，以设计洪水位为准", "输水隧洞（含支洞、竖井）、地下输水管道", "输水工程引水口及输水隧洞出口，稳压塔、加压站、闸阀井、配水站、接管点、调节池等设施，输水工程专用道路，输变电线路、变电站和通信设施，输水工程安全监测、水文和水土保持监测设施，输水工程管理用房、纪念馆、标志物和其他附属设施等征收的土地（以下简称其他输水工程设施征收土地）"]⟩
theorem rule_f03923fd2e64_13 (e : Evidence) :
    confirmed check_f03923fd2e64_13 e = true ↔ e.sameCase = true ∧ e.common check_f03923fd2e64_13.head = .yes ∧
      (∃ s ∈ check_f03923fd2e64_13.items, matched check_f03923fd2e64_13 e s = true) ∧
      (requiresAll check_f03923fd2e64_13.mode = true → ∀ s ∈ check_f03923fd2e64_13.items, accounted check_f03923fd2e64_13 e s = true) :=
  confirmed_iff check_f03923fd2e64_13 e
set_option maxRecDepth 4096 in
example : tests check_f03923fd2e64_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第十条（节选）　在一级保护区内，除准保护区、二级保护区内禁止的活动外，禁止下列活动：（一）新建、扩建、改建与供水设施和保护水源无关的建设项目；（二）向水体排放污染物；（三）可能造成水体污染的船舶通行以及设置码头；（四）从事网箱养殖、旅游、游泳、垂钓、种植农作物；（五）使用化肥、农药；（六）堆放垃圾、粪便和其他可能污染水源的废弃物；（七）采石、挖砂、取土；（八）设置油库；（九）建立墓地和掩埋动物尸体；（十）法律、法规规定的其他可能污染一级保护区内水源的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_0d76753d5ac8_10 : Rule :=
  ⟨"在一级保护区内，除准保护区、二级保护区内禁止的活动外，禁止下列活动：", .candidate, ["新建、扩建、改建与供水设施和保护水源无关的建设项目", "向水体排放污染物", "可能造成水体污染的船舶通行以及设置码头", "从事网箱养殖、旅游、游泳、垂钓、种植农作物", "使用化肥、农药", "堆放垃圾、粪便和其他可能污染水源的废弃物", "采石、挖砂、取土", "设置油库", "建立墓地和掩埋动物尸体", "法律、法规规定的其他可能污染一级保护区内水源的活动"]⟩
theorem rule_0d76753d5ac8_10 (e : Evidence) :
    confirmed check_0d76753d5ac8_10 e = true ↔ e.sameCase = true ∧ e.common check_0d76753d5ac8_10.head = .yes ∧
      (∃ s ∈ check_0d76753d5ac8_10.items, matched check_0d76753d5ac8_10 e s = true) ∧
      (requiresAll check_0d76753d5ac8_10.mode = true → ∀ s ∈ check_0d76753d5ac8_10.items, accounted check_0d76753d5ac8_10 e s = true) :=
  confirmed_iff check_0d76753d5ac8_10 e
set_option maxRecDepth 4096 in
example : tests check_0d76753d5ac8_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十二条（节选）　建筑工程施工应当遵守下列防尘规定：（一）施工工地出入口应当公示施工扬尘防治措施、负责人、投诉举报电话等信息；（二）施工工地周围应当按照有关规定设置连续、密闭的围挡。
连续编号分项核对·逐项要求的履行记录
-/
def check_c35d5f74b45e_42 : Rule :=
  ⟨"建筑工程施工应当遵守下列防尘规定：", .duty, ["施工工地出入口应当公示施工扬尘防治措施、负责人、投诉举报电话等信息", "施工工地周围应当按照有关规定设置连续、密闭的围挡"]⟩
theorem rule_c35d5f74b45e_42 (e : Evidence) :
    confirmed check_c35d5f74b45e_42 e = true ↔ e.sameCase = true ∧ e.common check_c35d5f74b45e_42.head = .yes ∧
      (∃ s ∈ check_c35d5f74b45e_42.items, matched check_c35d5f74b45e_42 e s = true) ∧
      (requiresAll check_c35d5f74b45e_42.mode = true → ∀ s ∈ check_c35d5f74b45e_42.items, accounted check_c35d5f74b45e_42 e s = true) :=
  confirmed_iff check_c35d5f74b45e_42 e
set_option maxRecDepth 4096 in
example : tests check_c35d5f74b45e_42 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第六条（节选）　失业保险基金由下列各项构成：（一）用人单位及其职工缴纳的失业保险费；（二）失业保险基金的利息；（三）财政补贴；（四）依法纳入失业保险基金的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_3aadb7c6210c_6 : Rule :=
  ⟨"失业保险基金由下列各项构成：", .candidate, ["用人单位及其职工缴纳的失业保险费", "失业保险基金的利息", "财政补贴", "依法纳入失业保险基金的其他资金"]⟩
theorem rule_3aadb7c6210c_6 (e : Evidence) :
    confirmed check_3aadb7c6210c_6 e = true ↔ e.sameCase = true ∧ e.common check_3aadb7c6210c_6.head = .yes ∧
      (∃ s ∈ check_3aadb7c6210c_6.items, matched check_3aadb7c6210c_6 e s = true) ∧
      (requiresAll check_3aadb7c6210c_6.mode = true → ∀ s ∈ check_3aadb7c6210c_6.items, accounted check_3aadb7c6210c_6 e s = true) :=
  confirmed_iff check_3aadb7c6210c_6 e
set_option maxRecDepth 4096 in
example : tests check_3aadb7c6210c_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第十一条（节选）　失业保险基金用于下列支出：（一）失业保险金；（二）领取失业保险金期间的医疗补助金；（三）领取失业保险金期间死亡的失业人员的丧葬补助金和其供养的配偶、直系亲属的抚恤金；（四）领取失业保险金期间接受职业培训、职业介绍的补贴；（五）国务院规定和国家劳动和社会保障行政部门、省政府报国务院批准的与失业保险有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_3aadb7c6210c_11 : Rule :=
  ⟨"失业保险基金用于下列支出：", .candidate, ["失业保险金", "领取失业保险金期间的医疗补助金", "领取失业保险金期间死亡的失业人员的丧葬补助金和其供养的配偶、直系亲属的抚恤金", "领取失业保险金期间接受职业培训、职业介绍的补贴", "国务院规定和国家劳动和社会保障行政部门、省政府报国务院批准的与失业保险有关的其他费用"]⟩
theorem rule_3aadb7c6210c_11 (e : Evidence) :
    confirmed check_3aadb7c6210c_11 e = true ↔ e.sameCase = true ∧ e.common check_3aadb7c6210c_11.head = .yes ∧
      (∃ s ∈ check_3aadb7c6210c_11.items, matched check_3aadb7c6210c_11 e s = true) ∧
      (requiresAll check_3aadb7c6210c_11.mode = true → ∀ s ∈ check_3aadb7c6210c_11.items, accounted check_3aadb7c6210c_11 e s = true) :=
  confirmed_iff check_3aadb7c6210c_11 e
set_option maxRecDepth 4096 in
example : tests check_3aadb7c6210c_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第十四条（节选）　具备下列条件的失业人员，可以领取失业保险金：（一）按照规定参加失业保险，所在单位和本人已按照规定履行缴费义务满1年的；（二）非因本人意愿中断就业的；（三）已办理失业登记和求职登记。
连续编号分项核对·列举事项的分项归属
-/
def check_3aadb7c6210c_14 : Rule :=
  ⟨"具备下列条件的失业人员，可以领取失业保险金：", .candidate, ["按照规定参加失业保险，所在单位和本人已按照规定履行缴费义务满1年的", "非因本人意愿中断就业的", "已办理失业登记和求职登记"]⟩
theorem rule_3aadb7c6210c_14 (e : Evidence) :
    confirmed check_3aadb7c6210c_14 e = true ↔ e.sameCase = true ∧ e.common check_3aadb7c6210c_14.head = .yes ∧
      (∃ s ∈ check_3aadb7c6210c_14.items, matched check_3aadb7c6210c_14 e s = true) ∧
      (requiresAll check_3aadb7c6210c_14.mode = true → ∀ s ∈ check_3aadb7c6210c_14.items, accounted check_3aadb7c6210c_14 e s = true) :=
  confirmed_iff check_3aadb7c6210c_14 e
set_option maxRecDepth 4096 in
example : tests check_3aadb7c6210c_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五十条（节选）　负有安全生产监督管理职责的部门的安全生产监督检查人员在监督检查工作中，应当尽到下列职责：（一）按照法定条件和程序作出行政许可决定；（二）按照年度安全生产监督检查计划进行监督检查；（三）对受理的举报及时组织核查，依法处理，并为举报者保密；（四）对监督检查中发现的问题责令整改，并在整改期满后进行复查；（五）发现不属于本部门管辖权限的安全生产违法行为，按照规定及时移送有管辖权的部门。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_bc112a34703f_50 : Rule :=
  ⟨"负有安全生产监督管理职责的部门的安全生产监督检查人员在监督检查工作中，应当尽到下列职责：", .role, ["按照法定条件和程序作出行政许可决定", "按照年度安全生产监督检查计划进行监督检查", "对受理的举报及时组织核查，依法处理，并为举报者保密", "对监督检查中发现的问题责令整改，并在整改期满后进行复查", "发现不属于本部门管辖权限的安全生产违法行为，按照规定及时移送有管辖权的部门"]⟩
theorem rule_bc112a34703f_50 (e : Evidence) :
    confirmed check_bc112a34703f_50 e = true ↔ e.sameCase = true ∧ e.common check_bc112a34703f_50.head = .yes ∧
      (∃ s ∈ check_bc112a34703f_50.items, matched check_bc112a34703f_50 e s = true) ∧
      (requiresAll check_bc112a34703f_50.mode = true → ∀ s ∈ check_bc112a34703f_50.items, accounted check_bc112a34703f_50 e s = true) :=
  confirmed_iff check_bc112a34703f_50 e
set_option maxRecDepth 4096 in
example : tests check_bc112a34703f_50 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十条（节选）　农民专业合作社应当依法为每个成员设立单独账户，除记载《农民专业合作社法》规定的内容外，还应当记载下列内容：（一）政府扶持农民专业合作社建设和发展的补助资金平均量化给该成员的份额；（二）接受的社会捐赠平均量化给该成员的份额；（三）该成员从农民专业合作社得到的盈余返还份额。
连续编号分项核对·列举事项的分项归属
-/
def check_7ce4974ab7a9_10 : Rule :=
  ⟨"农民专业合作社应当依法为每个成员设立单独账户，除记载《农民专业合作社法》规定的内容外，还应当记载下列内容：", .candidate, ["政府扶持农民专业合作社建设和发展的补助资金平均量化给该成员的份额", "接受的社会捐赠平均量化给该成员的份额", "该成员从农民专业合作社得到的盈余返还份额"]⟩
theorem rule_7ce4974ab7a9_10 (e : Evidence) :
    confirmed check_7ce4974ab7a9_10 e = true ↔ e.sameCase = true ∧ e.common check_7ce4974ab7a9_10.head = .yes ∧
      (∃ s ∈ check_7ce4974ab7a9_10.items, matched check_7ce4974ab7a9_10 e s = true) ∧
      (requiresAll check_7ce4974ab7a9_10.mode = true → ∀ s ∈ check_7ce4974ab7a9_10.items, accounted check_7ce4974ab7a9_10 e s = true) :=
  confirmed_iff check_7ce4974ab7a9_10 e
set_option maxRecDepth 4096 in
example : tests check_7ce4974ab7a9_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第九条（节选）　非农业建设项目经批准占用耕地的，占用耕地的单位应当按照下列规定，通过开垦等方式补充与所占耕地数量和质量相当的耕地，落实耕地占补平衡：（一）城市分批次建设项目占用耕地的，由申请用地的市、县（区）人民政府在本行政区域内自行补充耕地；（二）单独选址建设项目，以及乡镇企业、乡（镇）村公共设施、公益事业等使用农民集体所有土地的建设项目，占用耕地的，由建设单位负责补充耕地。
连续编号分项核对·列举事项的分项归属
-/
def check_95eea9813571_9 : Rule :=
  ⟨"非农业建设项目经批准占用耕地的，占用耕地的单位应当按照下列规定，通过开垦等方式补充与所占耕地数量和质量相当的耕地，落实耕地占补平衡：", .candidate, ["城市分批次建设项目占用耕地的，由申请用地的市、县（区）人民政府在本行政区域内自行补充耕地", "单独选址建设项目，以及乡镇企业、乡（镇）村公共设施、公益事业等使用农民集体所有土地的建设项目，占用耕地的，由建设单位负责补充耕地"]⟩
theorem rule_95eea9813571_9 (e : Evidence) :
    confirmed check_95eea9813571_9 e = true ↔ e.sameCase = true ∧ e.common check_95eea9813571_9.head = .yes ∧
      (∃ s ∈ check_95eea9813571_9.items, matched check_95eea9813571_9 e s = true) ∧
      (requiresAll check_95eea9813571_9.mode = true → ∀ s ∈ check_95eea9813571_9.items, accounted check_95eea9813571_9 e s = true) :=
  confirmed_iff check_95eea9813571_9 e
set_option maxRecDepth 4096 in
example : tests check_95eea9813571_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第三条（节选）　本条例所称市场中介组织（以下简称中介组织），是指经工商行政管理部门依法登记设立，运用专业知识或者专门技能，为委托人提供鉴证性、代理性、信息技术服务性等中介服务的下列营利性组织：（一）会计等独立审计组织；（二）资产、安全生产、环境保护等评估（价）组织；（三）检测、检验、认证、鉴定等鉴证组织；（四）建筑工程等监理组织；（五）法律咨询，信用、工程、市场调查等咨询组织；（六）证券、期货、保险、理财、担保、典当、技术等经纪组织；（七）税务、商标、专利、广告、房地产、招投标、拍卖、记账、工商登记、出入境、物流等代理组织；（八）人力资源、婚姻、家政服务、出国留学等介绍组织；（九）符合本条例规定的其他中介组织。
连续编号分项核对·列举事项的分项归属
-/
def check_08781e342b86_3 : Rule :=
  ⟨"本条例所称市场中介组织（以下简称中介组织），是指经工商行政管理部门依法登记设立，运用专业知识或者专门技能，为委托人提供鉴证性、代理性、信息技术服务性等中介服务的下列营利性组织：", .candidate, ["会计等独立审计组织", "资产、安全生产、环境保护等评估（价）组织", "检测、检验、认证、鉴定等鉴证组织", "建筑工程等监理组织", "法律咨询，信用、工程、市场调查等咨询组织", "证券、期货、保险、理财、担保、典当、技术等经纪组织", "税务、商标、专利、广告、房地产、招投标、拍卖、记账、工商登记、出入境、物流等代理组织", "人力资源、婚姻、家政服务、出国留学等介绍组织", "符合本条例规定的其他中介组织"]⟩
theorem rule_08781e342b86_3 (e : Evidence) :
    confirmed check_08781e342b86_3 e = true ↔ e.sameCase = true ∧ e.common check_08781e342b86_3.head = .yes ∧
      (∃ s ∈ check_08781e342b86_3.items, matched check_08781e342b86_3 e s = true) ∧
      (requiresAll check_08781e342b86_3.mode = true → ∀ s ∈ check_08781e342b86_3.items, accounted check_08781e342b86_3 e s = true) :=
  confirmed_iff check_08781e342b86_3 e
set_option maxRecDepth 4096 in
example : tests check_08781e342b86_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第四十一条（节选）　旅游主管部门依照其职责，对下列事项开展监督检查：（一）旅行社的资质和导游的资格；（二）旅行社旅游合同的签订和履行；（三）旅行社出团行程单的执行；（四）旅行社有关信息的报送；（五）景区最大承载量控制等相关管理制度和服务质量；（六）宾馆、饭店相关管理制度和服务质量；（七）有关旅游经营的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_590508e1bd80_41 : Rule :=
  ⟨"旅游主管部门依照其职责，对下列事项开展监督检查：", .candidate, ["旅行社的资质和导游的资格", "旅行社旅游合同的签订和履行", "旅行社出团行程单的执行", "旅行社有关信息的报送", "景区最大承载量控制等相关管理制度和服务质量", "宾馆、饭店相关管理制度和服务质量", "有关旅游经营的其他事项"]⟩
theorem rule_590508e1bd80_41 (e : Evidence) :
    confirmed check_590508e1bd80_41 e = true ↔ e.sameCase = true ∧ e.common check_590508e1bd80_41.head = .yes ∧
      (∃ s ∈ check_590508e1bd80_41.items, matched check_590508e1bd80_41 e s = true) ∧
      (requiresAll check_590508e1bd80_41.mode = true → ∀ s ∈ check_590508e1bd80_41.items, accounted check_590508e1bd80_41 e s = true) :=
  confirmed_iff check_590508e1bd80_41 e
set_option maxRecDepth 4096 in
example : tests check_590508e1bd80_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第十四条（节选）　省、市、县人民政府及其有关部门应当采取措施保障民办学校及其受教育者、教职工的下列权利：（一）民办学校的受教育者在升学、就业、参加先进评选、申请科研项目、医疗保险以及助学贷款、乘车等方面，享有与同级同类公办学校的受教育者同等待遇；（二）民办学校的教职工在业务培训、教师资格认定、职称评定、岗位聘用、教龄和工龄计算、表彰奖励、社会活动以及申请科研项目等方面，享有与同级同类公办学校的教职工同等权利；（三）民办学校在水、电、煤气、采暖、排污等公用事业性收费方面，享有与同级同类公办学校同等待遇。
连续编号分项核对·列举事项的分项归属
-/
def check_91b213a26f54_14 : Rule :=
  ⟨"省、市、县人民政府及其有关部门应当采取措施保障民办学校及其受教育者、教职工的下列权利：", .candidate, ["民办学校的受教育者在升学、就业、参加先进评选、申请科研项目、医疗保险以及助学贷款、乘车等方面，享有与同级同类公办学校的受教育者同等待遇", "民办学校的教职工在业务培训、教师资格认定、职称评定、岗位聘用、教龄和工龄计算、表彰奖励、社会活动以及申请科研项目等方面，享有与同级同类公办学校的教职工同等权利", "民办学校在水、电、煤气、采暖、排污等公用事业性收费方面，享有与同级同类公办学校同等待遇"]⟩
theorem rule_91b213a26f54_14 (e : Evidence) :
    confirmed check_91b213a26f54_14 e = true ↔ e.sameCase = true ∧ e.common check_91b213a26f54_14.head = .yes ∧
      (∃ s ∈ check_91b213a26f54_14.items, matched check_91b213a26f54_14 e s = true) ∧
      (requiresAll check_91b213a26f54_14.mode = true → ∀ s ∈ check_91b213a26f54_14.items, accounted check_91b213a26f54_14 e s = true) :=
  confirmed_iff check_91b213a26f54_14 e
set_option maxRecDepth 4096 in
example : tests check_91b213a26f54_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第十八条（节选）　水利工程的管理范围按照下列标准划定：（一）水库（水电站）土地征用线以内的库区；大坝背水坡脚外，为最大坝高（含基础）的十至三十倍长度对应的坝下区域；山谷型水库大坝两端至分水岭为半径，圆弧与库区土地征用线和河道相交范围内的区域；平原水库大坝两端外延五十米至五百米为半径的区域；（二）堤防堤身及背水侧护堤地，其中，一级堤防单侧护堤地范围为二十米至三十米，二、三级堤防单侧护堤地范围为十米至二十米；（三）输水管道（隧洞）；（四）流量十立方米每秒以上的灌溉排水渠道，渠道开挖边线（填方外脚线）外延五米至十米的区域；流量五立方米每秒以上十立方米每秒以下（不含本数）的灌溉排水渠道，渠道开挖边线（填方外脚线）外延一米至五米的区域；（五）水闸主体工程建筑物覆盖范围以外一定范围的区域，其中，大型水闸上、下游外延不大于三百米，两侧外延不大于一百米的区域；中型水闸上、下游外延不大于一百五十米，两侧外延不大于四十米的区域；（六）大、中型泵站厂区构筑物和前池、进出水道等建筑物外延十米至三十米的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_9e757a629462_18 : Rule :=
  ⟨"水利工程的管理范围按照下列标准划定：", .candidate, ["水库（水电站）土地征用线以内的库区；大坝背水坡脚外，为最大坝高（含基础）的十至三十倍长度对应的坝下区域；山谷型水库大坝两端至分水岭为半径，圆弧与库区土地征用线和河道相交范围内的区域；平原水库大坝两端外延五十米至五百米为半径的区域", "堤防堤身及背水侧护堤地，其中，一级堤防单侧护堤地范围为二十米至三十米，二、三级堤防单侧护堤地范围为十米至二十米", "输水管道（隧洞）", "流量十立方米每秒以上的灌溉排水渠道，渠道开挖边线（填方外脚线）外延五米至十米的区域；流量五立方米每秒以上十立方米每秒以下（不含本数）的灌溉排水渠道，渠道开挖边线（填方外脚线）外延一米至五米的区域", "水闸主体工程建筑物覆盖范围以外一定范围的区域，其中，大型水闸上、下游外延不大于三百米，两侧外延不大于一百米的区域；中型水闸上、下游外延不大于一百五十米，两侧外延不大于四十米的区域", "大、中型泵站厂区构筑物和前池、进出水道等建筑物外延十米至三十米的区域"]⟩
theorem rule_9e757a629462_18 (e : Evidence) :
    confirmed check_9e757a629462_18 e = true ↔ e.sameCase = true ∧ e.common check_9e757a629462_18.head = .yes ∧
      (∃ s ∈ check_9e757a629462_18.items, matched check_9e757a629462_18 e s = true) ∧
      (requiresAll check_9e757a629462_18.mode = true → ∀ s ∈ check_9e757a629462_18.items, accounted check_9e757a629462_18 e s = true) :=
  confirmed_iff check_9e757a629462_18 e
set_option maxRecDepth 4096 in
example : tests check_9e757a629462_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第十九条（节选）　水利工程保护范围按照下列标准划定：（一）水库管理范围边界向外延伸二百米至二千米（不超过分水岭脊线）的区域；（二）一级堤防管理范围边界向外延伸二百米至三百米的区域，二、三级堤防管理范围边界向外延伸一百米至二百米的区域；（三）输水管道（隧洞）上方地面和从其两侧边界向外延伸十米至五十米的地表范围，以及输水管道（隧洞）从外周向外延伸十米至五十米的地下空间；（四）灌溉排水渠道管理范围边界向外延伸不大于十米的区域；（五）大型水闸管理范围边界向上、下游延伸三百米至五百米，向两侧延伸二百米至三百米的区域；中型水闸管理范围边界向上、下游延伸二百米至三百米，向两侧延伸一百米至二百米的区域；（六）大、中型泵站管理范围边界向外延伸十米至三十米的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_9e757a629462_19 : Rule :=
  ⟨"水利工程保护范围按照下列标准划定：", .candidate, ["水库管理范围边界向外延伸二百米至二千米（不超过分水岭脊线）的区域", "一级堤防管理范围边界向外延伸二百米至三百米的区域，二、三级堤防管理范围边界向外延伸一百米至二百米的区域", "输水管道（隧洞）上方地面和从其两侧边界向外延伸十米至五十米的地表范围，以及输水管道（隧洞）从外周向外延伸十米至五十米的地下空间", "灌溉排水渠道管理范围边界向外延伸不大于十米的区域", "大型水闸管理范围边界向上、下游延伸三百米至五百米，向两侧延伸二百米至三百米的区域；中型水闸管理范围边界向上、下游延伸二百米至三百米，向两侧延伸一百米至二百米的区域", "大、中型泵站管理范围边界向外延伸十米至三十米的区域"]⟩
theorem rule_9e757a629462_19 (e : Evidence) :
    confirmed check_9e757a629462_19 e = true ↔ e.sameCase = true ∧ e.common check_9e757a629462_19.head = .yes ∧
      (∃ s ∈ check_9e757a629462_19.items, matched check_9e757a629462_19 e s = true) ∧
      (requiresAll check_9e757a629462_19.mode = true → ∀ s ∈ check_9e757a629462_19.items, accounted check_9e757a629462_19 e s = true) :=
  confirmed_iff check_9e757a629462_19 e
set_option maxRecDepth 4096 in
example : tests check_9e757a629462_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十四条（节选）　禁止在下列区域从事取土、挖砂、采石等可能造成水土流失的活动：（一）容易发生水土流失的沟壑边坡、沟头上部及山脊地带；（二）水库库区周边地带；（三）严重沙化区；（四）崩塌、滑坡危险区及泥石流易发区；（五）重大基础设施管理和保护范围；（六）法律、法规规定的其他禁止区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_f7223c0aa50d_14 : Rule :=
  ⟨"禁止在下列区域从事取土、挖砂、采石等可能造成水土流失的活动：", .prohibited, ["容易发生水土流失的沟壑边坡、沟头上部及山脊地带", "水库库区周边地带", "严重沙化区", "崩塌、滑坡危险区及泥石流易发区", "重大基础设施管理和保护范围", "法律、法规规定的其他禁止区域"]⟩
theorem rule_f7223c0aa50d_14 (e : Evidence) :
    confirmed check_f7223c0aa50d_14 e = true ↔ e.sameCase = true ∧ e.common check_f7223c0aa50d_14.head = .yes ∧
      (∃ s ∈ check_f7223c0aa50d_14.items, matched check_f7223c0aa50d_14 e s = true) ∧
      (requiresAll check_f7223c0aa50d_14.mode = true → ∀ s ∈ check_f7223c0aa50d_14.items, accounted check_f7223c0aa50d_14 e s = true) :=
  confirmed_iff check_f7223c0aa50d_14 e
set_option maxRecDepth 4096 in
example : tests check_f7223c0aa50d_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第十三条（节选）　法律援助机构可以采取下列方式提供法律援助：（一）法律咨询、代拟法律文书；（二）刑事辩护和刑事诉讼代理；（三）民事诉讼代理；（四）行政复议、行政诉讼代理；（五）仲裁和其他非诉讼法律事务代理；（六）办理公证证明、司法鉴定；（七）法律、法规规定的其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_0d78b7c20544_13 : Rule :=
  ⟨"法律援助机构可以采取下列方式提供法律援助：", .candidate, ["法律咨询、代拟法律文书", "刑事辩护和刑事诉讼代理", "民事诉讼代理", "行政复议、行政诉讼代理", "仲裁和其他非诉讼法律事务代理", "办理公证证明、司法鉴定", "法律、法规规定的其他方式"]⟩
theorem rule_0d78b7c20544_13 (e : Evidence) :
    confirmed check_0d78b7c20544_13 e = true ↔ e.sameCase = true ∧ e.common check_0d78b7c20544_13.head = .yes ∧
      (∃ s ∈ check_0d78b7c20544_13.items, matched check_0d78b7c20544_13 e s = true) ∧
      (requiresAll check_0d78b7c20544_13.mode = true → ∀ s ∈ check_0d78b7c20544_13.items, accounted check_0d78b7c20544_13 e s = true) :=
  confirmed_iff check_0d78b7c20544_13 e
set_option maxRecDepth 4096 in
example : tests check_0d78b7c20544_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第三十四条（节选）　有下列情形之一的，公安机关、人民检察院、人民法院应当在五日内将相关法律文书副本或者复印件送达承办案件的法律援助人员：（一）公安机关撤销案件或者移送审查起诉的；（二）人民检察院作出提起公诉、不起诉或者撤销案件决定的；（三）人民法院终止审理或者作出裁决的；4.公安机关、人民检察院、人民法院将案件移送其他机关办理的。
连续编号分项核对·择一事由的触发
-/
def check_0d78b7c20544_34 : Rule :=
  ⟨"有下列情形之一的，公安机关、人民检察院、人民法院应当在五日内将相关法律文书副本或者复印件送达承办案件的法律援助人员：", .reason, ["公安机关撤销案件或者移送审查起诉的", "人民检察院作出提起公诉、不起诉或者撤销案件决定的", "人民法院终止审理或者作出裁决的；4.公安机关、人民检察院、人民法院将案件移送其他机关办理的"]⟩
theorem rule_0d78b7c20544_34 (e : Evidence) :
    confirmed check_0d78b7c20544_34 e = true ↔ e.sameCase = true ∧ e.common check_0d78b7c20544_34.head = .yes ∧
      (∃ s ∈ check_0d78b7c20544_34.items, matched check_0d78b7c20544_34 e s = true) ∧
      (requiresAll check_0d78b7c20544_34.mode = true → ∀ s ∈ check_0d78b7c20544_34.items, accounted check_0d78b7c20544_34 e s = true) :=
  confirmed_iff check_0d78b7c20544_34 e
set_option maxRecDepth 4096 in
example : tests check_0d78b7c20544_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第十四条（节选）　船长对海洋渔业船舶安全生产直接负责，在组织开展渔业生产、保障水上人身与财产安全和处置突发事件等方面，具有独立决定权，应当履行下列安全职责：（一）在开航前进行安全隐患排查，确保船舶和渔业船员持有符合法定要求的证书、文书以及有关航行资料，并确保开航时船舶适航、船员适任；（二）确保船舶符合最低配员标准，保证正常值班；（三）不得携带与捕捞许可证核定不符的渔具；（四）不得超过船舶核定载员定额或者载重量载运人员或者物品，合理配载；（五）不得超越抗风等级、船舶检验证书核定的航区航行或者作业，遵守避碰规则；（六）经常检查安全通信导航设备，发现出现故障或者异常的，主动及时报告渔业执法机构；（七）组织渔业船员开展日常训练、应急演练；（八）在省、沿海地区市、县人民政府规划的渔港水域内停泊，服从渔业执法机构对渔港水域交通安全秩序的管理，不得在渔港内的航道、港池、锚地和停泊区，从事有碍海上交通安全的活动；（九）船舶进港、出港、靠泊、离泊，通过交通密集区、危险航区等区域，或者遇有恶劣天气和海况，或者发生水上交通事故、船舶保安事件以及其他紧急情况时，在驾驶台值班，必要时直接指挥船舶；（十）按照规定办理船舶进出港报告手续；（十一）按照规定填写渔捞日志；（十二）全力保障在船人员安全，发生水上安全事故危及船上人员或者财产安全时，立即采取一切手段发出报警，并组织船员尽力施救；在不严重危及自身安全的情况下，尽力救助其他遇险船舶和人员。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_5b40b9fb44f8_14 : Rule :=
  ⟨"船长对海洋渔业船舶安全生产直接负责，在组织开展渔业生产、保障水上人身与财产安全和处置突发事件等方面，具有独立决定权，应当履行下列安全职责：", .role, ["在开航前进行安全隐患排查，确保船舶和渔业船员持有符合法定要求的证书、文书以及有关航行资料，并确保开航时船舶适航、船员适任", "确保船舶符合最低配员标准，保证正常值班", "不得携带与捕捞许可证核定不符的渔具", "不得超过船舶核定载员定额或者载重量载运人员或者物品，合理配载", "不得超越抗风等级、船舶检验证书核定的航区航行或者作业，遵守避碰规则", "经常检查安全通信导航设备，发现出现故障或者异常的，主动及时报告渔业执法机构", "组织渔业船员开展日常训练、应急演练", "在省、沿海地区市、县人民政府规划的渔港水域内停泊，服从渔业执法机构对渔港水域交通安全秩序的管理，不得在渔港内的航道、港池、锚地和停泊区，从事有碍海上交通安全的活动", "船舶进港、出港、靠泊、离泊，通过交通密集区、危险航区等区域，或者遇有恶劣天气和海况，或者发生水上交通事故、船舶保安事件以及其他紧急情况时，在驾驶台值班，必要时直接指挥船舶", "按照规定办理船舶进出港报告手续", "按照规定填写渔捞日志", "全力保障在船人员安全，发生水上安全事故危及船上人员或者财产安全时，立即采取一切手段发出报警，并组织船员尽力施救；在不严重危及自身安全的情况下，尽力救助其他遇险船舶和人员"]⟩
theorem rule_5b40b9fb44f8_14 (e : Evidence) :
    confirmed check_5b40b9fb44f8_14 e = true ↔ e.sameCase = true ∧ e.common check_5b40b9fb44f8_14.head = .yes ∧
      (∃ s ∈ check_5b40b9fb44f8_14.items, matched check_5b40b9fb44f8_14 e s = true) ∧
      (requiresAll check_5b40b9fb44f8_14.mode = true → ∀ s ∈ check_5b40b9fb44f8_14.items, accounted check_5b40b9fb44f8_14 e s = true) :=
  confirmed_iff check_5b40b9fb44f8_14 e
set_option maxRecDepth 4096 in
example : tests check_5b40b9fb44f8_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第二十四条（节选）　经营者不得以格式条款、通知、声明、店堂告示等方式，作出含有下列内容的规定：（一）免除或者部分免除经营者对其所提供商品或者服务应当承担的修理、重作、更换、退货、补足商品数量、退还货款和服务费用、赔偿损失等责任；（二）排除或者限制消费者提出修理、更换、退货、赔偿损失以及获得违约金和其他合理赔偿的权利；（三）排除或者限制消费者依法投诉、举报、提起诉讼的权利；（四）强制或者变相强制消费者购买和使用其提供的或者其指定经营者提供的商品或者服务，对不接受其不合理条件的消费者拒绝提供相应商品或者服务，或者提高收费标准；（五）强化自身变更或者解除合同的权利，限制消费者依法变更或者解除合同权利；（六）单方享有解释权或者最终解释权；（七）其他对消费者不公平、不合理的规定。
连续编号分项核对·列举禁令的行为命中
-/
def check_7a9adcfda7c8_24 : Rule :=
  ⟨"经营者不得以格式条款、通知、声明、店堂告示等方式，作出含有下列内容的规定：", .prohibited, ["免除或者部分免除经营者对其所提供商品或者服务应当承担的修理、重作、更换、退货、补足商品数量、退还货款和服务费用、赔偿损失等责任", "排除或者限制消费者提出修理、更换、退货、赔偿损失以及获得违约金和其他合理赔偿的权利", "排除或者限制消费者依法投诉、举报、提起诉讼的权利", "强制或者变相强制消费者购买和使用其提供的或者其指定经营者提供的商品或者服务，对不接受其不合理条件的消费者拒绝提供相应商品或者服务，或者提高收费标准", "强化自身变更或者解除合同的权利，限制消费者依法变更或者解除合同权利", "单方享有解释权或者最终解释权", "其他对消费者不公平、不合理的规定"]⟩
theorem rule_7a9adcfda7c8_24 (e : Evidence) :
    confirmed check_7a9adcfda7c8_24 e = true ↔ e.sameCase = true ∧ e.common check_7a9adcfda7c8_24.head = .yes ∧
      (∃ s ∈ check_7a9adcfda7c8_24.items, matched check_7a9adcfda7c8_24 e s = true) ∧
      (requiresAll check_7a9adcfda7c8_24.mode = true → ∀ s ∈ check_7a9adcfda7c8_24.items, accounted check_7a9adcfda7c8_24 e s = true) :=
  confirmed_iff check_7a9adcfda7c8_24 e
set_option maxRecDepth 4096 in
example : tests check_7a9adcfda7c8_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第三十九条（节选）　有下列情况之一的，业主委员会可以决定终止其委员、候补委员资格：（一）以书面形式向业主大会、业主委员会或者居（村）民委员会提出辞职的；（二）因疾病等原因丧失履行职责能力的；（三）不履行业主义务的；（四）无正当理由连续三次不参加业主委员会会议的；（五）本人、配偶及其亲属在为本物业管理区域提供服务的物业服务企业任职的；（六）法律、法规以及管理规约规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_c717c743a0b1_39 : Rule :=
  ⟨"有下列情况之一的，业主委员会可以决定终止其委员、候补委员资格：", .reason, ["以书面形式向业主大会、业主委员会或者居（村）民委员会提出辞职的", "因疾病等原因丧失履行职责能力的", "不履行业主义务的", "无正当理由连续三次不参加业主委员会会议的", "本人、配偶及其亲属在为本物业管理区域提供服务的物业服务企业任职的", "法律、法规以及管理规约规定的其他情形"]⟩
theorem rule_c717c743a0b1_39 (e : Evidence) :
    confirmed check_c717c743a0b1_39 e = true ↔ e.sameCase = true ∧ e.common check_c717c743a0b1_39.head = .yes ∧
      (∃ s ∈ check_c717c743a0b1_39.items, matched check_c717c743a0b1_39 e s = true) ∧
      (requiresAll check_c717c743a0b1_39.mode = true → ∀ s ∈ check_c717c743a0b1_39.items, accounted check_c717c743a0b1_39 e s = true) :=
  confirmed_iff check_c717c743a0b1_39 e
set_option maxRecDepth 4096 in
example : tests check_c717c743a0b1_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第三十七条（节选）　单位和个人实施下列可能影响电信设施安全行为的，必须事先征得电信设施产权单位的同意，并采取有效防护措施或者承担相应费用：（一）因建设施工需要搬迁、拆除电信设施或者改变通信方式的；（二）新建或者改建道路、铁道、桥涵、隧道、房屋、农田水利工程以及敷设管道、疏浚航道的；（三）架设输电线路、电车线路、专用电信线路、广播电视传输线路以及设置电气设备的；（四）其他可能影响电信设施安全的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_d7c453eee350_37 : Rule :=
  ⟨"单位和个人实施下列可能影响电信设施安全行为的，必须事先征得电信设施产权单位的同意，并采取有效防护措施或者承担相应费用：", .candidate, ["因建设施工需要搬迁、拆除电信设施或者改变通信方式的", "新建或者改建道路、铁道、桥涵、隧道、房屋、农田水利工程以及敷设管道、疏浚航道的", "架设输电线路、电车线路、专用电信线路、广播电视传输线路以及设置电气设备的", "其他可能影响电信设施安全的行为"]⟩
theorem rule_d7c453eee350_37 (e : Evidence) :
    confirmed check_d7c453eee350_37 e = true ↔ e.sameCase = true ∧ e.common check_d7c453eee350_37.head = .yes ∧
      (∃ s ∈ check_d7c453eee350_37.items, matched check_d7c453eee350_37 e s = true) ∧
      (requiresAll check_d7c453eee350_37.mode = true → ∀ s ∈ check_d7c453eee350_37.items, accounted check_d7c453eee350_37 e s = true) :=
  confirmed_iff check_d7c453eee350_37 e
set_option maxRecDepth 4096 in
example : tests check_d7c453eee350_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十三条（节选）　电力专用通信设施及其辅助设施的保护范围：（一）电力通信线路的电杆、拉线、导线、线担、分线盒、分线箱、电缆、光缆、管道、天线、馈线、地线等；（二）电力通信无线电台、光通信站、微波站（塔）、载波通信站、终端通信接入站、卫星地面站及其有关辅助设施。
连续编号分项核对·列举事项的分项归属
-/
def check_28c7987d7db7_13 : Rule :=
  ⟨"电力专用通信设施及其辅助设施的保护范围：", .candidate, ["电力通信线路的电杆、拉线、导线、线担、分线盒、分线箱、电缆、光缆、管道、天线、馈线、地线等", "电力通信无线电台、光通信站、微波站（塔）、载波通信站、终端通信接入站、卫星地面站及其有关辅助设施"]⟩
theorem rule_28c7987d7db7_13 (e : Evidence) :
    confirmed check_28c7987d7db7_13 e = true ↔ e.sameCase = true ∧ e.common check_28c7987d7db7_13.head = .yes ∧
      (∃ s ∈ check_28c7987d7db7_13.items, matched check_28c7987d7db7_13 e s = true) ∧
      (requiresAll check_28c7987d7db7_13.mode = true → ∀ s ∈ check_28c7987d7db7_13.items, accounted check_28c7987d7db7_13 e s = true) :=
  confirmed_iff check_28c7987d7db7_13 e
set_option maxRecDepth 4096 in
example : tests check_28c7987d7db7_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第十五条（节选）　电梯使用单位按照下列规定确定：（一）新安装的电梯尚未移交的，项目建设单位为电梯使用单位；（二）电梯所有权人委托物业服务企业或者其他单位管理的，其受委托管理的单位为电梯使用单位；（三）电梯为单一所有权人的，所有权人为电梯使用单位；（四）电梯属于多个所有权人共有的，应当协商确定电梯使用单位；属于多个所有权人，且所有权人未按照上述规定明确电梯使用单位的，所在地的乡镇人民政府、街道办事处应当协调确定电梯使用单位；（五）电梯所有权人出租、出借或者以其他方式转移电梯使用权的，应当通过书面协议约定电梯使用单位；未约定的，电梯所有权人为电梯使用单位。
连续编号分项核对·列举事项的分项归属
-/
def check_e5f1bc90fe6c_15 : Rule :=
  ⟨"电梯使用单位按照下列规定确定：", .candidate, ["新安装的电梯尚未移交的，项目建设单位为电梯使用单位", "电梯所有权人委托物业服务企业或者其他单位管理的，其受委托管理的单位为电梯使用单位", "电梯为单一所有权人的，所有权人为电梯使用单位", "电梯属于多个所有权人共有的，应当协商确定电梯使用单位；属于多个所有权人，且所有权人未按照上述规定明确电梯使用单位的，所在地的乡镇人民政府、街道办事处应当协调确定电梯使用单位", "电梯所有权人出租、出借或者以其他方式转移电梯使用权的，应当通过书面协议约定电梯使用单位；未约定的，电梯所有权人为电梯使用单位"]⟩
theorem rule_e5f1bc90fe6c_15 (e : Evidence) :
    confirmed check_e5f1bc90fe6c_15 e = true ↔ e.sameCase = true ∧ e.common check_e5f1bc90fe6c_15.head = .yes ∧
      (∃ s ∈ check_e5f1bc90fe6c_15.items, matched check_e5f1bc90fe6c_15 e s = true) ∧
      (requiresAll check_e5f1bc90fe6c_15.mode = true → ∀ s ∈ check_e5f1bc90fe6c_15.items, accounted check_e5f1bc90fe6c_15 e s = true) :=
  confirmed_iff check_e5f1bc90fe6c_15 e
set_option maxRecDepth 4096 in
example : tests check_e5f1bc90fe6c_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二十八条（节选）　矛盾纠纷排查包括下列事项：（一）因土地承包、土地征收、房屋拆迁、农民工工资、企业重组破产等可能引发的矛盾纠纷；（二）因婚姻家庭、邻里关系、损害赔偿、房屋所有权属等可能引发的矛盾纠纷；（三）因金融、医疗、教育、生态环境等可能引发的矛盾纠纷；（四）因生活困难、失业待业以及缠诉缠访等可能引发的矛盾纠纷；（五）其他可能引发矛盾纠纷的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6eb7027b236e_28 : Rule :=
  ⟨"矛盾纠纷排查包括下列事项：", .candidate, ["因土地承包、土地征收、房屋拆迁、农民工工资、企业重组破产等可能引发的矛盾纠纷", "因婚姻家庭、邻里关系、损害赔偿、房屋所有权属等可能引发的矛盾纠纷", "因金融、医疗、教育、生态环境等可能引发的矛盾纠纷", "因生活困难、失业待业以及缠诉缠访等可能引发的矛盾纠纷", "其他可能引发矛盾纠纷的事项"]⟩
theorem rule_6eb7027b236e_28 (e : Evidence) :
    confirmed check_6eb7027b236e_28 e = true ↔ e.sameCase = true ∧ e.common check_6eb7027b236e_28.head = .yes ∧
      (∃ s ∈ check_6eb7027b236e_28.items, matched check_6eb7027b236e_28 e s = true) ∧
      (requiresAll check_6eb7027b236e_28.mode = true → ∀ s ∈ check_6eb7027b236e_28.items, accounted check_6eb7027b236e_28 e s = true) :=
  confirmed_iff check_6eb7027b236e_28 e
set_option maxRecDepth 4096 in
example : tests check_6eb7027b236e_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第二十一条（节选）　有关部门和单位根据履行职责的需要，应当在下列事项中查询公共信用信息，使用信用服务：（一）实施行政许可、行政检查、监督抽验和行政处罚裁量；（二）政府采购、招标投标、资金和项目支持、国有土地使用权出让、科研管理等；（三）居住证管理、落户管理、居民身份证异地受理和出入境管理；（四）国家工作人员招录、职务任用和晋升；（五）人大代表、政协委员候选人人选资格审查；（六）表彰奖励；（七）其他日常管理工作。
连续编号分项核对·列举事项的分项归属
-/
def check_3605e77d032a_21 : Rule :=
  ⟨"有关部门和单位根据履行职责的需要，应当在下列事项中查询公共信用信息，使用信用服务：", .candidate, ["实施行政许可、行政检查、监督抽验和行政处罚裁量", "政府采购、招标投标、资金和项目支持、国有土地使用权出让、科研管理等", "居住证管理、落户管理、居民身份证异地受理和出入境管理", "国家工作人员招录、职务任用和晋升", "人大代表、政协委员候选人人选资格审查", "表彰奖励", "其他日常管理工作"]⟩
theorem rule_3605e77d032a_21 (e : Evidence) :
    confirmed check_3605e77d032a_21 e = true ↔ e.sameCase = true ∧ e.common check_3605e77d032a_21.head = .yes ∧
      (∃ s ∈ check_3605e77d032a_21.items, matched check_3605e77d032a_21 e s = true) ∧
      (requiresAll check_3605e77d032a_21.mode = true → ∀ s ∈ check_3605e77d032a_21.items, accounted check_3605e77d032a_21 e s = true) :=
  confirmed_iff check_3605e77d032a_21 e
set_option maxRecDepth 4096 in
example : tests check_3605e77d032a_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第二十六条（节选）　有关部门和单位在法定权限范围内对失信主体采取下列惩戒措施:（一）在行政管理和公共服务中，限制享受告知承诺、容缺受理等相关便利措施；（二）在财政性资金分配和授信中，给予限制；（三）在公共资源交易中，给予降低信用等次等措施；（四）限制授予荣誉称号；（五）对参与政府投资或者政府与社会资本合作的建设项目，予以提高保证金比例；（六）法律、法规以及国家规定的其他惩戒措施。
连续编号分项核对·列举事项的分项归属
-/
def check_3605e77d032a_26 : Rule :=
  ⟨"有关部门和单位在法定权限范围内对失信主体采取下列惩戒措施:", .candidate, ["在行政管理和公共服务中，限制享受告知承诺、容缺受理等相关便利措施", "在财政性资金分配和授信中，给予限制", "在公共资源交易中，给予降低信用等次等措施", "限制授予荣誉称号", "对参与政府投资或者政府与社会资本合作的建设项目，予以提高保证金比例", "法律、法规以及国家规定的其他惩戒措施"]⟩
theorem rule_3605e77d032a_26 (e : Evidence) :
    confirmed check_3605e77d032a_26 e = true ↔ e.sameCase = true ∧ e.common check_3605e77d032a_26.head = .yes ∧
      (∃ s ∈ check_3605e77d032a_26.items, matched check_3605e77d032a_26 e s = true) ∧
      (requiresAll check_3605e77d032a_26.mode = true → ∀ s ∈ check_3605e77d032a_26.items, accounted check_3605e77d032a_26 e s = true) :=
  confirmed_iff check_3605e77d032a_26 e
set_option maxRecDepth 4096 in
example : tests check_3605e77d032a_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第十一条（节选）　代表在任期内，由于下列情形代表资格终止而出缺的，可以进行补选：（一）死亡的；（二）地方各级人民代表大会代表迁出或者调离本行政区域的；（三）辞职被接受的；（四）未经批准两次不出席本级人民代表大会会议的；（五）被罢免的；（六）丧失中华人民共和国国籍的；（七）依照法律被剥夺政治权利的；（八）丧失行为能力的。
连续编号分项核对·列举事项的分项归属
-/
def check_9fd599223f74_11 : Rule :=
  ⟨"代表在任期内，由于下列情形代表资格终止而出缺的，可以进行补选：", .candidate, ["死亡的", "地方各级人民代表大会代表迁出或者调离本行政区域的", "辞职被接受的", "未经批准两次不出席本级人民代表大会会议的", "被罢免的", "丧失中华人民共和国国籍的", "依照法律被剥夺政治权利的", "丧失行为能力的"]⟩
theorem rule_9fd599223f74_11 (e : Evidence) :
    confirmed check_9fd599223f74_11 e = true ↔ e.sameCase = true ∧ e.common check_9fd599223f74_11.head = .yes ∧
      (∃ s ∈ check_9fd599223f74_11.items, matched check_9fd599223f74_11 e s = true) ∧
      (requiresAll check_9fd599223f74_11.mode = true → ∀ s ∈ check_9fd599223f74_11.items, accounted check_9fd599223f74_11 e s = true) :=
  confirmed_iff check_9fd599223f74_11 e
set_option maxRecDepth 4096 in
example : tests check_9fd599223f74_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第二十九条（节选）　省、市人民政府应当在基本建设、技术改造资金中安排节能资金，县人民政府根据实际情况安排节能资金，用于支持下列活动：（一）重大节能工程示范项目；（二）推广成熟、有效、有广泛作用的节能工艺、技术、设备、措施；（三）向社会提供节能培训、节能指导，传授节能技术和管理经验等公共服务；（四）新能源和可再生能源的开发。
连续编号分项核对·列举事项的分项归属
-/
def check_4aae65160395_29 : Rule :=
  ⟨"省、市人民政府应当在基本建设、技术改造资金中安排节能资金，县人民政府根据实际情况安排节能资金，用于支持下列活动：", .candidate, ["重大节能工程示范项目", "推广成熟、有效、有广泛作用的节能工艺、技术、设备、措施", "向社会提供节能培训、节能指导，传授节能技术和管理经验等公共服务", "新能源和可再生能源的开发"]⟩
theorem rule_4aae65160395_29 (e : Evidence) :
    confirmed check_4aae65160395_29 e = true ↔ e.sameCase = true ∧ e.common check_4aae65160395_29.head = .yes ∧
      (∃ s ∈ check_4aae65160395_29.items, matched check_4aae65160395_29 e s = true) ∧
      (requiresAll check_4aae65160395_29.mode = true → ∀ s ∈ check_4aae65160395_29.items, accounted check_4aae65160395_29 e s = true) :=
  confirmed_iff check_4aae65160395_29 e
set_option maxRecDepth 4096 in
example : tests check_4aae65160395_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十六条（节选）　公安机关实施检查的内容包括下列事项：（一）安全需求是否发生变化，原定保护等级是否准确；（二）信息系统运营、使用单位安全管理制度、措施的落实情况；（三）信息系统运营、使用单位及其主管部门对信息系统安全状况的检查情况；（四）安全等级测评是否符合要求；（五）信息安全产品使用是否符合要求；（六）信息系统安全整改情况；（七）备案材料与信息系统运营、使用单位是否符合；（八）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f66d40c6aacc_16 : Rule :=
  ⟨"公安机关实施检查的内容包括下列事项：", .candidate, ["安全需求是否发生变化，原定保护等级是否准确", "信息系统运营、使用单位安全管理制度、措施的落实情况", "信息系统运营、使用单位及其主管部门对信息系统安全状况的检查情况", "安全等级测评是否符合要求", "信息安全产品使用是否符合要求", "信息系统安全整改情况", "备案材料与信息系统运营、使用单位是否符合", "法律、法规规定的其他事项"]⟩
theorem rule_f66d40c6aacc_16 (e : Evidence) :
    confirmed check_f66d40c6aacc_16 e = true ↔ e.sameCase = true ∧ e.common check_f66d40c6aacc_16.head = .yes ∧
      (∃ s ∈ check_f66d40c6aacc_16.items, matched check_f66d40c6aacc_16 e s = true) ∧
      (requiresAll check_f66d40c6aacc_16.mode = true → ∀ s ∈ check_f66d40c6aacc_16.items, accounted check_f66d40c6aacc_16 e s = true) :=
  confirmed_iff check_f66d40c6aacc_16 e
set_option maxRecDepth 4096 in
example : tests check_f66d40c6aacc_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第六条（节选）　从事下列活动必须使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编播广播、电视节目；（三）发表报告、学术论文；（四）制作、发布广告；（五）制定各种技术标准、检定规程；（六）出版发行图书、报纸、刊物；（七）制作、印发票据、票证、账册；（八）出具检测、检验数据；（九）制造、销售商品及标注商品标识；（十）国家和省规定须标明计量单位的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_f7b27afeea21_6 : Rule :=
  ⟨"从事下列活动必须使用国家法定计量单位：", .candidate, ["制发公文、公报、统计报表", "编播广播、电视节目", "发表报告、学术论文", "制作、发布广告", "制定各种技术标准、检定规程", "出版发行图书、报纸、刊物", "制作、印发票据、票证、账册", "出具检测、检验数据", "制造、销售商品及标注商品标识", "国家和省规定须标明计量单位的其他活动"]⟩
theorem rule_f7b27afeea21_6 (e : Evidence) :
    confirmed check_f7b27afeea21_6 e = true ↔ e.sameCase = true ∧ e.common check_f7b27afeea21_6.head = .yes ∧
      (∃ s ∈ check_f7b27afeea21_6.items, matched check_f7b27afeea21_6 e s = true) ∧
      (requiresAll check_f7b27afeea21_6.mode = true → ∀ s ∈ check_f7b27afeea21_6.items, accounted check_f7b27afeea21_6 e s = true) :=
  confirmed_iff check_f7b27afeea21_6 e
set_option maxRecDepth 4096 in
example : tests check_f7b27afeea21_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第五条（节选）　财政部门对下列事项实施财政监督：（一）本级各部门和单位预算、决算草案编制以及预算执行情况；（二）本级各部门和单位预算收入上缴情况；（三）本级预算收入征收部门征收预算收入情况；（四）本级各部门和单位行政事业经费和财政专项资金的申请、拨付和使用情况；（五）国库办理的本级地方预算收入的收纳、划分、留解、退付和预算支出的拨付情况；（六）政府性基金的使用以及行政事业性收费、罚没收入的管理情况；（七）政府债务管理以及债务资金使用情况；（八）本级政府采购制度执行情况；（九）财务会计制度执行情况；（十）会计师事务所和资产评估机构的执业情况；（十一）法律、法规规定的其他财政监督事项。
连续编号分项核对·列举事项的分项归属
-/
def check_3a5c9980dd4d_5 : Rule :=
  ⟨"财政部门对下列事项实施财政监督：", .candidate, ["本级各部门和单位预算、决算草案编制以及预算执行情况", "本级各部门和单位预算收入上缴情况", "本级预算收入征收部门征收预算收入情况", "本级各部门和单位行政事业经费和财政专项资金的申请、拨付和使用情况", "国库办理的本级地方预算收入的收纳、划分、留解、退付和预算支出的拨付情况", "政府性基金的使用以及行政事业性收费、罚没收入的管理情况", "政府债务管理以及债务资金使用情况", "本级政府采购制度执行情况", "财务会计制度执行情况", "会计师事务所和资产评估机构的执业情况", "法律、法规规定的其他财政监督事项"]⟩
theorem rule_3a5c9980dd4d_5 (e : Evidence) :
    confirmed check_3a5c9980dd4d_5 e = true ↔ e.sameCase = true ∧ e.common check_3a5c9980dd4d_5.head = .yes ∧
      (∃ s ∈ check_3a5c9980dd4d_5.items, matched check_3a5c9980dd4d_5 e s = true) ∧
      (requiresAll check_3a5c9980dd4d_5.mode = true → ∀ s ∈ check_3a5c9980dd4d_5.items, accounted check_3a5c9980dd4d_5 e s = true) :=
  confirmed_iff check_3a5c9980dd4d_5 e
set_option maxRecDepth 4096 in
example : tests check_3a5c9980dd4d_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第二十一条（节选）　驾驶非机动车违反交通管制规定强行通行，不听劝阻的，按照下列规定罚款：（一）驾驶自行车的，处300元罚款；（二）驾驶其他非机动车的，处500元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cae2df8ec3_21 : Rule :=
  ⟨"驾驶非机动车违反交通管制规定强行通行，不听劝阻的，按照下列规定罚款：", .candidate, ["驾驶自行车的，处300元罚款", "驾驶其他非机动车的，处500元罚款"]⟩
theorem rule_f9cae2df8ec3_21 (e : Evidence) :
    confirmed check_f9cae2df8ec3_21 e = true ↔ e.sameCase = true ∧ e.common check_f9cae2df8ec3_21.head = .yes ∧
      (∃ s ∈ check_f9cae2df8ec3_21.items, matched check_f9cae2df8ec3_21 e s = true) ∧
      (requiresAll check_f9cae2df8ec3_21.mode = true → ∀ s ∈ check_f9cae2df8ec3_21.items, accounted check_f9cae2df8ec3_21 e s = true) :=
  confirmed_iff check_f9cae2df8ec3_21 e
set_option maxRecDepth 4096 in
example : tests check_f9cae2df8ec3_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第二十二条（节选）　驾驶非机动车造成交通事故后逃逸，尚不构成犯罪的，按照下列规定罚款：（一）仅造成他人财物损失的，处500元罚款；（二）造成他人受伤的，处1000元罚款；（三）造成他人死亡的，处2000元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cae2df8ec3_22 : Rule :=
  ⟨"驾驶非机动车造成交通事故后逃逸，尚不构成犯罪的，按照下列规定罚款：", .candidate, ["仅造成他人财物损失的，处500元罚款", "造成他人受伤的，处1000元罚款", "造成他人死亡的，处2000元罚款"]⟩
theorem rule_f9cae2df8ec3_22 (e : Evidence) :
    confirmed check_f9cae2df8ec3_22 e = true ↔ e.sameCase = true ∧ e.common check_f9cae2df8ec3_22.head = .yes ∧
      (∃ s ∈ check_f9cae2df8ec3_22.items, matched check_f9cae2df8ec3_22 e s = true) ∧
      (requiresAll check_f9cae2df8ec3_22.mode = true → ∀ s ∈ check_f9cae2df8ec3_22.items, accounted check_f9cae2df8ec3_22 e s = true) :=
  confirmed_iff check_f9cae2df8ec3_22 e
set_option maxRecDepth 4096 in
example : tests check_f9cae2df8ec3_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十条（节选）　驾驶拼装的机动车或者已达到报废标准的机动车上道路行驶的，按照下列规定罚款：（一）驾驶摩托车的，处500元罚款；（二）驾驶拖拉机、低速载货汽车、三轮汽车的，处1000元罚款；（三）驾驶小型或者微型载客汽车、轻型或者微型载货汽车、轮式自行机械、专项作业车的，处1500元罚款；（四）驾驶大型或者中型载客汽车、重型或者中型载货汽车、牵引车的，处2000元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cae2df8ec3_30 : Rule :=
  ⟨"驾驶拼装的机动车或者已达到报废标准的机动车上道路行驶的，按照下列规定罚款：", .candidate, ["驾驶摩托车的，处500元罚款", "驾驶拖拉机、低速载货汽车、三轮汽车的，处1000元罚款", "驾驶小型或者微型载客汽车、轻型或者微型载货汽车、轮式自行机械、专项作业车的，处1500元罚款", "驾驶大型或者中型载客汽车、重型或者中型载货汽车、牵引车的，处2000元罚款"]⟩
theorem rule_f9cae2df8ec3_30 (e : Evidence) :
    confirmed check_f9cae2df8ec3_30 e = true ↔ e.sameCase = true ∧ e.common check_f9cae2df8ec3_30.head = .yes ∧
      (∃ s ∈ check_f9cae2df8ec3_30.items, matched check_f9cae2df8ec3_30 e s = true) ∧
      (requiresAll check_f9cae2df8ec3_30.mode = true → ∀ s ∈ check_f9cae2df8ec3_30.items, accounted check_f9cae2df8ec3_30 e s = true) :=
  confirmed_iff check_f9cae2df8ec3_30 e
set_option maxRecDepth 4096 in
example : tests check_f9cae2df8ec3_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十一条（节选）　驾驶机动车超过规定时速的，按照下列规定罚款：（一）在高速公路以外的道路上，超过规定时速低于50%的，处200元罚款；达到或者超过规定时速50%的，超速每增加10%（低于10%的按10%计），加处300元罚款，最高处2000元罚款；（二）在高速公路上，超过规定时速低于50%的，处200元罚款；达到或者超过规定时速50%，处2000元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cae2df8ec3_31 : Rule :=
  ⟨"驾驶机动车超过规定时速的，按照下列规定罚款：", .candidate, ["在高速公路以外的道路上，超过规定时速低于50%的，处200元罚款；达到或者超过规定时速50%的，超速每增加10%（低于10%的按10%计），加处300元罚款，最高处2000元罚款", "在高速公路上，超过规定时速低于50%的，处200元罚款；达到或者超过规定时速50%，处2000元罚款"]⟩
theorem rule_f9cae2df8ec3_31 (e : Evidence) :
    confirmed check_f9cae2df8ec3_31 e = true ↔ e.sameCase = true ∧ e.common check_f9cae2df8ec3_31.head = .yes ∧
      (∃ s ∈ check_f9cae2df8ec3_31.items, matched check_f9cae2df8ec3_31 e s = true) ∧
      (requiresAll check_f9cae2df8ec3_31.mode = true → ∀ s ∈ check_f9cae2df8ec3_31.items, accounted check_f9cae2df8ec3_31 e s = true) :=
  confirmed_iff check_f9cae2df8ec3_31 e
set_option maxRecDepth 4096 in
example : tests check_f9cae2df8ec3_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十二条（节选）　货运机动车载物超过核定载质量的，按照下列规定罚款：（一）超过核定载质量低于10%的，处200元罚款；达到10%的，处300元罚款；超过10%的，每增加10%（低于10%的按10%计），加处100元罚款；达到30%的，处500元罚款；（二）超过核定载质量30%的，每增加10%（低于10%的按10%计），加处400元罚款；（三）达到或者超过核定载质量60%的，处2000元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cae2df8ec3_32 : Rule :=
  ⟨"货运机动车载物超过核定载质量的，按照下列规定罚款：", .candidate, ["超过核定载质量低于10%的，处200元罚款；达到10%的，处300元罚款；超过10%的，每增加10%（低于10%的按10%计），加处100元罚款；达到30%的，处500元罚款", "超过核定载质量30%的，每增加10%（低于10%的按10%计），加处400元罚款", "达到或者超过核定载质量60%的，处2000元罚款"]⟩
theorem rule_f9cae2df8ec3_32 (e : Evidence) :
    confirmed check_f9cae2df8ec3_32 e = true ↔ e.sameCase = true ∧ e.common check_f9cae2df8ec3_32.head = .yes ∧
      (∃ s ∈ check_f9cae2df8ec3_32.items, matched check_f9cae2df8ec3_32 e s = true) ∧
      (requiresAll check_f9cae2df8ec3_32.mode = true → ∀ s ∈ check_f9cae2df8ec3_32.items, accounted check_f9cae2df8ec3_32 e s = true) :=
  confirmed_iff check_f9cae2df8ec3_32 e
set_option maxRecDepth 4096 in
example : tests check_f9cae2df8ec3_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十三条（节选）　机动车载人超过规定人数的，按照下列规定罚款：（一）机动车载人超过核定人数的，每超1人处50元罚款，最高处200元罚款；（二）公路客运机动车超过额定乘员低于20%的，处200元罚款；达到20%的，处500元罚款；超过20%的，每多超1人加处200元罚款，最高处2000元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cae2df8ec3_33 : Rule :=
  ⟨"机动车载人超过规定人数的，按照下列规定罚款：", .candidate, ["机动车载人超过核定人数的，每超1人处50元罚款，最高处200元罚款", "公路客运机动车超过额定乘员低于20%的，处200元罚款；达到20%的，处500元罚款；超过20%的，每多超1人加处200元罚款，最高处2000元罚款"]⟩
theorem rule_f9cae2df8ec3_33 (e : Evidence) :
    confirmed check_f9cae2df8ec3_33 e = true ↔ e.sameCase = true ∧ e.common check_f9cae2df8ec3_33.head = .yes ∧
      (∃ s ∈ check_f9cae2df8ec3_33.items, matched check_f9cae2df8ec3_33 e s = true) ∧
      (requiresAll check_f9cae2df8ec3_33.mode = true → ∀ s ∈ check_f9cae2df8ec3_33.items, accounted check_f9cae2df8ec3_33 e s = true) :=
  confirmed_iff check_f9cae2df8ec3_33 e
set_option maxRecDepth 4096 in
example : tests check_f9cae2df8ec3_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十四条（节选）　货运机动车违反规定载客，客运机动车违反规定载货的，按照下列规定罚款：（一）货运机动车违反规定载客1人的，处500元罚款，超过1人的，每增加1人加处100元罚款，最高处2000元罚款；（二）在公路以外道路上运营的客运机动车违反规定载货的，按不经拆解可单独搬运的为一件货物计，每件处50元罚款，最高处200元罚款；（三）公路客运机动车违反规定载货的，处1000元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cae2df8ec3_34 : Rule :=
  ⟨"货运机动车违反规定载客，客运机动车违反规定载货的，按照下列规定罚款：", .candidate, ["货运机动车违反规定载客1人的，处500元罚款，超过1人的，每增加1人加处100元罚款，最高处2000元罚款", "在公路以外道路上运营的客运机动车违反规定载货的，按不经拆解可单独搬运的为一件货物计，每件处50元罚款，最高处200元罚款", "公路客运机动车违反规定载货的，处1000元罚款"]⟩
theorem rule_f9cae2df8ec3_34 (e : Evidence) :
    confirmed check_f9cae2df8ec3_34 e = true ↔ e.sameCase = true ∧ e.common check_f9cae2df8ec3_34.head = .yes ∧
      (∃ s ∈ check_f9cae2df8ec3_34.items, matched check_f9cae2df8ec3_34 e s = true) ∧
      (requiresAll check_f9cae2df8ec3_34.mode = true → ∀ s ∈ check_f9cae2df8ec3_34.items, accounted check_f9cae2df8ec3_34 e s = true) :=
  confirmed_iff check_f9cae2df8ec3_34 e
set_option maxRecDepth 4096 in
example : tests check_f9cae2df8ec3_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
