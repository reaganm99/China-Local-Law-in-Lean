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

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文
第八条　列入立法规划和年度立法计划的事项，应当符合下列规定：
（一）为执行法律、行政法规和本省地方性法规的规定，需要根据本市实际情况作出具体规定的事项；
（二）属于本市行政区域内地方性事务，需要制定地方性法规的事项；
（三）除应当由法律规定的事项外，国家尚未制定法律或者行政法规，根据本市实际，需要制定地方性法规的事项。
分项义务 · 「列入立法规划和年度立法计划的事项，应当符合下列规定：」
-/
def check_3315e9bdf69c_8 := review .obligation 3
theorem rule_3315e9bdf69c_8 (xs : List Item) :
    check_3315e9bdf69c_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3315e9bdf69c_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3315e9bdf69c_8 (List.replicate 3 .yes) = .clear := by decide
example : check_3315e9bdf69c_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_3315e9bdf69c_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文
第三十三条　地方性法规有下列情形之一的，有关的专门委员会、法制工作委员会和有关机关、组织应当提出修改或者废止的意见和建议：
（一）内容与法律、法规相抵触的；
（二）上位法已经修改、废止的；
（三）已被新的法律、法规代替的；
（四）已不符合经济社会发展需要的；
（五）其他应当修改或者废止的。
修改或者废止地方性法规的意见和建议，由法制工作委员会组织研究论证，确需修改或者废止的，报经主任会议同意，列入年度立法计划。
列举情形之一 · 「地方性法规有下列情形之一的，有关的专门委员会、法制工作委员会和有关机关、组织应当提出修改或者废止的意见和建议：」
-/
def check_3315e9bdf69c_33 := review .alternative 5
theorem rule_3315e9bdf69c_33 (xs : List Item) :
    check_3315e9bdf69c_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_3315e9bdf69c_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_3315e9bdf69c_33 (List.replicate 5 .no) = .clear := by decide
example : check_3315e9bdf69c_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_3315e9bdf69c_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第二十条　养犬人携犬外出的，应当遵守下列规定： 
（一）使用束犬绳（链）牵领； 
（二）禁止进入幼儿园、学校、医院、公园、广场、市场、车站、商场、饭店、公交车以及其他人员密集的公共场所 ；
（三）即时清除犬只粪便；
（四）禁止放任犬只恐吓他人；
（五）禁止驱使犬只伤害他人；
（六）乘坐出租车的，应当征得驾驶人同意；
（七）乘坐电梯的，应当怀抱或者将犬只装入犬袋犬笼；
（八）主动避让老年人、残疾人、孕妇和婴幼儿。
分项义务 · 「养犬人携犬外出的，应当遵守下列规定：」
-/
def check_039b165116c3_20 := review .obligation 8
theorem rule_039b165116c3_20 (xs : List Item) :
    check_039b165116c3_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_039b165116c3_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_039b165116c3_20 (List.replicate 8 .yes) = .clear := by decide
example : check_039b165116c3_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_039b165116c3_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文
第四条　农田水网修建应当遵守下列规定：
（一）市、县（市）区及乡（镇）人民政府、街道办事处应当依法、有序组织修建辖区内被占用、损毁的农田水网；
（二）乡（镇）人民政府应当将农田水网修建纳入村庄规划；
（三）村民委员会应当组织和动员村民修建农田水网；
（四）占用耕地的，应当依法遵守耕地保护的有关规定；
（五）发生重大洪涝灾害时，县（市）区人民政府、乡（镇）人民政府、街道办事处及村民委员会可以组织人员采取挖掘沟渠等应急措施。
分项义务 · 「农田水网修建应当遵守下列规定：」
-/
def check_ce6e5b1b7f3e_4 := review .obligation 5
theorem rule_ce6e5b1b7f3e_4 (xs : List Item) :
    check_ce6e5b1b7f3e_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ce6e5b1b7f3e_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ce6e5b1b7f3e_4 (List.replicate 5 .yes) = .clear := by decide
