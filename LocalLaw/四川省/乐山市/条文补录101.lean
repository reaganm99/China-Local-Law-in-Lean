import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文
第二十三条　乐山大佛保护范围内的各项建设活动应当符合规划要求，经乐山大佛保护管理机构审核同意，依法办理相关审批手续。
修建公路、索道、缆车、大型文化设施、体育设施与游乐设施、宾馆酒店等重大建设项目，应当编制对世界遗产的影响评估专题报告；重大建设项目的选址和建设方案，应当提交市规划委员会审议。有关部门在审核同意前应当依法公告，并采取论证会、听证会或者其他方式征求专家和公众的意见，公告时间不得少于三十日。
进行建设活动的建设单位、施工单位应当接受乐山大佛保护管理机构及有关部门的监督管理，依法进行建设项目环境影响评价，制定污染防治和水土保持方案，严格按照批准的规划和建设方案进行建设，减少对生态环境的影响，有效保护人文、自然景观以及周围的植被、水体、地貌；施工结束后应当及时清理场地，修复生态环境。
数量下限 · 「不得少于三十日」
-/
def check_97f6520b1cbd_23 := floorMet 30
theorem rule_97f6520b1cbd_23 (actual : Nat) : check_97f6520b1cbd_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_97f6520b1cbd_23 29, check_97f6520b1cbd_23 30, check_97f6520b1cbd_23 31) = (false, true, true) := by decide

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文
第五条　三江岸线保护控制区，除本条例第六条第三款另有规定外，由市人民政府按照下列原则划定：
（一）平原（坝）地区河段为河道管理范围边界向陆域水平延伸不少于二百米的区域；
（二）山区河段遇山而少于二百米的，为河道管理范围边界至第一山脊线之间的区域。
数量下限 · 「不少于二百米」
-/
def check_c5a493458b75_5 := floorMet 200
theorem rule_c5a493458b75_5 (actual : Nat) : check_c5a493458b75_5 actual = true ↔ 200 - actual = 0 :=
  floor_gap 200 actual
example : (check_c5a493458b75_5 199, check_c5a493458b75_5 200, check_c5a493458b75_5 201) = (false, true, true) := by decide

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文
第六条　三江岸线保护控制区实行分区管控，划分为严格保护区、控制利用区。
严格保护区为河道管理范围边界向陆域水平延伸不少于八十米的区域，山区河段遇山而少于八十米的，为河道管理范围边界至第一山脊线之间的区域；严格保护区以外的区域为控制利用区。严格保护区、控制利用区的具体范围，由市人民政府划定并向社会公布。
岛屿、历史文化名村（传统村落）、城镇建成区和大渡河金口河区、峨边彝族自治县河段的岸线保护控制区及其严格保护区、控制利用区，由市人民政府按照有关法律法规和政策规定，结合实际情况另行划定。
数量下限 · 「不少于八十米」
-/
def check_c5a493458b75_6 := floorMet 80
theorem rule_c5a493458b75_6 (actual : Nat) : check_c5a493458b75_6 actual = true ↔ 80 - actual = 0 :=
  floor_gap 80 actual
example : (check_c5a493458b75_6 79, check_c5a493458b75_6 80, check_c5a493458b75_6 81) = (false, true, true) := by decide

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文
第九条　市自然资源和规划主管部门应当会同发展改革、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化旅游、林业园林等有关部门、风景名胜区和产业园区管委会，科学有序统筹布局农业、生态、城镇等功能空间，落实永久基本农田、生态保护红线、城镇开发边界等控制线以及生产空间安全高效、生活空间舒适宜居、生态空间山清水秀的要求，统一编制乐山市三江岸线保护规划，经市人民政府批准后公布实施，并报市人民代表大会常务委员会备案。
乐山市三江岸线保护规划报送审批前，市自然资源和规划主管部门应当依法将规划草案予以公示，并采取论证会、听证会或者其他方式征求专家和公众的意见。公示的时间不得少于三十日。市自然资源和规划主管部门应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
乐山市三江岸线保护规划应当与国土空间总体规划和生态环境保护、防灾减灾、林业发展、综合交通、文化和旅游发展、乡村振兴、历史文化保护利用、绿地系统、城市设计等专项规划相衔接。
县级人民政府可以根据乐山市三江岸线保护规划组织编制本级行政区域内的三江岸线保护规划或者实施方案，并在批准后报本级人民代表大会常务委员会、市自然资源和规划主管部门备案。
数量下限 · 「不得少于三十日」
-/
def check_c5a493458b75_9 := floorMet 30
theorem rule_c5a493458b75_9 (actual : Nat) : check_c5a493458b75_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c5a493458b75_9 29, check_c5a493458b75_9 30, check_c5a493458b75_9 31) = (false, true, true) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文
第六条　制定立法规划和年度立法计划，应当向社会公开征集立法选题和立法建议。征集立法选题和立法建议的时间应当不少于三十日。
国家机关、社会团体、企业事业组织以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
数量下限 · 「不少于三十日」
-/
def check_30daabc5cd8f_6 := floorMet 30
theorem rule_30daabc5cd8f_6 (actual : Nat) : check_30daabc5cd8f_6 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_30daabc5cd8f_6 29, check_30daabc5cd8f_6 30, check_30daabc5cd8f_6 31) = (false, true, true) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文
第二十八条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_30daabc5cd8f_28 := moreThanHalf
theorem rule_30daabc5cd8f_28 (total yes : Nat) :
    check_30daabc5cd8f_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_30daabc5cd8f_28 6 3, check_30daabc5cd8f_28 6 4, check_30daabc5cd8f_28 5 3, check_30daabc5cd8f_28 5 6, check_30daabc5cd8f_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文
