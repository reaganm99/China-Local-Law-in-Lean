import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第六条（节选）　下列事项不应当作为代表议案提出：（一）中央与省国家机关专属职权范围内的事项；（二）行政机关、监察机关、审判机关和检察机关专属职权范围内的事项；（三）县级市（区）人民代表大会及其常务委员会、镇人民代表大会专属职权范围内的事项；（四）政党、社会团体、企业事业组织和个人的事务；（五）其他不属于市人民代表大会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_7041f0cb600a_6 : Rule :=
  ⟨"下列事项不应当作为代表议案提出：", .candidate, ["中央与省国家机关专属职权范围内的事项", "行政机关、监察机关、审判机关和检察机关专属职权范围内的事项", "县级市（区）人民代表大会及其常务委员会、镇人民代表大会专属职权范围内的事项", "政党、社会团体、企业事业组织和个人的事务", "其他不属于市人民代表大会职权范围内的事项"]⟩
theorem rule_7041f0cb600a_6 (e : Evidence) :
    confirmed check_7041f0cb600a_6 e = true ↔ e.sameCase = true ∧ e.common check_7041f0cb600a_6.head = .yes ∧
      (∃ s ∈ check_7041f0cb600a_6.items, matched check_7041f0cb600a_6 e s = true) ∧
      (requiresAll check_7041f0cb600a_6.mode = true → ∀ s ∈ check_7041f0cb600a_6.items, accounted check_7041f0cb600a_6 e s = true) :=
  confirmed_iff check_7041f0cb600a_6 e
set_option maxRecDepth 4096 in
example : tests check_7041f0cb600a_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第三条（节选）　常务委员会对下列法律、法规实施情况进行执法检查：（一）全国人民代表大会及其常务委员会制定的法律和有关法律问题的决议、决定；（二）国务院制定的行政法规和法规性文件；（三）省人民代表大会及其常务委员会制定的地方性法规和法规性决议、决定；（四）市人民代表大会及其常务委员会制定的地方性法规和法规性决议、决定。
连续编号分项核对·列举事项的分项归属
-/
def check_b3983d5759e7_3 : Rule :=
  ⟨"常务委员会对下列法律、法规实施情况进行执法检查：", .candidate, ["全国人民代表大会及其常务委员会制定的法律和有关法律问题的决议、决定", "国务院制定的行政法规和法规性文件", "省人民代表大会及其常务委员会制定的地方性法规和法规性决议、决定", "市人民代表大会及其常务委员会制定的地方性法规和法规性决议、决定"]⟩
theorem rule_b3983d5759e7_3 (e : Evidence) :
    confirmed check_b3983d5759e7_3 e = true ↔ e.sameCase = true ∧ e.common check_b3983d5759e7_3.head = .yes ∧
      (∃ s ∈ check_b3983d5759e7_3.items, matched check_b3983d5759e7_3 e s = true) ∧
      (requiresAll check_b3983d5759e7_3.mode = true → ∀ s ∈ check_b3983d5759e7_3.items, accounted check_b3983d5759e7_3 e s = true) :=
  confirmed_iff check_b3983d5759e7_3 e
set_option maxRecDepth 4096 in
example : tests check_b3983d5759e7_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第五条（节选）　执法检查的内容是：（一）贯彻实施法律、法规的工作情况；（二）执法行为的合法性与适当性；（三）本级人民政府及其工作部门制定的规章或者其他规范性文件的合法性；（四）对执法中违法、渎职行为的查处情况；（五）对执法过错或者错案责任的追究及赔偿情况；（六）需要检查的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_b3983d5759e7_5 : Rule :=
  ⟨"执法检查的内容是：", .candidate, ["贯彻实施法律、法规的工作情况", "执法行为的合法性与适当性", "本级人民政府及其工作部门制定的规章或者其他规范性文件的合法性", "对执法中违法、渎职行为的查处情况", "对执法过错或者错案责任的追究及赔偿情况", "需要检查的其他事项"]⟩
theorem rule_b3983d5759e7_5 (e : Evidence) :
    confirmed check_b3983d5759e7_5 e = true ↔ e.sameCase = true ∧ e.common check_b3983d5759e7_5.head = .yes ∧
      (∃ s ∈ check_b3983d5759e7_5.items, matched check_b3983d5759e7_5 e s = true) ∧
      (requiresAll check_b3983d5759e7_5.mode = true → ∀ s ∈ check_b3983d5759e7_5.items, accounted check_b3983d5759e7_5 e s = true) :=
  confirmed_iff check_b3983d5759e7_5 e
