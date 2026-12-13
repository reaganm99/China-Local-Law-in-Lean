import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第十三条（节选）　承办单位主要职责:（一）建立承办单位主要负责人为热线工作第一责任人的工作机制，完善热线工作网络，配备专（兼）职工作人员，健全热线工作制度；（二）承办市热线工作机构转办的热线事项，指导和监督所属单位做好有关热线工作；（三）负责热线知识库信息数据的更新和维护；（四）配合其他单位做好有关热线事项办理工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_55188a4fd589_13 : Rule :=
  ⟨"承办单位主要职责:", .role, ["建立承办单位主要负责人为热线工作第一责任人的工作机制，完善热线工作网络，配备专（兼）职工作人员，健全热线工作制度", "承办市热线工作机构转办的热线事项，指导和监督所属单位做好有关热线工作", "负责热线知识库信息数据的更新和维护", "配合其他单位做好有关热线事项办理工作"]⟩
theorem rule_55188a4fd589_13 (e : Evidence) :
    confirmed check_55188a4fd589_13 e = true ↔ e.sameCase = true ∧ e.common check_55188a4fd589_13.head = .yes ∧
      (∃ s ∈ check_55188a4fd589_13.items, matched check_55188a4fd589_13 e s = true) ∧
      (requiresAll check_55188a4fd589_13.mode = true → ∀ s ∈ check_55188a4fd589_13.items, accounted check_55188a4fd589_13 e s = true) :=
  confirmed_iff check_55188a4fd589_13 e
set_option maxRecDepth 4096 in
example : tests check_55188a4fd589_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第四条（节选）　下列事项应当经市人大常委会审议，作出决议、决定:（一）为保证宪法、法律、法规的实施，保证全国、省人民代表大会及其常务委员会和市人民代表大会决议、决定的执行所采取的重大措施;（二）全国、省人大常委会或者市人民代表大会授权讨论、决定的事项;（三）根据市委的重大决策，需要市人大常委会依法作出相应决议、决定的重大事项；（四）市国民经济和社会发展年度计划的调整方案;（五）市级预算调整方案及决算草案;（六）推进依法治市和普法宣传教育五年规划等民主法治建设的重大措施；（七）涉及经济社会发展、人民群众利益的重要领域和关键环节的重大改革举措；（八）教育、就业、医疗卫生、养老、住房、扶贫、社会救助、公共服务以及为民办实事等方面的重大民生工程；（九）对经济社会发展、自然资源和生态环境保护有深远影响的重大项目建设；（十）全市国土空间总体规划的编制、修改情况;（十一）与外国城市缔结友好城市关系;（十二）授予或者撤销地方荣誉称号;（十三）确定和变更市标、市徽、市树、市花、城市吉祥物等城市形象标志;（十四）组织关于特定问题的调查委员会；（十五）撤销区、县人民代表大会及其常务委员会不适当的决议、决定;（十六）撤销市人民政府不适当的规章、决定和命令;（十七）在市人民代表大会闭会期间，对市人大代表逮捕、刑事审判或者采取法律规定的其他限制人身自由措施应当许可的事项；（十八）市人民检察院检察长在重大问题上不同意多数检察委员会委员的意见而提请决定的事项;（十九）涉及减损公民、法人和非法人组织权利或者增加其义务，对社会公众有重要影响的事项；（二十）法律、法规规定应当由市人大常委会讨论、决定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a7862a613140_4 : Rule :=
  ⟨"下列事项应当经市人大常委会审议，作出决议、决定:", .candidate, ["为保证宪法、法律、法规的实施，保证全国、省人民代表大会及其常务委员会和市人民代表大会决议、决定的执行所采取的重大措施", "全国、省人大常委会或者市人民代表大会授权讨论、决定的事项", "根据市委的重大决策，需要市人大常委会依法作出相应决议、决定的重大事项", "市国民经济和社会发展年度计划的调整方案", "市级预算调整方案及决算草案", "推进依法治市和普法宣传教育五年规划等民主法治建设的重大措施", "涉及经济社会发展、人民群众利益的重要领域和关键环节的重大改革举措", "教育、就业、医疗卫生、养老、住房、扶贫、社会救助、公共服务以及为民办实事等方面的重大民生工程", "对经济社会发展、自然资源和生态环境保护有深远影响的重大项目建设", "全市国土空间总体规划的编制、修改情况", "与外国城市缔结友好城市关系", "授予或者撤销地方荣誉称号", "确定和变更市标、市徽、市树、市花、城市吉祥物等城市形象标志", "组织关于特定问题的调查委员会", "撤销区、县人民代表大会及其常务委员会不适当的决议、决定", "撤销市人民政府不适当的规章、决定和命令", "在市人民代表大会闭会期间，对市人大代表逮捕、刑事审判或者采取法律规定的其他限制人身自由措施应当许可的事项", "市人民检察院检察长在重大问题上不同意多数检察委员会委员的意见而提请决定的事项", "涉及减损公民、法人和非法人组织权利或者增加其义务，对社会公众有重要影响的事项", "法律、法规规定应当由市人大常委会讨论、决定的其他事项"]⟩
