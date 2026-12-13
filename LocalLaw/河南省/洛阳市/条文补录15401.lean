import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二条（节选）　本市辖区内，下列文物受国家保护：（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺、石刻、砖刻、木刻以及古脊椎动物、古人类和树木化石等；（二）与重大历史事件、革命运动和著名人物有关的，具有重要纪念意义、教育意义和史料价值的建筑物、遗址、纪念物；（三）历史上各时代珍贵的艺术品、工艺美术品；（四）重要的革命文献资料以及具有历史、艺术、科学价值的手稿、绘画、书法、古旧图书资料；（五）反映历史各时代、各民族社会制度、社会生产、社会生活的代表性实物；（六）风景名胜区内以及与历史事件、历史文物、历史传说、历史建筑物有关的古树、名木、古泉等。
连续编号分项核对·列举事项的分项归属
-/
def check_12c9344db151_2 : Rule :=
  ⟨"本市辖区内，下列文物受国家保护：", .candidate, ["具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺、石刻、砖刻、木刻以及古脊椎动物、古人类和树木化石等", "与重大历史事件、革命运动和著名人物有关的，具有重要纪念意义、教育意义和史料价值的建筑物、遗址、纪念物", "历史上各时代珍贵的艺术品、工艺美术品", "重要的革命文献资料以及具有历史、艺术、科学价值的手稿、绘画、书法、古旧图书资料", "反映历史各时代、各民族社会制度、社会生产、社会生活的代表性实物", "风景名胜区内以及与历史事件、历史文物、历史传说、历史建筑物有关的古树、名木、古泉等"]⟩
theorem rule_12c9344db151_2 (e : Evidence) :
    confirmed check_12c9344db151_2 e = true ↔ e.sameCase = true ∧ e.common check_12c9344db151_2.head = .yes ∧
      (∃ s ∈ check_12c9344db151_2.items, matched check_12c9344db151_2 e s = true) ∧
      (requiresAll check_12c9344db151_2.mode = true → ∀ s ∈ check_12c9344db151_2.items, accounted check_12c9344db151_2 e s = true) :=
  confirmed_iff check_12c9344db151_2 e
set_option maxRecDepth 4096 in
example : tests check_12c9344db151_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第二十条（节选）　管理专利工作的部门处理专利侵权纠纷和查处假冒专利行为，可以行使以下职权：（一）询问当事人、利害关系人和证人；（二）查阅、复制与案件有关的档案、合同、图纸、账簿、发票以及其他有关资料；（三）对与案件有关的场所实施现场勘验检查；（四）抽样取证与案件有关的物品；（五）对有证据证明是假冒专利的产品，可以查封或者扣押；（六）调查与案件有关的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_a1bbd7e17e95_20 : Rule :=
  ⟨"管理专利工作的部门处理专利侵权纠纷和查处假冒专利行为，可以行使以下职权：", .candidate, ["询问当事人、利害关系人和证人", "查阅、复制与案件有关的档案、合同、图纸、账簿、发票以及其他有关资料", "对与案件有关的场所实施现场勘验检查", "抽样取证与案件有关的物品", "对有证据证明是假冒专利的产品，可以查封或者扣押", "调查与案件有关的其他情况"]⟩
theorem rule_a1bbd7e17e95_20 (e : Evidence) :
    confirmed check_a1bbd7e17e95_20 e = true ↔ e.sameCase = true ∧ e.common check_a1bbd7e17e95_20.head = .yes ∧
      (∃ s ∈ check_a1bbd7e17e95_20.items, matched check_a1bbd7e17e95_20 e s = true) ∧
      (requiresAll check_a1bbd7e17e95_20.mode = true → ∀ s ∈ check_a1bbd7e17e95_20.items, accounted check_a1bbd7e17e95_20 e s = true) :=
  confirmed_iff check_a1bbd7e17e95_20 e
set_option maxRecDepth 4096 in
example : tests check_a1bbd7e17e95_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十八条（节选）　历史文化名城保护对象的责任人按照下列规定确定：（一）历史文化名镇、名村、街区，传统风貌区的保护责任人为所在地县（市、区）人民政府；县（市、区）人民政府设立了保护管理机构的，该机构按照批准的职责履行保护责任；（二）历史建筑的所有权人为保护责任人；所有权人不明但有使用人的，使用人为保护责任人；所有权人不明且使用人不明的，县（市、区）人民政府应当指定保护责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_1729a8f7a203_28 : Rule :=
  ⟨"历史文化名城保护对象的责任人按照下列规定确定：", .candidate, ["历史文化名镇、名村、街区，传统风貌区的保护责任人为所在地县（市、区）人民政府；县（市、区）人民政府设立了保护管理机构的，该机构按照批准的职责履行保护责任", "历史建筑的所有权人为保护责任人；所有权人不明但有使用人的，使用人为保护责任人；所有权人不明且使用人不明的，县（市、区）人民政府应当指定保护责任人"]⟩