set_option maxRecDepth 4096 in
example : tests check_b3983d5759e7_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第八条（节选）　在物业管理活动中，业主享有下列权利：（一）按照物业服务合同的约定接受物业服务人提供的服务，依法使用物业共用部位、共用设施设备；（二）享有业主委员会成员的选举权和被选举权；（三）参加业主大会会议，行使投票权和表决权；（四）提议召开业主大会会议，对物业管理的有关事项提出建议；（五）提出制定和修改业主大会议事规则、管理规约的建议；（六）对物业共用部位和共用设施设备、住宅专项维修资金的使用情况享有知情权和监督权；（七）监督业主委员会的工作和物业服务人履行物业服务合同；（八）对侵害住宅区公共利益的行为予以劝阻；（九）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_fe2ad679a073_8 : Rule :=
  ⟨"在物业管理活动中，业主享有下列权利：", .candidate, ["按照物业服务合同的约定接受物业服务人提供的服务，依法使用物业共用部位、共用设施设备", "享有业主委员会成员的选举权和被选举权", "参加业主大会会议，行使投票权和表决权", "提议召开业主大会会议，对物业管理的有关事项提出建议", "提出制定和修改业主大会议事规则、管理规约的建议", "对物业共用部位和共用设施设备、住宅专项维修资金的使用情况享有知情权和监督权", "监督业主委员会的工作和物业服务人履行物业服务合同", "对侵害住宅区公共利益的行为予以劝阻", "法律、法规规定的其他权利"]⟩
theorem rule_fe2ad679a073_8 (e : Evidence) :
    confirmed check_fe2ad679a073_8 e = true ↔ e.sameCase = true ∧ e.common check_fe2ad679a073_8.head = .yes ∧
      (∃ s ∈ check_fe2ad679a073_8.items, matched check_fe2ad679a073_8 e s = true) ∧
      (requiresAll check_fe2ad679a073_8.mode = true → ∀ s ∈ check_fe2ad679a073_8.items, accounted check_fe2ad679a073_8 e s = true) :=
  confirmed_iff check_fe2ad679a073_8 e
set_option maxRecDepth 4096 in
example : tests check_fe2ad679a073_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第十四条（节选）　个人申请养犬登记应当符合下列条件：（一）具有本市户籍或者持有本市居住证明；（二）具有完全民事行为能力；（三）具有固定住所并独户居住；（四）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_62377885dc7e_14 : Rule :=
  ⟨"个人申请养犬登记应当符合下列条件：", .duty, ["具有本市户籍或者持有本市居住证明", "具有完全民事行为能力", "具有固定住所并独户居住", "法律、法规规定的其他条件"]⟩
theorem rule_62377885dc7e_14 (e : Evidence) :
    confirmed check_62377885dc7e_14 e = true ↔ e.sameCase = true ∧ e.common check_62377885dc7e_14.head = .yes ∧
      (∃ s ∈ check_62377885dc7e_14.items, matched check_62377885dc7e_14 e s = true) ∧
      (requiresAll check_62377885dc7e_14.mode = true → ∀ s ∈ check_62377885dc7e_14.items, accounted check_62377885dc7e_14 e s = true) :=
  confirmed_iff check_62377885dc7e_14 e
set_option maxRecDepth 4096 in
example : tests check_62377885dc7e_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第十五条（节选）　单位申请养犬登记应当符合下列条件：（一）因护卫工作需要；（二）有犬笼、犬舍或者围墙等圈养设施以及养犬标识；（三）有看管犬只的专门人员；（四）有健全的养犬安全管理制度；（五）护卫场所在住宅楼、商住楼、办公楼以外；（六）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_62377885dc7e_15 : Rule :=
  ⟨"单位申请养犬登记应当符合下列条件：", .duty, ["因护卫工作需要", "有犬笼、犬舍或者围墙等圈养设施以及养犬标识", "有看管犬只的专门人员", "有健全的养犬安全管理制度", "护卫场所在住宅楼、商住楼、办公楼以外", "法律、法规规定的其他条件"]⟩
