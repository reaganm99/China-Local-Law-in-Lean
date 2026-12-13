import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十一条（节选）　县（市）城市管理行政执法部门对养犬行为开展下列监督管理工作：（一）巡查监督养犬行为；（二）受理投诉举报；（三）制止和处罚违反本条例规定的养犬行为；（四）配合公安机关处理犬只扰民、伤人案件；（五）捕捉或者委托专业组织捕捉应当没收的犬只及流浪犬、无主犬等，并送至犬只留检场所。
连续编号分项核对·列举事项的分项归属
-/
def check_bac08cd5f46c_21 : Rule :=
  ⟨"县（市）城市管理行政执法部门对养犬行为开展下列监督管理工作：", .candidate, ["巡查监督养犬行为", "受理投诉举报", "制止和处罚违反本条例规定的养犬行为", "配合公安机关处理犬只扰民、伤人案件", "捕捉或者委托专业组织捕捉应当没收的犬只及流浪犬、无主犬等，并送至犬只留检场所"]⟩
theorem rule_bac08cd5f46c_21 (e : Evidence) :
    confirmed check_bac08cd5f46c_21 e = true ↔ e.sameCase = true ∧ e.common check_bac08cd5f46c_21.head = .yes ∧
      (∃ s ∈ check_bac08cd5f46c_21.items, matched check_bac08cd5f46c_21 e s = true) ∧
      (requiresAll check_bac08cd5f46c_21.mode = true → ∀ s ∈ check_bac08cd5f46c_21.items, accounted check_bac08cd5f46c_21 e s = true) :=
  confirmed_iff check_bac08cd5f46c_21 e
set_option maxRecDepth 4096 in
example : tests check_bac08cd5f46c_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三十条（节选）　州、县（市）人民政府应急管理部门履行下列职责：（一）贯彻落实国家安全生产方针政策，组织编制安全生产规划；（二）依法行使安全生产综合监督管理职权，指导协调、监督检查本级政府有关部门和下一级人民政府安全生产工作，组织开展安全生产巡查、考核工作；（三）依法对涉及安全生产的事项实施审查批准，对安全生产违法行为依法实施行政处罚、行政强制;（四）依法组织开展生产安全事故调查处理，监督事故查处和责任追究落实情况;（五）负责安全生产宣传教育和培训工作，组织指导安全生产科学技术研究、推广应用和信息化建设工作；（六）法律、法规和本级人民政府规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_485532ed9ccc_30 : Rule :=
  ⟨"州、县（市）人民政府应急管理部门履行下列职责：", .role, ["贯彻落实国家安全生产方针政策，组织编制安全生产规划", "依法行使安全生产综合监督管理职权，指导协调、监督检查本级政府有关部门和下一级人民政府安全生产工作，组织开展安全生产巡查、考核工作", "依法对涉及安全生产的事项实施审查批准，对安全生产违法行为依法实施行政处罚、行政强制", "依法组织开展生产安全事故调查处理，监督事故查处和责任追究落实情况", "负责安全生产宣传教育和培训工作，组织指导安全生产科学技术研究、推广应用和信息化建设工作", "法律、法规和本级人民政府规定的其他职责"]⟩
theorem rule_485532ed9ccc_30 (e : Evidence) :
    confirmed check_485532ed9ccc_30 e = true ↔ e.sameCase = true ∧ e.common check_485532ed9ccc_30.head = .yes ∧
      (∃ s ∈ check_485532ed9ccc_30.items, matched check_485532ed9ccc_30 e s = true) ∧
      (requiresAll check_485532ed9ccc_30.mode = true → ∀ s ∈ check_485532ed9ccc_30.items, accounted check_485532ed9ccc_30 e s = true) :=
  confirmed_iff check_485532ed9ccc_30 e
set_option maxRecDepth 4096 in
example : tests check_485532ed9ccc_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四十二条（节选）　事故调查组履行下列职责：（一）查明事故发生的经过、原因、人员伤亡情况及直接经济损失；（二）认定事故的性质和事故责任；（三）提出对事故责任者的处理建议；（四）总结事故教训，提出防范和整改措施；（五）提交事故调查报告。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_485532ed9ccc_42 : Rule :=
  ⟨"事故调查组履行下列职责：", .role, ["查明事故发生的经过、原因、人员伤亡情况及直接经济损失", "认定事故的性质和事故责任", "提出对事故责任者的处理建议", "总结事故教训，提出防范和整改措施", "提交事故调查报告"]⟩
theorem rule_485532ed9ccc_42 (e : Evidence) :
    confirmed check_485532ed9ccc_42 e = true ↔ e.sameCase = true ∧ e.common check_485532ed9ccc_42.head = .yes ∧
      (∃ s ∈ check_485532ed9ccc_42.items, matched check_485532ed9ccc_42 e s = true) ∧
      (requiresAll check_485532ed9ccc_42.mode = true → ∀ s ∈ check_485532ed9ccc_42.items, accounted check_485532ed9ccc_42 e s = true) :=
  confirmed_iff check_485532ed9ccc_42 e
