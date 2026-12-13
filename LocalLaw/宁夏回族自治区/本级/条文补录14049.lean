import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十五条（节选）　代表在自治区人民代表大会会议期间提出的建议、批评和意见，闭会后由自治区人大常委会代表工作机构进行整理和研究，提出综合分析报告，拟定交办意见，经自治区人大常委会主任会议研究同意后，交有关机关、组织研究办理。
指定事件之后的办理记录
-/
def check_8ced354526ef_15 : Rule :=
  ⟨"代表在自治区人民代表大会会议期间提出的建议、批评和意见，闭会后由自治区人大常委会代表工作机构进行整理和研究，提出综合分析报告，拟定交办意见，经自治区人大常委会主任会议研究同意", "交有关机关、组织研究办理", .after⟩
theorem rule_8ced354526ef_15 (e : Evidence) :
    recordedInPhase check_8ced354526ef_15 e = true ↔ e.sameCase = true ∧
    e.context check_8ced354526ef_15.anchor = .yes ∧ e.occurrence check_8ced354526ef_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8ced354526ef_15.mode e = true :=
  timing_iff check_8ced354526ef_15 e
example : tests check_8ced354526ef_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十九条（节选）　自治区人大常委会代表工作机构应当围绕自治区中心工作，结合自治区人大常委会工作安排，以及代表反映比较集中、涉及人民群众切身利益的重大问题，在征求各方面意见的基础上，提出拟重点督办的代表建议、批评和意见，经常委会主任会议研究同意后，交有关机关、组织重点研究办理。
指定事件之后的办理记录
-/
def check_8ced354526ef_29 : Rule :=
  ⟨"自治区人大常委会代表工作机构应当围绕自治区中心工作，结合自治区人大常委会工作安排，以及代表反映比较集中、涉及人民群众切身利益的重大问题，在征求各方面意见的基础上，提出拟重点督办的代表建议、批评和意见，经常委会主任会议研究同意", "交有关机关、组织重点研究办理", .after⟩
theorem rule_8ced354526ef_29 (e : Evidence) :
    recordedInPhase check_8ced354526ef_29 e = true ↔ e.sameCase = true ∧
    e.context check_8ced354526ef_29.anchor = .yes ∧ e.occurrence check_8ced354526ef_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8ced354526ef_29.mode e = true :=
  timing_iff check_8ced354526ef_29 e
example : tests check_8ced354526ef_29 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第十五条（节选）　常务委员会会议举行前，常务委员会组成人员应当就会议议题做好审议准备。
指定事件之前的办理记录
-/
def check_f1655069e720_15 : Rule :=
  ⟨"常务委员会会议举行", "常务委员会组成人员应当就会议议题做好审议准备", .before⟩
theorem rule_f1655069e720_15 (e : Evidence) :
    recordedInPhase check_f1655069e720_15 e = true ↔ e.sameCase = true ∧
    e.context check_f1655069e720_15.anchor = .yes ∧ e.occurrence check_f1655069e720_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f1655069e720_15.mode e = true :=
  timing_iff check_f1655069e720_15 e
example : tests check_f1655069e720_15 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十条（节选）　常务委员会全体会议听取工作报告后，可以由分组会议或者联组会议进行审议。
指定事件之后的办理记录
-/
def check_aff1184042ef_30 : Rule :=
  ⟨"常务委员会全体会议听取工作报告", "可以由分组会议或者联组会议进行审议", .after⟩
theorem rule_aff1184042ef_30 (e : Evidence) :
    recordedInPhase check_aff1184042ef_30 e = true ↔ e.sameCase = true ∧
    e.context check_aff1184042ef_30.anchor = .yes ∧ e.occurrence check_aff1184042ef_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_aff1184042ef_30.mode e = true :=
  timing_iff check_aff1184042ef_30 e
example : tests check_aff1184042ef_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十三条（节选）　交通运输综合执法机构扣留车辆必须开具扣留凭证，当事人接受处理后，车辆必须放行。
指定事件之后的办理记录
-/
def check_1db3dfbe6d54_43 : Rule :=
  ⟨"交通运输综合执法机构扣留车辆必须开具扣留凭证，当事人接受处理", "车辆必须放行", .after⟩
theorem rule_1db3dfbe6d54_43 (e : Evidence) :
    recordedInPhase check_1db3dfbe6d54_43 e = true ↔ e.sameCase = true ∧
    e.context check_1db3dfbe6d54_43.anchor = .yes ∧ e.occurrence check_1db3dfbe6d54_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1db3dfbe6d54_43.mode e = true :=
  timing_iff check_1db3dfbe6d54_43 e
example : tests check_1db3dfbe6d54_43 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第九条（节选）　县道规划由县级人民政府交通运输主管部门会同有关部门编制，经本级人民政府审定后，报上一级人民政府批准，并报自治区人民政府交通运输主管部门备案。
指定事件之后的办理记录
-/
def check_3fc55f51e8dd_9 : Rule :=
  ⟨"县道规划由县级人民政府交通运输主管部门会同有关部门编制，经本级人民政府审定", "报上一级人民政府批准，并报自治区人民政府交通运输主管部门备案", .after⟩
theorem rule_3fc55f51e8dd_9 (e : Evidence) :
    recordedInPhase check_3fc55f51e8dd_9 e = true ↔ e.sameCase = true ∧
    e.context check_3fc55f51e8dd_9.anchor = .yes ∧ e.occurrence check_3fc55f51e8dd_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3fc55f51e8dd_9.mode e = true :=
  timing_iff check_3fc55f51e8dd_9 e
