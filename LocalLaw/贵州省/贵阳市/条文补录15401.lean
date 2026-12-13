import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十一条（节选）　设立人民调解委员会的单位或者组织根据需要可以聘请符合下列条件的人员担任调解员：（一）具有完全民事行为能力；（二）遵守法律，为人公正；（三）联系群众，热心人民调解工作；（四）具有一定法律、政策水平和文化水平。
连续编号分项核对·列举事项的分项归属
-/
def check_619a5241e8c3_11 : Rule :=
  ⟨"设立人民调解委员会的单位或者组织根据需要可以聘请符合下列条件的人员担任调解员：", .candidate, ["具有完全民事行为能力", "遵守法律，为人公正", "联系群众，热心人民调解工作", "具有一定法律、政策水平和文化水平"]⟩
theorem rule_619a5241e8c3_11 (e : Evidence) :
    confirmed check_619a5241e8c3_11 e = true ↔ e.sameCase = true ∧ e.common check_619a5241e8c3_11.head = .yes ∧
      (∃ s ∈ check_619a5241e8c3_11.items, matched check_619a5241e8c3_11 e s = true) ∧
      (requiresAll check_619a5241e8c3_11.mode = true → ∀ s ∈ check_619a5241e8c3_11.items, accounted check_619a5241e8c3_11 e s = true) :=
  confirmed_iff check_619a5241e8c3_11 e
set_option maxRecDepth 4096 in
example : tests check_619a5241e8c3_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十五条（节选）　人民调解委员会受理和调解公民之间、公民与法人和其他社会组织之间的下列民间纠纷：（一）婚姻、家庭、邻里纠纷；（二）人身侵权、损害赔偿、债权债务纠纷；（三）土地、山林承包经营纠纷；（四）劳动争议纠纷；（五）涉及民事权利义务的其他纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_619a5241e8c3_15 : Rule :=
  ⟨"人民调解委员会受理和调解公民之间、公民与法人和其他社会组织之间的下列民间纠纷：", .candidate, ["婚姻、家庭、邻里纠纷", "人身侵权、损害赔偿、债权债务纠纷", "土地、山林承包经营纠纷", "劳动争议纠纷", "涉及民事权利义务的其他纠纷"]⟩
theorem rule_619a5241e8c3_15 (e : Evidence) :
    confirmed check_619a5241e8c3_15 e = true ↔ e.sameCase = true ∧ e.common check_619a5241e8c3_15.head = .yes ∧
      (∃ s ∈ check_619a5241e8c3_15.items, matched check_619a5241e8c3_15 e s = true) ∧
      (requiresAll check_619a5241e8c3_15.mode = true → ∀ s ∈ check_619a5241e8c3_15.items, accounted check_619a5241e8c3_15 e s = true) :=
  confirmed_iff check_619a5241e8c3_15 e
set_option maxRecDepth 4096 in
example : tests check_619a5241e8c3_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三十五条（节选）　建立健全城乡规划督察员制度，城乡规划督察员负责对所派驻地下列城乡规划工作进行督察：（一）城乡规划法律、法规和有关政策的贯彻执行情况；（二）城乡规划的编制、审批、实施、修改情况；（三）重要基础设施、公共服务设施规划选址以及用地情况；（四）历史建筑、山体、水源保护区和风景名胜区的规划保护情况；（五）城乡规划违法行为的查处情况；（六）公众反映强烈的城乡规划管理问题。
连续编号分项核对·列举事项的分项归属
-/
def check_134f0ac6503e_35 : Rule :=
  ⟨"建立健全城乡规划督察员制度，城乡规划督察员负责对所派驻地下列城乡规划工作进行督察：", .candidate, ["城乡规划法律、法规和有关政策的贯彻执行情况", "城乡规划的编制、审批、实施、修改情况", "重要基础设施、公共服务设施规划选址以及用地情况", "历史建筑、山体、水源保护区和风景名胜区的规划保护情况", "城乡规划违法行为的查处情况", "公众反映强烈的城乡规划管理问题"]⟩
