import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文
第二十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_c32f4876f2f3_24 := reached 20240101
theorem rule_c32f4876f2f3_24 (d : Nat) (h : check_c32f4876f2f3_24 d) (later : Nat) (le : d ≤ later) :
    check_c32f4876f2f3_24 later := reached_later h le
example : ¬ check_c32f4876f2f3_24 20231231 ∧ check_c32f4876f2f3_24 20240101 := by
  unfold check_c32f4876f2f3_24 reached
  decide

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文
第十三条　传统村落保护范围内禁止下列行为：
（一）开山、采石、取土、开矿等破坏传统格局和历史风貌的行为；
（二）擅自拆除、迁移、改建、扩建传统建筑或者拆卸、转让、售卖传统建筑构件等破坏传统建筑保护的行为；
（三）占用和破坏历史环境要素等影响传统格局和历史风貌的行为；
（四）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等危害传统村落安全的行为；
（五）在传统建筑上刻划、涂污、张贴广告或者利用传统建筑进行养殖活动等影响传统建筑保护的行为；
（六）其他严重损害传统村落的行为。
禁止行为 · 「传统村落保护范围内禁止下列行为：」
-/
def check_d9d0476b263e_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d9d0476b263e_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d9d0476b263e_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d9d0476b263e_13, and_assoc]
example : (check_d9d0476b263e_13 false false false false false false, check_d9d0476b263e_13 false false false false false true, check_d9d0476b263e_13 true false false false false false) =
    (false, true, true) := by decide

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文
第二十六条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_d9d0476b263e_26 := reached 20200301
theorem rule_d9d0476b263e_26 (d : Nat) (h : check_d9d0476b263e_26 d) (later : Nat) (le : d ≤ later) :
    check_d9d0476b263e_26 later := reached_later h le
example : ¬ check_d9d0476b263e_26 20200229 ∧ check_d9d0476b263e_26 20200301 := by
  unfold check_d9d0476b263e_26 reached
  decide

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文
第十条　违反本规定第五条第二款规定，物业服务企业未划设消防车通道标识标线的，由消防救援机构责令限期改正;逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_6ec543ecdfa1_10 := inBand 500000 2000000
theorem rule_6ec543ecdfa1_10 (fen : Nat) :
    check_6ec543ecdfa1_10 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6ec543ecdfa1_10 499999, check_6ec543ecdfa1_10 500000, check_6ec543ecdfa1_10 2000000, check_6ec543ecdfa1_10 2000001) =
    (false, true, true, false) := by decide

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文
第十一条　违反本规定第七条规定，挪用、侵占利用业主的共有部分产生的收入的，由城市管理主管部门责令限期退回，没收违法所得，可以并处挪用、侵占数额二倍的罚款。
违反本规定第七条规定，建设单位、物业服务企业未开立银行专用账户管理共有收入，或者未按规定公示共有收入的，由城市管理主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_6ec543ecdfa1_11 := inBand 500000 2000000
theorem rule_6ec543ecdfa1_11 (fen : Nat) :
    check_6ec543ecdfa1_11 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6ec543ecdfa1_11 499999, check_6ec543ecdfa1_11 500000, check_6ec543ecdfa1_11 2000000, check_6ec543ecdfa1_11 2000001) =
    (false, true, true, false) := by decide

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文
第十二条　本规定自2022年5月1日起施行。
施行日 · 「本规定自2022年5月1日起施行。」
-/
def check_6ec543ecdfa1_12 := reached 20220501
theorem rule_6ec543ecdfa1_12 (d : Nat) (h : check_6ec543ecdfa1_12 d) (later : Nat) (le : d ≤ later) :
    check_6ec543ecdfa1_12 later := reached_later h le
example : ¬ check_6ec543ecdfa1_12 20220430 ∧ check_6ec543ecdfa1_12 20220501 := by
  unfold check_6ec543ecdfa1_12 reached
  decide

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文
第十六条　本规定自2024年9月1日起施行。
施行日 · 「本规定自2024年9月1日起施行。」
-/
def check_9aa399e23cf7_16 := reached 20240901
theorem rule_9aa399e23cf7_16 (d : Nat) (h : check_9aa399e23cf7_16 d) (later : Nat) (le : d ≤ later) :
    check_9aa399e23cf7_16 later := reached_later h le
