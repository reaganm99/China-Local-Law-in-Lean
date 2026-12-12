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

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文
第二条　本条例适用于本市行政区域内泉州世界遗产的保护、管理、利用以及相关活动。
本条例所称泉州世界遗产，是指列入联合国教科文组织《世界遗产名录》的“泉州：宋元中国的世界海洋商贸中心”系列遗产，由22处代表性史迹（以下简称遗产点）及其关联环境所构成的整体。
地域和事项 · 「本条例适用于本市行政区域内泉州世界遗产的保护、管理、利用以及相关活动。」
-/
def domain_706626cb4662_2 : Domain := ⟨"福建省", "泉州市", "泉州世界遗产的保护、管理、利用以及相关活动", false⟩
def check_706626cb4662_2 := route domain_706626cb4662_2
theorem rule_706626cb4662_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_706626cb4662_2 p c fact other = .included ↔ territory domain_706626cb4662_2 p c ∧
    fact domain_706626cb4662_2.subject = .yes ∧ (domain_706626cb4662_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_706626cb4662_2 p c fact other
example : check_706626cb4662_2 "福建省" "泉州市" (fun _ => .yes) .no = .included := by decide
example : check_706626cb4662_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_706626cb4662_2 "福建省" "泉州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文
第十九条　任何单位和个人应当遵守泉州世界遗产保护管理的有关规定，在遗产保护区划内不得有下列行为：
（一）刻划、涂污或者以其他方式损坏遗产；
（二）刻划、涂污、损毁或者擅自移动、拆除遗产保护标志、保护设施和界碑（桩）、标识碑、指示牌；
（三）违法排放污染物；
（四）引进与当地生态环境不相协调的外来生物物种；
（五）新建、改建、扩建不符合泉州世界遗产保护管理规划、遗产点文物保护专项规划和建设管控专项细则的建（构）筑物或者设施；
（六）其他危害泉州世界遗产的行为。
在遗产区内，禁止存放燃烧性、爆炸性、腐蚀性等危险物质；在遗产区和缓冲区内，禁止采石、采砂、采矿、造坟、毁林等破坏历史风貌和生态环境的行为。
分项禁止 · 「任何单位和个人应当遵守泉州世界遗产保护管理的有关规定，在遗产保护区划内不得有下列行为：」
-/
def check_706626cb4662_19 := review .prohibition 6
theorem rule_706626cb4662_19 (xs : List Item) :
    check_706626cb4662_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_706626cb4662_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_706626cb4662_19 (List.replicate 6 .no) = .clear := by decide
example : check_706626cb4662_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_706626cb4662_19 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第四条　制定地方性法规，应当遵循下列原则：
（一）符合宪法的规定、原则和精神；
（二）依照法定的权限和程序，不与上位法相抵触，维护社会主义法制的统一和尊严；
（三）从本市市情和实际需要出发，适应经济社会发展和全面深化改革的要求；
（四）从全局和人民群众的根本利益出发，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，防止部门利益倾向；
（五）发展全过程人民民主，体现人民的意志，坚持立法公开，保障人民通过多种途径参与立法活动；
（六）法规规范应当明确、具体，具有针对性和可执行性；
（七）对上位法已经明确规定的内容，一般不作重复性规定。
分项义务 · 「制定地方性法规，应当遵循下列原则：」
-/
def check_b81f696610d8_4 := review .obligation 7
theorem rule_b81f696610d8_4 (xs : List Item) :
    check_b81f696610d8_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b81f696610d8_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b81f696610d8_4 (List.replicate 7 .yes) = .clear := by decide
example : check_b81f696610d8_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_b81f696610d8_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文
第二条　本市行政区域内传承弘扬、创新发展“晋江经验”，适用本条例。
地域和事项 · 「本市行政区域内传承弘扬、创新发展“晋江经验”，适用本条例。」
-/
def domain_57af5347c9e1_2 : Domain := ⟨"福建省", "泉州市", "传承弘扬、创新发展“晋江经验”", false⟩
def check_57af5347c9e1_2 := route domain_57af5347c9e1_2
theorem rule_57af5347c9e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57af5347c9e1_2 p c fact other = .included ↔ territory domain_57af5347c9e1_2 p c ∧
    fact domain_57af5347c9e1_2.subject = .yes ∧ (domain_57af5347c9e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57af5347c9e1_2 p c fact other
example : check_57af5347c9e1_2 "福建省" "泉州市" (fun _ => .yes) .no = .included := by decide
example : check_57af5347c9e1_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57af5347c9e1_2 "福建省" "泉州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文
第二条　本市行政区域内孤独症儿童的筛查诊断、康复教育、保障支持以及相关管理监督等活动，适用本条例。
本条例所称孤独症儿童，是指患有孤独症谱系障碍的未成年人。
地域和事项 · 「本市行政区域内孤独症儿童的筛查诊断、康复教育、保障支持以及相关管理监督等活动，适用本条例。」
-/
def domain_1cb202aeb7f6_2 : Domain := ⟨"福建省", "泉州市", "孤独症儿童的筛查诊断、康复教育、保障支持以及相关管理监督等活动", false⟩
def check_1cb202aeb7f6_2 := route domain_1cb202aeb7f6_2
theorem rule_1cb202aeb7f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1cb202aeb7f6_2 p c fact other = .included ↔ territory domain_1cb202aeb7f6_2 p c ∧
    fact domain_1cb202aeb7f6_2.subject = .yes ∧ (domain_1cb202aeb7f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1cb202aeb7f6_2 p c fact other
example : check_1cb202aeb7f6_2 "福建省" "泉州市" (fun _ => .yes) .no = .included := by decide
example : check_1cb202aeb7f6_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1cb202aeb7f6_2 "福建省" "泉州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文
第二十四条　在内沟河管理范围内，禁止下列行为：
（一）在划定为饮用水水源保护区的引水渠和市、区人民政府公告的景观内沟河洗涤物品、游泳；
（二）悬挂、晾晒影响景观的物品；
（三）饲养家禽、牲畜；
（四）种植阻碍行洪的林木、高秆作物或者擅自砍伐树木；
（五）弃埋动物尸体；
（六）炸鱼、电鱼、毒鱼或者使用禁用渔具捕捞；
（七）设置洗车点；
（八）倾倒、堆放、贮存固体废物和其他污染物；
（九）违法排放污（粪）水；
（十）擅自铺设跨河、穿河、穿堤、临河的缆线、管道；
（十一）擅自在内沟河加盖、加铺设施或者设置大型户外广告等；
（十二）破坏、侵占和毁损驳岸等防洪工程和水文、通信设施以及防汛备用的器材、物料等；
（十三）擅自填河断水、拦河筑堰、设置阻水抽水设施；
（十四）在界桩、公告牌上张贴、涂污、刻划，或者移动、拆除、损毁界桩、公告牌；
（十五）法律法规规定的其他破坏内沟河水系和环境、损坏内沟河附属设施的行为。
分项禁止 · 「在内沟河管理范围内，禁止下列行为：」
-/
def check_e0bd56d29013_24 := review .prohibition 15
theorem rule_e0bd56d29013_24 (xs : List Item) :
    check_e0bd56d29013_24 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_e0bd56d29013_24 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_e0bd56d29013_24 (List.replicate 15 .no) = .clear := by decide
example : check_e0bd56d29013_24 (List.replicate 15 .unknown) = .pending := by decide
example : check_e0bd56d29013_24 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第十三条　建（构）筑物或者其他设施应当符合下列规定：
（一）新建、扩建、改建的，其外观、造型、装饰与规划审批要求一致；
（二）外立面整洁、美观、完好，出现污损有碍市容的，应当及时清洗、修复；
（三）屋顶、公共楼道和入户大堂等保持整洁，不得堆放杂物。
分项义务 · 「建（构）筑物或者其他设施应当符合下列规定：」
-/
def check_b6387b71898a_13 := review .obligation 3
theorem rule_b6387b71898a_13 (xs : List Item) :
    check_b6387b71898a_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b6387b71898a_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b6387b71898a_13 (List.replicate 3 .yes) = .clear := by decide
example : check_b6387b71898a_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_b6387b71898a_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第二十二条　城市道路及公用设施应当符合下列规定：
（一）道路路面、无障碍设施整洁、畅通、完好；
（二）交通护栏、交通标志和照明、排水等设施整洁、有效、完好；
（三）道路上设置的检查井、井盖等设施齐全、正位；
（四）岗亭、站亭等设施整洁、完好。
城市道路及公用设施出现污损、移位、缺失的，养护部门或者管理单位应当设置警示标志和安全防护设施，及时清洗、修复、更换、补齐。
分项义务 · 「城市道路及公用设施应当符合下列规定：」
-/
def check_b6387b71898a_22 := review .obligation 4
theorem rule_b6387b71898a_22 (xs : List Item) :
    check_b6387b71898a_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b6387b71898a_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b6387b71898a_22 (List.replicate 4 .yes) = .clear := by decide
example : check_b6387b71898a_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_b6387b71898a_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第二十五条　任何单位和个人不得有下列行为：
（一）擅自超出门窗、外墙进行店外经营，或者在店外放置、吊挂、晾晒有碍市容的物品；
（二）占用城市道路从事车辆销售、租赁、维修、装饰、清洗作业；
（三）擅自占用城市道路以及桥梁、人行天桥、地下通道、广场、校园周边等公共场所从事其他生产经营活动。
任何单位和个人不得改变规划用途，擅自拆除临街建（构）筑物墙体改建经营场所，擅自将小区的住宅、车位（库）、储藏间改变为经营性用房；不得擅自占用建（构）筑物退让道路红线内的场地。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_b6387b71898a_25 := review .prohibition 3
theorem rule_b6387b71898a_25 (xs : List Item) :
    check_b6387b71898a_25 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_b6387b71898a_25 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_b6387b71898a_25 (List.replicate 3 .no) = .clear := by decide
example : check_b6387b71898a_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_b6387b71898a_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文
第二条　本市行政区域内有关文化旅游发展的规划、促进、保障、监管等活动，适用本条例。
地域和事项 · 「本市行政区域内有关文化旅游发展的规划、促进、保障、监管等活动，适用本条例。」
-/
def domain_046eb2027b2f_2 : Domain := ⟨"福建省", "泉州市", "有关文化旅游发展的规划、促进、保障、监管等活动", false⟩
def check_046eb2027b2f_2 := route domain_046eb2027b2f_2
theorem rule_046eb2027b2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_046eb2027b2f_2 p c fact other = .included ↔ territory domain_046eb2027b2f_2 p c ∧
    fact domain_046eb2027b2f_2.subject = .yes ∧ (domain_046eb2027b2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_046eb2027b2f_2 p c fact other
example : check_046eb2027b2f_2 "福建省" "泉州市" (fun _ => .yes) .no = .included := by decide
example : check_046eb2027b2f_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_046eb2027b2f_2 "福建省" "泉州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第二十五条　经营性停车场应当遵守下列规定：
（一）在显著位置明示停车场名称、开放时间、定价方式、收费单位、收费依据、收费标准、泊位数量、免收停车费情况以及服务和投诉电话；
（二）制定并落实经营服务、车辆停放、安全保障等管理制度和突发事件应急预案；
（三）按照规范设置交通标志、标线，配置监控、照明、消防、排水、通风等必要的设施，并定期维护保养，确保设施正常使用；
（四）按照明示的收费标准收费，并出具合法的收费票据；
（五）不得超出规定区域收取停车费；
（六）不得无正当理由拒绝车辆停放；
（七）法律、法规其他相关规定。
公共、配建、临时经营性停车场应当配建停车诱导、电子收费、号牌识别系统等设施，道路停车泊位根据道路条件最大限度配建相关设施。
分项义务 · 「经营性停车场应当遵守下列规定：」
-/
def check_e27151783690_25 := review .obligation 7
theorem rule_e27151783690_25 (xs : List Item) :
    check_e27151783690_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e27151783690_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e27151783690_25 (List.replicate 7 .yes) = .clear := by decide
example : check_e27151783690_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_e27151783690_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第二十九条　有下列情形之一的，应当免收机动车停车费：
（一）在政府投资建设的公共、临时停车场和道路停车泊位停放时间不超过三十分钟的车辆；
（二）执行公务的军（警）、消防、救护、抢险车辆；
（三）党政机关、群团组织和法律法规授权的具有公共事务管理职能的机构，办公时间对外来办事车辆提供的停车服务；
（四）发生突发性事件时，道路停车泊位经营者应当按照公安机关交通管理部门要求提供的停车服务；
（五）持有残疾证的残疾人驾驶的合法残疾人专用车辆；
（六）夜间免费停车时间段内在道路停车泊位停放的车辆；
（七）法律、法规规定的其他情形。
鼓励对前款规定以外的短时停车实行免费或者低价收费。
列举情形之一 · 「有下列情形之一的，应当免收机动车停车费：」
-/
def check_e27151783690_29 := review .alternative 7
theorem rule_e27151783690_29 (xs : List Item) :
    check_e27151783690_29 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_e27151783690_29 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_e27151783690_29 (List.replicate 7 .no) = .clear := by decide
example : check_e27151783690_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_e27151783690_29 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第三十三条　机动车驾驶人在停车场停放车辆，应当遵守下列规定：
（一）将车辆停放在停车泊位内；
（二）按照标识方向或者道路顺行方向停放；
（三）服从管理人员的指挥；
（四）因交通管制、现场管制、突发事件处置、应急抢险等特殊情况需要即时驶离的，应当立即驶离；
（五）法律、法规关于停车管理的其他规定。
机动车驾驶人应当按照规定缴纳停车费，无正当理由拒不缴纳或者逃避缴纳停车费的，停车场经营者可以依法向其催缴。
装载易燃易爆、有毒有害等危险物品的车辆停放按照有关法律、法规等规定执行。
分项义务 · 「机动车驾驶人在停车场停放车辆，应当遵守下列规定：」
-/
def check_e27151783690_33 := review .obligation 5
theorem rule_e27151783690_33 (xs : List Item) :
    check_e27151783690_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e27151783690_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e27151783690_33 (List.replicate 5 .yes) = .clear := by decide
example : check_e27151783690_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_e27151783690_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文
第二十条　海丝史迹的保护管理责任人应当履行下列责任：
（一）负责海丝史迹的修缮、保养和管理，未经批准不得擅自修缮、迁移、重建、拆除；
（二）负责海丝史迹的安全防范和保卫工作，依法履行文物保护有关用火用电管理规定，落实防盗、防自然损坏、防自然灾害等安全措施；
（三）发现危害海丝史迹安全险情时，立即采取有效救护措施并在二十四小时内向当地县（市、区）文物行政主管部门报告，并按照文物行政主管部门的要求及时排除险情；
（四）法律、法规规定的其他保护管理责任。
分项义务 · 「海丝史迹的保护管理责任人应当履行下列责任：」
-/
def check_65606d3832da_20 := review .obligation 4
theorem rule_65606d3832da_20 (xs : List Item) :
    check_65606d3832da_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_65606d3832da_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_65606d3832da_20 (List.replicate 4 .yes) = .clear := by decide
example : check_65606d3832da_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_65606d3832da_20 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
