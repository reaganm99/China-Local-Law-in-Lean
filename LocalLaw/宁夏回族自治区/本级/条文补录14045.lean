import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第六条（节选）　自治区人民政府交通运输主管部门主管全区交通运输综合行政执法工作，负责自治区本级交通运输综合行政执法工作，其所属的交通运输综合行政执法机构具体实施下列行政执法工作：（一）高速公路和普通国道、省道的公路路政执法工作；（二）本级交通建设工程质量监督管理执法工作；（三）监督、指导全区交通运输综合行政执法工作；（四）法律、法规、规章规定的其他工作职责。
列举事项的分项归属
-/
def check_8c9d85b768dd_6 : Rule :=
  ⟨"自治区人民政府交通运输主管部门主管全区交通运输综合行政执法工作，负责自治区本级交通运输综合行政执法工作，其所属的交通运输综合行政执法机构具体实施下列行政执法工作：", .candidate, ["高速公路和普通国道、省道的公路路政执法工作", "本级交通建设工程质量监督管理执法工作", "监督、指导全区交通运输综合行政执法工作", "法律、法规、规章规定的其他工作职责"]⟩
theorem rule_8c9d85b768dd_6 (e : Evidence) :
    confirmed check_8c9d85b768dd_6 e = true ↔ e.sameCase = true ∧ e.common check_8c9d85b768dd_6.head = .yes ∧
      (∃ s ∈ check_8c9d85b768dd_6.items, matched check_8c9d85b768dd_6 e s = true) ∧
      (requiresAll check_8c9d85b768dd_6.mode = true → ∀ s ∈ check_8c9d85b768dd_6.items, accounted check_8c9d85b768dd_6 e s = true) :=
  confirmed_iff check_8c9d85b768dd_6 e
set_option maxRecDepth 4096 in
example : tests check_8c9d85b768dd_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第七条（节选）　设区的市、县（市、区）人民政府交通运输主管部门主管本行政区域内的交通运输综合行政执法工作，负责本级交通运输综合行政执法工作，其所属的交通运输综合行政执法机构具体实施下列行政执法工作：（一）本行政区域内除高速公路和普通国道、省道以外的公路路政执法工作；（二）本行政区域内道路运政、水路运政、航道行政、地方海事行政执法工作；（三）本级交通建设工程质量监督管理执法工作；（四）法律、法规、规章规定的其他工作职责。
列举事项的分项归属
-/
def check_8c9d85b768dd_7 : Rule :=
  ⟨"设区的市、县（市、区）人民政府交通运输主管部门主管本行政区域内的交通运输综合行政执法工作，负责本级交通运输综合行政执法工作，其所属的交通运输综合行政执法机构具体实施下列行政执法工作：", .candidate, ["本行政区域内除高速公路和普通国道、省道以外的公路路政执法工作", "本行政区域内道路运政、水路运政、航道行政、地方海事行政执法工作", "本级交通建设工程质量监督管理执法工作", "法律、法规、规章规定的其他工作职责"]⟩
theorem rule_8c9d85b768dd_7 (e : Evidence) :
    confirmed check_8c9d85b768dd_7 e = true ↔ e.sameCase = true ∧ e.common check_8c9d85b768dd_7.head = .yes ∧
      (∃ s ∈ check_8c9d85b768dd_7.items, matched check_8c9d85b768dd_7 e s = true) ∧
      (requiresAll check_8c9d85b768dd_7.mode = true → ∀ s ∈ check_8c9d85b768dd_7.items, accounted check_8c9d85b768dd_7 e s = true) :=
  confirmed_iff check_8c9d85b768dd_7 e
set_option maxRecDepth 4096 in
example : tests check_8c9d85b768dd_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十五条（节选）　交通运输综合行政执法人员实施行政检查不得有下列行为：（一）超越管辖范围实施行政检查；（二）检查与执法活动无关的物品、场所；（三）违反规定拦截正常行驶的车辆和船舶；（四）影响被检查单位和个人的正常生产经营活动；（五）其他违反规定的行政检查行为。
列举禁令的行为命中
-/
def check_8c9d85b768dd_15 : Rule :=
  ⟨"交通运输综合行政执法人员实施行政检查不得有下列行为：", .prohibited, ["超越管辖范围实施行政检查", "检查与执法活动无关的物品、场所", "违反规定拦截正常行驶的车辆和船舶", "影响被检查单位和个人的正常生产经营活动", "其他违反规定的行政检查行为"]⟩
theorem rule_8c9d85b768dd_15 (e : Evidence) :
    confirmed check_8c9d85b768dd_15 e = true ↔ e.sameCase = true ∧ e.common check_8c9d85b768dd_15.head = .yes ∧
      (∃ s ∈ check_8c9d85b768dd_15.items, matched check_8c9d85b768dd_15 e s = true) ∧
      (requiresAll check_8c9d85b768dd_15.mode = true → ∀ s ∈ check_8c9d85b768dd_15.items, accounted check_8c9d85b768dd_15 e s = true) :=
  confirmed_iff check_8c9d85b768dd_15 e
set_option maxRecDepth 4096 in
example : tests check_8c9d85b768dd_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十五条（节选）　人才中介服务机构开展业务不得有下列行为：（一）擅自增加收费项目或者提高收费标准；（二）超越许可证核准的范围开展经营活动；（三）伪造、涂改、转借、转让、出租、变卖许可证；（四）提供虚假人才市场信息或者作虚假承诺；（五）以转让、挂靠、承包等方式经营；（六）其他违法经营行为。
列举禁令的行为命中
-/
def check_16809ba9a83b_15 : Rule :=
  ⟨"人才中介服务机构开展业务不得有下列行为：", .prohibited, ["擅自增加收费项目或者提高收费标准", "超越许可证核准的范围开展经营活动", "伪造、涂改、转借、转让、出租、变卖许可证", "提供虚假人才市场信息或者作虚假承诺", "以转让、挂靠、承包等方式经营", "其他违法经营行为"]⟩
theorem rule_16809ba9a83b_15 (e : Evidence) :
    confirmed check_16809ba9a83b_15 e = true ↔ e.sameCase = true ∧ e.common check_16809ba9a83b_15.head = .yes ∧
      (∃ s ∈ check_16809ba9a83b_15.items, matched check_16809ba9a83b_15 e s = true) ∧
      (requiresAll check_16809ba9a83b_15.mode = true → ∀ s ∈ check_16809ba9a83b_15.items, accounted check_16809ba9a83b_15 e s = true) :=
  confirmed_iff check_16809ba9a83b_15 e
set_option maxRecDepth 4096 in
example : tests check_16809ba9a83b_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十七条（节选）　用人单位招聘人才不得有下列行为：（一）未经财政、市场监督管理部门同意，向应聘者收取报名、登记等费用；（二）以交纳押金、保证金等形式作为聘用的条件；（三）扣押应聘人员的身份证、资格证、学历证明等证件；（四）采取欺诈、胁迫等手段招聘人才或者借招聘人才牟取非法利益；（五）法律、法规、规章禁止的其他行为。
列举禁令的行为命中
-/
def check_16809ba9a83b_27 : Rule :=
  ⟨"用人单位招聘人才不得有下列行为：", .prohibited, ["未经财政、市场监督管理部门同意，向应聘者收取报名、登记等费用", "以交纳押金、保证金等形式作为聘用的条件", "扣押应聘人员的身份证、资格证、学历证明等证件", "采取欺诈、胁迫等手段招聘人才或者借招聘人才牟取非法利益", "法律、法规、规章禁止的其他行为"]⟩
theorem rule_16809ba9a83b_27 (e : Evidence) :
    confirmed check_16809ba9a83b_27 e = true ↔ e.sameCase = true ∧ e.common check_16809ba9a83b_27.head = .yes ∧
      (∃ s ∈ check_16809ba9a83b_27.items, matched check_16809ba9a83b_27 e s = true) ∧
      (requiresAll check_16809ba9a83b_27.mode = true → ∀ s ∈ check_16809ba9a83b_27.items, accounted check_16809ba9a83b_27 e s = true) :=
  confirmed_iff check_16809ba9a83b_27 e
set_option maxRecDepth 4096 in
example : tests check_16809ba9a83b_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十二条（节选）　县级以上人民政府人力资源社会保障行政部门应当履行下列服务职责：（一）制定并实施人才市场发展规划；（二）依法规范人才市场秩序；（三）制定优惠政策，鼓励和引导人才向国家和自治区重点建设项目、技术研究项目、支柱产业、艰苦地区和行业流动；（四）积极引导和扶持人才中介服务机构的建设与发展，促进专业化、信息化、产业化人才市场服务体系建设；（五）调解、仲裁人才流动中引起的争议；（六）其他人才市场服务监管职责。
职责清单中适用项目的记录
-/
def check_16809ba9a83b_32 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门应当履行下列服务职责：", .role, ["制定并实施人才市场发展规划", "依法规范人才市场秩序", "制定优惠政策，鼓励和引导人才向国家和自治区重点建设项目、技术研究项目、支柱产业、艰苦地区和行业流动", "积极引导和扶持人才中介服务机构的建设与发展，促进专业化、信息化、产业化人才市场服务体系建设", "调解、仲裁人才流动中引起的争议", "其他人才市场服务监管职责"]⟩
theorem rule_16809ba9a83b_32 (e : Evidence) :
    confirmed check_16809ba9a83b_32 e = true ↔ e.sameCase = true ∧ e.common check_16809ba9a83b_32.head = .yes ∧
      (∃ s ∈ check_16809ba9a83b_32.items, matched check_16809ba9a83b_32 e s = true) ∧
      (requiresAll check_16809ba9a83b_32.mode = true → ∀ s ∈ check_16809ba9a83b_32.items, accounted check_16809ba9a83b_32 e s = true) :=
  confirmed_iff check_16809ba9a83b_32 e
set_option maxRecDepth 4096 in
example : tests check_16809ba9a83b_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第四条（节选）　人民调解委员会调解民间纠纷，应当遵循下列原则：（一）在当事人自愿、平等的基础上进行调解；（二）不违背法律、法规、规章、国家政策和公序良俗；（三）尊重当事人的权利，不得因调解而阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利。
逐项要求的履行记录
-/
def check_ccf5c4647fde_4 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，应当遵循下列原则：", .duty, ["在当事人自愿、平等的基础上进行调解", "不违背法律、法规、规章、国家政策和公序良俗", "尊重当事人的权利，不得因调解而阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利"]⟩
theorem rule_ccf5c4647fde_4 (e : Evidence) :
    confirmed check_ccf5c4647fde_4 e = true ↔ e.sameCase = true ∧ e.common check_ccf5c4647fde_4.head = .yes ∧
      (∃ s ∈ check_ccf5c4647fde_4.items, matched check_ccf5c4647fde_4 e s = true) ∧
      (requiresAll check_ccf5c4647fde_4.mode = true → ∀ s ∈ check_ccf5c4647fde_4.items, accounted check_ccf5c4647fde_4 e s = true) :=
  confirmed_iff check_ccf5c4647fde_4 e
set_option maxRecDepth 4096 in
example : tests check_ccf5c4647fde_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十六条（节选）　人民调解员从事人民调解工作，享有下列权利：（一）根据调解工作需要，调查核实纠纷情况和证据材料；（二）批评、制止扰乱调解秩序的行为；（三）向有关单位提出调解工作意见和建议；（四）依照规定获得报酬或者工作补贴；（五）法律、法规、规章规定的其他权利。
列举事项的分项归属
-/
def check_ccf5c4647fde_16 : Rule :=
  ⟨"人民调解员从事人民调解工作，享有下列权利：", .candidate, ["根据调解工作需要，调查核实纠纷情况和证据材料", "批评、制止扰乱调解秩序的行为", "向有关单位提出调解工作意见和建议", "依照规定获得报酬或者工作补贴", "法律、法规、规章规定的其他权利"]⟩
theorem rule_ccf5c4647fde_16 (e : Evidence) :
    confirmed check_ccf5c4647fde_16 e = true ↔ e.sameCase = true ∧ e.common check_ccf5c4647fde_16.head = .yes ∧
      (∃ s ∈ check_ccf5c4647fde_16.items, matched check_ccf5c4647fde_16 e s = true) ∧
      (requiresAll check_ccf5c4647fde_16.mode = true → ∀ s ∈ check_ccf5c4647fde_16.items, accounted check_ccf5c4647fde_16 e s = true) :=
  confirmed_iff check_ccf5c4647fde_16 e
set_option maxRecDepth 4096 in
example : tests check_ccf5c4647fde_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十九条（节选）　人民调解员有下列情形之一的，由推选或者聘任单位罢免或者解聘：（一）因违法违纪不适合继续从事调解工作的;（二）严重违反管理制度、怠于履行职责造成恶劣社会影响的;（三）不能胜任调解工作的;（四）因身体原因无法正常履职的;（五）自愿申请辞职的。
择一事由的触发
-/
def check_ccf5c4647fde_19 : Rule :=
  ⟨"人民调解员有下列情形之一的，由推选或者聘任单位罢免或者解聘：", .reason, ["因违法违纪不适合继续从事调解工作的", "严重违反管理制度、怠于履行职责造成恶劣社会影响的", "不能胜任调解工作的", "因身体原因无法正常履职的", "自愿申请辞职的"]⟩
theorem rule_ccf5c4647fde_19 (e : Evidence) :
    confirmed check_ccf5c4647fde_19 e = true ↔ e.sameCase = true ∧ e.common check_ccf5c4647fde_19.head = .yes ∧
      (∃ s ∈ check_ccf5c4647fde_19.items, matched check_ccf5c4647fde_19 e s = true) ∧
      (requiresAll check_ccf5c4647fde_19.mode = true → ∀ s ∈ check_ccf5c4647fde_19.items, accounted check_ccf5c4647fde_19 e s = true) :=
  confirmed_iff check_ccf5c4647fde_19 e
set_option maxRecDepth 4096 in
example : tests check_ccf5c4647fde_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第六条（节选）　经营者进行价格活动，享有下列权利：（一）依法自主制定实行市场调节价的商品和服务的价格；（二）在政府指导价规定的幅度内制定价格；（三）对政府指导价、政府定价提出调整建议和意见；（四）检举、控告侵犯合法价格权益的行为；（五）法律、法规规定的其他价格权利。
列举事项的分项归属
-/
def check_3496d91579d0_6 : Rule :=
  ⟨"经营者进行价格活动，享有下列权利：", .candidate, ["依法自主制定实行市场调节价的商品和服务的价格", "在政府指导价规定的幅度内制定价格", "对政府指导价、政府定价提出调整建议和意见", "检举、控告侵犯合法价格权益的行为", "法律、法规规定的其他价格权利"]⟩
theorem rule_3496d91579d0_6 (e : Evidence) :
    confirmed check_3496d91579d0_6 e = true ↔ e.sameCase = true ∧ e.common check_3496d91579d0_6.head = .yes ∧
      (∃ s ∈ check_3496d91579d0_6.items, matched check_3496d91579d0_6 e s = true) ∧
      (requiresAll check_3496d91579d0_6.mode = true → ∀ s ∈ check_3496d91579d0_6.items, accounted check_3496d91579d0_6 e s = true) :=
  confirmed_iff check_3496d91579d0_6 e
set_option maxRecDepth 4096 in
example : tests check_3496d91579d0_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第八条（节选）　经营者不得有下列价格行为：（一）收取未予标明的费用；（二）将自身义务转嫁给交易相对人并收取费用；（三）另行收取已包含在商品价格中的服务费用；（四）以搭售、限定条件或者指定种类、数量、范围等限定方式，强制或者变相强制交易相对人接受商品或者服务价格。
列举禁令的行为命中
-/
def check_3496d91579d0_8 : Rule :=
  ⟨"经营者不得有下列价格行为：", .prohibited, ["收取未予标明的费用", "将自身义务转嫁给交易相对人并收取费用", "另行收取已包含在商品价格中的服务费用", "以搭售、限定条件或者指定种类、数量、范围等限定方式，强制或者变相强制交易相对人接受商品或者服务价格"]⟩
theorem rule_3496d91579d0_8 (e : Evidence) :
    confirmed check_3496d91579d0_8 e = true ↔ e.sameCase = true ∧ e.common check_3496d91579d0_8.head = .yes ∧
      (∃ s ∈ check_3496d91579d0_8.items, matched check_3496d91579d0_8 e s = true) ∧
      (requiresAll check_3496d91579d0_8.mode = true → ∀ s ∈ check_3496d91579d0_8.items, accounted check_3496d91579d0_8 e s = true) :=
  confirmed_iff check_3496d91579d0_8 e
set_option maxRecDepth 4096 in
example : tests check_3496d91579d0_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十一条（节选）　有下列情形之一的，价格主管部门可以对相关经营者或者行业组织采取书面通知、约谈、公告等措施：（一）市场价格总水平剧烈波动；（二）重要商品和服务价格异常波动；（三）出现社会反映强烈或者集中举报的价格问题；（四）重大价格政策出台或者变动；（五）重要节假日、重大活动即将来临或者重要节假日、重大活动期间。
择一事由的触发
-/
def check_3496d91579d0_31 : Rule :=
  ⟨"有下列情形之一的，价格主管部门可以对相关经营者或者行业组织采取书面通知、约谈、公告等措施：", .reason, ["市场价格总水平剧烈波动", "重要商品和服务价格异常波动", "出现社会反映强烈或者集中举报的价格问题", "重大价格政策出台或者变动", "重要节假日、重大活动即将来临或者重要节假日、重大活动期间"]⟩
theorem rule_3496d91579d0_31 (e : Evidence) :
    confirmed check_3496d91579d0_31 e = true ↔ e.sameCase = true ∧ e.common check_3496d91579d0_31.head = .yes ∧
      (∃ s ∈ check_3496d91579d0_31.items, matched check_3496d91579d0_31 e s = true) ∧
      (requiresAll check_3496d91579d0_31.mode = true → ∀ s ∈ check_3496d91579d0_31.items, accounted check_3496d91579d0_31 e s = true) :=
  confirmed_iff check_3496d91579d0_31 e
set_option maxRecDepth 4096 in
example : tests check_3496d91579d0_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第六条（节选）　企业职工（代表）大会行使下列职权：（一）审议通过集体合同草案和劳动安全卫生、女职工权益保护、职工工资等专项集体合同草案；（二）选举参加职工工资集体协商的职工方代表；（三）讨论企业有关劳动报酬、工作时间、休息休假、保险福利、职工培训等直接涉及职工切身利益的重大事项报告，提出意见和建议；（四）监督企业执行劳动法律法规、实行厂务公开、履行集体合同和劳动合同等情况；（五）提出企业经营管理和劳动管理方面的合理化建议；（六）法律、法规规定的其他职权。
列举事项的分项归属
-/
def check_aa984d44aca1_6 : Rule :=
  ⟨"企业职工（代表）大会行使下列职权：", .candidate, ["审议通过集体合同草案和劳动安全卫生、女职工权益保护、职工工资等专项集体合同草案", "选举参加职工工资集体协商的职工方代表", "讨论企业有关劳动报酬、工作时间、休息休假、保险福利、职工培训等直接涉及职工切身利益的重大事项报告，提出意见和建议", "监督企业执行劳动法律法规、实行厂务公开、履行集体合同和劳动合同等情况", "提出企业经营管理和劳动管理方面的合理化建议", "法律、法规规定的其他职权"]⟩