example : ¬ check_9aa399e23cf7_16 20240831 ∧ check_9aa399e23cf7_16 20240901 := by
  unfold check_9aa399e23cf7_16 reached
  decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第二十五条　城市公园内禁止下列行为：
（一）翻越栏杆、绿篱，随地吐痰、便溺，乱扔垃圾、杂物；
（二）在非指定区域游泳、轮滑、垂钓、烧烤、露营；
（三）摆摊设点、乱搭棚架、放养家禽家畜；
（四）损毁草坪、花卉、树木，伤害、猎捕和随意放生动物；
（五）涂写、刻画、悬挂、张贴、散发广告品；
（六）损坏建筑物、构筑物、景观、设施、设备；
（七）燃放烟花爆竹、放孔明灯、焚烧冥纸冥币；
（八）其他违反法律法规规定的行为。
禁止行为 · 「城市公园内禁止下列行为：」
-/
def check_946653ca0774_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_946653ca0774_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_946653ca0774_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_946653ca0774_25, and_assoc]
example : (check_946653ca0774_25 false false false false false false false false, check_946653ca0774_25 false false false false false false false true, check_946653ca0774_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第二十八条　违反本条例第二十条规定，将城市公园的亭、台、楼、阁等园林建筑用于经营的，或者在城市公园内设立私人会所等改变公共资源属性的其他项目的，由城市管理主管部门责令改正，可以处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_946653ca0774_28 := inBand 1000000 3000000
theorem rule_946653ca0774_28 (fen : Nat) :
    check_946653ca0774_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_946653ca0774_28 999999, check_946653ca0774_28 1000000, check_946653ca0774_28 3000000, check_946653ca0774_28 3000001) =
    (false, true, true, false) := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第二十九条　违反本条例第二十一条规定，在城市公园内举办营利性促销活动的，由城市管理主管部门责令改正，并处二千元以上一万元以下罚款，造成损失的，依法承担赔偿责任；未与公园管理单位签订协议，在城市公园举办公益性展览及宣传活动的，由城市管理主管部门责令改正，造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_946653ca0774_29 := inBand 200000 1000000
theorem rule_946653ca0774_29 (fen : Nat) :
    check_946653ca0774_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_946653ca0774_29 199999, check_946653ca0774_29 200000, check_946653ca0774_29 1000000, check_946653ca0774_29 1000001) =
    (false, true, true, false) := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第三十条　违反本条例第二十二条规定，在城市公园内从事体育健身、文化娱乐等活动，产生的噪声超过区域环境噪声排放标准的；十二时三十分至十五时、二十一时至次日七时，使用扩音设备，或者从事其他产生超标噪声干扰周围居民生活环境的活动的，由城市管理主管部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_946653ca0774_30 := inBand 20000 100000
theorem rule_946653ca0774_30 (fen : Nat) :
    check_946653ca0774_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_946653ca0774_30 19999, check_946653ca0774_30 20000, check_946653ca0774_30 100000, check_946653ca0774_30 100001) =
    (false, true, true, false) := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第三十二条　违反本条例第二十四条第一款规定，携带禁止进入的大型犬、烈性犬进入城市公园的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款。放任动物恐吓他人或者驱使动物伤害他人的，依照《中华人民共和国治安管理处罚法》的规定予以处罚。
违反本条例第二十四条第二款规定，携带犬类等动物进入城市公园未即时清理排泄物，或者未对犬类按规定进行有效约束的，由城市管理主管部门责令改正；拒不改正的，可以处一百元罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_946653ca0774_32 := inBand 20000 50000
theorem rule_946653ca0774_32 (fen : Nat) :
    check_946653ca0774_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_946653ca0774_32 19999, check_946653ca0774_32 20000, check_946653ca0774_32 50000, check_946653ca0774_32 50001) =
    (false, true, true, false) := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第三十三条　违反本条例第二十五条第一项、第二项规定的，由城市管理主管部门责令改正；拒不改正的，处二十元以上一百元以下罚款。
