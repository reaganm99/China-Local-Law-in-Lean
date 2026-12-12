import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文
第三十条　违反本条例规定，损毁或者擅自停用、占用、拆除、移动乡村环境卫生设施的，由县级以上人民政府环境卫生主管部门责令恢复原状；不能恢复原状的，应当补建或者按照市场评估价格赔偿，可以处市场评估价格三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_a2992bc77491_30 := scaledBand 3 5
theorem rule_a2992bc77491_30 (base paid : Nat) :
    check_a2992bc77491_30 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_a2992bc77491_30 101 302, check_a2992bc77491_30 101 303, check_a2992bc77491_30 101 505, check_a2992bc77491_30 101 506, check_a2992bc77491_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文
第十七条　公共体育设施管理单位不得将设施的主体部分用于非体育活动。因举办公益性活动或者大型文化活动等特殊需要临时占用的除外。
临时占用时间一般不得超过十日；占用结束后，占用者应当恢复原状，不得影响公共体育设施的功能、用途。
因特殊需要临时占用公共体育设施超过十日的，应当经县级人民政府体育行政部门同意；超过三个月的，应当报市级人民政府体育行政部门批准。
数量上限 · 「不得超过十日」
-/
def check_00e1b4ab477f_17 := ceilingMet 10
theorem rule_00e1b4ab477f_17 (actual : Nat) : check_00e1b4ab477f_17 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_00e1b4ab477f_17 9, check_00e1b4ab477f_17 10, check_00e1b4ab477f_17 11) = (true, true, false) := by decide

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文
第十四条　采暖供热期内，因特殊原因需要连续停止供热超过24小时的，供热单位应当提前2日通知热用户。
因突发事故不能正常供热的，供热单位应当立即组织抢修并报告供热行政主管部门，及时通知受影响区域的热用户。
连续停止供热24小时以上的，供热单位应当依据停供时间减收相应热费。
提前量 · 「提前2日」
-/
def check_16409ff17925_14 := leadDifference 2
theorem rule_16409ff17925_14 (actual : Nat) : check_16409ff17925_14 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_16409ff17925_14 1, check_16409ff17925_14 2, check_16409ff17925_14 3) = (-1, 0, 1) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文
第二十五条　法规草案修改稿经各代表团审议，由法制委根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_637dda4ef60e_25 := moreThanHalf
theorem rule_637dda4ef60e_25 (total yes : Nat) :
    check_637dda4ef60e_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_637dda4ef60e_25 6 3, check_637dda4ef60e_25 6 4, check_637dda4ef60e_25 5 3, check_637dda4ef60e_25 5 6, check_637dda4ef60e_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文
第四十五条　法规草案修改稿和审议结果的报告经常务委员会会议审议后，法制委根据常务委员会组成人员的审议意见提出法规草案表决稿，经主任会议决定，提交本次或者下次常务委员会会议表决。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委和市人民代表大会有关专门委员会进一步审议。
提请常务委员会全体会议表决的法规草案，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_637dda4ef60e_45 := moreThanHalf
theorem rule_637dda4ef60e_45 (total yes : Nat) :
    check_637dda4ef60e_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_637dda4ef60e_45 6 3, check_637dda4ef60e_45 6 4, check_637dda4ef60e_45 5 3, check_637dda4ef60e_45 5 6, check_637dda4ef60e_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文
第五十条　法制委负责解释草案的拟定。地方性法规解释草案经常务委员会会议审议后，由法制委根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_637dda4ef60e_50 := moreThanHalf
theorem rule_637dda4ef60e_50 (total yes : Nat) :
    check_637dda4ef60e_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_637dda4ef60e_50 6 3, check_637dda4ef60e_50 6 4, check_637dda4ef60e_50 5 3, check_637dda4ef60e_50 5 6, check_637dda4ef60e_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文
第十五条　镇、乡人民政府应当将村寨规划草案予以公示，公示时间不得少于30日，村寨规划草案经村民会议或者村民代表会议讨论通过后，由镇、乡人民政府报县级人民政府批准。
数量下限 · 「不得少于30日」
-/
def check_2022ca70e534_15 := floorMet 30
theorem rule_2022ca70e534_15 (actual : Nat) : check_2022ca70e534_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2022ca70e534_15 29, check_2022ca70e534_15 30, check_2022ca70e534_15 31) = (false, true, true) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第十七条　城市道路的绿化指标应当符合下列标准：
（一）景观路的绿化覆盖率不低于百分之三十；
（二）道路红线宽度四十五米以上的，绿化覆盖率不低于百分之二十；
（三）道路红线宽度三十米以上不足四十五米的，绿化覆盖率不低于百分之十五；
（四）道路红线宽度十五米以上不足三十米的，绿化覆盖率不低于百分之十。
林荫路推广率不低于百分之七十。
比例下限 · 「不低于百分之三十」
-/
def check_5ffff0f50957_17 := fractionMin 30 100
theorem rule_5ffff0f50957_17 (total part : Nat) :
    check_5ffff0f50957_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_5ffff0f50957_17 100 29, check_5ffff0f50957_17 100 30, check_5ffff0f50957_17 100 31, check_5ffff0f50957_17 0 0, check_5ffff0f50957_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第十八条　新建、扩建建设项目应当合理安排附属城市园林绿化用地，附属城市园林绿地指标应当符合下列标准：
