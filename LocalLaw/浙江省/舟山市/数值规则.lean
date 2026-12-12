import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第四十九条　本条例施行前已饲养的不符合办理准养登记条件的犬只，由养犬人自本条例施行之日起九十日内自行处理。
期限余量 · 「自本条例施行之日起九十日内」
-/
def left_ff8081819014efb401905e114b985c58 := remaining .day 90
theorem rule_ff8081819014efb401905e114b985c58 (used : Nat) :
    (∃ r : Int, left_ff8081819014efb401905e114b985c58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081819014efb401905e114b985c58 .day 89, left_ff8081819014efb401905e114b985c58 .day 90, left_ff8081819014efb401905e114b985c58 .day 91, left_ff8081819014efb401905e114b985c58 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文
第四十九条　市人民代表大会常务委员会应当自地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「自地方性法规公布之日起十五日内」
-/
def left_ff8081819014ec3f01905e118f7b573d := remaining .day 15
theorem rule_ff8081819014ec3f01905e118f7b573d (used : Nat) :
    (∃ r : Int, left_ff8081819014ec3f01905e118f7b573d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819014ec3f01905e118f7b573d .day 14, left_ff8081819014ec3f01905e118f7b573d .day 15, left_ff8081819014ec3f01905e118f7b573d .day 16, left_ff8081819014ec3f01905e118f7b573d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文
第三十二条　申请海钓许可证的个人应当符合下列条件:
(一)具有完全民事行为能力;
(二)完成海钓活动安全管理和资源保护等相关规定的学习,并通过考试;
(三)服从海钓的安全管理;
(四)法律、法规规定的其他条件。
保护区所在地县(区)渔业主管部门应当自受理海钓许可申请之日起十个工作日内作出行政许可决定。
从事海钓活动应当在保护区管理机构公布的准钓海域范围内按照海钓许可证载明的鱼种、可钓标准、限额、季节等要求进行,并接受有关部门的海钓许可证查验和渔获物检查。
期限余量 · 「自受理海钓许可申请之日起十个工作日内」
-/
def left_ff80818181951ad50181b8cc427469f4 := remaining .workday 10
theorem rule_ff80818181951ad50181b8cc427469f4 (used : Nat) :
    (∃ r : Int, left_ff80818181951ad50181b8cc427469f4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818181951ad50181b8cc427469f4 .workday 9, left_ff80818181951ad50181b8cc427469f4 .workday 10, left_ff80818181951ad50181b8cc427469f4 .workday 11, left_ff80818181951ad50181b8cc427469f4 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第二十九条　任何单位和个人不得擅自砍伐城市树木。但有下列情形之一，确需砍伐树木的，应当向城市绿化行政主管部门提出申请：
（一）城市建设需要；
（二）树木对人身、居住、交通或者市政公共设施等安全产生威胁，且经修剪无法消除的；
（三）树木发生检疫性病虫害或者树木已经死亡的；
（四）其他确需砍伐的情形。
申请砍伐树木，应当提交拟砍伐树木的品种、数量、规格、位置和权属人意见等材料。城市绿化行政主管部门应当自受理申请之日起五个工作日内作出审批决定；不予批准的，应当书面说明理由。
砍伐应当按照相关技术规范进行，对绿地资源有损害的，应当缴纳绿化补偿费。
期限余量 · 「自受理申请之日起五个工作日内」
-/
def left_ff8081819ff54ab801a06b751ee2364a := remaining .workday 5
theorem rule_ff8081819ff54ab801a06b751ee2364a (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a06b751ee2364a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ff54ab801a06b751ee2364a .workday 4, left_ff8081819ff54ab801a06b751ee2364a .workday 5, left_ff8081819ff54ab801a06b751ee2364a .workday 6, left_ff8081819ff54ab801a06b751ee2364a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文
第二十九条　出租汽车经营者违反本条例第十六条规定，有下列情形之一的，由交通运输主管部门责令限期改正，逾期不改的，处五千元以上一万元以下罚款：
（一）巡游车经营者未履行管理责任，出现驾驶员无故拒载、途中甩客、故意绕道、违规收费等违反国家出租汽车运营服务规范的违法行为，情节严重的；
（二）巡游车经营者未按照规定提供相关信息资料；
（三）网约车平台经营者未按要求报送计价规则、收入分配规则。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081819dba1254019dce16afc23094 := inBand 500000 1000000
theorem rule_ff8081819dba1254019dce16afc23094 (fen : Nat) :
    fine_ff8081819dba1254019dce16afc23094 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819dba1254019dce16afc23094 499999, fine_ff8081819dba1254019dce16afc23094 500000, fine_ff8081819dba1254019dce16afc23094 1000000, fine_ff8081819dba1254019dce16afc23094 1000001) =
    (false, true, true, false) := by decide

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文
第五十条　违反本条例第四十四条第三款规定,居家养老服务机构及其从业人员侵害老年人合法权益的,由民政部门责令改正,予以警告;情节严重的,对机构处三千元以上三万元以下罚款;构成违反治安管理行为的,依照《中华人民共和国治安管理处罚法》的有关规定处罚。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081817b9fa115017bbe0b42be7f0c := inBand 300000 3000000
theorem rule_ff8081817b9fa115017bbe0b42be7f0c (fen : Nat) :
    fine_ff8081817b9fa115017bbe0b42be7f0c fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081817b9fa115017bbe0b42be7f0c 299999, fine_ff8081817b9fa115017bbe0b42be7f0c 300000, fine_ff8081817b9fa115017bbe0b42be7f0c 3000000, fine_ff8081817b9fa115017bbe0b42be7f0c 3000001) =
    (false, true, true, false) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第二十八条　招牌因设置人搬迁、变更、歇业、解散或者注销等情形不再使用的，应当自该情形发生之日起十五日内，由设置人自行拆除，并将载体恢复原状。
期限余量 · 「自该情形发生之日起十五日内」
-/
def left_2c90e5ba681ce0d401683c0fef040943 := remaining .day 15
theorem rule_2c90e5ba681ce0d401683c0fef040943 (used : Nat) :
    (∃ r : Int, left_2c90e5ba681ce0d401683c0fef040943 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba681ce0d401683c0fef040943 .day 14, left_2c90e5ba681ce0d401683c0fef040943 .day 15, left_2c90e5ba681ce0d401683c0fef040943 .day 16, left_2c90e5ba681ce0d401683c0fef040943 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第三十四条　违反本条例第九条第四项规定，在室内公共场所或者公共交通工具内吸烟的，由卫生行政主管部门责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a06b7e1d3c1343 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a06b7e1d3c1343 (fen : Nat) :
    fine_ff8081819ff54a6401a06b7e1d3c1343 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a06b7e1d3c1343 4999, fine_ff8081819ff54a6401a06b7e1d3c1343 5000, fine_ff8081819ff54a6401a06b7e1d3c1343 20000, fine_ff8081819ff54a6401a06b7e1d3c1343 20001) =
    (false, true, true, false) := by decide

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文
第三十八条　违反本条例第十九条第一款第四项规定,在风景区内殡葬设施区外的公共区域或者野外放置骨灰容器的,由风景区管理机构责令停止违法行为,处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818364da14018419aae65810bd := inBand 50000 500000
theorem rule_ff8081818364da14018419aae65810bd (fen : Nat) :
    fine_ff8081818364da14018419aae65810bd fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818364da14018419aae65810bd 49999, fine_ff8081818364da14018419aae65810bd 50000, fine_ff8081818364da14018419aae65810bd 500000, fine_ff8081818364da14018419aae65810bd 500001) =
    (false, true, true, false) := by decide

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文
第三十四条　违反本条例第十七条第二款规定，船舶在港口内使用焚烧炉的，由海事管理机构责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081819ff54ab801a06b7d8319369c := inBand 500000 3000000
theorem rule_ff8081819ff54ab801a06b7d8319369c (fen : Nat) :
    fine_ff8081819ff54ab801a06b7d8319369c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06b7d8319369c 499999, fine_ff8081819ff54ab801a06b7d8319369c 500000, fine_ff8081819ff54ab801a06b7d8319369c 3000000, fine_ff8081819ff54ab801a06b7d8319369c 3000001) =
    (false, true, true, false) := by decide

