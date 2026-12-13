import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第十二条（节选）　市场监管部门根据已经取得的证据，在对涉嫌假冒专利行为进行查处时，有权采取下列措施：（一）询问有关当事人，调查与涉嫌违法行为有关的情况；（二）对当事人涉嫌违法行为的场所实施现场检查；（三）查阅、复制与涉嫌违法行为有关的合同、发票、账簿以及其他有关资料；（四）检查与涉嫌违法行为有关的产品；（五）对有证据证明是假冒专利的产品，可以依法查封或者扣押；（六）委托有关单位或者专家进行技术检测、鉴定；（七）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_44591fc634ca_12 : Rule :=
  ⟨"市场监管部门根据已经取得的证据，在对涉嫌假冒专利行为进行查处时，有权采取下列措施：", .candidate, ["询问有关当事人，调查与涉嫌违法行为有关的情况", "对当事人涉嫌违法行为的场所实施现场检查", "查阅、复制与涉嫌违法行为有关的合同、发票、账簿以及其他有关资料", "检查与涉嫌违法行为有关的产品", "对有证据证明是假冒专利的产品，可以依法查封或者扣押", "委托有关单位或者专家进行技术检测、鉴定", "法律、法规规定的其他措施"]⟩
theorem rule_44591fc634ca_12 (e : Evidence) :
    confirmed check_44591fc634ca_12 e = true ↔ e.sameCase = true ∧ e.common check_44591fc634ca_12.head = .yes ∧
      (∃ s ∈ check_44591fc634ca_12.items, matched check_44591fc634ca_12 e s = true) ∧
      (requiresAll check_44591fc634ca_12.mode = true → ∀ s ∈ check_44591fc634ca_12.items, accounted check_44591fc634ca_12 e s = true) :=
  confirmed_iff check_44591fc634ca_12 e
set_option maxRecDepth 4096 in
example : tests check_44591fc634ca_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第十八条（节选）　下列专利纠纷，当事人可以请求市市场监管部门调解：（一）侵犯专利权的赔偿数额纠纷；（二）专利申请权和专利权归属纠纷；（三）发明人、设计人资格纠纷；（四）职务发明创造的发明人、设计人的奖励和报酬纠纷；（五）发明专利申请公布后，专利权授予前使用发明而未支付适当费用的纠纷；（六）其他专利纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_44591fc634ca_18 : Rule :=
  ⟨"下列专利纠纷，当事人可以请求市市场监管部门调解：", .candidate, ["侵犯专利权的赔偿数额纠纷", "专利申请权和专利权归属纠纷", "发明人、设计人资格纠纷", "职务发明创造的发明人、设计人的奖励和报酬纠纷", "发明专利申请公布后，专利权授予前使用发明而未支付适当费用的纠纷", "其他专利纠纷"]⟩
theorem rule_44591fc634ca_18 (e : Evidence) :
    confirmed check_44591fc634ca_18 e = true ↔ e.sameCase = true ∧ e.common check_44591fc634ca_18.head = .yes ∧
      (∃ s ∈ check_44591fc634ca_18.items, matched check_44591fc634ca_18 e s = true) ∧
      (requiresAll check_44591fc634ca_18.mode = true → ∀ s ∈ check_44591fc634ca_18.items, accounted check_44591fc634ca_18 e s = true) :=
  confirmed_iff check_44591fc634ca_18 e
set_option maxRecDepth 4096 in
example : tests check_44591fc634ca_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十条（节选）　禁止生产、销售下列产品：（一）国家明令淘汰的；（二）伪造或者冒用他人的厂名、厂址、产地、防伪标识、条形码的；（三）伪造、冒用或者转让认证证书（标志）、名优标志、生产（制造）许可证（准产证）证书（标志）、检验合格证等质量标志的；（四）掺杂、掺假、以假充真，以旧充新，以次充好，或者以不合格产品冒充合格产品的；（五）以本条第一、二、三、四项产品为主要部件组装的；（六）失效、变质的，超过保存（保质）期、安全使用期或者失效日期的，或者伪造生产日期、安全使用期、失效日期的；（七）法律、法规禁止生产、销售的其他产品。
连续编号分项核对·列举禁令的行为命中
-/
def check_6c9af649edd1_10 : Rule :=
  ⟨"禁止生产、销售下列产品：", .prohibited, ["国家明令淘汰的", "伪造或者冒用他人的厂名、厂址、产地、防伪标识、条形码的", "伪造、冒用或者转让认证证书（标志）、名优标志、生产（制造）许可证（准产证）证书（标志）、检验合格证等质量标志的", "掺杂、掺假、以假充真，以旧充新，以次充好，或者以不合格产品冒充合格产品的", "以本条第一、二、三、四项产品为主要部件组装的", "失效、变质的，超过保存（保质）期、安全使用期或者失效日期的，或者伪造生产日期、安全使用期、失效日期的", "法律、法规禁止生产、销售的其他产品"]⟩
theorem rule_6c9af649edd1_10 (e : Evidence) :
    confirmed check_6c9af649edd1_10 e = true ↔ e.sameCase = true ∧ e.common check_6c9af649edd1_10.head = .yes ∧
      (∃ s ∈ check_6c9af649edd1_10.items, matched check_6c9af649edd1_10 e s = true) ∧
      (requiresAll check_6c9af649edd1_10.mode = true → ∀ s ∈ check_6c9af649edd1_10.items, accounted check_6c9af649edd1_10 e s = true) :=
  confirmed_iff check_6c9af649edd1_10 e