example : tests check_3fc55f51e8dd_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第九条（节选）　承包合同签订前，集体经济组织或者村民委员会应将承包项目的承包方式、指标、期限等主要内容提交本组织成员大会或者村民大会、村民代表大会讨论通过。
指定事件之前的办理记录
-/
def check_5a3e4f3f5065_9 : Rule :=
  ⟨"承包合同签订", "集体经济组织或者村民委员会应将承包项目的承包方式、指标、期限等主要内容提交本组织成员大会或者村民大会、村民代表大会讨论通过", .before⟩
theorem rule_5a3e4f3f5065_9 (e : Evidence) :
    recordedInPhase check_5a3e4f3f5065_9 e = true ↔ e.sameCase = true ∧
    e.context check_5a3e4f3f5065_9.anchor = .yes ∧ e.occurrence check_5a3e4f3f5065_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5a3e4f3f5065_9.mode e = true :=
  timing_iff check_5a3e4f3f5065_9 e
example : tests check_5a3e4f3f5065_9 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第十条（节选）　承包合同签订后，应当到承包合同管理机关办理鉴证。
指定事件之后的办理记录
-/
def check_5a3e4f3f5065_10 : Rule :=
  ⟨"承包合同签订", "应当到承包合同管理机关办理鉴证", .after⟩
theorem rule_5a3e4f3f5065_10 (e : Evidence) :
    recordedInPhase check_5a3e4f3f5065_10 e = true ↔ e.sameCase = true ∧
    e.context check_5a3e4f3f5065_10.anchor = .yes ∧ e.occurrence check_5a3e4f3f5065_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5a3e4f3f5065_10.mode e = true :=
  timing_iff check_5a3e4f3f5065_10 e
example : tests check_5a3e4f3f5065_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十四条（节选）　有关专门委员会、工作委员会审查结束后，将审查情况书面反馈备案审查工作机构。
指定事件之后的办理记录
-/
def check_3643bcdc3a72_34 : Rule :=
  ⟨"有关专门委员会、工作委员会审查结束", "将审查情况书面反馈备案审查工作机构", .after⟩
theorem rule_3643bcdc3a72_34 (e : Evidence) :
    recordedInPhase check_3643bcdc3a72_34 e = true ↔ e.sameCase = true ∧
    e.context check_3643bcdc3a72_34.anchor = .yes ∧ e.occurrence check_3643bcdc3a72_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3643bcdc3a72_34.mode e = true :=
  timing_iff check_3643bcdc3a72_34 e
example : tests check_3643bcdc3a72_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十二条（节选）　规范性文件审查工作结束后，备案审查工作机构、有关专门委员会、工作委员会应当将备案审查材料移交人大常委会办公厅（室）归档保存。
指定事件之后的办理记录
-/
def check_3643bcdc3a72_42 : Rule :=
  ⟨"规范性文件审查工作结束", "备案审查工作机构、有关专门委员会、工作委员会应当将备案审查材料移交人大常委会办公厅（室）归档保存", .after⟩
theorem rule_3643bcdc3a72_42 (e : Evidence) :
    recordedInPhase check_3643bcdc3a72_42 e = true ↔ e.sameCase = true ∧
    e.context check_3643bcdc3a72_42.anchor = .yes ∧ e.occurrence check_3643bcdc3a72_42.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3643bcdc3a72_42.mode e = true :=
  timing_iff check_3643bcdc3a72_42 e
example : tests check_3643bcdc3a72_42 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十四条（节选）　备案审查工作情况报告根据常委会会议审议意见修改后，在本级人大常委会公报和官方网站公开。
指定事件之后的办理记录
-/
def check_3643bcdc3a72_44 : Rule :=
  ⟨"备案审查工作情况报告根据常委会会议审议意见修改", "在本级人大常委会公报和官方网站公开", .after⟩
theorem rule_3643bcdc3a72_44 (e : Evidence) :
    recordedInPhase check_3643bcdc3a72_44 e = true ↔ e.sameCase = true ∧
    e.context check_3643bcdc3a72_44.anchor = .yes ∧ e.occurrence check_3643bcdc3a72_44.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3643bcdc3a72_44.mode e = true :=
  timing_iff check_3643bcdc3a72_44 e
example : tests check_3643bcdc3a72_44 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十五条（节选）　尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后，矿山企业应当按照国家有关生态环境保护等规定进行封场，防止造成环境污染和生态破坏。
指定事件之后的办理记录
-/
def check_81eb94a0b204_25 : Rule :=
  ⟨"尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用", "矿山企业应当按照国家有关生态环境保护等规定进行封场，防止造成环境污染和生态破坏", .after⟩
theorem rule_81eb94a0b204_25 (e : Evidence) :
    recordedInPhase check_81eb94a0b204_25 e = true ↔ e.sameCase = true ∧
    e.context check_81eb94a0b204_25.anchor = .yes ∧ e.occurrence check_81eb94a0b204_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_81eb94a0b204_25.mode e = true :=
  timing_iff check_81eb94a0b204_25 e
example : tests check_81eb94a0b204_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十二条（节选）　取得建设工程规划许可证、乡村建设规划许可证的建设工程开工前，建设单位或者个人应当向设区的市、县（市、区）人民政府自然资源主管部门申请规划验线。
指定事件之前的办理记录
-/
def check_2621b1950e60_52 : Rule :=
  ⟨"取得建设工程规划许可证、乡村建设规划许可证的建设工程开工", "建设单位或者个人应当向设区的市、县（市、区）人民政府自然资源主管部门申请规划验线", .before⟩
theorem rule_2621b1950e60_52 (e : Evidence) :
    recordedInPhase check_2621b1950e60_52 e = true ↔ e.sameCase = true ∧
    e.context check_2621b1950e60_52.anchor = .yes ∧ e.occurrence check_2621b1950e60_52.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2621b1950e60_52.mode e = true :=
  timing_iff check_2621b1950e60_52 e