/- 《舟山市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
原文
第十五条　违反本规定第七条、第八条、第九条的规定燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54a6401a06b7e4416134b := inBand 10000 50000
theorem rule_ff8081819ff54a6401a06b7e4416134b (fen : Nat) :
    fine_ff8081819ff54a6401a06b7e4416134b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a06b7e4416134b 9999, fine_ff8081819ff54a6401a06b7e4416134b 10000, fine_ff8081819ff54a6401a06b7e4416134b 50000, fine_ff8081819ff54a6401a06b7e4416134b 50001) =
    (false, true, true, false) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第十九条　业主委员会由业主大会选举产生，自选举产生之日起成立。业主委员会组成人员名单应当自产生之日起七日内予以公告。
业主委员会应当按照规定办理备案手续，在取得备案证明后刻制业主大会、业主委员会印章，并向金融机构申请开立业主委员会账户。
期限余量 · 「自产生之日起七日内」
-/
def left_ff8081819014ec3f01905e10d84b572d := remaining .day 7
theorem rule_ff8081819014ec3f01905e10d84b572d (used : Nat) :
    (∃ r : Int, left_ff8081819014ec3f01905e10d84b572d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819014ec3f01905e10d84b572d .day 6, left_ff8081819014ec3f01905e10d84b572d .day 7, left_ff8081819014ec3f01905e10d84b572d .day 8, left_ff8081819014ec3f01905e10d84b572d .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文
第二十四条　违反本规定第十三条规定，瓶装燃气经营者利用车辆或者其他运输工具作为储存场所销售瓶装燃气的，由城市管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819014efb401905e0cb4e35bfc := inBand 1000000 10000000
theorem rule_ff8081819014efb401905e0cb4e35bfc (fen : Nat) :
    fine_ff8081819014efb401905e0cb4e35bfc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819014efb401905e0cb4e35bfc 999999, fine_ff8081819014efb401905e0cb4e35bfc 1000000, fine_ff8081819014efb401905e0cb4e35bfc 10000000, fine_ff8081819014efb401905e0cb4e35bfc 10000001) =
    (false, true, true, false) := by decide

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文
第二十八条　网格化服务管理人员发现或者接到单位和个人提出的诉求、问题隐患,应当及时予以协调解决;无法解决的,应当按照规定及时上报。
市、县(区)、乡镇(街道)网格化工作机构和村(居)民委员会应当逐级受理、办理上报的需求事项。市、县(区)、乡镇(街道)网格化工作机构流转到网格化联动部门办理的事项,网格化联动部门应当在五个工作日内办理并答复,法律、法规对办理时限另有规定的除外。
办理结果应当在规定时限内反馈给提出需求的单位和个人。
网格化工作机构对上报的需求事项处理情况应当建立督办和评价机制。
期限余量 · 「五个工作日内」
-/
def left_ff80818187c29b140187e577d9f15599 := remaining .workday 5
theorem rule_ff80818187c29b140187e577d9f15599 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b140187e577d9f15599 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818187c29b140187e577d9f15599 .workday 4, left_ff80818187c29b140187e577d9f15599 .workday 5, left_ff80818187c29b140187e577d9f15599 .workday 6, left_ff80818187c29b140187e577d9f15599 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