theorem rule_a7862a613140_4 (e : Evidence) :
    confirmed check_a7862a613140_4 e = true ↔ e.sameCase = true ∧ e.common check_a7862a613140_4.head = .yes ∧
      (∃ s ∈ check_a7862a613140_4.items, matched check_a7862a613140_4 e s = true) ∧
      (requiresAll check_a7862a613140_4.mode = true → ∀ s ∈ check_a7862a613140_4.items, accounted check_a7862a613140_4 e s = true) :=
  confirmed_iff check_a7862a613140_4 e
set_option maxRecDepth 4096 in
example : tests check_a7862a613140_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第五条（节选）　下列事项应当向市人大常委会报告，市人大常委会可以提出意见、建议，必要时依法作出决议、决定:（一）贯彻实施法律、法规，执行全国、省、市人民代表大会及其常务委员会决议、决定的重要情况;（二）市国民经济和社会发展计划执行情况;（三）市级预算执行情况及重点支出预算和政策；（四）市人民政府债务管理情况；（五）实施市国民经济和社会发展五年规划的中期评估;（六）市级预算执行和其他财政收支的审计情况以及审计查出问题整改情况;（七）市级国有资产管理情况;（八）全市国土空间总体规划的实施情况;（九）经济建设、改革创新、对外开放、区域发展、生态环境保护、历史文化保护以及教育、科学、文化、卫生、体育等社会事业和社会保障方面的重要情况;（十）市人民政府投资的重点建设项目确定及实施情况;（十一）全市法治政府建设的重要情况；（十二）涉及人民群众切身利益的重大改革方案及实施情况；（十三）特大安全事故和社会影响大的突发性、灾害性事件的处理情况；（十四）办理市人民代表大会议案和市人民代表大会代表提出的建议、批评、意见的情况以及结果;（十五）市人民政府重大决策出台前需要向市人大常委会报告的其他事项；（十六）法律、法规规定应当向市人大常委会报告或者市大常委会要求报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a7862a613140_5 : Rule :=
  ⟨"下列事项应当向市人大常委会报告，市人大常委会可以提出意见、建议，必要时依法作出决议、决定:", .candidate, ["贯彻实施法律、法规，执行全国、省、市人民代表大会及其常务委员会决议、决定的重要情况", "市国民经济和社会发展计划执行情况", "市级预算执行情况及重点支出预算和政策", "市人民政府债务管理情况", "实施市国民经济和社会发展五年规划的中期评估", "市级预算执行和其他财政收支的审计情况以及审计查出问题整改情况", "市级国有资产管理情况", "全市国土空间总体规划的实施情况", "经济建设、改革创新、对外开放、区域发展、生态环境保护、历史文化保护以及教育、科学、文化、卫生、体育等社会事业和社会保障方面的重要情况", "市人民政府投资的重点建设项目确定及实施情况", "全市法治政府建设的重要情况", "涉及人民群众切身利益的重大改革方案及实施情况", "特大安全事故和社会影响大的突发性、灾害性事件的处理情况", "办理市人民代表大会议案和市人民代表大会代表提出的建议、批评、意见的情况以及结果", "市人民政府重大决策出台前需要向市人大常委会报告的其他事项", "法律、法规规定应当向市人大常委会报告或者市大常委会要求报告的其他事项"]⟩
theorem rule_a7862a613140_5 (e : Evidence) :
    confirmed check_a7862a613140_5 e = true ↔ e.sameCase = true ∧ e.common check_a7862a613140_5.head = .yes ∧
      (∃ s ∈ check_a7862a613140_5.items, matched check_a7862a613140_5 e s = true) ∧
      (requiresAll check_a7862a613140_5.mode = true → ∀ s ∈ check_a7862a613140_5.items, accounted check_a7862a613140_5 e s = true) :=
  confirmed_iff check_a7862a613140_5 e
set_option maxRecDepth 4096 in
example : tests check_a7862a613140_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第四十条（节选）　本条例第三十九条规定以外的企业实行厂务公开，除公开本条例第二十四条职权规定的内容外，还应当公开下列事项：（一）辞退、处分职工的情况和理由；（二）评选劳动模范和优秀职工的条件、名额和结果。
连续编号分项核对·逐项要求的履行记录
-/
def check_441b8cf717e2_40 : Rule :=
  ⟨"本条例第三十九条规定以外的企业实行厂务公开，除公开本条例第二十四条职权规定的内容外，还应当公开下列事项：", .duty, ["辞退、处分职工的情况和理由", "评选劳动模范和优秀职工的条件、名额和结果"]⟩
theorem rule_441b8cf717e2_40 (e : Evidence) :
    confirmed check_441b8cf717e2_40 e = true ↔ e.sameCase = true ∧ e.common check_441b8cf717e2_40.head = .yes ∧
      (∃ s ∈ check_441b8cf717e2_40.items, matched check_441b8cf717e2_40 e s = true) ∧
      (requiresAll check_441b8cf717e2_40.mode = true → ∀ s ∈ check_441b8cf717e2_40.items, accounted check_441b8cf717e2_40 e s = true) :=
  confirmed_iff check_441b8cf717e2_40 e
