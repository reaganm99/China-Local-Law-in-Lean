import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文
第二十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9a8ce6c14dde_29 := moreThanHalf
theorem rule_9a8ce6c14dde_29 (total yes : Nat) :
    check_9a8ce6c14dde_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9a8ce6c14dde_29 6 3, check_9a8ce6c14dde_29 6 4, check_9a8ce6c14dde_29 5 3, check_9a8ce6c14dde_29 5 6, check_9a8ce6c14dde_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文
第四十九条　地方性法规草案表决稿和修改地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
常务委员会会议表决地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9a8ce6c14dde_49 := moreThanHalf
theorem rule_9a8ce6c14dde_49 (total yes : Nat) :
    check_9a8ce6c14dde_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9a8ce6c14dde_49 6 3, check_9a8ce6c14dde_49 6 4, check_9a8ce6c14dde_49 5 3, check_9a8ce6c14dde_49 5 6, check_9a8ce6c14dde_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文
第五十九条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_9a8ce6c14dde_59 := moreThanHalf
theorem rule_9a8ce6c14dde_59 (total yes : Nat) :
    check_9a8ce6c14dde_59 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9a8ce6c14dde_59 6 3, check_9a8ce6c14dde_59 6 4, check_9a8ce6c14dde_59 5 3, check_9a8ce6c14dde_59 5 6, check_9a8ce6c14dde_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文
第四十一条　市、旗区人民政府应当依据国家相关规定，制定养老服务业的扶持政策。
市人民政府应当将留成用于社会福利的福利彩票公益金按照不低于百分之五十的比例集中用于养老服务。
鼓励有条件的嘎查村将集体经济收益按照一定比例用于解决本嘎查村老年人的养老服务需求。
比例下限 · 「不低于百分之五十」
-/
def check_9f28d338bd12_41 := fractionMin 50 100
theorem rule_9f28d338bd12_41 (total part : Nat) :
    check_9f28d338bd12_41 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_9f28d338bd12_41 100 49, check_9f28d338bd12_41 100 50, check_9f28d338bd12_41 100 51, check_9f28d338bd12_41 0 0, check_9f28d338bd12_41 100 101) =
    (false, true, true, false, false) := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文
第四十七条　负有危险化学品安全监督管理职责的部门依法进行监督检查，有权采取下列措施：
（一）进入危险化学品作业场所实施现场检查，向有关单位和人员了解情况，查阅、复制有关文件、资料；必要时，可以对危险化学品实施抽样检测；
（二）运用信息化手段对危险化学品单位的重大危险源开展在线巡查抽查，收集、固定违法事实；
（三）发现危险化学品事故隐患，责令立即消除或者限期消除；
（四）对不符合法律、法规、规章规定或者国家标准、行业标准要求的设施、设备、装置、器材、运输工具，责令立即停止使用；
（五）查封违法生产、储存、使用、经营危险化学品和废弃危险化学品处置的场所，扣押违法生产、储存、使用、经营、运输和废弃处置的危险化学品以及用于违法生产、使用、运输危险化学品的原材料、设备运输工具；
（六）发现影响危险化学品安全的违法行为，当场予以纠正或者责令限期改正；
（七）发现应当由其他部门处理的违法行为，及时移交其他部门处理，并作好书面记录。
负有危险化学品安全监督管理职责的部门依法进行监督检查，监督检查人员不得少于两人，并应当出示执法证件；有关单位和个人对依法进行的监督检查应当予以配合，不得拒绝、阻挠。
数量下限 · 「不得少于两人」
-/
def check_7a0f5ab5fc11_47 := floorMet 2
theorem rule_7a0f5ab5fc11_47 (actual : Nat) : check_7a0f5ab5fc11_47 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7a0f5ab5fc11_47 1, check_7a0f5ab5fc11_47 2, check_7a0f5ab5fc11_47 3) = (false, true, true) := by decide

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文
第十五条　各类建设项目应当安排相应的附属绿化用地，其所占建设用地面积的比例应当为：
（一）道路绿地：新建城市道路红线宽度五十米以上的，绿地率不得低于百分之二十五；道路红线宽度四十米以上不足五十米的，绿地率不得低于百分之二十；道路红线宽度不足四十米的，绿地率不得低于百分之十五。
（二）居住区绿地：新开发建设的居住区不低于百分之三十五，改造的居住区不低于百分之三十。
（三）单位附属绿地：新建学校、医院、疗休养院、公共文化设施、机关不低于百分之三十五，其他单位附属绿地不低于百分之三十；改建的原单位附属绿地面积低于上述标准的，可以比照上述新建单位附属绿地的比例降低百分之五。
除前款规定外的其他建设项目的绿地率，国家、自治区已有规定的从其规定。
比例下限 · 「不得低于百分之二十五」
-/
def check_0e45be31b32d_15 := fractionMin 25 100
theorem rule_0e45be31b32d_15 (total part : Nat) :
    check_0e45be31b32d_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_0e45be31b32d_15 100 24, check_0e45be31b32d_15 100 25, check_0e45be31b32d_15 100 26, check_0e45be31b32d_15 0 0, check_0e45be31b32d_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文
