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

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文
第二条　本市行政区域内使用“景德镇制”地理标志证明商标的陶瓷的保护，适用本条例。
地域和事项 · 「本市行政区域内使用“景德镇制”地理标志证明商标的陶瓷的保护，适用本条例。」
-/
def domain_efecfacbb795_2 : Domain := ⟨"江西省", "景德镇市", "使用“景德镇制”地理标志证明商标的陶瓷的保护", false⟩
def check_efecfacbb795_2 := route domain_efecfacbb795_2
theorem rule_efecfacbb795_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efecfacbb795_2 p c fact other = .included ↔ territory domain_efecfacbb795_2 p c ∧
    fact domain_efecfacbb795_2.subject = .yes ∧ (domain_efecfacbb795_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efecfacbb795_2 p c fact other
example : check_efecfacbb795_2 "江西省" "景德镇市" (fun _ => .yes) .no = .included := by decide
example : check_efecfacbb795_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efecfacbb795_2 "江西省" "景德镇市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文
第十九条　有下列行为之一的，均属侵犯“景德镇制”地理标志证明商标专用权：
（一）未经景德镇陶瓷协会的许可，在陶瓷产品或者包装上使用“景德镇制”地理标志证明商标的；
（二）未经景德镇陶瓷协会的许可，在陶瓷产品或者包装上使用与“景德镇制”地理标志证明商标近似的商标、底款和标识，容易使公众混淆的；国家核准注册的商标除外；
（三）销售侵犯“景德镇制”地理标志证明商标专用权的陶瓷产品的；
（四）伪造、擅自制造或者销售伪造、擅自制造“景德镇制”地理标志证明商标标识的；
（五）故意为侵犯“景德镇制”地理标志证明商标专用权行为提供便利条件，帮助他人实施侵犯“景德镇制”地理标志证明商标专用权行为的；
（六）其他侵犯“景德镇制”地理标志证明商标专用权的。
列举情形之一 · 「有下列行为之一的，均属侵犯“景德镇制”地理标志证明商标专用权：」
-/
def check_efecfacbb795_19 := review .alternative 6
theorem rule_efecfacbb795_19 (xs : List Item) :
    check_efecfacbb795_19 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_efecfacbb795_19 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_efecfacbb795_19 (List.replicate 6 .no) = .clear := by decide
example : check_efecfacbb795_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_efecfacbb795_19 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第二十一条　地下管线工程建设单位应当履行下列职责：
（一）向地下管线工程的设计、施工单位提供真实、准确、完整的既有地下管线现状资料；
（二）通知相关地下管线权属单位做好施工现场既有地下管线设施的监护工作；
（三）需要迁移、变更已有地下管线的，应当征得地下管线权属单位同意，并办理相关手续；
（四）在地下管线工程施工完成后应当检测管线安装质量，确保达到国家有关标准、规范要求；
（五）委托并督促地下管线工程覆土前竣工测量单位在覆土前完成地下管线竣工测量，在竣工测量完成前，禁止施工单位进入下一道程序；
（六）负责地下管线工程资料的收集、归档、报送工作；
（七）法律、法规规定的其他职责。
分项义务 · 「地下管线工程建设单位应当履行下列职责：」
-/
def check_cb9c55c4cc90_21 := review .obligation 7
theorem rule_cb9c55c4cc90_21 (xs : List Item) :
    check_cb9c55c4cc90_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cb9c55c4cc90_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cb9c55c4cc90_21 (List.replicate 7 .yes) = .clear := by decide
example : check_cb9c55c4cc90_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_cb9c55c4cc90_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第二十二条　地下管线工程施工单位应当履行下列职责：
（一）按照工程设计图纸或者施工技术标准施工，设置安全警示设施；依附于道路建设的，还应当按照道路建设单位安排的工期进行施工；
（二）核实既有地下管线现状资料，按照施工方案和既有地下管线保护协议施工；
（三）设置施工标志牌，标明地下管线工程建设单位、施工单位、施工期限、负责人和联系电话等内容；
（四）文明施工，采取扬尘、噪声防治措施以及生态保护措施；
（五）发现未查明的地下管线，应当立即停止施工，采取相应保护措施，并及时通过地下管线工程建设单位向县级以上人民政府住房和城乡建设主管部门报告；
（六）损坏既有地下管线的，应当立即停止施工，采取应急保护措施，并报告县级以上人民政府住房和城乡建设主管部门、地下管线工程建设单位及权属单位；
（七）配合做好地下管线相关测量工作；
（八）法律、法规规定的其他职责。
分项义务 · 「地下管线工程施工单位应当履行下列职责：」
-/
def check_cb9c55c4cc90_22 := review .obligation 8
theorem rule_cb9c55c4cc90_22 (xs : List Item) :
    check_cb9c55c4cc90_22 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_cb9c55c4cc90_22 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_cb9c55c4cc90_22 (List.replicate 8 .yes) = .clear := by decide
example : check_cb9c55c4cc90_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_cb9c55c4cc90_22 (List.replicate 7 .no) = .wrongCount := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第三十八条　综合管廊运营单位负责综合管廊及附属设施的维护和日常管理工作，履行下列职责：
（一）养护和维修综合管廊共用设施设备，保障正常运转；
（二）配备相应的建筑、机电、给排水、消防等专业技术人员，建立值班、检查、档案资料等维护管理制度；
（三）建立安全监控系统，制定安全保障制度；
（四）统筹协调入廊地下管线权属单位日常维护管理，配合和协助地下管线权属单位进行巡查、养护和维修；
（五）保持综合管廊整洁，照明和通风良好；
（六）制定应急预案，发生险情时采取紧急措施，及时通知入廊地下管线权属单位进行抢修，并报告相关主管部门；
（七）及时劝阻综合管廊内擅自开工、未按管廊保护方案施工等可能影响管廊安全的行为；
（八）保障综合管廊安全运行的其他职责。
分项义务 · 「综合管廊运营单位负责综合管廊及附属设施的维护和日常管理工作，履行下列职责：」
-/
def check_cb9c55c4cc90_38 := review .obligation 8
theorem rule_cb9c55c4cc90_38 (xs : List Item) :
    check_cb9c55c4cc90_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_cb9c55c4cc90_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_cb9c55c4cc90_38 (List.replicate 8 .yes) = .clear := by decide
example : check_cb9c55c4cc90_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_cb9c55c4cc90_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第二条　本条例适用于本市行政区域内城市建成区、工业（产业）园区，以及县级以上人民政府划定并公布实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区、工业（产业）园区，以及县级以上人民政府划定并公布实行城市化管理的区域。」
-/
def domain_b059d200837b_2 : Domain := ⟨"江西省", "景德镇市", "城市建成区、工业（产业）园区，以及县级以上人民政府划定并公布实行城市化管理的区域", false⟩
def check_b059d200837b_2 := route domain_b059d200837b_2
theorem rule_b059d200837b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b059d200837b_2 p c fact other = .included ↔ territory domain_b059d200837b_2 p c ∧
    fact domain_b059d200837b_2.subject = .yes ∧ (domain_b059d200837b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b059d200837b_2 p c fact other
example : check_b059d200837b_2 "江西省" "景德镇市" (fun _ => .yes) .no = .included := by decide
example : check_b059d200837b_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b059d200837b_2 "江西省" "景德镇市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第十一条　临街建筑物和构筑物的容貌应当符合下列要求：
（一）外立面装饰、修缮符合规划要求，与周边环境相协调，不得影响市容市貌；
（二）建筑物顶部、外走廊等保持整洁，禁止堆放物品；
（三）除按照规范设置的空调机、太阳能设备以及其他依法批准设置的设施外，禁止在建筑物和构筑物顶部、外墙立面上安装、搭建设施，放置、悬挂物品；
（四）安装防护栏的，不得超出建筑物墙体；
（五）主要街道两侧和重点区域的建筑物阳台外和窗外不得吊挂、晾晒物品，平台、阳台内堆放的物品不得超出护栏的高度。
分项义务 · 「临街建筑物和构筑物的容貌应当符合下列要求：」
-/
def check_b059d200837b_11 := review .obligation 5
theorem rule_b059d200837b_11 (xs : List Item) :
    check_b059d200837b_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b059d200837b_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b059d200837b_11 (List.replicate 5 .yes) = .clear := by decide
example : check_b059d200837b_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_b059d200837b_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第十三条　道路及其附属设施、人防工程设施的容貌应当符合下列要求：
（一）保持道路路面、人行道、路缘石和无障碍设施等整洁、完好；
（二）保持立交桥、人行天桥、人行地下通道、人防工程设施等整洁、完好；
（三）保持道路上设置的交通护栏、隔离墩、窨井盖等附属设施整洁、完好。
道路及其附属设施、人防工程设施的管理维护单位应当定期检查，对不符合前款规定的容貌要求的设施，应当及时修复、更换。
分项义务 · 「道路及其附属设施、人防工程设施的容貌应当符合下列要求：」
-/
def check_b059d200837b_13 := review .obligation 3
theorem rule_b059d200837b_13 (xs : List Item) :
    check_b059d200837b_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b059d200837b_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b059d200837b_13 (List.replicate 3 .yes) = .clear := by decide
example : check_b059d200837b_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_b059d200837b_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第十四条　施工单位经批准进行城市道路改建、扩建以及开挖道路等施工作业，应当遵守下列规定：
（一）在道路施工之前进行公示、公告；
（二）设置明显的警示标志；
（三）及时清理淤泥、污物，不得向排水明沟、检查井、雨水井内倾倒垃圾，保持周围环境整洁；
（四）使用不低于原标准的同类材料，依照原样修复路面，保持与周围容貌相协调；
（五）合理安排施工时间；
（六）作业完毕后及时拆除、清理临时设施。
分项义务 · 「施工单位经批准进行城市道路改建、扩建以及开挖道路等施工作业，应当遵守下列规定：」
-/
def check_b059d200837b_14 := review .obligation 6
theorem rule_b059d200837b_14 (xs : List Item) :
    check_b059d200837b_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b059d200837b_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b059d200837b_14 (List.replicate 6 .yes) = .clear := by decide
example : check_b059d200837b_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_b059d200837b_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第十九条　城市绿化应当符合下列要求：
（一）设计、建设、管理、养护符合相关规范；
（二）注重景观、生态、游憩、防灾等功能，兼顾城市区域功能和生物多样性；
（三）绿地、绿化隔离带布局合理，与周边环境相协调；
（四）道路两侧及隔离带上种植的树木或者其他植物，与交通设施保持必要的距离，不遮挡路灯、交通信号灯、交通标志，不妨碍安全视距，不影响通行。
分项义务 · 「城市绿化应当符合下列要求：」
-/
def check_b059d200837b_19 := review .obligation 4
theorem rule_b059d200837b_19 (xs : List Item) :
    check_b059d200837b_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b059d200837b_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b059d200837b_19 (List.replicate 4 .yes) = .clear := by decide
example : check_b059d200837b_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_b059d200837b_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第三十二条　生活垃圾分类投放管理责任人履行下列职责：
（一）建立生活垃圾分类日常管理制度，并接受市容和环境卫生主管部门的监督检查；
（二）配置、更换、清洁收集容器，维护生活垃圾分类设施；
（三）开展生活垃圾分类宣传、指导，在显著位置公布生活垃圾分类指南、投放时段、投放地点和投放方式；
（四）对生活垃圾分类投放进行监督，发现生活垃圾投放不符合分类标准的，应当要求投放人按照规定重新分拣后再行投放，拒不改正的，责任人可以拒绝其投放，并报告所在地的县（市、区）城市管理部门处理；
（五）劝告、制止翻拣或者混合已分类投放的生活垃圾的行为；
（六）将分类投放的生活垃圾分类集中收置，并交由生活垃圾分类收集、运输单位；
（七）督促生活垃圾收集、运输单位分类收集、运输生活垃圾。
分项义务 · 「生活垃圾分类投放管理责任人履行下列职责：」
-/
def check_b059d200837b_32 := review .obligation 7
theorem rule_b059d200837b_32 (xs : List Item) :
    check_b059d200837b_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b059d200837b_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b059d200837b_32 (List.replicate 7 .yes) = .clear := by decide
example : check_b059d200837b_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_b059d200837b_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第三十六条　生活垃圾处理单位应当履行下列义务：
（一）按照规定配备生活垃圾管理员、操作员和处理设施，保持生活垃圾处理设施正常运转；
（二）按照规定接收生活垃圾，不得将已分类的生活垃圾混合处理；
（三）按照规定安装监控监测设备，并与所在地生态环境主管部门联网，按照有关要求开展自行监测，将污染排放数据实时公开；
（四）建立健全台账管理制度，每日记录生活垃圾处理数量、类别、去向和处理过程中产生的废物，并向市、县（市、区）人民政府市容和环境卫生主管部门报送台账信息；
（五）制定应急预案，并及时向所在地人民政府或者有关部门报备。
分项义务 · 「生活垃圾处理单位应当履行下列义务：」
-/
def check_b059d200837b_36 := review .obligation 5
theorem rule_b059d200837b_36 (xs : List Item) :
    check_b059d200837b_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b059d200837b_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b059d200837b_36 (List.replicate 5 .yes) = .clear := by decide
example : check_b059d200837b_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_b059d200837b_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第三十九条　建筑垃圾由具有专业运输资格的企业运输。建筑垃圾运输应当符合下列要求：
（一）运输车辆应当保持外部干净、整洁；
（二）按照规定时段、线路运输至指定地点；
（三）安装行驶及装卸记录仪或者定位终端设备并保持正常使用；
（四）随车携带建筑垃圾处置核准文件；
（五）采取密闭或者其他措施防止遗撒、飞扬。
运输其他散装物料按照前款相关规定执行。
分项义务 · 「建筑垃圾运输应当符合下列要求：」
-/
def check_b059d200837b_39 := review .obligation 5
theorem rule_b059d200837b_39 (xs : List Item) :
    check_b059d200837b_39 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b059d200837b_39 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b059d200837b_39 (List.replicate 5 .yes) = .clear := by decide
example : check_b059d200837b_39 (List.replicate 5 .unknown) = .pending := by decide
example : check_b059d200837b_39 (List.replicate 4 .no) = .wrongCount := by decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第二条　本条例适用于本市行政区域内的文明行为促进活动及其相关工作。
本条例所称文明行为，是指践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗，推动社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进活动及其相关工作。」
-/
def domain_1a007cf594d0_2 : Domain := ⟨"江西省", "景德镇市", "的文明行为促进活动及其相关工作", false⟩
def check_1a007cf594d0_2 := route domain_1a007cf594d0_2
theorem rule_1a007cf594d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1a007cf594d0_2 p c fact other = .included ↔ territory domain_1a007cf594d0_2 p c ∧
    fact domain_1a007cf594d0_2.subject = .yes ∧ (domain_1a007cf594d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1a007cf594d0_2 p c fact other
example : check_1a007cf594d0_2 "江西省" "景德镇市" (fun _ => .yes) .no = .included := by decide
example : check_1a007cf594d0_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1a007cf594d0_2 "江西省" "景德镇市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文
第二条　本条例适用于本市行政区域内瓷业文化遗产的保护管理、传承利用以及相关活动。
本条例所称的景德镇市瓷业文化遗产，是指御窑厂遗址及中心镇区、落马桥遗址及南部镇区、观音阁遗址片区、湖田窑遗址片区、大午坑明矿遗址、小坞里溪谷原料加工区、绕南制瓷和原料加工区、高岭瓷土开采加工区、蛟潭窑柴产区等遗址、历史片区、乡土聚落、矿山、山林、水域及其所依存的环境，以及相关非物质文化遗产。
不可移动文物、历史文化名城、历史文化街区以及相关非物质文化遗产等的保护管理和传承利用还应当适用文物保护、历史文化名城名镇名村保护和非物质文化遗产保护等法律法规的规定。
地域和事项 · 「本条例适用于本市行政区域内瓷业文化遗产的保护管理、传承利用以及相关活动。」
-/
def domain_aead137d30ba_2 : Domain := ⟨"江西省", "景德镇市", "瓷业文化遗产的保护管理、传承利用以及相关活动", false⟩
def check_aead137d30ba_2 := route domain_aead137d30ba_2
theorem rule_aead137d30ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aead137d30ba_2 p c fact other = .included ↔ territory domain_aead137d30ba_2 p c ∧
    fact domain_aead137d30ba_2.subject = .yes ∧ (domain_aead137d30ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aead137d30ba_2 p c fact other
example : check_aead137d30ba_2 "江西省" "景德镇市" (fun _ => .yes) .no = .included := by decide
example : check_aead137d30ba_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aead137d30ba_2 "江西省" "景德镇市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文
第十八条　驾驶电动自行车上道路通行，应当遵守下列规定：
（一）在非机动车道内行驶，没有非机动车道的，应当靠车行道的右侧行驶；
（二）不得牵引、攀扶车辆或者被其他车辆牵引；
（三）在夜间或者遇有雾、雨、雪、冰雹、沙尘等低能见度情况下，应当开启照明灯光；
（四）按规定安装号牌，并保持号牌清晰、完整，不得故意遮挡、污损号牌；
（五）不得有拨打接听手持电话、浏览电子设备、牵引动物等妨碍安全驾驶的行为；
（六）不得向道路上抛撒物品；
（七）驾驶电动自行车佩戴安全头盔；
（八）法律、法规的其他规定。
分项义务 · 「驾驶电动自行车上道路通行，应当遵守下列规定：」
-/
def check_25e421d70eb8_18 := review .obligation 8
theorem rule_25e421d70eb8_18 (xs : List Item) :
    check_25e421d70eb8_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_25e421d70eb8_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_25e421d70eb8_18 (List.replicate 8 .yes) = .clear := by decide
example : check_25e421d70eb8_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_25e421d70eb8_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文
第十九条　行人、乘车人应当遵守下列规定：
（一）乘坐公交车，应当在停靠站点排队乘车，有序下车，上下车时不得在公交车前后逗留或者横穿；
（二）明知驾驶人无驾驶证、饮酒或者身体疲劳不宜驾驶的，不得乘坐；
（三）不得在车行道上等候车辆或者招呼营运车辆；
（四）不得在通过人行横道时故意缓行或者滞留；
（五）不得干扰驾驶或者有其他影响驾驶人安全驾驶的行为；
（六）妥善看管携带的宠物，不得妨碍道路交通安全；
（七）乘坐摩托车、电动自行车应当佩戴安全头盔；
（八）法律、法规的其他规定。
分项义务 · 「行人、乘车人应当遵守下列规定：」
-/
def check_25e421d70eb8_19 := review .obligation 8
theorem rule_25e421d70eb8_19 (xs : List Item) :
    check_25e421d70eb8_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_25e421d70eb8_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_25e421d70eb8_19 (List.replicate 8 .yes) = .clear := by decide
example : check_25e421d70eb8_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_25e421d70eb8_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文
第二条　本市行政区域内陶瓷文化的保护、传承、创新和发展，适用本条例。
地域和事项 · 「本市行政区域内陶瓷文化的保护、传承、创新和发展，适用本条例。」
-/
def domain_1b8a3df69929_2 : Domain := ⟨"江西省", "景德镇市", "陶瓷文化的保护、传承、创新和发展", false⟩
def check_1b8a3df69929_2 := route domain_1b8a3df69929_2
theorem rule_1b8a3df69929_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b8a3df69929_2 p c fact other = .included ↔ territory domain_1b8a3df69929_2 p c ∧
    fact domain_1b8a3df69929_2.subject = .yes ∧ (domain_1b8a3df69929_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b8a3df69929_2 p c fact other
example : check_1b8a3df69929_2 "江西省" "景德镇市" (fun _ => .yes) .no = .included := by decide
example : check_1b8a3df69929_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b8a3df69929_2 "江西省" "景德镇市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第十八条　在风景名胜区一级保护区内，禁止下列行为：
（一）本条例第十七条所列的行为；
（二）违反风景名胜区规划建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物。
在一级保护区内已建成的宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物，风景名胜区管委会应当按照风景名胜区规划，逐步安排迁出。
分项禁止 · 「在风景名胜区一级保护区内，禁止下列行为：」
-/
def check_c261f9d6802e_18 := review .prohibition 2
theorem rule_c261f9d6802e_18 (xs : List Item) :
    check_c261f9d6802e_18 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_c261f9d6802e_18 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_c261f9d6802e_18 (List.replicate 2 .no) = .clear := by decide
example : check_c261f9d6802e_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_c261f9d6802e_18 (List.replicate 1 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
