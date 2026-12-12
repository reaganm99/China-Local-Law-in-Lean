import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文
第二十六条　违反本条例第二十一条规定，在禁止区域游泳的，由水行政主管部门责令改正；拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff808181a1cf000801a215b09eca55da := inBand 5000 20000
theorem rule_ff808181a1cf000801a215b09eca55da (fen : Nat) :
    fine_ff808181a1cf000801a215b09eca55da fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181a1cf000801a215b09eca55da 4999, fine_ff808181a1cf000801a215b09eca55da 5000, fine_ff808181a1cf000801a215b09eca55da 20000, fine_ff808181a1cf000801a215b09eca55da 20001) =
    (false, true, true, false) := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第十五条　重点管理区内，养犬人应当自取得犬只狂犬病免疫证明之日起十五个工作日内通过政务服务平台或者服务窗口向综合行政执法部门申请办理养犬登记。综合行政执法部门应当自收到养犬登记申请后一个工作日内完成审核。符合条件的，准予登记，发放犬证、犬牌或者智能犬牌等犬只身份信息标识；不符合条件的，不予登记并说明理由。
犬只身份信息标识遗失或者损毁的，养犬人应当在知道之日起十日内申请补发。
期限余量 · 「自取得犬只狂犬病免疫证明之日起十五个工作日内」
-/
def left_ff808181844230ec018533c9ea081c3b := remaining .workday 15
theorem rule_ff808181844230ec018533c9ea081c3b (used : Nat) :
    (∃ r : Int, left_ff808181844230ec018533c9ea081c3b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181844230ec018533c9ea081c3b .workday 14, left_ff808181844230ec018533c9ea081c3b .workday 15, left_ff808181844230ec018533c9ea081c3b .workday 16, left_ff808181844230ec018533c9ea081c3b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文
第二十四条　农村村民取得宅基地用地审批和乡村建设规划许可后，应当在开工前向乡（镇）人民政府、街道办事处提出定位放线要求。乡（镇）人民政府、街道办事处自收到要求之日起七个工作日内，会同农业农村、自然资源和规划等主管部门派出工作人员到现场定位放线。建房村民在定位放线后方可开工建设。
期限余量 · 「自收到要求之日起七个工作日内」
-/
def left_ff808081774c7a3d01776c46a9d315ed := remaining .workday 7
theorem rule_ff808081774c7a3d01776c46a9d315ed (used : Nat) :
    (∃ r : Int, left_ff808081774c7a3d01776c46a9d315ed .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808081774c7a3d01776c46a9d315ed .workday 6, left_ff808081774c7a3d01776c46a9d315ed .workday 7, left_ff808081774c7a3d01776c46a9d315ed .workday 8, left_ff808081774c7a3d01776c46a9d315ed .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文
第四十八条　市人民代表大会常务委员会应当自地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「自地方性法规公布之日起十五日内」
-/
def left_4028abcc612777930161280f9b6e5009 := remaining .day 15
theorem rule_4028abcc612777930161280f9b6e5009 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280f9b6e5009 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280f9b6e5009 .day 14, left_4028abcc612777930161280f9b6e5009 .day 15, left_4028abcc612777930161280f9b6e5009 .day 16, left_4028abcc612777930161280f9b6e5009 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文
第四十二条　违反本条例第十六条第三款规定，擅自设置、移动、涂污、拆除、损毁不可移动南孔文化资源保护标识的，由文化旅游主管部门责令改正；拒不改正的，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80818191d616940191ef8a39cf5b67 := inBand 20000 200000
theorem rule_ff80818191d616940191ef8a39cf5b67 (fen : Nat) :
    fine_ff80818191d616940191ef8a39cf5b67 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818191d616940191ef8a39cf5b67 19999, fine_ff80818191d616940191ef8a39cf5b67 20000, fine_ff80818191d616940191ef8a39cf5b67 200000, fine_ff80818191d616940191ef8a39cf5b67 200001) =
    (false, true, true, false) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第十七条　组织编制机关应当自市历史文化街区保护规划批准之日起三十日内公布经依法批准的保护规划。
经依法批准的市历史文化街区保护规划是保护和管理市历史文化街区的依据。任何组织和个人应当遵守保护规划，服从规划管理。
期限余量 · 「自市历史文化街区保护规划批准之日起三十日内」
-/
def left_ff8081817a388fca017a600d6f342722 := remaining .day 30
theorem rule_ff8081817a388fca017a600d6f342722 (used : Nat) :
    (∃ r : Int, left_ff8081817a388fca017a600d6f342722 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817a388fca017a600d6f342722 .day 29, left_ff8081817a388fca017a600d6f342722 .day 30, left_ff8081817a388fca017a600d6f342722 .day 31, left_ff8081817a388fca017a600d6f342722 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文
第四十四条　未按照本条例第三十一条第二款的规定履行安全保障义务的，由体育主管部门责令改正；拒不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081817fd98341017fd9e33baa1439 := inBand 300000 3000000
theorem rule_ff8081817fd98341017fd9e33baa1439 (fen : Nat) :
    fine_ff8081817fd98341017fd9e33baa1439 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081817fd98341017fd9e33baa1439 299999, fine_ff8081817fd98341017fd9e33baa1439 300000, fine_ff8081817fd98341017fd9e33baa1439 3000000, fine_ff8081817fd98341017fd9e33baa1439 3000001) =
    (false, true, true, false) := by decide

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文
第五十一条　违反本条例第十一条第二款规定，机动车驶入城镇型绿道的，由公安机关交通管理部门责令改正；拒不改正的，处警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff8081818c24da9e018cd8b45dde729b := inBand 2000 20000
theorem rule_ff8081818c24da9e018cd8b45dde729b (fen : Nat) :
    fine_ff8081818c24da9e018cd8b45dde729b fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081818c24da9e018cd8b45dde729b 1999, fine_ff8081818c24da9e018cd8b45dde729b 2000, fine_ff8081818c24da9e018cd8b45dde729b 20000, fine_ff8081818c24da9e018cd8b45dde729b 20001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第二十条　禁止在城市建成区范围内利用动物进行影响市容市貌的表演活动。
违反前款规定的，责令限期改正；逾期不改正的，可以处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def fine_ff808181a1cf065401a215b03f291fbe := inBand 5000 50000
theorem rule_ff808181a1cf065401a215b03f291fbe (fen : Nat) :
    fine_ff808181a1cf065401a215b03f291fbe fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff808181a1cf065401a215b03f291fbe 4999, fine_ff808181a1cf065401a215b03f291fbe 5000, fine_ff808181a1cf065401a215b03f291fbe 50000, fine_ff808181a1cf065401a215b03f291fbe 50001) =
    (false, true, true, false) := by decide

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文
第十三条　任何单位和个人不得有下列破坏城市绿化和绿化设施的行为：
（一）破坏草坪、树木、绿篱、采摘花果枝叶、掘取树根、剥取树皮；
（二）在树木及绿化设施上捆绑、拉绳、钉钉、攀爬、悬挂、晾晒、拴挂物品；
（三）在公园绿地水域内洗涤物品和明示禁止的区域游泳、垂钓；
（四）进入设有明示禁入标志的绿地；
（五）移动、推倒或者损坏围栏、侧石、园路、桌椅、亭、台、楼、阁、廊、榭、雕塑、标牌、景观小品等；
（六）向植物倾倒或者排放热水、油污、酸碱性物质等妨害植物正常生长的物质；
（七）硬化行道树的树穴（树池）；
（八）在绿地内挖土取石、堆放物品、野炊烧烤、焚烧物品；
（九）法律、法规规定的其他破坏城市绿化和绿化设施的行为。
违反本条第一款第一项至第五项规定的，由综合行政执法部门责令限期改正，可以处一百元以上五百元以下罚款；情节严重的，处五百元以上一千元以下罚款；造成损失的，依法承担民事责任。
违反本条第一款第六项至第八项规定的，由综合行政执法部门责令限期改正，可以处五百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款；造成损失的，依法承担民事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_2c90e5bb6165a6ae016168bb8283008b := inBand 100000 1000000
theorem rule_2c90e5bb6165a6ae016168bb8283008b (fen : Nat) :
    fine_2c90e5bb6165a6ae016168bb8283008b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_2c90e5bb6165a6ae016168bb8283008b 99999, fine_2c90e5bb6165a6ae016168bb8283008b 100000, fine_2c90e5bb6165a6ae016168bb8283008b 1000000, fine_2c90e5bb6165a6ae016168bb8283008b 1000001) =
    (false, true, true, false) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文