set_option maxRecDepth 4096 in
example : tests check_6c9af649edd1_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第二十五条（节选）　城市供水管网覆盖区域，供水单位应当具有法人资格，依法取得取水许可证和卫生许可证，并遵守下列规定：（一）具备水质检测能力，供水水质应当符合国家生活饮用水卫生标准；（二）供水管网压力符合国家相关要求；（三）安装的结算水表符合国家计量规定并依法进行首次强制检定、周期检定、到期轮换和维护管理；（四）制定供水应急预案和安全管理制度，开展公共供水设施检查维护、安全风险评估和隐患排查整治；（五）净水、水泵运行、水质检验等关键岗位人员应当满足卫生健康管理要求；（六）法律、法规和规章规定的其他要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_2b41c3236617_25 : Rule :=
  ⟨"城市供水管网覆盖区域，供水单位应当具有法人资格，依法取得取水许可证和卫生许可证，并遵守下列规定：", .duty, ["具备水质检测能力，供水水质应当符合国家生活饮用水卫生标准", "供水管网压力符合国家相关要求", "安装的结算水表符合国家计量规定并依法进行首次强制检定、周期检定、到期轮换和维护管理", "制定供水应急预案和安全管理制度，开展公共供水设施检查维护、安全风险评估和隐患排查整治", "净水、水泵运行、水质检验等关键岗位人员应当满足卫生健康管理要求", "法律、法规和规章规定的其他要求"]⟩
theorem rule_2b41c3236617_25 (e : Evidence) :
    confirmed check_2b41c3236617_25 e = true ↔ e.sameCase = true ∧ e.common check_2b41c3236617_25.head = .yes ∧
      (∃ s ∈ check_2b41c3236617_25.items, matched check_2b41c3236617_25 e s = true) ∧
      (requiresAll check_2b41c3236617_25.mode = true → ∀ s ∈ check_2b41c3236617_25.items, accounted check_2b41c3236617_25 e s = true) :=
  confirmed_iff check_2b41c3236617_25 e
set_option maxRecDepth 4096 in
example : tests check_2b41c3236617_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第九条（节选）　下列区域和场所应当按照相关标准、规范，依据规划在符合条件的点位设置公厕：（一）城市道路、市政广场、公共绿地、商业街、文化街、火车客运站、汽车客运站、机场、码头、轨道交通站、公交首末站、文体设施、大型商场、集贸市场、展览馆、政务大厅、医院、旅游景点、加油（气）站、充电站等；（二）村（农村新型社区）、农村集中居住区等农村地区公共场所以及人口较集中的区域；（三）其他按照规定应当设置公厕的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_a88d2e34a41d_9 : Rule :=
  ⟨"下列区域和场所应当按照相关标准、规范，依据规划在符合条件的点位设置公厕：", .candidate, ["城市道路、市政广场、公共绿地、商业街、文化街、火车客运站、汽车客运站、机场、码头、轨道交通站、公交首末站、文体设施、大型商场、集贸市场、展览馆、政务大厅、医院、旅游景点、加油（气）站、充电站等", "村（农村新型社区）、农村集中居住区等农村地区公共场所以及人口较集中的区域", "其他按照规定应当设置公厕的场所"]⟩
theorem rule_a88d2e34a41d_9 (e : Evidence) :
    confirmed check_a88d2e34a41d_9 e = true ↔ e.sameCase = true ∧ e.common check_a88d2e34a41d_9.head = .yes ∧
      (∃ s ∈ check_a88d2e34a41d_9.items, matched check_a88d2e34a41d_9 e s = true) ∧
      (requiresAll check_a88d2e34a41d_9.mode = true → ∀ s ∈ check_a88d2e34a41d_9.items, accounted check_a88d2e34a41d_9 e s = true) :=
  confirmed_iff check_a88d2e34a41d_9 e
set_option maxRecDepth 4096 in
example : tests check_a88d2e34a41d_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二十三条（节选）　公园管理机构履行下列职责:(一)建立健全公园管理制度;(二)依法制定游园须知;(三)保持园内设备、设施完好;(四)加强安全管理，维护公园正常游览秩序;(五)保护公园财产和景观，对破坏公园财产及景观的行为进行制止，并要求行为人赔偿损失;(六)按照价格行政管理部门批准的项目、标准收费;(七)为游客提供文明、周到、方便的服务;(八)法律、法规、规章规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_150ddaea0c1c_23 : Rule :=
  ⟨"公园管理机构履行下列职责:", .role, ["建立健全公园管理制度", "依法制定游园须知", "保持园内设备、设施完好", "加强安全管理，维护公园正常游览秩序", "保护公园财产和景观，对破坏公园财产及景观的行为进行制止，并要求行为人赔偿损失", "按照价格行政管理部门批准的项目、标准收费", "为游客提供文明、周到、方便的服务", "法律、法规、规章规定的其他职责"]⟩
theorem rule_150ddaea0c1c_23 (e : Evidence) :
    confirmed check_150ddaea0c1c_23 e = true ↔ e.sameCase = true ∧ e.common check_150ddaea0c1c_23.head = .yes ∧
      (∃ s ∈ check_150ddaea0c1c_23.items, matched check_150ddaea0c1c_23 e s = true) ∧
      (requiresAll check_150ddaea0c1c_23.mode = true → ∀ s ∈ check_150ddaea0c1c_23.items, accounted check_150ddaea0c1c_23 e s = true) :=
  confirmed_iff check_150ddaea0c1c_23 e