set_option maxRecDepth 4096 in
example : tests check_441b8cf717e2_40 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十四条（节选）　市、区县人民政府应当采取措施，支持、引导企业开展下列技术改造活动：（一）实施技术创新和科技成果产业化应用；（二）实施数字化、网络化、智能化改造；（三）更新改造生产工艺、技术、装备和配套设施，实施大规模设备更新；（四）实施增品种、提品质、创品牌提升改造；（五）实施基础材料、基础制造工艺等产业基础能力提升改造；（六）实施传统产业转型升级和产业结构调整，淘汰、置换、改造落后、低效产能；（七）实施优化产业布局改造，推动产业链延伸和产业集聚发展；（八）实施节能减排降碳等绿色化改造；（九）实施以安全生产为目的的技术、设备、设施等改造；（十）国家、省、市鼓励的其他技术改造活动。
连续编号分项核对·列举事项的分项归属
-/
def check_0a7fa5f7b162_14 : Rule :=
  ⟨"市、区县人民政府应当采取措施，支持、引导企业开展下列技术改造活动：", .candidate, ["实施技术创新和科技成果产业化应用", "实施数字化、网络化、智能化改造", "更新改造生产工艺、技术、装备和配套设施，实施大规模设备更新", "实施增品种、提品质、创品牌提升改造", "实施基础材料、基础制造工艺等产业基础能力提升改造", "实施传统产业转型升级和产业结构调整，淘汰、置换、改造落后、低效产能", "实施优化产业布局改造，推动产业链延伸和产业集聚发展", "实施节能减排降碳等绿色化改造", "实施以安全生产为目的的技术、设备、设施等改造", "国家、省、市鼓励的其他技术改造活动"]⟩
theorem rule_0a7fa5f7b162_14 (e : Evidence) :
    confirmed check_0a7fa5f7b162_14 e = true ↔ e.sameCase = true ∧ e.common check_0a7fa5f7b162_14.head = .yes ∧
      (∃ s ∈ check_0a7fa5f7b162_14.items, matched check_0a7fa5f7b162_14 e s = true) ∧
      (requiresAll check_0a7fa5f7b162_14.mode = true → ∀ s ∈ check_0a7fa5f7b162_14.items, accounted check_0a7fa5f7b162_14 e s = true) :=
  confirmed_iff check_0a7fa5f7b162_14 e
set_option maxRecDepth 4096 in
example : tests check_0a7fa5f7b162_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第二十三条（节选）　下列区域禁止设置道路停车泊位：（一）消防车通道、无障碍通道；（二）水、电、气等地下管道工作井周边一点五米以内；（三）距离能够提供充足停车位的公共停车场三百米以内；（四）道路交叉口和学校出入口、公共交通站点以及距上述地点三十米以内。
连续编号分项核对·列举禁令的行为命中
-/
def check_097c51d32d21_23 : Rule :=
  ⟨"下列区域禁止设置道路停车泊位：", .prohibited, ["消防车通道、无障碍通道", "水、电、气等地下管道工作井周边一点五米以内", "距离能够提供充足停车位的公共停车场三百米以内", "道路交叉口和学校出入口、公共交通站点以及距上述地点三十米以内"]⟩
theorem rule_097c51d32d21_23 (e : Evidence) :
    confirmed check_097c51d32d21_23 e = true ↔ e.sameCase = true ∧ e.common check_097c51d32d21_23.head = .yes ∧
      (∃ s ∈ check_097c51d32d21_23.items, matched check_097c51d32d21_23 e s = true) ∧
      (requiresAll check_097c51d32d21_23.mode = true → ∀ s ∈ check_097c51d32d21_23.items, accounted check_097c51d32d21_23 e s = true) :=
  confirmed_iff check_097c51d32d21_23 e
set_option maxRecDepth 4096 in
example : tests check_097c51d32d21_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第十三条（节选）　游行队伍在下列地点不得停留：（一）交叉路口、铁道路口、桥梁；（二）公共汽车、电车始发站、消防队、医院门前；（三）商业繁华路段；（四）人民警察现场负责人认为不宜停留的其他地段。
连续编号分项核对·列举禁令的行为命中
-/
def check_e679374f2202_13 : Rule :=
  ⟨"游行队伍在下列地点不得停留：", .prohibited, ["交叉路口、铁道路口、桥梁", "公共汽车、电车始发站、消防队、医院门前", "商业繁华路段", "人民警察现场负责人认为不宜停留的其他地段"]⟩
theorem rule_e679374f2202_13 (e : Evidence) :
    confirmed check_e679374f2202_13 e = true ↔ e.sameCase = true ∧ e.common check_e679374f2202_13.head = .yes ∧
      (∃ s ∈ check_e679374f2202_13.items, matched check_e679374f2202_13 e s = true) ∧
      (requiresAll check_e679374f2202_13.mode = true → ∀ s ∈ check_e679374f2202_13.items, accounted check_e679374f2202_13 e s = true) :=
  confirmed_iff check_e679374f2202_13 e