theorem rule_aa984d44aca1_6 (e : Evidence) :
    confirmed check_aa984d44aca1_6 e = true ↔ e.sameCase = true ∧ e.common check_aa984d44aca1_6.head = .yes ∧
      (∃ s ∈ check_aa984d44aca1_6.items, matched check_aa984d44aca1_6 e s = true) ∧
      (requiresAll check_aa984d44aca1_6.mode = true → ∀ s ∈ check_aa984d44aca1_6.items, accounted check_aa984d44aca1_6 e s = true) :=
  confirmed_iff check_aa984d44aca1_6 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第九条（节选）　职工代表享有以下权利：（一）在职工代表大会上，有选举权、被选举权和表决权；（二）参加职工代表大会及其工作机构组织的企业民主管理活动；（三）因参加职工代表大会及其工作机构组织的活动而占用生产（工作）时间的，按正常出勤对待，享受应得待遇；（四）法律法规规定的其他权利。
列举事项的分项归属
-/
def check_aa984d44aca1_9 : Rule :=
  ⟨"职工代表享有以下权利：", .candidate, ["在职工代表大会上，有选举权、被选举权和表决权", "参加职工代表大会及其工作机构组织的企业民主管理活动", "因参加职工代表大会及其工作机构组织的活动而占用生产（工作）时间的，按正常出勤对待，享受应得待遇", "法律法规规定的其他权利"]⟩
theorem rule_aa984d44aca1_9 (e : Evidence) :
    confirmed check_aa984d44aca1_9 e = true ↔ e.sameCase = true ∧ e.common check_aa984d44aca1_9.head = .yes ∧
      (∃ s ∈ check_aa984d44aca1_9.items, matched check_aa984d44aca1_9 e s = true) ∧
      (requiresAll check_aa984d44aca1_9.mode = true → ∀ s ∈ check_aa984d44aca1_9.items, accounted check_aa984d44aca1_9 e s = true) :=
  confirmed_iff check_aa984d44aca1_9 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十条（节选）　职工工资集体协商代表应当履行下列职责：(一)参加职工工资集体协商；(二)向本方人员公布协商情况并征求意见，解答询问；(三)提供与职工工资集体协商有关的真实情况和资料；(四)参加职工工资集体协商争议的处理；(五)监督工资协议的履行；(六)法律法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_aa984d44aca1_20 : Rule :=
  ⟨"职工工资集体协商代表应当履行下列职责：", .role, ["参加职工工资集体协商", "向本方人员公布协商情况并征求意见，解答询问", "提供与职工工资集体协商有关的真实情况和资料", "参加职工工资集体协商争议的处理", "监督工资协议的履行", "法律法规规定的其他职责"]⟩
theorem rule_aa984d44aca1_20 (e : Evidence) :
    confirmed check_aa984d44aca1_20 e = true ↔ e.sameCase = true ∧ e.common check_aa984d44aca1_20.head = .yes ∧
      (∃ s ∈ check_aa984d44aca1_20.items, matched check_aa984d44aca1_20 e s = true) ∧
      (requiresAll check_aa984d44aca1_20.mode = true → ∀ s ∈ check_aa984d44aca1_20.items, accounted check_aa984d44aca1_20 e s = true) :=
  confirmed_iff check_aa984d44aca1_20 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十八条（节选）　从事供热经营活动应当符合下列条件：（一）有稳定的热源；（二）有符合国家标准且与供热规模相适应的供热设施；（三）有固定的符合安全条件的经营场所；（四）有与其经营规模相适应的资金；（五）有相应从业资格的供热技术人员和安全管理人员；（六）有完善的管理制度、服务规范和健全的经营方案；（七）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_99fc5d1f9424_18 : Rule :=
  ⟨"从事供热经营活动应当符合下列条件：", .duty, ["有稳定的热源", "有符合国家标准且与供热规模相适应的供热设施", "有固定的符合安全条件的经营场所", "有与其经营规模相适应的资金", "有相应从业资格的供热技术人员和安全管理人员", "有完善的管理制度、服务规范和健全的经营方案", "法律、法规规定的其他条件"]⟩
theorem rule_99fc5d1f9424_18 (e : Evidence) :
    confirmed check_99fc5d1f9424_18 e = true ↔ e.sameCase = true ∧ e.common check_99fc5d1f9424_18.head = .yes ∧
      (∃ s ∈ check_99fc5d1f9424_18.items, matched check_99fc5d1f9424_18 e s = true) ∧
      (requiresAll check_99fc5d1f9424_18.mode = true → ∀ s ∈ check_99fc5d1f9424_18.items, accounted check_99fc5d1f9424_18 e s = true) :=
  confirmed_iff check_99fc5d1f9424_18 e
set_option maxRecDepth 4096 in
example : tests check_99fc5d1f9424_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十九条（节选）　热用户不得实施下列行为：（一）取用供热系统内热水；（二）连接或者隔断供热设施；（三）擅自改动供热管线、增设散热器或者改变用热性质；（四）擅自安装、修改、更换热水循环装置或者放水装置；（五）擅自移动、关闭、拆除用热计量装置、铅封；（六）其他损害供热设施或者影响供热质量的行为。
列举禁令的行为命中
-/
def check_99fc5d1f9424_29 : Rule :=
  ⟨"热用户不得实施下列行为：", .prohibited, ["取用供热系统内热水", "连接或者隔断供热设施", "擅自改动供热管线、增设散热器或者改变用热性质", "擅自安装、修改、更换热水循环装置或者放水装置", "擅自移动、关闭、拆除用热计量装置、铅封", "其他损害供热设施或者影响供热质量的行为"]⟩
theorem rule_99fc5d1f9424_29 (e : Evidence) :
    confirmed check_99fc5d1f9424_29 e = true ↔ e.sameCase = true ∧ e.common check_99fc5d1f9424_29.head = .yes ∧
      (∃ s ∈ check_99fc5d1f9424_29.items, matched check_99fc5d1f9424_29 e s = true) ∧
      (requiresAll check_99fc5d1f9424_29.mode = true → ∀ s ∈ check_99fc5d1f9424_29.items, accounted check_99fc5d1f9424_29 e s = true) :=
  confirmed_iff check_99fc5d1f9424_29 e
set_option maxRecDepth 4096 in
example : tests check_99fc5d1f9424_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十七条（节选）　有下列情形之一的，供电企业可以中止供电：（一）遭遇不可抗力或者紧急避险的；（二）有证据证明用户有窃电行为，拒不改正或者拒不接受处理的；（三）非居民用户的受电设施不符合国家有关安全规范和标准，经整改仍不合格的；（四）用电设备对电能质量产生干扰与妨碍，经整改仍不合格的;（五）非居民用户在限期内不拆除擅自增加的用电容量设施或者设备的；（六）擅自转供电能的；（七）因电力设施检修、临时故障检修的；（八）国家规定可以中止供电的其他情形。
择一事由的触发
-/
def check_83a6481c4672_17 : Rule :=
  ⟨"有下列情形之一的，供电企业可以中止供电：", .reason, ["遭遇不可抗力或者紧急避险的", "有证据证明用户有窃电行为，拒不改正或者拒不接受处理的", "非居民用户的受电设施不符合国家有关安全规范和标准，经整改仍不合格的", "用电设备对电能质量产生干扰与妨碍，经整改仍不合格的", "非居民用户在限期内不拆除擅自增加的用电容量设施或者设备的", "擅自转供电能的", "因电力设施检修、临时故障检修的", "国家规定可以中止供电的其他情形"]⟩
theorem rule_83a6481c4672_17 (e : Evidence) :
    confirmed check_83a6481c4672_17 e = true ↔ e.sameCase = true ∧ e.common check_83a6481c4672_17.head = .yes ∧
      (∃ s ∈ check_83a6481c4672_17.items, matched check_83a6481c4672_17 e s = true) ∧
      (requiresAll check_83a6481c4672_17.mode = true → ∀ s ∈ check_83a6481c4672_17.items, accounted check_83a6481c4672_17 e s = true) :=
  confirmed_iff check_83a6481c4672_17 e
set_option maxRecDepth 4096 in
example : tests check_83a6481c4672_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十三条（节选）　供电企业不得有下列损害用户权益的行为：（一）无正当理由拒绝向用户供电；（二）不按照规定的电能质量供电；（三）不按照核准的电价标准和用电计量装置的记录计收电费，擅自设立收费项目或者提高收费标准；（四）不按照规定序位限电、停电；（五）为用户指定电力设计、施工和设备材料供应单位；（六）非法增设供电条件或者变相增加用户负担；（七）其他损害用户利益的行为。
列举禁令的行为命中
-/
def check_83a6481c4672_33 : Rule :=
  ⟨"供电企业不得有下列损害用户权益的行为：", .prohibited, ["无正当理由拒绝向用户供电", "不按照规定的电能质量供电", "不按照核准的电价标准和用电计量装置的记录计收电费，擅自设立收费项目或者提高收费标准", "不按照规定序位限电、停电", "为用户指定电力设计、施工和设备材料供应单位", "非法增设供电条件或者变相增加用户负担", "其他损害用户利益的行为"]⟩
theorem rule_83a6481c4672_33 (e : Evidence) :
    confirmed check_83a6481c4672_33 e = true ↔ e.sameCase = true ∧ e.common check_83a6481c4672_33.head = .yes ∧
      (∃ s ∈ check_83a6481c4672_33.items, matched check_83a6481c4672_33 e s = true) ∧
      (requiresAll check_83a6481c4672_33.mode = true → ∀ s ∈ check_83a6481c4672_33.items, accounted check_83a6481c4672_33 e s = true) :=
  confirmed_iff check_83a6481c4672_33 e
set_option maxRecDepth 4096 in
example : tests check_83a6481c4672_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十二条（节选）　有下列情形之一的，公证机构应当终止公证：（一）因当事人的原因致使该公证事项在六个月内不能办结的；（二）公证书出具前当事人撤回公证申请的；（三）因申请公证的自然人死亡、法人或者其他组织终止，不能继续办理公证或者继续办理公证已无意义的；（四）当事人阻挠、妨碍公证机构以及公证员按规定的程序、期限办理公证的；（五）其他应当终止的情形。
择一事由的触发
-/
def check_84a55c1379d8_32 : Rule :=
  ⟨"有下列情形之一的，公证机构应当终止公证：", .reason, ["因当事人的原因致使该公证事项在六个月内不能办结的", "公证书出具前当事人撤回公证申请的", "因申请公证的自然人死亡、法人或者其他组织终止，不能继续办理公证或者继续办理公证已无意义的", "当事人阻挠、妨碍公证机构以及公证员按规定的程序、期限办理公证的", "其他应当终止的情形"]⟩
theorem rule_84a55c1379d8_32 (e : Evidence) :
    confirmed check_84a55c1379d8_32 e = true ↔ e.sameCase = true ∧ e.common check_84a55c1379d8_32.head = .yes ∧
      (∃ s ∈ check_84a55c1379d8_32.items, matched check_84a55c1379d8_32 e s = true) ∧
      (requiresAll check_84a55c1379d8_32.mode = true → ∀ s ∈ check_84a55c1379d8_32.items, accounted check_84a55c1379d8_32 e s = true) :=
  confirmed_iff check_84a55c1379d8_32 e
set_option maxRecDepth 4096 in
example : tests check_84a55c1379d8_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第九条（节选）　公路路政管理职责是：（一）负责宣传、贯彻、执行有关公路的法律、法规和规章；（二）负责管理和保护公路路产；（三）实施公路路政巡查；（四）制止和查处各种违法利用、侵占和破坏、损坏公路路产和其他违反本条例规定的行为；（五）依法管理公路两侧建筑控制区；（六）审理从地下、地面上穿（跨）越公路修建建筑物或者其他设施的事宜；（七）审批特殊情况下利用、占用公路和超限车辆通过公路事宜，对其实施情况进行监督检查；（八）维护公路和公路养护、施工作业现场的正常秩序；（九）为查处违法行为，向有关单位和人员进行调查、取证，查阅有关文件、档案、资料和凭证；（十）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_1db3dfbe6d54_9 : Rule :=
  ⟨"公路路政管理职责是：", .role, ["负责宣传、贯彻、执行有关公路的法律、法规和规章", "负责管理和保护公路路产", "实施公路路政巡查", "制止和查处各种违法利用、侵占和破坏、损坏公路路产和其他违反本条例规定的行为", "依法管理公路两侧建筑控制区", "审理从地下、地面上穿（跨）越公路修建建筑物或者其他设施的事宜", "审批特殊情况下利用、占用公路和超限车辆通过公路事宜，对其实施情况进行监督检查", "维护公路和公路养护、施工作业现场的正常秩序", "为查处违法行为，向有关单位和人员进行调查、取证，查阅有关文件、档案、资料和凭证", "法律、法规规定的其他职责"]⟩
theorem rule_1db3dfbe6d54_9 (e : Evidence) :
    confirmed check_1db3dfbe6d54_9 e = true ↔ e.sameCase = true ∧ e.common check_1db3dfbe6d54_9.head = .yes ∧
      (∃ s ∈ check_1db3dfbe6d54_9.items, matched check_1db3dfbe6d54_9 e s = true) ∧
      (requiresAll check_1db3dfbe6d54_9.mode = true → ∀ s ∈ check_1db3dfbe6d54_9.items, accounted check_1db3dfbe6d54_9 e s = true) :=
  confirmed_iff check_1db3dfbe6d54_9 e
set_option maxRecDepth 4096 in
example : tests check_1db3dfbe6d54_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第十二条（节选）　凡发生下列情况之一者，允许变更或者解除承包合同：（一）当事人双方经过协商同意，并且不损害国家、集体和他人利益的；（二）法律、法规和国家有关规定调整，使收益情况发生较大变化，严重影响一方利益的；（三）承包的土地等生产资料被国家征用或者收回使用权的；（四）由于不可抗力致使承包合同部分或者全部无法履行的；（五）一方当事人违约，使承包合同无法继续履行或者没有必要继续履行的；（六）承包者丧失履行承包合同能力，致使承包合同部分或者全部无法履行的；（七）承包方进行破坏性、掠夺性生产经营或者放弃生产经营，经发包方劝阻无效的。
择一事由的触发
-/
def check_5a3e4f3f5065_12 : Rule :=
  ⟨"凡发生下列情况之一者，允许变更或者解除承包合同：", .reason, ["当事人双方经过协商同意，并且不损害国家、集体和他人利益的", "法律、法规和国家有关规定调整，使收益情况发生较大变化，严重影响一方利益的", "承包的土地等生产资料被国家征用或者收回使用权的", "由于不可抗力致使承包合同部分或者全部无法履行的", "一方当事人违约，使承包合同无法继续履行或者没有必要继续履行的", "承包者丧失履行承包合同能力，致使承包合同部分或者全部无法履行的", "承包方进行破坏性、掠夺性生产经营或者放弃生产经营，经发包方劝阻无效的"]⟩
theorem rule_5a3e4f3f5065_12 (e : Evidence) :
    confirmed check_5a3e4f3f5065_12 e = true ↔ e.sameCase = true ∧ e.common check_5a3e4f3f5065_12.head = .yes ∧
      (∃ s ∈ check_5a3e4f3f5065_12.items, matched check_5a3e4f3f5065_12 e s = true) ∧
      (requiresAll check_5a3e4f3f5065_12.mode = true → ∀ s ∈ check_5a3e4f3f5065_12.items, accounted check_5a3e4f3f5065_12 e s = true) :=
  confirmed_iff check_5a3e4f3f5065_12 e
set_option maxRecDepth 4096 in
example : tests check_5a3e4f3f5065_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十六条（节选）　各级农村经济经营管理机构管理承包合同的主要职责是：（一）宣传贯彻有关法律、法规和政策，制定和完善承包合同的管理制度；（二）承担农村土地承包仲裁委员会的日常工作；（三）培训承包合同管理人员；（四）其他法律法规规定的职责。
职责清单中适用项目的记录
-/
def check_5a3e4f3f5065_26 : Rule :=
  ⟨"各级农村经济经营管理机构管理承包合同的主要职责是：", .role, ["宣传贯彻有关法律、法规和政策，制定和完善承包合同的管理制度", "承担农村土地承包仲裁委员会的日常工作", "培训承包合同管理人员", "其他法律法规规定的职责"]⟩
theorem rule_5a3e4f3f5065_26 (e : Evidence) :
    confirmed check_5a3e4f3f5065_26 e = true ↔ e.sameCase = true ∧ e.common check_5a3e4f3f5065_26.head = .yes ∧
      (∃ s ∈ check_5a3e4f3f5065_26.items, matched check_5a3e4f3f5065_26 e s = true) ∧
      (requiresAll check_5a3e4f3f5065_26.mode = true → ∀ s ∈ check_5a3e4f3f5065_26.items, accounted check_5a3e4f3f5065_26 e s = true) :=
  confirmed_iff check_5a3e4f3f5065_26 e
set_option maxRecDepth 4096 in
example : tests check_5a3e4f3f5065_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十条（节选）　具备下列条件之一的人员，可以申请登记从事司法鉴定业务：（一）具有与所申请从事的司法鉴定业务相关的高级专业技术职称；（二）具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；（三）具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能。
择一事由的触发
-/
def check_9325cd749710_10 : Rule :=
  ⟨"具备下列条件之一的人员，可以申请登记从事司法鉴定业务：", .reason, ["具有与所申请从事的司法鉴定业务相关的高级专业技术职称", "具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上", "具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能"]⟩
theorem rule_9325cd749710_10 (e : Evidence) :
    confirmed check_9325cd749710_10 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_10.head = .yes ∧
      (∃ s ∈ check_9325cd749710_10.items, matched check_9325cd749710_10 e s = true) ∧
      (requiresAll check_9325cd749710_10.mode = true → ∀ s ∈ check_9325cd749710_10.items, accounted check_9325cd749710_10 e s = true) :=
  confirmed_iff check_9325cd749710_10 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十五条（节选）　司法鉴定机构、司法鉴定人有下列情形之一的，自治区人民政府司法行政部门应当办理注销登记：（一）依法申请注销登记的；（二）登记事项发生变化，不符合设立条件的；（三）司法鉴定许可证件有效期届满未延续的；（四）司法鉴定机构、司法鉴定人被撤销登记的；（五）司法鉴定人死亡或者丧失行为能力的；（六）以取得相关专业执业资格为条件申请从事司法鉴定业务，相关专业的执业资格被撤销的；（七）法律、法规规定的其他情形。