违反本条例第二十五条第三项、第四项规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十五条第五项至第七项规定的，责令改正；拒不改正的，处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_946653ca0774_33 := inBand 2000 10000
theorem rule_946653ca0774_33 (fen : Nat) :
    check_946653ca0774_33 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_946653ca0774_33 1999, check_946653ca0774_33 2000, check_946653ca0774_33 10000, check_946653ca0774_33 10001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第十五条　任何单位和个人不得有下列行为：
（一）擅自在道路路缘设置接坡；
（二）擅自在人行道和公共场地上设置地锁、水泥墩、栏杆、停车位、停车场、岗亭、书报亭等设施。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4aadcdb051c4_15 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4aadcdb051c4_15 (x1 x2 : Bool) :
    check_4aadcdb051c4_15 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4aadcdb051c4_15]
example : (check_4aadcdb051c4_15 false false, check_4aadcdb051c4_15 false true, check_4aadcdb051c4_15 true false) =
    (false, true, true) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第二十四条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、塑料袋、槟榔渣等废弃物；
（三）在绿化带、风光带、溪河两岸等公共场所种菜；
（四）焚烧冥纸或者在出殡途中抛撒冥纸；
（五）乱倒垃圾、污水、粪便，乱扔动物尸体；
（六）向花坛、下水道、绿化带、城市水域扫入或者倾倒垃圾；
（七）在街道、广场等公共场所焚烧垃圾或者其他废弃物；
（八）其他影响城市环境卫生的行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_4aadcdb051c4_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4aadcdb051c4_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4aadcdb051c4_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4aadcdb051c4_24, and_assoc]
example : (check_4aadcdb051c4_24 false false false false false false false false, check_4aadcdb051c4_24 false false false false false false false true, check_4aadcdb051c4_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第三十三条　违反本条例第十一条规定，市容环境卫生责任人不履行环境卫生保洁责任、不按照规定设置环境卫生设施或者未保持环境卫生设施完好、整洁的，责令改正；拒不改正的，对单位可以处五百元以上二千元以下罚款；对个人可以处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4aadcdb051c4_33 := inBand 50000 200000
theorem rule_4aadcdb051c4_33 (fen : Nat) :
    check_4aadcdb051c4_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4aadcdb051c4_33 49999, check_4aadcdb051c4_33 50000, check_4aadcdb051c4_33 200000, check_4aadcdb051c4_33 200001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第三十四条　违反本条例第十二条规定，设置不符合城市容貌标准的设施，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由城市管理主管部门组织强制拆除，并可处以一百元以上五百元以下罚款。吊挂、晾晒和搁置有碍市容市貌、危及安全的物品的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4aadcdb051c4_34 := inBand 10000 50000
theorem rule_4aadcdb051c4_34 (fen : Nat) :
    check_4aadcdb051c4_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4aadcdb051c4_34 9999, check_4aadcdb051c4_34 10000, check_4aadcdb051c4_34 50000, check_4aadcdb051c4_34 50001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第三十五条　违反本条例第十三条规定，擅自挖掘城市道路或者经批准挖掘后未及时清理现场、恢复原状的，责令改正；拒不改正的，由城市管理主管部门采取措施恢复原状，费用由违法者承担，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4aadcdb051c4_35 := inBand 500000 2000000
theorem rule_4aadcdb051c4_35 (fen : Nat) :
    check_4aadcdb051c4_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4aadcdb051c4_35 499999, check_4aadcdb051c4_35 500000, check_4aadcdb051c4_35 2000000, check_4aadcdb051c4_35 2000001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第三十六条　违反本条例第十四条第一款规定，擅自占用城市道路、人行天桥、地下通道及其他公共场所从事设摊经营、兜售物品等活动的，责令改正；拒不改正的，对单位可以处五百元以上三千元以下罚款；对个人可以处一百元以上五百元以下罚款。
违反本条例第十四条第二款规定，擅自在城市道路两侧和公共场地摆放物料，搭建建筑物、构筑物或者其他设施的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
违反本条例第十四条第三款规定，占用城市道路、公共场所从事洗车、喷漆、维修、加工、收购废品、屠宰等活动的，责令限期改正；逾期不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4aadcdb051c4_36 := inBand 10000 50000
theorem rule_4aadcdb051c4_36 (fen : Nat) :
    check_4aadcdb051c4_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4aadcdb051c4_36 9999, check_4aadcdb051c4_36 10000, check_4aadcdb051c4_36 50000, check_4aadcdb051c4_36 50001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第三十七条　违反本条例第十五条规定，擅自在道路路缘设置接坡，在人行道和公共场地上设置地锁、水泥墩、栏杆、停车位、停车场、岗亭、书报亭等设施的，责令限期改正，对单位可以处一千元以上五千元以下罚款；对个人可以处五百元以上三千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4aadcdb051c4_37 := inBand 100000 500000
theorem rule_4aadcdb051c4_37 (fen : Nat) :
    check_4aadcdb051c4_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4aadcdb051c4_37 99999, check_4aadcdb051c4_37 100000, check_4aadcdb051c4_37 500000, check_4aadcdb051c4_37 500001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第三十九条　违反本条例第十九条第一款规定，在道路、广场等户外公共场所悬挂、张贴、涂写、刻画、散发广告品影响市容环境卫生的，责令改正，处二百元以上一千元以下罚款。
违反本条例第十九条第二款、第三款规定的，责令限期改正，对单位处警告或者二百元以上一千元以下罚款；对个人处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4aadcdb051c4_39 := inBand 5000 20000
theorem rule_4aadcdb051c4_39 (fen : Nat) :
    check_4aadcdb051c4_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4aadcdb051c4_39 4999, check_4aadcdb051c4_39 5000, check_4aadcdb051c4_39 20000, check_4aadcdb051c4_39 20001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第四十条　违反本条例第二十一条第二款规定，在主要街道和重点区域的公共场所上空新建架空管线设施的，责令限期改正；逾期不改正的，对单位处二千元以上一万元以下罚款；对个人处一百元以上五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_4aadcdb051c4_40 := inBand 200000 1000000
theorem rule_4aadcdb051c4_40 (fen : Nat) :
    check_4aadcdb051c4_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4aadcdb051c4_40 199999, check_4aadcdb051c4_40 200000, check_4aadcdb051c4_40 1000000, check_4aadcdb051c4_40 1000001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第四十一条　违反本条例第二十四条第一项、第三项规定的，责令改正，可以处警告或者二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_4aadcdb051c4_41 := inBand 2000 10000
theorem rule_4aadcdb051c4_41 (fen : Nat) :
    check_4aadcdb051c4_41 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_4aadcdb051c4_41 1999, check_4aadcdb051c4_41 2000, check_4aadcdb051c4_41 10000, check_4aadcdb051c4_41 10001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第四十三条　违反本条例第二十六条规定，污染、损毁路面和公共设施的，责令纠正违法行为，采取补救措施，可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_4aadcdb051c4_43 := inBand 20000 100000
theorem rule_4aadcdb051c4_43 (fen : Nat) :
    check_4aadcdb051c4_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4aadcdb051c4_43 19999, check_4aadcdb051c4_43 20000, check_4aadcdb051c4_43 100000, check_4aadcdb051c4_43 100001) =
    (false, true, true, false) := by decide