theorem rule_62377885dc7e_15 (e : Evidence) :
    confirmed check_62377885dc7e_15 e = true ↔ e.sameCase = true ∧ e.common check_62377885dc7e_15.head = .yes ∧
      (∃ s ∈ check_62377885dc7e_15.items, matched check_62377885dc7e_15 e s = true) ∧
      (requiresAll check_62377885dc7e_15.mode = true → ∀ s ∈ check_62377885dc7e_15.items, accounted check_62377885dc7e_15 e s = true) :=
  confirmed_iff check_62377885dc7e_15 e
set_option maxRecDepth 4096 in
example : tests check_62377885dc7e_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十三条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）本市特别重大事项；（二）市人民代表大会及其常务委员会的立法制度；（三）法律和省地方性法规规定由市人民代表大会制定地方性法规的事项；（四）市人民代表大会认为应当由其制定地方性法规的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_7b2fa61a8f39_13 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .candidate, ["本市特别重大事项", "市人民代表大会及其常务委员会的立法制度", "法律和省地方性法规规定由市人民代表大会制定地方性法规的事项", "市人民代表大会认为应当由其制定地方性法规的事项"]⟩
theorem rule_7b2fa61a8f39_13 (e : Evidence) :
    confirmed check_7b2fa61a8f39_13 e = true ↔ e.sameCase = true ∧ e.common check_7b2fa61a8f39_13.head = .yes ∧
      (∃ s ∈ check_7b2fa61a8f39_13.items, matched check_7b2fa61a8f39_13 e s = true) ∧
      (requiresAll check_7b2fa61a8f39_13.mode = true → ∀ s ∈ check_7b2fa61a8f39_13.items, accounted check_7b2fa61a8f39_13 e s = true) :=
  confirmed_iff check_7b2fa61a8f39_13 e
set_option maxRecDepth 4096 in
example : tests check_7b2fa61a8f39_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第八条（节选）　古城墙的保护经费通过下列渠道筹集：（一）国家、省、市专项补助经费；（二）苏州国家历史文化名城保护专项资金；（三）古城墙保护利用收入；（四）社会捐赠；（五）其他合法来源。
连续编号分项核对·列举事项的分项归属
-/
def check_1c723a84d3c9_8 : Rule :=
  ⟨"古城墙的保护经费通过下列渠道筹集：", .candidate, ["国家、省、市专项补助经费", "苏州国家历史文化名城保护专项资金", "古城墙保护利用收入", "社会捐赠", "其他合法来源"]⟩
theorem rule_1c723a84d3c9_8 (e : Evidence) :
    confirmed check_1c723a84d3c9_8 e = true ↔ e.sameCase = true ∧ e.common check_1c723a84d3c9_8.head = .yes ∧
      (∃ s ∈ check_1c723a84d3c9_8.items, matched check_1c723a84d3c9_8 e s = true) ∧
      (requiresAll check_1c723a84d3c9_8.mode = true → ∀ s ∈ check_1c723a84d3c9_8.items, accounted check_1c723a84d3c9_8 e s = true) :=
  confirmed_iff check_1c723a84d3c9_8 e
set_option maxRecDepth 4096 in
example : tests check_1c723a84d3c9_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第八条（节选）　古村落所在地村民委员会负责以下保护工作：（一）按照法律、法规和古村落保护规划的要求，做好古村落宣传和保护工作；（二）组织制定村规民约，指导、督促居民按照古村落保护要求，保护文物古迹，合理使用古建筑；（三）对有损毁危险的古建筑进行登记，并及时向镇人民政府报告；（四）收集、保护已经坍塌、散落的古建筑的构件，并及时向镇人民政府和文化部门报告；（五）对违反古村落保护规定和要求的行为，进行劝阻制止，并及时向镇人民政府报告。
连续编号分项核对·列举事项的分项归属
-/
def check_4b4dd3722bfd_8 : Rule :=
  ⟨"古村落所在地村民委员会负责以下保护工作：", .candidate, ["按照法律、法规和古村落保护规划的要求，做好古村落宣传和保护工作", "组织制定村规民约，指导、督促居民按照古村落保护要求，保护文物古迹，合理使用古建筑", "对有损毁危险的古建筑进行登记，并及时向镇人民政府报告", "收集、保护已经坍塌、散落的古建筑的构件，并及时向镇人民政府和文化部门报告", "对违反古村落保护规定和要求的行为，进行劝阻制止，并及时向镇人民政府报告"]⟩