theorem rule_134f0ac6503e_35 (e : Evidence) :
    confirmed check_134f0ac6503e_35 e = true ↔ e.sameCase = true ∧ e.common check_134f0ac6503e_35.head = .yes ∧
      (∃ s ∈ check_134f0ac6503e_35.items, matched check_134f0ac6503e_35 e s = true) ∧
      (requiresAll check_134f0ac6503e_35.mode = true → ∀ s ∈ check_134f0ac6503e_35.items, accounted check_134f0ac6503e_35 e s = true) :=
  confirmed_iff check_134f0ac6503e_35 e
set_option maxRecDepth 4096 in
example : tests check_134f0ac6503e_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第五十条（节选）　本条例中下列用语的含义：（一）生活垃圾，是指在日常生活或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物；（二）生活垃圾分类设施，是指具备生活垃圾分类功能，满足分类投放、收集、贮存、运输、利用、处理需求的场地、建（构）筑物、设施、设备，包括生活垃圾收集容器、收集站（点）、转运场（站）、回收站（点）、处理场所及其相关设施设备等；（三）再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物。
连续编号分项核对·列举事项的分项归属
-/
def check_2e9920133357_50 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["生活垃圾，是指在日常生活或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物", "生活垃圾分类设施，是指具备生活垃圾分类功能，满足分类投放、收集、贮存、运输、利用、处理需求的场地、建（构）筑物、设施、设备，包括生活垃圾收集容器、收集站（点）、转运场（站）、回收站（点）、处理场所及其相关设施设备等", "再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物"]⟩
theorem rule_2e9920133357_50 (e : Evidence) :
    confirmed check_2e9920133357_50 e = true ↔ e.sameCase = true ∧ e.common check_2e9920133357_50.head = .yes ∧
      (∃ s ∈ check_2e9920133357_50.items, matched check_2e9920133357_50 e s = true) ∧
      (requiresAll check_2e9920133357_50.mode = true → ∀ s ∈ check_2e9920133357_50.items, accounted check_2e9920133357_50 e s = true) :=
  confirmed_iff check_2e9920133357_50 e
set_option maxRecDepth 4096 in
example : tests check_2e9920133357_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第十七条（节选）　可能出现重污染天气时，县级以上人民政府和管委会除执行《中华人民共和国生态环境法典》规定的应急措施外，还可以根据应急需要采取下列措施：（一）增加对施工工地和城市道路的洒水抑尘次数；（二）中小学校、托幼机构停课；（三）有条件的医疗机构增设相关疾病门诊。
连续编号分项核对·列举事项的分项归属
-/
def check_660c78b131a2_17 : Rule :=
  ⟨"可能出现重污染天气时，县级以上人民政府和管委会除执行《中华人民共和国生态环境法典》规定的应急措施外，还可以根据应急需要采取下列措施：", .candidate, ["增加对施工工地和城市道路的洒水抑尘次数", "中小学校、托幼机构停课", "有条件的医疗机构增设相关疾病门诊"]⟩
theorem rule_660c78b131a2_17 (e : Evidence) :
    confirmed check_660c78b131a2_17 e = true ↔ e.sameCase = true ∧ e.common check_660c78b131a2_17.head = .yes ∧
      (∃ s ∈ check_660c78b131a2_17.items, matched check_660c78b131a2_17 e s = true) ∧
      (requiresAll check_660c78b131a2_17.mode = true → ∀ s ∈ check_660c78b131a2_17.items, accounted check_660c78b131a2_17 e s = true) :=
  confirmed_iff check_660c78b131a2_17 e