set_option maxRecDepth 4096 in
example : tests check_150ddaea0c1c_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第十二条（节选）　下列事项，由市人民代表大会制定法规：（一）法律规定由市人民代表大会制定的；（二）规范市人民代表大会自身活动的；（三）本市需要制定法规予以规范的重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_13842227fe27_12 : Rule :=
  ⟨"下列事项，由市人民代表大会制定法规：", .candidate, ["法律规定由市人民代表大会制定的", "规范市人民代表大会自身活动的", "本市需要制定法规予以规范的重大事项"]⟩
theorem rule_13842227fe27_12 (e : Evidence) :
    confirmed check_13842227fe27_12 e = true ↔ e.sameCase = true ∧ e.common check_13842227fe27_12.head = .yes ∧
      (∃ s ∈ check_13842227fe27_12.items, matched check_13842227fe27_12 e s = true) ∧
      (requiresAll check_13842227fe27_12.mode = true → ∀ s ∈ check_13842227fe27_12.items, accounted check_13842227fe27_12 e s = true) :=
  confirmed_iff check_13842227fe27_12 e
set_option maxRecDepth 4096 in
example : tests check_13842227fe27_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第六十八条（节选）　有关部门或者单位对未取得城乡规划相关证书或者违法进行建设活动的建设项目，办理相关手续或者提供相关服务，且有下列情形之一的，由有权机关依据职权责令改正，通报批评，依法追究责任：（一）对未取得选址意见书的建设单位核发建设项目批准或者核准文件的；（二）在国有土地使用权出让合同中未确定规划条件，或者擅自修改国有土地使用权出让合同中规划条件的。
连续编号分项核对·择一事由的触发
-/
def check_e8fa2328d344_68 : Rule :=
  ⟨"有关部门或者单位对未取得城乡规划相关证书或者违法进行建设活动的建设项目，办理相关手续或者提供相关服务，且有下列情形之一的，由有权机关依据职权责令改正，通报批评，依法追究责任：", .reason, ["对未取得选址意见书的建设单位核发建设项目批准或者核准文件的", "在国有土地使用权出让合同中未确定规划条件，或者擅自修改国有土地使用权出让合同中规划条件的"]⟩
theorem rule_e8fa2328d344_68 (e : Evidence) :
    confirmed check_e8fa2328d344_68 e = true ↔ e.sameCase = true ∧ e.common check_e8fa2328d344_68.head = .yes ∧
      (∃ s ∈ check_e8fa2328d344_68.items, matched check_e8fa2328d344_68 e s = true) ∧
      (requiresAll check_e8fa2328d344_68.mode = true → ∀ s ∈ check_e8fa2328d344_68.items, accounted check_e8fa2328d344_68 e s = true) :=
  confirmed_iff check_e8fa2328d344_68 e
set_option maxRecDepth 4096 in
example : tests check_e8fa2328d344_68 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第四十条（节选）　城市轨道交通运营单位应当按照下列要求向乘客提供信息服务：（一）通过广播、电子显示屏等向乘客提供列车到达、间隔以及安全提示等信息；（二）在车站醒目处公布首末班车行车时刻、列车运行状况提示和换乘指示；（三）在车厢内醒目处张贴乘客守则；（四）调整首末班车行车时间或者因故延误，及时通过多种信息发布方式告知乘客；（五）建立乘客遗失物招领信息查询平台，及时发布乘客遗失物招领信息；自招领信息发布之日起一年内无人认领的，移送市公安机关处理。
连续编号分项核对·列举事项的分项归属
-/
def check_41d7b33bcc53_40 : Rule :=
  ⟨"城市轨道交通运营单位应当按照下列要求向乘客提供信息服务：", .candidate, ["通过广播、电子显示屏等向乘客提供列车到达、间隔以及安全提示等信息", "在车站醒目处公布首末班车行车时刻、列车运行状况提示和换乘指示", "在车厢内醒目处张贴乘客守则", "调整首末班车行车时间或者因故延误，及时通过多种信息发布方式告知乘客", "建立乘客遗失物招领信息查询平台，及时发布乘客遗失物招领信息；自招领信息发布之日起一年内无人认领的，移送市公安机关处理"]⟩
theorem rule_41d7b33bcc53_40 (e : Evidence) :
    confirmed check_41d7b33bcc53_40 e = true ↔ e.sameCase = true ∧ e.common check_41d7b33bcc53_40.head = .yes ∧
      (∃ s ∈ check_41d7b33bcc53_40.items, matched check_41d7b33bcc53_40 e s = true) ∧
      (requiresAll check_41d7b33bcc53_40.mode = true → ∀ s ∈ check_41d7b33bcc53_40.items, accounted check_41d7b33bcc53_40 e s = true) :=
  confirmed_iff check_41d7b33bcc53_40 e
set_option maxRecDepth 4096 in
example : tests check_41d7b33bcc53_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第四十五条（节选）　乘客应当遵守下列票务规则：（一）持有效车票进站乘车；（二）按照国家和省市有关规定享受免费乘车待遇的乘客，凭有效证件，经城市轨道交通运营单位查验后，可以免费乘车；（三）身高1.3米以下的儿童免费乘车；（四）城市轨道交通因故障不能运行的，乘客有权持有效车票要求城市轨道交通运营单位按照当次购票金额退还票款；（五）乘客应当接受城市轨道交通运营单位的票务稽查，不得无票、持无效车票、冒用他人乘车证件或者持伪造证件乘车；持单程票的乘客在出站时应当将车票交还。
连续编号分项核对·逐项要求的履行记录
-/
def check_41d7b33bcc53_45 : Rule :=
  ⟨"乘客应当遵守下列票务规则：", .duty, ["持有效车票进站乘车", "按照国家和省市有关规定享受免费乘车待遇的乘客，凭有效证件，经城市轨道交通运营单位查验后，可以免费乘车", "身高1.3米以下的儿童免费乘车", "城市轨道交通因故障不能运行的，乘客有权持有效车票要求城市轨道交通运营单位按照当次购票金额退还票款", "乘客应当接受城市轨道交通运营单位的票务稽查，不得无票、持无效车票、冒用他人乘车证件或者持伪造证件乘车；持单程票的乘客在出站时应当将车票交还"]⟩