第四十二条　违反本条例第三十七条第二款规定，居家养老服务机构未与接受托养、照护等服务的老年人或者其代理人签订服务合同的，由民政部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817cbae2b2017cc0b134d11aa4 := inBand 1000000 3000000
theorem rule_ff8081817cbae2b2017cc0b134d11aa4 (fen : Nat) :
    fine_ff8081817cbae2b2017cc0b134d11aa4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817cbae2b2017cc0b134d11aa4 999999, fine_ff8081817cbae2b2017cc0b134d11aa4 1000000, fine_ff8081817cbae2b2017cc0b134d11aa4 3000000, fine_ff8081817cbae2b2017cc0b134d11aa4 3000001) =
    (false, true, true, false) := by decide

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文
第十一条　从事危险废物收集、贮存、运输、利用、处置经营活动的单位以及实行排污许可重点管理的危险废物产生单位，应当在贮存场所内及出入口安装视频监控设备，保证设备正常运行。视频监控设备应当与生态环境主管部门监控系统联网。
违反前款规定，未安装视频监控设备、设备未正常运行或者未与生态环境主管部门监控系统联网的，由生态环境主管部门责令改正；逾期不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808181a1cf065401a215ab6fb81f58 := inBand 500000 5000000
theorem rule_ff808181a1cf065401a215ab6fb81f58 (fen : Nat) :
    fine_ff808181a1cf065401a215ab6fb81f58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181a1cf065401a215ab6fb81f58 499999, fine_ff808181a1cf065401a215ab6fb81f58 500000, fine_ff808181a1cf065401a215ab6fb81f58 5000000, fine_ff808181a1cf065401a215ab6fb81f58 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文