set_option maxRecDepth 4096 in
example : tests check_660c78b131a2_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第四十五条（节选）　本办法中下列用语的含义是：（一）中心城区，是指东起小碧乡、永乐乡、东风镇，西至朱昌镇、金华镇、久安乡、石板镇，南起党武乡、孟关乡，北至麦架镇、沙文镇、都拉乡闭合范围以内的区域，城市总体规划对该范围有调整的，按照调整后的范围执行；（二）重污染天气，是指空气质量指数（AQI）大于或者等于201时的天气；（三）静风，是指风速小于等于0.2米每秒；（四）逆温，是指气温随海拔高度增加而升高的反常现象（正常条件下，大气温度随海拔高度增加而下降，每上升100米，温度降低0.6℃左右）；（五）高污染燃料，是指原散煤、洗选煤、蜂窝煤、焦炭、木炭、煤矸石、煤泥、煤焦油、重油、渣油等燃料，污染物含量超过国家规定限制的柴油、煤油、人工煤气以及其他可燃废物、直接燃用的生物质燃料；（六）非道路移动机械，是指用于非道路运输的，自驱动或者具有双重功能，或者不能自驱动，但被设计成能够从一个地方移动或者被移动到另一个地方的机械，包括工业钻探设备、工程机械、农业机械、林业机械、渔业机械、材料装卸机械、叉车、机场地勤设备、空气压缩机、发电机组、水泵等；（七）小规模畜禽养殖场，是指省人民政府确定的规模标准以下的其他畜禽养殖场所。
连续编号分项核对·列举事项的分项归属
-/
def check_660c78b131a2_45 : Rule :=
  ⟨"本办法中下列用语的含义是：", .candidate, ["中心城区，是指东起小碧乡、永乐乡、东风镇，西至朱昌镇、金华镇、久安乡、石板镇，南起党武乡、孟关乡，北至麦架镇、沙文镇、都拉乡闭合范围以内的区域，城市总体规划对该范围有调整的，按照调整后的范围执行", "重污染天气，是指空气质量指数（AQI）大于或者等于201时的天气", "静风，是指风速小于等于0.2米每秒", "逆温，是指气温随海拔高度增加而升高的反常现象（正常条件下，大气温度随海拔高度增加而下降，每上升100米，温度降低0.6℃左右）", "高污染燃料，是指原散煤、洗选煤、蜂窝煤、焦炭、木炭、煤矸石、煤泥、煤焦油、重油、渣油等燃料，污染物含量超过国家规定限制的柴油、煤油、人工煤气以及其他可燃废物、直接燃用的生物质燃料", "非道路移动机械，是指用于非道路运输的，自驱动或者具有双重功能，或者不能自驱动，但被设计成能够从一个地方移动或者被移动到另一个地方的机械，包括工业钻探设备、工程机械、农业机械、林业机械、渔业机械、材料装卸机械、叉车、机场地勤设备、空气压缩机、发电机组、水泵等", "小规模畜禽养殖场，是指省人民政府确定的规模标准以下的其他畜禽养殖场所"]⟩
theorem rule_660c78b131a2_45 (e : Evidence) :
    confirmed check_660c78b131a2_45 e = true ↔ e.sameCase = true ∧ e.common check_660c78b131a2_45.head = .yes ∧
      (∃ s ∈ check_660c78b131a2_45.items, matched check_660c78b131a2_45 e s = true) ∧
      (requiresAll check_660c78b131a2_45.mode = true → ∀ s ∈ check_660c78b131a2_45.items, accounted check_660c78b131a2_45 e s = true) :=
  confirmed_iff check_660c78b131a2_45 e
set_option maxRecDepth 4096 in
example : tests check_660c78b131a2_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第二十四条（节选）　禁止在下列区域进行取土、挖砂和采石等活动：（一）公路、铁路干线等对外连接干道两侧和机场、车站周边的可视范围内；（二）饮用水源保护区、风景名胜区、自然保护区、文物保护区、环城林带和公园内；（三）湖泊、水库周边，河道沿岸；（四）崩塌、滑坡危险区和泥石流易发区；（五）法律、法规规定的其他区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_870b444ca203_24 : Rule :=
  ⟨"禁止在下列区域进行取土、挖砂和采石等活动：", .prohibited, ["公路、铁路干线等对外连接干道两侧和机场、车站周边的可视范围内", "饮用水源保护区、风景名胜区、自然保护区、文物保护区、环城林带和公园内", "湖泊、水库周边，河道沿岸", "崩塌、滑坡危险区和泥石流易发区", "法律、法规规定的其他区域"]⟩
theorem rule_870b444ca203_24 (e : Evidence) :
    confirmed check_870b444ca203_24 e = true ↔ e.sameCase = true ∧ e.common check_870b444ca203_24.head = .yes ∧
      (∃ s ∈ check_870b444ca203_24.items, matched check_870b444ca203_24 e s = true) ∧
      (requiresAll check_870b444ca203_24.mode = true → ∀ s ∈ check_870b444ca203_24.items, accounted check_870b444ca203_24 e s = true) :=
  confirmed_iff check_870b444ca203_24 e