theorem rule_41d7b33bcc53_45 (e : Evidence) :
    confirmed check_41d7b33bcc53_45 e = true ↔ e.sameCase = true ∧ e.common check_41d7b33bcc53_45.head = .yes ∧
      (∃ s ∈ check_41d7b33bcc53_45.items, matched check_41d7b33bcc53_45 e s = true) ∧
      (requiresAll check_41d7b33bcc53_45.mode = true → ∀ s ∈ check_41d7b33bcc53_45.items, accounted check_41d7b33bcc53_45 e s = true) :=
  confirmed_iff check_41d7b33bcc53_45 e
set_option maxRecDepth 4096 in
example : tests check_41d7b33bcc53_45 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十一条（节选）　下列区域为地铁、轻轨的控制保护区范围：（一）地下车站和隧道结构外边线外侧五十米内；（二）地面车站和地面线路、高架车站和高架线路结构外边线外侧三十米内；（三）出入口、风亭、冷却塔、直升电梯、控制中心、主变电所、线缆管沟等建（构）筑物外边线和车辆基地用地范围外侧十米内；（四）过江（河）隧道结构外边线外侧一百米内。
连续编号分项核对·列举事项的分项归属
-/
def check_41d7b33bcc53_51 : Rule :=
  ⟨"下列区域为地铁、轻轨的控制保护区范围：", .candidate, ["地下车站和隧道结构外边线外侧五十米内", "地面车站和地面线路、高架车站和高架线路结构外边线外侧三十米内", "出入口、风亭、冷却塔、直升电梯、控制中心、主变电所、线缆管沟等建（构）筑物外边线和车辆基地用地范围外侧十米内", "过江（河）隧道结构外边线外侧一百米内"]⟩
theorem rule_41d7b33bcc53_51 (e : Evidence) :
    confirmed check_41d7b33bcc53_51 e = true ↔ e.sameCase = true ∧ e.common check_41d7b33bcc53_51.head = .yes ∧
      (∃ s ∈ check_41d7b33bcc53_51.items, matched check_41d7b33bcc53_51 e s = true) ∧
      (requiresAll check_41d7b33bcc53_51.mode = true → ∀ s ∈ check_41d7b33bcc53_51.items, accounted check_41d7b33bcc53_51 e s = true) :=
  confirmed_iff check_41d7b33bcc53_51 e
set_option maxRecDepth 4096 in
example : tests check_41d7b33bcc53_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第六十六条（节选）　乘客有下列行为之一的，由城市轨道交通运营单位按照下列规定处理：（一）违反本条例第四十一条第一至六项规定之一的，责令改正，拒不改正的，处五十元以上二百元以下罚款；（二）违反本条例第四十三条第三至五项规定之一的，拒绝其乘车，已乘车的，责令其下车，处五十元以上二百元以下罚款。
连续编号分项核对·择一事由的触发
-/
def check_41d7b33bcc53_66 : Rule :=
  ⟨"乘客有下列行为之一的，由城市轨道交通运营单位按照下列规定处理：", .reason, ["违反本条例第四十一条第一至六项规定之一的，责令改正，拒不改正的，处五十元以上二百元以下罚款", "违反本条例第四十三条第三至五项规定之一的，拒绝其乘车，已乘车的，责令其下车，处五十元以上二百元以下罚款"]⟩
theorem rule_41d7b33bcc53_66 (e : Evidence) :
    confirmed check_41d7b33bcc53_66 e = true ↔ e.sameCase = true ∧ e.common check_41d7b33bcc53_66.head = .yes ∧
      (∃ s ∈ check_41d7b33bcc53_66.items, matched check_41d7b33bcc53_66 e s = true) ∧
      (requiresAll check_41d7b33bcc53_66.mode = true → ∀ s ∈ check_41d7b33bcc53_66.items, accounted check_41d7b33bcc53_66 e s = true) :=
  confirmed_iff check_41d7b33bcc53_66 e
set_option maxRecDepth 4096 in
example : tests check_41d7b33bcc53_66 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第四十五条（节选）　因国家组织重大活动的需要，市人民政府可以决定在部分区域采取下列应急措施：（一）责令涉及大气污染物排放工序的企业停产或者限产；（二）限制部分机动车行驶、限制部分非道路移动机械使用、暂时停止涉及大气污染排放的建设工序等临时管控措施；（三）国家、四川省人民政府规定的其他应急措施。
连续编号分项核对·列举事项的分项归属
-/
def check_e5d34c41c2db_45 : Rule :=
  ⟨"因国家组织重大活动的需要，市人民政府可以决定在部分区域采取下列应急措施：", .candidate, ["责令涉及大气污染物排放工序的企业停产或者限产", "限制部分机动车行驶、限制部分非道路移动机械使用、暂时停止涉及大气污染排放的建设工序等临时管控措施", "国家、四川省人民政府规定的其他应急措施"]⟩
