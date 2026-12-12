import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文
第九条　市、县人民政府文化和旅游等主管部门开展本级代表性传承人申报和评审认定工作，鼓励和支持代表性传承人设立个人工作室。
代表性传承人应当依法履行传承义务，常随学徒不得少于二人。
数量下限 · 「不得少于二人」
-/
def check_bee3c3390662_9 := floorMet 2
theorem rule_bee3c3390662_9 (actual : Nat) : check_bee3c3390662_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bee3c3390662_9 1, check_bee3c3390662_9 2, check_bee3c3390662_9 3) = (false, true, true) := by decide

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文
第七条　编制中小学校、幼儿园布局专项规划应当采取座谈会、专家咨询会、论证会、听证会等方式广泛听取相关单位、专家学者和公众的意见，并将编制依据、主要内容予以公告，公告时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_0515e26b9ec8_7 := floorMet 30
theorem rule_0515e26b9ec8_7 (actual : Nat) : check_0515e26b9ec8_7 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0515e26b9ec8_7 29, check_0515e26b9ec8_7 30, check_0515e26b9ec8_7 31) = (false, true, true) := by decide

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文
第二十三条　医疗废物收集、运送实行转移联单管理制度。由生态环境主管部门会同市容环境卫生主管部门确定转移联单内容。医疗废物转移联单内容汇总情况应当在联席会议中通报。
医疗废物转移联单内容应当包含医疗废物的种类、收量、交运时间、联单编号等事项，在双方交接时经当事人签字认可，基础资料保存时间不少于5年。
医疗卫生机构和医疗废物集中处置单位应当于每年的第一个月向卫生健康主管部门和生态环境主管部门报送年报。
数量下限 · 「不少于5年」
-/
def check_d9b4fb1db304_23 := floorMet 5
theorem rule_d9b4fb1db304_23 (actual : Nat) : check_d9b4fb1db304_23 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d9b4fb1db304_23 4, check_d9b4fb1db304_23 5, check_d9b4fb1db304_23 6) = (false, true, true) := by decide

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文
第十六条　临时占用国家湿地公园内湿地的，应当依照《中华人民共和国土地管理法》等有关法律法规的规定办理。
临时占用湿地期限一般不得超过二年，不得在临时占用的湿地上修建永久性建筑物；临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_fab9b548bbe1_16 := ceilingMet 2
theorem rule_fab9b548bbe1_16 (actual : Nat) : check_fab9b548bbe1_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_fab9b548bbe1_16 1, check_fab9b548bbe1_16 2, check_fab9b548bbe1_16 3) = (true, true, false) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文
第二十九条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出表决稿。
表决稿由主席团提请全体会议表决。
表决采用无记名方式，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f3155e3327e6_29 := moreThanHalf
theorem rule_f3155e3327e6_29 (total yes : Nat) :
    check_f3155e3327e6_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3155e3327e6_29 6 3, check_f3155e3327e6_29 6 4, check_f3155e3327e6_29 5 3, check_f3155e3327e6_29 5 6, check_f3155e3327e6_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文
第五十四条　经主任会议决定，常务委员会全体会议可以对法规草案中意见分歧较大的条款先行表决。
表决以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_f3155e3327e6_54 := moreThanHalf
theorem rule_f3155e3327e6_54 (total yes : Nat) :
    check_f3155e3327e6_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3155e3327e6_54 6 3, check_f3155e3327e6_54 6 4, check_f3155e3327e6_54 5 3, check_f3155e3327e6_54 5 6, check_f3155e3327e6_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第二十条　供热企业应当履行下列义务：
（一）供热期前完成供热设施检修、调试，并提前五日在供热范围内公告供热系统充水、试压、排气、试运行等事项；
（二）供热期内对供热设施进行定期检查、维护、维修，及时消除隐患；
（三）建立用户室内温度检测制度，定期检测；
（四）建立供热服务承诺制度，向社会公示服务内容、服务标准、办事程序、收费标准、服务电话和投诉电话，并实行二十四小时值班制度；
（五）制定供热事故应急预案，组建应急抢险队伍；
（六）及时处理用户反映的问题，为用户提供规范服务；
（七）接受供热主管部门对其经营活动、服务情况以及设施安全的监督检查；
（八）法律、法规规定的其他义务。
提前量 · 「提前五日」
-/
def check_68e3f826fcbd_20 := leadDifference 5
theorem rule_68e3f826fcbd_20 (actual : Nat) : check_68e3f826fcbd_20 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_68e3f826fcbd_20 4, check_68e3f826fcbd_20 5, check_68e3f826fcbd_20 6) = (-1, 0, 1) := by decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文
第二十七条　违反本条例第十三条规定，在禁煤区内销售、燃用煤炭及其制品的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_dd849316cd96_27 := scaledBand 1 3
theorem rule_dd849316cd96_27 (base paid : Nat) :
    check_dd849316cd96_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_dd849316cd96_27 101 100, check_dd849316cd96_27 101 101, check_dd849316cd96_27 101 303, check_dd849316cd96_27 101 304, check_dd849316cd96_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文