set_option maxRecDepth 4096 in
example : tests check_870b444ca203_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第十二条（节选）　内容单一、技术不复杂的下列建设项目，建设单位可以不提交可行性研究报告、初步设计，但是应当提交项目建议书，编制项目概算，经批准后，直接列入政府投资项目计划：（一）工程直接费用低于200万元的市人民政府投资项目；（二）工程直接费用低于50万元的县级人民政府投资项目。
连续编号分项核对·列举事项的分项归属
-/
def check_de214a59729b_12 : Rule :=
  ⟨"内容单一、技术不复杂的下列建设项目，建设单位可以不提交可行性研究报告、初步设计，但是应当提交项目建议书，编制项目概算，经批准后，直接列入政府投资项目计划：", .candidate, ["工程直接费用低于200万元的市人民政府投资项目", "工程直接费用低于50万元的县级人民政府投资项目"]⟩
theorem rule_de214a59729b_12 (e : Evidence) :
    confirmed check_de214a59729b_12 e = true ↔ e.sameCase = true ∧ e.common check_de214a59729b_12.head = .yes ∧
      (∃ s ∈ check_de214a59729b_12.items, matched check_de214a59729b_12 e s = true) ∧
      (requiresAll check_de214a59729b_12.mode = true → ∀ s ∈ check_de214a59729b_12.items, accounted check_de214a59729b_12 e s = true) :=
  confirmed_iff check_de214a59729b_12 e
set_option maxRecDepth 4096 in
example : tests check_de214a59729b_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第八条（节选）　承办或者处理下列重大活动、重大事件的单位，应当收集相关文件材料，及时整理归档：（一）国家领导人检查、视察、考察、指导工作；（二）外国（籍）政要的参观、访问；（三）承办的区域性、全国性、国际性会议；（四）重大自然灾害和重、特大事故；（五）举办的重要政治、经济、文化等活动；（六）其他重大活动或者重大事件。
连续编号分项核对·列举事项的分项归属
-/
def check_aeb66d2ed47f_8 : Rule :=
  ⟨"承办或者处理下列重大活动、重大事件的单位，应当收集相关文件材料，及时整理归档：", .candidate, ["国家领导人检查、视察、考察、指导工作", "外国（籍）政要的参观、访问", "承办的区域性、全国性、国际性会议", "重大自然灾害和重、特大事故", "举办的重要政治、经济、文化等活动", "其他重大活动或者重大事件"]⟩
theorem rule_aeb66d2ed47f_8 (e : Evidence) :
    confirmed check_aeb66d2ed47f_8 e = true ↔ e.sameCase = true ∧ e.common check_aeb66d2ed47f_8.head = .yes ∧
      (∃ s ∈ check_aeb66d2ed47f_8.items, matched check_aeb66d2ed47f_8 e s = true) ∧
      (requiresAll check_aeb66d2ed47f_8.mode = true → ∀ s ∈ check_aeb66d2ed47f_8.items, accounted check_aeb66d2ed47f_8 e s = true) :=
  confirmed_iff check_aeb66d2ed47f_8 e
set_option maxRecDepth 4096 in
example : tests check_aeb66d2ed47f_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第九条（节选）　土地、水域和地面附着物权属明确，并且具备下列条件的，可以申请设立市、县级湿地公园：（一）湿地生物多样性较为丰富，生态系统具有一定的典型性、代表性、示范性；（二）湿地具有科学研究、历史文化等价值；（三）适宜开展游览休闲、湿地科普宣传教育等活动。
连续编号分项核对·列举事项的分项归属
-/
def check_c73f9a51d1e1_9 : Rule :=
  ⟨"土地、水域和地面附着物权属明确，并且具备下列条件的，可以申请设立市、县级湿地公园：", .candidate, ["湿地生物多样性较为丰富，生态系统具有一定的典型性、代表性、示范性", "湿地具有科学研究、历史文化等价值", "适宜开展游览休闲、湿地科普宣传教育等活动"]⟩