example : tests check_2621b1950e60_52 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十八条（节选）　土地征收预公告发布后，实施征收的人民政府应当组织开展拟征收土地现状调查和社会稳定风险评估工作。
指定事件之后的办理记录
-/
def check_ff1f1d0a0ad6_38 : Rule :=
  ⟨"土地征收预公告发布", "实施征收的人民政府应当组织开展拟征收土地现状调查和社会稳定风险评估工作", .after⟩
theorem rule_ff1f1d0a0ad6_38 (e : Evidence) :
    recordedInPhase check_ff1f1d0a0ad6_38 e = true ↔ e.sameCase = true ∧
    e.context check_ff1f1d0a0ad6_38.anchor = .yes ∧ e.occurrence check_ff1f1d0a0ad6_38.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ff1f1d0a0ad6_38.mode e = true :=
  timing_iff check_ff1f1d0a0ad6_38 e
example : tests check_ff1f1d0a0ad6_38 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十三条（节选）　成片开发方案经批准后，方可依法批准土地征收。
指定事件之后的办理记录
-/
def check_ff1f1d0a0ad6_43 : Rule :=
  ⟨"成片开发方案经批准", "方可依法批准土地征收", .after⟩
theorem rule_ff1f1d0a0ad6_43 (e : Evidence) :
    recordedInPhase check_ff1f1d0a0ad6_43 e = true ↔ e.sameCase = true ∧
    e.context check_ff1f1d0a0ad6_43.anchor = .yes ∧ e.occurrence check_ff1f1d0a0ad6_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ff1f1d0a0ad6_43.mode e = true :=
  timing_iff check_ff1f1d0a0ad6_43 e
example : tests check_ff1f1d0a0ad6_43 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十条（节选）　风险管控、修复活动实施期间，应当设立公告牌，公开主要污染物、土壤污染程度、施工时间、修复目标等相关情况和土壤污染防治措施。
活动期间的办理记录
-/
def check_92d345c53998_40 : Rule :=
  ⟨"风险管控、修复活动实施", "应当设立公告牌，公开主要污染物、土壤污染程度、施工时间、修复目标等相关情况和土壤污染防治措施", .within⟩
theorem rule_92d345c53998_40 (e : Evidence) :
    recordedInPhase check_92d345c53998_40 e = true ↔ e.sameCase = true ∧
    e.context check_92d345c53998_40.anchor = .yes ∧ e.occurrence check_92d345c53998_40.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_92d345c53998_40.mode e = true :=
  timing_iff check_92d345c53998_40 e
example : tests check_92d345c53998_40 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十八条（节选）　房地产开发企业应当在商品房交付使用前，委托具有房地产测绘资格的单位对商品房面积实施测绘，并将测绘结果及有关房屋权属登记的资料报送商品房所在地房地产开发主管部门备案，并向购买人出示测绘结果。
指定事件之前的办理记录
-/
def check_e556c6cd0450_38 : Rule :=
  ⟨"房地产开发企业应当在商品房交付使用", "委托具有房地产测绘资格的单位对商品房面积实施测绘，并将测绘结果及有关房屋权属登记的资料报送商品房所在地房地产开发主管部门备案，并向购买人出示测绘结果", .before⟩
theorem rule_e556c6cd0450_38 (e : Evidence) :
    recordedInPhase check_e556c6cd0450_38 e = true ↔ e.sameCase = true ∧
    e.context check_e556c6cd0450_38.anchor = .yes ∧ e.occurrence check_e556c6cd0450_38.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e556c6cd0450_38.mode e = true :=
  timing_iff check_e556c6cd0450_38 e
example : tests check_e556c6cd0450_38 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十四条（节选）　地下管线工程开工前，地下管线工程建设单位应当依法申请施工许可。
指定事件之前的办理记录
-/
def check_fbf0b50c0bdb_14 : Rule :=
  ⟨"地下管线工程开工", "地下管线工程建设单位应当依法申请施工许可", .before⟩
theorem rule_fbf0b50c0bdb_14 (e : Evidence) :
    recordedInPhase check_fbf0b50c0bdb_14 e = true ↔ e.sameCase = true ∧
    e.context check_fbf0b50c0bdb_14.anchor = .yes ∧ e.occurrence check_fbf0b50c0bdb_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fbf0b50c0bdb_14.mode e = true :=
  timing_iff check_fbf0b50c0bdb_14 e
example : tests check_fbf0b50c0bdb_14 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第十条（节选）　宗教团体成立、变更和注销，应当按照国家社会团体和宗教事务管理的规定，经本级人民政府宗教事务部门审查同意后，由社会团体登记管理机关办理登记。
指定事件之后的办理记录
-/
def check_cb084507879e_10 : Rule :=
  ⟨"宗教团体成立、变更和注销，应当按照国家社会团体和宗教事务管理的规定，经本级人民政府宗教事务部门审查同意", "由社会团体登记管理机关办理登记", .after⟩
theorem rule_cb084507879e_10 (e : Evidence) :
    recordedInPhase check_cb084507879e_10 e = true ↔ e.sameCase = true ∧
    e.context check_cb084507879e_10.anchor = .yes ∧ e.occurrence check_cb084507879e_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_cb084507879e_10.mode e = true :=
  timing_iff check_cb084507879e_10 e
example : tests check_cb084507879e_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第十六条（节选）　设区的市人民政府宗教事务部门和自治区人民政府宗教事务部门作出决定前，应当进行实地核查、评估。
指定事件之前的办理记录
-/
def check_cb084507879e_16 : Rule :=
  ⟨"设区的市人民政府宗教事务部门和自治区人民政府宗教事务部门作出决定", "应当进行实地核查、评估", .before⟩
theorem rule_cb084507879e_16 (e : Evidence) :
    recordedInPhase check_cb084507879e_16 e = true ↔ e.sameCase = true ∧
    e.context check_cb084507879e_16.anchor = .yes ∧ e.occurrence check_cb084507879e_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_cb084507879e_16.mode e = true :=
  timing_iff check_cb084507879e_16 e