第十三条　本规定施行后购买的电动自行车，所有人应当自购买之日起十五个工作日内，向公安机关交通管理部门交验电动自行车，申请办理登记，并提供以下材料：
（一）所有人的身份证明；
（二）购车发票或者其他合法来源凭证；
（三）整车出厂合格证明。
期限余量 · 「自购买之日起十五个工作日内」
-/
def left_ff808181a1cf000801a215ab9897557e := remaining .workday 15
theorem rule_ff808181a1cf000801a215ab9897557e (used : Nat) :
    (∃ r : Int, left_ff808181a1cf000801a215ab9897557e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181a1cf000801a215ab9897557e .workday 14, left_ff808181a1cf000801a215ab9897557e .workday 15, left_ff808181a1cf000801a215ab9897557e .workday 16, left_ff808181a1cf000801a215ab9897557e .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第四十二条　违反本条例第十条第二项规定，驾驶机动车行经积水路段未减速缓行，溅起积水妨碍他人的，由公安机关交通管理部门给予警告或者处二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def fine_ff808181a1cf000801a215b0772155d0 := inBand 2000 20000
theorem rule_ff808181a1cf000801a215b0772155d0 (fen : Nat) :
    fine_ff808181a1cf000801a215b0772155d0 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff808181a1cf000801a215b0772155d0 1999, fine_ff808181a1cf000801a215b0772155d0 2000, fine_ff808181a1cf000801a215b0772155d0 20000, fine_ff808181a1cf000801a215b0772155d0 20001) =
    (false, true, true, false) := by decide

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文
第二十八条　违反本条例第十八条第三款规定，在公共停车场非法占用无障碍停车位，影响其功能正常或者安全使用的，由住房和城乡建设主管部门责令改正；拒不改正的，对单位处一万元以上三万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f0e7b01949253f434286e := inBand 1000000 3000000
theorem rule_ff808181927f0e7b01949253f434286e (fen : Nat) :
    fine_ff808181927f0e7b01949253f434286e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b01949253f434286e 999999, fine_ff808181927f0e7b01949253f434286e 1000000, fine_ff808181927f0e7b01949253f434286e 3000000, fine_ff808181927f0e7b01949253f434286e 3000001) =
    (false, true, true, false) := by decide

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文
第十七条　违反本规定第六条第二款规定，破坏、损坏警示标志的，由公安机关责令恢复原状或者赔偿，可以处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff808181a1cf065401a215b0bdee1fc8 := inBand 10000 50000
theorem rule_ff808181a1cf065401a215b0bdee1fc8 (fen : Nat) :
    fine_ff808181a1cf065401a215b0bdee1fc8 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a1cf065401a215b0bdee1fc8 9999, fine_ff808181a1cf065401a215b0bdee1fc8 10000, fine_ff808181a1cf065401a215b0bdee1fc8 50000, fine_ff808181a1cf065401a215b0bdee1fc8 50001) =
    (false, true, true, false) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第十六条　业主委员会由五至十一名的单数委员组成，设主任一名，副主任若干名，每届任期为三至五年。