theorem rule_e5d34c41c2db_45 (e : Evidence) :
    confirmed check_e5d34c41c2db_45 e = true ↔ e.sameCase = true ∧ e.common check_e5d34c41c2db_45.head = .yes ∧
      (∃ s ∈ check_e5d34c41c2db_45.items, matched check_e5d34c41c2db_45 e s = true) ∧
      (requiresAll check_e5d34c41c2db_45.mode = true → ∀ s ∈ check_e5d34c41c2db_45.items, accounted check_e5d34c41c2db_45 e s = true) :=
  confirmed_iff check_e5d34c41c2db_45 e
set_option maxRecDepth 4096 in
example : tests check_e5d34c41c2db_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第二十四条（节选）　承运建筑垃圾的运输企业，应当在实施运输十日前，持下列材料向建筑垃圾运出地的公安机关交通管理部门申请办理《建筑垃圾处置（运输）证》：（一）《建筑垃圾处置（排放）证》；（二）建筑垃圾运输合同；（三）《建筑垃圾运输申报表》；（四）与建设单位或者施工单位签订的安全承诺书。
连续编号分项核对·列举事项的分项归属
-/
def check_56daf865b7ca_24 : Rule :=
  ⟨"承运建筑垃圾的运输企业，应当在实施运输十日前，持下列材料向建筑垃圾运出地的公安机关交通管理部门申请办理《建筑垃圾处置（运输）证》：", .candidate, ["《建筑垃圾处置（排放）证》", "建筑垃圾运输合同", "《建筑垃圾运输申报表》", "与建设单位或者施工单位签订的安全承诺书"]⟩
theorem rule_56daf865b7ca_24 (e : Evidence) :
    confirmed check_56daf865b7ca_24 e = true ↔ e.sameCase = true ∧ e.common check_56daf865b7ca_24.head = .yes ∧
      (∃ s ∈ check_56daf865b7ca_24.items, matched check_56daf865b7ca_24 e s = true) ∧
      (requiresAll check_56daf865b7ca_24.mode = true → ∀ s ∈ check_56daf865b7ca_24.items, accounted check_56daf865b7ca_24 e s = true) :=
  confirmed_iff check_56daf865b7ca_24 e
set_option maxRecDepth 4096 in
example : tests check_56daf865b7ca_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第三十三条（节选）　下列区域不得设置建筑垃圾固定消纳场：（一）地质结构不良、地层破碎、活动断层或者有滑动崩塌危险的地区；（二）基本农田；（三）环城生态区、饮用水水源保护区；（四）河流、湖泊、水库等水域保护区；（五）法律、法规、规章规定不得设置的其他区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_56daf865b7ca_33 : Rule :=
  ⟨"下列区域不得设置建筑垃圾固定消纳场：", .prohibited, ["地质结构不良、地层破碎、活动断层或者有滑动崩塌危险的地区", "基本农田", "环城生态区、饮用水水源保护区", "河流、湖泊、水库等水域保护区", "法律、法规、规章规定不得设置的其他区域"]⟩
theorem rule_56daf865b7ca_33 (e : Evidence) :
    confirmed check_56daf865b7ca_33 e = true ↔ e.sameCase = true ∧ e.common check_56daf865b7ca_33.head = .yes ∧
      (∃ s ∈ check_56daf865b7ca_33.items, matched check_56daf865b7ca_33 e s = true) ∧
      (requiresAll check_56daf865b7ca_33.mode = true → ∀ s ∈ check_56daf865b7ca_33.items, accounted check_56daf865b7ca_33 e s = true) :=
  confirmed_iff check_56daf865b7ca_33 e
set_option maxRecDepth 4096 in
example : tests check_56daf865b7ca_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第四十二条（节选）　相关部门按照下列职责分工，对建筑垃圾排放、运输、消纳等处置行为实施监督管理：（一）城市管理行政主管部门应当加强建筑垃圾处置监督管理工作，依法对发生在城市道路上的建筑垃圾运输过程中的撒漏、污染行为实施处罚；（二）建设行政主管部门应当对施工现场内的建筑垃圾排放行为进行监督管理，依法对排放过程中发生的污染行为实施处罚；（三）交通运输行政主管部门应当对建筑垃圾运输企业的道路运输经营行为进行监督管理，依法对运输企业的道路运输经营违法行为和发生在公路上的建筑垃圾运输过程中的撒漏、污染行为实施处罚；（四）公安机关交通管理部门应当对建筑垃圾运输中的道路交通安全行为进行监督管理，依法对运输车辆的道路交通安全违法行为实施处罚。
连续编号分项核对·列举事项的分项归属
-/
def check_56daf865b7ca_42 : Rule :=
  ⟨"相关部门按照下列职责分工，对建筑垃圾排放、运输、消纳等处置行为实施监督管理：", .candidate, ["城市管理行政主管部门应当加强建筑垃圾处置监督管理工作，依法对发生在城市道路上的建筑垃圾运输过程中的撒漏、污染行为实施处罚", "建设行政主管部门应当对施工现场内的建筑垃圾排放行为进行监督管理，依法对排放过程中发生的污染行为实施处罚", "交通运输行政主管部门应当对建筑垃圾运输企业的道路运输经营行为进行监督管理，依法对运输企业的道路运输经营违法行为和发生在公路上的建筑垃圾运输过程中的撒漏、污染行为实施处罚", "公安机关交通管理部门应当对建筑垃圾运输中的道路交通安全行为进行监督管理，依法对运输车辆的道路交通安全违法行为实施处罚"]⟩
