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

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文
第五十条　常务委员会法制工作机构在常务委员会会议审议地方性法规案过程中，应当履行下列职责：
（一）汇总、整理常务委员会组成人员和有关专门委员会的审议意见；
（二）收集、整理社会各方面对地方性法规草案的意见；
（三）向有关专门委员会、常务委员会组成人员反馈意见、建议的采纳情况；
（四）起草法制委员会审议结果的报告和修改情况的汇报等材料草稿；
（五）向省人民代表大会常务委员会法制工作机构通报地方性法规案审议情况；
（六）其他审议服务工作。
分项义务 · 「常务委员会法制工作机构在常务委员会会议审议地方性法规案过程中，应当履行下列职责：」
-/
def check_e95efa563557_50 := review .obligation 6
theorem rule_e95efa563557_50 (xs : List Item) :
    check_e95efa563557_50 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e95efa563557_50 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e95efa563557_50 (List.replicate 6 .yes) = .clear := by decide
example : check_e95efa563557_50 (List.replicate 6 .unknown) = .pending := by decide
example : check_e95efa563557_50 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第二十条　养犬人应当遵守下列规定：
（一）不得占用楼顶、楼道、架空层、绿地等公共区域饲养犬只；
（二）不得干扰他人正常生活，犬吠影响他人时，应当采取有效措施即时制止；
（三）不得遗弃、虐待犬只；
（四）不得放任或者驱使犬只恐吓、伤害他人；
（五）犬只死亡后，将犬尸送至农业农村部门公布的无害化处理场所，不得随意掩埋或者丢弃；
（六）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_703164445cdc_20 := review .obligation 6
theorem rule_703164445cdc_20 (xs : List Item) :
    check_703164445cdc_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_703164445cdc_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_703164445cdc_20 (List.replicate 6 .yes) = .clear := by decide
example : check_703164445cdc_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_703164445cdc_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第二十一条　携带犬只出户，应当遵守下列规定：
（一）由具有完全民事行为能力的人携带；
（二）为犬只挂犬牌，用一点五米以内犬链（绳）牵领或装入犬袋犬笼；
（三）在公共楼道、电梯及其他人员密集场所，为犬只佩戴嘴套、收紧犬链（绳）或者怀抱犬只；
（四）不得与他人争道抢行，主动避让老年人、残疾人、孕妇和未成年人；
（五）避开市民出行高峰时段；
（六）犬只便溺即时清除；
（七）不得携带烈性犬只、禁养的大型犬只进入重点管理区遛犬；
（八）法律、法规的其他规定。
分项义务 · 「携带犬只出户，应当遵守下列规定：」
-/
def check_703164445cdc_21 := review .obligation 8
theorem rule_703164445cdc_21 (xs : List Item) :
    check_703164445cdc_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_703164445cdc_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_703164445cdc_21 (List.replicate 8 .yes) = .clear := by decide
example : check_703164445cdc_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_703164445cdc_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第二十三条　从事犬只销售、诊疗、展览、美容、训练、看护等经营服务活动的，应当遵守下列规定：
（一）依法办理市场主体登记、诊疗许可等有关手续；
（二）按照相关法律法规和农业农村部门规定做好防疫工作；
（三）不得占用道路、桥梁、人行天桥、地下通道等户外公共空间；
（四）不得在重点管理区内向个人销售烈性犬只、禁养的大型犬只；
（五）不得在住宅楼、办公楼内从事犬只经营活动；
（六）不得干扰他人正常生活；
（七）不得影响环境卫生；
（八）法律、法规的其他规定。
分项义务 · 「从事犬只销售、诊疗、展览、美容、训练、看护等经营服务活动的，应当遵守下列规定：」
-/
def check_703164445cdc_23 := review .obligation 8
theorem rule_703164445cdc_23 (xs : List Item) :
    check_703164445cdc_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_703164445cdc_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_703164445cdc_23 (List.replicate 8 .yes) = .clear := by decide
example : check_703164445cdc_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_703164445cdc_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文
第十二条　公园管理单位应当履行下列职责：
（一）建立健全公园管理制度；
（二）制定公园突发事件应急预案和防灾避难预案；
（三）维护和管理公园设备设施和绿化景观，制止破坏公园设备设施、景观等行为；
（四）做好安全管理、卫生保洁，维护公园的游览秩序；
（五）管理和规范公园游憩健身、文化娱乐及商业配套服务等活动；
（六）其他应当履行的职责。
分项义务 · 「公园管理单位应当履行下列职责：」
-/
def check_88088082a1b0_12 := review .obligation 6
theorem rule_88088082a1b0_12 (xs : List Item) :
    check_88088082a1b0_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_88088082a1b0_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_88088082a1b0_12 (List.replicate 6 .yes) = .clear := by decide
