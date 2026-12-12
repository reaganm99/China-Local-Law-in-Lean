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

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文
第二条　本市行政区域内安化黑茶文化遗产的保护、保存工作，适用本条例。
地域和事项 · 「本市行政区域内安化黑茶文化遗产的保护、保存工作，适用本条例。」
-/
def domain_7b9782f5cf34_2 : Domain := ⟨"湖南省", "益阳市", "安化黑茶文化遗产的保护、保存工作", false⟩
def check_7b9782f5cf34_2 := route domain_7b9782f5cf34_2
theorem rule_7b9782f5cf34_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b9782f5cf34_2 p c fact other = .included ↔ territory domain_7b9782f5cf34_2 p c ∧
    fact domain_7b9782f5cf34_2.subject = .yes ∧ (domain_7b9782f5cf34_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b9782f5cf34_2 p c fact other
example : check_7b9782f5cf34_2 "湖南省" "益阳市" (fun _ => .yes) .no = .included := by decide
example : check_7b9782f5cf34_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b9782f5cf34_2 "湖南省" "益阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文
第十六条　农村村民申请建设住房，应当具备下列材料：
（一）建房申请书；
（二）申请人身份证和户口簿；
（三）农村宅基地和建房（规划许可）申请表；
（四）农村宅基地使用承诺书；
（五）住房建设工程设计方案或者由住房和城乡建设部门免费提供的建筑设计图；
（六）法律、法规、规章规定的其他申请材料。
前款第三项、第四项的格式文书，由申请人到村民委员会领取，并由村民委员会指导填写。
分项义务 · 「农村村民申请建设住房，应当具备下列材料：」
-/
def check_22518f8f11f9_16 := review .obligation 6
theorem rule_22518f8f11f9_16 (xs : List Item) :
    check_22518f8f11f9_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_22518f8f11f9_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_22518f8f11f9_16 (List.replicate 6 .yes) = .clear := by decide
example : check_22518f8f11f9_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_22518f8f11f9_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文
第一条　本市行政区域内，开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作，适用本规定。
本规定所称家政服务，是指由家政服务机构指派、介绍或者家政服务消费者自行雇佣的家政服务人员进入消费者住所或者在消费者指定场所有偿提供照护、保洁、烹饪等满足家庭日常生活需求的服务活动。
本规定所称家政服务机构，是指依法设立，从事家政服务经营活动的法人、非法人组织和个体工商户，包括员工制家政企业和家政服务中介机构等。
地域和事项 · 「本市行政区域内，开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作，适用本规定。」
-/
def domain_4e949b3e656c_1 : Domain := ⟨"湖南省", "益阳市", "，开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作", false⟩
def check_4e949b3e656c_1 := route domain_4e949b3e656c_1
theorem rule_4e949b3e656c_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e949b3e656c_1 p c fact other = .included ↔ territory domain_4e949b3e656c_1 p c ∧
    fact domain_4e949b3e656c_1.subject = .yes ∧ (domain_4e949b3e656c_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e949b3e656c_1 p c fact other
example : check_4e949b3e656c_1 "湖南省" "益阳市" (fun _ => .yes) .no = .included := by decide
example : check_4e949b3e656c_1 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e949b3e656c_1 "湖南省" "益阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_729396205fcc_2 : Domain := ⟨"湖南省", "益阳市", "扬尘污染防治及其监督管理活动", false⟩
def check_729396205fcc_2 := route domain_729396205fcc_2
theorem rule_729396205fcc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_729396205fcc_2 p c fact other = .included ↔ territory domain_729396205fcc_2 p c ∧
    fact domain_729396205fcc_2.subject = .yes ∧ (domain_729396205fcc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_729396205fcc_2 p c fact other
example : check_729396205fcc_2 "湖南省" "益阳市" (fun _ => .yes) .no = .included := by decide
example : check_729396205fcc_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_729396205fcc_2 "湖南省" "益阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_9c19719dea49_2 : Domain := ⟨"湖南省", "益阳市", "的文明行为促进及其相关工作", false⟩
def check_9c19719dea49_2 := route domain_9c19719dea49_2
theorem rule_9c19719dea49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9c19719dea49_2 p c fact other = .included ↔ territory domain_9c19719dea49_2 p c ∧
    fact domain_9c19719dea49_2.subject = .yes ∧ (domain_9c19719dea49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9c19719dea49_2 p c fact other
example : check_9c19719dea49_2 "湖南省" "益阳市" (fun _ => .yes) .no = .included := by decide
example : check_9c19719dea49_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9c19719dea49_2 "湖南省" "益阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文
第十三条　具有下列情形之一的，应当免收机动车停车费：
（一）进入国家机关、社会团体及其他公益、公用企事业单位办理业务并能提供相关凭证的车辆，但是进入医院、学校的免费停车时长由发展和改革部门确定；
（二）执行任务的军、警车辆和消防车、有标识的行政执法车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车；
（三）各类非居住区停车设施对持有本人残疾人证、驾驶证和车辆行驶证的残疾人驾驶的本人专用车辆；
（四）在夜间免费停车时段或者其他限时免费停车时段，停泊在规定停车设施的车辆；
（五）法律、法规规定应当免收停车费的其他情形。
鼓励经营性停车设施经营者或者管理者根据不同区域、时段延长免费停放时间，对前款规定以外的短时停车实行免费。
列举情形之一 · 「具有下列情形之一的，应当免收机动车停车费：」
-/
def check_107252bc72e6_13 := review .alternative 5
theorem rule_107252bc72e6_13 (xs : List Item) :
    check_107252bc72e6_13 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_107252bc72e6_13 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_107252bc72e6_13 (List.replicate 5 .no) = .clear := by decide
example : check_107252bc72e6_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_107252bc72e6_13 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文
第十八条　分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类日常管理制度，公告不同类别的生活垃圾投放时间、投放地点、投放方式等；
（二）开展生活垃圾分类宣传，指导、督促单位和个人做好生活垃圾源头减量和分类工作；
（三）按照相关要求设置生活垃圾分类投放收集点和收集容器，保持收集设施、收集容器的清洁完好及周边环境整洁；
（四）将生活垃圾分类收集到指定收集站点，并交由符合规定的单位收集运输；
（五）劝阻不按照分类管理规定投放生活垃圾，或者混合收集、运输已分类的生活垃圾的行为；
（六）法律、法规规定的其他职责。
分类投放管理责任人可以采取购买服务等方式履行前款规定的职责，但不免除其管理责任。
分项义务 · 「分类投放管理责任人应当履行下列职责：」
-/
def check_6b431ce82e03_18 := review .obligation 6
theorem rule_6b431ce82e03_18 (xs : List Item) :
    check_6b431ce82e03_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6b431ce82e03_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6b431ce82e03_18 (List.replicate 6 .yes) = .clear := by decide
example : check_6b431ce82e03_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_6b431ce82e03_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文
第二十条　从事生活垃圾分类收集、分类运输的单位，应当遵守下列规定：
（一）根据生活垃圾类别、运输量、作业时间等要求，配备符合要求的收集、运输设备和人员，并保持收集、运输设备功能完好、标识明显、外观整洁；
（二）按照规定的时间、路线和要求分类收集、分类运输生活垃圾，避免或者减少噪声扰民，防止遗撒生活垃圾、滴漏污水；
（三）及时把生活垃圾分类收集、分类运输至符合规定的转运站或者处置场所；
（四）建立台账，记录生活垃圾来源、种类、数量、去向等；
（五）其他有关生活垃圾分类收集、分类运输的规定。
分项义务 · 「从事生活垃圾分类收集、分类运输的单位，应当遵守下列规定：」
-/
def check_6b431ce82e03_20 := review .obligation 5
theorem rule_6b431ce82e03_20 (xs : List Item) :
    check_6b431ce82e03_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6b431ce82e03_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6b431ce82e03_20 (List.replicate 5 .yes) = .clear := by decide
example : check_6b431ce82e03_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_6b431ce82e03_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文
第二十二条　生活垃圾处置单位应当遵守下列规定：
（一）按照规定的时间和要求接收并分类处置生活垃圾；
（二）做好场（厂）区道路、厂房和垃圾处置设施设备及其辅助设施设备的定期保养和维护，确保设施设备安全运行；
（三）建立管理台账，记录每日接收、处置生活垃圾的种类、数量，以及资源化利用产品质量检验报告、出厂销售流向等情况；
（四）按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开，监测设备应当与生态环境主管部门的监控设备联网；
（五）制定应对设施故障、事故等突发事件的应急预案；
（六）配套建设相应的参观、宣传设施，在规定的公众开放日接待社会公众参观、访问；
（七）其他有关生活垃圾处置的规定。
分项义务 · 「生活垃圾处置单位应当遵守下列规定：」
-/
def check_6b431ce82e03_22 := review .obligation 7
theorem rule_6b431ce82e03_22 (xs : List Item) :
    check_6b431ce82e03_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6b431ce82e03_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6b431ce82e03_22 (List.replicate 7 .yes) = .clear := by decide
example : check_6b431ce82e03_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_6b431ce82e03_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文
第二条　本条例适用于本市行政区域内的畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者的养殖污染防治及其监督管理工作。
本条例所称畜禽养殖场、养殖小区，是指养殖规模年出栏生猪五百头以上或者折算为同等养殖量的其他畜禽的集中饲养场所。
本条例所称畜禽养殖专业户，是指畜禽养殖规模年出栏生猪五十头以上不足五百头或者折算为同等养殖量的其他畜禽的单位或者个人。
本条例所称小型畜禽养殖户，是指畜禽养殖规模年出栏生猪十头以上不足五十头或者折算为同等养殖量的其他畜禽的单位或者个人。
本条例所称水产养殖者，是指水产养殖面积十亩以上、综合种养面积五十亩以上、设施渔业面积二百平方米以上的单位或者个人。
地域和事项 · 「本条例适用于本市行政区域内的畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者的养殖污染防治及其监督管理工作。」
-/
def domain_dde632f7bb66_2 : Domain := ⟨"湖南省", "益阳市", "的畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者的养殖污染防治及其监督管理工作", false⟩
def check_dde632f7bb66_2 := route domain_dde632f7bb66_2
theorem rule_dde632f7bb66_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dde632f7bb66_2 p c fact other = .included ↔ territory domain_dde632f7bb66_2 p c ∧
    fact domain_dde632f7bb66_2.subject = .yes ∧ (domain_dde632f7bb66_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dde632f7bb66_2 p c fact other
example : check_dde632f7bb66_2 "湖南省" "益阳市" (fun _ => .yes) .no = .included := by decide
example : check_dde632f7bb66_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dde632f7bb66_2 "湖南省" "益阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文
第三十二条　资江流域水生生物保护区、饮用水水源一级保护区禁止垂钓。资江干流其他区域进行休闲垂钓的，应当遵守下列规定：
（一）不得一人多杆、一线多钩、多线多钩垂钓；
（二）不得使用视频辅助装置、探鱼设备垂钓；
（三）不得使用船艇、排筏等水上漂浮物进行垂钓；
（四）不得使用含有毒有害物质的钓饵、窝料和添加剂以及鱼虾类活体水生生物饵料垂钓。
垂钓人员应当及时清理垂钓活动产生的垃圾、废弃物。
分项义务 · 「资江干流其他区域进行休闲垂钓的，应当遵守下列规定：」
-/
def check_3903067399c5_32 := review .obligation 4
theorem rule_3903067399c5_32 (xs : List Item) :
    check_3903067399c5_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3903067399c5_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3903067399c5_32 (List.replicate 4 .yes) = .clear := by decide
example : check_3903067399c5_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_3903067399c5_32 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
