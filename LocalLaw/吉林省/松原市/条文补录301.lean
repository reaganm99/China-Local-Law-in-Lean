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

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文
第二条　本市行政区域内农村人居环境治理及其有关管理活动，适用本条例。
本条例所称农村人居环境治理是指以农村垃圾治理、厕所改造、污水治理、农业生产废弃物处理和利用及村容村貌提升为主要内容，对农村人居环境进行规划、建设、治理、管护和监督的活动。
地域和事项 · 「本市行政区域内农村人居环境治理及其有关管理活动，适用本条例。」
-/
def domain_9ba7285563b9_2 : Domain := ⟨"吉林省", "松原市", "农村人居环境治理及其有关管理活动", false⟩
def check_9ba7285563b9_2 := route domain_9ba7285563b9_2
theorem rule_9ba7285563b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9ba7285563b9_2 p c fact other = .included ↔ territory domain_9ba7285563b9_2 p c ∧
    fact domain_9ba7285563b9_2.subject = .yes ∧ (domain_9ba7285563b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9ba7285563b9_2 p c fact other
example : check_9ba7285563b9_2 "吉林省" "松原市" (fun _ => .yes) .no = .included := by decide
example : check_9ba7285563b9_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9ba7285563b9_2 "吉林省" "松原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文
第二十一条　农村生活垃圾的运输应当遵守下列规定：
（一）定期清运；
（二）对已经分类的生活垃圾分装运输；
（三）采取密闭等措施防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，保持生活垃圾中转站、生活垃圾收集转运房（点）和周边环境干净整洁；
（五）其他有关法律、法规规定。
分项义务 · 「农村生活垃圾的运输应当遵守下列规定：」
-/
def check_9ba7285563b9_21 := review .obligation 5
theorem rule_9ba7285563b9_21 (xs : List Item) :
    check_9ba7285563b9_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9ba7285563b9_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9ba7285563b9_21 (List.replicate 5 .yes) = .clear := by decide
example : check_9ba7285563b9_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_9ba7285563b9_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文
第二十七条　任何单位和个人都应当自觉维护水源清洁，不得实施下列行为：
（一）向河道、湖泊、水库、沟渠等排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；
（二）向公共场所、村庄街道倾倒生活污水；
（三）损毁污水管网或者处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；
（四）其他影响生活污水治理的行为。
分项禁止 · 「任何单位和个人都应当自觉维护水源清洁，不得实施下列行为：」
-/
def check_9ba7285563b9_27 := review .prohibition 4
theorem rule_9ba7285563b9_27 (xs : List Item) :
    check_9ba7285563b9_27 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_9ba7285563b9_27 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_9ba7285563b9_27 (List.replicate 4 .no) = .clear := by decide
example : check_9ba7285563b9_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ba7285563b9_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第十二条　申请养犬登记，应当提供下列材料：
（一）犬只免疫证明；
（二）犬只正面、侧身彩色照片；
（三）养犬人身份证明；
（四）房产证明或者房屋租赁证明。
养犬人申请养犬登记的，应当填写依法文明养犬承诺书。
分项义务 · 「申请养犬登记，应当提供下列材料：」
-/
def check_3a41ff4b21d5_12 := review .obligation 4
theorem rule_3a41ff4b21d5_12 (xs : List Item) :
    check_3a41ff4b21d5_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3a41ff4b21d5_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3a41ff4b21d5_12 (List.replicate 4 .yes) = .clear := by decide
example : check_3a41ff4b21d5_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_3a41ff4b21d5_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第十九条　携犬只出户的，应当遵守下列规定：
（一）给犬只佩戴智能犬牌、系束犬绳，由完全民事行为能力人牵领；
（二）及时清除犬只粪便；
（三）在人多拥挤场合和楼道、电梯内采取怀抱、贴身携带犬只或者收紧犬绳等近身约束犬只的安全措施，主动避让行人；
（四）有效制止犬只持续吠叫、追咬、攻击等行为；
（五）法律、法规的其他规定。
用犬绳牵领时，犬只体重不满二十公斤的，应当用长度为两米以下的犬绳；犬只体重二十公斤以上的，应当用长度为一点五米以下的犬绳，并为犬只佩戴口嚼或者嘴套等防护器具。
分项义务 · 「携犬只出户的，应当遵守下列规定：」
-/
def check_3a41ff4b21d5_19 := review .obligation 5
theorem rule_3a41ff4b21d5_19 (xs : List Item) :
    check_3a41ff4b21d5_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3a41ff4b21d5_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3a41ff4b21d5_19 (List.replicate 5 .yes) = .clear := by decide
example : check_3a41ff4b21d5_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_3a41ff4b21d5_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第二十条　热经营企业应当履行下列义务：
（一）遵守国家、省有关规定及城市供热专项规划，依法经营、自负盈亏，承担相应的经营风险和法律责任；
（二）科学合理制定年度生产、供应计划；
（三）按照安全生产法律法规和行业安全生产标准规范，组织安全生产；
（四）在供热期间，应当保证安全、稳定、连续供热，为热用户提供合格的产品和服务；
（五）对供热设施进行管理、维护和检修，保证设施完好、安全；
（六）实行标准化管理和规范化服务，向社会公布承诺的服务标准和质量，设置并公开二十四小时值班的维修、投诉电话，及时处理热用户反映的问题；
（七）按照有关规定设立固定测温点，定期检测居民热用户室内温度，并将室温检测情况报城市供热主管部门备案；
（八）接受城市供热主管部门对供热产品和服务质量的监督检查；
（九）法律法规规定的其他义务。
分项义务 · 「热经营企业应当履行下列义务：」
-/
def check_940757cafb8c_20 := review .obligation 9
theorem rule_940757cafb8c_20 (xs : List Item) :
    check_940757cafb8c_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_940757cafb8c_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_940757cafb8c_20 (List.replicate 9 .yes) = .clear := by decide
example : check_940757cafb8c_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_940757cafb8c_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文
第十八条　公园和广场管理机构应当履行下列职责：
（一）建立健全管理制度；
（二）做好安全管理、卫生保洁、园林绿化、动植物保护，维护游览秩序；
（三）管理维护公园和广场内游憩、服务、公用、健身、文化等设施和景观；
（四）加强日常巡查，发现有不文明行为时及时劝阻，劝阻无效的，向负有相应监督管理职责的部门报告；
（五）法律法规规定的其他职责。
分项义务 · 「公园和广场管理机构应当履行下列职责：」
-/
def check_eabaa9c45c24_18 := review .obligation 5
theorem rule_eabaa9c45c24_18 (xs : List Item) :
    check_eabaa9c45c24_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_eabaa9c45c24_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_eabaa9c45c24_18 (List.replicate 5 .yes) = .clear := by decide
example : check_eabaa9c45c24_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_eabaa9c45c24_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文
第二十一条　公园和广场的环境卫生、景观管理应当符合下列要求：
（一）环境卫生整洁，符合国家卫生城市标准，植被品种适生、形态美观、养护精细；
（二）建（构）筑物以及公园和广场内各类设施、标识标牌外观完好，符合技术规范，损毁、缺失的设施得到及时更换或者修复；
（三）湖泊、水池等景观水体水面整洁，水质符合国家有关景观水域的地表水环境质量标准；
（四）加强对园内观赏动物的饲养、保护，依法做好动物的引进、交换、调配工作；
（五）做好蚊、蝇、鼠、蟑螂等有害生物防治工作。
分项义务 · 「公园和广场的环境卫生、景观管理应当符合下列要求：」
-/
def check_eabaa9c45c24_21 := review .obligation 5
theorem rule_eabaa9c45c24_21 (xs : List Item) :
    check_eabaa9c45c24_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_eabaa9c45c24_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_eabaa9c45c24_21 (List.replicate 5 .yes) = .clear := by decide
example : check_eabaa9c45c24_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_eabaa9c45c24_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文
第二十四条　在公园和广场内从事商业经营活动的，应当遵守下列规定：
（一）从业服务人员佩戴服务标识，遵守服务规范，文明经商，礼貌待客；
（二）不得流动叫卖商品；
（三）不得擅自扩大经营面积，搭建经营设施；
（四）商品的陈列、宣传不得影响景观和周围环境。
分项义务 · 「在公园和广场内从事商业经营活动的，应当遵守下列规定：」
-/
def check_eabaa9c45c24_24 := review .obligation 4
theorem rule_eabaa9c45c24_24 (xs : List Item) :
    check_eabaa9c45c24_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eabaa9c45c24_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eabaa9c45c24_24 (List.replicate 4 .yes) = .clear := by decide
example : check_eabaa9c45c24_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_eabaa9c45c24_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第十二条　装修垃圾管理责任人应当履行下列义务：
（一）按照规范设置装修垃圾贮存设施、场所，保持整洁，并采取措施防止扬尘污染；
（二）明确装修垃圾投放规范、投放时间、监督投诉方式等事项；
（三）督促装修垃圾产生单位和个人按照规定投放，劝阻、制止违法投放行为；
（四）及时联系经依法核准的运输单位清运装修垃圾。
装修垃圾管理责任人确因客观条件限制无法设置装修垃圾贮存设施、场所的，应当告知所在地城市管理部门，由城市管理部门负责指定装修垃圾贮存设施、场所。
装修垃圾贮存设施、场所设置规范由市城市管理部门按照环境卫生设施设置标准另行制定。
分项义务 · 「装修垃圾管理责任人应当履行下列义务：」
-/
def check_3ab3ac688d78_12 := review .obligation 4
theorem rule_3ab3ac688d78_12 (xs : List Item) :
    check_3ab3ac688d78_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3ab3ac688d78_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3ab3ac688d78_12 (List.replicate 4 .yes) = .clear := by decide
example : check_3ab3ac688d78_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_3ab3ac688d78_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第十六条　从事建筑垃圾运输的单位在运输建筑垃圾时，应当遵守下列规定：
（一）按照核准的地点装载和倾卸；
（二）遵守道路交通通行规定，不得超载、超限；
（三）密闭运输，不得沿途丢弃、遗撒；
（四）车辆证照齐全、号码清晰，随车携带建筑垃圾处置核准文件；
（五）运输车辆驶离现场时应当冲洗干净，不带泥上路；
（六）不得超出核准范围承运建筑垃圾；
（七）按照规定的路线、时间运输；
（八）不得私自拆除或者故意损坏建筑垃圾运输车辆的卫星定位系统；
（九）将建筑垃圾运送至经依法核准的建筑垃圾利用、消纳处置设施、场所。
建筑垃圾运输路线、时间，由运输单位办理处置核准文件时提出申请，经城市管理部门会同公安机关交通管理、交通运输等部门共同确定；运输路线、时间的确定，应当不影响道路交通安全，并避开上下班、上学放学等道路交通流量高峰期。
分项义务 · 「从事建筑垃圾运输的单位在运输建筑垃圾时，应当遵守下列规定：」
-/
def check_3ab3ac688d78_16 := review .obligation 9
theorem rule_3ab3ac688d78_16 (xs : List Item) :
    check_3ab3ac688d78_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3ab3ac688d78_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3ab3ac688d78_16 (List.replicate 9 .yes) = .clear := by decide
example : check_3ab3ac688d78_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_3ab3ac688d78_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第二十条　建筑垃圾消纳处置设施、场所应当符合下列规定：
（一）公示场地平面布局图、进出路线图；
（二）具备与处理建筑垃圾规模相适应的分类、分拣、堆放、作业场地和称重、摊铺、碾压、除尘、照明等设备；
（三）分区管理，做好厂（场）区内雨污分流、防尘、降噪等措施，避免对周边环境造成二次污染；
（四）建立台账，登记建筑垃圾来源、种类、数量以及运输单位、车辆号牌、去向等基本信息；
（五）运输过程中采取必要的防扬散、防遗撒、防渗漏措施，保持运输载具整洁；
（六）不得消纳超出核准范围的建筑垃圾，不得受纳工业固体废物、农业固体废物、生活垃圾和有毒有害垃圾、污泥以及疏浚底泥；
（七）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾消纳处置设施、场所应当符合下列规定：」
-/
def check_3ab3ac688d78_20 := review .obligation 7
theorem rule_3ab3ac688d78_20 (xs : List Item) :
    check_3ab3ac688d78_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3ab3ac688d78_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3ab3ac688d78_20 (List.replicate 7 .yes) = .clear := by decide
example : check_3ab3ac688d78_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_3ab3ac688d78_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第十四条　市城市规划区新建、改建、扩建工程建设项目的绿化用地所占该项目总用地面积的比例，应当执行下列规定：
（一）新建居住区不低于35%,其中居住人口人均公共绿地不少于１平方米；
（二）工业企业、交通枢纽、仓储、商业中心不低于30％；
（三）产生有毒有害气体及污染的工厂不低于30%，并设立宽度50米以上的防护林带；
（四）机关团体、医院、社会福利机构、学校、幼儿园、科研和公共文化场所、部队等单位不低于40％；
（五）城市园林景观路不低于40％，城市主干道不低于30％，次干道不低于25％。
属于旧城改造区的，可以对前款规定的指标适当降低，但最低不得超过５个百分点。
城市内河、湖泊等水体岸边应当进行绿化，重点地段应当逐步建成河滨公园、湖滨公园。
县（市）规划区建设参照以上指标执行。
分项义务 · 「市城市规划区新建、改建、扩建工程建设项目的绿化用地所占该项目总用地面积的比例，应当执行下列规定：」
-/
def check_30543a89d603_14 := review .obligation 5
theorem rule_30543a89d603_14 (xs : List Item) :
    check_30543a89d603_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_30543a89d603_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_30543a89d603_14 (List.replicate 5 .yes) = .clear := by decide
example : check_30543a89d603_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_30543a89d603_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第十九条　城市绿化养护管理的责任人应当履行下列职责：
（一）按照养护技术规范和标准进行养护；
（二）定期检查，及时修护、补种或者更换受损、死亡的花草树木和地被植物；
（三）维持绿化养护管理范围内绿地率指标；
（四）对损坏绿化及其设施的行为及时劝阻并同时报告城市绿化主管部门和城市管理行政执法部门；
（五）发现园林植物病虫害后，应当及时向所在地城市绿化主管部门报告，按照要求做好消杀、防治工作；
（六）法律、法规规定的其他绿化职责。
分项义务 · 「城市绿化养护管理的责任人应当履行下列职责：」
-/
def check_30543a89d603_19 := review .obligation 6
theorem rule_30543a89d603_19 (xs : List Item) :
    check_30543a89d603_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_30543a89d603_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_30543a89d603_19 (List.replicate 6 .yes) = .clear := by decide
example : check_30543a89d603_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_30543a89d603_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_ccb20c851112_2 : Domain := ⟨"吉林省", "松原市", "的大气污染防治及其监督管理活动", false⟩
def check_ccb20c851112_2 := route domain_ccb20c851112_2
theorem rule_ccb20c851112_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ccb20c851112_2 p c fact other = .included ↔ territory domain_ccb20c851112_2 p c ∧
    fact domain_ccb20c851112_2.subject = .yes ∧ (domain_ccb20c851112_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ccb20c851112_2 p c fact other
example : check_ccb20c851112_2 "吉林省" "松原市" (fun _ => .yes) .no = .included := by decide
example : check_ccb20c851112_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ccb20c851112_2 "吉林省" "松原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文
第二条　本条例适用于本市行政区域内文明行为促进工作。
本条例所称文明行为，是指遵守宪法、法律法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作。」
-/
def domain_6158e2e1cca6_2 : Domain := ⟨"吉林省", "松原市", "文明行为促进工作", false⟩
def check_6158e2e1cca6_2 := route domain_6158e2e1cca6_2
theorem rule_6158e2e1cca6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6158e2e1cca6_2 p c fact other = .included ↔ territory domain_6158e2e1cca6_2 p c ∧
    fact domain_6158e2e1cca6_2.subject = .yes ∧ (domain_6158e2e1cca6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6158e2e1cca6_2 p c fact other
example : check_6158e2e1cca6_2 "吉林省" "松原市" (fun _ => .yes) .no = .included := by decide
example : check_6158e2e1cca6_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6158e2e1cca6_2 "吉林省" "松原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文
第十七条　生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放管理制度，明确相关人员责任和投放要求；
（二）按照国家和省有关规定设置生活垃圾分类收集容器并保持正常使用；
（三）开展生活垃圾分类知识宣传，引导、督促责任区内的单位和个人按照生活垃圾分类标准分类投放生活垃圾，对不符合分类投放要求的行为予以劝告、制止；
（四）将分类投放的生活垃圾交由政府通过招投标方式依法确定的服务企业上门分类收集、运输；
（五）法律、法规规定的其他职责。
管理责任人依法履行管理职责的，有关单位和个人应当予以配合。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_ce6447a3e0bb_17 := review .obligation 5
theorem rule_ce6447a3e0bb_17 (xs : List Item) :
    check_ce6447a3e0bb_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ce6447a3e0bb_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ce6447a3e0bb_17 (List.replicate 5 .yes) = .clear := by decide
example : check_ce6447a3e0bb_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_ce6447a3e0bb_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文
第二十条　收集、运输服务企业和单位应当遵守下列规定：
（一）配备专用车辆和人员，车辆应当密闭、整洁、完好、有明显的生活垃圾类别标识，并按照国家和省规定加装智能化监控系统；
（二）按照规定的时间、频次将分类收集的生活垃圾运输至规定的转运站或者处理场所；
（三）清理作业场地，保持生活垃圾收集设施和周边环境干净整洁；
（四）收集、运输过程中不得随意倾倒、丢弃、遗撒生活垃圾和滴漏污水；
（五）建立台账记录生活垃圾的来源、种类、数量、去向等信息，并将相关信息定期报送所在地的城市管理主管部门；
（六）法律法规的其他规定。
分项义务 · 「收集、运输服务企业和单位应当遵守下列规定：」
-/
def check_ce6447a3e0bb_20 := review .obligation 6
theorem rule_ce6447a3e0bb_20 (xs : List Item) :
    check_ce6447a3e0bb_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ce6447a3e0bb_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ce6447a3e0bb_20 (List.replicate 6 .yes) = .clear := by decide
example : check_ce6447a3e0bb_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_ce6447a3e0bb_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文
第二十四条　生活垃圾处理服务单位应当遵守下列规定：
（一）按照规定的分类标准接收生活垃圾；
（二）保持生活垃圾处理设施正常运行；
（三）按照技术规范、操作规程和污染控制标准处理生活垃圾；
（四）按照规定及时治理生活垃圾处理过程中产生的污水、废气、废渣、噪声、粉尘等，防止次生污染；
（五）按照国家有关规定，安装使用监测设备，并与所在地生态环境主管部门的监控设备联网，实时监测污染物的排放情况，将污染排放数据实时公开；
（六）建立台账记录所处理生活垃圾的运输单位、种类、时间、数量等信息，并将相关信息定期报送所在地的生活垃圾分类管理部门；
（七）法律法规的其他规定。
分项义务 · 「生活垃圾处理服务单位应当遵守下列规定：」
-/
def check_ce6447a3e0bb_24 := review .obligation 7
theorem rule_ce6447a3e0bb_24 (xs : List Item) :
    check_ce6447a3e0bb_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ce6447a3e0bb_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ce6447a3e0bb_24 (List.replicate 7 .yes) = .clear := by decide
example : check_ce6447a3e0bb_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_ce6447a3e0bb_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文
第二条　本条例适用于本市行政区域内城乡饮用水水源的保护。
地域和事项 · 「本条例适用于本市行政区域内城乡饮用水水源的保护。」
-/
def domain_b01c60b5529a_2 : Domain := ⟨"吉林省", "松原市", "城乡饮用水水源的保护", false⟩
def check_b01c60b5529a_2 := route domain_b01c60b5529a_2
theorem rule_b01c60b5529a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b01c60b5529a_2 p c fact other = .included ↔ territory domain_b01c60b5529a_2 p c ∧
    fact domain_b01c60b5529a_2.subject = .yes ∧ (domain_b01c60b5529a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b01c60b5529a_2 p c fact other
example : check_b01c60b5529a_2 "吉林省" "松原市" (fun _ => .yes) .no = .included := by decide
example : check_b01c60b5529a_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b01c60b5529a_2 "吉林省" "松原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文
第二十一条　饮用水水源经营管理单位应当履行下列职责：
（一）按照饮用水水源保护区标志技术要求，在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志；
（二）在饮用水水源一级保护区周边区域设置隔离防护设施；
（三）对一级保护区进行逐日巡查、二级保护区不定期巡查；
（四）应当建立自动在线监控设施，对饮用水水源取水口及重要供水工程设施实现24小时自动视频监控；
（五）应当根据所在地饮用水水源安全突发事件应急预案，制定相应的突发事件应急方案，报所在地市、县（市、区）人民政府备案，并定期进行演练；
（六）应当定期对饮用水水质进行检测，并每月向县级以上卫生计生监督机构报送检测资料；
（七）负责饮用水水源保护区地理界标、警示标志和隔离防护网等设施日常维护；
（八）对管理范围内违反饮用水水源保护规定的行为进行劝阻、制止，并及时向有关部门报告，提供必要的证据资料；
（九）做好饮用水水源保护法律、法规的宣传教育；
（十）其他应当履行的职责。
分项义务 · 「饮用水水源经营管理单位应当履行下列职责：」
-/
def check_b01c60b5529a_21 := review .obligation 10
theorem rule_b01c60b5529a_21 (xs : List Item) :
    check_b01c60b5529a_21 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_b01c60b5529a_21 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_b01c60b5529a_21 (List.replicate 10 .yes) = .clear := by decide
example : check_b01c60b5529a_21 (List.replicate 10 .unknown) = .pending := by decide
example : check_b01c60b5529a_21 (List.replicate 9 .no) = .wrongCount := by decide

end LocalLaw.Supplement