择一事由的触发
-/
def check_9325cd749710_15 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人有下列情形之一的，自治区人民政府司法行政部门应当办理注销登记：", .reason, ["依法申请注销登记的", "登记事项发生变化，不符合设立条件的", "司法鉴定许可证件有效期届满未延续的", "司法鉴定机构、司法鉴定人被撤销登记的", "司法鉴定人死亡或者丧失行为能力的", "以取得相关专业执业资格为条件申请从事司法鉴定业务，相关专业的执业资格被撤销的", "法律、法规规定的其他情形"]⟩
theorem rule_9325cd749710_15 (e : Evidence) :
    confirmed check_9325cd749710_15 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_15.head = .yes ∧
      (∃ s ∈ check_9325cd749710_15.items, matched check_9325cd749710_15 e s = true) ∧
      (requiresAll check_9325cd749710_15.mode = true → ∀ s ∈ check_9325cd749710_15.items, accounted check_9325cd749710_15 e s = true) :=
  confirmed_iff check_9325cd749710_15 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十三条（节选）　司法鉴定委托书应当载明下列事项：（一）委托人和司法鉴定机构基本情况；（二）委托鉴定的事项、用途、要求和时限；（三）鉴定事项所涉及案件的情况、是否属于重新鉴定；（四）鉴定材料的提供和退还以及检材损耗的处理；（五）鉴定费用及收取方式；（六）双方的权利和义务；（七）司法鉴定风险提示；（八）争议处理；（九）其他需要载明的事项。
逐项要求的履行记录
-/
def check_9325cd749710_23 : Rule :=
  ⟨"司法鉴定委托书应当载明下列事项：", .duty, ["委托人和司法鉴定机构基本情况", "委托鉴定的事项、用途、要求和时限", "鉴定事项所涉及案件的情况、是否属于重新鉴定", "鉴定材料的提供和退还以及检材损耗的处理", "鉴定费用及收取方式", "双方的权利和义务", "司法鉴定风险提示", "争议处理", "其他需要载明的事项"]⟩
theorem rule_9325cd749710_23 (e : Evidence) :
    confirmed check_9325cd749710_23 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_23.head = .yes ∧
      (∃ s ∈ check_9325cd749710_23.items, matched check_9325cd749710_23 e s = true) ∧
      (requiresAll check_9325cd749710_23.mode = true → ∀ s ∈ check_9325cd749710_23.items, accounted check_9325cd749710_23 e s = true) :=
  confirmed_iff check_9325cd749710_23 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十六条（节选）　司法鉴定人有下列情形之一的，应当自行回避，委托人或者利害关系人有权要求其回避：（一）是本案当事人或者其近亲属的；（二）本人或者其近亲属与本案有利害关系的；（三）担任过本案证人、诉讼代理人、辩护人的；（四）与本案有其他关系可能影响公正鉴定的。
择一事由的触发
-/
def check_9325cd749710_26 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，应当自行回避，委托人或者利害关系人有权要求其回避：", .reason, ["是本案当事人或者其近亲属的", "本人或者其近亲属与本案有利害关系的", "担任过本案证人、诉讼代理人、辩护人的", "与本案有其他关系可能影响公正鉴定的"]⟩
theorem rule_9325cd749710_26 (e : Evidence) :
    confirmed check_9325cd749710_26 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_26.head = .yes ∧
      (∃ s ∈ check_9325cd749710_26.items, matched check_9325cd749710_26 e s = true) ∧
      (requiresAll check_9325cd749710_26.mode = true → ∀ s ∈ check_9325cd749710_26.items, accounted check_9325cd749710_26 e s = true) :=
  confirmed_iff check_9325cd749710_26 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十七条（节选）　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：（一）原委托鉴定事项有遗漏的；（二）委托人就原委托鉴定事项提供新的鉴定材料的；（三）其他需要补充鉴定的情形。
择一事由的触发
-/
def check_9325cd749710_27 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：", .reason, ["原委托鉴定事项有遗漏的", "委托人就原委托鉴定事项提供新的鉴定材料的", "其他需要补充鉴定的情形"]⟩
theorem rule_9325cd749710_27 (e : Evidence) :
    confirmed check_9325cd749710_27 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_27.head = .yes ∧
      (∃ s ∈ check_9325cd749710_27.items, matched check_9325cd749710_27 e s = true) ∧
      (requiresAll check_9325cd749710_27.mode = true → ∀ s ∈ check_9325cd749710_27.items, accounted check_9325cd749710_27 e s = true) :=
  confirmed_iff check_9325cd749710_27 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十八条（节选）　有下列情形之一的，司法鉴定机构可以接受办案机关委托，进行重新鉴定：（一）原司法鉴定机构超出登记的业务范围组织鉴定的；（二）原司法鉴定人不具有从事委托鉴定事项执业资格的；（三）原司法鉴定人应当回避没有回避的；（四）办案机关认为需要重新鉴定的；（五）法律规定的其他情形。
择一事由的触发
-/
def check_9325cd749710_28 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构可以接受办案机关委托，进行重新鉴定：", .reason, ["原司法鉴定机构超出登记的业务范围组织鉴定的", "原司法鉴定人不具有从事委托鉴定事项执业资格的", "原司法鉴定人应当回避没有回避的", "办案机关认为需要重新鉴定的", "法律规定的其他情形"]⟩
theorem rule_9325cd749710_28 (e : Evidence) :
    confirmed check_9325cd749710_28 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_28.head = .yes ∧
      (∃ s ∈ check_9325cd749710_28.items, matched check_9325cd749710_28 e s = true) ∧
      (requiresAll check_9325cd749710_28.mode = true → ∀ s ∈ check_9325cd749710_28.items, accounted check_9325cd749710_28 e s = true) :=
  confirmed_iff check_9325cd749710_28 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十九条（节选）　司法鉴定机构在鉴定过程中，有下列情形之一的，可以终止鉴定：（一）发现有本条例第二十四条第二项至第七项规定情形的；（二）确需补充鉴定材料而委托人无法补充或者拒绝补充的；（三）委托人拒不履行司法鉴定委托书规定的义务、被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行的；（四）委托人主动撤销鉴定委托，或者委托人、诉讼当事人拒绝支付鉴定费用的；（五）因不可抗力致使鉴定无法继续进行的；（六）其他需要终止鉴定的情形。
择一事由的触发
-/
def check_9325cd749710_29 : Rule :=
  ⟨"司法鉴定机构在鉴定过程中，有下列情形之一的，可以终止鉴定：", .reason, ["发现有本条例第二十四条第二项至第七项规定情形的", "确需补充鉴定材料而委托人无法补充或者拒绝补充的", "委托人拒不履行司法鉴定委托书规定的义务、被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行的", "委托人主动撤销鉴定委托，或者委托人、诉讼当事人拒绝支付鉴定费用的", "因不可抗力致使鉴定无法继续进行的", "其他需要终止鉴定的情形"]⟩
theorem rule_9325cd749710_29 (e : Evidence) :
    confirmed check_9325cd749710_29 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_29.head = .yes ∧
      (∃ s ∈ check_9325cd749710_29.items, matched check_9325cd749710_29 e s = true) ∧
      (requiresAll check_9325cd749710_29.mode = true → ∀ s ∈ check_9325cd749710_29.items, accounted check_9325cd749710_29 e s = true) :=
  confirmed_iff check_9325cd749710_29 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第十条（节选）　下列规范性文件，应当报送本级人大常委会备案：（一）自治区人民政府、设区的市人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的规范性文件；（三）县级以上监察委员会、人民法院、人民检察院制定的规范性文件；（四）依法应当向本级人大常委会报送备案的其他规范性文件。
列举事项的分项归属
-/
def check_3643bcdc3a72_10 : Rule :=
  ⟨"下列规范性文件，应当报送本级人大常委会备案：", .candidate, ["自治区人民政府、设区的市人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的规范性文件", "县级以上监察委员会、人民法院、人民检察院制定的规范性文件", "依法应当向本级人大常委会报送备案的其他规范性文件"]⟩
theorem rule_3643bcdc3a72_10 (e : Evidence) :
    confirmed check_3643bcdc3a72_10 e = true ↔ e.sameCase = true ∧ e.common check_3643bcdc3a72_10.head = .yes ∧
      (∃ s ∈ check_3643bcdc3a72_10.items, matched check_3643bcdc3a72_10 e s = true) ∧
      (requiresAll check_3643bcdc3a72_10.mode = true → ∀ s ∈ check_3643bcdc3a72_10.items, accounted check_3643bcdc3a72_10 e s = true) :=
  confirmed_iff check_3643bcdc3a72_10 e
set_option maxRecDepth 4096 in
example : tests check_3643bcdc3a72_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第十一条（节选）　下列规范性文件，应当报送上一级人大常委会备案：（一）设区的市、县（市、区）人民代表大会及其常务委员会制定的规范性文件；（二）设区的市人民政府制定的规章；（三）乡、镇人民代表大会制定的规范性文件；（四）依法应当向上一级人大常委会报送备案的其他规范性文件。
列举事项的分项归属
-/
def check_3643bcdc3a72_11 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人大常委会备案：", .candidate, ["设区的市、县（市、区）人民代表大会及其常务委员会制定的规范性文件", "设区的市人民政府制定的规章", "乡、镇人民代表大会制定的规范性文件", "依法应当向上一级人大常委会报送备案的其他规范性文件"]⟩
theorem rule_3643bcdc3a72_11 (e : Evidence) :
    confirmed check_3643bcdc3a72_11 e = true ↔ e.sameCase = true ∧ e.common check_3643bcdc3a72_11.head = .yes ∧
      (∃ s ∈ check_3643bcdc3a72_11.items, matched check_3643bcdc3a72_11 e s = true) ∧
      (requiresAll check_3643bcdc3a72_11.mode = true → ∀ s ∈ check_3643bcdc3a72_11.items, accounted check_3643bcdc3a72_11 e s = true) :=
  confirmed_iff check_3643bcdc3a72_11 e
set_option maxRecDepth 4096 in
example : tests check_3643bcdc3a72_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十二条（节选）　有下列情形之一的，人大常委会可以对相关规范性文件进行专项审查：（一）涉及党中央决策部署、国家重大改革和政策调整的；（二）涉及重要法律、法规实施的；（三）涉及人民群众切身利益和社会普遍关注的重大问题的；（四）上级人大及其常委会建议开展专项审查的；（五）发现特定领域的规范性文件可能存在共性问题的；（六）其他需要进行专项审查的情形。
择一事由的触发
-/
def check_3643bcdc3a72_22 : Rule :=
  ⟨"有下列情形之一的，人大常委会可以对相关规范性文件进行专项审查：", .reason, ["涉及党中央决策部署、国家重大改革和政策调整的", "涉及重要法律、法规实施的", "涉及人民群众切身利益和社会普遍关注的重大问题的", "上级人大及其常委会建议开展专项审查的", "发现特定领域的规范性文件可能存在共性问题的", "其他需要进行专项审查的情形"]⟩
theorem rule_3643bcdc3a72_22 (e : Evidence) :
    confirmed check_3643bcdc3a72_22 e = true ↔ e.sameCase = true ∧ e.common check_3643bcdc3a72_22.head = .yes ∧
      (∃ s ∈ check_3643bcdc3a72_22.items, matched check_3643bcdc3a72_22 e s = true) ∧
      (requiresAll check_3643bcdc3a72_22.mode = true → ∀ s ∈ check_3643bcdc3a72_22.items, accounted check_3643bcdc3a72_22 e s = true) :=
  confirmed_iff check_3643bcdc3a72_22 e
set_option maxRecDepth 4096 in
example : tests check_3643bcdc3a72_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十九条（节选）　有下列情形之一的，经原审批机关同意后，编制机关按照原审批程序修改国土空间总体规划：（一）因国家重大战略调整确需修改规划的；（二）因国家重大项目建设确需修改规划的；（三）行政区划调整确需修改规划的；（四）经依法评估确需修改规划的；（五）上级人民政府制定的国土空间规划发生变更，提出修改规划要求的；（六）国土空间规划的审批机关认为应当修改规划的其他情形。
择一事由的触发
-/
def check_2621b1950e60_19 : Rule :=
  ⟨"有下列情形之一的，经原审批机关同意后，编制机关按照原审批程序修改国土空间总体规划：", .reason, ["因国家重大战略调整确需修改规划的", "因国家重大项目建设确需修改规划的", "行政区划调整确需修改规划的", "经依法评估确需修改规划的", "上级人民政府制定的国土空间规划发生变更，提出修改规划要求的", "国土空间规划的审批机关认为应当修改规划的其他情形"]⟩
theorem rule_2621b1950e60_19 (e : Evidence) :
    confirmed check_2621b1950e60_19 e = true ↔ e.sameCase = true ∧ e.common check_2621b1950e60_19.head = .yes ∧
      (∃ s ∈ check_2621b1950e60_19.items, matched check_2621b1950e60_19 e s = true) ∧
      (requiresAll check_2621b1950e60_19.mode = true → ∀ s ∈ check_2621b1950e60_19.items, accounted check_2621b1950e60_19 e s = true) :=
  confirmed_iff check_2621b1950e60_19 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十四条（节选）　规划条件主要包括下列内容：（一）用地位置、用地范围、用地面积；（二）土地用途、容积率、绿地率、建筑密度、建筑高度、建筑退让、道路出入口、风貌管控、停车泊位配建等要求；（三）应当配置的基础设施与公共服务设施；（四）地下空间开发利用要求等。
列举事项的分项归属
-/
def check_2621b1950e60_44 : Rule :=
  ⟨"规划条件主要包括下列内容：", .candidate, ["用地位置、用地范围、用地面积", "土地用途、容积率、绿地率、建筑密度、建筑高度、建筑退让、道路出入口、风貌管控、停车泊位配建等要求", "应当配置的基础设施与公共服务设施", "地下空间开发利用要求等"]⟩
theorem rule_2621b1950e60_44 (e : Evidence) :
    confirmed check_2621b1950e60_44 e = true ↔ e.sameCase = true ∧ e.common check_2621b1950e60_44.head = .yes ∧
      (∃ s ∈ check_2621b1950e60_44.items, matched check_2621b1950e60_44 e s = true) ∧
      (requiresAll check_2621b1950e60_44.mode = true → ∀ s ∈ check_2621b1950e60_44.items, accounted check_2621b1950e60_44 e s = true) :=
  confirmed_iff check_2621b1950e60_44 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第九条（节选）　房地产开发企业申请核定资质等级，应当提交下列文件：（一）资质等级申报表；（二）法定代表人的身份证明和专业技术人员的资格证书及聘用合同；（三）房地产开发项目手册及住宅质量保证书、住宅使用说明书的执行情况报告；（四）已开发经营项目的有关证明材料；（五）国家规定的其他材料。
逐项要求的履行记录
-/
def check_e556c6cd0450_9 : Rule :=
  ⟨"房地产开发企业申请核定资质等级，应当提交下列文件：", .duty, ["资质等级申报表", "法定代表人的身份证明和专业技术人员的资格证书及聘用合同", "房地产开发项目手册及住宅质量保证书、住宅使用说明书的执行情况报告", "已开发经营项目的有关证明材料", "国家规定的其他材料"]⟩
theorem rule_e556c6cd0450_9 (e : Evidence) :
    confirmed check_e556c6cd0450_9 e = true ↔ e.sameCase = true ∧ e.common check_e556c6cd0450_9.head = .yes ∧
      (∃ s ∈ check_e556c6cd0450_9.items, matched check_e556c6cd0450_9 e s = true) ∧
      (requiresAll check_e556c6cd0450_9.mode = true → ∀ s ∈ check_e556c6cd0450_9.items, accounted check_e556c6cd0450_9 e s = true) :=
  confirmed_iff check_e556c6cd0450_9 e
set_option maxRecDepth 4096 in
example : tests check_e556c6cd0450_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十七条（节选）　以出让方式取得土地使用权的，转让房地产时，应当符合下列条件：（一）按照出让合同约定已经支付全部土地使用权出让金，并取得土地使用权证书；（二）按照出让合同约定进行投资开发，属于房屋建设工程的，完成开发投资总额的百分之二十五以上，属于成片开发土地的，形成工业用地或者其他建设用地条件。
逐项要求的履行记录
-/
def check_e556c6cd0450_27 : Rule :=
  ⟨"以出让方式取得土地使用权的，转让房地产时，应当符合下列条件：", .duty, ["按照出让合同约定已经支付全部土地使用权出让金，并取得土地使用权证书", "按照出让合同约定进行投资开发，属于房屋建设工程的，完成开发投资总额的百分之二十五以上，属于成片开发土地的，形成工业用地或者其他建设用地条件"]⟩
theorem rule_e556c6cd0450_27 (e : Evidence) :
    confirmed check_e556c6cd0450_27 e = true ↔ e.sameCase = true ∧ e.common check_e556c6cd0450_27.head = .yes ∧
      (∃ s ∈ check_e556c6cd0450_27.items, matched check_e556c6cd0450_27 e s = true) ∧
      (requiresAll check_e556c6cd0450_27.mode = true → ∀ s ∈ check_e556c6cd0450_27.items, accounted check_e556c6cd0450_27 e s = true) :=
  confirmed_iff check_e556c6cd0450_27 e
set_option maxRecDepth 4096 in
example : tests check_e556c6cd0450_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十二条（节选）　预售商品房，应当符合下列条件：（一）具有企业法人营业执照和房地产开发企业资质证书；（二）已交付全部土地使用权出让金，取得土地使用权证书；（三）持有建设工程规划许可证和施工许可证；（四）按提供的预售商品房计算，投入开发建设的资金达到工程建设总投资的百分之二十五以上，并已确定施工进度和竣工交付日期；（五）已办理预售登记，取得商品房预售许可证。
逐项要求的履行记录
-/
def check_e556c6cd0450_32 : Rule :=
  ⟨"预售商品房，应当符合下列条件：", .duty, ["具有企业法人营业执照和房地产开发企业资质证书", "已交付全部土地使用权出让金，取得土地使用权证书", "持有建设工程规划许可证和施工许可证", "按提供的预售商品房计算，投入开发建设的资金达到工程建设总投资的百分之二十五以上，并已确定施工进度和竣工交付日期", "已办理预售登记，取得商品房预售许可证"]⟩
theorem rule_e556c6cd0450_32 (e : Evidence) :
    confirmed check_e556c6cd0450_32 e = true ↔ e.sameCase = true ∧ e.common check_e556c6cd0450_32.head = .yes ∧
      (∃ s ∈ check_e556c6cd0450_32.items, matched check_e556c6cd0450_32 e s = true) ∧
      (requiresAll check_e556c6cd0450_32.mode = true → ∀ s ∈ check_e556c6cd0450_32.items, accounted check_e556c6cd0450_32 e s = true) :=
  confirmed_iff check_e556c6cd0450_32 e
set_option maxRecDepth 4096 in
example : tests check_e556c6cd0450_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十三条（节选）　现售商品房，应当符合下列条件：（一）具有企业法人营业执照和房地产开发企业资质证书；（二）取得土地使用权证书；（三）持有建设工程规划许可证和施工许可证；（四）已通过竣工验收；（五）配套基础设施和公共设施具备交付使用条件或者已确定施工进度和交付日期；（六）物业管理方案已经落实。
逐项要求的履行记录
-/
def check_e556c6cd0450_33 : Rule :=
  ⟨"现售商品房，应当符合下列条件：", .duty, ["具有企业法人营业执照和房地产开发企业资质证书", "取得土地使用权证书", "持有建设工程规划许可证和施工许可证", "已通过竣工验收", "配套基础设施和公共设施具备交付使用条件或者已确定施工进度和交付日期", "物业管理方案已经落实"]⟩