theorem rule_c73f9a51d1e1_9 (e : Evidence) :
    confirmed check_c73f9a51d1e1_9 e = true ↔ e.sameCase = true ∧ e.common check_c73f9a51d1e1_9.head = .yes ∧
      (∃ s ∈ check_c73f9a51d1e1_9.items, matched check_c73f9a51d1e1_9 e s = true) ∧
      (requiresAll check_c73f9a51d1e1_9.mode = true → ∀ s ∈ check_c73f9a51d1e1_9.items, accounted check_c73f9a51d1e1_9 e s = true) :=
  confirmed_iff check_c73f9a51d1e1_9 e
set_option maxRecDepth 4096 in
example : tests check_c73f9a51d1e1_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第二十四条（节选）　下列人员应当经过安全培训考核合格后方可上岗：（一）燃气企业、储配站负责人、专业技术人员、运行管理人员、安全管理人员；（二）燃气器具安装、维修人员；（三）燃气供（加）气站（点）的管理、操作人员；（四）燃气非居民用户的主要管理人员、操作人员。
连续编号分项核对·列举事项的分项归属
-/
def check_2daf069caf0e_24 : Rule :=
  ⟨"下列人员应当经过安全培训考核合格后方可上岗：", .candidate, ["燃气企业、储配站负责人、专业技术人员、运行管理人员、安全管理人员", "燃气器具安装、维修人员", "燃气供（加）气站（点）的管理、操作人员", "燃气非居民用户的主要管理人员、操作人员"]⟩
theorem rule_2daf069caf0e_24 (e : Evidence) :
    confirmed check_2daf069caf0e_24 e = true ↔ e.sameCase = true ∧ e.common check_2daf069caf0e_24.head = .yes ∧
      (∃ s ∈ check_2daf069caf0e_24.items, matched check_2daf069caf0e_24 e s = true) ∧
      (requiresAll check_2daf069caf0e_24.mode = true → ∀ s ∈ check_2daf069caf0e_24.items, accounted check_2daf069caf0e_24 e s = true) :=
  confirmed_iff check_2daf069caf0e_24 e
set_option maxRecDepth 4096 in
example : tests check_2daf069caf0e_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第四十三条（节选）　县级以上人民政府应当根据科学技术发展专项规划和创新驱动发展需要，设立财政科技项目专项资金，支持科技创新和成果转化，主要用于下列事项：（一）科技研发；（二）科技成果转移转化；（三）科技型企业培育；（四）科研机构建设；（五）区域创新体系建设；（六）科技人才队伍建设；（七）其他与科技创新相关的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8cbb6ac70293_43 : Rule :=
  ⟨"县级以上人民政府应当根据科学技术发展专项规划和创新驱动发展需要，设立财政科技项目专项资金，支持科技创新和成果转化，主要用于下列事项：", .candidate, ["科技研发", "科技成果转移转化", "科技型企业培育", "科研机构建设", "区域创新体系建设", "科技人才队伍建设", "其他与科技创新相关的事项"]⟩
theorem rule_8cbb6ac70293_43 (e : Evidence) :
    confirmed check_8cbb6ac70293_43 e = true ↔ e.sameCase = true ∧ e.common check_8cbb6ac70293_43.head = .yes ∧
      (∃ s ∈ check_8cbb6ac70293_43.items, matched check_8cbb6ac70293_43 e s = true) ∧
      (requiresAll check_8cbb6ac70293_43.mode = true → ∀ s ∈ check_8cbb6ac70293_43.items, accounted check_8cbb6ac70293_43 e s = true) :=
  confirmed_iff check_8cbb6ac70293_43 e
set_option maxRecDepth 4096 in
example : tests check_8cbb6ac70293_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第十一条（节选）　城镇绿化建设按照下列规定明确责任：（一）机关、团体、部队、事业单位、企业等的附属绿地由本单位负责；（二）公园、广场、防护区域、风景名胜区、旅游景区、机场、车站、码头等公共区域的绿地由其管理机构负责，没有管理机构的由园林绿化主管部门负责；（三）新建、改建、扩建工程项目的绿化由建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_43158a6b936e_11 : Rule :=
  ⟨"城镇绿化建设按照下列规定明确责任：", .candidate, ["机关、团体、部队、事业单位、企业等的附属绿地由本单位负责", "公园、广场、防护区域、风景名胜区、旅游景区、机场、车站、码头等公共区域的绿地由其管理机构负责，没有管理机构的由园林绿化主管部门负责", "新建、改建、扩建工程项目的绿化由建设单位负责"]⟩