example : check_ce6e5b1b7f3e_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_ce6e5b1b7f3e_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文
第六条　修建农田水网占用集体农用地的，应当遵守下列规定：
（一）占用家庭承包土地和其他方式承包的荒山、荒沟、荒丘、荒滩的，应当增补土地或者依法给予补偿；
（二）占用集体预留但已经发包的土地，发包方应当依法给予适当补偿；
（三）占用擅自开垦的土地，不予补偿。
占用集体土地修建农田水网涉及农用地转为建设用地的，依据《中华人民共和国土地管理法》的有关规定办理。
分项义务 · 「修建农田水网占用集体农用地的，应当遵守下列规定：」
-/
def check_ce6e5b1b7f3e_6 := review .obligation 3
theorem rule_ce6e5b1b7f3e_6 (xs : List Item) :
    check_ce6e5b1b7f3e_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ce6e5b1b7f3e_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ce6e5b1b7f3e_6 (List.replicate 3 .yes) = .clear := by decide
example : check_ce6e5b1b7f3e_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_ce6e5b1b7f3e_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文
第七条　农田水网管护应当遵守下列规定：
（一）有关建设单位修建的，除依法由其自行管护外，应当按照有关规定及时移交给乡（镇）人民政府、街道办事处；
（二）乡（镇）人民政府、街道办事处应当建立健全管护制度、规范和标准，监督、指导村民委员会等进行管护；
（三）村民委员会组织修建或者有关建设单位移交的，由村民委员会登记造册，建立台账，按照权属纳入本村集体资产管理，组织和动员村民进行管护。
分项义务 · 「农田水网管护应当遵守下列规定：」
-/
def check_ce6e5b1b7f3e_7 := review .obligation 3
theorem rule_ce6e5b1b7f3e_7 (xs : List Item) :
    check_ce6e5b1b7f3e_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ce6e5b1b7f3e_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ce6e5b1b7f3e_7 (List.replicate 3 .yes) = .clear := by decide
example : check_ce6e5b1b7f3e_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_ce6e5b1b7f3e_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文
第六条　市自然资源部门是城乡规划监察的主管部门，履行下列工作职责：
（一）对公民、法人和其他组织遵守城乡规划情况进行监督检查；
（二）受理并组织核查、处理违反城乡规划的举报或者控告；
（三）向有关单位或者个人了解城乡规划的遵守情况，查阅、复制与规划监察事项有关的文件、资料；
（四）依法对违法建设和违法建筑实施行政处罚；
（五）依法应当履行的其他职责。
分项义务 · 「市自然资源部门是城乡规划监察的主管部门，履行下列工作职责：」
-/
def check_238cbec332b4_6 := review .obligation 5
theorem rule_238cbec332b4_6 (xs : List Item) :
    check_238cbec332b4_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_238cbec332b4_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_238cbec332b4_6 (List.replicate 5 .yes) = .clear := by decide
example : check_238cbec332b4_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_238cbec332b4_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文
第十一条　从事城市道路挖掘施工的，应当遵守下列规定：
（一）设置公示板，公示《城市道路挖掘许可证》、施工方、监理方、现场责任人及监督举报电话等；
（二）按照许可的范围和期限设置施工封闭围挡；
（三）设置安全警示标志和安全防护措施，需要车辆绕行的，应当在拟封闭道路的前一路口设置明显的绕行标志；
（四）清理施工现场；
（五）其他法律法规的规定。
在居民住宅小区业主共有的和公园、广场、步行街等公共场所的道路、场地上进行挖掘施工的，参照前款规定执行。
分项义务 · 「从事城市道路挖掘施工的，应当遵守下列规定：」
-/
def check_8fee130c769f_11 := review .obligation 5
theorem rule_8fee130c769f_11 (xs : List Item) :
    check_8fee130c769f_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8fee130c769f_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8fee130c769f_11 (List.replicate 5 .yes) = .clear := by decide