/- 《怀化市平安建设源头治理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570
原文
第八条　本规定自2024年10月1日起施行。
施行日 · 「本规定自2024年10月1日起施行。」
-/
def check_a5249065f86b_8 := reached 20241001
theorem rule_a5249065f86b_8 (d : Nat) (h : check_a5249065f86b_8 d) (later : Nat) (le : d ≤ later) :
    check_a5249065f86b_8 later := reached_later h le
example : ¬ check_a5249065f86b_8 20240930 ∧ check_a5249065f86b_8 20241001 := by
  unfold check_a5249065f86b_8 reached
  decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第二十七条　施工单位违反本条例第十条、第十一条、第十二条第一款、第十四条扬尘污染防治规定的，由城市管理或者交通运输主管部门按照职责分工责令改正，处二万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_0abd37a36a3b_27 := inBand 2000000 10000000
theorem rule_0abd37a36a3b_27 (fen : Nat) :
    check_0abd37a36a3b_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0abd37a36a3b_27 1999999, check_0abd37a36a3b_27 2000000, check_0abd37a36a3b_27 10000000, check_0abd37a36a3b_27 10000001) =
    (false, true, true, false) := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第二十九条　违反本条例第十七条扬尘污染防治规定的，城市规划区内由城市管理主管部门责令改正，处四千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。城市规划区外，由交通运输主管部门进行处罚。