theorem rule_43158a6b936e_11 (e : Evidence) :
    confirmed check_43158a6b936e_11 e = true ↔ e.sameCase = true ∧ e.common check_43158a6b936e_11.head = .yes ∧
      (∃ s ∈ check_43158a6b936e_11.items, matched check_43158a6b936e_11 e s = true) ∧
      (requiresAll check_43158a6b936e_11.mode = true → ∀ s ∈ check_43158a6b936e_11.items, accounted check_43158a6b936e_11 e s = true) :=
  confirmed_iff check_43158a6b936e_11 e
set_option maxRecDepth 4096 in
example : tests check_43158a6b936e_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十六条（节选）　街道办事处在日常巡查和服务管理工作中发现违法行为的，应当及时劝阻，需要实施行政处罚的，按照下列规定办理：（一）属于职责范围内或者受委托的处罚事项，及时查处；（二）属于职责范围和受委托以外由一个部门实施的处罚事项，及时协调有关职能部门予以查处；（三）属于多部门协同解决的事项，指挥调度或者协调有关职能部门开展联合执法。
连续编号分项核对·列举事项的分项归属
-/
def check_84d00649208b_26 : Rule :=
  ⟨"街道办事处在日常巡查和服务管理工作中发现违法行为的，应当及时劝阻，需要实施行政处罚的，按照下列规定办理：", .candidate, ["属于职责范围内或者受委托的处罚事项，及时查处", "属于职责范围和受委托以外由一个部门实施的处罚事项，及时协调有关职能部门予以查处", "属于多部门协同解决的事项，指挥调度或者协调有关职能部门开展联合执法"]⟩
theorem rule_84d00649208b_26 (e : Evidence) :
    confirmed check_84d00649208b_26 e = true ↔ e.sameCase = true ∧ e.common check_84d00649208b_26.head = .yes ∧
      (∃ s ∈ check_84d00649208b_26.items, matched check_84d00649208b_26 e s = true) ∧
      (requiresAll check_84d00649208b_26.mode = true → ∀ s ∈ check_84d00649208b_26.items, accounted check_84d00649208b_26 e s = true) :=
  confirmed_iff check_84d00649208b_26 e
