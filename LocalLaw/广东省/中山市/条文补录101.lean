import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文
第五十三条　市人民政府及其有关部门制定与市场主体生产经营活动密切相关的政策措施，应当为市场主体留出适应调整期，期限一般不少于三十日；涉及行业规定或者限制性措施调整的，在听取相关行业市场主体意见的基础上合理设置过渡期，给市场主体留出必要的适应调整时间。但涉及国家安全和公布后不立即施行将有碍施行的除外。
数量下限 · 「不少于三十日」
-/
def check_29b4573f3cc0_53 := floorMet 30
theorem rule_29b4573f3cc0_53 (actual : Nat) : check_29b4573f3cc0_53 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_29b4573f3cc0_53 29, check_29b4573f3cc0_53 30, check_29b4573f3cc0_53 31) = (false, true, true) := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第十五条　开放式住宅小区的停车泊位不能满足业主停车需求的，所在地镇人民政府或者街道办事处可以利用非业主共有的公共用地或者通道设置停车泊位。
需要利用非业主共有的公共用地或者通道设置停车泊位的，所在地镇人民政府或者街道办事处应当按照停车泊位设置规范制定设置方案，在相邻住宅楼显著位置予以公告，公告时间不得少于三十日。设置方案经相邻住宅楼三分之二以上的业主同意，并依法办理土地使用相关手续后，方可实施。
数量下限 · 「不得少于三十日」
-/
def check_f0c272dc9683_15 := floorMet 30
theorem rule_f0c272dc9683_15 (actual : Nat) : check_f0c272dc9683_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f0c272dc9683_15 29, check_f0c272dc9683_15 30, check_f0c272dc9683_15 31) = (false, true, true) := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第二十五条　停车场的经营者或者管理者提供机动车停放服务，应当履行以下义务：
（一）在停车场出入口的显著位置明示停车场标志，保持停车场内通道畅通、维护停车秩序，并保管车辆出入、视频监控等记录不少于一个月；
（二）做好突发事件应急和安全管理工作，发现火灾、偷盗等情况时，应当及时采取相应处置措施并向相关部门报告；
（三）采取措施控制机动车停放过程中扬尘、噪声对附近居民的影响；
（四）在入口处及收费地点等明显位置，用标价牌标明服务内容、服务收费依据、收费标准、计费方法、开放时间、免费时间、投诉举报电话及负责人等；
（五）使用符合国家技术标准的计时、计费装置；
（六）法律、法规规定的其他应当履行的义务。
数量下限 · 「不少于一个月」
-/
def check_f0c272dc9683_25 := floorMet 1
theorem rule_f0c272dc9683_25 (actual : Nat) : check_f0c272dc9683_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f0c272dc9683_25 0, check_f0c272dc9683_25 1, check_f0c272dc9683_25 2) = (false, true, true) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文
第三十条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b88b5d80b6ad_30 := moreThanHalf
theorem rule_b88b5d80b6ad_30 (total yes : Nat) :
    check_b88b5d80b6ad_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b88b5d80b6ad_30 6 3, check_b88b5d80b6ad_30 6 4, check_b88b5d80b6ad_30 5 3, check_b88b5d80b6ad_30 5 6, check_b88b5d80b6ad_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文
第五十二条　法规草案修改稿经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_b88b5d80b6ad_52 := moreThanHalf
theorem rule_b88b5d80b6ad_52 (total yes : Nat) :
    check_b88b5d80b6ad_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b88b5d80b6ad_52 6 3, check_b88b5d80b6ad_52 6 4, check_b88b5d80b6ad_52 5 3, check_b88b5d80b6ad_52 5 6, check_b88b5d80b6ad_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文
第六十四条　法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
法规解释草案表决稿由市人民代表大会常务委员会主任会议决定提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_b88b5d80b6ad_64 := moreThanHalf
theorem rule_b88b5d80b6ad_64 (total yes : Nat) :
    check_b88b5d80b6ad_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b88b5d80b6ad_64 6 3, check_b88b5d80b6ad_64 6 4, check_b88b5d80b6ad_64 5 3, check_b88b5d80b6ad_64 5 6, check_b88b5d80b6ad_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第二十五条　设置户外广告、户外招牌、标语牌、画廊、橱窗等，应当内容健康、外形美观，符合国家有关强制性标准和本市相关技术规范，并按照规定进行管理、维修、油饰、补正、拆除或者更新。
设置大型户外广告的，设置者应当征得城市管理和综合执法部门同意后，按照有关规定办理审批手续，并按照审批要求设置户外广告；批准设置期限届满后，应当及时拆除。
对未经批准设置的大型户外广告，经调查无法确定设置者或者所有人的，城市管理和综合执法部门应当在公共媒体以及户外广告所在地发布公告，要求设置者或者所有人在规定期限内接受处理，公告期限不少于十日。设置者或者所有人未在规定期限内接受处理的，城市管理和综合执法部门应当在公共媒体以及户外广告所在地发布公告，督促设置者或者所有人限期拆除，公告期限不少于三十日，在公告限定期限内未提出异议或者未自行拆除的，城市管理和综合执法部门可以在办理证据保全手续后予以拆除。
数量下限 · 「不少于十日」
-/
def check_1efbe0267573_25 := floorMet 10
theorem rule_1efbe0267573_25 (actual : Nat) : check_1efbe0267573_25 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1efbe0267573_25 9, check_1efbe0267573_25 10, check_1efbe0267573_25 11) = (false, true, true) := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第十三条　禁止在电力电缆沟内同时敷设其他管道。
敷设其他管道应当避免与电力电缆沟交叉通过。确需交叉通过的，建设单位应当依法取得设施所在地电力主管部门的批准，并提前十个工作日书面通知电力企业，与电力企业协商一致，采取相应的安全措施后，方可施工。
在已建设综合管廊的区域，供电设施应当按照规定纳入综合管廊的规划、建设和管理，电力企业应当按照综合管廊的管理要求履行相应的义务。
提前量 · 「提前十个工作日」
-/
def check_67ee9cf28507_13 := leadDifference 10
theorem rule_67ee9cf28507_13 (actual : Nat) : check_67ee9cf28507_13 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_67ee9cf28507_13 9, check_67ee9cf28507_13 10, check_67ee9cf28507_13 11) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