example : tests check_cb084507879e_16 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十八条（节选）　选民登记和复核结束后，由该级选举委员会审查，于选举日的二十日前公布选民名单，并发选民证。
指定事件之后的办理记录
-/
def check_da67b11b6fa3_28 : Rule :=
  ⟨"选民登记和复核结束", "由该级选举委员会审查，于选举日的二十日前公布选民名单，并发选民证", .after⟩
theorem rule_da67b11b6fa3_28 (e : Evidence) :
    recordedInPhase check_da67b11b6fa3_28 e = true ↔ e.sameCase = true ∧
    e.context check_da67b11b6fa3_28.anchor = .yes ∧ e.occurrence check_da67b11b6fa3_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_da67b11b6fa3_28.mode e = true :=
  timing_iff check_da67b11b6fa3_28 e
example : tests check_da67b11b6fa3_28 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十五条（节选）　投票结束后，由监票、计票人员共同开箱，清点、计算选票，并作出记录，由监票、计票人员签字，上报选举委员会或者人民代表大会主席团。
指定事件之后的办理记录
-/
def check_da67b11b6fa3_45 : Rule :=
  ⟨"投票结束", "由监票、计票人员共同开箱，清点、计算选票，并作出记录，由监票、计票人员签字，上报选举委员会或者人民代表大会主席团", .after⟩
theorem rule_da67b11b6fa3_45 (e : Evidence) :
    recordedInPhase check_da67b11b6fa3_45 e = true ↔ e.sameCase = true ∧
    e.context check_da67b11b6fa3_45.anchor = .yes ∧ e.occurrence check_da67b11b6fa3_45.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_da67b11b6fa3_45.mode e = true :=
  timing_iff check_da67b11b6fa3_45 e
example : tests check_da67b11b6fa3_45 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十八条（节选）　选举结束后，由选举委员会或者人民代表大会主席团根据法律规定确定选举是否有效，并及时宣布选举结果和当选代表名单。
指定事件之后的办理记录
-/
def check_da67b11b6fa3_48 : Rule :=
  ⟨"选举结束", "由选举委员会或者人民代表大会主席团根据法律规定确定选举是否有效，并及时宣布选举结果和当选代表名单", .after⟩
theorem rule_da67b11b6fa3_48 (e : Evidence) :
    recordedInPhase check_da67b11b6fa3_48 e = true ↔ e.sameCase = true ∧
    e.context check_da67b11b6fa3_48.anchor = .yes ∧ e.occurrence check_da67b11b6fa3_48.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_da67b11b6fa3_48.mode e = true :=
  timing_iff check_da67b11b6fa3_48 e
example : tests check_da67b11b6fa3_48 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十二条（节选）　罢免案经会议审议后，由主席团提请全体会议表决。
指定事件之后的办理记录
-/
def check_da67b11b6fa3_52 : Rule :=
  ⟨"罢免案经会议审议", "由主席团提请全体会议表决", .after⟩
theorem rule_da67b11b6fa3_52 (e : Evidence) :
    recordedInPhase check_da67b11b6fa3_52 e = true ↔ e.sameCase = true ∧
    e.context check_da67b11b6fa3_52.anchor = .yes ∧ e.occurrence check_da67b11b6fa3_52.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_da67b11b6fa3_52.mode e = true :=
  timing_iff check_da67b11b6fa3_52 e
example : tests check_da67b11b6fa3_52 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十三条（节选）　年度监督议题的建议提出前，应当广泛听取人民代表大会代表和社会各界意见，加强与本级人民政府、监察委员会、人民法院和人民检察院沟通。
指定事件之前的办理记录
-/
def check_b4591d5a5cb1_13 : Rule :=
  ⟨"年度监督议题的建议提出", "应当广泛听取人民代表大会代表和社会各界意见，加强与本级人民政府、监察委员会、人民法院和人民检察院沟通", .before⟩
theorem rule_b4591d5a5cb1_13 (e : Evidence) :
    recordedInPhase check_b4591d5a5cb1_13 e = true ↔ e.sameCase = true ∧
    e.context check_b4591d5a5cb1_13.anchor = .yes ∧ e.occurrence check_b4591d5a5cb1_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b4591d5a5cb1_13.mode e = true :=
  timing_iff check_b4591d5a5cb1_13 e
example : tests check_b4591d5a5cb1_13 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十七条（节选）　常务委员会听取和审议专项工作报告前，人民代表大会专门委员会、常务委员会工作机构或者办事机构应当将各方面对该项工作的意见汇总，交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应。
指定事件之前的办理记录
-/
def check_b4591d5a5cb1_17 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告", "人民代表大会专门委员会、常务委员会工作机构或者办事机构应当将各方面对该项工作的意见汇总，交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应", .before⟩
theorem rule_b4591d5a5cb1_17 (e : Evidence) :
    recordedInPhase check_b4591d5a5cb1_17 e = true ↔ e.sameCase = true ∧
    e.context check_b4591d5a5cb1_17.anchor = .yes ∧ e.occurrence check_b4591d5a5cb1_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b4591d5a5cb1_17.mode e = true :=
  timing_iff check_b4591d5a5cb1_17 e
example : tests check_b4591d5a5cb1_17 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十八条（节选）　人民政府、监察委员会、人民法院或者人民检察院对专项工作报告进行修改后，在常务委员会举行会议的十日前送交常务委员会。
指定事件之后的办理记录
-/
def check_b4591d5a5cb1_18 : Rule :=
  ⟨"人民政府、监察委员会、人民法院或者人民检察院对专项工作报告进行修改", "在常务委员会举行会议的十日前送交常务委员会", .after⟩