example : check_8fee130c769f_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_8fee130c769f_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第八条　准保护区内应当遵守下列规定：
（一）禁止新建、扩建严重污染水体的建设项目；
（二）禁止改建增加排污量的建设项目。
分项义务 · 「准保护区内应当遵守下列规定：」
-/
def check_5058bfab234b_8 := review .obligation 2
theorem rule_5058bfab234b_8 (xs : List Item) :
    check_5058bfab234b_8 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_5058bfab234b_8 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_5058bfab234b_8 (List.replicate 2 .yes) = .clear := by decide
example : check_5058bfab234b_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_5058bfab234b_8 (List.replicate 1 .no) = .wrongCount := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第十二条　市人民政府应当履行下列职责：
（一）建立联席会议制度，综合协调跨区域水源地保护工作，研究解决水源地保护工作的重大问题；
（二）领导、组织、督促所属有关部门和下级人民政府履行水源地保护职责；
（三）组织实施水源地环境保护规划和安全保障规划；
（四）组织实施水源地污染防治；
（五）其他应当履行的法定职责。
分项义务 · 「市人民政府应当履行下列职责：」
-/
def check_5058bfab234b_12 := review .obligation 5
theorem rule_5058bfab234b_12 (xs : List Item) :
    check_5058bfab234b_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5058bfab234b_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5058bfab234b_12 (List.replicate 5 .yes) = .clear := by decide
example : check_5058bfab234b_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_5058bfab234b_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第十三条　铁东区人民政府和伊通满族自治县人民政府应当履行下列职责：
（一）建立联席会议制度，协调辖区内水源地保护工作，研究解决水源地保护工作的重大问题；
（二）领导、组织、督促所属有关部门和下级人民政府履行水源地保护职责；
（三）制定水源地保护方案，统筹建设水源地保护设施，组织实施水源地污染防治；
（四）建立水源地保护监管制度，定期组织开展监督检查活动；
（五）其他应当履行的法定职责。
分项义务 · 「铁东区人民政府和伊通满族自治县人民政府应当履行下列职责：」
-/
def check_5058bfab234b_13 := review .obligation 5
theorem rule_5058bfab234b_13 (xs : List Item) :
    check_5058bfab234b_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5058bfab234b_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5058bfab234b_13 (List.replicate 5 .yes) = .clear := by decide
example : check_5058bfab234b_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_5058bfab234b_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第十四条　水源地涉及的乡（镇）人民政府应当履行下列职责：
（一）督促、指导辖区内相关单位落实水源地保护措施；
（二）组织开展农业面源污染防治、垃圾分类处置及生活污水集中处理；
（三）配置水源地保护监管人员，落实监管责任，定期开展巡查，发现违反本条例规定的行为应当向上级人民政府或者有关部门报告；
（四）配合上级人民政府和有关部门开展水源地保护工作；
（五）其他应当履行的法定职责。
分项义务 · 「水源地涉及的乡（镇）人民政府应当履行下列职责：」
-/
def check_5058bfab234b_14 := review .obligation 5
theorem rule_5058bfab234b_14 (xs : List Item) :
    check_5058bfab234b_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5058bfab234b_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5058bfab234b_14 (List.replicate 5 .yes) = .clear := by decide
