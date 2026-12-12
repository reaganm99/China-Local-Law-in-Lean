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

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文
第十五条　市场开办者应当履行下列义务：
（一）负责市场经营设施、安全防范设施和卫生设施的建设、改造和维修；
（二）建立健全市场治安、消防、卫生、环境保护、消费者投诉等制度；
（三）维护市场秩序，配合工商行政管理部门和其他有关部门对市场的监督管理，保护经营者和消费者的合法权益；
（四）协助工商行政管理部门对入场经营者的主体资格和上市交易商品进行审查；
（五）遵守企业年度检验和市场统计制度；
（六）执行工商行政管理部门提出的服务行业配套设置要求；
（七）法律、法规规定的其他义务。
分项义务 · 「市场开办者应当履行下列义务：」
-/
def check_301cf70e3713_15 := review .obligation 7
theorem rule_301cf70e3713_15 (xs : List Item) :
    check_301cf70e3713_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_301cf70e3713_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_301cf70e3713_15 (List.replicate 7 .yes) = .clear := by decide
example : check_301cf70e3713_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_301cf70e3713_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第九条　公安机关在大型活动安全监督管理工作中应当履行下列职责：
（一）制定大型活动安全许可和安全监督管理的工作规范和标准,并向社会公布；
（二）接受安全许可申请，审核许可申请材料，对活动场所进行实地勘验，作出是否许可的决定；
（三）制定大型活动安全监督方案和突发事件紧急处置预案；
（四）协调政府相关职能部门做好各项安全工作，落实安全职责；
（五）建立大型活动不良安全信息记录制度，并向社会公布；
（六）在大型活动举办前，对活动场所组织专项安全检查，发现安全隐患的,责令改正；
（七）在大型活动举办过程中，对安全工作的落实进行指导、监督和检查，发现安全隐患的，及时协调政府有关部门予以解决，或者责令承办者予以调整；
（八）对安全工作人员开展安全宣传、教育；
（九）对现场秩序混乱，可能导致安全事故或者危害公共安全的紧急情况和其他突发事件，及时进行处置；
（十）依法查处大型活动中的违法犯罪行为。
分项义务 · 「公安机关在大型活动安全监督管理工作中应当履行下列职责：」
-/
def check_c0a529df17ad_9 := review .obligation 10
theorem rule_c0a529df17ad_9 (xs : List Item) :
    check_c0a529df17ad_9 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_c0a529df17ad_9 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_c0a529df17ad_9 (List.replicate 10 .yes) = .clear := by decide
example : check_c0a529df17ad_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_c0a529df17ad_9 (List.replicate 9 .no) = .wrongCount := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第十二条　大型活动有下列情形之一的，承办者应当在举办大型活动二十个工作日前向市公安局申请安全许可：
（一）参加人数五千人以上的；
（二）举办场所跨两个以上公安分局辖区的；
（三）有境外组织或者个人参与承办的。
前款规定以外的其他大型活动，承办者应当向举办地所在辖区公安分局申请安全许可。
列举情形之一 · 「大型活动有下列情形之一的，承办者应当在举办大型活动二十个工作日前向市公安局申请安全许可：」
-/
def check_c0a529df17ad_12 := review .alternative 3
theorem rule_c0a529df17ad_12 (xs : List Item) :
    check_c0a529df17ad_12 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_c0a529df17ad_12 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_c0a529df17ad_12 (List.replicate 3 .no) = .clear := by decide
example : check_c0a529df17ad_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_c0a529df17ad_12 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第十九条　大型活动承办者应当遵守下列规定：
（一）依法取得的大型活动安全许可，不得转让；
（二）按照安全许可的日期、时间、地点和内容举办大型活动；
（三）大型活动未经公安机关安全许可，不得对外售票和宣传；
（四）不得超过公安机关核准的人员安全容量印制、发放、出售票证，入场人员不能超过公安机关核准的人员安全容量；
（五）公开售票的，采取票证防伪、现场验票等安全措施；
（六）根据安全需要在场所入口设置安全、有效的验票设施、设备；
（七）保证临时搭建、安装、悬挂的设施、设备的安全；
（八）大型活动使用或者涉及到特种设备的，承办者应当建立健全特种设备安全管理制度和岗位安全责任制度，保证大型活动所使用或者涉及到的特种设备符合安全技术规范要求，并在安全检验合格有效期内；
（九）大型活动需新配置特种设备的，承办者应当向质量技术监督部门告知,并办理登记手续。
分项义务 · 「大型活动承办者应当遵守下列规定：」
-/
def check_c0a529df17ad_19 := review .obligation 9
theorem rule_c0a529df17ad_19 (xs : List Item) :
    check_c0a529df17ad_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c0a529df17ad_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c0a529df17ad_19 (List.replicate 9 .yes) = .clear := by decide