theorem rule_b4591d5a5cb1_18 (e : Evidence) :
    recordedInPhase check_b4591d5a5cb1_18 e = true ↔ e.sameCase = true ∧
    e.context check_b4591d5a5cb1_18.anchor = .yes ∧ e.occurrence check_b4591d5a5cb1_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b4591d5a5cb1_18.mode e = true :=
  timing_iff check_b4591d5a5cb1_18 e
example : tests check_b4591d5a5cb1_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十七条（节选）　撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
指定事件之前的办理记录
-/
def check_b4591d5a5cb1_47 : Rule :=
  ⟨"撤职案在提请表决", "被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议", .before⟩
theorem rule_b4591d5a5cb1_47 (e : Evidence) :
    recordedInPhase check_b4591d5a5cb1_47 e = true ↔ e.sameCase = true ∧
    e.context check_b4591d5a5cb1_47.anchor = .yes ∧ e.occurrence check_b4591d5a5cb1_47.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b4591d5a5cb1_47.mode e = true :=
  timing_iff check_b4591d5a5cb1_47 e
example : tests check_b4591d5a5cb1_47 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十八条（节选）　常务委员会会议期间，常务委员会组成人员应当认真审议各项议案、报告和其他议题，提出具有针对性和可行性的审议意见。
活动期间的办理记录
-/
def check_b4591d5a5cb1_48 : Rule :=
  ⟨"常务委员会会议", "常务委员会组成人员应当认真审议各项议案、报告和其他议题，提出具有针对性和可行性的审议意见", .within⟩
theorem rule_b4591d5a5cb1_48 (e : Evidence) :
    recordedInPhase check_b4591d5a5cb1_48 e = true ↔ e.sameCase = true ∧
    e.context check_b4591d5a5cb1_48.anchor = .yes ∧ e.occurrence check_b4591d5a5cb1_48.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b4591d5a5cb1_48.mode e = true :=
  timing_iff check_b4591d5a5cb1_48 e
example : tests check_b4591d5a5cb1_48 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十二条（节选）　考古发掘工作结束后，文物行政主管部门应当及时将处理意见书面通知建设单位。
指定事件之后的办理记录
-/
def check_c16c85cf3155_22 : Rule :=
  ⟨"考古发掘工作结束", "文物行政主管部门应当及时将处理意见书面通知建设单位", .after⟩
theorem rule_c16c85cf3155_22 (e : Evidence) :
    recordedInPhase check_c16c85cf3155_22 e = true ↔ e.sameCase = true ∧
    e.context check_c16c85cf3155_22.anchor = .yes ∧ e.occurrence check_c16c85cf3155_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c16c85cf3155_22.mode e = true :=
  timing_iff check_c16c85cf3155_22 e
example : tests check_c16c85cf3155_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十七条（节选）　生产建设活动结束后，应当及时植树种草、恢复植被。
指定事件之后的办理记录
-/
def check_3d1da0e2e8d2_17 : Rule :=
  ⟨"生产建设活动结束", "应当及时植树种草、恢复植被", .after⟩
theorem rule_3d1da0e2e8d2_17 (e : Evidence) :
    recordedInPhase check_3d1da0e2e8d2_17 e = true ↔ e.sameCase = true ∧
    e.context check_3d1da0e2e8d2_17.anchor = .yes ∧ e.occurrence check_3d1da0e2e8d2_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3d1da0e2e8d2_17.mode e = true :=
  timing_iff check_3d1da0e2e8d2_17 e
example : tests check_3d1da0e2e8d2_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十七条（节选）　凿井工程竣工后，应当将凿井工程的有关技术资料报批准取水的水行政主管部门备案。
指定事件之后的办理记录
-/
def check_0422c44dafe8_27 : Rule :=
  ⟨"凿井工程竣工", "应当将凿井工程的有关技术资料报批准取水的水行政主管部门备案", .after⟩
theorem rule_0422c44dafe8_27 (e : Evidence) :
    recordedInPhase check_0422c44dafe8_27 e = true ↔ e.sameCase = true ∧
    e.context check_0422c44dafe8_27.anchor = .yes ∧ e.occurrence check_0422c44dafe8_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0422c44dafe8_27.mode e = true :=
  timing_iff check_0422c44dafe8_27 e
example : tests check_0422c44dafe8_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十一条（节选）　自治区人民政府水行政主管部门应当会同生态环境主管部门等有关部门制定跨设区的市河流、湖泊的水功能区划，经自治区人民政府批准后，依法报国务院水行政主管部门和生态环境主管部门备案。
指定事件之后的办理记录
-/
def check_0422c44dafe8_31 : Rule :=
  ⟨"自治区人民政府水行政主管部门应当会同生态环境主管部门等有关部门制定跨设区的市河流、湖泊的水功能区划，经自治区人民政府批准", "依法报国务院水行政主管部门和生态环境主管部门备案", .after⟩
theorem rule_0422c44dafe8_31 (e : Evidence) :
    recordedInPhase check_0422c44dafe8_31 e = true ↔ e.sameCase = true ∧
    e.context check_0422c44dafe8_31.anchor = .yes ∧ e.occurrence check_0422c44dafe8_31.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0422c44dafe8_31.mode e = true :=
  timing_iff check_0422c44dafe8_31 e
example : tests check_0422c44dafe8_31 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
原文节选
第四条（节选）　人民代表大会选举的人民检察院检察长，经上一级人民代表大会常务委员会批准后，应当进行宪法宣誓。
指定事件之后的办理记录
-/
def check_8d5af8915134_4 : Rule :=
  ⟨"人民代表大会选举的人民检察院检察长，经上一级人民代表大会常务委员会批准", "应当进行宪法宣誓", .after⟩
theorem rule_8d5af8915134_4 (e : Evidence) :
    recordedInPhase check_8d5af8915134_4 e = true ↔ e.sameCase = true ∧
    e.context check_8d5af8915134_4.anchor = .yes ∧ e.occurrence check_8d5af8915134_4.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8d5af8915134_4.mode e = true :=
  timing_iff check_8d5af8915134_4 e