罚款区间 · 「四千元以上二万元以下的罚款」
-/
def check_0abd37a36a3b_29 := inBand 400000 2000000
theorem rule_0abd37a36a3b_29 (fen : Nat) :
    check_0abd37a36a3b_29 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_0abd37a36a3b_29 399999, check_0abd37a36a3b_29 400000, check_0abd37a36a3b_29 2000000, check_0abd37a36a3b_29 2000001) =
    (false, true, true, false) := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第三十条　违反本条例第十八条扬尘污染防治规定的，由生态环境主管部门责令改正，处四千元以上二万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
违反本条例第十九条、第二十条扬尘污染防治规定的，由生态环境主管部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「四千元以上二万元以下的罚款」
-/
def check_0abd37a36a3b_30 := inBand 400000 2000000
theorem rule_0abd37a36a3b_30 (fen : Nat) :
    check_0abd37a36a3b_30 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_0abd37a36a3b_30 399999, check_0abd37a36a3b_30 400000, check_0abd37a36a3b_30 2000000, check_0abd37a36a3b_30 2000001) =
    (false, true, true, false) := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第三十一条　违反本条例第二十一条第二款扬尘污染防治规定的，由城市管理主管部门责令改正，处二万元以上十万元以下罚款；拒不改正的，依法予以取缔。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0abd37a36a3b_31 := inBand 2000000 10000000
theorem rule_0abd37a36a3b_31 (fen : Nat) :
    check_0abd37a36a3b_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0abd37a36a3b_31 1999999, check_0abd37a36a3b_31 2000000, check_0abd37a36a3b_31 10000000, check_0abd37a36a3b_31 10000001) =
    (false, true, true, false) := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第三十二条　负有扬尘污染防治监督管理职责的部门、具有扬尘污染防治义务的单位及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）公路、城市道路或者露天公共场所清扫保洁未达到规定标准，造成严重扬尘污染的；
（二）对扬尘污染违法信息未录入市场主体信用信息公示系统的；
（三）未建立并公布扬尘污染防治举报、投诉方式，或者对举报、投诉不及时处理的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「负有扬尘污染防治监督管理职责的部门、具有扬尘污染防治义务的单位及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0abd37a36a3b_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0abd37a36a3b_32 (x1 x2 x3 x4 : Bool) :
    check_0abd37a36a3b_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0abd37a36a3b_32, and_assoc]
example : (check_0abd37a36a3b_32 false false false false, check_0abd37a36a3b_32 false false false true, check_0abd37a36a3b_32 true false false false) =
    (false, true, true) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第十四条　有下列情形之一的，不得设置道路停车泊位：
（一）有碍市容或者占用消防通道、盲道的；
（二）已建成能够提供充足停车泊位的停车场服务半径三百米以内的；
（三）学校出入口和公交站点附近五十米范围内；
（四）道路交叉口和城市微循环道路；
（五）其他不宜设置的情形。
任一情形 · 「有下列情形之一的，不得设置道路停车泊位：」
-/
def check_30470bf9a6cb_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_30470bf9a6cb_14 (x1 x2 x3 x4 x5 : Bool) :
    check_30470bf9a6cb_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_30470bf9a6cb_14, and_assoc]
example : (check_30470bf9a6cb_14 false false false false false, check_30470bf9a6cb_14 false false false false true, check_30470bf9a6cb_14 true false false false false) =
    (false, true, true) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第二十一条　公安机关交通管理和城市管理主管部门对施划的道路停车泊位应当定期组织评估，根据评估结果进行调整。