theorem rule_1729a8f7a203_28 (e : Evidence) :
    confirmed check_1729a8f7a203_28 e = true ↔ e.sameCase = true ∧ e.common check_1729a8f7a203_28.head = .yes ∧
      (∃ s ∈ check_1729a8f7a203_28.items, matched check_1729a8f7a203_28 e s = true) ∧
      (requiresAll check_1729a8f7a203_28.mode = true → ∀ s ∈ check_1729a8f7a203_28.items, accounted check_1729a8f7a203_28 e s = true) :=
  confirmed_iff check_1729a8f7a203_28 e
set_option maxRecDepth 4096 in
example : tests check_1729a8f7a203_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十八条（节选）　古树名木实行养护责任制，按照下列规定确定责任主体：（一）机关、团体、企事业单位用地范围内的古树名木，由所在单位负责养护；（二）铁路、公路、河堤和水库用地范围内的古树名木，由铁路、公路和水利工程管理单位负责养护；（三）城镇住宅小区、居民院落的古树名木，由所有权人负责养护，所有权人可以委托物业管理公司或者专业机构养护；（四）城市街巷、绿地、公园以及其他公共设施用地范围内的古树名木，由其管理机构负责养护；（五）林业场圃、风景名胜区、森林公园、自然保护区范围内的古树名木，由其管理机构负责养护；（六）文物保护单位、宗教活动场所用地范围内的古树名木，由其管理机构负责养护；（七）农村承包土地上的古树名木，由承包人负责养护。
连续编号分项核对·列举事项的分项归属
-/
def check_e841f9f58b3b_18 : Rule :=
  ⟨"古树名木实行养护责任制，按照下列规定确定责任主体：", .candidate, ["机关、团体、企事业单位用地范围内的古树名木，由所在单位负责养护", "铁路、公路、河堤和水库用地范围内的古树名木，由铁路、公路和水利工程管理单位负责养护", "城镇住宅小区、居民院落的古树名木，由所有权人负责养护，所有权人可以委托物业管理公司或者专业机构养护", "城市街巷、绿地、公园以及其他公共设施用地范围内的古树名木，由其管理机构负责养护", "林业场圃、风景名胜区、森林公园、自然保护区范围内的古树名木，由其管理机构负责养护", "文物保护单位、宗教活动场所用地范围内的古树名木，由其管理机构负责养护", "农村承包土地上的古树名木，由承包人负责养护"]⟩
theorem rule_e841f9f58b3b_18 (e : Evidence) :
    confirmed check_e841f9f58b3b_18 e = true ↔ e.sameCase = true ∧ e.common check_e841f9f58b3b_18.head = .yes ∧
      (∃ s ∈ check_e841f9f58b3b_18.items, matched check_e841f9f58b3b_18 e s = true) ∧
      (requiresAll check_e841f9f58b3b_18.mode = true → ∀ s ∈ check_e841f9f58b3b_18.items, accounted check_e841f9f58b3b_18 e s = true) :=
  confirmed_iff check_e841f9f58b3b_18 e
set_option maxRecDepth 4096 in
example : tests check_e841f9f58b3b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第十九条（节选）　城市绿化的保护和管理，按照下列规定分工负责：（一）居住区外的公园绿地、防护绿地、道路绿地及行道树由市、县、区城市绿化行政主管部门或者同级人民政府指定的部门负责；（二）生产绿地由其经营单位负责；（三）单位附属绿地由该单位负责；（四）居住区绿地实行物业管理的，由物业服务企业负责；未实行物业管理的，由其所在地的乡（镇）人民政府、街道办事处负责，县、区财政应当给予适当补助；（五）铁路、河渠、水库管理范围内的绿地，由相关主管部门负责。
连续编号分项核对·列举事项的分项归属
-/
def check_c00ed16539d1_19 : Rule :=
  ⟨"城市绿化的保护和管理，按照下列规定分工负责：", .candidate, ["居住区外的公园绿地、防护绿地、道路绿地及行道树由市、县、区城市绿化行政主管部门或者同级人民政府指定的部门负责", "生产绿地由其经营单位负责", "单位附属绿地由该单位负责", "居住区绿地实行物业管理的，由物业服务企业负责；未实行物业管理的，由其所在地的乡（镇）人民政府、街道办事处负责，县、区财政应当给予适当补助", "铁路、河渠、水库管理范围内的绿地，由相关主管部门负责"]⟩
