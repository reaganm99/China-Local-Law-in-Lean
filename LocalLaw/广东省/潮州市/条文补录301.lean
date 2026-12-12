import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文
第十九条　茶树种植过程中应当使用经登记或者许可的农药。禁止在茶树种植过程中实施下列行为：
（一）使用剧毒、高毒、禁用的农药；
（二）未按照农药的标签标注使用农药，包括农药的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期等；
（三）法律、法规禁止的其他行为。
市、县（区）人民政府农业农村主管部门应当加强科学种茶知识普及，规范茶树种植农业投入品管理；鼓励和支持茶叶产区村（居）委员会、相关行业协会、茶叶生产经营主体以及农业投入品经营者建立“统防统治、联防联控”的协同管理机制。
分项禁止 · 「禁止在茶树种植过程中实施下列行为：」
-/
def check_11821b26a3c3_19 := review .prohibition 3
theorem rule_11821b26a3c3_19 (xs : List Item) :
    check_11821b26a3c3_19 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_11821b26a3c3_19 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_11821b26a3c3_19 (List.replicate 3 .no) = .clear := by decide
example : check_11821b26a3c3_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_11821b26a3c3_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文
第二十七条　茶叶生产经营主体应当对其生产的商品茶质量负责。商品茶质量应当符合下列要求：
（一）不存在危及人身、财产安全的不合理的危险，符合保障人体健康和人身、财产安全的国家标准、行业标准；
（二）具备产品应当具备的使用性能，但对商品茶存在使用性能的瑕疵作出说明的除外；
（三）符合在商品茶或者其包装上注明采用的产品标准，符合以产品说明、实物样品等方式表明的质量状况。
分项义务 · 「商品茶质量应当符合下列要求：」
-/
def check_11821b26a3c3_27 := review .obligation 3
theorem rule_11821b26a3c3_27 (xs : List Item) :
    check_11821b26a3c3_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_11821b26a3c3_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_11821b26a3c3_27 (List.replicate 3 .yes) = .clear := by decide
example : check_11821b26a3c3_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_11821b26a3c3_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文
第二十五条　凤凰山区域范围内禁止下列行为：
（一）擅自以围、填、堵、截等方式改变凤凰山区域水流的自然状态；
（二）擅自采石、取土；
（三）未经规划许可或者违反规划许可修建建筑物、构筑物；
（四）随意倾倒、抛撒、堆放垃圾；
（五）擅自采伐林木、采脂；
（六）损毁、擅自移动界桩或者其他保护标识；
（七）其他损害凤凰山区域生态环境的行为。
重点保护山体禁止建设区内不得开发建设，限制建设区内不得建设与山体规划功能配套设施无关的项目。
分项禁止 · 「凤凰山区域范围内禁止下列行为：」
-/
def check_fcdadaa00a97_25 := review .prohibition 7
theorem rule_fcdadaa00a97_25 (xs : List Item) :
    check_fcdadaa00a97_25 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_fcdadaa00a97_25 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_fcdadaa00a97_25 (List.replicate 7 .no) = .clear := by decide
example : check_fcdadaa00a97_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_fcdadaa00a97_25 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文
第十七条　历史文化名城、历史文化名镇、历史文化名村、历史文化街区、历史地段、历史建筑的保护规划应当包括下列内容：
（一）保护原则、保护内容和保护范围；
（二）保护措施、开发强度和建设控制要求；
（三）传统格局和历史风貌保护要求；
（四）保护规划分期实施方案。
历史文化名镇、历史文化名村、历史文化街区的保护规划应当包括核心保护范围和建设控制地带。历史文化名镇、名村、历史文化街区、历史地段内传统格局和历史风貌较为完整、历史建筑或者传统风貌建筑集中成片的地区应当划为核心保护范围，在核心保护范围之外划定建设控制地带。
历史建筑的保护规划应当包括核心保护范围。历史建筑的核心保护范围包括历史建筑本体及其围合的院落和必要的消防通道。在历史建筑与周边环境的协调区域可以依法划定必要的建设控制地带。
市、县（区）自然资源主管部门应当将经批准的历史建筑保护规划确定的保护范围、保护要求、奖励建筑面积及历史建筑的四至、产权面积、房屋用途、所有权归属、土地用途及权利性质等内容纳入地块规划条件。
分项义务 · 「历史文化名城、历史文化名镇、历史文化名村、历史文化街区、历史地段、历史建筑的保护规划应当包括下列内容：」
-/
def check_c36883064121_17 := review .obligation 4
theorem rule_c36883064121_17 (xs : List Item) :
    check_c36883064121_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c36883064121_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c36883064121_17 (List.replicate 4 .yes) = .clear := by decide