set_option maxRecDepth 4096 in
example : tests check_e679374f2202_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十三条（节选）　建成五十年以上，尚未公布为文物保护单位，也未登记公布为不可移动文物的建筑物、构筑物，具备下列条件之一的，可以确定为市级历史建筑：（一）与重要历史事件、历史名人相关联，在济南城市发展与建设史或者某一行业发展史上有代表性等突出的历史文化价值；（二）充分反映济南地域建筑特点或外来地域建筑特点，建筑样式与细部等具有一定的建筑艺术价值；或在一定地域内具有标志性且获得群体心理认同感；（三）建筑材料、结构、施工技术反映当时的建筑工程技术或者科技水平，建筑形体组合或者空间布局在一定时期具有先进性，体现一定的科学技术价值；（四）具有代表性的工业遗产，与泉水相关及其他具有历史文化意义。
连续编号分项核对·择一事由的触发
-/
def check_bf198918c95b_13 : Rule :=
  ⟨"建成五十年以上，尚未公布为文物保护单位，也未登记公布为不可移动文物的建筑物、构筑物，具备下列条件之一的，可以确定为市级历史建筑：", .reason, ["与重要历史事件、历史名人相关联，在济南城市发展与建设史或者某一行业发展史上有代表性等突出的历史文化价值", "充分反映济南地域建筑特点或外来地域建筑特点，建筑样式与细部等具有一定的建筑艺术价值；或在一定地域内具有标志性且获得群体心理认同感", "建筑材料、结构、施工技术反映当时的建筑工程技术或者科技水平，建筑形体组合或者空间布局在一定时期具有先进性，体现一定的科学技术价值", "具有代表性的工业遗产，与泉水相关及其他具有历史文化意义"]⟩
theorem rule_bf198918c95b_13 (e : Evidence) :
    confirmed check_bf198918c95b_13 e = true ↔ e.sameCase = true ∧ e.common check_bf198918c95b_13.head = .yes ∧
      (∃ s ∈ check_bf198918c95b_13.items, matched check_bf198918c95b_13 e s = true) ∧
      (requiresAll check_bf198918c95b_13.mode = true → ∀ s ∈ check_bf198918c95b_13.items, accounted check_bf198918c95b_13 e s = true) :=
  confirmed_iff check_bf198918c95b_13 e
set_option maxRecDepth 4096 in
example : tests check_bf198918c95b_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三十一条（节选）　历史建筑应当按照保护图则实行分级保护，并按照下列规定确定保护责任人：（一）国有的，其管理人（代管人）为保护责任人；没有管理人（代管人）的，其使用人为保护责任人；管理人（代管人）、使用人均不明确的，由市、县人民政府指定保护责任人；（二）非国有的，其所有权人为保护责任人；所有权人下落不明或者房屋权属不清晰的，实际使用人或者管理人（代管人）为保护责任人；所有权人可以与实际使用人或者管理人（代管人）约定保护责任，但不得以此为由免除各自的保护责任；（三）所有权人、使用人、管理人（代管人）均不明确的，由所在地的市、县人民政府指定保护责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_bf198918c95b_31 : Rule :=
  ⟨"历史建筑应当按照保护图则实行分级保护，并按照下列规定确定保护责任人：", .candidate, ["国有的，其管理人（代管人）为保护责任人；没有管理人（代管人）的，其使用人为保护责任人；管理人（代管人）、使用人均不明确的，由市、县人民政府指定保护责任人", "非国有的，其所有权人为保护责任人；所有权人下落不明或者房屋权属不清晰的，实际使用人或者管理人（代管人）为保护责任人；所有权人可以与实际使用人或者管理人（代管人）约定保护责任，但不得以此为由免除各自的保护责任", "所有权人、使用人、管理人（代管人）均不明确的，由所在地的市、县人民政府指定保护责任人"]⟩
theorem rule_bf198918c95b_31 (e : Evidence) :
    confirmed check_bf198918c95b_31 e = true ↔ e.sameCase = true ∧ e.common check_bf198918c95b_31.head = .yes ∧
      (∃ s ∈ check_bf198918c95b_31.items, matched check_bf198918c95b_31 e s = true) ∧
      (requiresAll check_bf198918c95b_31.mode = true → ∀ s ∈ check_bf198918c95b_31.items, accounted check_bf198918c95b_31 e s = true) :=
  confirmed_iff check_bf198918c95b_31 e
set_option maxRecDepth 4096 in
example : tests check_bf198918c95b_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第三十一条（节选）　地名标志按照下列分工设置和管理：（一）行政区划标志和城市道路、桥梁、隧道、堤坝、广场、居民区标志，由市、县（市）民政部门负责；（二）乡（镇）、村标志，由乡（镇）人民政府或街道办事处负责；（三）其他地名标志由其主管部门或专业部门负责。
连续编号分项核对·列举事项的分项归属
-/
def check_d29f06259dff_31 : Rule :=
  ⟨"地名标志按照下列分工设置和管理：", .candidate, ["行政区划标志和城市道路、桥梁、隧道、堤坝、广场、居民区标志，由市、县（市）民政部门负责", "乡（镇）、村标志，由乡（镇）人民政府或街道办事处负责", "其他地名标志由其主管部门或专业部门负责"]⟩