theorem rule_e556c6cd0450_33 (e : Evidence) :
    confirmed check_e556c6cd0450_33 e = true ↔ e.sameCase = true ∧ e.common check_e556c6cd0450_33.head = .yes ∧
      (∃ s ∈ check_e556c6cd0450_33.items, matched check_e556c6cd0450_33 e s = true) ∧
      (requiresAll check_e556c6cd0450_33.mode = true → ∀ s ∈ check_e556c6cd0450_33.items, accounted check_e556c6cd0450_33 e s = true) :=
  confirmed_iff check_e556c6cd0450_33 e
set_option maxRecDepth 4096 in
example : tests check_e556c6cd0450_33 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第六条（节选）　县级以上人民政府妇女儿童工作委员会负责组织、协调、指导、督促妇女儿童权益保障工作，履行下列职责：（一）组织宣传、贯彻实施妇女权益保障的法律、法规和政策；（二）组织实施妇女发展规划；（三）决定妇女权益保障工作中的重大事项；（四）督促有关部门依法查处侵害妇女合法权益的违法行为；（五）其他需要妇女儿童工作委员会办理的妇女权益保障工作。
职责清单中适用项目的记录
-/
def check_16696bd43dac_6 : Rule :=
  ⟨"县级以上人民政府妇女儿童工作委员会负责组织、协调、指导、督促妇女儿童权益保障工作，履行下列职责：", .role, ["组织宣传、贯彻实施妇女权益保障的法律、法规和政策", "组织实施妇女发展规划", "决定妇女权益保障工作中的重大事项", "督促有关部门依法查处侵害妇女合法权益的违法行为", "其他需要妇女儿童工作委员会办理的妇女权益保障工作"]⟩
theorem rule_16696bd43dac_6 (e : Evidence) :
    confirmed check_16696bd43dac_6 e = true ↔ e.sameCase = true ∧ e.common check_16696bd43dac_6.head = .yes ∧
      (∃ s ∈ check_16696bd43dac_6.items, matched check_16696bd43dac_6 e s = true) ∧
      (requiresAll check_16696bd43dac_6.mode = true → ∀ s ∈ check_16696bd43dac_6.items, accounted check_16696bd43dac_6 e s = true) :=
  confirmed_iff check_16696bd43dac_6 e
set_option maxRecDepth 4096 in
example : tests check_16696bd43dac_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第九条（节选）　村民委员会、居民委员会在乡（镇）人民政府、街道办事处的指导下维护妇女合法权益，履行下列职责：（一）宣传妇女权益保障的法律、法规和政策；（二）协助开展妇女权益保障的相关工作，提出意见和建议；（三）制止、调解、处理本辖区内发生的侵害妇女合法权益的行为，并向乡（镇）人民政府、街道办事处和有关部门、妇女组织报告；（四）法律、法规规定的其他妇女权益保障的职责。
职责清单中适用项目的记录
-/
def check_16696bd43dac_9 : Rule :=
  ⟨"村民委员会、居民委员会在乡（镇）人民政府、街道办事处的指导下维护妇女合法权益，履行下列职责：", .role, ["宣传妇女权益保障的法律、法规和政策", "协助开展妇女权益保障的相关工作，提出意见和建议", "制止、调解、处理本辖区内发生的侵害妇女合法权益的行为，并向乡（镇）人民政府、街道办事处和有关部门、妇女组织报告", "法律、法规规定的其他妇女权益保障的职责"]⟩
theorem rule_16696bd43dac_9 (e : Evidence) :
    confirmed check_16696bd43dac_9 e = true ↔ e.sameCase = true ∧ e.common check_16696bd43dac_9.head = .yes ∧
      (∃ s ∈ check_16696bd43dac_9.items, matched check_16696bd43dac_9 e s = true) ∧
      (requiresAll check_16696bd43dac_9.mode = true → ∀ s ∈ check_16696bd43dac_9.items, accounted check_16696bd43dac_9 e s = true) :=
  confirmed_iff check_16696bd43dac_9 e
set_option maxRecDepth 4096 in
example : tests check_16696bd43dac_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十七条（节选）　禁止实施下列侵害妇女婚姻自主权的行为：（一）父母或者其他监护人强迫未达法定婚龄的女性结婚；（二）包办婚姻、买卖婚姻或者借婚姻索取财物；（三）子女或者其他亲属干涉中老年妇女离婚、再婚以及婚后生活；（四）利用宗教干涉妇女婚姻自主权；（五）宗教团体、宗教教职人员为未办理结婚登记手续的信教妇女举办宗教结婚仪式；（六）法律、法规规定的其他侵害妇女婚姻自主权的行为。
列举禁令的行为命中
-/
def check_16696bd43dac_47 : Rule :=
  ⟨"禁止实施下列侵害妇女婚姻自主权的行为：", .prohibited, ["父母或者其他监护人强迫未达法定婚龄的女性结婚", "包办婚姻、买卖婚姻或者借婚姻索取财物", "子女或者其他亲属干涉中老年妇女离婚、再婚以及婚后生活", "利用宗教干涉妇女婚姻自主权", "宗教团体、宗教教职人员为未办理结婚登记手续的信教妇女举办宗教结婚仪式", "法律、法规规定的其他侵害妇女婚姻自主权的行为"]⟩
theorem rule_16696bd43dac_47 (e : Evidence) :
    confirmed check_16696bd43dac_47 e = true ↔ e.sameCase = true ∧ e.common check_16696bd43dac_47.head = .yes ∧
      (∃ s ∈ check_16696bd43dac_47.items, matched check_16696bd43dac_47 e s = true) ∧
      (requiresAll check_16696bd43dac_47.mode = true → ∀ s ∈ check_16696bd43dac_47.items, accounted check_16696bd43dac_47 e s = true) :=
  confirmed_iff check_16696bd43dac_47 e
set_option maxRecDepth 4096 in
example : tests check_16696bd43dac_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十七条（节选）　宗教教职人员有下列情形之一的，宗教团体应当到县级以上人民政府宗教事务部门办理注销手续，并以适当方式公告：（一）被宗教事务部门依法建议宗教团体取消宗教教职人员资格的；（二）被宗教团体依照本宗教的有关规定取消宗教教职人员资格的；（三）自愿放弃、死亡或者其他原因丧失宗教教职人员资格的。
择一事由的触发
-/
def check_cb084507879e_37 : Rule :=
  ⟨"宗教教职人员有下列情形之一的，宗教团体应当到县级以上人民政府宗教事务部门办理注销手续，并以适当方式公告：", .reason, ["被宗教事务部门依法建议宗教团体取消宗教教职人员资格的", "被宗教团体依照本宗教的有关规定取消宗教教职人员资格的", "自愿放弃、死亡或者其他原因丧失宗教教职人员资格的"]⟩
theorem rule_cb084507879e_37 (e : Evidence) :
    confirmed check_cb084507879e_37 e = true ↔ e.sameCase = true ∧ e.common check_cb084507879e_37.head = .yes ∧
      (∃ s ∈ check_cb084507879e_37.items, matched check_cb084507879e_37 e s = true) ∧
      (requiresAll check_cb084507879e_37.mode = true → ∀ s ∈ check_cb084507879e_37.items, accounted check_cb084507879e_37 e s = true) :=
  confirmed_iff check_cb084507879e_37 e
set_option maxRecDepth 4096 in
example : tests check_cb084507879e_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第九条（节选）　县、不设区的市、市辖区、乡、镇选举委员会的主要任务：（一）在本行政区域内，负责选举法与本细则的宣传和实施，依法解答选举中的有关问题；（二）制定选举工作计划，培训选举工作人员，部署和检查选举工作，编制选举经费的预算和决算；（三）编写选举宣传材料，印制选民登记表、选民证、选票、代表证和有关统计表册；（四）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；（五）按选区进行选民登记、复核，审查选民资格，公布选民名单，发选民证，处理有关选民资格的申诉；（六）汇总各选区提名推荐的代表候选人名单，了解核实并组织介绍代表候选人的情况，根据较多数选民的意见，确定和公布正式候选人名单；（七）规定选举日期，主持或委派人员主持选举，监督选举投票，确定选举是否有效，公布选举结果和当选代表名单；（八）选举工作结束后，向县、不设区的市、市辖区人民代表大会常务委员会作出选举工作报告，并将有关选举文件、表册、印章分别送交本级人民代表大会常务委员会或乡、镇人民代表大会主席团存档。
职责清单中适用项目的记录
-/
def check_da67b11b6fa3_9 : Rule :=
  ⟨"县、不设区的市、市辖区、乡、镇选举委员会的主要任务：", .role, ["在本行政区域内，负责选举法与本细则的宣传和实施，依法解答选举中的有关问题", "制定选举工作计划，培训选举工作人员，部署和检查选举工作，编制选举经费的预算和决算", "编写选举宣传材料，印制选民登记表、选民证、选票、代表证和有关统计表册", "划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额", "按选区进行选民登记、复核，审查选民资格，公布选民名单，发选民证，处理有关选民资格的申诉", "汇总各选区提名推荐的代表候选人名单，了解核实并组织介绍代表候选人的情况，根据较多数选民的意见，确定和公布正式候选人名单", "规定选举日期，主持或委派人员主持选举，监督选举投票，确定选举是否有效，公布选举结果和当选代表名单", "选举工作结束后，向县、不设区的市、市辖区人民代表大会常务委员会作出选举工作报告，并将有关选举文件、表册、印章分别送交本级人民代表大会常务委员会或乡、镇人民代表大会主席团存档"]⟩
theorem rule_da67b11b6fa3_9 (e : Evidence) :
    confirmed check_da67b11b6fa3_9 e = true ↔ e.sameCase = true ∧ e.common check_da67b11b6fa3_9.head = .yes ∧
      (∃ s ∈ check_da67b11b6fa3_9.items, matched check_da67b11b6fa3_9 e s = true) ∧
      (requiresAll check_da67b11b6fa3_9.mode = true → ∀ s ∈ check_da67b11b6fa3_9.items, accounted check_da67b11b6fa3_9 e s = true) :=
  confirmed_iff check_da67b11b6fa3_9 e
set_option maxRecDepth 4096 in
example : tests check_da67b11b6fa3_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十条（节选）　常务委员会对专项工作报告，重点审议下列内容：（一）报告的情况是否客观真实；（二）开展专项工作的情况及成效；（三）工作中存在的问题和原因，特别是常务委员会相关调查研究报告提出的问题；（四）解决问题和改进工作的措施；（五）其他需要重点审议的内容。
列举事项的分项归属
-/
def check_b4591d5a5cb1_20 : Rule :=
  ⟨"常务委员会对专项工作报告，重点审议下列内容：", .candidate, ["报告的情况是否客观真实", "开展专项工作的情况及成效", "工作中存在的问题和原因，特别是常务委员会相关调查研究报告提出的问题", "解决问题和改进工作的措施", "其他需要重点审议的内容"]⟩
theorem rule_b4591d5a5cb1_20 (e : Evidence) :
    confirmed check_b4591d5a5cb1_20 e = true ↔ e.sameCase = true ∧ e.common check_b4591d5a5cb1_20.head = .yes ∧
      (∃ s ∈ check_b4591d5a5cb1_20.items, matched check_b4591d5a5cb1_20 e s = true) ∧
      (requiresAll check_b4591d5a5cb1_20.mode = true → ∀ s ∈ check_b4591d5a5cb1_20.items, accounted check_b4591d5a5cb1_20 e s = true) :=
  confirmed_iff check_b4591d5a5cb1_20 e
set_option maxRecDepth 4096 in
example : tests check_b4591d5a5cb1_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十七条（节选）　常务委员会对国民经济和社会发展五年规划纲要和年度计划执行情况报告，重点审查以下内容：（一）贯彻国家决策部署，落实本级人民代表大会决议情况；（二）主要指标特别是约束性指标完成情况、重点任务和重大工程项目进展情况；（三）国民经济和社会发展计划执行和五年规划纲要实施过程中存在的主要困难、问题；（四）对未达到预期进度的指标和任务应当作出说明和解释；（五）推进国民经济和社会发展的主要措施及落实情况；（六）其他需要重点审查的内容。
列举事项的分项归属
-/
def check_b4591d5a5cb1_27 : Rule :=
  ⟨"常务委员会对国民经济和社会发展五年规划纲要和年度计划执行情况报告，重点审查以下内容：", .candidate, ["贯彻国家决策部署，落实本级人民代表大会决议情况", "主要指标特别是约束性指标完成情况、重点任务和重大工程项目进展情况", "国民经济和社会发展计划执行和五年规划纲要实施过程中存在的主要困难、问题", "对未达到预期进度的指标和任务应当作出说明和解释", "推进国民经济和社会发展的主要措施及落实情况", "其他需要重点审查的内容"]⟩
theorem rule_b4591d5a5cb1_27 (e : Evidence) :
    confirmed check_b4591d5a5cb1_27 e = true ↔ e.sameCase = true ∧ e.common check_b4591d5a5cb1_27.head = .yes ∧
      (∃ s ∈ check_b4591d5a5cb1_27.items, matched check_b4591d5a5cb1_27 e s = true) ∧
      (requiresAll check_b4591d5a5cb1_27.mode = true → ∀ s ∈ check_b4591d5a5cb1_27.items, accounted check_b4591d5a5cb1_27 e s = true) :=
  confirmed_iff check_b4591d5a5cb1_27 e
set_option maxRecDepth 4096 in
example : tests check_b4591d5a5cb1_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十九条（节选）　执法检查报告包括下列内容：（一）对所检查的法律、法规或者相关法律制度实施情况的评价；（二）提出执法中存在的问题和改进执法工作的建议；（三）对有关法律、法规提出修改完善的建议；（四）执法检查组认为应当报告的其他事项。
列举事项的分项归属
-/
def check_b4591d5a5cb1_39 : Rule :=
  ⟨"执法检查报告包括下列内容：", .candidate, ["对所检查的法律、法规或者相关法律制度实施情况的评价", "提出执法中存在的问题和改进执法工作的建议", "对有关法律、法规提出修改完善的建议", "执法检查组认为应当报告的其他事项"]⟩
theorem rule_b4591d5a5cb1_39 (e : Evidence) :
    confirmed check_b4591d5a5cb1_39 e = true ↔ e.sameCase = true ∧ e.common check_b4591d5a5cb1_39.head = .yes ∧
      (∃ s ∈ check_b4591d5a5cb1_39.items, matched check_b4591d5a5cb1_39 e s = true) ∧
      (requiresAll check_b4591d5a5cb1_39.mode = true → ∀ s ∈ check_b4591d5a5cb1_39.items, accounted check_b4591d5a5cb1_39 e s = true) :=
  confirmed_iff check_b4591d5a5cb1_39 e
set_option maxRecDepth 4096 in
example : tests check_b4591d5a5cb1_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第十八条（节选）　居民会议讨论决定下列事项：（一）听取并审议居民委员会的年度工作报告，评议居民委员会成员的工作；（二）制定或者修改居民自治章程、居民公约；（三）本社区公益事业发展规划；（四）其他涉及全体居民利益的重要事项。
列举事项的分项归属
-/
def check_db5c74670888_18 : Rule :=
  ⟨"居民会议讨论决定下列事项：", .candidate, ["听取并审议居民委员会的年度工作报告，评议居民委员会成员的工作", "制定或者修改居民自治章程、居民公约", "本社区公益事业发展规划", "其他涉及全体居民利益的重要事项"]⟩
theorem rule_db5c74670888_18 (e : Evidence) :
    confirmed check_db5c74670888_18 e = true ↔ e.sameCase = true ∧ e.common check_db5c74670888_18.head = .yes ∧
      (∃ s ∈ check_db5c74670888_18.items, matched check_db5c74670888_18 e s = true) ∧
      (requiresAll check_db5c74670888_18.mode = true → ∀ s ∈ check_db5c74670888_18.items, accounted check_db5c74670888_18 e s = true) :=
  confirmed_iff check_db5c74670888_18 e
set_option maxRecDepth 4096 in
example : tests check_db5c74670888_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第十条（节选）　村民小组组长履行下列职责：（一）主持召开村民小组会议；（二）执行村民会议、村民代表会议和村民小组会议的决定、决议；（三）收集并向村民委员会反映本组村民的意见、建议；（四）向本组村民传达村民代表会议作出的有关决定；（五）协助村民委员会办理本村的公共事务和公益事业；（六）完成村民委员会布置的工作任务；（七）办理与本村民小组有关的其他事项。
职责清单中适用项目的记录
-/
def check_9726ff218fbc_10 : Rule :=
  ⟨"村民小组组长履行下列职责：", .role, ["主持召开村民小组会议", "执行村民会议、村民代表会议和村民小组会议的决定、决议", "收集并向村民委员会反映本组村民的意见、建议", "向本组村民传达村民代表会议作出的有关决定", "协助村民委员会办理本村的公共事务和公益事业", "完成村民委员会布置的工作任务", "办理与本村民小组有关的其他事项"]⟩
theorem rule_9726ff218fbc_10 (e : Evidence) :
    confirmed check_9726ff218fbc_10 e = true ↔ e.sameCase = true ∧ e.common check_9726ff218fbc_10.head = .yes ∧
      (∃ s ∈ check_9726ff218fbc_10.items, matched check_9726ff218fbc_10 e s = true) ∧
      (requiresAll check_9726ff218fbc_10.mode = true → ∀ s ∈ check_9726ff218fbc_10.items, accounted check_9726ff218fbc_10 e s = true) :=
  confirmed_iff check_9726ff218fbc_10 e
set_option maxRecDepth 4096 in
example : tests check_9726ff218fbc_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第十五条（节选）　有下列情形之一的，推选户或者村民小组可以更换村民代表：（一）村民小组或者三分之一以上推选户要求更换的；（二）户口迁出、不在本村长期居住等不能正常履行职责的；（三）主动辞职的；（四）无故不履行职责或者无正当理由连续三次不参加村民代表会议的。
择一事由的触发
-/
def check_9726ff218fbc_15 : Rule :=
  ⟨"有下列情形之一的，推选户或者村民小组可以更换村民代表：", .reason, ["村民小组或者三分之一以上推选户要求更换的", "户口迁出、不在本村长期居住等不能正常履行职责的", "主动辞职的", "无故不履行职责或者无正当理由连续三次不参加村民代表会议的"]⟩
theorem rule_9726ff218fbc_15 (e : Evidence) :
    confirmed check_9726ff218fbc_15 e = true ↔ e.sameCase = true ∧ e.common check_9726ff218fbc_15.head = .yes ∧
      (∃ s ∈ check_9726ff218fbc_15.items, matched check_9726ff218fbc_15 e s = true) ∧
      (requiresAll check_9726ff218fbc_15.mode = true → ∀ s ∈ check_9726ff218fbc_15.items, accounted check_9726ff218fbc_15 e s = true) :=
  confirmed_iff check_9726ff218fbc_15 e