有下列情形之一的，应当予以撤除：
（一）影响车辆、行人正常通行的；
（二）周边停车设施能够满足停车需求的；
（三）因城市基础设施建设或者其他公共项目建设需要的；
（四）其他需要撤除的情形。
任一情形 · 「有下列情形之一的，应当予以撤除：」
-/
def check_30470bf9a6cb_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_30470bf9a6cb_21 (x1 x2 x3 x4 : Bool) :
    check_30470bf9a6cb_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_30470bf9a6cb_21, and_assoc]
example : (check_30470bf9a6cb_21 false false false false, check_30470bf9a6cb_21 false false false true, check_30470bf9a6cb_21 true false false false) =
    (false, true, true) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第二十五条　任何单位和个人不得有下列行为：
（一）擅自在道路和其他公共区域内设置地桩、地锁、石墩等固定或者可移动障碍物阻碍机动车停放和通行；
（二）擅自设置、撤除道路停车泊位；
（三）破坏停车设施。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_30470bf9a6cb_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_30470bf9a6cb_25 (x1 x2 x3 : Bool) :
    check_30470bf9a6cb_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_30470bf9a6cb_25, and_assoc]
example : (check_30470bf9a6cb_25 false false false, check_30470bf9a6cb_25 false false true, check_30470bf9a6cb_25 true false false) =
    (false, true, true) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第二十六条　任何单位和个人不得将废弃机动车在城市道路、广场、公共停车场等公共场所停放。在公共场所停放的机动车有下列情形之一的，公安机关交通管理部门或者城市管理主管部门应当及时拖移，并告知当事人停放地点：
（一）零部件残缺失去驾驶功能的；
（二）经认定为报废的；
（三）其他可认定为废弃机动车的情形。
任一情形 · 「在公共场所停放的机动车有下列情形之一的，公安机关交通管理部门或者城市管理主管部门应当及时拖移，并告知当事人停放地点：」
-/
def check_30470bf9a6cb_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_30470bf9a6cb_26 (x1 x2 x3 : Bool) :
    check_30470bf9a6cb_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_30470bf9a6cb_26, and_assoc]
example : (check_30470bf9a6cb_26 false false false, check_30470bf9a6cb_26 false false true, check_30470bf9a6cb_26 true false false) =
    (false, true, true) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第二十八条　建设单位违反本条例第九条第二款规定，将主体工程单独交付使用的，由城市管理主管部门责令限期改正；逾期未改正的，处二万元以上十万元以下的罚款。物业服务企业违反本条例第九条第二款规定，承接单独交付的主体工程前期物业服务的，由城市管理主管部门处六千元以上三万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_30470bf9a6cb_28 := inBand 2000000 10000000
theorem rule_30470bf9a6cb_28 (fen : Nat) :
    check_30470bf9a6cb_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_30470bf9a6cb_28 1999999, check_30470bf9a6cb_28 2000000, check_30470bf9a6cb_28 10000000, check_30470bf9a6cb_28 10000001) =
    (false, true, true, false) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第二十九条　经营性停车场管理者违反本条例第十七条第一项至第五项规定的，由公安机关交通管理部门责令限期改正；逾期未改正的，处五百元以上一千元以下的罚款。但是，未标明收费标准和免费情形的，由市场监督管理部门依照《中华人民共和国价格法》关于明码标价的规定处罚。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_30470bf9a6cb_29 := inBand 50000 100000
theorem rule_30470bf9a6cb_29 (fen : Nat) :
    check_30470bf9a6cb_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_30470bf9a6cb_29 49999, check_30470bf9a6cb_29 50000, check_30470bf9a6cb_29 100000, check_30470bf9a6cb_29 100001) =
    (false, true, true, false) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第三十二条　违反本条例第二十五条规定的，按下列规定处理：