第四十三条　列入常务委员会会议议程的地方性法规案，市人民代表大会常务委员会法制工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县级人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_30daabc5cd8f_43 := floorMet 30
theorem rule_30daabc5cd8f_43 (actual : Nat) : check_30daabc5cd8f_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_30daabc5cd8f_43 29, check_30daabc5cd8f_43 30, check_30daabc5cd8f_43 31) = (false, true, true) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文
第四十八条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_30daabc5cd8f_48 := moreThanHalf
theorem rule_30daabc5cd8f_48 (total yes : Nat) :
    check_30daabc5cd8f_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_30daabc5cd8f_48 6 3, check_30daabc5cd8f_48 6 4, check_30daabc5cd8f_48 5 3, check_30daabc5cd8f_48 5 6, check_30daabc5cd8f_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第二十三条　城市、县城建成区内饲养宠物犬不得影响公共安全、公共秩序，不得妨碍他人正常生活，并遵守下列规定：
（一）不得饲养烈性犬、大型犬，烈性犬、大型犬的目录由市农业农村部门会同市公安机关制定并向社会公布；
（二）不得放任、驱使犬只恐吓、伤害他人；
（三）不得遗弃、虐待犬只；
（四）犬只犬龄满三个月或者免疫间隔期满的，养犬人应当按照国家有关规定将犬只送动物诊疗机构进行狂犬病免疫接种，取得犬只免疫证明；
（五）凭免疫证明等资料向县（市、区）人民政府确定的机构办理登记，领取犬牌；
（六）携带犬只出户的，应当采取系犬绳等措施，犬绳长度不得超过二米；
（七）携带犬只乘坐公用电梯时，采取为犬只佩戴嘴套、怀抱犬只或者收紧犬绳、贴身携带犬只等有效管控措施；已搭乘人对犬只有不良反应的，携犬人应当主动避让；
（八）及时清除犬只在户外排泄的粪便；
（九）有效制止住宅区内犬只持续吠叫干扰他人正常生活；
（十）禁止携带犬只乘坐除出租车、网约车以外的公共交通工具，或者进入国家机关和事业单位办公区、学校、医院、体育馆、博物馆、图书馆以及其他设有犬只禁入标识的公共场所；携带犬只乘坐出租车、网约车应当征得驾驶人员同意，并采取防护措施，不得妨碍驾驶人安全驾驶。
公园、风景名胜区、游乐场、商场、超市、农贸市场、餐饮场所、宾馆等场所，所有权人、使用权人、管理人可以限制携带犬只进入，并在出入口显著位置设置明显标识。鼓励前述场所设置宠物临时寄放点。
公安机关负责控制和处置患有狂犬病的犬只。街道办事处、乡（镇）人民政府在动物防疫、卫生防疫机构的指导下，组织协调居（村）民委员会做好本辖区流浪犬的控制和处置。
数量上限 · 「不得超过二米」
-/
def check_2aaf9b5d74ea_23 := ceilingMet 2
theorem rule_2aaf9b5d74ea_23 (actual : Nat) : check_2aaf9b5d74ea_23 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2aaf9b5d74ea_23 1, check_2aaf9b5d74ea_23 2, check_2aaf9b5d74ea_23 3) = (true, true, false) := by decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文
第二十六条　峨眉山保护范围内的各项建设活动应当符合规划要求，经峨眉山保护管理机构审核同意，依法办理相关审批手续。
修建公路、索道、缆车、大型文化设施、体育设施与游乐设施、宾馆酒店等重大建设项目，应当编制对世界遗产的影响评估专题报告；重大建设项目的选址和建设方案，应当提交乐山市规划委员会审议。有关部门在审核同意前应当依法公告，并采取论证会、听证会或者其他方式征求专家和公众的意见，公告时间不得少于三十日。
进行建设活动的建设单位、施工单位应当接受峨眉山保护管理机构及有关部门的监督管理，依法进行建设项目环境影响评价，制定污染防治和水土保持方案，严格按照批准的规划和建设方案进行建设，减少对生态环境和生物多样性的影响，有效保护人文、自然景观以及周围的植被、水体、地貌；施工结束后应当及时清理场地，修复生态环境。
数量下限 · 「不得少于三十日」
-/
def check_6ddf28d3f5e0_26 := floorMet 30
theorem rule_6ddf28d3f5e0_26 (actual : Nat) : check_6ddf28d3f5e0_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6ddf28d3f5e0_26 29, check_6ddf28d3f5e0_26 30, check_6ddf28d3f5e0_26 31) = (false, true, true) := by decide

end LocalLaw.Supplement