theorem rule_4b4dd3722bfd_8 (e : Evidence) :
    confirmed check_4b4dd3722bfd_8 e = true ↔ e.sameCase = true ∧ e.common check_4b4dd3722bfd_8.head = .yes ∧
      (∃ s ∈ check_4b4dd3722bfd_8.items, matched check_4b4dd3722bfd_8 e s = true) ∧
      (requiresAll check_4b4dd3722bfd_8.mode = true → ∀ s ∈ check_4b4dd3722bfd_8.items, accounted check_4b4dd3722bfd_8 e s = true) :=
  confirmed_iff check_4b4dd3722bfd_8 e
set_option maxRecDepth 4096 in
example : tests check_4b4dd3722bfd_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第十七条（节选）　城市绿化的建设责任人按照下列规定确定：（一）公园绿地、防护绿地、广场用地和区域绿地，由城市绿化行政主管部门或者政府明确的相关单位负责；（二）道路、铁路、桥梁、河道等附属绿地，由建设单位负责；（三）单位附属绿地，由所在单位负责；（四）新建、改建、扩建的居住区附属绿地，由建设单位负责；（五）现有居住区附属绿地，由居住区管理机构负责。
连续编号分项核对·列举事项的分项归属
-/
def check_9df9532956e3_17 : Rule :=
  ⟨"城市绿化的建设责任人按照下列规定确定：", .candidate, ["公园绿地、防护绿地、广场用地和区域绿地，由城市绿化行政主管部门或者政府明确的相关单位负责", "道路、铁路、桥梁、河道等附属绿地，由建设单位负责", "单位附属绿地，由所在单位负责", "新建、改建、扩建的居住区附属绿地，由建设单位负责", "现有居住区附属绿地，由居住区管理机构负责"]⟩
theorem rule_9df9532956e3_17 (e : Evidence) :
    confirmed check_9df9532956e3_17 e = true ↔ e.sameCase = true ∧ e.common check_9df9532956e3_17.head = .yes ∧
      (∃ s ∈ check_9df9532956e3_17.items, matched check_9df9532956e3_17 e s = true) ∧
      (requiresAll check_9df9532956e3_17.mode = true → ∀ s ∈ check_9df9532956e3_17.items, accounted check_9df9532956e3_17 e s = true) :=
  confirmed_iff check_9df9532956e3_17 e
set_option maxRecDepth 4096 in
example : tests check_9df9532956e3_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第二十五条（节选）　县级市（区）住房城乡建设部门行使下列房屋使用安全监督职权，有关单位和个人应当配合：（一）检查、查处危害房屋使用安全行为时，可以勘查现场，调阅有关资料，向有关单位和人员了解情况；（二）接到危害房屋使用安全行为的投诉、举报时，应当及时到现场进行调查，制止正在实施的违法行为；（三）发现房屋存在危险情形且影响公共安全的，立即采取措施排除险情。
连续编号分项核对·列举事项的分项归属
-/
def check_5d58f81c4c83_25 : Rule :=
  ⟨"县级市（区）住房城乡建设部门行使下列房屋使用安全监督职权，有关单位和个人应当配合：", .candidate, ["检查、查处危害房屋使用安全行为时，可以勘查现场，调阅有关资料，向有关单位和人员了解情况", "接到危害房屋使用安全行为的投诉、举报时，应当及时到现场进行调查，制止正在实施的违法行为", "发现房屋存在危险情形且影响公共安全的，立即采取措施排除险情"]⟩
theorem rule_5d58f81c4c83_25 (e : Evidence) :
    confirmed check_5d58f81c4c83_25 e = true ↔ e.sameCase = true ∧ e.common check_5d58f81c4c83_25.head = .yes ∧
      (∃ s ∈ check_5d58f81c4c83_25.items, matched check_5d58f81c4c83_25 e s = true) ∧
      (requiresAll check_5d58f81c4c83_25.mode = true → ∀ s ∈ check_5d58f81c4c83_25.items, accounted check_5d58f81c4c83_25 e s = true) :=
  confirmed_iff check_5d58f81c4c83_25 e
set_option maxRecDepth 4096 in
example : tests check_5d58f81c4c83_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第二十六条（节选）　在旅游方面，重点治理下列不文明行为：（一）诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目；（二）以刻划、涂污、攀爬或者其他方式损坏文物古迹、自然景观、旅游设施；（三）伤害动物或者违反规定向动物投喂食物。
连续编号分项核对·列举事项的分项归属
-/
def check_92cac1c3cecb_26 : Rule :=
  ⟨"在旅游方面，重点治理下列不文明行为：", .candidate, ["诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目", "以刻划、涂污、攀爬或者其他方式损坏文物古迹、自然景观、旅游设施", "伤害动物或者违反规定向动物投喂食物"]⟩