theorem rule_c00ed16539d1_19 (e : Evidence) :
    confirmed check_c00ed16539d1_19 e = true ↔ e.sameCase = true ∧ e.common check_c00ed16539d1_19.head = .yes ∧
      (∃ s ∈ check_c00ed16539d1_19.items, matched check_c00ed16539d1_19 e s = true) ∧
      (requiresAll check_c00ed16539d1_19.mode = true → ∀ s ∈ check_c00ed16539d1_19.items, accounted check_c00ed16539d1_19 e s = true) :=
  confirmed_iff check_c00ed16539d1_19 e
set_option maxRecDepth 4096 in
example : tests check_c00ed16539d1_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十三条（节选）　在市政设施管理范围内的下列行为，应当事先报经市政设施行政主管部门批准：（一）临时占道，挖掘道路，增开路口；（二）新建、改（扩）建各种管线、杆（塔）线、地面设备、建（构）筑物等；（三）利用道路、桥涵、杆塔等设施设置标语、广告、挂浮物、安装线路和设备等；（四）利用城市道路试刹车；（五）行驶履带车、铁轮车或超限车辆；（六）占用、挖掘沟渠等排水设施；（七）将用户排水管道接入城市排水管网或者加压排水。
连续编号分项核对·列举事项的分项归属
-/
def check_9ed1898c7425_23 : Rule :=
  ⟨"在市政设施管理范围内的下列行为，应当事先报经市政设施行政主管部门批准：", .candidate, ["临时占道，挖掘道路，增开路口", "新建、改（扩）建各种管线、杆（塔）线、地面设备、建（构）筑物等", "利用道路、桥涵、杆塔等设施设置标语、广告、挂浮物、安装线路和设备等", "利用城市道路试刹车", "行驶履带车、铁轮车或超限车辆", "占用、挖掘沟渠等排水设施", "将用户排水管道接入城市排水管网或者加压排水"]⟩
theorem rule_9ed1898c7425_23 (e : Evidence) :
    confirmed check_9ed1898c7425_23 e = true ↔ e.sameCase = true ∧ e.common check_9ed1898c7425_23.head = .yes ∧
      (∃ s ∈ check_9ed1898c7425_23.items, matched check_9ed1898c7425_23 e s = true) ∧
      (requiresAll check_9ed1898c7425_23.mode = true → ∀ s ∈ check_9ed1898c7425_23.items, accounted check_9ed1898c7425_23 e s = true) :=
  confirmed_iff check_9ed1898c7425_23 e
set_option maxRecDepth 4096 in
example : tests check_9ed1898c7425_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第六条（节选）　政府投资项目主要适用于以下领域：（一）城乡公共基础设施建设；（二）城乡公共管理和公益性社会事业建设；（三）保护和改善环境；（四）推进科技进步和高新技术产业化。
连续编号分项核对·列举事项的分项归属
-/
def check_7af87f512e5e_6 : Rule :=
  ⟨"政府投资项目主要适用于以下领域：", .candidate, ["城乡公共基础设施建设", "城乡公共管理和公益性社会事业建设", "保护和改善环境", "推进科技进步和高新技术产业化"]⟩
theorem rule_7af87f512e5e_6 (e : Evidence) :
    confirmed check_7af87f512e5e_6 e = true ↔ e.sameCase = true ∧ e.common check_7af87f512e5e_6.head = .yes ∧
      (∃ s ∈ check_7af87f512e5e_6.items, matched check_7af87f512e5e_6 e s = true) ∧
      (requiresAll check_7af87f512e5e_6.mode = true → ∀ s ∈ check_7af87f512e5e_6.items, accounted check_7af87f512e5e_6 e s = true) :=
  confirmed_iff check_7af87f512e5e_6 e