example : check_c36883064121_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_c36883064121_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文
第十七条　市、县（区）人民政府、镇人民政府、林场管理机构应当采取措施，保护和改善古茶树生长生态环境，加强古茶树保护范围内的基础设施建设。
任何单位和个人不得实施下列行为：
（一）砍伐古茶树；
（二）擅自迁移古茶树；
（三）对古茶树掘根、剥皮、刻划、敲钉、折枝，或在树上攀爬，或悬挂、缠绕其他物品；
（四）施用影响古茶树生长或者品质的化肥、农药、生长调节剂、化学除草剂等有毒有害物质；
（五）在古茶树保护范围内修建建筑物或者构筑物、挖坑取土、淹渍或者封死地面、排放烟气、倾倒有害污水或者垃圾等破坏古茶树生长环境的行为；
（六）除本条例第十五条第三项规定外，擅自修剪枝干、采摘花果叶；
（七）法律法规禁止实施的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_c1244ccf90f3_17 := review .prohibition 7
theorem rule_c1244ccf90f3_17 (xs : List Item) :
    check_c1244ccf90f3_17 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_c1244ccf90f3_17 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_c1244ccf90f3_17 (List.replicate 7 .no) = .clear := by decide
example : check_c1244ccf90f3_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_c1244ccf90f3_17 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文
第十二条　市容和环境卫生责任人应当依法履行下列义务：
（一）按照规定设置环境卫生设施，并保持其整洁、完好；
（二）保持责任区域内环境卫生整洁，按要求规范垃圾分类投放、收集和清运，无暴露垃圾、粪便、污水、污迹、渣土，无鼠蝇蚊蟑等病媒生物孳生地等，无违法饲养畜禽；
（三）保持维护责任区域内建筑物、构筑物外立面、户外广告设施和牌匾标识的整洁、完好，无乱张贴、乱涂画、乱晾晒、乱拉挂、违规设置广告、损害绿化成果及绿化设施等行为；
（四）保持责任区域内无扬尘，施工场所应当按照规定设置围挡，无焚烧烟尘污染，无恶臭污染，噪声、餐饮治理设施正常运转且噪声、餐饮油烟达标排放；
（五）保持责任区域内无违规店外经营、堆放物料、停放车辆，无擅自设置地锁、栏杆、石墩以及其他设施等行为；
（六）保持责任区域内水域洁净，无水面漂浮物，岸边无堆放垃圾或者其他废弃物；
（七）承担法律法规等规定的其他市容和环境卫生责任。
责任人对责任区域内违反市容和环境卫生管理规定的行为，应当予以劝阻、制止；劝阻、制止无效的，可以及时报告所在地的街道办事处、镇人民政府或者县（区）市容和环境卫生行政主管部门。
分项义务 · 「市容和环境卫生责任人应当依法履行下列义务：」
-/
def check_33d3ab6c70fc_12 := review .obligation 7
theorem rule_33d3ab6c70fc_12 (xs : List Item) :
    check_33d3ab6c70fc_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_33d3ab6c70fc_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_33d3ab6c70fc_12 (List.replicate 7 .yes) = .clear := by decide
example : check_33d3ab6c70fc_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_33d3ab6c70fc_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文
第二十六条　单位和个人不得从事下列行为：
（一）擅自在城市建筑物、设施上张挂、张贴宣传品等；
（二）在城市建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画；
（三）擅自往他人交通工具上投放广告印刷品。
单位和个人因重大活动、公益性活动或者其他特殊情况确需临时在城市建筑物、设施上张挂、张贴宣传品等，应当经县（区）市容和环境卫生行政主管部门或者其他有关部门批准，并应当按照批准的范围、地点、数量、规格、内容和期限张挂、张贴，保持整洁美观、字迹清晰，无破损、残缺，期满后及时拆除，恢复原状。
未经批准擅自张挂、张贴宣传品或者涂写、刻画的，县（区）市容和环境卫生行政主管部门应当核实并通知有关单位和个人限期整改；对无法核实行为人的违法刻画涂写现场、张挂张贴的宣传品，由县（区）市容和环境卫生行政主管部门组织清除。
分项禁止 · 「单位和个人不得从事下列行为：」
-/
def check_33d3ab6c70fc_26 := review .prohibition 3
theorem rule_33d3ab6c70fc_26 (xs : List Item) :
    check_33d3ab6c70fc_26 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_33d3ab6c70fc_26 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_33d3ab6c70fc_26 (List.replicate 3 .no) = .clear := by decide