theorem rule_d29f06259dff_31 (e : Evidence) :
    confirmed check_d29f06259dff_31 e = true ↔ e.sameCase = true ∧ e.common check_d29f06259dff_31.head = .yes ∧
      (∃ s ∈ check_d29f06259dff_31.items, matched check_d29f06259dff_31 e s = true) ∧
      (requiresAll check_d29f06259dff_31.mode = true → ∀ s ∈ check_d29f06259dff_31.items, accounted check_d29f06259dff_31 e s = true) :=
  confirmed_iff check_d29f06259dff_31 e
set_option maxRecDepth 4096 in
example : tests check_d29f06259dff_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第十条（节选）　城市市容维护管理责任人按照下列规定确定：（一）建（构）筑物或者其他设施、场所由所有权人负责，所有权人、管理人、使用人之间对维护责任另有约定的，从其约定；（二）城市道路、公共设施、公共场所、园林绿化、城市水域由管理单位负责；（三）城市照明设施、广告设施与标识由设置单位负责；（四）机关、团体、部队、企业事业单位规划红线内由本单位负责；（五）各类建设工地由建设单位负责；（六）实行物业委托管理的居住区，由受委托的物业服务企业负责；未实行物业委托管理的居住区、街巷，由街道办事处、镇人民政府负责。
连续编号分项核对·列举事项的分项归属
-/
def check_62465ef20e47_10 : Rule :=
  ⟨"城市市容维护管理责任人按照下列规定确定：", .candidate, ["建（构）筑物或者其他设施、场所由所有权人负责，所有权人、管理人、使用人之间对维护责任另有约定的，从其约定", "城市道路、公共设施、公共场所、园林绿化、城市水域由管理单位负责", "城市照明设施、广告设施与标识由设置单位负责", "机关、团体、部队、企业事业单位规划红线内由本单位负责", "各类建设工地由建设单位负责", "实行物业委托管理的居住区，由受委托的物业服务企业负责；未实行物业委托管理的居住区、街巷，由街道办事处、镇人民政府负责"]⟩
theorem rule_62465ef20e47_10 (e : Evidence) :
    confirmed check_62465ef20e47_10 e = true ↔ e.sameCase = true ∧ e.common check_62465ef20e47_10.head = .yes ∧
      (∃ s ∈ check_62465ef20e47_10.items, matched check_62465ef20e47_10 e s = true) ∧
      (requiresAll check_62465ef20e47_10.mode = true → ∀ s ∈ check_62465ef20e47_10.items, accounted check_62465ef20e47_10 e s = true) :=
  confirmed_iff check_62465ef20e47_10 e
set_option maxRecDepth 4096 in
example : tests check_62465ef20e47_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第三十五条（节选）　经许可挖掘城市道路的,应当遵守下列规定:（一）挖掘施工期间，采取措施保护原有地下管线设施；（二）围挡挖掘现场，设置警示标志，在施工现场公示许可内容和交通组织方案，采取措施控制施工扬尘和路面污染；（三）按照许可的位置、面积、时间组织施工；确需变更的,向许可部门申请办理变更手续；（四）挖掘施工完成后,在许可期限内按照城市道路施工技术规范回填并修复路面。
连续编号分项核对·逐项要求的履行记录
-/
def check_1d68ba7b3e30_35 : Rule :=
  ⟨"经许可挖掘城市道路的,应当遵守下列规定:", .duty, ["挖掘施工期间，采取措施保护原有地下管线设施", "围挡挖掘现场，设置警示标志，在施工现场公示许可内容和交通组织方案，采取措施控制施工扬尘和路面污染", "按照许可的位置、面积、时间组织施工；确需变更的,向许可部门申请办理变更手续", "挖掘施工完成后,在许可期限内按照城市道路施工技术规范回填并修复路面"]⟩
theorem rule_1d68ba7b3e30_35 (e : Evidence) :
    confirmed check_1d68ba7b3e30_35 e = true ↔ e.sameCase = true ∧ e.common check_1d68ba7b3e30_35.head = .yes ∧
      (∃ s ∈ check_1d68ba7b3e30_35.items, matched check_1d68ba7b3e30_35 e s = true) ∧
      (requiresAll check_1d68ba7b3e30_35.mode = true → ∀ s ∈ check_1d68ba7b3e30_35.items, accounted check_1d68ba7b3e30_35 e s = true) :=
  confirmed_iff check_1d68ba7b3e30_35 e
set_option maxRecDepth 4096 in
example : tests check_1d68ba7b3e30_35 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第七条（节选）　下列区域为本市的重点防治区:（一）南部山区、丘陵区和浪溪河、玉带河的中上游；（二）沿黄风沙区；（三）风景名胜区。
连续编号分项核对·列举事项的分项归属
-/
def check_6dd2040e348e_7 : Rule :=
  ⟨"下列区域为本市的重点防治区:", .candidate, ["南部山区、丘陵区和浪溪河、玉带河的中上游", "沿黄风沙区", "风景名胜区"]⟩