set_option maxRecDepth 4096 in
example : tests check_7af87f512e5e_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第六条（节选）　文化广电和旅游部门负责民宿业发展统筹、指导和协调等工作：（一）负责民宿业发展联席会议日常工作；（二）会同自然资源和规划等部门拟定民宿业发展规划，明确空间布局、区域特色、集群发展和生态保护等要求；（三）协同市场监管、公安、卫生健康等部门，制定民宿业地方标准，规范服务质量、卫生条件、消防安全、信息公示等事项，建立动态评估调整机制；（四）依据国家、省和市级标准，开展民宿等级评定，将获评等级民宿纳入旅游路线推荐名录；（五）统计民宿业信息，调查研究民宿业发展中遇到的问题，向政府提出意见建议；（六）指导成立民宿行业协会，加强行业服务管理。
连续编号分项核对·列举事项的分项归属
-/
def check_b15aa76890a7_6 : Rule :=
  ⟨"文化广电和旅游部门负责民宿业发展统筹、指导和协调等工作：", .candidate, ["负责民宿业发展联席会议日常工作", "会同自然资源和规划等部门拟定民宿业发展规划，明确空间布局、区域特色、集群发展和生态保护等要求", "协同市场监管、公安、卫生健康等部门，制定民宿业地方标准，规范服务质量、卫生条件、消防安全、信息公示等事项，建立动态评估调整机制", "依据国家、省和市级标准，开展民宿等级评定，将获评等级民宿纳入旅游路线推荐名录", "统计民宿业信息，调查研究民宿业发展中遇到的问题，向政府提出意见建议", "指导成立民宿行业协会，加强行业服务管理"]⟩
theorem rule_b15aa76890a7_6 (e : Evidence) :
    confirmed check_b15aa76890a7_6 e = true ↔ e.sameCase = true ∧ e.common check_b15aa76890a7_6.head = .yes ∧
      (∃ s ∈ check_b15aa76890a7_6.items, matched check_b15aa76890a7_6 e s = true) ∧
      (requiresAll check_b15aa76890a7_6.mode = true → ∀ s ∈ check_b15aa76890a7_6.items, accounted check_b15aa76890a7_6 e s = true) :=
  confirmed_iff check_b15aa76890a7_6 e
set_option maxRecDepth 4096 in
example : tests check_b15aa76890a7_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第十二条（节选）　本条例第十一条规定范围以外，符合下列条件的，经申请可以列入名录：（一）能够反映洛阳三彩烧制技艺的窑址、工坊，以及洛阳三彩博物馆、艺术馆、传承展示馆（所）、文创园等；（二）具有洛阳三彩文化价值的重要实物、艺术品、文献、手稿、图书、影像资料等；（三）具有洛阳三彩文化价值的制作技艺以及能够熟练掌握、运用和传承相关技艺的技艺代表人；（四）具有洛阳三彩文化价值的民间文学、艺术和民俗等；（五）获得知识产权保护的洛阳三彩发明创造和作品；（六）洛阳三彩知名品牌、老字号等；（七）需要保护的其他洛阳三彩文化资源。
连续编号分项核对·列举事项的分项归属
-/
def check_5bb76533898f_12 : Rule :=
  ⟨"本条例第十一条规定范围以外，符合下列条件的，经申请可以列入名录：", .candidate, ["能够反映洛阳三彩烧制技艺的窑址、工坊，以及洛阳三彩博物馆、艺术馆、传承展示馆（所）、文创园等", "具有洛阳三彩文化价值的重要实物、艺术品、文献、手稿、图书、影像资料等", "具有洛阳三彩文化价值的制作技艺以及能够熟练掌握、运用和传承相关技艺的技艺代表人", "具有洛阳三彩文化价值的民间文学、艺术和民俗等", "获得知识产权保护的洛阳三彩发明创造和作品", "洛阳三彩知名品牌、老字号等", "需要保护的其他洛阳三彩文化资源"]⟩
theorem rule_5bb76533898f_12 (e : Evidence) :
    confirmed check_5bb76533898f_12 e = true ↔ e.sameCase = true ∧ e.common check_5bb76533898f_12.head = .yes ∧
      (∃ s ∈ check_5bb76533898f_12.items, matched check_5bb76533898f_12 e s = true) ∧
      (requiresAll check_5bb76533898f_12.mode = true → ∀ s ∈ check_5bb76533898f_12.items, accounted check_5bb76533898f_12 e s = true) :=
  confirmed_iff check_5bb76533898f_12 e