set_option maxRecDepth 4096 in
example : tests check_485532ed9ccc_42 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第十二条（节选）　公民应当维护公共场所秩序，自觉遵守下列规定：（一）在公共场所言行举止文明，穿着要得体，不大声喧哗、不说粗言秽语；（二）不在禁烟场所吸烟；（三）等候服务时依次排队；（四）乘坐电梯、公共交通工具时按顺序上下，礼让老、弱、病、残、孕人员；（五）不从建筑物、车辆内向外抛洒物品；（六）在观看演出、比赛等活动时，有序进出场地，服从现场管理，文明喝彩助威，离开时随身带走垃圾；（七）不损坏路灯、垃圾箱、公交站牌、指示标牌、健身器材等公共设施；（八）开展健身、娱乐、宣传、销售、庆典等活动时，应当符合环境噪声管理有关规定，合理使用场地及设施设备，避免噪声扰民；（九）在医院、图书馆、博物馆、纪念馆、影剧院等公共场所内遵守秩序，不干扰他人；（十）在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范；（十一）其他相关规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_79ab1049284c_12 : Rule :=
  ⟨"公民应当维护公共场所秩序，自觉遵守下列规定：", .duty, ["在公共场所言行举止文明，穿着要得体，不大声喧哗、不说粗言秽语", "不在禁烟场所吸烟", "等候服务时依次排队", "乘坐电梯、公共交通工具时按顺序上下，礼让老、弱、病、残、孕人员", "不从建筑物、车辆内向外抛洒物品", "在观看演出、比赛等活动时，有序进出场地，服从现场管理，文明喝彩助威，离开时随身带走垃圾", "不损坏路灯、垃圾箱、公交站牌、指示标牌、健身器材等公共设施", "开展健身、娱乐、宣传、销售、庆典等活动时，应当符合环境噪声管理有关规定，合理使用场地及设施设备，避免噪声扰民", "在医院、图书馆、博物馆、纪念馆、影剧院等公共场所内遵守秩序，不干扰他人", "在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范", "其他相关规定"]⟩
theorem rule_79ab1049284c_12 (e : Evidence) :
    confirmed check_79ab1049284c_12 e = true ↔ e.sameCase = true ∧ e.common check_79ab1049284c_12.head = .yes ∧
      (∃ s ∈ check_79ab1049284c_12.items, matched check_79ab1049284c_12 e s = true) ∧
      (requiresAll check_79ab1049284c_12.mode = true → ∀ s ∈ check_79ab1049284c_12.items, accounted check_79ab1049284c_12 e s = true) :=
  confirmed_iff check_79ab1049284c_12 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第十七条（节选）　公民应当参与文明乡村建设，自觉遵守下列规定：（一）文明办理红白或其它喜事，不索要、收受高价彩礼，不大操大办，不铺张浪费；（二）不在公路上打场晒粮；（三）不随意丢弃病死畜禽、化肥农药及其包装物；（四）其他相关规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_79ab1049284c_17 : Rule :=
  ⟨"公民应当参与文明乡村建设，自觉遵守下列规定：", .duty, ["文明办理红白或其它喜事，不索要、收受高价彩礼，不大操大办，不铺张浪费", "不在公路上打场晒粮", "不随意丢弃病死畜禽、化肥农药及其包装物", "其他相关规定"]⟩
theorem rule_79ab1049284c_17 (e : Evidence) :
    confirmed check_79ab1049284c_17 e = true ↔ e.sameCase = true ∧ e.common check_79ab1049284c_17.head = .yes ∧
      (∃ s ∈ check_79ab1049284c_17.items, matched check_79ab1049284c_17 e s = true) ∧
      (requiresAll check_79ab1049284c_17.mode = true → ∀ s ∈ check_79ab1049284c_17.items, accounted check_79ab1049284c_17 e s = true) :=
  confirmed_iff check_79ab1049284c_17 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第二十三条（节选）　倡导文明健康绿色环保生活方式：（一）文明就餐，使用公勺、公筷，不酗酒、不浪费；（二）低碳生活，节约水、电、气、暖等资源；（三）绿色出行，优先选择公共交通工具；（四）崇尚科学，自觉抵制封建迷信活动；（五）倡导全民阅读，建设书香社会；（六）讲究卫生，养成健康生活习惯，科学预防疾病。
连续编号分项核对·列举事项的分项归属
-/
def check_79ab1049284c_23 : Rule :=
  ⟨"倡导文明健康绿色环保生活方式：", .candidate, ["文明就餐，使用公勺、公筷，不酗酒、不浪费", "低碳生活，节约水、电、气、暖等资源", "绿色出行，优先选择公共交通工具", "崇尚科学，自觉抵制封建迷信活动", "倡导全民阅读，建设书香社会", "讲究卫生，养成健康生活习惯，科学预防疾病"]⟩
theorem rule_79ab1049284c_23 (e : Evidence) :
    confirmed check_79ab1049284c_23 e = true ↔ e.sameCase = true ∧ e.common check_79ab1049284c_23.head = .yes ∧
      (∃ s ∈ check_79ab1049284c_23.items, matched check_79ab1049284c_23 e s = true) ∧
      (requiresAll check_79ab1049284c_23.mode = true → ∀ s ∈ check_79ab1049284c_23.items, accounted check_79ab1049284c_23 e s = true) :=
  confirmed_iff check_79ab1049284c_23 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