theorem rule_56daf865b7ca_42 (e : Evidence) :
    confirmed check_56daf865b7ca_42 e = true ↔ e.sameCase = true ∧ e.common check_56daf865b7ca_42.head = .yes ∧
      (∃ s ∈ check_56daf865b7ca_42.items, matched check_56daf865b7ca_42 e s = true) ∧
      (requiresAll check_56daf865b7ca_42.mode = true → ∀ s ∈ check_56daf865b7ca_42.items, accounted check_56daf865b7ca_42 e s = true) :=
  confirmed_iff check_56daf865b7ca_42 e
set_option maxRecDepth 4096 in
example : tests check_56daf865b7ca_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第十二条（节选）　房屋使用安全责任人应当对房屋及其附属设施设备承担下列使用安全责任：（一）检查、维修、养护等日常管理；（二）安全鉴定；（三）白蚁防治；（四）加固、改造；（五）危险治理；（六）其他保障房屋及其附属设施设备使用安全的必要措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_fdf4e9e1e583_12 : Rule :=
  ⟨"房屋使用安全责任人应当对房屋及其附属设施设备承担下列使用安全责任：", .duty, ["检查、维修、养护等日常管理", "安全鉴定", "白蚁防治", "加固、改造", "危险治理", "其他保障房屋及其附属设施设备使用安全的必要措施"]⟩
theorem rule_fdf4e9e1e583_12 (e : Evidence) :
    confirmed check_fdf4e9e1e583_12 e = true ↔ e.sameCase = true ∧ e.common check_fdf4e9e1e583_12.head = .yes ∧
      (∃ s ∈ check_fdf4e9e1e583_12.items, matched check_fdf4e9e1e583_12 e s = true) ∧
      (requiresAll check_fdf4e9e1e583_12.mode = true → ∀ s ∈ check_fdf4e9e1e583_12.items, accounted check_fdf4e9e1e583_12 e s = true) :=
  confirmed_iff check_fdf4e9e1e583_12 e
set_option maxRecDepth 4096 in
example : tests check_fdf4e9e1e583_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十条（节选）　政务服务、医疗机构、金融机构、景区管理机构、公共服务企业等窗口单位应当采取下列措施，参与文明行为促进活动：（一）根据本行业、本单位特点，制定、完善和实施文明服务规范；（二）公开服务承诺和办事流程，合理设置服务网点和服务窗口；（三）优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务；（四）其他符合窗口单位服务规范要求的相关措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_fb6b8ec3676f_20 : Rule :=
  ⟨"政务服务、医疗机构、金融机构、景区管理机构、公共服务企业等窗口单位应当采取下列措施，参与文明行为促进活动：", .duty, ["根据本行业、本单位特点，制定、完善和实施文明服务规范", "公开服务承诺和办事流程，合理设置服务网点和服务窗口", "优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务", "其他符合窗口单位服务规范要求的相关措施"]⟩
theorem rule_fb6b8ec3676f_20 (e : Evidence) :
    confirmed check_fb6b8ec3676f_20 e = true ↔ e.sameCase = true ∧ e.common check_fb6b8ec3676f_20.head = .yes ∧
      (∃ s ∈ check_fb6b8ec3676f_20.items, matched check_fb6b8ec3676f_20 e s = true) ∧
      (requiresAll check_fb6b8ec3676f_20.mode = true → ∀ s ∈ check_fb6b8ec3676f_20.items, accounted check_fb6b8ec3676f_20 e s = true) :=
  confirmed_iff check_fb6b8ec3676f_20 e
set_option maxRecDepth 4096 in
example : tests check_fb6b8ec3676f_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第三十三条（节选）　法律援助主要采取下列形式：（一）法律咨询、代拟法律文书；（二）刑事辩护、刑事代理、刑事法律帮助；（三）民事、行政诉讼代理；（四）非诉讼法律事务代理；（五）已受理的法律援助案件需要进行的公证、司法鉴定；（六）法律法规规定的其他形式。
连续编号分项核对·列举事项的分项归属
-/
def check_05f22fa19209_33 : Rule :=
  ⟨"法律援助主要采取下列形式：", .candidate, ["法律咨询、代拟法律文书", "刑事辩护、刑事代理、刑事法律帮助", "民事、行政诉讼代理", "非诉讼法律事务代理", "已受理的法律援助案件需要进行的公证、司法鉴定", "法律法规规定的其他形式"]⟩
theorem rule_05f22fa19209_33 (e : Evidence) :
    confirmed check_05f22fa19209_33 e = true ↔ e.sameCase = true ∧ e.common check_05f22fa19209_33.head = .yes ∧
      (∃ s ∈ check_05f22fa19209_33.items, matched check_05f22fa19209_33 e s = true) ∧
      (requiresAll check_05f22fa19209_33.mode = true → ∀ s ∈ check_05f22fa19209_33.items, accounted check_05f22fa19209_33 e s = true) :=
  confirmed_iff check_05f22fa19209_33 e