set_option maxRecDepth 4096 in
example : tests check_5bb76533898f_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第二十四条（节选）　登记管理机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：（一）拒绝或者故意刁难符合条件的登记申请人，或者无正当理由未在法定时间内办理完毕登记事项的；（二）违反国务院《社会团体登记管理条例》和本办法规定，为不具备条件的社会团体发放证书的；（三）向社会团体非法收取费用的；（四）超越职权或者不按规定对社会团体进行监督检查的。
连续编号分项核对·择一事由的触发
-/
def check_9c37f08165b3_24 : Rule :=
  ⟨"登记管理机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：", .reason, ["拒绝或者故意刁难符合条件的登记申请人，或者无正当理由未在法定时间内办理完毕登记事项的", "违反国务院《社会团体登记管理条例》和本办法规定，为不具备条件的社会团体发放证书的", "向社会团体非法收取费用的", "超越职权或者不按规定对社会团体进行监督检查的"]⟩
theorem rule_9c37f08165b3_24 (e : Evidence) :
    confirmed check_9c37f08165b3_24 e = true ↔ e.sameCase = true ∧ e.common check_9c37f08165b3_24.head = .yes ∧
      (∃ s ∈ check_9c37f08165b3_24.items, matched check_9c37f08165b3_24 e s = true) ∧
      (requiresAll check_9c37f08165b3_24.mode = true → ∀ s ∈ check_9c37f08165b3_24.items, accounted check_9c37f08165b3_24 e s = true) :=
  confirmed_iff check_9c37f08165b3_24 e
set_option maxRecDepth 4096 in
example : tests check_9c37f08165b3_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第十一条（节选）　下列取用水单位或者个人实行计划用水管理：（一）纳入取水许可管理的；（二）使用公共管网供水达到规定用水规模的非居民用水单位；（三）法律、法规规定的其他应当纳入计划用水管理的。
连续编号分项核对·列举事项的分项归属
-/
def check_e0e9044255aa_11 : Rule :=
  ⟨"下列取用水单位或者个人实行计划用水管理：", .candidate, ["纳入取水许可管理的", "使用公共管网供水达到规定用水规模的非居民用水单位", "法律、法规规定的其他应当纳入计划用水管理的"]⟩
theorem rule_e0e9044255aa_11 (e : Evidence) :
    confirmed check_e0e9044255aa_11 e = true ↔ e.sameCase = true ∧ e.common check_e0e9044255aa_11.head = .yes ∧
      (∃ s ∈ check_e0e9044255aa_11.items, matched check_e0e9044255aa_11 e s = true) ∧
      (requiresAll check_e0e9044255aa_11.mode = true → ∀ s ∈ check_e0e9044255aa_11.items, accounted check_e0e9044255aa_11 e s = true) :=
  confirmed_iff check_e0e9044255aa_11 e
set_option maxRecDepth 4096 in
example : tests check_e0e9044255aa_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十七条（节选）　下列新建工程，应当配套建设中水设施：（一）建筑面积在二万平方米以上且设计日用水量在三百立方米以上的宾馆、饭店、商店、公寓、综合性服务楼等建筑；（二）建筑面积在三万平方米以上且设计日用水量在四百立方米以上的机关、科研单位、大专院校、医疗机构和大型综合性文化、体育场所；（三）建筑面积在五万平方米以上且设计日用水量在一千立方米以上的住宅小区。
连续编号分项核对·列举事项的分项归属
-/
def check_e0e9044255aa_27 : Rule :=
  ⟨"下列新建工程，应当配套建设中水设施：", .candidate, ["建筑面积在二万平方米以上且设计日用水量在三百立方米以上的宾馆、饭店、商店、公寓、综合性服务楼等建筑", "建筑面积在三万平方米以上且设计日用水量在四百立方米以上的机关、科研单位、大专院校、医疗机构和大型综合性文化、体育场所", "建筑面积在五万平方米以上且设计日用水量在一千立方米以上的住宅小区"]⟩
theorem rule_e0e9044255aa_27 (e : Evidence) :
    confirmed check_e0e9044255aa_27 e = true ↔ e.sameCase = true ∧ e.common check_e0e9044255aa_27.head = .yes ∧
      (∃ s ∈ check_e0e9044255aa_27.items, matched check_e0e9044255aa_27 e s = true) ∧
      (requiresAll check_e0e9044255aa_27.mode = true → ∀ s ∈ check_e0e9044255aa_27.items, accounted check_e0e9044255aa_27 e s = true) :=
  confirmed_iff check_e0e9044255aa_27 e