example : tests check_8d5af8915134_4 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第八条（节选）　从事建筑活动的建筑业企业、勘察单位、设计单位、工程监理单位以及国家规定其他需要资质管理的单位，经资质审查合格，取得相应等级的资质证书后，方可在其资质等级许可的范围内从事建筑活动。
指定事件之后的办理记录
-/
def check_270a545e5fe5_8 : Rule :=
  ⟨"从事建筑活动的建筑业企业、勘察单位、设计单位、工程监理单位以及国家规定其他需要资质管理的单位，经资质审查合格，取得相应等级的资质证书", "方可在其资质等级许可的范围内从事建筑活动", .after⟩
theorem rule_270a545e5fe5_8 (e : Evidence) :
    recordedInPhase check_270a545e5fe5_8 e = true ↔ e.sameCase = true ∧
    e.context check_270a545e5fe5_8.anchor = .yes ∧ e.occurrence check_270a545e5fe5_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_270a545e5fe5_8.mode e = true :=
  timing_iff check_270a545e5fe5_8 e
example : tests check_270a545e5fe5_8 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十二条（节选）　慈善组织清算结束后，应当向办理登记、认定的民政部门办理注销登记，并由民政部门向社会公告。
指定事件之后的办理记录
-/
def check_7d1cdf90eea6_12 : Rule :=
  ⟨"慈善组织清算结束", "应当向办理登记、认定的民政部门办理注销登记，并由民政部门向社会公告", .after⟩
theorem rule_7d1cdf90eea6_12 (e : Evidence) :
    recordedInPhase check_7d1cdf90eea6_12 e = true ↔ e.sameCase = true ∧
    e.context check_7d1cdf90eea6_12.anchor = .yes ∧ e.occurrence check_7d1cdf90eea6_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_7d1cdf90eea6_12.mode e = true :=
  timing_iff check_7d1cdf90eea6_12 e
example : tests check_7d1cdf90eea6_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第九条（节选）　村民选举委员会成立后，应当及时向村民公布，并报乡、镇村民委员会选举工作指导小组备案。
指定事件之后的办理记录
-/
def check_03e8974e4416_9 : Rule :=
  ⟨"村民选举委员会成立", "应当及时向村民公布，并报乡、镇村民委员会选举工作指导小组备案", .after⟩
theorem rule_03e8974e4416_9 (e : Evidence) :
    recordedInPhase check_03e8974e4416_9 e = true ↔ e.sameCase = true ∧
    e.context check_03e8974e4416_9.anchor = .yes ∧ e.occurrence check_03e8974e4416_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_03e8974e4416_9.mode e = true :=
  timing_iff check_03e8974e4416_9 e
example : tests check_03e8974e4416_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十一条（节选）　村民选举委员会对所有提名的候选人进行资格审查后，按提名得票多少确定村民委员会成员正式候选人。
指定事件之后的办理记录
-/
def check_03e8974e4416_21 : Rule :=
  ⟨"村民选举委员会对所有提名的候选人进行资格审查", "按提名得票多少确定村民委员会成员正式候选人", .after⟩
theorem rule_03e8974e4416_21 (e : Evidence) :
    recordedInPhase check_03e8974e4416_21 e = true ↔ e.sameCase = true ∧
    e.context check_03e8974e4416_21.anchor = .yes ∧ e.occurrence check_03e8974e4416_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_03e8974e4416_21.mode e = true :=
  timing_iff check_03e8974e4416_21 e
example : tests check_03e8974e4416_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十二条（节选）　正式候选人公布后，由村民选举委员会按照公平、公正、公开的原则向村民介绍正式候选人的基本情况，并组织候选人与村民见面、交流。
指定事件之后的办理记录
-/
def check_03e8974e4416_22 : Rule :=
  ⟨"正式候选人公布", "由村民选举委员会按照公平、公正、公开的原则向村民介绍正式候选人的基本情况，并组织候选人与村民见面、交流", .after⟩
theorem rule_03e8974e4416_22 (e : Evidence) :
    recordedInPhase check_03e8974e4416_22 e = true ↔ e.sameCase = true ∧
    e.context check_03e8974e4416_22.anchor = .yes ∧ e.occurrence check_03e8974e4416_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_03e8974e4416_22.mode e = true :=
  timing_iff check_03e8974e4416_22 e
example : tests check_03e8974e4416_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十五条（节选）　村民选举委员会对自荐人进行资格审查后，在选举日十日前在村民委员会和各村民小组所在地按照姓名笔划顺序公布自荐名单。
指定事件之后的办理记录
-/
def check_03e8974e4416_25 : Rule :=
  ⟨"村民选举委员会对自荐人进行资格审查", "在选举日十日前在村民委员会和各村民小组所在地按照姓名笔划顺序公布自荐名单", .after⟩
theorem rule_03e8974e4416_25 (e : Evidence) :
    recordedInPhase check_03e8974e4416_25 e = true ↔ e.sameCase = true ∧
    e.context check_03e8974e4416_25.anchor = .yes ∧ e.occurrence check_03e8974e4416_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_03e8974e4416_25.mode e = true :=
  timing_iff check_03e8974e4416_25 e
example : tests check_03e8974e4416_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十九条（节选）　投票结束后，由监票人、计票人员同村民选举委员会将所有票箱当众开箱，核对投票人数和票数，公开唱票和计票，作出记录，并由监票人签字。
指定事件之后的办理记录
-/
def check_03e8974e4416_29 : Rule :=
  ⟨"投票结束", "由监票人、计票人员同村民选举委员会将所有票箱当众开箱，核对投票人数和票数，公开唱票和计票，作出记录，并由监票人签字", .after⟩