set_option maxRecDepth 4096 in
example : tests check_9726ff218fbc_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十六条（节选）　取用地下水、建设地源热泵工程需要凿井的，应当符合下列条件：（一）符合水资源开发利用规划；（二）具有符合凿井技术规范的施工方案；（三）具有土地使用权证明文件；（四）法律、法规规定应当具备的其他条件。
逐项要求的履行记录
-/
def check_0422c44dafe8_26 : Rule :=
  ⟨"取用地下水、建设地源热泵工程需要凿井的，应当符合下列条件：", .duty, ["符合水资源开发利用规划", "具有符合凿井技术规范的施工方案", "具有土地使用权证明文件", "法律、法规规定应当具备的其他条件"]⟩
theorem rule_0422c44dafe8_26 (e : Evidence) :
    confirmed check_0422c44dafe8_26 e = true ↔ e.sameCase = true ∧ e.common check_0422c44dafe8_26.head = .yes ∧
      (∃ s ∈ check_0422c44dafe8_26.items, matched check_0422c44dafe8_26 e s = true) ∧
      (requiresAll check_0422c44dafe8_26.mode = true → ∀ s ∈ check_0422c44dafe8_26.items, accounted check_0422c44dafe8_26 e s = true) :=
  confirmed_iff check_0422c44dafe8_26 e
set_option maxRecDepth 4096 in
example : tests check_0422c44dafe8_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十一条（节选）　禁止下列用能行为：（一）新建、扩建不符合强制性节能标准的项目；（二）将不符合强制性节能标准的项目，投入生产使用；（三）生产、进口、销售不符合强制性能源效率标准的用能产品和设备；（四）使用国家明令淘汰的用能设备和生产工艺;（五）其他用能过高，严重浪费能源的行为。
列举禁令的行为命中
-/
def check_cc38368cd389_11 : Rule :=
  ⟨"禁止下列用能行为：", .prohibited, ["新建、扩建不符合强制性节能标准的项目", "将不符合强制性节能标准的项目，投入生产使用", "生产、进口、销售不符合强制性能源效率标准的用能产品和设备", "使用国家明令淘汰的用能设备和生产工艺", "其他用能过高，严重浪费能源的行为"]⟩
theorem rule_cc38368cd389_11 (e : Evidence) :
    confirmed check_cc38368cd389_11 e = true ↔ e.sameCase = true ∧ e.common check_cc38368cd389_11.head = .yes ∧
      (∃ s ∈ check_cc38368cd389_11.items, matched check_cc38368cd389_11 e s = true) ∧
      (requiresAll check_cc38368cd389_11.mode = true → ∀ s ∈ check_cc38368cd389_11.items, accounted check_cc38368cd389_11 e s = true) :=
  confirmed_iff check_cc38368cd389_11 e
set_option maxRecDepth 4096 in
example : tests check_cc38368cd389_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十条（节选）　自治区重点用能单位，不得有下列情形：（一）无正当理由，未完成上年度节能目标的；（二）能源计量数据、统计数据错误的；（三）能源利用效率低于同行业平均水平的；（四）节能管理制度不健全、节能措施不落实、能源利用效率低的其他情形。
列举禁令的行为命中
-/
def check_cc38368cd389_30 : Rule :=
  ⟨"自治区重点用能单位，不得有下列情形：", .prohibited, ["无正当理由，未完成上年度节能目标的", "能源计量数据、统计数据错误的", "能源利用效率低于同行业平均水平的", "节能管理制度不健全、节能措施不落实、能源利用效率低的其他情形"]⟩
theorem rule_cc38368cd389_30 (e : Evidence) :
    confirmed check_cc38368cd389_30 e = true ↔ e.sameCase = true ∧ e.common check_cc38368cd389_30.head = .yes ∧
      (∃ s ∈ check_cc38368cd389_30.items, matched check_cc38368cd389_30 e s = true) ∧
      (requiresAll check_cc38368cd389_30.mode = true → ∀ s ∈ check_cc38368cd389_30.items, accounted check_cc38368cd389_30 e s = true) :=
  confirmed_iff check_cc38368cd389_30 e
set_option maxRecDepth 4096 in
example : tests check_cc38368cd389_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十二条（节选）　有下列情形之一，影响集会、游行、示威顺利进行或严重影响交通秩序和社会秩序的，主管机关在决定许可时或决定许可后，可以变更原申请举行集会、游行、示威的时间、地点和路线，并及时通知其负责人：（一）在繁华路段、交通高峰时间内举行集会、游行、示威的；（二）集会、游行、示威的地点、路线、人数与申请不相符的；（三）申请举行集会、游行、示威的地点，或途经路线在同一时间内，有重要外事活动、大型体育比赛或其他重大活动的；（四）申请举行集会、游行、示威的地点和途经路线正在发生险情的；（五）影响集会、游行、示威顺利进行或严重影响交通秩序和社会秩序的其他情况。
择一事由的触发
-/
def check_a9b58b671801_12 : Rule :=
  ⟨"有下列情形之一，影响集会、游行、示威顺利进行或严重影响交通秩序和社会秩序的，主管机关在决定许可时或决定许可后，可以变更原申请举行集会、游行、示威的时间、地点和路线，并及时通知其负责人：", .reason, ["在繁华路段、交通高峰时间内举行集会、游行、示威的", "集会、游行、示威的地点、路线、人数与申请不相符的", "申请举行集会、游行、示威的地点，或途经路线在同一时间内，有重要外事活动、大型体育比赛或其他重大活动的", "申请举行集会、游行、示威的地点和途经路线正在发生险情的", "影响集会、游行、示威顺利进行或严重影响交通秩序和社会秩序的其他情况"]⟩
theorem rule_a9b58b671801_12 (e : Evidence) :
    confirmed check_a9b58b671801_12 e = true ↔ e.sameCase = true ∧ e.common check_a9b58b671801_12.head = .yes ∧
      (∃ s ∈ check_a9b58b671801_12.items, matched check_a9b58b671801_12 e s = true) ∧
      (requiresAll check_a9b58b671801_12.mode = true → ∀ s ∈ check_a9b58b671801_12.items, accounted check_a9b58b671801_12 e s = true) :=
  confirmed_iff check_a9b58b671801_12 e
set_option maxRecDepth 4096 in
example : tests check_a9b58b671801_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第十六条（节选）　家庭服务合同包括以下内容：（一）家庭服务经营者和家庭服务消费者的名称、姓名、住所和联系方式；（二）家庭服务人员的条件；（三）服务地点、方式和期限；（四）服务内容；（五）服务费用及其支付方式；（六）违约责任；（七）争议解决方式；（八）双方约定的其他事项。
列举事项的分项归属
-/
def check_0a83b2fe9373_16 : Rule :=
  ⟨"家庭服务合同包括以下内容：", .candidate, ["家庭服务经营者和家庭服务消费者的名称、姓名、住所和联系方式", "家庭服务人员的条件", "服务地点、方式和期限", "服务内容", "服务费用及其支付方式", "违约责任", "争议解决方式", "双方约定的其他事项"]⟩
theorem rule_0a83b2fe9373_16 (e : Evidence) :
    confirmed check_0a83b2fe9373_16 e = true ↔ e.sameCase = true ∧ e.common check_0a83b2fe9373_16.head = .yes ∧
      (∃ s ∈ check_0a83b2fe9373_16.items, matched check_0a83b2fe9373_16 e s = true) ∧
      (requiresAll check_0a83b2fe9373_16.mode = true → ∀ s ∈ check_0a83b2fe9373_16.items, accounted check_0a83b2fe9373_16 e s = true) :=
  confirmed_iff check_0a83b2fe9373_16 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十条（节选）　家庭服务消费者有下列情形之一的，家庭服务经营者可以解除家庭服务合同：（一）未按约定支付服务费用，经催告后在合理期限内仍不支付的；（二）与家庭服务人员恶意串通，损害家庭服务经营者合法权益的；（三）隐瞒相关信息，可能对家庭服务人员或者家庭服务经营者造成损害的；（四）要求家庭服务人员实施违法活动的；（五）不能提供合同约定的工作条件，服务过程中可能对家庭服务人员人身造成损害的；（六）不尊重家庭服务人员民族风俗习惯的。
择一事由的触发
-/
def check_0a83b2fe9373_20 : Rule :=
  ⟨"家庭服务消费者有下列情形之一的，家庭服务经营者可以解除家庭服务合同：", .reason, ["未按约定支付服务费用，经催告后在合理期限内仍不支付的", "与家庭服务人员恶意串通，损害家庭服务经营者合法权益的", "隐瞒相关信息，可能对家庭服务人员或者家庭服务经营者造成损害的", "要求家庭服务人员实施违法活动的", "不能提供合同约定的工作条件，服务过程中可能对家庭服务人员人身造成损害的", "不尊重家庭服务人员民族风俗习惯的"]⟩
theorem rule_0a83b2fe9373_20 (e : Evidence) :
    confirmed check_0a83b2fe9373_20 e = true ↔ e.sameCase = true ∧ e.common check_0a83b2fe9373_20.head = .yes ∧
      (∃ s ∈ check_0a83b2fe9373_20.items, matched check_0a83b2fe9373_20 e s = true) ∧
      (requiresAll check_0a83b2fe9373_20.mode = true → ∀ s ∈ check_0a83b2fe9373_20.items, accounted check_0a83b2fe9373_20 e s = true) :=
  confirmed_iff check_0a83b2fe9373_20 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十四条（节选）　应聘家庭服务人员应当提供下列资料：（一）本人身份证明；（二）身体健康证明；（三）家庭服务培训合格证明。
逐项要求的履行记录
-/
def check_0a83b2fe9373_24 : Rule :=
  ⟨"应聘家庭服务人员应当提供下列资料：", .duty, ["本人身份证明", "身体健康证明", "家庭服务培训合格证明"]⟩
theorem rule_0a83b2fe9373_24 (e : Evidence) :
    confirmed check_0a83b2fe9373_24 e = true ↔ e.sameCase = true ∧ e.common check_0a83b2fe9373_24.head = .yes ∧
      (∃ s ∈ check_0a83b2fe9373_24.items, matched check_0a83b2fe9373_24 e s = true) ∧
      (requiresAll check_0a83b2fe9373_24.mode = true → ∀ s ∈ check_0a83b2fe9373_24.items, accounted check_0a83b2fe9373_24 e s = true) :=
  confirmed_iff check_0a83b2fe9373_24 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十七条（节选）　家庭服务消费者有下列情形之一的，家庭服务人员有权拒绝服务：（一）强迫家庭服务人员提供家庭服务合同约定以外服务的；（二）虐待家庭服务人员的；（三）损害家庭服务人员人格尊严的；（四）不尊重家庭服务人员民族风俗习惯的；（五）要求家庭服务人员实施违法行为的。
择一事由的触发
-/
def check_0a83b2fe9373_27 : Rule :=
  ⟨"家庭服务消费者有下列情形之一的，家庭服务人员有权拒绝服务：", .reason, ["强迫家庭服务人员提供家庭服务合同约定以外服务的", "虐待家庭服务人员的", "损害家庭服务人员人格尊严的", "不尊重家庭服务人员民族风俗习惯的", "要求家庭服务人员实施违法行为的"]⟩
theorem rule_0a83b2fe9373_27 (e : Evidence) :
    confirmed check_0a83b2fe9373_27 e = true ↔ e.sameCase = true ∧ e.common check_0a83b2fe9373_27.head = .yes ∧
      (∃ s ∈ check_0a83b2fe9373_27.items, matched check_0a83b2fe9373_27 e s = true) ∧
      (requiresAll check_0a83b2fe9373_27.mode = true → ∀ s ∈ check_0a83b2fe9373_27.items, accounted check_0a83b2fe9373_27 e s = true) :=
  confirmed_iff check_0a83b2fe9373_27 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十一条（节选）　家庭服务经营者有下列情形之一的，家庭服务消费者有权解除家庭服务合同：（一）未按规定安排持有健康证明的家庭服务人员工作的；（二）未按合同约定提供服务，经催告后在合理期限内仍不提供的；（三）指派的家庭服务人员有违法行为的；（四）指派的家庭服务人员提供服务时，造成家庭服务消费者人身损害或者财产损失的。
择一事由的触发
-/
def check_0a83b2fe9373_31 : Rule :=
  ⟨"家庭服务经营者有下列情形之一的，家庭服务消费者有权解除家庭服务合同：", .reason, ["未按规定安排持有健康证明的家庭服务人员工作的", "未按合同约定提供服务，经催告后在合理期限内仍不提供的", "指派的家庭服务人员有违法行为的", "指派的家庭服务人员提供服务时，造成家庭服务消费者人身损害或者财产损失的"]⟩
theorem rule_0a83b2fe9373_31 (e : Evidence) :
    confirmed check_0a83b2fe9373_31 e = true ↔ e.sameCase = true ∧ e.common check_0a83b2fe9373_31.head = .yes ∧
      (∃ s ∈ check_0a83b2fe9373_31.items, matched check_0a83b2fe9373_31 e s = true) ∧
      (requiresAll check_0a83b2fe9373_31.mode = true → ∀ s ∈ check_0a83b2fe9373_31.items, accounted check_0a83b2fe9373_31 e s = true) :=
  confirmed_iff check_0a83b2fe9373_31 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十二条（节选）　家庭服务人员有下列情形之一的，家庭服务消费者可以要求家庭服务经营者更换家庭服务人员：（一）不符合家庭服务合同约定条件的；（二）不履行家庭服务合同约定义务的；（三）不尊重家庭服务消费者民族风俗习惯的。
择一事由的触发
-/
def check_0a83b2fe9373_32 : Rule :=
  ⟨"家庭服务人员有下列情形之一的，家庭服务消费者可以要求家庭服务经营者更换家庭服务人员：", .reason, ["不符合家庭服务合同约定条件的", "不履行家庭服务合同约定义务的", "不尊重家庭服务消费者民族风俗习惯的"]⟩
theorem rule_0a83b2fe9373_32 (e : Evidence) :
    confirmed check_0a83b2fe9373_32 e = true ↔ e.sameCase = true ∧ e.common check_0a83b2fe9373_32.head = .yes ∧
      (∃ s ∈ check_0a83b2fe9373_32.items, matched check_0a83b2fe9373_32 e s = true) ∧
      (requiresAll check_0a83b2fe9373_32.mode = true → ∀ s ∈ check_0a83b2fe9373_32.items, accounted check_0a83b2fe9373_32 e s = true) :=
  confirmed_iff check_0a83b2fe9373_32 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十九条（节选）　人力资源和社会保障部门依法对家庭服务经营者下列事项进行监督检查：（一）劳动合同的订立和履行情况；（二）支付劳动合同约定的劳动报酬和执行最低工资标准的情况；（三）办理各项社会保险登记和缴纳社会保险费用的情况；（四）家庭服务人员从业培训的情况。
列举事项的分项归属
-/
def check_0a83b2fe9373_39 : Rule :=
  ⟨"人力资源和社会保障部门依法对家庭服务经营者下列事项进行监督检查：", .candidate, ["劳动合同的订立和履行情况", "支付劳动合同约定的劳动报酬和执行最低工资标准的情况", "办理各项社会保险登记和缴纳社会保险费用的情况", "家庭服务人员从业培训的情况"]⟩
theorem rule_0a83b2fe9373_39 (e : Evidence) :
    confirmed check_0a83b2fe9373_39 e = true ↔ e.sameCase = true ∧ e.common check_0a83b2fe9373_39.head = .yes ∧
      (∃ s ∈ check_0a83b2fe9373_39.items, matched check_0a83b2fe9373_39 e s = true) ∧
      (requiresAll check_0a83b2fe9373_39.mode = true → ∀ s ∈ check_0a83b2fe9373_39.items, accounted check_0a83b2fe9373_39 e s = true) :=
  confirmed_iff check_0a83b2fe9373_39 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十九条（节选）　禁止对岩画实施下列行为：（一）盗窃、哄抢、私分或者非法侵占岩画；（二）买卖岩画；（三）脱膜复制岩画；（四）擅自拓印岩画；（五）挖掘、撬砸、刻划、涂污岩画；（六）其他危害岩画的行为。
列举禁令的行为命中
-/
def check_67b64eb1b442_19 : Rule :=
  ⟨"禁止对岩画实施下列行为：", .prohibited, ["盗窃、哄抢、私分或者非法侵占岩画", "买卖岩画", "脱膜复制岩画", "擅自拓印岩画", "挖掘、撬砸、刻划、涂污岩画", "其他危害岩画的行为"]⟩
theorem rule_67b64eb1b442_19 (e : Evidence) :
    confirmed check_67b64eb1b442_19 e = true ↔ e.sameCase = true ∧ e.common check_67b64eb1b442_19.head = .yes ∧
      (∃ s ∈ check_67b64eb1b442_19.items, matched check_67b64eb1b442_19 e s = true) ∧
      (requiresAll check_67b64eb1b442_19.mode = true → ∀ s ∈ check_67b64eb1b442_19.items, accounted check_67b64eb1b442_19 e s = true) :=
  confirmed_iff check_67b64eb1b442_19 e
set_option maxRecDepth 4096 in
example : tests check_67b64eb1b442_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十六条（节选）　建筑工程勘察、设计发包，应当具备下列条件：（一）有经过审批机关批准的工程建设项目任务书和经核准用地范围的图纸和文件；（二）具备勘察、设计所需的基础资料和说明书；（三）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_270a545e5fe5_16 : Rule :=
  ⟨"建筑工程勘察、设计发包，应当具备下列条件：", .duty, ["有经过审批机关批准的工程建设项目任务书和经核准用地范围的图纸和文件", "具备勘察、设计所需的基础资料和说明书", "法律、法规规定的其他条件"]⟩
theorem rule_270a545e5fe5_16 (e : Evidence) :
    confirmed check_270a545e5fe5_16 e = true ↔ e.sameCase = true ∧ e.common check_270a545e5fe5_16.head = .yes ∧
      (∃ s ∈ check_270a545e5fe5_16.items, matched check_270a545e5fe5_16 e s = true) ∧
      (requiresAll check_270a545e5fe5_16.mode = true → ∀ s ∈ check_270a545e5fe5_16.items, accounted check_270a545e5fe5_16 e s = true) :=
  confirmed_iff check_270a545e5fe5_16 e
set_option maxRecDepth 4096 in
example : tests check_270a545e5fe5_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十七条（节选）　建筑工程施工的发包，应当具备下列条件：（一）建设资金已落实；（二）具备工程施工需要、符合有关规定的技术资料和图纸；（三）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_270a545e5fe5_17 : Rule :=
  ⟨"建筑工程施工的发包，应当具备下列条件：", .duty, ["建设资金已落实", "具备工程施工需要、符合有关规定的技术资料和图纸", "法律、法规规定的其他条件"]⟩
theorem rule_270a545e5fe5_17 (e : Evidence) :
    confirmed check_270a545e5fe5_17 e = true ↔ e.sameCase = true ∧ e.common check_270a545e5fe5_17.head = .yes ∧
      (∃ s ∈ check_270a545e5fe5_17.items, matched check_270a545e5fe5_17 e s = true) ∧
      (requiresAll check_270a545e5fe5_17.mode = true → ∀ s ∈ check_270a545e5fe5_17.items, accounted check_270a545e5fe5_17 e s = true) :=
  confirmed_iff check_270a545e5fe5_17 e