第二十八条　任何组织和个人不得擅自占用城市园林绿地。
因市政基础设施等公益性建设项目确需临时占用城市园林绿地的，应当经市、旗区人民政府城市园林绿化主管部门批准。占用期满后，申请人应当及时恢复城市园林绿地并报原批准部门查验、确认。对城市园林绿地及其设施造成损坏的，应当承担赔偿责任。
依照前款规定应当恢复绿地但由于季节原因不能绿化的，应当在临时占用的绿地退出后的第一个绿化季节予以绿化。
临时占用绿地不得超过一年。因特殊原因确需继续临时占用绿地的，应当提前一个月办理延长临时占用绿地的审批手续，延长时间不得超过一年。
提前量 · 「提前一个月」
-/
def check_0e45be31b32d_28 := leadDifference 1
theorem rule_0e45be31b32d_28 (actual : Nat) : check_0e45be31b32d_28 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_0e45be31b32d_28 0, check_0e45be31b32d_28 1, check_0e45be31b32d_28 2) = (-1, 0, 1) := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文
第十七条　排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_b092dfed780c_17 := floorMet 5
theorem rule_b092dfed780c_17 (actual : Nat) : check_b092dfed780c_17 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_b092dfed780c_17 4, check_b092dfed780c_17 5, check_b092dfed780c_17 6) = (false, true, true) := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文
第二十四条　居民住宅区设置消防控制室的，执行二十四小时值班制度，每班值班人员不得少于二人，值班人员应当遵守操作规程，不得擅离职守。按照国家标准实现远程操作控制的，可以单人值班。
消防控制室值班操作人员应当依法获得相应等级的国家消防设施操作员职业资格。
数量下限 · 「不得少于二人」
-/
def check_15495d608bd7_24 := floorMet 2
theorem rule_15495d608bd7_24 (actual : Nat) : check_15495d608bd7_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_15495d608bd7_24 1, check_15495d608bd7_24 2, check_15495d608bd7_24 3) = (false, true, true) := by decide

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文
第二十六条　智能网联汽车以及在公共道路开展应用活动的功能型无人车的应用主体应当向工业和信息化主管部门申请安全性自我声明的确认。安全性自我声明的有效期不超过十八个月，有效期满需要延期的应当在有效期届满二个月前提出延期申请，经工业和信息化主管部门确认后可以继续开展应用活动，延期时长一次不超过十二个月。
数量上限 · 「不超过十八个月」
-/
def check_f34818534d4b_26 := ceilingMet 18
theorem rule_f34818534d4b_26 (actual : Nat) : check_f34818534d4b_26 actual = true ↔ actual - 18 = 0 :=
  ceiling_excess 18 actual
example : (check_f34818534d4b_26 17, check_f34818534d4b_26 18, check_f34818534d4b_26 19) = (true, true, false) := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文
第二十四条　河道采砂实行许可制度。河道管理范围内采砂的组织和个人，应当向旗区人民政府水行政主管部门申请取得河道采砂许可证。河道采砂许可实行一开采区一证，有效期不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_149fc2916d13_24 := ceilingMet 1
theorem rule_149fc2916d13_24 (actual : Nat) : check_149fc2916d13_24 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_149fc2916d13_24 0, check_149fc2916d13_24 1, check_149fc2916d13_24 2) = (true, true, false) := by decide

end LocalLaw.Supplement