（一）擅自设置固定或者可移动障碍物阻碍机动车停放和通行的，由公安机关交通管理部门和城市管理主管部门，依照管理权限，责令限期改正，对单位可以处一千元以上五千元以下的罚款；对个人可以处五百元以上三千元以下的罚款；
（二）擅自设置、撤除道路停车泊位的，由公安机关交通管理部门和城市管理主管部门，依照管理权限，责令限期改正；拒不改正的，处每车位五百元以上一千元以下的罚款；
（三）破坏停车设施的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_30470bf9a6cb_32 := inBand 100000 500000
theorem rule_30470bf9a6cb_32 (fen : Nat) :
    check_30470bf9a6cb_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_30470bf9a6cb_32 99999, check_30470bf9a6cb_32 100000, check_30470bf9a6cb_32 500000, check_30470bf9a6cb_32 500001) =
    (false, true, true, false) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第三十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_30470bf9a6cb_35 := reached 20220101
theorem rule_30470bf9a6cb_35 (d : Nat) (h : check_30470bf9a6cb_35 d) (later : Nat) (le : d ≤ later) :
    check_30470bf9a6cb_35 later := reached_later h le
example : ¬ check_30470bf9a6cb_35 20211231 ∧ check_30470bf9a6cb_35 20220101 := by
  unfold check_30470bf9a6cb_35 reached
  decide

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文
第二十二条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_b4ed4de3f226_22 := reached 20200701
theorem rule_b4ed4de3f226_22 (d : Nat) (h : check_b4ed4de3f226_22 d) (later : Nat) (le : d ≤ later) :
    check_b4ed4de3f226_22 later := reached_later h le
example : ¬ check_b4ed4de3f226_22 20200630 ∧ check_b4ed4de3f226_22 20200701 := by
  unfold check_b4ed4de3f226_22 reached
  decide

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文
第十六条　违反本规定第八条第一款规定的，按照《中华人民共和国农产品质量安全法》关于使用国家禁止使用的农业投入品或者其他有毒有害物质的规定处罚。
违反本规定第八条第二款规定的，由市、县（市、区）人民政府农业农村主管部门责令停止违法行为，没收用于违法行为的工具、原料等物品，并处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_a863abc8dabb_16 := inBand 10000000 20000000
theorem rule_a863abc8dabb_16 (fen : Nat) :
    check_a863abc8dabb_16 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a863abc8dabb_16 9999999, check_a863abc8dabb_16 10000000, check_a863abc8dabb_16 20000000, check_a863abc8dabb_16 20000001) =
    (false, true, true, false) := by decide

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文
第十八条　本规定自2026年3月1日起施行。
施行日 · 「本规定自2026年3月1日起施行。」
-/
def check_a863abc8dabb_18 := reached 20260301
theorem rule_a863abc8dabb_18 (d : Nat) (h : check_a863abc8dabb_18 d) (later : Nat) (le : d ≤ later) :
    check_a863abc8dabb_18 later := reached_later h le
example : ¬ check_a863abc8dabb_18 20260228 ∧ check_a863abc8dabb_18 20260301 := by
  unfold check_a863abc8dabb_18 reached
  decide

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文
第十二条　本规定自2025年10月1日起施行。
施行日 · 「本规定自2025年10月1日起施行。」
-/
def check_632cbe3493c1_12 := reached 20251001
theorem rule_632cbe3493c1_12 (d : Nat) (h : check_632cbe3493c1_12 d) (later : Nat) (le : d ≤ later) :
    check_632cbe3493c1_12 later := reached_later h le
example : ¬ check_632cbe3493c1_12 20250930 ∧ check_632cbe3493c1_12 20251001 := by
  unfold check_632cbe3493c1_12 reached
  decide

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
原文
第十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_fc8c8d485acb_12 := reached 20240301
theorem rule_fc8c8d485acb_12 (d : Nat) (h : check_fc8c8d485acb_12 d) (later : Nat) (le : d ≤ later) :
    check_fc8c8d485acb_12 later := reached_later h le
example : ¬ check_fc8c8d485acb_12 20240229 ∧ check_fc8c8d485acb_12 20240301 := by
  unfold check_fc8c8d485acb_12 reached
  decide

end LocalLaw.Supplement