set_option maxRecDepth 4096 in
example : tests check_270a545e5fe5_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十八条（节选）　建筑工程招标发包，应当按下列程序进行：（一）确定招标机构；（二）编制招标文件；（三）发布招标公告或发出招标邀请书；（四）组织投标单位踏勘现场，并对招标文件答疑；（五）开标并评审投标文件；（六）确定中标单位。
分项程序中的适用步骤记录
-/
def check_270a545e5fe5_18 : Rule :=
  ⟨"建筑工程招标发包，应当按下列程序进行：", .procedure, ["确定招标机构", "编制招标文件", "发布招标公告或发出招标邀请书", "组织投标单位踏勘现场，并对招标文件答疑", "开标并评审投标文件", "确定中标单位"]⟩
theorem rule_270a545e5fe5_18 (e : Evidence) :
    confirmed check_270a545e5fe5_18 e = true ↔ e.sameCase = true ∧ e.common check_270a545e5fe5_18.head = .yes ∧
      (∃ s ∈ check_270a545e5fe5_18.items, matched check_270a545e5fe5_18 e s = true) ∧
      (requiresAll check_270a545e5fe5_18.mode = true → ∀ s ∈ check_270a545e5fe5_18.items, accounted check_270a545e5fe5_18 e s = true) :=
  confirmed_iff check_270a545e5fe5_18 e
set_option maxRecDepth 4096 in
example : tests check_270a545e5fe5_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第五条（节选）　建设工程造价依据是指用来计算、合理确定和有效控制建设工程造价的标准，包括下列内容：（一）估算指标、概算指标；（二）概算定额、预算定额及费用定额；（三）工期定额和劳动定额；（四）人工、材料（设备）与施工机械台班价格；（五）工程量清单计价规范；（六）国家和自治区规定的其他造价依据。
列举事项的分项归属
-/
def check_dc8ed44634e3_5 : Rule :=
  ⟨"建设工程造价依据是指用来计算、合理确定和有效控制建设工程造价的标准，包括下列内容：", .candidate, ["估算指标、概算指标", "概算定额、预算定额及费用定额", "工期定额和劳动定额", "人工、材料（设备）与施工机械台班价格", "工程量清单计价规范", "国家和自治区规定的其他造价依据"]⟩
theorem rule_dc8ed44634e3_5 (e : Evidence) :
    confirmed check_dc8ed44634e3_5 e = true ↔ e.sameCase = true ∧ e.common check_dc8ed44634e3_5.head = .yes ∧
      (∃ s ∈ check_dc8ed44634e3_5.items, matched check_dc8ed44634e3_5 e s = true) ∧
      (requiresAll check_dc8ed44634e3_5.mode = true → ∀ s ∈ check_dc8ed44634e3_5.items, accounted check_dc8ed44634e3_5 e s = true) :=
  confirmed_iff check_dc8ed44634e3_5 e
set_option maxRecDepth 4096 in
example : tests check_dc8ed44634e3_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第六条（节选）　制定建设工程造价依据，应当遵守下列规定：（一）估算指标、概算指标、概算定额，由自治区建设行政主管部门会同发展和改革、财政等行政主管部门制定；（二）建设工程预算定额及费用定额、工期定额、劳动定额，人工、材料（设备）与施工机械台班价格、工程造价指标指数，由自治区建设行政主管部门制定；（三）交通、水利等行政主管部门，应当会同建设、发展和改革等行政管理部门编制地方性专业工程补充定额。
逐项要求的履行记录
-/
def check_dc8ed44634e3_6 : Rule :=
  ⟨"制定建设工程造价依据，应当遵守下列规定：", .duty, ["估算指标、概算指标、概算定额，由自治区建设行政主管部门会同发展和改革、财政等行政主管部门制定", "建设工程预算定额及费用定额、工期定额、劳动定额，人工、材料（设备）与施工机械台班价格、工程造价指标指数，由自治区建设行政主管部门制定", "交通、水利等行政主管部门，应当会同建设、发展和改革等行政管理部门编制地方性专业工程补充定额"]⟩
theorem rule_dc8ed44634e3_6 (e : Evidence) :
    confirmed check_dc8ed44634e3_6 e = true ↔ e.sameCase = true ∧ e.common check_dc8ed44634e3_6.head = .yes ∧
      (∃ s ∈ check_dc8ed44634e3_6.items, matched check_dc8ed44634e3_6 e s = true) ∧
      (requiresAll check_dc8ed44634e3_6.mode = true → ∀ s ∈ check_dc8ed44634e3_6.items, accounted check_dc8ed44634e3_6 e s = true) :=
  confirmed_iff check_dc8ed44634e3_6 e
set_option maxRecDepth 4096 in
example : tests check_dc8ed44634e3_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十九条（节选）　建设工程造价咨询企业从事建设工程造价咨询业务，不得有下列行为：（一）恶意压低收费、以给予回扣谋取私利等方式进行不正当竞争；（二）与发包人、承包人串通、弄虚作假，恶意提高或者压低建设工程造价；（三）对同一招标事项，同时接受招标人和投标人委托，提供建设工程造价咨询业务；（四）法律、行政法规禁止的其他行为。
列举禁令的行为命中
-/
def check_dc8ed44634e3_29 : Rule :=
  ⟨"建设工程造价咨询企业从事建设工程造价咨询业务，不得有下列行为：", .prohibited, ["恶意压低收费、以给予回扣谋取私利等方式进行不正当竞争", "与发包人、承包人串通、弄虚作假，恶意提高或者压低建设工程造价", "对同一招标事项，同时接受招标人和投标人委托，提供建设工程造价咨询业务", "法律、行政法规禁止的其他行为"]⟩
theorem rule_dc8ed44634e3_29 (e : Evidence) :
    confirmed check_dc8ed44634e3_29 e = true ↔ e.sameCase = true ∧ e.common check_dc8ed44634e3_29.head = .yes ∧
      (∃ s ∈ check_dc8ed44634e3_29.items, matched check_dc8ed44634e3_29 e s = true) ∧
      (requiresAll check_dc8ed44634e3_29.mode = true → ∀ s ∈ check_dc8ed44634e3_29.items, accounted check_dc8ed44634e3_29 e s = true) :=
  confirmed_iff check_dc8ed44634e3_29 e
set_option maxRecDepth 4096 in
example : tests check_dc8ed44634e3_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十条（节选）　注册造价工程师从事建设工程造价咨询业务，不得有下列行为：（一）泄露标底、实施商业贿赂或者谋取合同约定费用以外的其他利益；（二）签署虚假记载、误导性陈述的建设工程造价成果文件；（三）以个人名义承接建设工程造价业务；（四）允许他人以自己的名义从事建设工程造价业务；（五）同时在两个或者两个以上企业执业；（六）涂改、倒卖、出租、出借或者以其他形式非法转让资格证书或者执业印章；（七）不按照建设工程造价依据计算工程造价；（八）法律、行政法规禁止的其他行为。
列举禁令的行为命中
-/
def check_dc8ed44634e3_30 : Rule :=
  ⟨"注册造价工程师从事建设工程造价咨询业务，不得有下列行为：", .prohibited, ["泄露标底、实施商业贿赂或者谋取合同约定费用以外的其他利益", "签署虚假记载、误导性陈述的建设工程造价成果文件", "以个人名义承接建设工程造价业务", "允许他人以自己的名义从事建设工程造价业务", "同时在两个或者两个以上企业执业", "涂改、倒卖、出租、出借或者以其他形式非法转让资格证书或者执业印章", "不按照建设工程造价依据计算工程造价", "法律、行政法规禁止的其他行为"]⟩
theorem rule_dc8ed44634e3_30 (e : Evidence) :
    confirmed check_dc8ed44634e3_30 e = true ↔ e.sameCase = true ∧ e.common check_dc8ed44634e3_30.head = .yes ∧
      (∃ s ∈ check_dc8ed44634e3_30.items, matched check_dc8ed44634e3_30 e s = true) ∧
      (requiresAll check_dc8ed44634e3_30.mode = true → ∀ s ∈ check_dc8ed44634e3_30.items, accounted check_dc8ed44634e3_30 e s = true) :=
  confirmed_iff check_dc8ed44634e3_30 e
set_option maxRecDepth 4096 in
example : tests check_dc8ed44634e3_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十四条（节选）　鼓励依法开展下列有利于引黄古灌区遗产保护、传承黄河文明、弘扬黄河文化的活动：（一）举办放水、交接水等传统灌溉文化活动；（二）开发、推广引黄古灌区遗产特色旅游产品和项目；（三）建设与引黄古灌区遗产保护相关的博物馆、展览馆、公园、参观游览区等；（四）其他有利于引黄古灌区遗产保护、传承黄河文明、弘扬黄河文化的活动。
列举事项的分项归属
-/
def check_12ea20c4d814_24 : Rule :=
  ⟨"鼓励依法开展下列有利于引黄古灌区遗产保护、传承黄河文明、弘扬黄河文化的活动：", .candidate, ["举办放水、交接水等传统灌溉文化活动", "开发、推广引黄古灌区遗产特色旅游产品和项目", "建设与引黄古灌区遗产保护相关的博物馆、展览馆、公园、参观游览区等", "其他有利于引黄古灌区遗产保护、传承黄河文明、弘扬黄河文化的活动"]⟩
theorem rule_12ea20c4d814_24 (e : Evidence) :
    confirmed check_12ea20c4d814_24 e = true ↔ e.sameCase = true ∧ e.common check_12ea20c4d814_24.head = .yes ∧
      (∃ s ∈ check_12ea20c4d814_24.items, matched check_12ea20c4d814_24 e s = true) ∧
      (requiresAll check_12ea20c4d814_24.mode = true → ∀ s ∈ check_12ea20c4d814_24.items, accounted check_12ea20c4d814_24 e s = true) :=
  confirmed_iff check_12ea20c4d814_24 e
set_option maxRecDepth 4096 in
example : tests check_12ea20c4d814_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十条（节选）　慈善组织应当遵守下列规定：（一）建立健全内部治理结构，明确决策、执行、监督等方面的职责权限；（二）执行国家统一的会计制度，依法进行会计核算，接受政府有关部门的监督管理；（三）依法建立健全项目管理、信息公开等内部管理制度；（四）每年向民政部门报送上一年度工作报告和财务会计报告；（五）法律、法规和慈善组织章程规定的其他事项。
逐项要求的履行记录
-/
def check_7d1cdf90eea6_10 : Rule :=
  ⟨"慈善组织应当遵守下列规定：", .duty, ["建立健全内部治理结构，明确决策、执行、监督等方面的职责权限", "执行国家统一的会计制度，依法进行会计核算，接受政府有关部门的监督管理", "依法建立健全项目管理、信息公开等内部管理制度", "每年向民政部门报送上一年度工作报告和财务会计报告", "法律、法规和慈善组织章程规定的其他事项"]⟩
theorem rule_7d1cdf90eea6_10 (e : Evidence) :
    confirmed check_7d1cdf90eea6_10 e = true ↔ e.sameCase = true ∧ e.common check_7d1cdf90eea6_10.head = .yes ∧
      (∃ s ∈ check_7d1cdf90eea6_10.items, matched check_7d1cdf90eea6_10 e s = true) ∧
      (requiresAll check_7d1cdf90eea6_10.mode = true → ∀ s ∈ check_7d1cdf90eea6_10.items, accounted check_7d1cdf90eea6_10 e s = true) :=
  confirmed_iff check_7d1cdf90eea6_10 e
set_option maxRecDepth 4096 in
example : tests check_7d1cdf90eea6_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十五条（节选）　慈善组织受委托对社区慈善组织的财产和项目进行管理，应当遵守下列规定：（一）对社区慈善组织的财产独立记账；（二）评估社区慈善组织实施的慈善项目，并及时拨付慈善资金；（三）向捐赠人开具由财政部门统一监（印）制的捐赠票据。
逐项要求的履行记录
-/
def check_7d1cdf90eea6_35 : Rule :=
  ⟨"慈善组织受委托对社区慈善组织的财产和项目进行管理，应当遵守下列规定：", .duty, ["对社区慈善组织的财产独立记账", "评估社区慈善组织实施的慈善项目，并及时拨付慈善资金", "向捐赠人开具由财政部门统一监（印）制的捐赠票据"]⟩
theorem rule_7d1cdf90eea6_35 (e : Evidence) :
    confirmed check_7d1cdf90eea6_35 e = true ↔ e.sameCase = true ∧ e.common check_7d1cdf90eea6_35.head = .yes ∧
      (∃ s ∈ check_7d1cdf90eea6_35.items, matched check_7d1cdf90eea6_35 e s = true) ∧
      (requiresAll check_7d1cdf90eea6_35.mode = true → ∀ s ∈ check_7d1cdf90eea6_35.items, accounted check_7d1cdf90eea6_35 e s = true) :=
  confirmed_iff check_7d1cdf90eea6_35 e
set_option maxRecDepth 4096 in
example : tests check_7d1cdf90eea6_35 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第八条（节选）　选举工作指导小组履行下列职责：（一）宣传贯彻有关法律、法规；（二）具体部署、指导和监督选举工作，引导村民依法进行选举；（三）制定选举工作方案，规范选举文书、选票样式，并报上一级人民政府民政部门备案；（四）培训选举工作人员；（五）受理有关选举的申诉、检举和控告；（六）做好有关选举的信访工作；（七）指导、协助村民委员会完成工作移交；（八）指导建立、健全选举工作档案。
职责清单中适用项目的记录
-/
def check_03e8974e4416_8 : Rule :=
  ⟨"选举工作指导小组履行下列职责：", .role, ["宣传贯彻有关法律、法规", "具体部署、指导和监督选举工作，引导村民依法进行选举", "制定选举工作方案，规范选举文书、选票样式，并报上一级人民政府民政部门备案", "培训选举工作人员", "受理有关选举的申诉、检举和控告", "做好有关选举的信访工作", "指导、协助村民委员会完成工作移交", "指导建立、健全选举工作档案"]⟩
theorem rule_03e8974e4416_8 (e : Evidence) :
    confirmed check_03e8974e4416_8 e = true ↔ e.sameCase = true ∧ e.common check_03e8974e4416_8.head = .yes ∧
      (∃ s ∈ check_03e8974e4416_8.items, matched check_03e8974e4416_8 e s = true) ∧
      (requiresAll check_03e8974e4416_8.mode = true → ∀ s ∈ check_03e8974e4416_8.items, accounted check_03e8974e4416_8 e s = true) :=
  confirmed_iff check_03e8974e4416_8 e
set_option maxRecDepth 4096 in
example : tests check_03e8974e4416_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十条（节选）　村民选举委员会履行下列职责：（一）宣传贯彻有关村民委员会选举工作的法律、法规和政策；（二）拟订选举工作方案，经村民会议或者村民代表会议讨论通过，报乡、镇村民委员会选举工作指导小组备案后公布实施；（三）组织提名、推选和培训选举工作人员；（四）组织村民登记，审查村民资格，公布村民、委托人和受委托人名单；（五）组织提名候选人，公布正式候选人名单，介绍候选人情况，组织候选人与村民见面、交流；（六）接受竞选报名，公布竞选人名单，组织竞选演讲；（七）组织投票选举，公布选举结果；（八）建立选举工作档案；（九）主持村民委员会工作移交；（十）承办选举工作中的其他事项。
职责清单中适用项目的记录
-/
def check_03e8974e4416_10 : Rule :=
  ⟨"村民选举委员会履行下列职责：", .role, ["宣传贯彻有关村民委员会选举工作的法律、法规和政策", "拟订选举工作方案，经村民会议或者村民代表会议讨论通过，报乡、镇村民委员会选举工作指导小组备案后公布实施", "组织提名、推选和培训选举工作人员", "组织村民登记，审查村民资格，公布村民、委托人和受委托人名单", "组织提名候选人，公布正式候选人名单，介绍候选人情况，组织候选人与村民见面、交流", "接受竞选报名，公布竞选人名单，组织竞选演讲", "组织投票选举，公布选举结果", "建立选举工作档案", "主持村民委员会工作移交", "承办选举工作中的其他事项"]⟩
theorem rule_03e8974e4416_10 (e : Evidence) :
    confirmed check_03e8974e4416_10 e = true ↔ e.sameCase = true ∧ e.common check_03e8974e4416_10.head = .yes ∧
      (∃ s ∈ check_03e8974e4416_10.items, matched check_03e8974e4416_10 e s = true) ∧
      (requiresAll check_03e8974e4416_10.mode = true → ∀ s ∈ check_03e8974e4416_10.items, accounted check_03e8974e4416_10 e s = true) :=
  confirmed_iff check_03e8974e4416_10 e
set_option maxRecDepth 4096 in
example : tests check_03e8974e4416_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十一条（节选）　村民选举委员会成员有下列情形之一的，其职务自行终止：（一）被提名为村民委员会成员候选人并且本人接受提名，或者自荐参选的；（二）在选举期间无正当理由两次不参加村民选举委员会会议的。
择一事由的触发
-/
def check_03e8974e4416_11 : Rule :=
  ⟨"村民选举委员会成员有下列情形之一的，其职务自行终止：", .reason, ["被提名为村民委员会成员候选人并且本人接受提名，或者自荐参选的", "在选举期间无正当理由两次不参加村民选举委员会会议的"]⟩
theorem rule_03e8974e4416_11 (e : Evidence) :
    confirmed check_03e8974e4416_11 e = true ↔ e.sameCase = true ∧ e.common check_03e8974e4416_11.head = .yes ∧
      (∃ s ∈ check_03e8974e4416_11.items, matched check_03e8974e4416_11 e s = true) ∧
      (requiresAll check_03e8974e4416_11.mode = true → ∀ s ∈ check_03e8974e4416_11.items, accounted check_03e8974e4416_11 e s = true) :=
  confirmed_iff check_03e8974e4416_11 e
set_option maxRecDepth 4096 in
example : tests check_03e8974e4416_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十八条（节选）　村民委员会成员候选人一般具备下列条件：（一）遵守宪法、法律、法规和国家政策；（二）品行良好，作风正派，办事公道；（三）工作认真负责，热心为村民服务，有带领群众共同致富的愿望和能力；（四）身体健康；（五）有一定文化水平和工作能力。
列举事项的分项归属
-/
def check_03e8974e4416_18 : Rule :=
  ⟨"村民委员会成员候选人一般具备下列条件：", .candidate, ["遵守宪法、法律、法规和国家政策", "品行良好，作风正派，办事公道", "工作认真负责，热心为村民服务，有带领群众共同致富的愿望和能力", "身体健康", "有一定文化水平和工作能力"]⟩
theorem rule_03e8974e4416_18 (e : Evidence) :
    confirmed check_03e8974e4416_18 e = true ↔ e.sameCase = true ∧ e.common check_03e8974e4416_18.head = .yes ∧
      (∃ s ∈ check_03e8974e4416_18.items, matched check_03e8974e4416_18 e s = true) ∧
      (requiresAll check_03e8974e4416_18.mode = true → ∀ s ∈ check_03e8974e4416_18.items, accounted check_03e8974e4416_18 e s = true) :=
  confirmed_iff check_03e8974e4416_18 e