theorem rule_6dd2040e348e_7 (e : Evidence) :
    confirmed check_6dd2040e348e_7 e = true ↔ e.sameCase = true ∧ e.common check_6dd2040e348e_7.head = .yes ∧
      (∃ s ∈ check_6dd2040e348e_7.items, matched check_6dd2040e348e_7 e s = true) ∧
      (requiresAll check_6dd2040e348e_7.mode = true → ∀ s ∈ check_6dd2040e348e_7.items, accounted check_6dd2040e348e_7 e s = true) :=
  confirmed_iff check_6dd2040e348e_7 e
set_option maxRecDepth 4096 in
example : tests check_6dd2040e348e_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十六条（节选）　下列行为属于无烟草专卖品准运证运输烟草专卖品：（一）未办理烟草专卖品准运证运输烟草专卖品的；（二）烟草专卖品准运证未随货同行的；（三）重复使用烟草专卖品准运证的；（四）货证不符，超出或者少于烟草专卖品准运证规定数量、品种或者规格的部分；（五）使用过期、涂改、复印、传真、伪造、变造的烟草专卖品准运证的；（六）利用隐瞒、欺骗等手段取得烟草专卖品准运证运输烟草专卖品的；（七）无烟草专卖品准运证又无法提供在当地购买烟草专卖品的有效证明的；（八）无烟草专卖品准运证运输烟草专卖品的其他行为。
连续编号分项核对·列举事项的分项归属
-/
def check_9a2180065b06_16 : Rule :=
  ⟨"下列行为属于无烟草专卖品准运证运输烟草专卖品：", .candidate, ["未办理烟草专卖品准运证运输烟草专卖品的", "烟草专卖品准运证未随货同行的", "重复使用烟草专卖品准运证的", "货证不符，超出或者少于烟草专卖品准运证规定数量、品种或者规格的部分", "使用过期、涂改、复印、传真、伪造、变造的烟草专卖品准运证的", "利用隐瞒、欺骗等手段取得烟草专卖品准运证运输烟草专卖品的", "无烟草专卖品准运证又无法提供在当地购买烟草专卖品的有效证明的", "无烟草专卖品准运证运输烟草专卖品的其他行为"]⟩
theorem rule_9a2180065b06_16 (e : Evidence) :
    confirmed check_9a2180065b06_16 e = true ↔ e.sameCase = true ∧ e.common check_9a2180065b06_16.head = .yes ∧
      (∃ s ∈ check_9a2180065b06_16.items, matched check_9a2180065b06_16 e s = true) ∧
      (requiresAll check_9a2180065b06_16.mode = true → ∀ s ∈ check_9a2180065b06_16.items, accounted check_9a2180065b06_16 e s = true) :=
  confirmed_iff check_9a2180065b06_16 e
set_option maxRecDepth 4096 in
example : tests check_9a2180065b06_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十九条（节选）　烟草专卖行政主管部门查处涉嫌违反烟草专卖法律、法规的案件时，可以采取下列措施：（一）询问当事人、嫌疑人和证人；（二）查阅、复制有关的文件、合同、发票、单据、账册、记录、业务函电和其他资料；（三）自行或者会同有关行政主管部门，在机场、车站和烟草专卖品经营场所、存放地依法进行烟草专卖检查，对运输烟草专卖品的活动进行检查；（四）对可能灭失或者以后难以取得的证据，经本级烟草专卖行政管理部门批准，可以依法先行登记保存；（五）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_9a2180065b06_19 : Rule :=
  ⟨"烟草专卖行政主管部门查处涉嫌违反烟草专卖法律、法规的案件时，可以采取下列措施：", .candidate, ["询问当事人、嫌疑人和证人", "查阅、复制有关的文件、合同、发票、单据、账册、记录、业务函电和其他资料", "自行或者会同有关行政主管部门，在机场、车站和烟草专卖品经营场所、存放地依法进行烟草专卖检查，对运输烟草专卖品的活动进行检查", "对可能灭失或者以后难以取得的证据，经本级烟草专卖行政管理部门批准，可以依法先行登记保存", "法律、法规规定的其他措施"]⟩
theorem rule_9a2180065b06_19 (e : Evidence) :
    confirmed check_9a2180065b06_19 e = true ↔ e.sameCase = true ∧ e.common check_9a2180065b06_19.head = .yes ∧
      (∃ s ∈ check_9a2180065b06_19.items, matched check_9a2180065b06_19 e s = true) ∧
      (requiresAll check_9a2180065b06_19.mode = true → ∀ s ∈ check_9a2180065b06_19.items, accounted check_9a2180065b06_19 e s = true) :=
  confirmed_iff check_9a2180065b06_19 e