example : check_5058bfab234b_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_5058bfab234b_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第十六条　市人民政府和铁东区人民政府的有关部门应当履行下列职责：
（一）市生态环境主管部门负责水源地保护的统一监督管理工作，编制水源地环境保护规划和水污染防治方案，监测水质状况、公布水质监测信息，依法监督水源地内的建设项目，定期开展巡查，调查处理水污染纠纷和事故，依据本条例查处相关违法行为；
（二）市水行政主管部门负责编制水源地安全保障规划，指导监督水利工程建设，管理维护水利设施，监测水库水位水量，定期开展巡查，依据本条例查处相关违法行为；区水行政主管部门负责监督管理水源地内水产养殖、水利工程建设、水土保持、河道管理；
（三）市农业农村主管部门负责水源地内农药和化肥减量化使用、畜禽粪污等农业废弃物资源化利用和无害化处理工作的指导与服务，推广先进农业生产技术，配合有关部门调查和处理农业生态环境污染事件；区农业农村主管部门负责推进和落实农业生态环境保护技术措施，指导农民科学使用农药、化肥、农膜等生产资料，提高畜禽粪污等农业废弃物资源化利用和无害化处理水平，提升水源地内农业生态环境质量；
（四）市林业主管部门负责水源地内国有林地的清收、造林和封山育林，林业生态保护修复，依据本条例查处相关违法行为；区林业主管部门负责水源地内集体林地的清收、造林和封山育林，以及林业生态保护修复，依据本条例查处相关违法行为；
（五）市自然资源主管部门负责将水源地保护区及保护设施用地纳入国土空间规划和矿产资源规划，监督管理土地和矿产资源；
（六）市住房城乡建设主管部门负责指导水源地内农村生活垃圾收运处理设施建设，建立健全生活垃圾收运处置体系；区住房城乡建设主管部门负责建设、维护、管理相关处理设施；
（七）市、区监察机关依职权监察有关部门履行水源地保护职责；
（八）其他有关部门按照职责分工做好水源地保护工作。
伊通满族自治县人民政府的有关部门应当履行前款规定的市人民政府有关部门职责，但依法只能由市人民政府有关部门履行的除外。
分项义务 · 「市人民政府和铁东区人民政府的有关部门应当履行下列职责：」
-/
def check_5058bfab234b_16 := review .obligation 8
theorem rule_5058bfab234b_16 (xs : List Item) :
    check_5058bfab234b_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5058bfab234b_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5058bfab234b_16 (List.replicate 8 .yes) = .clear := by decide
example : check_5058bfab234b_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_5058bfab234b_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第十七条　水源管理机构应当履行下列职责：
（一）管理和维护水库供水工程设施、水源地隔离防护设施；
（二）开展日常巡查，发现违法行为应当进行劝阻并报告有关部门；
（三）开发利用水源地土地退赔线以下的土地和水域；
（四）配合有关部门开展水源地保护工作；
（五）其他应当履行的法定职责。
分项义务 · 「水源管理机构应当履行下列职责：」
-/
def check_5058bfab234b_17 := review .obligation 5
theorem rule_5058bfab234b_17 (xs : List Item) :
    check_5058bfab234b_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5058bfab234b_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5058bfab234b_17 (List.replicate 5 .yes) = .clear := by decide