example : check_88088082a1b0_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_88088082a1b0_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文
第二十五条　游人应当文明游园，爱护公园绿化和设备设施，禁止下列行为：
（一）携带管制刀具、易燃易爆和危险品入园；
（二）损坏园内各类设备设施；
（三）寻衅滋事；
（四）携带具有攻击性的宠物以及可能对游人造成惊吓、伤害的动物入园；
（五）携带犬类（盲人携带的导盲犬除外）入园；
（六）攀折树木，攀爬景石、雕塑等构筑物，翻越栏杆（围墙）、绿篱，践踏草地，随地吐痰、便溺，乱扔餐盒、食品袋、果皮、纸屑、口香糖等垃圾；
（七）在公园禁烟区内吸烟、使用明火；
（八）在非指定区域轮滑、打陀螺、甩鞭子、放风筝、游泳、滑冰（雪）、垂钓、烧烤、露营；
（九）乱涂写、乱刻画、乱喷涂，随意悬挂、张贴、散发广告品等；
（十）燃放烟花爆竹、孔明灯、热气球，玩弹射玩具等；
（十一）采石取土，开垦耕种，损毁花草树木；
（十二）放牧畜禽，捕捉伤害动物或者在非投喂区投喂动物等；
（十三）焚烧枝叶、垃圾和其他废弃物；
（十四）在公园内放生；
（十五）行乞算命；
（十六）其他违反法律、法规的规定和公序良俗的行为。
分项禁止 · 「游人应当文明游园，爱护公园绿化和设备设施，禁止下列行为：」
-/
def check_88088082a1b0_25 := review .prohibition 16
theorem rule_88088082a1b0_25 (xs : List Item) :
    check_88088082a1b0_25 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_88088082a1b0_25 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_88088082a1b0_25 (List.replicate 16 .no) = .clear := by decide
example : check_88088082a1b0_25 (List.replicate 16 .unknown) = .pending := by decide
example : check_88088082a1b0_25 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文
第十四条　建（构）筑物的容貌应当符合下列规定：
（一）新建、扩建、改建的建（构）筑物符合规划设计要求，造型、装饰等与周围环境相协调；
（二）主要街道和重点区域临街建筑物的阳台外、窗外、屋顶、平台、外走廊、公共楼道，不得堆放、吊挂有碍市容观瞻或者危及安全的物品；
（三）主要街道两侧和重点区域建筑物的外立面安装的窗栏、防护网、遮阳（雨）篷等设施符合城市容貌标准，并保持安全、整洁、完好。
市容环境卫生责任人应当对建（构）筑物的外立面进行日常维护和安全检查，对破损、污损的，及时修复、清洗、粉刷。
主要街道和重点区域的范围，由市、县（市）规划行政主管部门会同城乡建设、城市管理等部门划定，经本级人民政府批准后公布实施。
分项义务 · 「建（构）筑物的容貌应当符合下列规定：」
-/
def check_d944cdefc289_14 := review .obligation 3
theorem rule_d944cdefc289_14 (xs : List Item) :
    check_d944cdefc289_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d944cdefc289_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d944cdefc289_14 (List.replicate 3 .yes) = .clear := by decide
example : check_d944cdefc289_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_d944cdefc289_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文
第十七条　城市道路及其附属设施的容貌应当符合下列规定：
（一）道路路面平坦、完好，路缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离墩、交通指示牌、防护墙、声屏障和照明、排水等设施保持安全、整洁、完好、有效；
（三）道路上设置的检查井（箱）盖、雨箅等保持安全、齐全、完好、正位；
（四）便民服务亭、候车亭、岗亭、邮政信箱、箱式变电间等公用设施保持安全、整洁、完好。
城市道路附属设施污损的，应当及时清洗或者油饰，移位、缺失的，应当及时修复、更换。
分项义务 · 「城市道路及其附属设施的容貌应当符合下列规定：」
-/
def check_d944cdefc289_17 := review .obligation 4
theorem rule_d944cdefc289_17 (xs : List Item) :
    check_d944cdefc289_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d944cdefc289_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d944cdefc289_17 (List.replicate 4 .yes) = .clear := by decide