set_option maxRecDepth 4096 in
example : tests check_84d00649208b_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第三条（节选）　本规定所称违法建设，是指违反城乡规划法律、法规的规定，建设建筑物、构筑物及其他设施（以下统称建（构）筑物）的活动，具体包括下列情形：（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；（三）未经批准进行临时建设、未按照批准内容进行临时建设或者临时建设超过批准期限不拆除的。
连续编号分项核对·列举事项的分项归属
-/
def check_00a22f5ba829_3 : Rule :=
  ⟨"本规定所称违法建设，是指违反城乡规划法律、法规的规定，建设建筑物、构筑物及其他设施（以下统称建（构）筑物）的活动，具体包括下列情形：", .candidate, ["未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "未经批准进行临时建设、未按照批准内容进行临时建设或者临时建设超过批准期限不拆除的"]⟩
theorem rule_00a22f5ba829_3 (e : Evidence) :
    confirmed check_00a22f5ba829_3 e = true ↔ e.sameCase = true ∧ e.common check_00a22f5ba829_3.head = .yes ∧
      (∃ s ∈ check_00a22f5ba829_3.items, matched check_00a22f5ba829_3 e s = true) ∧
      (requiresAll check_00a22f5ba829_3.mode = true → ∀ s ∈ check_00a22f5ba829_3.items, accounted check_00a22f5ba829_3 e s = true) :=
  confirmed_iff check_00a22f5ba829_3 e
set_option maxRecDepth 4096 in
example : tests check_00a22f5ba829_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三十一条（节选）　公安交通主管部门根据道路和交通流量的具体情况，可以采取下列措施：（一）控制市区货车和摩托车的通行数量；（二）划定限制、禁止通行的车辆类型、时间和区域；（三）设置单行线；（四）有利于道路交通安全的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_ff29260a9f8b_31 : Rule :=
  ⟨"公安交通主管部门根据道路和交通流量的具体情况，可以采取下列措施：", .candidate, ["控制市区货车和摩托车的通行数量", "划定限制、禁止通行的车辆类型、时间和区域", "设置单行线", "有利于道路交通安全的其他措施"]⟩
theorem rule_ff29260a9f8b_31 (e : Evidence) :
    confirmed check_ff29260a9f8b_31 e = true ↔ e.sameCase = true ∧ e.common check_ff29260a9f8b_31.head = .yes ∧
      (∃ s ∈ check_ff29260a9f8b_31.items, matched check_ff29260a9f8b_31 e s = true) ∧
      (requiresAll check_ff29260a9f8b_31.mode = true → ∀ s ∈ check_ff29260a9f8b_31.items, accounted check_ff29260a9f8b_31 e s = true) :=
  confirmed_iff check_ff29260a9f8b_31 e
set_option maxRecDepth 4096 in
example : tests check_ff29260a9f8b_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第五十三条（节选）　道路运输企业应当履行下列道路交通安全责任：（一）建立并实施本企业道路交通安全责任、所属车辆与驾驶人管理、车辆维护保养检查等制度，按照规定配备安全管理人员；（二）查验所聘驾驶人的驾驶资格证和参与道路交通安全培训情况，及时督促纠正交通违法行为；（三）建立健全所属车辆、驾驶人管理档案；（四）收集有关道路交通安全的合理化建议，并如实及时报告公安交通等有关主管部门；（五）对本企业员工加强道路交通安全法治教育；（六）按照要求及时整改安全隐患；（七）法律、法规规定的其他安全责任。
连续编号分项核对·逐项要求的履行记录
-/
def check_ff29260a9f8b_53 : Rule :=
  ⟨"道路运输企业应当履行下列道路交通安全责任：", .duty, ["建立并实施本企业道路交通安全责任、所属车辆与驾驶人管理、车辆维护保养检查等制度，按照规定配备安全管理人员", "查验所聘驾驶人的驾驶资格证和参与道路交通安全培训情况，及时督促纠正交通违法行为", "建立健全所属车辆、驾驶人管理档案", "收集有关道路交通安全的合理化建议，并如实及时报告公安交通等有关主管部门", "对本企业员工加强道路交通安全法治教育", "按照要求及时整改安全隐患", "法律、法规规定的其他安全责任"]⟩
theorem rule_ff29260a9f8b_53 (e : Evidence) :
    confirmed check_ff29260a9f8b_53 e = true ↔ e.sameCase = true ∧ e.common check_ff29260a9f8b_53.head = .yes ∧
      (∃ s ∈ check_ff29260a9f8b_53.items, matched check_ff29260a9f8b_53 e s = true) ∧
      (requiresAll check_ff29260a9f8b_53.mode = true → ∀ s ∈ check_ff29260a9f8b_53.items, accounted check_ff29260a9f8b_53 e s = true) :=
  confirmed_iff check_ff29260a9f8b_53 e
set_option maxRecDepth 4096 in
example : tests check_ff29260a9f8b_53 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第七条（节选）　青岩古镇保护经费通过下列渠道筹集：（一）财政拨款；（二）青岩古镇景区经营管理单位根据合同约定投入的保护经费；（三）社会捐助；（四）依法通过其他渠道筹集的款项。
连续编号分项核对·列举事项的分项归属
-/
def check_d95d3177fdf7_7 : Rule :=
  ⟨"青岩古镇保护经费通过下列渠道筹集：", .candidate, ["财政拨款", "青岩古镇景区经营管理单位根据合同约定投入的保护经费", "社会捐助", "依法通过其他渠道筹集的款项"]⟩
theorem rule_d95d3177fdf7_7 (e : Evidence) :
    confirmed check_d95d3177fdf7_7 e = true ↔ e.sameCase = true ∧ e.common check_d95d3177fdf7_7.head = .yes ∧
      (∃ s ∈ check_d95d3177fdf7_7.items, matched check_d95d3177fdf7_7 e s = true) ∧
      (requiresAll check_d95d3177fdf7_7.mode = true → ∀ s ∈ check_d95d3177fdf7_7.items, accounted check_d95d3177fdf7_7 e s = true) :=
  confirmed_iff check_d95d3177fdf7_7 e
set_option maxRecDepth 4096 in
example : tests check_d95d3177fdf7_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