set_option maxRecDepth 4096 in
example : tests check_e0e9044255aa_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第四十五条（节选）　公安机关交通管理部门应当在报纸、公安机关交通管理网站等媒体上公告下列事项：（一）车辆被扣留，逾期不接受处理的；（二）机动车登记证书、行驶证被撤销、注销的；（三）机动车驾驶证因记满十二分被停止使用的；（四）机动车驾驶证被吊销、注销的；（五）单位多次发生重大交通事故的；（六）拒不接受处理并且无法查实其真实身份的非机动车驾驶人、行人的违法行为；（七）其他需要公告的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1a070ede4f66_45 : Rule :=
  ⟨"公安机关交通管理部门应当在报纸、公安机关交通管理网站等媒体上公告下列事项：", .candidate, ["车辆被扣留，逾期不接受处理的", "机动车登记证书、行驶证被撤销、注销的", "机动车驾驶证因记满十二分被停止使用的", "机动车驾驶证被吊销、注销的", "单位多次发生重大交通事故的", "拒不接受处理并且无法查实其真实身份的非机动车驾驶人、行人的违法行为", "其他需要公告的事项"]⟩
theorem rule_1a070ede4f66_45 (e : Evidence) :
    confirmed check_1a070ede4f66_45 e = true ↔ e.sameCase = true ∧ e.common check_1a070ede4f66_45.head = .yes ∧
      (∃ s ∈ check_1a070ede4f66_45.items, matched check_1a070ede4f66_45 e s = true) ∧
      (requiresAll check_1a070ede4f66_45.mode = true → ∀ s ∈ check_1a070ede4f66_45.items, accounted check_1a070ede4f66_45 e s = true) :=
  confirmed_iff check_1a070ede4f66_45 e
set_option maxRecDepth 4096 in
example : tests check_1a070ede4f66_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二十一条（节选）　在下列地点，禁止游行、示威队伍停留：（一）长途汽车站，电车、公共汽车停车场，医院、消防队门前；（二）商业繁华地带；（三）铁路道口、道路交叉口、桥梁、隧道。
连续编号分项核对·列举禁令的行为命中
-/
def check_75a7336ad78d_21 : Rule :=
  ⟨"在下列地点，禁止游行、示威队伍停留：", .prohibited, ["长途汽车站，电车、公共汽车停车场，医院、消防队门前", "商业繁华地带", "铁路道口、道路交叉口、桥梁、隧道"]⟩
theorem rule_75a7336ad78d_21 (e : Evidence) :
    confirmed check_75a7336ad78d_21 e = true ↔ e.sameCase = true ∧ e.common check_75a7336ad78d_21.head = .yes ∧
      (∃ s ∈ check_75a7336ad78d_21.items, matched check_75a7336ad78d_21 e s = true) ∧
      (requiresAll check_75a7336ad78d_21.mode = true → ∀ s ∈ check_75a7336ad78d_21.items, accounted check_75a7336ad78d_21 e s = true) :=
  confirmed_iff check_75a7336ad78d_21 e
set_option maxRecDepth 4096 in
example : tests check_75a7336ad78d_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当对下列单位和个人给予表彰和奖励：（一）从事非物质文化遗产抢救、挖掘、收集、整理、教学、宣传、出版、研究工作成绩显著的；（二）将个人收藏的重要非物质文化遗产资料或者实物捐赠给国家的；（三）对从事非物质文化遗产的传承做出突出贡献的；（四）检举、揭发、制止破坏非物质文化遗产行为有功的。
连续编号分项核对·列举事项的分项归属
-/
def check_aef6dd94e169_21 : Rule :=
  ⟨"市、县（市、区）人民政府应当对下列单位和个人给予表彰和奖励：", .candidate, ["从事非物质文化遗产抢救、挖掘、收集、整理、教学、宣传、出版、研究工作成绩显著的", "将个人收藏的重要非物质文化遗产资料或者实物捐赠给国家的", "对从事非物质文化遗产的传承做出突出贡献的", "检举、揭发、制止破坏非物质文化遗产行为有功的"]⟩
theorem rule_aef6dd94e169_21 (e : Evidence) :
    confirmed check_aef6dd94e169_21 e = true ↔ e.sameCase = true ∧ e.common check_aef6dd94e169_21.head = .yes ∧
      (∃ s ∈ check_aef6dd94e169_21.items, matched check_aef6dd94e169_21 e s = true) ∧
      (requiresAll check_aef6dd94e169_21.mode = true → ∀ s ∈ check_aef6dd94e169_21.items, accounted check_aef6dd94e169_21 e s = true) :=
  confirmed_iff check_aef6dd94e169_21 e
set_option maxRecDepth 4096 in
example : tests check_aef6dd94e169_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