example : check_c0a529df17ad_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_c0a529df17ad_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第二十二条　大型活动现场的安全工作人员应当遵守下列规定：
（一）掌握安全工作方案和处置突发事件应急预案的全部内容；
（二）熟练使用应急广播和指挥系统；
（三）熟练使用消防器材，熟知安全出口和疏散通道位置，理解本岗位应急救援措施；
（四）掌握和运用其他安全工作措施。
分项义务 · 「大型活动现场的安全工作人员应当遵守下列规定：」
-/
def check_c0a529df17ad_22 := review .obligation 4
theorem rule_c0a529df17ad_22 (xs : List Item) :
    check_c0a529df17ad_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c0a529df17ad_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c0a529df17ad_22 (List.replicate 4 .yes) = .clear := by decide
example : check_c0a529df17ad_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_c0a529df17ad_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第二十三条　参加大型活动的人员应当遵守下列规定：
（一）遵守有关法律、法规和规章；
（二）遵守大型活动现场的管理制度；
（三）自觉接受安全检查；
（四）自觉服从现场工作人员的指挥；
（五）不得影响大型活动正常秩序、妨碍公共安全；
（六）遵守社会公德。
分项义务 · 「参加大型活动的人员应当遵守下列规定：」
-/
def check_c0a529df17ad_23 := review .obligation 6
theorem rule_c0a529df17ad_23 (xs : List Item) :
    check_c0a529df17ad_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c0a529df17ad_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c0a529df17ad_23 (List.replicate 6 .yes) = .clear := by decide