（一）居住区的绿地率不低于百分之三十；
（二）工业用地、交通枢纽、物流仓储、商业中心的绿地率不低于百分之二十；
（三）机关团体、中小学校、医院、公共文化设施等的绿地率不低于百分之三十五；
（四）高等院校、疗养院（养老院）等的绿地率不低于百分之四十；
（五）产生有害气体及污染物的工厂的绿地率不低于百分之三十，并根据国家标准设立不少于五十米的防护林带；
（六）其他单位不低于百分之三十。
第一项至第五项规定属于旧城改造或者原址改建的，可以比照上述新建单位绿地率降低百分之五。
单位和居住用地现有绿地率低于前两款规定，尚有空地的，可以进行绿化。
数量下限 · 「不少于五十米」
-/
def check_5ffff0f50957_18 := floorMet 50
theorem rule_5ffff0f50957_18 (actual : Nat) : check_5ffff0f50957_18 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_5ffff0f50957_18 49, check_5ffff0f50957_18 50, check_5ffff0f50957_18 51) = (false, true, true) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第二十六条　任何单位和个人不得擅自改变城市绿线内的土地用途和占用城市园林绿地，不得破坏园林绿化规划用地内山体、河流、林地、湿地、公园、峡谷、溶洞、瀑布的原有地形地貌和植被。
因市政基础设施等公益性建设项目确需临时占用城市园林绿地的，应当制定绿地修复实施方案，经本级城市园林绿化主管部门同意，并依法办理审批手续。
依照前款规定应当恢复绿地但由于季节原因不能绿化的，应当在占用期满后的第一个绿化季节予以绿化。
临时占用绿地不得超过一年。因特殊原因确需继续临时占用绿地的，应当提前一个月办理延长临时占用绿地的审批手续，延长期限不得超过一年。
提前量 · 「提前一个月」
-/
def check_5ffff0f50957_26 := leadDifference 1
theorem rule_5ffff0f50957_26 (actual : Nat) : check_5ffff0f50957_26 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_5ffff0f50957_26 0, check_5ffff0f50957_26 1, check_5ffff0f50957_26 2) = (-1, 0, 1) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第三十五条　违反本条例第二十九条第一款规定的，责令停止侵害、补种树木，处树木价值二倍以上五倍以下的罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_5ffff0f50957_35 := scaledBand 2 5
theorem rule_5ffff0f50957_35 (base paid : Nat) :
    check_5ffff0f50957_35 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_5ffff0f50957_35 101 201, check_5ffff0f50957_35 101 202, check_5ffff0f50957_35 101 505, check_5ffff0f50957_35 101 506, check_5ffff0f50957_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文
第十一条　本市院前医疗急救服务的专用呼叫号码为“120”，与“12345”、“110”、“119”等服务热线协调联动使用。
急救中心应当配备专人每天24小时受理“120”院前医疗急救呼叫，并保存“120”急救电话录音、派车记录、车载记录仪记录等信息，保存时间不少于3年。
数量下限 · 「不少于3年」
-/
def check_e99eeb57e1a8_11 := floorMet 3
theorem rule_e99eeb57e1a8_11 (actual : Nat) : check_e99eeb57e1a8_11 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_e99eeb57e1a8_11 2, check_e99eeb57e1a8_11 3, check_e99eeb57e1a8_11 4) = (false, true, true) := by decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文
第九条　餐厨垃圾产生、收运、处置实行台账和转运联单管理。
餐厨垃圾产生者和收运、处置单位应当建立餐厨垃圾管理台账，在台账中如实记录餐厨垃圾的种类、数量、去向、用途等情况，台账资料的保存期限不得少于二年。
餐厨垃圾产生者向收运单位以及收运单位向处置单位移交餐厨垃圾时，应当如实填写转运联单。
转运联单管理的具体办法由县级人民政府环境卫生主管部门制定。
数量下限 · 「不得少于二年」
-/
def check_b7b60aeb3e06_9 := floorMet 2
theorem rule_b7b60aeb3e06_9 (actual : Nat) : check_b7b60aeb3e06_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b7b60aeb3e06_9 1, check_b7b60aeb3e06_9 2, check_b7b60aeb3e06_9 3) = (false, true, true) := by decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文
第十三条　餐厨垃圾收运、处置单位不得擅自停业、歇业。确需停业、歇业的，应当提前六个月向所在地县级人民政府环境卫生主管部门报告，经同意后方可停业或者歇业。
县级人民政府环境卫生主管部门应当在餐厨垃圾收运、处置单位停业或者歇业前，落实保障收运、处置餐厨垃圾的措施。
提前量 · 「提前六个月」
-/
def check_b7b60aeb3e06_13 := leadDifference 6
theorem rule_b7b60aeb3e06_13 (actual : Nat) : check_b7b60aeb3e06_13 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_b7b60aeb3e06_13 5, check_b7b60aeb3e06_13 6, check_b7b60aeb3e06_13 7) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