theorem rule_92cac1c3cecb_26 (e : Evidence) :
    confirmed check_92cac1c3cecb_26 e = true ↔ e.sameCase = true ∧ e.common check_92cac1c3cecb_26.head = .yes ∧
      (∃ s ∈ check_92cac1c3cecb_26.items, matched check_92cac1c3cecb_26 e s = true) ∧
      (requiresAll check_92cac1c3cecb_26.mode = true → ∀ s ∈ check_92cac1c3cecb_26.items, accounted check_92cac1c3cecb_26 e s = true) :=
  confirmed_iff check_92cac1c3cecb_26 e
set_option maxRecDepth 4096 in
example : tests check_92cac1c3cecb_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第十八条（节选）　下列涉及本市的重大事项，有关承办、处置单位应当及时完整地收集、整理、保管相关材料：（一）党和国家领导人的检查、视察、考察、指导工作，外国元首、政府首脑的参观、访问；（二）承办的国际性、全国性会议和举办的重要经济、文化等活动；（三）重大自然灾害、突发公共卫生事件和重特大事故；（四）其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_3bcc3d766935_18 : Rule :=
  ⟨"下列涉及本市的重大事项，有关承办、处置单位应当及时完整地收集、整理、保管相关材料：", .candidate, ["党和国家领导人的检查、视察、考察、指导工作，外国元首、政府首脑的参观、访问", "承办的国际性、全国性会议和举办的重要经济、文化等活动", "重大自然灾害、突发公共卫生事件和重特大事故", "其他重大事项"]⟩
theorem rule_3bcc3d766935_18 (e : Evidence) :
    confirmed check_3bcc3d766935_18 e = true ↔ e.sameCase = true ∧ e.common check_3bcc3d766935_18.head = .yes ∧
      (∃ s ∈ check_3bcc3d766935_18.items, matched check_3bcc3d766935_18 e s = true) ∧
      (requiresAll check_3bcc3d766935_18.mode = true → ∀ s ∈ check_3bcc3d766935_18.items, accounted check_3bcc3d766935_18 e s = true) :=
  confirmed_iff check_3bcc3d766935_18 e
set_option maxRecDepth 4096 in
example : tests check_3bcc3d766935_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第二十七条（节选）　禁止下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；（二）擅自填埋自然湿地，擅自采砂、采矿、取土；（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，在禁渔期、禁渔区捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；（五）擅自引进外来物种，放生外来物种；（六）其他破坏湿地及其生态功能的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_e1a12cb1528a_27 : Rule :=
  ⟨"禁止下列破坏湿地及其生态功能的行为：", .prohibited, ["开（围）垦、排干自然湿地，永久性截断自然湿地水源", "擅自填埋自然湿地，擅自采砂、采矿、取土", "排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物", "过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，在禁渔期、禁渔区捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为", "擅自引进外来物种，放生外来物种", "其他破坏湿地及其生态功能的行为"]⟩
theorem rule_e1a12cb1528a_27 (e : Evidence) :
    confirmed check_e1a12cb1528a_27 e = true ↔ e.sameCase = true ∧ e.common check_e1a12cb1528a_27.head = .yes ∧
      (∃ s ∈ check_e1a12cb1528a_27.items, matched check_e1a12cb1528a_27 e s = true) ∧
      (requiresAll check_e1a12cb1528a_27.mode = true → ∀ s ∈ check_e1a12cb1528a_27.items, accounted check_e1a12cb1528a_27 e s = true) :=
  confirmed_iff check_e1a12cb1528a_27 e
set_option maxRecDepth 4096 in
example : tests check_e1a12cb1528a_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第二十三条（节选）　在轨道交通特别保护区内，除下列工程建设项目外，不得进行其他建设或者作业活动：（一）必需的市政、交通、园林、环卫和人防工程及其应急抢修；（二）在特别保护区设立前已经取得规划许可的建设项目；（三）对建（构）筑物进行改建、扩建并依法取得规划、建设许可的建设项目；（四）与轨道交通整体设计、融合建设的建设项目。
连续编号分项核对·列举禁令的行为命中
-/
def check_b805f67a0e0e_23 : Rule :=
  ⟨"在轨道交通特别保护区内，除下列工程建设项目外，不得进行其他建设或者作业活动：", .prohibited, ["必需的市政、交通、园林、环卫和人防工程及其应急抢修", "在特别保护区设立前已经取得规划许可的建设项目", "对建（构）筑物进行改建、扩建并依法取得规划、建设许可的建设项目", "与轨道交通整体设计、融合建设的建设项目"]⟩