example : check_d944cdefc289_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_d944cdefc289_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文
第二十五条　任何单位和个人应当爱护环境卫生设施，不得有下列行为：
（一）擅自改变环境卫生设施规划用地性质、占用环境卫生设施用地；
（二）擅自拆除、封闭、迁移环境卫生设施；
（三）侵占、损毁环境卫生设施；
（四）改变环境卫生设施的使用性质。
举办文化宣传、公益及商业等户外活动的，应当设置环境卫生设施，及时清除垃圾及其他废弃物。
迁移环境卫生设施的，应当先建后拆。
分项禁止 · 「任何单位和个人应当爱护环境卫生设施，不得有下列行为：」
-/
def check_d944cdefc289_25 := review .prohibition 4
theorem rule_d944cdefc289_25 (xs : List Item) :
    check_d944cdefc289_25 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_d944cdefc289_25 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_d944cdefc289_25 (List.replicate 4 .no) = .clear := by decide
example : check_d944cdefc289_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_d944cdefc289_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文
第三十九条　运输建筑垃圾应当遵守下列规定：
（一）随车携带城市建筑垃圾处置核准证件，规范使用行驶记录仪、装卸记录仪；
（二）按照指定的地点装载和消纳；
（三）按照规定的时间、路线行驶；
（四）装载适量，覆盖严密，不得沿途丢弃、遗撒、倾倒。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_d944cdefc289_39 := review .obligation 4
theorem rule_d944cdefc289_39 (xs : List Item) :
    check_d944cdefc289_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d944cdefc289_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d944cdefc289_39 (List.replicate 4 .yes) = .clear := by decide
example : check_d944cdefc289_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_d944cdefc289_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文
第二条　本市行政区域内文明行为促进工作及其相关活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律法规，坚持社会主义核心价值体系，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作及其相关活动，适用本条例。」
-/
def domain_f006f1565eb7_2 : Domain := ⟨"黑龙江省", "鸡西市", "文明行为促进工作及其相关活动", false⟩
def check_f006f1565eb7_2 := route domain_f006f1565eb7_2
theorem rule_f006f1565eb7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f006f1565eb7_2 p c fact other = .included ↔ territory domain_f006f1565eb7_2 p c ∧
    fact domain_f006f1565eb7_2.subject = .yes ∧ (domain_f006f1565eb7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f006f1565eb7_2 p c fact other
example : check_f006f1565eb7_2 "黑龙江省" "鸡西市" (fun _ => .yes) .no = .included := by decide
example : check_f006f1565eb7_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f006f1565eb7_2 "黑龙江省" "鸡西市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文
第六条　市、县（市、区）人民政府有关部门应当履行下列职责：
（一）生态环境部门负责对本行政区域内煤矸石污染环境防治工作实施统一监督管理；
（二）发展和改革、工业和信息化、市场监管等部门，在各自职责范围内负责本行政区域内煤矸石综合利用活动的监督、管理、协调和促进工作；
（三）自然资源和规划、林业和草原、城市管理、煤炭管理等部门，在各自职责范围内负责煤矸石污染环境防治的监督管理和促进综合利用工作。
分项义务 · 「市、县（市、区）人民政府有关部门应当履行下列职责：」
-/
def check_4ebd1e790f6a_6 := review .obligation 3
theorem rule_4ebd1e790f6a_6 (xs : List Item) :
    check_4ebd1e790f6a_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4ebd1e790f6a_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4ebd1e790f6a_6 (List.replicate 3 .yes) = .clear := by decide
example : check_4ebd1e790f6a_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_4ebd1e790f6a_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文
第二条　在本市行政区域内从事防御雷电灾害以及相关行政管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事防御雷电灾害以及相关行政管理活动，适用本条例。」
-/
def domain_b8e60fc5a8aa_2 : Domain := ⟨"黑龙江省", "鸡西市", "从事防御雷电灾害以及相关行政管理活动", false⟩
def check_b8e60fc5a8aa_2 := route domain_b8e60fc5a8aa_2
theorem rule_b8e60fc5a8aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8e60fc5a8aa_2 p c fact other = .included ↔ territory domain_b8e60fc5a8aa_2 p c ∧
    fact domain_b8e60fc5a8aa_2.subject = .yes ∧ (domain_b8e60fc5a8aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8e60fc5a8aa_2 p c fact other
example : check_b8e60fc5a8aa_2 "黑龙江省" "鸡西市" (fun _ => .yes) .no = .included := by decide
example : check_b8e60fc5a8aa_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8e60fc5a8aa_2 "黑龙江省" "鸡西市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