set_option maxRecDepth 4096 in
example : tests check_9a2180065b06_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第七条（节选）　各级社会治安综合治理委员会的主要职责：（一）宣传贯彻社会治安综合治理的方针政策、法律法规和规章；（二）贯彻执行上级社会治安综合治理委员会和同级人民政府的决定和部署，根据本地区的情况作出相应安排，并组织实施；（三）组织、指导、协调辖区内各部门各单位落实社会治安综合治理的各项任务；（四）检查社会治安综合治理目标管理责任制的执行情况；（五）调查研究，总结推广经验，表彰先进；（六）办理上级社会治安综合治理委员会和同级人民政府交办的事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_fae13ab59e26_7 : Rule :=
  ⟨"各级社会治安综合治理委员会的主要职责：", .role, ["宣传贯彻社会治安综合治理的方针政策、法律法规和规章", "贯彻执行上级社会治安综合治理委员会和同级人民政府的决定和部署，根据本地区的情况作出相应安排，并组织实施", "组织、指导、协调辖区内各部门各单位落实社会治安综合治理的各项任务", "检查社会治安综合治理目标管理责任制的执行情况", "调查研究，总结推广经验，表彰先进", "办理上级社会治安综合治理委员会和同级人民政府交办的事项"]⟩
theorem rule_fae13ab59e26_7 (e : Evidence) :
    confirmed check_fae13ab59e26_7 e = true ↔ e.sameCase = true ∧ e.common check_fae13ab59e26_7.head = .yes ∧
      (∃ s ∈ check_fae13ab59e26_7.items, matched check_fae13ab59e26_7 e s = true) ∧
      (requiresAll check_fae13ab59e26_7.mode = true → ∀ s ∈ check_fae13ab59e26_7.items, accounted check_fae13ab59e26_7 e s = true) :=
  confirmed_iff check_fae13ab59e26_7 e
set_option maxRecDepth 4096 in
example : tests check_fae13ab59e26_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第三十二条（节选）　执行本条例，符合下列条件之一的单位和个人，由各级社会治安综合治理委员会给予表彰、奖励，有突出贡献的，由县级以上地方社会治安综合治理委员会推荐，报请有关机关批准，给予立功以上荣誉奖励或者物质奖励：（一）社会治安综合治理的责任制落实，刑事案件、交通事故和重大治安灾害事故明显减少，对重大刑事案件的预防、控制和侦破卓有成效的；（二）见义勇为，同违法犯罪行为作斗争事迹突出的；（三）疏导、调解民间纠纷，避免重大刑事案件发生，成绩显著的；（四）改造、教育和挽救违法犯罪人员成绩突出的；（五）在社会治安综合治理工作中有其他突出贡献的。
连续编号分项核对·择一事由的触发
-/
def check_fae13ab59e26_32 : Rule :=
  ⟨"执行本条例，符合下列条件之一的单位和个人，由各级社会治安综合治理委员会给予表彰、奖励，有突出贡献的，由县级以上地方社会治安综合治理委员会推荐，报请有关机关批准，给予立功以上荣誉奖励或者物质奖励：", .reason, ["社会治安综合治理的责任制落实，刑事案件、交通事故和重大治安灾害事故明显减少，对重大刑事案件的预防、控制和侦破卓有成效的", "见义勇为，同违法犯罪行为作斗争事迹突出的", "疏导、调解民间纠纷，避免重大刑事案件发生，成绩显著的", "改造、教育和挽救违法犯罪人员成绩突出的", "在社会治安综合治理工作中有其他突出贡献的"]⟩
theorem rule_fae13ab59e26_32 (e : Evidence) :
    confirmed check_fae13ab59e26_32 e = true ↔ e.sameCase = true ∧ e.common check_fae13ab59e26_32.head = .yes ∧
      (∃ s ∈ check_fae13ab59e26_32.items, matched check_fae13ab59e26_32 e s = true) ∧
      (requiresAll check_fae13ab59e26_32.mode = true → ∀ s ∈ check_fae13ab59e26_32.items, accounted check_fae13ab59e26_32 e s = true) :=
  confirmed_iff check_fae13ab59e26_32 e
set_option maxRecDepth 4096 in
example : tests check_fae13ab59e26_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十四条（节选）　绿地建设责任按照下列规定确定：（一）公园绿地由绿化主管部门及相关建设责任单位负责组织建设；（二）建设工程附属绿地由建设单位建设。
连续编号分项核对·列举事项的分项归属
-/
def check_d875caf8823f_14 : Rule :=
  ⟨"绿地建设责任按照下列规定确定：", .candidate, ["公园绿地由绿化主管部门及相关建设责任单位负责组织建设", "建设工程附属绿地由建设单位建设"]⟩
theorem rule_d875caf8823f_14 (e : Evidence) :
    confirmed check_d875caf8823f_14 e = true ↔ e.sameCase = true ∧ e.common check_d875caf8823f_14.head = .yes ∧
      (∃ s ∈ check_d875caf8823f_14.items, matched check_d875caf8823f_14 e s = true) ∧
      (requiresAll check_d875caf8823f_14.mode = true → ∀ s ∈ check_d875caf8823f_14.items, accounted check_d875caf8823f_14 e s = true) :=
  confirmed_iff check_d875caf8823f_14 e