第三十条　违反本条例第十八条规定，在本行政区域内销售不符合民用散煤质量标准的煤炭及其制品的，由市场监督管理部门责令改正，没收产品和违法所得，并处货值金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_dd849316cd96_30 := scaledBand 1 3
theorem rule_dd849316cd96_30 (base paid : Nat) :
    check_dd849316cd96_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_dd849316cd96_30 101 100, check_dd849316cd96_30 101 101, check_dd849316cd96_30 101 303, check_dd849316cd96_30 101 304, check_dd849316cd96_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第十七条　驾驶电动自行车上道路行驶，应当符合下列规定：
（一）驾驶人年满十六周岁；
（二）驾驶人和乘车人规范佩戴安全头盔；
（三）保持制动器、喇叭、夜间照明灯、反光装置等设备性能符合安全要求；
（四）按照规定安装号牌；
（五）在核定载重量范围内载物，载物的长、宽、高符合法定标准；
（六）法律、法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_3bd5ade0056f_17 := floorMet 16
theorem rule_3bd5ade0056f_17 (actual : Nat) : check_3bd5ade0056f_17 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_3bd5ade0056f_17 15, check_3bd5ade0056f_17 16, check_3bd5ade0056f_17 17) = (false, true, true) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第二十条　成年人驾驶电动自行车可以搭载一名十二周岁以下的未成年人。
年满十六周岁的未成年人驾驶电动自行车不得载人。
电动自行车乘车人应当在驾驶人后方正向骑坐。
年满周岁 · 「年满十六周岁」
-/
def check_3bd5ade0056f_20 := floorMet 16
theorem rule_3bd5ade0056f_20 (actual : Nat) : check_3bd5ade0056f_20 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_3bd5ade0056f_20 15, check_3bd5ade0056f_20 16, check_3bd5ade0056f_20 17) = (false, true, true) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第十二条　新安装的载人电梯，建设单位应当配备具有运行参数采集、网络远程传输、自动报警、实时通话等功能的电梯运行监测装置，并将相关数据接入电梯安全公共信息服务平台。
鼓励电梯生产、使用、维护保养单位对已投入使用的载人电梯安装运行监测装置，并将相关数据接入电梯安全公共信息服务平台。
公众聚集场所电梯和住宅电梯的使用单位应当同时安装视频监控设施；未安装的，应当在本条例施行后一年内完成安装并投入使用。视频监控数据的保存期限不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_8d97717d95e4_12 := floorMet 30
theorem rule_8d97717d95e4_12 (actual : Nat) : check_8d97717d95e4_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8d97717d95e4_12 29, check_8d97717d95e4_12 30, check_8d97717d95e4_12 31) = (false, true, true) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第二十四条　电梯维护保养单位应当遵守下列规定：
（一）按照电梯安全技术规范、安装使用维护说明书的要求以及合同约定，制定维护保养计划与方案；
（二）设立二十四小时值班电话并确保及时应答，保证接到故障通知后及时排除；
（三）按照安全技术规范定期进行清洁、润滑、调整、检查等维护保养，更换不符合要求的易损件；
（四）更换的零部件应当符合相关标准，主要部件和安全保护装置应当具有型式试验证书；
（五）安排具备相关资格的工作人员作业，作业期间采取现场安全防护措施，保证施工安全；
（六）定期对作业人员进行安全教育和技术培训；
（七）建立电梯维护保养记录，及时归入电梯安全技术档案，并且至少保存四年；
（八）每年度至少进行一次自行检查，自行检查在定期检验之前进行；
（九）发现事故隐患及时告知使用单位，发现严重事故隐患及时向县（市、区）人民政府市场监督管理部门报告；
（十）制定应急措施和救援预案，每半年至少对不同类别（类型）电梯进行一次应急演练；
（十一）接到电梯困人故障报告后，维护保养人员及时抵达现场实施救援，城市建成区内抵达时间不超过三十分钟，其他区域不超过一小时；
（十二）法律、法规以及安全技术规范规定的其他要求。
数量上限 · 「不超过一小时」
-/
def check_8d97717d95e4_24 := ceilingMet 1
theorem rule_8d97717d95e4_24 (actual : Nat) : check_8d97717d95e4_24 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8d97717d95e4_24 0, check_8d97717d95e4_24 1, check_8d97717d95e4_24 2) = (true, true, false) := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第二十条　餐厨废弃物的收集、运输和处理单位未经批准，不得擅自停业、歇业；确需停业、歇业的，应当提前六个月书面报送市容环境卫生管理部门核准。
提前量 · 「提前六个月」
-/
def check_ec05bfbecb8b_20 := leadDifference 6
theorem rule_ec05bfbecb8b_20 (actual : Nat) : check_ec05bfbecb8b_20 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_ec05bfbecb8b_20 5, check_ec05bfbecb8b_20 6, check_ec05bfbecb8b_20 7) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