业主大会可以选举业主委员会候补委员，候补委员人数不得超过业主委员会委员人数的百分之五十，其选举产生规则、任职资格和职务终止规则与委员相同。业主委员会委员出现空缺时，由候补委员按照得票多少依次递补。
业主委员会应当自选举产生之日起三十日内，向所在地县（市、区）物业主管部门备案。业主委员会备案的内容发生变更的，应当重新备案。
鼓励具有中国共产党党员身份的业主通过法定程序成为业主委员会委员和候补委员。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081819dba131e019dce0c9aed3c1b := remaining .day 30
theorem rule_ff8081819dba131e019dce0c9aed3c1b (used : Nat) :
    (∃ r : Int, left_ff8081819dba131e019dce0c9aed3c1b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819dba131e019dce0c9aed3c1b .day 29, left_ff8081819dba131e019dce0c9aed3c1b .day 30, left_ff8081819dba131e019dce0c9aed3c1b .day 31, left_ff8081819dba131e019dce0c9aed3c1b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文
第二十九条　经依法设立的调解组织调解达成的调解协议，双方当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
人民法院应当畅通司法确认渠道，完善相关审查程序，加大对调解协议的司法确认力度，提高司法确认效率。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_ff8081819b697249019b92032ded4b5e := remaining .day 30
theorem rule_ff8081819b697249019b92032ded4b5e (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b92032ded4b5e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019b92032ded4b5e .day 29, left_ff8081819b697249019b92032ded4b5e .day 30, left_ff8081819b697249019b92032ded4b5e .day 31, left_ff8081819b697249019b92032ded4b5e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文
第十八条　收运、处置单位应当制定餐厨垃圾污染环境的防范及处置预案，报县（市、区）环境卫生、环境保护等有关部门备案。
收运单位、处置单位因设施检修、更换等事由需要暂停收运、处置的，应当提前十五日向确定其收运、处置资格的环境卫生主管部门报告并提交收运、处置应急处理方案。
收运单位、处置单位因突发事由暂停收运、处置的，应当即时向确定其收运、处置资格的环境卫生主管部门报告并采取应急处理措施。
违反本条第二款、第三款规定，收运单位、处置单位暂停收运、处置餐厨垃圾未报告或者未及时采取应急处理措施的，由综合行政执法部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff808181a1cf000801a215ab447b556f := inBand 500000 3000000
theorem rule_ff808181a1cf000801a215ab447b556f (fen : Nat) :
    fine_ff808181a1cf000801a215ab447b556f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181a1cf000801a215ab447b556f 499999, fine_ff808181a1cf000801a215ab447b556f 500000, fine_ff808181a1cf000801a215ab447b556f 3000000, fine_ff808181a1cf000801a215ab447b556f 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