set_option maxRecDepth 4096 in
example : tests check_05f22fa19209_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第三十九条（节选）　烟草专卖行政主管部门的工作人员有下列行为之一的，给予行政处分：（一）不符合许可条件给予许可或者超越职权许可的；（二）发现违反本条例的违法行为不依法予以查处的；（三）索贿、受贿或者接受可能影响公正执行职务的不当利益的；（四）其他滥用职权、徇私舞弊、玩忽职守的行为。
连续编号分项核对·择一事由的触发
-/
def check_ccabcc784b16_39 : Rule :=
  ⟨"烟草专卖行政主管部门的工作人员有下列行为之一的，给予行政处分：", .reason, ["不符合许可条件给予许可或者超越职权许可的", "发现违反本条例的违法行为不依法予以查处的", "索贿、受贿或者接受可能影响公正执行职务的不当利益的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_ccabcc784b16_39 (e : Evidence) :
    confirmed check_ccabcc784b16_39 e = true ↔ e.sameCase = true ∧ e.common check_ccabcc784b16_39.head = .yes ∧
      (∃ s ∈ check_ccabcc784b16_39.items, matched check_ccabcc784b16_39 e s = true) ∧
      (requiresAll check_ccabcc784b16_39.mode = true → ∀ s ∈ check_ccabcc784b16_39.items, accounted check_ccabcc784b16_39 e s = true) :=
  confirmed_iff check_ccabcc784b16_39 e
set_option maxRecDepth 4096 in
example : tests check_ccabcc784b16_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第二十一条（节选）　业主在物业管理活动中，享有下列权利：（一）要求物业服务人按照物业服务合同的约定提供服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则、建筑物及其附属设施维修资金管理公约的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督业主共有资金的管理和使用；（十）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_82d30cd49249_21 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .candidate, ["要求物业服务人按照物业服务合同的约定提供服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则、建筑物及其附属设施维修资金管理公约的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督业主共有资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_82d30cd49249_21 (e : Evidence) :
    confirmed check_82d30cd49249_21 e = true ↔ e.sameCase = true ∧ e.common check_82d30cd49249_21.head = .yes ∧
      (∃ s ∈ check_82d30cd49249_21.items, matched check_82d30cd49249_21 e s = true) ∧
      (requiresAll check_82d30cd49249_21.mode = true → ∀ s ∈ check_82d30cd49249_21.items, accounted check_82d30cd49249_21 e s = true) :=
  confirmed_iff check_82d30cd49249_21 e
set_option maxRecDepth 4096 in
example : tests check_82d30cd49249_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第四十四条（节选）　生活垃圾应当按照下列规定分类处理：（一）可回收物交由再生资源回收利用企业或者资源综合利用企业进行循环利用或者再生利用；（二）有害垃圾采用无害化方式处理，其中，属于危险废物的，交由具有危险废物处置经营许可证的单位进行无害化处理；（三）厨余垃圾采用产沼、堆肥等处理方式进行资源化利用、无害化处理；（四）其他垃圾由具有相应资质条件的处理单位采用焚烧、卫生填埋等方式实施无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_2a90d6335968_44 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理：", .candidate, ["可回收物交由再生资源回收利用企业或者资源综合利用企业进行循环利用或者再生利用", "有害垃圾采用无害化方式处理，其中，属于危险废物的，交由具有危险废物处置经营许可证的单位进行无害化处理", "厨余垃圾采用产沼、堆肥等处理方式进行资源化利用、无害化处理", "其他垃圾由具有相应资质条件的处理单位采用焚烧、卫生填埋等方式实施无害化处理"]⟩
theorem rule_2a90d6335968_44 (e : Evidence) :
    confirmed check_2a90d6335968_44 e = true ↔ e.sameCase = true ∧ e.common check_2a90d6335968_44.head = .yes ∧
      (∃ s ∈ check_2a90d6335968_44.items, matched check_2a90d6335968_44 e s = true) ∧
      (requiresAll check_2a90d6335968_44.mode = true → ∀ s ∈ check_2a90d6335968_44.items, accounted check_2a90d6335968_44 e s = true) :=
  confirmed_iff check_2a90d6335968_44 e
set_option maxRecDepth 4096 in
example : tests check_2a90d6335968_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第二十五条（节选）　对行政执法机关实行行政执法责任制采取下列方式予以监督：（一）现场检查、重点和专项调查；（二）调阅执法案卷和其他有关文书；（三）对行政执法人员进行抽查考核；（四）受理对有关行政执法行为的申诉、投诉和举报；（五）法律、法规和规章规定的其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_007131cf00a5_25 : Rule :=
  ⟨"对行政执法机关实行行政执法责任制采取下列方式予以监督：", .candidate, ["现场检查、重点和专项调查", "调阅执法案卷和其他有关文书", "对行政执法人员进行抽查考核", "受理对有关行政执法行为的申诉、投诉和举报", "法律、法规和规章规定的其他方式"]⟩
theorem rule_007131cf00a5_25 (e : Evidence) :
    confirmed check_007131cf00a5_25 e = true ↔ e.sameCase = true ∧ e.common check_007131cf00a5_25.head = .yes ∧
      (∃ s ∈ check_007131cf00a5_25.items, matched check_007131cf00a5_25 e s = true) ∧
      (requiresAll check_007131cf00a5_25.mode = true → ∀ s ∈ check_007131cf00a5_25.items, accounted check_007131cf00a5_25 e s = true) :=
  confirmed_iff check_007131cf00a5_25 e
set_option maxRecDepth 4096 in
example : tests check_007131cf00a5_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第三十条（节选）　在行政执法活动中，行政执法人员违法执法造成后果时，按下列规定确定责任人：（一）承办人违法执法的，由承办人承担责任；（二）因审核人、批准人更改或者授意更改事实、证据和承办人的意见而造成违法执法的，由审核人、批准人承担责任；（三）审核人、批准人未纠正承办人的违法执法行为，造成批准错误的，由承办人、审核人、批准人分别承担相应责任；（四）行政执法机关授意承办人违法执法的，由该行政执法机关负责人承担主要责任；（五）对应当提请行政执法机关集体研究决定的重大案件而不提请研究，并造成违法执法的，由承办人或者有关负责人承担责任；（六）行政执法机关集体研究决定造成违法执法的，由行政执法机关负责人承担责任；（七）上级行政执法机关维持下级行政执法机关的错误决定，由该上、下两级行政执法机关的有关人员分别承担责任；上级行政执法机关改变下级行政执法机关决定造成违法执法的，由上级行政执法机关的有关人员承担责任。
连续编号分项核对·列举事项的分项归属
-/
def check_007131cf00a5_30 : Rule :=
  ⟨"在行政执法活动中，行政执法人员违法执法造成后果时，按下列规定确定责任人：", .candidate, ["承办人违法执法的，由承办人承担责任", "因审核人、批准人更改或者授意更改事实、证据和承办人的意见而造成违法执法的，由审核人、批准人承担责任", "审核人、批准人未纠正承办人的违法执法行为，造成批准错误的，由承办人、审核人、批准人分别承担相应责任", "行政执法机关授意承办人违法执法的，由该行政执法机关负责人承担主要责任", "对应当提请行政执法机关集体研究决定的重大案件而不提请研究，并造成违法执法的，由承办人或者有关负责人承担责任", "行政执法机关集体研究决定造成违法执法的，由行政执法机关负责人承担责任", "上级行政执法机关维持下级行政执法机关的错误决定，由该上、下两级行政执法机关的有关人员分别承担责任；上级行政执法机关改变下级行政执法机关决定造成违法执法的，由上级行政执法机关的有关人员承担责任"]⟩
theorem rule_007131cf00a5_30 (e : Evidence) :
    confirmed check_007131cf00a5_30 e = true ↔ e.sameCase = true ∧ e.common check_007131cf00a5_30.head = .yes ∧
      (∃ s ∈ check_007131cf00a5_30.items, matched check_007131cf00a5_30 e s = true) ∧
      (requiresAll check_007131cf00a5_30.mode = true → ∀ s ∈ check_007131cf00a5_30.items, accounted check_007131cf00a5_30 e s = true) :=
  confirmed_iff check_007131cf00a5_30 e
set_option maxRecDepth 4096 in
example : tests check_007131cf00a5_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三条（节选）　本条例所称违法建设，是指违反城乡规划法律法规的规定，在城乡规划区内进行的建筑物、构筑物、城市道路、管线和其他工程建设，包括下列情形：（一）未取得建设工程规划许可手续或者未按照建设工程规划许可手续的规定进行建设的；（二）未取得乡村建设规划许可手续或者未按照乡村建设规划许可手续的规定进行建设的；（三）未经批准进行临时建设或者未按照批准内容进行临时建设的，或者临时建筑物、构筑物超过批准期限不拆除的；（四）其他违反城乡规划法律法规规定的。
连续编号分项核对·列举事项的分项归属
-/
def check_f71d83d87f9e_3 : Rule :=
  ⟨"本条例所称违法建设，是指违反城乡规划法律法规的规定，在城乡规划区内进行的建筑物、构筑物、城市道路、管线和其他工程建设，包括下列情形：", .candidate, ["未取得建设工程规划许可手续或者未按照建设工程规划许可手续的规定进行建设的", "未取得乡村建设规划许可手续或者未按照乡村建设规划许可手续的规定进行建设的", "未经批准进行临时建设或者未按照批准内容进行临时建设的，或者临时建筑物、构筑物超过批准期限不拆除的", "其他违反城乡规划法律法规规定的"]⟩
theorem rule_f71d83d87f9e_3 (e : Evidence) :
    confirmed check_f71d83d87f9e_3 e = true ↔ e.sameCase = true ∧ e.common check_f71d83d87f9e_3.head = .yes ∧
      (∃ s ∈ check_f71d83d87f9e_3.items, matched check_f71d83d87f9e_3 e s = true) ∧
      (requiresAll check_f71d83d87f9e_3.mode = true → ∀ s ∈ check_f71d83d87f9e_3.items, accounted check_f71d83d87f9e_3 e s = true) :=
  confirmed_iff check_f71d83d87f9e_3 e
set_option maxRecDepth 4096 in
example : tests check_f71d83d87f9e_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第三十一条（节选）　本市灌区水环境质量应当依据国家要求达到并优于以下标准：（一）纳入国家和四川省考核的监测断面水质全部达到目标要求；（二）完成国家及四川省规定的城市建成区黑臭水体治理目标；（三）县级以上城市集中式饮用水水源水质完全达到或者优于Ⅲ类水质标准；（四）地下水质量考核点位水质级别保持稳定且极差比例控制在百分之十以内。
连续编号分项核对·列举事项的分项归属
-/
def check_54ccddac04ca_31 : Rule :=
  ⟨"本市灌区水环境质量应当依据国家要求达到并优于以下标准：", .candidate, ["纳入国家和四川省考核的监测断面水质全部达到目标要求", "完成国家及四川省规定的城市建成区黑臭水体治理目标", "县级以上城市集中式饮用水水源水质完全达到或者优于Ⅲ类水质标准", "地下水质量考核点位水质级别保持稳定且极差比例控制在百分之十以内"]⟩
theorem rule_54ccddac04ca_31 (e : Evidence) :
    confirmed check_54ccddac04ca_31 e = true ↔ e.sameCase = true ∧ e.common check_54ccddac04ca_31.head = .yes ∧
      (∃ s ∈ check_54ccddac04ca_31.items, matched check_54ccddac04ca_31 e s = true) ∧
      (requiresAll check_54ccddac04ca_31.mode = true → ∀ s ∈ check_54ccddac04ca_31.items, accounted check_54ccddac04ca_31 e s = true) :=
  confirmed_iff check_54ccddac04ca_31 e
set_option maxRecDepth 4096 in
example : tests check_54ccddac04ca_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