example : check_c0a529df17ad_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_c0a529df17ad_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第二条　本条例适用于本市行政区域内的房地产登记。
本条例所称房地产登记，是指依法将房地产权利和其他应当记载的事项在房地产登记簿上予以记载的行为。
本条例所称房地产，是指定着于地表或者地下人工建造的建筑物、构筑物和特定空间及它们所占用的土地。
地域和事项 · 「本条例适用于本市行政区域内的房地产登记。」
-/
def domain_449cd5692bdf_2 : Domain := ⟨"广东省", "珠海市", "的房地产登记", false⟩
def check_449cd5692bdf_2 := route domain_449cd5692bdf_2
theorem rule_449cd5692bdf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_449cd5692bdf_2 p c fact other = .included ↔ territory domain_449cd5692bdf_2 p c ∧
    fact domain_449cd5692bdf_2.subject = .yes ∧ (domain_449cd5692bdf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_449cd5692bdf_2 p c fact other
example : check_449cd5692bdf_2 "广东省" "珠海市" (fun _ => .yes) .no = .included := by decide
example : check_449cd5692bdf_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_449cd5692bdf_2 "广东省" "珠海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第十七条　有下列情形之一的，登记机构应当作出暂缓登记的决定，并书面通知申请人：
（一）房地产权属纠纷尚未解决的；
（二）在本条例规定公告事项的公告期限内，其他人提出异议并确有理由和证据的；
（三）涉及违法用地、违章建筑事项，未经处理或者正在处理之中的；
（四）受理申请后发现申请文件需要修正或者补齐的；
（五）法律、法规或者市政府规章规定应当暂缓登记的。
暂缓登记事由消失后，登记机构应当按本条例规定核准登记。
列举情形之一 · 「有下列情形之一的，登记机构应当作出暂缓登记的决定，并书面通知申请人：」
-/
def check_449cd5692bdf_17 := review .alternative 5
theorem rule_449cd5692bdf_17 (xs : List Item) :
    check_449cd5692bdf_17 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_449cd5692bdf_17 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_449cd5692bdf_17 (List.replicate 5 .no) = .clear := by decide
example : check_449cd5692bdf_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_449cd5692bdf_17 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第二十二条　申请非商品房屋所有权初始登记，应当提交下列文件：
（一）申请书；
（二）身份证明；
（三）土地权属证明；
（四）建设工程规划许可证；
（五）建筑工程竣工验收合格证；
（六）建筑设计总平面图、建筑物竣工图；
（七）其他有关文件。
分项义务 · 「申请非商品房屋所有权初始登记，应当提交下列文件：」
-/
def check_449cd5692bdf_22 := review .obligation 7
theorem rule_449cd5692bdf_22 (xs : List Item) :
    check_449cd5692bdf_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_449cd5692bdf_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_449cd5692bdf_22 (List.replicate 7 .yes) = .clear := by decide
example : check_449cd5692bdf_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_449cd5692bdf_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第二十八条　申请产权转移变更登记的，应当提交下列文件：
（一）申请书；
（二）身份证明；
（三）房地产权属证书；
（四）与产权转移变更有关的合同、协议、证明文件、行政决定书及其他法律文件等。
以划拨方式或者减免地价款方式取得的土地使用权，因产权转移变更按规定需要补交地价款的，还应当提交付清地价款证明书和有关机关的批准文件。
分项义务 · 「申请产权转移变更登记的，应当提交下列文件：」
-/
def check_449cd5692bdf_28 := review .obligation 4
theorem rule_449cd5692bdf_28 (xs : List Item) :
    check_449cd5692bdf_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_449cd5692bdf_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_449cd5692bdf_28 (List.replicate 4 .yes) = .clear := by decide
example : check_449cd5692bdf_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_449cd5692bdf_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第三十一条　申请变更登记的，应当提交下列文件：
（一）申请书；
（二）身份证明；
（三）房地产权属证书；
（四）与房地产变更有关的证明文件、有关部门的批准文件、行政决定等。
分项义务 · 「申请变更登记的，应当提交下列文件：」
-/
def check_449cd5692bdf_31 := review .obligation 4
theorem rule_449cd5692bdf_31 (xs : List Item) :
    check_449cd5692bdf_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_449cd5692bdf_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_449cd5692bdf_31 (List.replicate 4 .yes) = .clear := by decide
example : check_449cd5692bdf_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_449cd5692bdf_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文
第五条　市、区人民政府财政部门（以下简称财政部门）是政府非税收入的主管部门，依法履行下列职责：
（一）实施政府非税收入管理的法律、法规和规章，根据有关法律、法规和规章，制定政府非税收入、政府非税收入票据和彩票管理的具体规定；
（二）参与政府非税收入项目的设立和调整，参与特许经营项目收费的审定；
（三）负责政府非税收入的征缴、核算和监督管理；
（四）负责编制政府非税收入预、决算；
（五）负责政府非税收入票据的保管、发放、使用核销、检查等日常管理；
（六）负责对政府彩票的销售、发行和资金使用实行监督管理；
（七）法律、法规和规章规定的其他政府非税收入管理职责。
市、区人民政府财政部门下设政府非税收入管理机构，负责政府非税收入征收管理的具体工作。
分项义务 · 「市、区人民政府财政部门（以下简称财政部门）是政府非税收入的主管部门，依法履行下列职责：」
-/
def check_020f70037f84_5 := review .obligation 7
theorem rule_020f70037f84_5 (xs : List Item) :
    check_020f70037f84_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_020f70037f84_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_020f70037f84_5 (List.replicate 7 .yes) = .clear := by decide
example : check_020f70037f84_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_020f70037f84_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文
第十三条　执收单位应当履行下列职责：
（一）向社会公告由本执收单位负责征收或者收取的政府非税收入项目及其依据、范围、标准、时间、程序；
（二）在规定时间内向本级财政部门编报本部门、本单位政府非税收入年度预、决算草案；
（三）依法向缴款义务人足额征缴政府非税收入款项；
（四）记录、汇总、核对并向本级财政部门定期报告本单位政府非税收入收缴情况。
分项义务 · 「执收单位应当履行下列职责：」
-/
def check_020f70037f84_13 := review .obligation 4
theorem rule_020f70037f84_13 (xs : List Item) :
    check_020f70037f84_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_020f70037f84_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_020f70037f84_13 (List.replicate 4 .yes) = .clear := by decide
example : check_020f70037f84_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_020f70037f84_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第二条　本市行政区域内的文明行为规范及实施工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规，培育和践行社会主义核心价值观，恪守社会主义道德，维护公序良俗，引领社会风尚，推动新时代社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为规范及实施工作，适用本条例。」
-/
def domain_a7368e6db50d_2 : Domain := ⟨"广东省", "珠海市", "的文明行为规范及实施工作", false⟩
def check_a7368e6db50d_2 := route domain_a7368e6db50d_2
theorem rule_a7368e6db50d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a7368e6db50d_2 p c fact other = .included ↔ territory domain_a7368e6db50d_2 p c ∧
    fact domain_a7368e6db50d_2.subject = .yes ∧ (domain_a7368e6db50d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a7368e6db50d_2 p c fact other
example : check_a7368e6db50d_2 "广东省" "珠海市" (fun _ => .yes) .no = .included := by decide
example : check_a7368e6db50d_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a7368e6db50d_2 "广东省" "珠海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第四条　市、区精神文明建设委员会负责统筹、指导、协调本行政区域内文明行为规范实施工作。
市、区精神文明建设委员会办公室负责文明行为规范实施日常工作，履行下列职责：
（一）制定文明行为规范实施工作规划和计划；
（二）建立健全文明行为规范实施工作目标责任制和考评制度；
（三）建立健全文明行为评估体系，定期组织开展文明行为指数测评；
（四）监督、检查文明行为规范实施工作情况；
（五）组织开展文明行为宣传、表彰等活动；
（六）其他文明行为规范实施工作职责。
分项义务 · 「市、区精神文明建设委员会办公室负责文明行为规范实施日常工作，履行下列职责：」
-/
def check_a7368e6db50d_4 := review .obligation 6
theorem rule_a7368e6db50d_4 (xs : List Item) :
    check_a7368e6db50d_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a7368e6db50d_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a7368e6db50d_4 (List.replicate 6 .yes) = .clear := by decide
example : check_a7368e6db50d_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7368e6db50d_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第九条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
（一）衣着得体、言行举止文明；
（二）在公共场所和公共交通工具内服从现场管理，遵守现场秩序，避免妨碍他人；
（三）乘坐厢式电梯时先出后进，乘坐扶手电梯时依次有序站立，上下楼梯靠右通行；
（四）遵守观赏礼仪，依照有关提示和引导观看各种展览、演出、比赛；
（五）娱乐、健身时合理使用场地、设施、设备，不得有挤占公共空间、大声喧哗等干扰他人的行为；
（六）其他维护公共场所秩序的文明行为规范。
分项义务 · 「在维护公共场所秩序方面，应当遵守下列文明行为规范：」
-/
def check_a7368e6db50d_9 := review .obligation 6
theorem rule_a7368e6db50d_9 (xs : List Item) :
    check_a7368e6db50d_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a7368e6db50d_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a7368e6db50d_9 (List.replicate 6 .yes) = .clear := by decide
example : check_a7368e6db50d_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7368e6db50d_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第十一条　在维护交通秩序方面，应当遵守下列文明行为规范：
（一）驾驶机动车、非机动车时，按照道路标志、标线、交通信号灯指示通行，礼让行人和执行紧急任务的警车、消防车、救护车等优先通行车辆，规范使用灯光和喇叭，不得向车外吐痰、抛洒物品；
（二）驾驶车辆通过积水路段时，减速慢行，防止积水溅起妨碍他人；
（三）车辆上下客规范停靠，不得妨碍他人通行；
（四）依法依规使用公共自行车等互联网租赁交通工具，规范有序停放车辆；
（五）不得在公共道路上使用滑板、旱冰鞋等滑行工具；
（六）步行通过公共道路时遵守交通规则，在确保安全的前提下尽量快速通过，通过交通路口和斑马线时不得低头看手机等电子设备；
（七）乘坐公共交通工具时，主动为行动不便的乘客让座；
（八）其他维护交通秩序的文明行为规范。
分项义务 · 「在维护交通秩序方面，应当遵守下列文明行为规范：」
-/
def check_a7368e6db50d_11 := review .obligation 8
theorem rule_a7368e6db50d_11 (xs : List Item) :
    check_a7368e6db50d_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a7368e6db50d_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a7368e6db50d_11 (List.replicate 8 .yes) = .clear := by decide
example : check_a7368e6db50d_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_a7368e6db50d_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第十二条　在旅游观光方面，应当遵守下列文明行为规范：
（一）尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；
（二）在口岸地区文明通关；
（三）维护景区景点游览秩序，服从管理；
（四）爱护景区景点公共设施，不得采摘花果、攀折树木、践踏植被，维护景区环境；
（五）爱护文物古迹及其他重要历史文化遗产，不得随意刻划、涂画、张贴、攀爬；
（六）保护英雄烈士纪念设施，不得破坏纪念英雄烈士环境氛围；
（七）其他文明旅游的行为规范。
分项义务 · 「在旅游观光方面，应当遵守下列文明行为规范：」
-/
def check_a7368e6db50d_12 := review .obligation 7
theorem rule_a7368e6db50d_12 (xs : List Item) :
    check_a7368e6db50d_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a7368e6db50d_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a7368e6db50d_12 (List.replicate 7 .yes) = .clear := by decide
example : check_a7368e6db50d_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_a7368e6db50d_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第十四条　在保护生态环境方面，应当遵守下列文明行为规范：
（一）自觉遵守生活垃圾减量的规定，依法依规分类投放生活垃圾；
（二）爱护海域、河流、湖泊，不得在森林、草地、沙滩上违规摆卖、烹饪、烧烤食品，不得倾倒、焚烧垃圾；
（三）依法保护野生动物，禁止滥食野生动物及其制品；
（四）其他保护生态环境的文明行为规范。
分项义务 · 「在保护生态环境方面，应当遵守下列文明行为规范：」
-/
def check_a7368e6db50d_14 := review .obligation 4
theorem rule_a7368e6db50d_14 (xs : List Item) :
    check_a7368e6db50d_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a7368e6db50d_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a7368e6db50d_14 (List.replicate 4 .yes) = .clear := by decide
example : check_a7368e6db50d_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_a7368e6db50d_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第十五条　在使用互联网方面，应当遵守下列文明行为规范：
（一）维护网络安全和网络秩序，营造绿色网络环境；
（二）传播先进文化，自觉抵制有害身心健康的网络作品和产品，摒弃低俗和具有迷信、淫秽、暴力等内容的信息；
（三）尊重他人隐私和其他合法权益；
（四）拒绝编造、传播虚假信息或者其他未经证实的信息；
（五）尊重自主创新，不得侵犯他人知识产权；
（六）其他维护网络文明的行为规范。
分项义务 · 「在使用互联网方面，应当遵守下列文明行为规范：」
-/
def check_a7368e6db50d_15 := review .obligation 6
theorem rule_a7368e6db50d_15 (xs : List Item) :
    check_a7368e6db50d_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a7368e6db50d_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a7368e6db50d_15 (List.replicate 6 .yes) = .clear := by decide
example : check_a7368e6db50d_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7368e6db50d_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第十七条　在维护医疗秩序方面，应当遵守下列文明行为规范：
（一）医务人员应当尊重患者，恪守医德，尊重患者的知情权、同意权和隐私权，引导患者在规定区域候诊，为患者保守医疗秘密和健康隐私；
（二）医务人员不得过度诊疗，不得索取和非法收受患者财物，不得利用执业之便谋取不正当利益；
（三）患者和家属应当尊重医务人员和医学规律，遵守医疗秩序，听从工作人员指引，配合开展诊疗活动；
（四）保持诊疗场所的整洁和安静，不得随意丢弃医疗废弃物；
（五）患者和家属不得侮辱、谩骂、威胁、殴打、挟持医务人员，医疗纠纷应当通过合法途径处理，不得聚众闹事；
（六）其他应当遵守的医疗文明行为规范。
分项义务 · 「在维护医疗秩序方面，应当遵守下列文明行为规范：」
-/
def check_a7368e6db50d_17 := review .obligation 6
theorem rule_a7368e6db50d_17 (xs : List Item) :
    check_a7368e6db50d_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a7368e6db50d_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a7368e6db50d_17 (List.replicate 6 .yes) = .clear := by decide
example : check_a7368e6db50d_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7368e6db50d_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文
第二条　本条例适用于本市行政区域内档案机构以及公民、法人和其他组织收集、管理、利用档案、文件的行为。
地域和事项 · 「本条例适用于本市行政区域内档案机构以及公民、法人和其他组织收集、管理、利用档案、文件的行为。」
-/
def domain_fe9a5c343e04_2 : Domain := ⟨"广东省", "珠海市", "档案机构以及公民、法人和其他组织收集、管理、利用档案、文件的行为", false⟩
def check_fe9a5c343e04_2 := route domain_fe9a5c343e04_2
theorem rule_fe9a5c343e04_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe9a5c343e04_2 p c fact other = .included ↔ territory domain_fe9a5c343e04_2 p c ∧
    fact domain_fe9a5c343e04_2.subject = .yes ∧ (domain_fe9a5c343e04_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe9a5c343e04_2 p c fact other
example : check_fe9a5c343e04_2 "广东省" "珠海市" (fun _ => .yes) .no = .included := by decide
example : check_fe9a5c343e04_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe9a5c343e04_2 "广东省" "珠海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第二十条　乡镇自用船舶，除应当遵守避碰规则和海事机构发布的航行特别规定外，还应当遵守下列规定：
（一）乡镇自用船舶所有人或者操作人员不得将其船舶交给不具有操作能力的人员操作；
（二）不得在洪水、水流湍急时或者大风、大雾等恶劣天气状况下航行；
（三）不得超出核定区域活动，不得在主航道航行，需借用主航道时应靠边航行，穿越主航道时应加强瞭望，避让其他船舶，严禁乡镇自用船舶在主航道或者禁止抛锚水域停泊；
（四）不得从事经营性运输活动，不得载运易燃、易爆、有毒、有害等危险品。
分项义务 · 「乡镇自用船舶，除应当遵守避碰规则和海事机构发布的航行特别规定外，还应当遵守下列规定：」
-/
def check_3c4dcfe661fa_20 := review .obligation 4
theorem rule_3c4dcfe661fa_20 (xs : List Item) :
    check_3c4dcfe661fa_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3c4dcfe661fa_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3c4dcfe661fa_20 (List.replicate 4 .yes) = .clear := by decide
example : check_3c4dcfe661fa_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_3c4dcfe661fa_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第三十六条　有下列情形之一的，市海上搜救中心可以决定中止海上搜救行动，并向市人民政府和广东省海上搜救中心报告：
（一）受气象、海况、技术状况等客观条件限制，致使海上搜救行动无法进行的；
（二）继续搜救将危及参与搜救人员和搜救船舶、设施、航空器等自身安全的。
上述情形消失或者认为需要时，市海上搜救中心应当立即恢复海上搜救行动。
列举情形之一 · 「有下列情形之一的，市海上搜救中心可以决定中止海上搜救行动，并向市人民政府和广东省海上搜救中心报告：」
-/
def check_3c4dcfe661fa_36 := review .alternative 2
theorem rule_3c4dcfe661fa_36 (xs : List Item) :
    check_3c4dcfe661fa_36 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_3c4dcfe661fa_36 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_3c4dcfe661fa_36 (List.replicate 2 .no) = .clear := by decide
example : check_3c4dcfe661fa_36 (List.replicate 2 .unknown) = .pending := by decide
example : check_3c4dcfe661fa_36 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第三十七条　有下列情形之一的，可以终止海上搜救行动：
（一）所有可能存在遇险人员的区域均已搜寻；
（二）遇险人员在当时的气温、水温、风、浪条件下得以生存的可能性已完全不存在；
（三）海上突发事件应急反应已获得成功或者紧急情况已经不复存在；
（四）海上突发事件的危害已彻底消除或者已得到控制，不再有扩展或者复发的可能。
海上搜救行动的终止由市海上搜救中心确定，必要时，报请市人民政府决定。终止决定应当及时向参加海上搜救行动的单位和个人通报。
列举情形之一 · 「有下列情形之一的，可以终止海上搜救行动：」
-/
def check_3c4dcfe661fa_37 := review .alternative 4
theorem rule_3c4dcfe661fa_37 (xs : List Item) :
    check_3c4dcfe661fa_37 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_3c4dcfe661fa_37 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_3c4dcfe661fa_37 (List.replicate 4 .no) = .clear := by decide
example : check_3c4dcfe661fa_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_3c4dcfe661fa_37 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文
第二条　本条例适用于本市行政区域内商业港口的规划、建设、生产、经营、管理以及其他与商业港口有关的活动。
地域和事项 · 「本条例适用于本市行政区域内商业港口的规划、建设、生产、经营、管理以及其他与商业港口有关的活动。」
-/
def domain_4ad8bd349c7e_2 : Domain := ⟨"广东省", "珠海市", "商业港口的规划、建设、生产、经营、管理以及其他与商业港口有关的活动", false⟩
def check_4ad8bd349c7e_2 := route domain_4ad8bd349c7e_2
theorem rule_4ad8bd349c7e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ad8bd349c7e_2 p c fact other = .included ↔ territory domain_4ad8bd349c7e_2 p c ∧
    fact domain_4ad8bd349c7e_2.subject = .yes ∧ (domain_4ad8bd349c7e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ad8bd349c7e_2 p c fact other
example : check_4ad8bd349c7e_2 "广东省" "珠海市" (fun _ => .yes) .no = .included := by decide
example : check_4ad8bd349c7e_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ad8bd349c7e_2 "广东省" "珠海市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