theorem rule_b805f67a0e0e_23 (e : Evidence) :
    confirmed check_b805f67a0e0e_23 e = true ↔ e.sameCase = true ∧ e.common check_b805f67a0e0e_23.head = .yes ∧
      (∃ s ∈ check_b805f67a0e0e_23.items, matched check_b805f67a0e0e_23 e s = true) ∧
      (requiresAll check_b805f67a0e0e_23.mode = true → ∀ s ∈ check_b805f67a0e0e_23.items, accounted check_b805f67a0e0e_23 e s = true) :=
  confirmed_iff check_b805f67a0e0e_23 e
set_option maxRecDepth 4096 in
example : tests check_b805f67a0e0e_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第四十七条（节选）　下列依法需要公告的事项，公安机关交通管理部门应当按照规定在报纸、公安机关交通管理网站等媒体上予以公告，同时可以在互联网公众信息平台发布：（一）车辆被扣留，逾期不接受处理的；（二）机动车所有人应当办理车辆注销登记的；（三）机动车逾期未办理注销登记，其登记证书、号牌、行驶证作废的；（四）机动车驾驶证停止使用的；（五）机动车驾驶证作废的；（六）其他需要公告的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8c99fac24514_47 : Rule :=
  ⟨"下列依法需要公告的事项，公安机关交通管理部门应当按照规定在报纸、公安机关交通管理网站等媒体上予以公告，同时可以在互联网公众信息平台发布：", .candidate, ["车辆被扣留，逾期不接受处理的", "机动车所有人应当办理车辆注销登记的", "机动车逾期未办理注销登记，其登记证书、号牌、行驶证作废的", "机动车驾驶证停止使用的", "机动车驾驶证作废的", "其他需要公告的事项"]⟩
theorem rule_8c99fac24514_47 (e : Evidence) :
    confirmed check_8c99fac24514_47 e = true ↔ e.sameCase = true ∧ e.common check_8c99fac24514_47.head = .yes ∧
      (∃ s ∈ check_8c99fac24514_47.items, matched check_8c99fac24514_47 e s = true) ∧
      (requiresAll check_8c99fac24514_47.mode = true → ∀ s ∈ check_8c99fac24514_47.items, accounted check_8c99fac24514_47 e s = true) :=
  confirmed_iff check_8c99fac24514_47 e
set_option maxRecDepth 4096 in
example : tests check_8c99fac24514_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第五十一条（节选）　违反本条例规定，上道路行驶的机动车有下列情形之一的，由公安机关交通管理部门责令改正，处以二百元罚款：（一）使用可变式、可更换号牌装置的；（二）使用变形、残缺、褪色及字迹模糊号牌，影响辨认，未及时申请换领的；（三）在车辆号牌上安装、喷涂、粘贴反光材料的；（四）摩托车安装棚架装置的。
连续编号分项核对·择一事由的触发
-/
def check_8c99fac24514_51 : Rule :=
  ⟨"违反本条例规定，上道路行驶的机动车有下列情形之一的，由公安机关交通管理部门责令改正，处以二百元罚款：", .reason, ["使用可变式、可更换号牌装置的", "使用变形、残缺、褪色及字迹模糊号牌，影响辨认，未及时申请换领的", "在车辆号牌上安装、喷涂、粘贴反光材料的", "摩托车安装棚架装置的"]⟩
theorem rule_8c99fac24514_51 (e : Evidence) :
    confirmed check_8c99fac24514_51 e = true ↔ e.sameCase = true ∧ e.common check_8c99fac24514_51.head = .yes ∧
      (∃ s ∈ check_8c99fac24514_51.items, matched check_8c99fac24514_51 e s = true) ∧
      (requiresAll check_8c99fac24514_51.mode = true → ∀ s ∈ check_8c99fac24514_51.items, accounted check_8c99fac24514_51 e s = true) :=
  confirmed_iff check_8c99fac24514_51 e
set_option maxRecDepth 4096 in
example : tests check_8c99fac24514_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