theorem rule_03e8974e4416_29 (e : Evidence) :
    recordedInPhase check_03e8974e4416_29 e = true ↔ e.sameCase = true ∧
    e.context check_03e8974e4416_29.anchor = .yes ∧ e.occurrence check_03e8974e4416_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_03e8974e4416_29.mode e = true :=
  timing_iff check_03e8974e4416_29 e
example : tests check_03e8974e4416_29 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十四条（节选）　村民委员会成员被批准辞职或者职务终止后，村民委员会应当及时向全体村民公告，并报乡、镇人民政府备案。
指定事件之后的办理记录
-/
def check_03e8974e4416_44 : Rule :=
  ⟨"村民委员会成员被批准辞职或者职务终止", "村民委员会应当及时向全体村民公告，并报乡、镇人民政府备案", .after⟩
theorem rule_03e8974e4416_44 (e : Evidence) :
    recordedInPhase check_03e8974e4416_44 e = true ↔ e.sameCase = true ∧
    e.context check_03e8974e4416_44.anchor = .yes ∧ e.occurrence check_03e8974e4416_44.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_03e8974e4416_44.mode e = true :=
  timing_iff check_03e8974e4416_44 e
example : tests check_03e8974e4416_44 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十五条（节选）　村民委员会成员被罢免、批准辞职或者职务终止后，应当由乡、镇人民政府及时进行离任经济责任审计。
指定事件之后的办理记录
-/
def check_03e8974e4416_45 : Rule :=
  ⟨"村民委员会成员被罢免、批准辞职或者职务终止", "应当由乡、镇人民政府及时进行离任经济责任审计", .after⟩
theorem rule_03e8974e4416_45 (e : Evidence) :
    recordedInPhase check_03e8974e4416_45 e = true ↔ e.sameCase = true ∧
    e.context check_03e8974e4416_45.anchor = .yes ∧ e.occurrence check_03e8974e4416_45.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_03e8974e4416_45.mode e = true :=
  timing_iff check_03e8974e4416_45 e
example : tests check_03e8974e4416_45 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十八条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并抄送有关部门。
指定事件之后的办理记录
-/
def check_5481e0afd7a1_48 : Rule :=
  ⟨"生态环境主管部门接到报告", "应当及时向本级人民政府报告，并抄送有关部门", .after⟩
theorem rule_5481e0afd7a1_48 (e : Evidence) :
    recordedInPhase check_5481e0afd7a1_48 e = true ↔ e.sameCase = true ∧
    e.context check_5481e0afd7a1_48.anchor = .yes ∧ e.occurrence check_5481e0afd7a1_48.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5481e0afd7a1_48.mode e = true :=
  timing_iff check_5481e0afd7a1_48 e
example : tests check_5481e0afd7a1_48 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十条（节选）　自治区人民政府水行政主管部门应当根据黄河水量分配方案和跨省支流水量分配方案制定和调整本行政区域水量分配方案，经自治区人民政府批准后，报黄河流域管理机构备案。
指定事件之后的办理记录
-/
def check_6c459d7cdb52_10 : Rule :=
  ⟨"自治区人民政府水行政主管部门应当根据黄河水量分配方案和跨省支流水量分配方案制定和调整本行政区域水量分配方案，经自治区人民政府批准", "报黄河流域管理机构备案", .after⟩
theorem rule_6c459d7cdb52_10 (e : Evidence) :
    recordedInPhase check_6c459d7cdb52_10 e = true ↔ e.sameCase = true ∧
    e.context check_6c459d7cdb52_10.anchor = .yes ∧ e.occurrence check_6c459d7cdb52_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6c459d7cdb52_10.mode e = true :=
  timing_iff check_6c459d7cdb52_10 e
example : tests check_6c459d7cdb52_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十九条（节选）　自治区人民政府水行政主管部门应当会同相关部门制定设区的市的用水效率控制指标，征求设区的市人民政府意见后，报自治区人民政府批准执行。
指定事件之后的办理记录
-/
def check_6c459d7cdb52_19 : Rule :=
  ⟨"自治区人民政府水行政主管部门应当会同相关部门制定设区的市的用水效率控制指标，征求设区的市人民政府意见", "报自治区人民政府批准执行", .after⟩
theorem rule_6c459d7cdb52_19 (e : Evidence) :
    recordedInPhase check_6c459d7cdb52_19 e = true ↔ e.sameCase = true ∧
    e.context check_6c459d7cdb52_19.anchor = .yes ∧ e.occurrence check_6c459d7cdb52_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6c459d7cdb52_19.mode e = true :=
  timing_iff check_6c459d7cdb52_19 e
example : tests check_6c459d7cdb52_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十七条（节选）　公开出版、发行普通地图、专题地图，公开展示的各种地图、电子地图、遥感影像图、立体地图以及图书报刊、广告影视中插附的地图，必须经自治区人民政府自然资源主管部门审核后，方可出版展示。
指定事件之后的办理记录
-/
def check_2ddb56b6a1aa_27 : Rule :=
  ⟨"公开出版、发行普通地图、专题地图，公开展示的各种地图、电子地图、遥感影像图、立体地图以及图书报刊、广告影视中插附的地图，必须经自治区人民政府自然资源主管部门审核", "方可出版展示", .after⟩
theorem rule_2ddb56b6a1aa_27 (e : Evidence) :
    recordedInPhase check_2ddb56b6a1aa_27 e = true ↔ e.sameCase = true ∧
    e.context check_2ddb56b6a1aa_27.anchor = .yes ∧ e.occurrence check_2ddb56b6a1aa_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2ddb56b6a1aa_27.mode e = true :=
  timing_iff check_2ddb56b6a1aa_27 e