set_option maxRecDepth 4096 in
example : tests check_d875caf8823f_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第四十条（节选）　绿化管护责任按照下列规定确定：（一）公园绿地由绿化主管部门及相关责任单位负责；（二）城市道路附属绿地及行道树由绿化主管部门或者产权单位负责；（三）单位附属绿地及其管界内的防护绿地，由该单位负责；（四）居住区绿地，由业主或者业主委托的物业服务企业和其他管理人负责；（五）建设工程范围内保留的绿地，在建设期间由建设单位负责；（六）铁路、公路、湖泊、河道、水库管理范围内的绿地由其主管部门或者相关责任单位负责；（七）村庄绿地由村民委员会或者村集体经济组织负责。
连续编号分项核对·列举事项的分项归属
-/
def check_d875caf8823f_40 : Rule :=
  ⟨"绿化管护责任按照下列规定确定：", .candidate, ["公园绿地由绿化主管部门及相关责任单位负责", "城市道路附属绿地及行道树由绿化主管部门或者产权单位负责", "单位附属绿地及其管界内的防护绿地，由该单位负责", "居住区绿地，由业主或者业主委托的物业服务企业和其他管理人负责", "建设工程范围内保留的绿地，在建设期间由建设单位负责", "铁路、公路、湖泊、河道、水库管理范围内的绿地由其主管部门或者相关责任单位负责", "村庄绿地由村民委员会或者村集体经济组织负责"]⟩
theorem rule_d875caf8823f_40 (e : Evidence) :
    confirmed check_d875caf8823f_40 e = true ↔ e.sameCase = true ∧ e.common check_d875caf8823f_40.head = .yes ∧
      (∃ s ∈ check_d875caf8823f_40.items, matched check_d875caf8823f_40 e s = true) ∧
      (requiresAll check_d875caf8823f_40.mode = true → ∀ s ∈ check_d875caf8823f_40.items, accounted check_d875caf8823f_40 e s = true) :=
  confirmed_iff check_d875caf8823f_40 e
set_option maxRecDepth 4096 in
example : tests check_d875caf8823f_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第三十二条（节选）　遇有消防车、救护车、警车、工程救险车执行紧急任务时，其他车辆和行人应当按照下列规定让行：（一）其他车辆向右侧变更车道或者靠道路右侧通行；（二）通过交叉路口时，等待执行紧急任务的车辆通过后再通行。
连续编号分项核对·列举事项的分项归属
-/
def check_4e3e1f2a03cc_32 : Rule :=
  ⟨"遇有消防车、救护车、警车、工程救险车执行紧急任务时，其他车辆和行人应当按照下列规定让行：", .candidate, ["其他车辆向右侧变更车道或者靠道路右侧通行", "通过交叉路口时，等待执行紧急任务的车辆通过后再通行"]⟩
theorem rule_4e3e1f2a03cc_32 (e : Evidence) :
    confirmed check_4e3e1f2a03cc_32 e = true ↔ e.sameCase = true ∧ e.common check_4e3e1f2a03cc_32.head = .yes ∧
      (∃ s ∈ check_4e3e1f2a03cc_32.items, matched check_4e3e1f2a03cc_32 e s = true) ∧
      (requiresAll check_4e3e1f2a03cc_32.mode = true → ∀ s ∈ check_4e3e1f2a03cc_32.items, accounted check_4e3e1f2a03cc_32 e s = true) :=
  confirmed_iff check_4e3e1f2a03cc_32 e
set_option maxRecDepth 4096 in
example : tests check_4e3e1f2a03cc_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第九条（节选）　高新区的高新技术企业主要发展以下高新技术：（一）电子与信息技术；（二）生物工程和新医药技术；（三）新材料及应用技术；（四）先进制造技术；（五）先进流程控制技术；（六）航空航天技术；（七）新能源与高效节能技术；（八）环境保护新技术；（九）在传统产业改造中应用的新工艺、新技术。
连续编号分项核对·列举事项的分项归属
-/
def check_83f3af86cb9d_9 : Rule :=
  ⟨"高新区的高新技术企业主要发展以下高新技术：", .candidate, ["电子与信息技术", "生物工程和新医药技术", "新材料及应用技术", "先进制造技术", "先进流程控制技术", "航空航天技术", "新能源与高效节能技术", "环境保护新技术", "在传统产业改造中应用的新工艺、新技术"]⟩
theorem rule_83f3af86cb9d_9 (e : Evidence) :
    confirmed check_83f3af86cb9d_9 e = true ↔ e.sameCase = true ∧ e.common check_83f3af86cb9d_9.head = .yes ∧
      (∃ s ∈ check_83f3af86cb9d_9.items, matched check_83f3af86cb9d_9 e s = true) ∧
      (requiresAll check_83f3af86cb9d_9.mode = true → ∀ s ∈ check_83f3af86cb9d_9.items, accounted check_83f3af86cb9d_9 e s = true) :=
  confirmed_iff check_83f3af86cb9d_9 e
set_option maxRecDepth 4096 in
example : tests check_83f3af86cb9d_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