set_option maxRecDepth 4096 in
example : tests check_03e8974e4416_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十九条（节选）　村民委员会成员有以下情形之一的，应当予以罢免：（一）以权谋私的；（二）违反法律法规政策规定计划外生育的；（三）无正当理由连续二个月或者一年内累计三个月以上不参加村民委员会工作的；（四）有其他不认真履行职责的情况的。
择一事由的触发
-/
def check_03e8974e4416_39 : Rule :=
  ⟨"村民委员会成员有以下情形之一的，应当予以罢免：", .reason, ["以权谋私的", "违反法律法规政策规定计划外生育的", "无正当理由连续二个月或者一年内累计三个月以上不参加村民委员会工作的", "有其他不认真履行职责的情况的"]⟩
theorem rule_03e8974e4416_39 (e : Evidence) :
    confirmed check_03e8974e4416_39 e = true ↔ e.sameCase = true ∧ e.common check_03e8974e4416_39.head = .yes ∧
      (∃ s ∈ check_03e8974e4416_39.items, matched check_03e8974e4416_39 e s = true) ∧
      (requiresAll check_03e8974e4416_39.mode = true → ∀ s ∈ check_03e8974e4416_39.items, accounted check_03e8974e4416_39 e s = true) :=
  confirmed_iff check_03e8974e4416_39 e
set_option maxRecDepth 4096 in
example : tests check_03e8974e4416_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第七条（节选）　县级以上档案主管部门负责本行政区域内的档案工作，履行下列职责：（一）贯彻执行有关法律、法规和国家有关方针政策；（二）制定本行政区域档案事业发展规划和档案工作制度规范，并组织实施；（三）监督、指导本行政区域档案工作，对有关法律、法规和国家有关方针政策的实施情况进行监督检查，依法查处档案违法行为；（四）组织、指导本行政区域档案理论与科学技术研究、档案信息化建设、档案宣传教育、档案工作人员培训；（五）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_ebb54f093d10_7 : Rule :=
  ⟨"县级以上档案主管部门负责本行政区域内的档案工作，履行下列职责：", .role, ["贯彻执行有关法律、法规和国家有关方针政策", "制定本行政区域档案事业发展规划和档案工作制度规范，并组织实施", "监督、指导本行政区域档案工作，对有关法律、法规和国家有关方针政策的实施情况进行监督检查，依法查处档案违法行为", "组织、指导本行政区域档案理论与科学技术研究、档案信息化建设、档案宣传教育、档案工作人员培训", "法律、法规规定的其他职责"]⟩
theorem rule_ebb54f093d10_7 (e : Evidence) :
    confirmed check_ebb54f093d10_7 e = true ↔ e.sameCase = true ∧ e.common check_ebb54f093d10_7.head = .yes ∧
      (∃ s ∈ check_ebb54f093d10_7.items, matched check_ebb54f093d10_7 e s = true) ∧
      (requiresAll check_ebb54f093d10_7.mode = true → ∀ s ∈ check_ebb54f093d10_7.items, accounted check_ebb54f093d10_7 e s = true) :=
  confirmed_iff check_ebb54f093d10_7 e
set_option maxRecDepth 4096 in
example : tests check_ebb54f093d10_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十五条（节选）　有下列情形之一的，法律援助机构应当作出终止法律援助的决定：（一）受援人以欺骗或者其他不正当手段获得法律援助；（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据；（三）受援人利用法律援助从事违法活动；（四）受援人的经济状况发生变化，不再符合法律援助条件；（五）案件终止审理或者已经被撤销；（六）受援人自行委托律师或者其他代理人；（七）受援人有正当理由要求终止法律援助；（八）法律法规规定的其他情形。
择一事由的触发
-/
def check_35eb53f3edd1_25 : Rule :=
  ⟨"有下列情形之一的，法律援助机构应当作出终止法律援助的决定：", .reason, ["受援人以欺骗或者其他不正当手段获得法律援助", "受援人故意隐瞒与案件有关的重要事实或者提供虚假证据", "受援人利用法律援助从事违法活动", "受援人的经济状况发生变化，不再符合法律援助条件", "案件终止审理或者已经被撤销", "受援人自行委托律师或者其他代理人", "受援人有正当理由要求终止法律援助", "法律法规规定的其他情形"]⟩
theorem rule_35eb53f3edd1_25 (e : Evidence) :
    confirmed check_35eb53f3edd1_25 e = true ↔ e.sameCase = true ∧ e.common check_35eb53f3edd1_25.head = .yes ∧
      (∃ s ∈ check_35eb53f3edd1_25.items, matched check_35eb53f3edd1_25 e s = true) ∧
      (requiresAll check_35eb53f3edd1_25.mode = true → ∀ s ∈ check_35eb53f3edd1_25.items, accounted check_35eb53f3edd1_25 e s = true) :=
  confirmed_iff check_35eb53f3edd1_25 e
set_option maxRecDepth 4096 in
example : tests check_35eb53f3edd1_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十八条（节选）　燃气经营企业不得有下列行为：（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；（五）在不具备安全条件的场所储存燃气；（六）要求燃气用户购买其指定的产品或者接受其提供的服务；（七）冒用其他企业名称或者标识从事燃气经营、服务活动；（八）向不具备安全条件的场所供气；（九）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_31dd8a21a374_18 : Rule :=
  ⟨"燃气经营企业不得有下列行为：", .prohibited, ["拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气", "倒卖、抵押、出租、出借、转让、涂改燃气经营许可证", "未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业", "向未取得燃气经营许可证的单位或者个人提供用于经营的燃气", "在不具备安全条件的场所储存燃气", "要求燃气用户购买其指定的产品或者接受其提供的服务", "冒用其他企业名称或者标识从事燃气经营、服务活动", "向不具备安全条件的场所供气", "法律、法规禁止的其他行为"]⟩
theorem rule_31dd8a21a374_18 (e : Evidence) :
    confirmed check_31dd8a21a374_18 e = true ↔ e.sameCase = true ∧ e.common check_31dd8a21a374_18.head = .yes ∧
      (∃ s ∈ check_31dd8a21a374_18.items, matched check_31dd8a21a374_18 e s = true) ∧
      (requiresAll check_31dd8a21a374_18.mode = true → ∀ s ∈ check_31dd8a21a374_18.items, accounted check_31dd8a21a374_18 e s = true) :=
  confirmed_iff check_31dd8a21a374_18 e
set_option maxRecDepth 4096 in
example : tests check_31dd8a21a374_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十三条（节选）　倡导公民养成文明健康绿色环保的生活方式，遵守下列公共卫生文明行为:（一）爱护公共环境，不随地吐痰，不乱扔垃圾；（二）文明用餐，自觉保持勤洗手、分餐公筷等卫生习惯；(三)保持膳食营养均衡，饮食少油、少盐、少糖；(四)呼吸道有不适症状时佩戴口罩，咳嗽、打喷嚏应当遮掩口鼻；(五)在非禁止吸烟场所吸烟时合理避开他人；(六)选择步行、骑行、公共交通工具等绿色出行方式；(七)使用环保用品，减少使用一次性用品；(八)其他维护公共卫生的文明行为。
列举事项的分项归属
-/
def check_7927c0488fde_33 : Rule :=
  ⟨"倡导公民养成文明健康绿色环保的生活方式，遵守下列公共卫生文明行为:", .candidate, ["爱护公共环境，不随地吐痰，不乱扔垃圾", "文明用餐，自觉保持勤洗手、分餐公筷等卫生习惯", "保持膳食营养均衡，饮食少油、少盐、少糖", "呼吸道有不适症状时佩戴口罩，咳嗽、打喷嚏应当遮掩口鼻", "在非禁止吸烟场所吸烟时合理避开他人", "选择步行、骑行、公共交通工具等绿色出行方式", "使用环保用品，减少使用一次性用品", "其他维护公共卫生的文明行为"]⟩
theorem rule_7927c0488fde_33 (e : Evidence) :
    confirmed check_7927c0488fde_33 e = true ↔ e.sameCase = true ∧ e.common check_7927c0488fde_33.head = .yes ∧
      (∃ s ∈ check_7927c0488fde_33.items, matched check_7927c0488fde_33 e s = true) ∧
      (requiresAll check_7927c0488fde_33.mode = true → ∀ s ∈ check_7927c0488fde_33.items, accounted check_7927c0488fde_33 e s = true) :=
  confirmed_iff check_7927c0488fde_33 e
set_option maxRecDepth 4096 in
example : tests check_7927c0488fde_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第六条（节选）　物业服务用房的配置应当符合下列规定：（一）建筑面积在五万平方米以内的，按不低于建筑总面积的千分之四配置，最少不低于一百二十平方米；（二）建筑面积超过五万平方米的，除按照五万平方米的千分之四配置外，超过部分按不低于千分之二的标准配置；（三）位于地面以上一至二层，具备基本装修和水、暖、电、采光、通风等功能，可直接投入使用。
逐项要求的履行记录
-/
def check_165598f092ac_6 : Rule :=
  ⟨"物业服务用房的配置应当符合下列规定：", .duty, ["建筑面积在五万平方米以内的，按不低于建筑总面积的千分之四配置，最少不低于一百二十平方米", "建筑面积超过五万平方米的，除按照五万平方米的千分之四配置外，超过部分按不低于千分之二的标准配置", "位于地面以上一至二层，具备基本装修和水、暖、电、采光、通风等功能，可直接投入使用"]⟩
theorem rule_165598f092ac_6 (e : Evidence) :
    confirmed check_165598f092ac_6 e = true ↔ e.sameCase = true ∧ e.common check_165598f092ac_6.head = .yes ∧
      (∃ s ∈ check_165598f092ac_6.items, matched check_165598f092ac_6 e s = true) ∧
      (requiresAll check_165598f092ac_6.mode = true → ∀ s ∈ check_165598f092ac_6.items, accounted check_165598f092ac_6 e s = true) :=
  confirmed_iff check_165598f092ac_6 e
set_option maxRecDepth 4096 in
example : tests check_165598f092ac_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十六条（节选）　业主大会履行下列职责：（一）制定和修改业主大会议事规则及管理规约；（二）选举业主委员会或者更换业主委员会成员；（三）监督业主委员会工作，听取业主委员会的工作报告，改变或者撤销业主委员会不适当的决定；（四）选聘、解聘物业服务企业；（五）筹集和使用物业专项维修资金；（六）决定改建、重建建筑物及其附属设施；（七）决定物业管理区域内的其他物业管理事项。
职责清单中适用项目的记录
-/
def check_165598f092ac_16 : Rule :=
  ⟨"业主大会履行下列职责：", .role, ["制定和修改业主大会议事规则及管理规约", "选举业主委员会或者更换业主委员会成员", "监督业主委员会工作，听取业主委员会的工作报告，改变或者撤销业主委员会不适当的决定", "选聘、解聘物业服务企业", "筹集和使用物业专项维修资金", "决定改建、重建建筑物及其附属设施", "决定物业管理区域内的其他物业管理事项"]⟩
theorem rule_165598f092ac_16 (e : Evidence) :
    confirmed check_165598f092ac_16 e = true ↔ e.sameCase = true ∧ e.common check_165598f092ac_16.head = .yes ∧
      (∃ s ∈ check_165598f092ac_16.items, matched check_165598f092ac_16 e s = true) ∧
      (requiresAll check_165598f092ac_16.mode = true → ∀ s ∈ check_165598f092ac_16.items, accounted check_165598f092ac_16 e s = true) :=
  confirmed_iff check_165598f092ac_16 e
set_option maxRecDepth 4096 in
example : tests check_165598f092ac_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十一条（节选）　物业服务合同应当包括下列事项：（一）物业管理区域范围以及基本情况；（二）物业共用部位、共用设施设备的使用、管理和维护；（三）物业服务用房的配置、使用、维修和管理；（四）公共绿化的维护，以及公共区域的环境卫生、安全等秩序维护；（五）车辆的停放管理；（六）物业服务质量标准；（七）物业服务费用收取标准和方式；（八）物业档案资料的保管；（九）物业服务合同期限；（十）双方的权利义务；（十一）违约责任；（十二）物业服务合同终止、解除条件；（十三）其他事项。
逐项要求的履行记录
-/
def check_165598f092ac_21 : Rule :=
  ⟨"物业服务合同应当包括下列事项：", .duty, ["物业管理区域范围以及基本情况", "物业共用部位、共用设施设备的使用、管理和维护", "物业服务用房的配置、使用、维修和管理", "公共绿化的维护，以及公共区域的环境卫生、安全等秩序维护", "车辆的停放管理", "物业服务质量标准", "物业服务费用收取标准和方式", "物业档案资料的保管", "物业服务合同期限", "双方的权利义务", "违约责任", "物业服务合同终止、解除条件", "其他事项"]⟩
theorem rule_165598f092ac_21 (e : Evidence) :
    confirmed check_165598f092ac_21 e = true ↔ e.sameCase = true ∧ e.common check_165598f092ac_21.head = .yes ∧
      (∃ s ∈ check_165598f092ac_21.items, matched check_165598f092ac_21 e s = true) ∧
      (requiresAll check_165598f092ac_21.mode = true → ∀ s ∈ check_165598f092ac_21.items, accounted check_165598f092ac_21 e s = true) :=
  confirmed_iff check_165598f092ac_21 e
set_option maxRecDepth 4096 in
example : tests check_165598f092ac_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十八条（节选）　禁止实施下列危害电力设施建设的行为：（一）非法侵占电力设施建设项目用地；（二）涂改、移动、损毁或者拔除电力设施建设的测量标桩和标志；（三）破坏、封堵电力设施建设施工道路，截断施工水源、电源，或者聚众干扰、阻挠电力设施建设的正常进行。
列举禁令的行为命中
-/
def check_cde6c0e0527e_18 : Rule :=
  ⟨"禁止实施下列危害电力设施建设的行为：", .prohibited, ["非法侵占电力设施建设项目用地", "涂改、移动、损毁或者拔除电力设施建设的测量标桩和标志", "破坏、封堵电力设施建设施工道路，截断施工水源、电源，或者聚众干扰、阻挠电力设施建设的正常进行"]⟩
theorem rule_cde6c0e0527e_18 (e : Evidence) :
    confirmed check_cde6c0e0527e_18 e = true ↔ e.sameCase = true ∧ e.common check_cde6c0e0527e_18.head = .yes ∧
      (∃ s ∈ check_cde6c0e0527e_18.items, matched check_cde6c0e0527e_18 e s = true) ∧
      (requiresAll check_cde6c0e0527e_18.mode = true → ∀ s ∈ check_cde6c0e0527e_18.items, accounted check_cde6c0e0527e_18 e s = true) :=
  confirmed_iff check_cde6c0e0527e_18 e
set_option maxRecDepth 4096 in
example : tests check_cde6c0e0527e_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十五条（节选）　经县级以上人民政府电力管理部门批准，采取安全措施后，方可进行下列行为：（一）在架空电力线路或者电力电缆线路保护区内进行农田水利基本建设工程以及打桩、钻探、开挖等作业；（二）起重、挖桩等长臂机械进入架空电力线路保护区进行施工；（三）超过4米高度的车辆、机械和物体，其最高点与架空电力线路的距离小于相应电压等级的安全距离通过架空电力线路；（四）擅自在电力电缆保护区内进行其他作业。
列举事项的分项归属
-/
def check_cde6c0e0527e_35 : Rule :=
  ⟨"经县级以上人民政府电力管理部门批准，采取安全措施后，方可进行下列行为：", .candidate, ["在架空电力线路或者电力电缆线路保护区内进行农田水利基本建设工程以及打桩、钻探、开挖等作业", "起重、挖桩等长臂机械进入架空电力线路保护区进行施工", "超过4米高度的车辆、机械和物体，其最高点与架空电力线路的距离小于相应电压等级的安全距离通过架空电力线路", "擅自在电力电缆保护区内进行其他作业"]⟩
theorem rule_cde6c0e0527e_35 (e : Evidence) :
    confirmed check_cde6c0e0527e_35 e = true ↔ e.sameCase = true ∧ e.common check_cde6c0e0527e_35.head = .yes ∧
      (∃ s ∈ check_cde6c0e0527e_35.items, matched check_cde6c0e0527e_35 e s = true) ∧
      (requiresAll check_cde6c0e0527e_35.mode = true → ∀ s ∈ check_cde6c0e0527e_35.items, accounted check_cde6c0e0527e_35 e s = true) :=
  confirmed_iff check_cde6c0e0527e_35 e
set_option maxRecDepth 4096 in
example : tests check_cde6c0e0527e_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第六条（节选）　禁止实施下列拼装、改装、加装行为：（一）拼装电动自行车；（二）拆除或者改变电动自行车的限速装置；（三）改装电动机、照明装置、喇叭等原厂电气配件；（四）更换不符合相关标准的蓄电池、电动机，加装蓄电池、改装蓄电池槽盒；（五）加装伞具、车篷等改变外形结构影响驾驶安全的装置；（六）其他影响电动自行车安全使用的行为。
列举禁令的行为命中
-/
def check_780393bb079a_6 : Rule :=
  ⟨"禁止实施下列拼装、改装、加装行为：", .prohibited, ["拼装电动自行车", "拆除或者改变电动自行车的限速装置", "改装电动机、照明装置、喇叭等原厂电气配件", "更换不符合相关标准的蓄电池、电动机，加装蓄电池、改装蓄电池槽盒", "加装伞具、车篷等改变外形结构影响驾驶安全的装置", "其他影响电动自行车安全使用的行为"]⟩
theorem rule_780393bb079a_6 (e : Evidence) :
    confirmed check_780393bb079a_6 e = true ↔ e.sameCase = true ∧ e.common check_780393bb079a_6.head = .yes ∧
      (∃ s ∈ check_780393bb079a_6.items, matched check_780393bb079a_6 e s = true) ∧
      (requiresAll check_780393bb079a_6.mode = true → ∀ s ∈ check_780393bb079a_6.items, accounted check_780393bb079a_6 e s = true) :=
  confirmed_iff check_780393bb079a_6 e
set_option maxRecDepth 4096 in
example : tests check_780393bb079a_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第六条（节选）　审计机关对社会保障资金审计的内容包括：（一）社会保障资金预算执行和决算情况；（二）社会保障资金征收情况；（三）社会保障资金管理和使用情况；（四）社会保障资金义务缴纳人缴纳社会保障资金情况；（五）其他与社会保障资金有关的财政收支和财务收支情况。
列举事项的分项归属
-/
def check_4cfc2a16b61d_6 : Rule :=
  ⟨"审计机关对社会保障资金审计的内容包括：", .candidate, ["社会保障资金预算执行和决算情况", "社会保障资金征收情况", "社会保障资金管理和使用情况", "社会保障资金义务缴纳人缴纳社会保障资金情况", "其他与社会保障资金有关的财政收支和财务收支情况"]⟩