example : check_33d3ab6c70fc_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_33d3ab6c70fc_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文
第二条　本条例适用于本市行政区域内工艺美术认定与保护、人才培养、产业发展等活动。
地域和事项 · 「本条例适用于本市行政区域内工艺美术认定与保护、人才培养、产业发展等活动。」
-/
def domain_bf899bf67042_2 : Domain := ⟨"广东省", "潮州市", "工艺美术认定与保护、人才培养、产业发展等活动", false⟩
def check_bf899bf67042_2 := route domain_bf899bf67042_2
theorem rule_bf899bf67042_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf899bf67042_2 p c fact other = .included ↔ territory domain_bf899bf67042_2 p c ∧
    fact domain_bf899bf67042_2.subject = .yes ∧ (domain_bf899bf67042_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf899bf67042_2 p c fact other
example : check_bf899bf67042_2 "广东省" "潮州市" (fun _ => .yes) .no = .included := by decide
example : check_bf899bf67042_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf899bf67042_2 "广东省" "潮州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文
第二条　本条例适用于本市行政区域内组织开展的志愿服务以及与志愿服务有关的活动。
本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿为社会或者他人提供服务的公益行为。
本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
本条例所称志愿服务组织，是指依法成立，从事志愿服务活动的非营利性社会公益组织及其分支机构。
地域和事项 · 「本条例适用于本市行政区域内组织开展的志愿服务以及与志愿服务有关的活动。」
-/
def domain_5a4520f509c9_2 : Domain := ⟨"广东省", "潮州市", "组织开展的志愿服务以及与志愿服务有关的活动", false⟩
def check_5a4520f509c9_2 := route domain_5a4520f509c9_2
theorem rule_5a4520f509c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a4520f509c9_2 p c fact other = .included ↔ territory domain_5a4520f509c9_2 p c ∧
    fact domain_5a4520f509c9_2.subject = .yes ∧ (domain_5a4520f509c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a4520f509c9_2 p c fact other
example : check_5a4520f509c9_2 "广东省" "潮州市" (fun _ => .yes) .no = .included := by decide
example : check_5a4520f509c9_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a4520f509c9_2 "广东省" "潮州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第十六条　道路绿化作业施工单位应当采取下列措施：
（一）不得在路面裸露堆放泥土，产生的垃圾及时清运，不能及时清运的，采取覆盖等有效扬尘污染防治措施；
（二）树穴在四十八小时内不能栽植的，采取洒水、覆盖等有效扬尘污染防治措施；
（三）道路中心隔离带、分车带及路边进行绿化时，回填土边缘应当低于路缘石；
（四）裸露地面进行绿化或者透水铺装，绿化带实施翻土施肥、消毒时，应当采取定时洒水等有效扬尘污染防治措施。
分项义务 · 「道路绿化作业施工单位应当采取下列措施：」
-/
def check_d550d5eb17b2_16 := review .obligation 4
theorem rule_d550d5eb17b2_16 (xs : List Item) :
    check_d550d5eb17b2_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d550d5eb17b2_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d550d5eb17b2_16 (List.replicate 4 .yes) = .clear := by decide
example : check_d550d5eb17b2_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_d550d5eb17b2_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文
第二条　本市行政区域内有关文化旅游发展的规划、促进、经营、保障、监管等活动，适用本条例。
地域和事项 · 「本市行政区域内有关文化旅游发展的规划、促进、经营、保障、监管等活动，适用本条例。」
-/
def domain_2b4f352f131a_2 : Domain := ⟨"广东省", "潮州市", "有关文化旅游发展的规划、促进、经营、保障、监管等活动", false⟩
def check_2b4f352f131a_2 := route domain_2b4f352f131a_2
theorem rule_2b4f352f131a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b4f352f131a_2 p c fact other = .included ↔ territory domain_2b4f352f131a_2 p c ∧
    fact domain_2b4f352f131a_2.subject = .yes ∧ (domain_2b4f352f131a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b4f352f131a_2 p c fact other
example : check_2b4f352f131a_2 "广东省" "潮州市" (fun _ => .yes) .no = .included := by decide
example : check_2b4f352f131a_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b4f352f131a_2 "广东省" "潮州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文
第二条　本条例适用于本市行政区域内文明行为的规范、促进、保障工作及相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义核心价值观和社会主义道德要求，弘扬公序良俗，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内文明行为的规范、促进、保障工作及相关活动。」
-/
def domain_16a035487d98_2 : Domain := ⟨"广东省", "潮州市", "文明行为的规范、促进、保障工作及相关活动", false⟩
def check_16a035487d98_2 := route domain_16a035487d98_2
theorem rule_16a035487d98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16a035487d98_2 p c fact other = .included ↔ territory domain_16a035487d98_2 p c ∧
    fact domain_16a035487d98_2.subject = .yes ∧ (domain_16a035487d98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16a035487d98_2 p c fact other
example : check_16a035487d98_2 "广东省" "潮州市" (fun _ => .yes) .no = .included := by decide
example : check_16a035487d98_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16a035487d98_2 "广东省" "潮州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文
第二条　本条例适用于本市行政区域内潮剧的保护、传承、传播与发展。
地域和事项 · 「本条例适用于本市行政区域内潮剧的保护、传承、传播与发展。」
-/
def domain_6261a15caed8_2 : Domain := ⟨"广东省", "潮州市", "潮剧的保护、传承、传播与发展", false⟩
def check_6261a15caed8_2 := route domain_6261a15caed8_2
theorem rule_6261a15caed8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6261a15caed8_2 p c fact other = .included ↔ territory domain_6261a15caed8_2 p c ∧
    fact domain_6261a15caed8_2.subject = .yes ∧ (domain_6261a15caed8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6261a15caed8_2 p c fact other
example : check_6261a15caed8_2 "广东省" "潮州市" (fun _ => .yes) .no = .included := by decide
example : check_6261a15caed8_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6261a15caed8_2 "广东省" "潮州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第二条　本条例适用于本市行政区域内的电力设施规划、建设与保护以及相关监督管理活动。
本条例所称电力设施，是指已建或者在建的发电设施、变电设施、电力线路设施、电力通信设施及其有关辅助设施，包括水力、风力、光伏、垃圾发电等新能源、清洁能源发电设施及其辅助设施，充电站、换电站、充电桩及其辅助设施。
本条例所称电力企业，包括发电企业、电网经营企业、供电企业。
地域和事项 · 「本条例适用于本市行政区域内的电力设施规划、建设与保护以及相关监督管理活动。」
-/
def domain_741c424fed92_2 : Domain := ⟨"广东省", "潮州市", "的电力设施规划、建设与保护以及相关监督管理活动", false⟩
def check_741c424fed92_2 := route domain_741c424fed92_2
theorem rule_741c424fed92_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_741c424fed92_2 p c fact other = .included ↔ territory domain_741c424fed92_2 p c ∧
    fact domain_741c424fed92_2.subject = .yes ∧ (domain_741c424fed92_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_741c424fed92_2 p c fact other
example : check_741c424fed92_2 "广东省" "潮州市" (fun _ => .yes) .no = .included := by decide
example : check_741c424fed92_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_741c424fed92_2 "广东省" "潮州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第二十一条　任何单位和个人不得实施下列危害电力设施建设的行为：
（一）非法侵占电力设施建设用地或者规划控制用地；
（二）涂改、移动、损害、拔除电力设施建设的测量标桩和标记；
（三）破坏、封堵用于电力设施建设的铁路、公路、航道、水域、堤坝、桥梁、码头，截断用于电力设施建设的水源、电源、气源，破坏用于电力设施建设的车辆、机械设备和器材，或者阻碍用于电力设施建设的车辆、机械设备、器材进出施工现场；
（四）其他阻扰、破坏电力设施建设的行为。
分项禁止 · 「任何单位和个人不得实施下列危害电力设施建设的行为：」
-/
def check_741c424fed92_21 := review .prohibition 4
theorem rule_741c424fed92_21 (xs : List Item) :
    check_741c424fed92_21 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_741c424fed92_21 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_741c424fed92_21 (List.replicate 4 .no) = .clear := by decide
example : check_741c424fed92_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_741c424fed92_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文
第二条　本市行政区域内畲族文化的保护、传承和发展，适用本条例。
地域和事项 · 「本市行政区域内畲族文化的保护、传承和发展，适用本条例。」
-/
def domain_87f4c2b0d161_2 : Domain := ⟨"广东省", "潮州市", "畲族文化的保护、传承和发展", false⟩
def check_87f4c2b0d161_2 := route domain_87f4c2b0d161_2
theorem rule_87f4c2b0d161_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87f4c2b0d161_2 p c fact other = .included ↔ territory domain_87f4c2b0d161_2 p c ∧
    fact domain_87f4c2b0d161_2.subject = .yes ∧ (domain_87f4c2b0d161_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87f4c2b0d161_2 p c fact other
example : check_87f4c2b0d161_2 "广东省" "潮州市" (fun _ => .yes) .no = .included := by decide
example : check_87f4c2b0d161_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87f4c2b0d161_2 "广东省" "潮州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文
第十八条　畲族文化保护名录项目保护管理责任人应当履行下列职责：
（一）收集项目的资料、实物，并登记、整理、建档；
（二）开展项目的传承、培训；
（三）定期报告项目保护实施情况，并接受监督。
保护管理责任人享有申请资助、查阅有关政策文件、参与制定保护方案、开展展示展演活动等权利。
市文化主管部门应当会同有关部门为保护管理责任人日常履职提供指导和帮助，定期组织开展专业培训，提高保护管理责任人的保护管理能力。
分项义务 · 「畲族文化保护名录项目保护管理责任人应当履行下列职责：」
-/
def check_87f4c2b0d161_18 := review .obligation 3
theorem rule_87f4c2b0d161_18 (xs : List Item) :
    check_87f4c2b0d161_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_87f4c2b0d161_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_87f4c2b0d161_18 (List.replicate 3 .yes) = .clear := by decide
example : check_87f4c2b0d161_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_87f4c2b0d161_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文
第二条　本市行政区域内红色文化资源的保护利用，适用本条例。
本条例所称红色文化资源的保护利用，包括认定、保护、管理、修缮、传承和利用等工作。
地域和事项 · 「本市行政区域内红色文化资源的保护利用，适用本条例。」
-/
def domain_c27a8ab3f674_2 : Domain := ⟨"广东省", "潮州市", "红色文化资源的保护利用", false⟩
def check_c27a8ab3f674_2 := route domain_c27a8ab3f674_2
theorem rule_c27a8ab3f674_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c27a8ab3f674_2 p c fact other = .included ↔ territory domain_c27a8ab3f674_2 p c ∧
    fact domain_c27a8ab3f674_2.subject = .yes ∧ (domain_c27a8ab3f674_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c27a8ab3f674_2 p c fact other
example : check_c27a8ab3f674_2 "广东省" "潮州市" (fun _ => .yes) .no = .included := by decide
example : check_c27a8ab3f674_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c27a8ab3f674_2 "广东省" "潮州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文
第二十六条　红色文化资源保护责任人应当履行下列责任：
（一）进行保养、维护、修缮和修复；
（二）落实防火、防盗、防范自然灾害等安全措施，发现危害红色文化资源安全险情时，立即采取抢救措施并向有关部门报告；
（三）保持红色文化资源原状，不得损毁或者擅自改建、拆除红色文化资源所依存的建筑物、构筑物以及其他设施；
（四）配合有关部门开展日常检查、宣传教育、保护利用；
（五）对外开放的，组织做好参观人员管理；
（六）法律法规规定的其他责任。
分项义务 · 「红色文化资源保护责任人应当履行下列责任：」
-/
def check_c27a8ab3f674_26 := review .obligation 6
theorem rule_c27a8ab3f674_26 (xs : List Item) :
    check_c27a8ab3f674_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c27a8ab3f674_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c27a8ab3f674_26 (List.replicate 6 .yes) = .clear := by decide
example : check_c27a8ab3f674_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_c27a8ab3f674_26 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