example : tests check_2ddb56b6a1aa_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十二条（节选）　业主代表参加业主大会会议前，应当事先书面征求其所代表的业主意见，并将经业主本人签字的书面意见在业主大会会议上如实反映。
指定事件之前的办理记录
-/
def check_165598f092ac_12 : Rule :=
  ⟨"业主代表参加业主大会会议", "应当事先书面征求其所代表的业主意见，并将经业主本人签字的书面意见在业主大会会议上如实反映", .before⟩
theorem rule_165598f092ac_12 (e : Evidence) :
    recordedInPhase check_165598f092ac_12 e = true ↔ e.sameCase = true ∧
    e.context check_165598f092ac_12.anchor = .yes ∧ e.occurrence check_165598f092ac_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_165598f092ac_12.mode e = true :=
  timing_iff check_165598f092ac_12 e
example : tests check_165598f092ac_12 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十八条（节选）　住宅装饰装修工程开工前，业主或者物业使用人应当与物业服务企业签订住宅装饰装修服务协议。
指定事件之前的办理记录
-/
def check_165598f092ac_38 : Rule :=
  ⟨"住宅装饰装修工程开工", "业主或者物业使用人应当与物业服务企业签订住宅装饰装修服务协议", .before⟩
theorem rule_165598f092ac_38 (e : Evidence) :
    recordedInPhase check_165598f092ac_38 e = true ↔ e.sameCase = true ∧
    e.context check_165598f092ac_38.anchor = .yes ∧ e.occurrence check_165598f092ac_38.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_165598f092ac_38.mode e = true :=
  timing_iff check_165598f092ac_38 e
example : tests check_165598f092ac_38 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第八条（节选）　供水单位依法取得卫生许可后，方可从事供水活动。
指定事件之后的办理记录
-/
def check_ab2880f1a728_8 : Rule :=
  ⟨"供水单位依法取得卫生许可", "方可从事供水活动", .after⟩
theorem rule_ab2880f1a728_8 (e : Evidence) :
    recordedInPhase check_ab2880f1a728_8 e = true ↔ e.sameCase = true ∧
    e.context check_ab2880f1a728_8.anchor = .yes ∧ e.occurrence check_ab2880f1a728_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ab2880f1a728_8.mode e = true :=
  timing_iff check_ab2880f1a728_8 e
example : tests check_ab2880f1a728_8 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十九条（节选）　自治区人民政府发展改革、粮食和储备主管部门会同自治区财政部门根据粮食安全形势和财政状况，提出政策性收储方案，报自治区人民政府同意后，对本行政区域内的小麦、稻谷等重点粮食品种实行政策性收储，保障市场供应、保护粮食生产者利益。
指定事件之后的办理记录
-/
def check_35c773aaf66f_19 : Rule :=
  ⟨"自治区人民政府发展改革、粮食和储备主管部门会同自治区财政部门根据粮食安全形势和财政状况，提出政策性收储方案，报自治区人民政府同意", "对本行政区域内的小麦、稻谷等重点粮食品种实行政策性收储，保障市场供应、保护粮食生产者利益", .after⟩
theorem rule_35c773aaf66f_19 (e : Evidence) :
    recordedInPhase check_35c773aaf66f_19 e = true ↔ e.sameCase = true ∧
    e.context check_35c773aaf66f_19.anchor = .yes ∧ e.occurrence check_35c773aaf66f_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_35c773aaf66f_19.mode e = true :=
  timing_iff check_35c773aaf66f_19 e
example : tests check_35c773aaf66f_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十九条（节选）　行政复议案件受理后，行政复议机构应当以书面形式告知当事人案件的审理程序和当事人的权利义务。
指定事件之后的办理记录
-/
def check_df8f935d28cb_29 : Rule :=
  ⟨"行政复议案件受理", "行政复议机构应当以书面形式告知当事人案件的审理程序和当事人的权利义务", .after⟩
theorem rule_df8f935d28cb_29 (e : Evidence) :
    recordedInPhase check_df8f935d28cb_29 e = true ↔ e.sameCase = true ∧
    e.context check_df8f935d28cb_29.anchor = .yes ∧ e.occurrence check_df8f935d28cb_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_df8f935d28cb_29.mode e = true :=
  timing_iff check_df8f935d28cb_29 e
example : tests check_df8f935d28cb_29 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十四条（节选）　调查结束后，有关人员应当将调查材料、实物图片、资料复制件等交文化和旅游主管部门。
指定事件之后的办理记录
-/
def check_a37e4e8b3cfc_14 : Rule :=
  ⟨"调查结束", "有关人员应当将调查材料、实物图片、资料复制件等交文化和旅游主管部门", .after⟩
theorem rule_a37e4e8b3cfc_14 (e : Evidence) :
    recordedInPhase check_a37e4e8b3cfc_14 e = true ↔ e.sameCase = true ∧
    e.context check_a37e4e8b3cfc_14.anchor = .yes ∧ e.occurrence check_a37e4e8b3cfc_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a37e4e8b3cfc_14.mode e = true :=
  timing_iff check_a37e4e8b3cfc_14 e
example : tests check_a37e4e8b3cfc_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十五条（节选）　调查结束后，境外组织或者个人应当向自治区人民政府文化和旅游主管部门提交调查报告、实物图片和资料复制件。
指定事件之后的办理记录
-/
def check_a37e4e8b3cfc_15 : Rule :=
  ⟨"调查结束", "境外组织或者个人应当向自治区人民政府文化和旅游主管部门提交调查报告、实物图片和资料复制件", .after⟩
theorem rule_a37e4e8b3cfc_15 (e : Evidence) :
    recordedInPhase check_a37e4e8b3cfc_15 e = true ↔ e.sameCase = true ∧
    e.context check_a37e4e8b3cfc_15.anchor = .yes ∧ e.occurrence check_a37e4e8b3cfc_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a37e4e8b3cfc_15.mode e = true :=
  timing_iff check_a37e4e8b3cfc_15 e
example : tests check_a37e4e8b3cfc_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