theorem rule_4cfc2a16b61d_6 (e : Evidence) :
    confirmed check_4cfc2a16b61d_6 e = true ↔ e.sameCase = true ∧ e.common check_4cfc2a16b61d_6.head = .yes ∧
      (∃ s ∈ check_4cfc2a16b61d_6.items, matched check_4cfc2a16b61d_6 e s = true) ∧
      (requiresAll check_4cfc2a16b61d_6.mode = true → ∀ s ∈ check_4cfc2a16b61d_6.items, accounted check_4cfc2a16b61d_6 e s = true) :=
  confirmed_iff check_4cfc2a16b61d_6 e
set_option maxRecDepth 4096 in
example : tests check_4cfc2a16b61d_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十条（节选）　禁牧区域内的草原、林地所有人和使用人应当遵守下列规定：（一）遵守草原、林地保护的法律、法规，履行合同约定的管护义务；（二）巡逻管护；（三）建设、改良和培育草原、林地；（四）制止放牧和破坏围栏设施等行为，并及时报告当地乡（镇）人民政府或者农牧、林业主管部门。
逐项要求的履行记录
-/
def check_bc0cb4762cbd_10 : Rule :=
  ⟨"禁牧区域内的草原、林地所有人和使用人应当遵守下列规定：", .duty, ["遵守草原、林地保护的法律、法规，履行合同约定的管护义务", "巡逻管护", "建设、改良和培育草原、林地", "制止放牧和破坏围栏设施等行为，并及时报告当地乡（镇）人民政府或者农牧、林业主管部门"]⟩
theorem rule_bc0cb4762cbd_10 (e : Evidence) :
    confirmed check_bc0cb4762cbd_10 e = true ↔ e.sameCase = true ∧ e.common check_bc0cb4762cbd_10.head = .yes ∧
      (∃ s ∈ check_bc0cb4762cbd_10.items, matched check_bc0cb4762cbd_10 e s = true) ∧
      (requiresAll check_bc0cb4762cbd_10.mode = true → ∀ s ∈ check_bc0cb4762cbd_10.items, accounted check_bc0cb4762cbd_10 e s = true) :=
  confirmed_iff check_bc0cb4762cbd_10 e
set_option maxRecDepth 4096 in
example : tests check_bc0cb4762cbd_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十二条（节选）　编制节水规划应当遵循以下原则：（一）突出重点、兼顾一般、全面推进、注重效益；（二）先进技术与常规技术相结合，强制节水与效益引导相结合，工程措施与非工程措施相结合，常规水与非常规水相结合；（三）本区域与行业关系相协调，社会经济与节水关系相协调，节水规划与水资源综合规划相协调。
逐项要求的履行记录
-/
def check_fb7cbc8ec7c5_12 : Rule :=
  ⟨"编制节水规划应当遵循以下原则：", .duty, ["突出重点、兼顾一般、全面推进、注重效益", "先进技术与常规技术相结合，强制节水与效益引导相结合，工程措施与非工程措施相结合，常规水与非常规水相结合", "本区域与行业关系相协调，社会经济与节水关系相协调，节水规划与水资源综合规划相协调"]⟩
theorem rule_fb7cbc8ec7c5_12 (e : Evidence) :
    confirmed check_fb7cbc8ec7c5_12 e = true ↔ e.sameCase = true ∧ e.common check_fb7cbc8ec7c5_12.head = .yes ∧
      (∃ s ∈ check_fb7cbc8ec7c5_12.items, matched check_fb7cbc8ec7c5_12 e s = true) ∧
      (requiresAll check_fb7cbc8ec7c5_12.mode = true → ∀ s ∈ check_fb7cbc8ec7c5_12.items, accounted check_fb7cbc8ec7c5_12 e s = true) :=
  confirmed_iff check_fb7cbc8ec7c5_12 e
set_option maxRecDepth 4096 in
example : tests check_fb7cbc8ec7c5_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十六条（节选）　授权委托书应当载明下列事项：（一）委托人姓名（法人或者其他组织的名称、法定代表人或者主要负责人的姓名、职务）、被委托人姓名、性别、职业、工作单位及地址等；（二）委托事项、权限及委托期限；（三）委托日期及委托人、被委托人签名、盖章。
逐项要求的履行记录
-/
def check_df8f935d28cb_16 : Rule :=
  ⟨"授权委托书应当载明下列事项：", .duty, ["委托人姓名（法人或者其他组织的名称、法定代表人或者主要负责人的姓名、职务）、被委托人姓名、性别、职业、工作单位及地址等", "委托事项、权限及委托期限", "委托日期及委托人、被委托人签名、盖章"]⟩
theorem rule_df8f935d28cb_16 (e : Evidence) :
    confirmed check_df8f935d28cb_16 e = true ↔ e.sameCase = true ∧ e.common check_df8f935d28cb_16.head = .yes ∧
      (∃ s ∈ check_df8f935d28cb_16.items, matched check_df8f935d28cb_16 e s = true) ∧
      (requiresAll check_df8f935d28cb_16.mode = true → ∀ s ∈ check_df8f935d28cb_16.items, accounted check_df8f935d28cb_16 e s = true) :=
  confirmed_iff check_df8f935d28cb_16 e
set_option maxRecDepth 4096 in
example : tests check_df8f935d28cb_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十五条（节选）　符合下列情形之一的，属于重大、疑难、复杂案件：（一）涉及国家利益、重大社会公共利益的；（二）涉及群体性纠纷或者社会关注度较高的；（三）涉及新业态、新领域、新类型行政争议，案情复杂的；（四）被申请人定案证据疑点较多，当事人对案件主要事实分歧较大的；（五）法律关系复杂的；（六）行政复议机构认为重大、疑难、复杂的其他案件。
择一事由的触发
-/
def check_df8f935d28cb_35 : Rule :=
  ⟨"符合下列情形之一的，属于重大、疑难、复杂案件：", .reason, ["涉及国家利益、重大社会公共利益的", "涉及群体性纠纷或者社会关注度较高的", "涉及新业态、新领域、新类型行政争议，案情复杂的", "被申请人定案证据疑点较多，当事人对案件主要事实分歧较大的", "法律关系复杂的", "行政复议机构认为重大、疑难、复杂的其他案件"]⟩
theorem rule_df8f935d28cb_35 (e : Evidence) :
    confirmed check_df8f935d28cb_35 e = true ↔ e.sameCase = true ∧ e.common check_df8f935d28cb_35.head = .yes ∧
      (∃ s ∈ check_df8f935d28cb_35.items, matched check_df8f935d28cb_35 e s = true) ∧
      (requiresAll check_df8f935d28cb_35.mode = true → ∀ s ∈ check_df8f935d28cb_35.items, accounted check_df8f935d28cb_35 e s = true) :=
  confirmed_iff check_df8f935d28cb_35 e
set_option maxRecDepth 4096 in
example : tests check_df8f935d28cb_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十七条（节选）　被申请人的书面答复应当载明下列内容：（一）被申请人的名称、地址及法定代表人姓名、职务等；（二）被申请人作出行政行为依据的事实、证据及法律依据；（三）对申请人的行政复议请求、事实和理由的答复和举证；（四）作出答复的时间、被申请人的印章。
逐项要求的履行记录
-/
def check_df8f935d28cb_37 : Rule :=
  ⟨"被申请人的书面答复应当载明下列内容：", .duty, ["被申请人的名称、地址及法定代表人姓名、职务等", "被申请人作出行政行为依据的事实、证据及法律依据", "对申请人的行政复议请求、事实和理由的答复和举证", "作出答复的时间、被申请人的印章"]⟩
theorem rule_df8f935d28cb_37 (e : Evidence) :
    confirmed check_df8f935d28cb_37 e = true ↔ e.sameCase = true ∧ e.common check_df8f935d28cb_37.head = .yes ∧
      (∃ s ∈ check_df8f935d28cb_37.items, matched check_df8f935d28cb_37 e s = true) ∧
      (requiresAll check_df8f935d28cb_37.mode = true → ∀ s ∈ check_df8f935d28cb_37.items, accounted check_df8f935d28cb_37 e s = true) :=
  confirmed_iff check_df8f935d28cb_37 e
set_option maxRecDepth 4096 in
example : tests check_df8f935d28cb_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第十条（节选）　财政部门实施监督，可以行使下列职权：（一）要求被监督对象以及与被监督对象有经济业务往来的单位和个人，提供与监督事项有关的资料；（二）调取、查阅、复制与监督事项有关的资料;（三）经财政部门负责人批准，对可能灭失或者以后难以取得的证据，可以先行登记保存，并在七日内作出处理决定；（四）经财政部门负责人批准，凭查询存款通知书，向金融机构查询被监督对象的单位存款；（五）对财政违法行为，责令停止；拒不执行的，暂停拨付与财政违法行为直接有关的款项；已经拨付的，责令暂停使用；（六）法律、法规规定的其他财政监督职权。
列举事项的分项归属
-/
def check_19302e142b0f_10 : Rule :=
  ⟨"财政部门实施监督，可以行使下列职权：", .candidate, ["要求被监督对象以及与被监督对象有经济业务往来的单位和个人，提供与监督事项有关的资料", "调取、查阅、复制与监督事项有关的资料", "经财政部门负责人批准，对可能灭失或者以后难以取得的证据，可以先行登记保存，并在七日内作出处理决定", "经财政部门负责人批准，凭查询存款通知书，向金融机构查询被监督对象的单位存款", "对财政违法行为，责令停止；拒不执行的，暂停拨付与财政违法行为直接有关的款项；已经拨付的，责令暂停使用", "法律、法规规定的其他财政监督职权"]⟩
theorem rule_19302e142b0f_10 (e : Evidence) :
    confirmed check_19302e142b0f_10 e = true ↔ e.sameCase = true ∧ e.common check_19302e142b0f_10.head = .yes ∧
      (∃ s ∈ check_19302e142b0f_10.items, matched check_19302e142b0f_10 e s = true) ∧
      (requiresAll check_19302e142b0f_10.mode = true → ∀ s ∈ check_19302e142b0f_10.items, accounted check_19302e142b0f_10 e s = true) :=
  confirmed_iff check_19302e142b0f_10 e
set_option maxRecDepth 4096 in
example : tests check_19302e142b0f_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十九条（节选）　产区内加工酿酒葡萄、生产葡萄酒，禁止下列行为：（一）使用不符合食品安全标准的酿酒葡萄做原料；（二）违反规定使用食品添加剂以及食品相关产品；（三）掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品；（四）伪造产品生产记录、产地、年份，伪造或者冒用他人厂名、厂址；（五）伪造或者冒用认证标志等质量标志；（六）法律、法规规定的其他禁止行为。
列举禁令的行为命中
-/
def check_c53e3c463fea_29 : Rule :=
  ⟨"产区内加工酿酒葡萄、生产葡萄酒，禁止下列行为：", .prohibited, ["使用不符合食品安全标准的酿酒葡萄做原料", "违反规定使用食品添加剂以及食品相关产品", "掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品", "伪造产品生产记录、产地、年份，伪造或者冒用他人厂名、厂址", "伪造或者冒用认证标志等质量标志", "法律、法规规定的其他禁止行为"]⟩
theorem rule_c53e3c463fea_29 (e : Evidence) :
    confirmed check_c53e3c463fea_29 e = true ↔ e.sameCase = true ∧ e.common check_c53e3c463fea_29.head = .yes ∧
      (∃ s ∈ check_c53e3c463fea_29.items, matched check_c53e3c463fea_29 e s = true) ∧
      (requiresAll check_c53e3c463fea_29.mode = true → ∀ s ∈ check_c53e3c463fea_29.items, accounted check_c53e3c463fea_29 e s = true) :=
  confirmed_iff check_c53e3c463fea_29 e
set_option maxRecDepth 4096 in
example : tests check_c53e3c463fea_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十五条（节选）　任何单位和个人不得有下列行为：（一）未经许可擅自使用地理标志保护产品专用标志、地理标志证明商标或者擅自标注贺兰山东麓酿酒葡萄、贺兰山东麓葡萄酒产地；（二）擅自扩大地理标志保护产品专用标志、地理标志证明商标确定的使用范围；（三）伪造、买卖、出租、出借或者擅自转让地理标志保护产品专用标志、地理标志证明商标；（四）擅自改变地理标志保护产品专用标志、地理标志证明商标的表述方式、字体、图案或者颜色等，对公众产生误导；（五）其他侵犯贺兰山东麓酿酒葡萄、贺兰山东麓葡萄酒知识产权的行为。
列举禁令的行为命中
-/
def check_c53e3c463fea_35 : Rule :=
  ⟨"任何单位和个人不得有下列行为：", .prohibited, ["未经许可擅自使用地理标志保护产品专用标志、地理标志证明商标或者擅自标注贺兰山东麓酿酒葡萄、贺兰山东麓葡萄酒产地", "擅自扩大地理标志保护产品专用标志、地理标志证明商标确定的使用范围", "伪造、买卖、出租、出借或者擅自转让地理标志保护产品专用标志、地理标志证明商标", "擅自改变地理标志保护产品专用标志、地理标志证明商标的表述方式、字体、图案或者颜色等，对公众产生误导", "其他侵犯贺兰山东麓酿酒葡萄、贺兰山东麓葡萄酒知识产权的行为"]⟩
theorem rule_c53e3c463fea_35 (e : Evidence) :
    confirmed check_c53e3c463fea_35 e = true ↔ e.sameCase = true ∧ e.common check_c53e3c463fea_35.head = .yes ∧
      (∃ s ∈ check_c53e3c463fea_35.items, matched check_c53e3c463fea_35 e s = true) ∧
      (requiresAll check_c53e3c463fea_35.mode = true → ∀ s ∈ check_c53e3c463fea_35.items, accounted check_c53e3c463fea_35 e s = true) :=
  confirmed_iff check_c53e3c463fea_35 e
set_option maxRecDepth 4096 in
example : tests check_c53e3c463fea_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十一条（节选）　非机动车通过有交通信号灯控制的交叉路口时，应当遵守下列规定：（一）遇放行信号时，快速通过，不得在路口内逗留、缓行；（二）遇放行信号时，让先于本放行信号放行并已进入路口的车辆先行；（三）未被交通信号放行的非机动车不得进入路口。
逐项要求的履行记录
-/
def check_50e39f718b2e_51 : Rule :=
  ⟨"非机动车通过有交通信号灯控制的交叉路口时，应当遵守下列规定：", .duty, ["遇放行信号时，快速通过，不得在路口内逗留、缓行", "遇放行信号时，让先于本放行信号放行并已进入路口的车辆先行", "未被交通信号放行的非机动车不得进入路口"]⟩
theorem rule_50e39f718b2e_51 (e : Evidence) :
    confirmed check_50e39f718b2e_51 e = true ↔ e.sameCase = true ∧ e.common check_50e39f718b2e_51.head = .yes ∧
      (∃ s ∈ check_50e39f718b2e_51.items, matched check_50e39f718b2e_51 e s = true) ∧
      (requiresAll check_50e39f718b2e_51.mode = true → ∀ s ∈ check_50e39f718b2e_51.items, accounted check_50e39f718b2e_51 e s = true) :=
  confirmed_iff check_50e39f718b2e_51 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_51 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十二条（节选）　道路运输经营者、道路运输相关业务经营者及其从业人员不得有下列行为：（一）强制招揽旅客和货物运输业务；（二）欺骗旅客、骗取货物、敲诈托运人；（三）堵站堵道，擅自停运；（四）违法超限、超载；（五）干扰、阻挠他人正常经营。
列举禁令的行为命中
-/
def check_3e211e1dfab8_12 : Rule :=
  ⟨"道路运输经营者、道路运输相关业务经营者及其从业人员不得有下列行为：", .prohibited, ["强制招揽旅客和货物运输业务", "欺骗旅客、骗取货物、敲诈托运人", "堵站堵道，擅自停运", "违法超限、超载", "干扰、阻挠他人正常经营"]⟩
theorem rule_3e211e1dfab8_12 (e : Evidence) :
    confirmed check_3e211e1dfab8_12 e = true ↔ e.sameCase = true ∧ e.common check_3e211e1dfab8_12.head = .yes ∧
      (∃ s ∈ check_3e211e1dfab8_12.items, matched check_3e211e1dfab8_12 e s = true) ∧
      (requiresAll check_3e211e1dfab8_12.mode = true → ∀ s ∈ check_3e211e1dfab8_12.items, accounted check_3e211e1dfab8_12 e s = true) :=
  confirmed_iff check_3e211e1dfab8_12 e
set_option maxRecDepth 4096 in
example : tests check_3e211e1dfab8_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十五条（节选）　出租汽车客运经营者应当遵守下列规定：（一）按照里程计价器显示的金额收取运费，不得破坏计价器准确度；（二）在核定的区域内经营，不得异地驻点营运；（三）不得拒载、甩客、故意绕道。
逐项要求的履行记录
-/
def check_3e211e1dfab8_25 : Rule :=
  ⟨"出租汽车客运经营者应当遵守下列规定：", .duty, ["按照里程计价器显示的金额收取运费，不得破坏计价器准确度", "在核定的区域内经营，不得异地驻点营运", "不得拒载、甩客、故意绕道"]⟩
theorem rule_3e211e1dfab8_25 (e : Evidence) :
    confirmed check_3e211e1dfab8_25 e = true ↔ e.sameCase = true ∧ e.common check_3e211e1dfab8_25.head = .yes ∧
      (∃ s ∈ check_3e211e1dfab8_25.items, matched check_3e211e1dfab8_25 e s = true) ∧
      (requiresAll check_3e211e1dfab8_25.mode = true → ∀ s ∈ check_3e211e1dfab8_25.items, accounted check_3e211e1dfab8_25 e s = true) :=
  confirmed_iff check_3e211e1dfab8_25 e
set_option maxRecDepth 4096 in
example : tests check_3e211e1dfab8_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十三条（节选）　机动车维修经营者应当遵守下列规定：（一）按照备案经营范围开展机动车维修服务，实行维修质量保证期制度；（二）不得利用配件拼装机动车或者修理已报废机动车；（三）在经营场所的醒目位置悬挂机动车维修标志牌，公示维修项目、工时定额和收费标准；（四）使用规定的结算票据，并向托修方交付维修结算清单。
逐项要求的履行记录
-/
def check_3e211e1dfab8_33 : Rule :=
  ⟨"机动车维修经营者应当遵守下列规定：", .duty, ["按照备案经营范围开展机动车维修服务，实行维修质量保证期制度", "不得利用配件拼装机动车或者修理已报废机动车", "在经营场所的醒目位置悬挂机动车维修标志牌，公示维修项目、工时定额和收费标准", "使用规定的结算票据，并向托修方交付维修结算清单"]⟩
theorem rule_3e211e1dfab8_33 (e : Evidence) :
    confirmed check_3e211e1dfab8_33 e = true ↔ e.sameCase = true ∧ e.common check_3e211e1dfab8_33.head = .yes ∧
      (∃ s ∈ check_3e211e1dfab8_33.items, matched check_3e211e1dfab8_33 e s = true) ∧
      (requiresAll check_3e211e1dfab8_33.mode = true → ∀ s ∈ check_3e211e1dfab8_33.items, accounted check_3e211e1dfab8_33 e s = true) :=
  confirmed_iff check_3e211e1dfab8_33 e
set_option maxRecDepth 4096 in
example : tests check_3e211e1dfab8_33 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