example : check_5058bfab234b_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_5058bfab234b_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文
第二条　本条例适用于本市行政区域内文明行为促进工作。
本条例所称文明行为，是指体现社会主义核心价值观，符合社会主义道德规范要求，维护公序良俗，尊重他人合法权利和自由，推动新时代社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作。」
-/
def domain_46b432d5a4a8_2 : Domain := ⟨"吉林省", "四平市", "文明行为促进工作", false⟩
def check_46b432d5a4a8_2 := route domain_46b432d5a4a8_2
theorem rule_46b432d5a4a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_46b432d5a4a8_2 p c fact other = .included ↔ territory domain_46b432d5a4a8_2 p c ∧
    fact domain_46b432d5a4a8_2.subject = .yes ∧ (domain_46b432d5a4a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_46b432d5a4a8_2 p c fact other
example : check_46b432d5a4a8_2 "吉林省" "四平市" (fun _ => .yes) .no = .included := by decide
example : check_46b432d5a4a8_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_46b432d5a4a8_2 "吉林省" "四平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文
第九条　公安机关交通管理部门施划城市道路停车泊位应当遵守下列规定：
（一）设置交通标志、标线，明示停车类型、停车时段、标示方向，并合理规划缘石坡道；
（二）禁止在城市道路绿化带和公共广场内施划；
（三）禁止在医院、学校、幼儿园、托儿所出入口两侧机动车道各三十米内施划；
（四）禁止在住宅小区、过街天桥出入口两侧十米内施划；
（五）禁止在公交车、校车、应急保障车、救护车、警用车专用场（站）内施划；
（六）禁止在市政设施、消防设施、燃气设施、消防车通道、无障碍设施通道、医疗救护通道、公交专用通道上施划；
（七）禁止在双向通行宽度不足十二米或者单向通行宽度不足八米的城市主干道上施划；
（八）禁止在城市快速路、市区主干路以及其他交通流量大的城市道路上施划。
公安机关交通管理部门可以在特定地点施划公交车、出租车、校车、通勤、邮政、快递、银行运钞等机动车的专用停车泊位。
分项义务 · 「公安机关交通管理部门施划城市道路停车泊位应当遵守下列规定：」
-/
def check_c5f4d9d4e108_9 := review .obligation 8
theorem rule_c5f4d9d4e108_9 (xs : List Item) :
    check_c5f4d9d4e108_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c5f4d9d4e108_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c5f4d9d4e108_9 (List.replicate 8 .yes) = .clear := by decide
example : check_c5f4d9d4e108_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_c5f4d9d4e108_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文
第二条　本市行政区域内河道的监督、保护、开发、利用及其有关管理活动，适用本条例。
本条例所称河道，包括湖泊、人工水道、行洪区、蓄洪区、滞洪区。
地域和事项 · 「本市行政区域内河道的监督、保护、开发、利用及其有关管理活动，适用本条例。」
-/
def domain_88d1553d1381_2 : Domain := ⟨"吉林省", "四平市", "河道的监督、保护、开发、利用及其有关管理活动", false⟩
def check_88d1553d1381_2 := route domain_88d1553d1381_2
theorem rule_88d1553d1381_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88d1553d1381_2 p c fact other = .included ↔ territory domain_88d1553d1381_2 p c ∧
    fact domain_88d1553d1381_2.subject = .yes ∧ (domain_88d1553d1381_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_88d1553d1381_2 p c fact other
example : check_88d1553d1381_2 "吉林省" "四平市" (fun _ => .yes) .no = .included := by decide
example : check_88d1553d1381_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88d1553d1381_2 "吉林省" "四平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文
第十一条　设计、施工、监理、建设等单位应当遵守下列规定：
（一）海绵城市设施应当与建设工程项目主体工程同步设计、同步施工、同步交付使用；
（二）设计单位在项目方案设计、初步设计和施工图设计中应当设置海绵城市建设专篇；
（三）施工单位应当对海绵城市建设使用的原材料、半成品、构配件和设备进行检验；隐蔽工程在隐蔽前应当通知建设单位和建设工程质量监督机构进行检查；
（四）监理单位应当依照法律、法规以及设计文件、建设工程承包合同，对施工质量实施监理；
（五）建设单位应当在项目建议书、可行性研究报告和设计招标文件中明确海绵城市建设相关要求，并将海绵城市建设纳入工程竣工验收，验收合格后，方可交付使用。
分项义务 · 「设计、施工、监理、建设等单位应当遵守下列规定：」
-/
def check_15444477d86f_11 := review .obligation 5
theorem rule_15444477d86f_11 (xs : List Item) :
    check_15444477d86f_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_15444477d86f_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_15444477d86f_11 (List.replicate 5 .yes) = .clear := by decide
example : check_15444477d86f_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_15444477d86f_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文
第十九条　城镇环境卫生应当符合下列规定：
（一）道路路面平坦、完好；
（二）公共场所无卫生死角，无乱扔、乱吐、乱倒、乱设摊点等现象；
（三）垃圾转运站、再生资源回收站、公共厕所等公共设施布局合理，垃圾收集容器配置齐全，垃圾收集设施设备实现全面密闭化，生活垃圾运输体系完善，做到日常管理规范、清扫保洁到位、垃圾及时清运、定期组织消毒；
（四）公共绿地定时养护，整洁美观，无垃圾杂物；
（五）河道、湖泊、湿地等水面清洁，岸坡整洁，无垃圾杂物；
（六）集贸市场经营区域相对独立，环卫设施齐全，卫生管理规范；活禽交易应当独立设置区域，实行隔离宰杀，并逐步取消集贸市场活禽交易；
（七）居民区干净整洁，无乱堆乱放；
（八）饲养犬只、发布小广告应当分别遵守《四平市养犬管理条例》《四平市小广告发布管理规定》的规定。
分项义务 · 「城镇环境卫生应当符合下列规定：」
-/
def check_c2289e226f3f_19 := review .obligation 8
theorem rule_c2289e226f3f_19 (xs : List Item) :
    check_c2289e226f3f_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c2289e226f3f_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c2289e226f3f_19 (List.replicate 8 .yes) = .clear := by decide
example : check_c2289e226f3f_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_c2289e226f3f_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文
第二十条　农村环境卫生应当符合下列规定：
（一）路旁、河旁、桥旁等无暴露的生活垃圾和建筑垃圾；
（二）河道、水塘、水沟等水域无漂浮垃圾；
（三）墙壁、电线杆、门面、树木等无乱贴乱画；
（四）家畜家禽实行圈养，饮用水水源保护区无规模饲养家畜家禽；
（五）主要道路两侧和农户门前屋后无乱搭建、乱堆放，建筑材料、秸秆堆放整齐；
（六）道路硬面化，路两侧无土堆、粪堆及污水坑等；
（七）禁止违反有关规定露天焚烧秸秆、落叶等产生烟尘污染的物质。
分项义务 · 「农村环境卫生应当符合下列规定：」
-/
def check_c2289e226f3f_20 := review .obligation 7
theorem rule_c2289e226f3f_20 (xs : List Item) :
    check_c2289e226f3f_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c2289e226f3f_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c2289e226f3f_20 (List.replicate 7 .yes) = .clear := by decide
example : check_c2289e226f3f_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_c2289e226f3f_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文
第二条　本条例适用于本市行政区域内物质文化遗产的保护、管理、利用及其相关活动。
本条例所称物质文化遗产，是指具有历史、艺术、科学价值的文物，主要包括古遗址、古墓葬、古建筑、石窟寺、石刻、壁画、近代现代重要史迹及代表性建筑等不可移动文物和历史上各时代的重要实物、艺术品、文献、手稿、图书资料等可移动文物以及在建筑式样、分布均匀或与环境景色结合方面具有突出普遍价值的历史文化名城(街区、村镇)。
地域和事项 · 「本条例适用于本市行政区域内物质文化遗产的保护、管理、利用及其相关活动。」
-/
def domain_acbcc32b65b7_2 : Domain := ⟨"吉林省", "四平市", "物质文化遗产的保护、管理、利用及其相关活动", false⟩
def check_acbcc32b65b7_2 := route domain_acbcc32b65b7_2
theorem rule_acbcc32b65b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_acbcc32b65b7_2 p c fact other = .included ↔ territory domain_acbcc32b65b7_2 p c ∧
    fact domain_acbcc32b65b7_2.subject = .yes ∧ (domain_acbcc32b65b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_acbcc32b65b7_2 p c fact other
example : check_acbcc32b65b7_2 "吉林省" "四平市" (fun _ => .yes) .no = .included := by decide
example : check_acbcc32b65b7_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_acbcc32b65b7_2 "吉林省" "四平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文
第十条　市、县（市）区人民政府文物主管部门是物质文化遗产保护的主管部门，负责本条例的组织实施，应当履行下列职责：
（一）编制物质文化遗产保护名录，并根据需要适时进行调整；
（二）依法划定物质文化遗产保护范围和建设控制地带，设置保护标志及保护界桩；
（三）制定物质文化遗产具体保护措施，并公布执行；
（四）依法实施与物质文化遗产保护相关的行政许可和事后监管；
（五）与物质文化遗产保护责任人签订保护协议，落实保护责任；
（六）建立巡查制度，对物质文化遗产保护单位开展监督检查；
（七）其他应当履行的法定职责。
分项义务 · 「市、县（市）区人民政府文物主管部门是物质文化遗产保护的主管部门，负责本条例的组织实施，应当履行下列职责：」
-/
def check_acbcc32b65b7_10 := review .obligation 7
theorem rule_acbcc32b65b7_10 (xs : List Item) :
    check_acbcc32b65b7_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_acbcc32b65b7_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_acbcc32b65b7_10 (List.replicate 7 .yes) = .clear := by decide
example : check_acbcc32b65b7_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_acbcc32b65b7_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文
第二条　本规定适用于本市行政区域内网络信息发布及其监督管理。
本规定所称网络信息发布，是指公民、法人和其他组织通过网站、应用程序、社交软件等网络信息发布平台以发帖、回复、留言、弹幕、短视频、直播、评论等线上交流方式，公开发送文字、符号、表情、图片、音视频等信息的行为。
地域和事项 · 「本规定适用于本市行政区域内网络信息发布及其监督管理。」
-/
def domain_2241d44201ff_2 : Domain := ⟨"吉林省", "四平市", "网络信息发布及其监督管理", false⟩
def check_2241d44201ff_2 := route domain_2241d44201ff_2
theorem rule_2241d44201ff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2241d44201ff_2 p c fact other = .included ↔ territory domain_2241d44201ff_2 p c ∧
    fact domain_2241d44201ff_2.subject = .yes ∧ (domain_2241d44201ff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2241d44201ff_2 p c fact other
example : check_2241d44201ff_2 "吉林省" "四平市" (fun _ => .yes) .no = .included := by decide
example : check_2241d44201ff_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2241d44201ff_2 "吉林省" "四平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文
第二条　本条例适用于本市行政区域内的黑土地保护。
本条例所称黑土地，是指具有黑色或者暗黑色腐殖质表土层，性状好、肥力高的耕地。
地域和事项 · 「本条例适用于本市行政区域内的黑土地保护。」
-/
def domain_fb7463be5e37_2 : Domain := ⟨"吉林省", "四平市", "的黑土地保护", false⟩
def check_fb7463be5e37_2 := route domain_fb7463be5e37_2
theorem rule_fb7463be5e37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fb7463be5e37_2 p c fact other = .included ↔ territory domain_fb7463be5e37_2 p c ∧
    fact domain_fb7463be5e37_2.subject = .yes ∧ (domain_fb7463be5e37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fb7463be5e37_2 p c fact other
example : check_fb7463be5e37_2 "吉林省" "四平市" (fun _ => .yes) .no = .included := by decide
example : check_fb7463be5e37_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fb7463be5e37_2 "吉林省" "四平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文
第二条　本条例适用于本市行政区域内四平玉米主食化产业促进的相关活动。
本条例所称四平玉米，是指国家四平玉米地理标志证明商标核准区域内种植且质量符合国家和地方相关标准的玉米。
本条例所称四平玉米主食化产业，包括从四平玉米繁育、种植到以四平玉米及其制品为原料的食品研发、加工、仓储、运输、销售全链条生产经营活动。
地域和事项 · 「本条例适用于本市行政区域内四平玉米主食化产业促进的相关活动。」
-/
def domain_6c291a16b780_2 : Domain := ⟨"吉林省", "四平市", "四平玉米主食化产业促进的相关活动", false⟩
def check_6c291a16b780_2 := route domain_6c291a16b780_2
theorem rule_6c291a16b780_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c291a16b780_2 p c fact other = .included ↔ territory domain_6c291a16b780_2 p c ∧
    fact domain_6c291a16b780_2.subject = .yes ∧ (domain_6c291a16b780_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c291a16b780_2 p c fact other
example : check_6c291a16b780_2 "吉林省" "四平市" (fun _ => .yes) .no = .included := by decide
example : check_6c291a16b780_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c291a16b780_2 "吉林省" "四平市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
