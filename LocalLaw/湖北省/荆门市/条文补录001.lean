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

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第四十九条　常务委员会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布，并在公布之日起七日内，将有关备案材料送省人民代表大会常务委员会。
日数余量 · 「自通过之日起十五日内」
-/
def check_fcaf3647d60e_49 := remaining .day 15
theorem rule_fcaf3647d60e_49 (used : Nat) :
    (∃ r : Int, check_fcaf3647d60e_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fcaf3647d60e_49 .day 14, check_fcaf3647d60e_49 .day 15, check_fcaf3647d60e_49 .day 16, check_fcaf3647d60e_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第五十三条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。常务委员会的地方性法规解释作出后，应当自公布之日起七日内报省人民代表大会常务委员会备案。地方性法规解释的公布适用本条例第五章有关规定。
日数余量 · 「自公布之日起七日内」
-/
def check_fcaf3647d60e_53 := remaining .day 7
theorem rule_fcaf3647d60e_53 (used : Nat) :
    (∃ r : Int, check_fcaf3647d60e_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fcaf3647d60e_53 .day 6, check_fcaf3647d60e_53 .day 7, check_fcaf3647d60e_53 .day 8, check_fcaf3647d60e_53 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第五十七条　常务委员会报请省人民代表大会常务委员会批准地方性法规，应当提供地方性法规文本、说明和必要的参阅资料。
地方性法规经批准后，常务委员会发布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期；经过修改的地方性法规，应当依次载明修改机关、修改日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的地方性法规，从公布到施行的日期，一般不得少于六十日。
地方性法规经批准后，该地方性法规文本以及发布的公告、草案的说明、修改情况的说明等，应当及时在常务委员会公报上刊登，在荆门人大网公布，并于十五日内在《荆门日报》上刊登。
在常务委员会公报上刊登的地方性法规文本为标准文本。
日数余量 · 「十五日内」
-/
def check_fcaf3647d60e_57 := remaining .day 15
theorem rule_fcaf3647d60e_57 (used : Nat) :
    (∃ r : Int, check_fcaf3647d60e_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fcaf3647d60e_57 .day 14, check_fcaf3647d60e_57 .day 15, check_fcaf3647d60e_57 .day 16, check_fcaf3647d60e_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第六十三条　市人民代表大会及其常务委员会制定的地方性法规应当自公布之日起十五日内由常务委员会报省人民代表大会常务委员会，通过省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「自公布之日起十五日内」
-/
def check_fcaf3647d60e_63 := remaining .day 15
theorem rule_fcaf3647d60e_63 (used : Nat) :
    (∃ r : Int, check_fcaf3647d60e_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fcaf3647d60e_63 .day 14, check_fcaf3647d60e_63 .day 15, check_fcaf3647d60e_63 .day 16, check_fcaf3647d60e_63 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文
第四十一条　违反本条例第二十九条第一款规定，未及时收集、贮存、清运畜禽养殖废弃物，导致畜禽养殖废弃物渗出、泄漏的，由市生态环境部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
违反本条例第二十九条第二款规定，未经无害化处理直接向环境排放畜禽养殖废弃物，或者排放畜禽养殖废弃物不符合有关排放标准的，由市生态环境部门责令停止违法行为，限期采取措施消除污染，并可以处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_ac4e1145cbad_41 := inBand 200000 1000000
theorem rule_ac4e1145cbad_41 (fen : Nat) :
    check_ac4e1145cbad_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ac4e1145cbad_41 199999, check_ac4e1145cbad_41 200000, check_ac4e1145cbad_41 1000000, check_ac4e1145cbad_41 1000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文
第八条　工程施工单位应当在施工现场配备建筑垃圾管理人员，按照下列规定处理建筑垃圾：
（一）按照规定编制并实施建筑垃圾处理方案。建筑垃圾处理方案包括建筑垃圾的产生地点、总量、类型、分类处理方式、运输单位、运输车辆、运输路线、运输时间等内容。
（二）在开工五日前将建筑垃圾处理方案向工程所在地县级城市管理主管部门或者其派驻机构备案。
（三）法律、法规规定的其他要求。
建设单位或者个人已经按照前款规定处置建筑垃圾的，工程施工单位可以不重复履行前款义务。
县级城市管理主管部门或者其派驻机构收到建筑垃圾分类处置方案后，应当在五日内安排工作人员现场核查、指导。
日数余量 · 「五日内」
-/
def check_7d02ce5c07da_8 := remaining .day 5
theorem rule_7d02ce5c07da_8 (used : Nat) :
    (∃ r : Int, check_7d02ce5c07da_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7d02ce5c07da_8 .day 4, check_7d02ce5c07da_8 .day 5, check_7d02ce5c07da_8 .day 6, check_7d02ce5c07da_8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文
第九条　在城市道路进行管线铺设、道路开挖、管道清污等作业的，应当在施工完成后二十四小时内将建筑垃圾分类处理完毕。
拆除作业产生建筑垃圾的，应当当日分类处理完毕；当日不能处理完毕的，应当设置安全警示标识，采取防尘、防渗、防滑坡等措施，在拆除作业全部完成后三十日内分类处理完毕。
因抢险、救灾等特殊情况产生建筑垃圾的，应当在抢险救灾的同时报告所在地县级城市管理主管部门。县级城市管理主管部门应当安排工作人员现场监管，督促及时分类处理建筑垃圾。
日数余量 · 「三十日内」
-/
def check_7d02ce5c07da_9 := remaining .day 30
theorem rule_7d02ce5c07da_9 (used : Nat) :
    (∃ r : Int, check_7d02ce5c07da_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7d02ce5c07da_9 .day 29, check_7d02ce5c07da_9 .day 30, check_7d02ce5c07da_9 .day 31, check_7d02ce5c07da_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文
第二十三条　违反本条例第十一条规定，建筑垃圾运输单位有下列行为之一的，由县级以上城市管理主管部门按照以下规定处罚：
（一）未随车携带县级城市管理主管部门配发的建筑垃圾运输车辆标识的，每车次处二百元罚款；
（二）未按照建筑垃圾分类标准分类运输建筑垃圾的，每车次处一千元罚款；
（三）未按照规定配备装卸记录仪和汽车行驶记录仪，或者已经配备但未正常使用的，每车次处一千元罚款。
任一情形 · 「违反本条例第十一条规定，建筑垃圾运输单位有下列行为之一的，由县级以上城市管理主管部门按照以下规定处罚：」
-/
def check_7d02ce5c07da_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7d02ce5c07da_23 (x1 x2 x3 : Bool) :
    check_7d02ce5c07da_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7d02ce5c07da_23, and_assoc]
example : (check_7d02ce5c07da_23 false false false, check_7d02ce5c07da_23 false false true, check_7d02ce5c07da_23 true false false) =
    (false, true, true) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文
第二十四条　违反本条例第十二条第四款规定，未经同意设立建筑垃圾处理场的，由县级以上城市管理主管部门责令改正，没收违法所得，并对单位处五千元以上一万元以下罚款，对个人处一千元以上三千元以下罚款。
违反本条例第十三条规定，未遵守建筑垃圾处理场管理规定的，由县级以上城市管理主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
违反本条例第十四条第一款规定，未经同意关闭建筑垃圾处理场或者拒绝受纳本行政区域的建筑垃圾的，由县级以上城市管理主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_7d02ce5c07da_24 := inBand 500000 1000000
theorem rule_7d02ce5c07da_24 (fen : Nat) :
    check_7d02ce5c07da_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7d02ce5c07da_24 499999, check_7d02ce5c07da_24 500000, check_7d02ce5c07da_24 1000000, check_7d02ce5c07da_24 1000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文
第二十六条　违反本条例第十七条第一款规定，物业服务企业未设置装饰装修垃圾临时堆放点，或者未按照要求交运装饰装修垃圾的，由县级以上城市管理主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反本条例第十七条第二款规定，未袋装收集并投放至装饰装修垃圾临时堆放点的，由县级以上城市管理主管部门责令改正，并处一百元以上一千元以下罚款。
违反本条例第十七条第三款规定，单位装饰装修房屋不按照要求交运装饰装修垃圾的，由县级以上城市管理主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7d02ce5c07da_26 := inBand 10000 100000
theorem rule_7d02ce5c07da_26 (fen : Nat) :
    check_7d02ce5c07da_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7d02ce5c07da_26 9999, check_7d02ce5c07da_26 10000, check_7d02ce5c07da_26 100000, check_7d02ce5c07da_26 100001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第二十五条　禁止下列影响市容环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱倒污水，乱扔果皮、纸屑、烟蒂、塑料袋、宣传单等废弃物；
（三）在树木、地面、建筑物、构筑物或者其他公共设施上刻画、涂写、张贴；
（四）在河道、渠道管理范围内和城市道路等公共场所清洗车辆；
（五）法律、法规规定的其他影响市容环境卫生的行为。
禁止行为 · 「禁止下列影响市容环境卫生的行为：」
-/
def check_0369012b6af4_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0369012b6af4_25 (x1 x2 x3 x4 x5 : Bool) :
    check_0369012b6af4_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0369012b6af4_25, and_assoc]
example : (check_0369012b6af4_25 false false false false false, check_0369012b6af4_25 false false false false true, check_0369012b6af4_25 true false false false false) =
    (false, true, true) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第四十三条　城市管理主管部门和相关主管部门之间应当建立健全信息共享机制，互相通报行政许可、行政强制和行政处罚等有关行政管理信息。
城市管理主管部门调查取证时，需要相关主管部门认定违法行为，就专业、技术等问题作出解释或者提供专业意见的，应当出具协助通知书。相关主管部门应当自收到协助通知书之日起五个工作日内出具书面决定或者意见；情况复杂需要延期的，不得超过十五个工作日。
工作日数余量 · 「自收到协助通知书之日起五个工作日内」
-/
def check_0369012b6af4_43 := remaining .workday 5
theorem rule_0369012b6af4_43 (used : Nat) :
    (∃ r : Int, check_0369012b6af4_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0369012b6af4_43 .workday 4, check_0369012b6af4_43 .workday 5, check_0369012b6af4_43 .workday 6, check_0369012b6af4_43 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第五十七条　违反本条例第十三条第三款规定，擅自设置道闸、路桩、地锁、隔离墩等设施，侵占城市道路的，由城市管理主管部门责令限期改正，可以处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0369012b6af4_57 := inBand 200000 2000000
theorem rule_0369012b6af4_57 (fen : Nat) :
    check_0369012b6af4_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0369012b6af4_57 199999, check_0369012b6af4_57 200000, check_0369012b6af4_57 2000000, check_0369012b6af4_57 2000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第五十八条　违反本条例第十六条规定，由城市管理主管部门按照下列规定予以处罚：
（一）未经批准占用、毁损城市绿地或者改变城市绿化规划用地性质的，责令改正；拒不改正的，处以每平方米一百五十元以上四百元以下罚款；造成损失的，应当依法承担赔偿责任。
（二）在城市公园绿地内开设商业服务摊点，违反公园绿地管理规定的，给予警告，可以并处二百元以上两千元以下罚款；情节严重的，可以依法提请市场监督管理部门吊销营业执照。
（三）在城市公园绿地内种植蔬菜、晾晒物品的，责令改正，可以处五十元以上五百元以下罚款；造成损失的，应当依法承担赔偿责任。
（四）在城市公园绿地内堆放杂物的，责令改正，可以处五百元以上三千元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「一百五十元以上四百元以下罚款」
-/
def check_0369012b6af4_58 := inBand 15000 40000
theorem rule_0369012b6af4_58 (fen : Nat) :
    check_0369012b6af4_58 fen = true ↔ 15000 ≤ fen ∧ fen - 15000 ≤ 25000 :=
  offset_iff 15000 40000 fen (by decide)
example : (check_0369012b6af4_58 14999, check_0369012b6af4_58 15000, check_0369012b6af4_58 40000, check_0369012b6af4_58 40001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第五十九条　违反本条例第二十条第二款规定，户外广告内容中公益宣传内容所占面积或者时间比例未达到百分之五的，由市场监督管理部门责令改正，处一千元以下罚款；拒不改正的，责令其停止发布广告。
违反本条例第二十条第三款规定，由城市管理主管部门按照下列规定予以处罚：
（一）未经批准设置大型户外广告的，责令限期拆除，可以处一千元以上五千元以下罚款；逾期不拆除的，申请人民法院强制执行。
（二）设置移动式灯箱广告牌、悬挂影响城市容貌或者公共安全的横幅、条幅的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0369012b6af4_59 := inBand 100000 500000
theorem rule_0369012b6af4_59 (fen : Nat) :
    check_0369012b6af4_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0369012b6af4_59 99999, check_0369012b6af4_59 100000, check_0369012b6af4_59 500000, check_0369012b6af4_59 500001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十条　违反本条例第二十二条第一款规定，有下列行为之一的，由城市管理主管部门责令改正；拒不改正的，处一百元以上五百元以下罚款：
（一）在城市道路和步行街、商业集中区等重点街区组织商业游行、散发宣传品、兜售物品；
（二）在城市道路两侧临街门店前搭建不符合城市容貌标准的移动式遮阳篷、遮雨篷等设施；
违反本条例第二十二条第一款第三项规定，在禁止区域设置废旧物品回收站点的，由市场监督管理部门责令停业，并处二万元以上十万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_0369012b6af4_60 := inBand 10000 50000
theorem rule_0369012b6af4_60 (fen : Nat) :
    check_0369012b6af4_60 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0369012b6af4_60 9999, check_0369012b6af4_60 10000, check_0369012b6af4_60 50000, check_0369012b6af4_60 50001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十三条　违反本条例第二十五条第一项、第三项规定，影响市容环境卫生的，由城市管理主管部门责令予以清理或者清除，可以处警告或者一百元以上二百元以下罚款。
违反本条例第二十五条第四项规定清洗车辆的，由城市管理主管部门责令改正，可以处五百元以上三千元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_0369012b6af4_63 := inBand 10000 20000
theorem rule_0369012b6af4_63 (fen : Nat) :
    check_0369012b6af4_63 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0369012b6af4_63 9999, check_0369012b6af4_63 10000, check_0369012b6af4_63 20000, check_0369012b6af4_63 20001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十四条　违反本条例第二十八条规定，工程建设施工单位有下列行为之一的，由住房和城乡建设主管部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）未按规定设置硬质密闭围挡；
（二）未硬化出入口通道、修建洗车平台、清洗驶离工地车辆；
（三）未采取密闭或者喷淋等方式装卸物料，防止扬尘污染；
（四）拆迁、爆破等工程作业，未采取洒水喷湿等措施防止产生扬尘。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0369012b6af4_64 := inBand 2000000 10000000
theorem rule_0369012b6af4_64 (fen : Nat) :
    check_0369012b6af4_64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0369012b6af4_64 1999999, check_0369012b6af4_64 2000000, check_0369012b6af4_64 10000000, check_0369012b6af4_64 10000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十五条　违反本条例第二十九条规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由城市管理主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0369012b6af4_65 := inBand 200000 2000000
theorem rule_0369012b6af4_65 (fen : Nat) :
    check_0369012b6af4_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0369012b6af4_65 199999, check_0369012b6af4_65 200000, check_0369012b6af4_65 2000000, check_0369012b6af4_65 2000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十六条　违反本条例第三十条第一款、第二款规定，超过噪声排放标准排放社会生活噪声的，由城市管理主管部门责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款，并可以报经县级以上人民政府批准，责令停业。
违反本条例第三十条第三款规定，在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传，或者未对商业经营活动中产生的其他噪声采取有效措施造成噪声污染的，由公安机关责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款，并可以报经县级以上人民政府批准，责令停业。
违反本条例第三十条第四款规定，在街道、广场、公园等公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以并处二百元以上一千元以下罚款，对单位可以并处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_0369012b6af4_66 := inBand 20000 100000
theorem rule_0369012b6af4_66 (fen : Nat) :
    check_0369012b6af4_66 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0369012b6af4_66 19999, check_0369012b6af4_66 20000, check_0369012b6af4_66 100000, check_0369012b6af4_66 100001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十七条　违反本条例第三十一条规定，未依法取得住房和城乡建设主管部门出具的连续施工作业证明，在噪声敏感建筑物集中区域夜间进行产生噪声的建筑施工作业的，由工程所在地城市管理主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，可以责令暂停施工。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0369012b6af4_67 := inBand 1000000 10000000
theorem rule_0369012b6af4_67 (fen : Nat) :
    check_0369012b6af4_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0369012b6af4_67 999999, check_0369012b6af4_67 1000000, check_0369012b6af4_67 10000000, check_0369012b6af4_67 10000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十八条　违反本条例第三十三条规定的，由城市管理主管部门按照以下规定予以处罚：
（一）排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
（二）在县级人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0369012b6af4_68 := inBand 500000 5000000
theorem rule_0369012b6af4_68 (fen : Nat) :
    check_0369012b6af4_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0369012b6af4_68 499999, check_0369012b6af4_68 500000, check_0369012b6af4_68 5000000, check_0369012b6af4_68 5000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第六十九条　违反本条例第三十四条规定的，按照以下规定予以处罚：
（一）携带犬只外出未束犬绳或者进入禁止区域的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只。
（二）饲养犬只影响公共环境卫生的，由城市管理主管部门责令改正；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_0369012b6af4_69 := inBand 50000 100000
theorem rule_0369012b6af4_69 (fen : Nat) :
    check_0369012b6af4_69 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_0369012b6af4_69 49999, check_0369012b6af4_69 50000, check_0369012b6af4_69 100000, check_0369012b6af4_69 100001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第七十一条　违反本条例第三十七条第二款规定，从事载客营运的，由交通运输主管部门给予警告，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_0369012b6af4_71 := inBand 20000 100000
theorem rule_0369012b6af4_71 (fen : Nat) :
    check_0369012b6af4_71 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0369012b6af4_71 19999, check_0369012b6af4_71 20000, check_0369012b6af4_71 100000, check_0369012b6af4_71 100001) =
    (false, true, true, false) := by decide

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文
第三十三条　本办法自2022年5月1日起施行。
施行日 · 「本办法自2022年5月1日起施行。」
-/
def check_06aadd6bd363_33 := reached 20220501
theorem rule_06aadd6bd363_33 (d : Nat) (h : check_06aadd6bd363_33 d) (later : Nat) (le : d ≤ later) :
    check_06aadd6bd363_33 later := reached_later h le
example : ¬ check_06aadd6bd363_33 20220430 ∧ check_06aadd6bd363_33 20220501 := by
  unfold check_06aadd6bd363_33 reached
  decide

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文
第二十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_7f8ef39a9961_29 := reached 20230101
theorem rule_7f8ef39a9961_29 (d : Nat) (h : check_7f8ef39a9961_29 d) (later : Nat) (le : d ≤ later) :
    check_7f8ef39a9961_29 later := reached_later h le
example : ¬ check_7f8ef39a9961_29 20221231 ∧ check_7f8ef39a9961_29 20230101 := by
  unfold check_7f8ef39a9961_29 reached
  decide

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文
第四十八条　违反本条例第十二条第三项规定，在法律、法规禁止吸烟的场所或者区域内吸烟的，由县级以上人民政府确定的监督管理部门责令改正，可以处五十元罚款；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9d27e3a0d5f8_48 := inBand 20000 50000
theorem rule_9d27e3a0d5f8_48 (fen : Nat) :
    check_9d27e3a0d5f8_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9d27e3a0d5f8_48 19999, check_9d27e3a0d5f8_48 20000, check_9d27e3a0d5f8_48 50000, check_9d27e3a0d5f8_48 50001) =
    (false, true, true, false) := by decide

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文
第五十四条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_9d27e3a0d5f8_54 := reached 20220301
theorem rule_9d27e3a0d5f8_54 (d : Nat) (h : check_9d27e3a0d5f8_54 d) (later : Nat) (le : d ≤ later) :
    check_9d27e3a0d5f8_54 later := reached_later h le
example : ¬ check_9d27e3a0d5f8_54 20220228 ∧ check_9d27e3a0d5f8_54 20220301 := by
  unfold check_9d27e3a0d5f8_54 reached
  decide

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文
第十一条　县级人民政府住房主管部门应当在收到申请之日起十个工作日内，组织乡镇人民政府或者街道办事处，规划、城市管理、消防救援等相关部门及电力、燃气、水务、通信等相关单位开展现场踏勘，就既有住宅加装电梯的可行性、安全性出具初步审查意见。加装电梯不具备可行性、安全性的，县级人民政府住房主管部门应当及时向加装主体说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_4f107cc1857d_11 := remaining .workday 10
theorem rule_4f107cc1857d_11 (used : Nat) :
    (∃ r : Int, check_4f107cc1857d_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4f107cc1857d_11 .workday 9, check_4f107cc1857d_11 .workday 10, check_4f107cc1857d_11 .workday 11, check_4f107cc1857d_11 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文
第十七条　县级人民政府住房主管部门应当在收到村民委员会或者居民委员会提交的资料之日起十个工作日内，组织规划、城乡建设、市场监督管理、城市管理等相关部门，按照有关规定进行联合审查，出具联合审查意见。
联合审查未通过的，县级人民政府住房主管部门应当说明理由，并告知加装主体依法享有的权利和救济途径。
工作日数余量 · 「十个工作日内」
-/
def check_4f107cc1857d_17 := remaining .workday 10
theorem rule_4f107cc1857d_17 (used : Nat) :
    (∃ r : Int, check_4f107cc1857d_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4f107cc1857d_17 .workday 9, check_4f107cc1857d_17 .workday 10, check_4f107cc1857d_17 .workday 11, check_4f107cc1857d_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文
第三十三条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_4f107cc1857d_33 := reached 20251101
theorem rule_4f107cc1857d_33 (d : Nat) (h : check_4f107cc1857d_33 d) (later : Nat) (le : d ≤ later) :
    check_4f107cc1857d_33 later := reached_later h le
example : ¬ check_4f107cc1857d_33 20251031 ∧ check_4f107cc1857d_33 20251101 := by
  unfold check_4f107cc1857d_33 reached
  decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文
第六条　任何单位和个人对民用建筑装饰装修活动中的违法行为，有权投诉、举报。
住房和城乡建设主管部门应当建立投诉、举报处理机制，受理对民用建筑装饰装修违法行为的投诉、举报。住房和城乡建设主管部门接到投诉、举报后，应当及时调查处理，并在七日内予以回复；对属于相关主管部门职责范围的，应当在二日内转交相关主管部门处理。相关主管部门应当及时调查处理，并在五日内回复投诉人、举报人。
日数余量 · 「七日内」
-/
def check_b688ea95188a_6 := remaining .day 7
theorem rule_b688ea95188a_6 (used : Nat) :
    (∃ r : Int, check_b688ea95188a_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b688ea95188a_6 .day 6, check_b688ea95188a_6 .day 7, check_b688ea95188a_6 .day 8, check_b688ea95188a_6 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文
第二十七条　违反本条例第九条规定，装饰装修人对未经安全鉴定、未解除危险或者不能够解除危险的民用建筑进行装饰装修的，由城市管理主管部门责令改正，并对个人处二千元以上一万元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b688ea95188a_27 := inBand 200000 1000000
theorem rule_b688ea95188a_27 (fen : Nat) :
    check_b688ea95188a_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b688ea95188a_27 199999, check_b688ea95188a_27 200000, check_b688ea95188a_27 1000000, check_b688ea95188a_27 1000001) =
    (false, true, true, false) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文
第二十九条　违反本条例第十五条规定，实施可能导致渗漏的住宅装饰装修活动的，由城市管理主管部门责令改正，并对装饰装修人处五百元以上一千元以下罚款，对装饰装修企业处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b688ea95188a_29 := inBand 50000 100000
theorem rule_b688ea95188a_29 (fen : Nat) :
    check_b688ea95188a_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b688ea95188a_29 49999, check_b688ea95188a_29 50000, check_b688ea95188a_29 100000, check_b688ea95188a_29 100001) =
    (false, true, true, false) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文
第三十条　违反本条例第十六条规定，装饰装修人未登记进行住宅装饰装修活动的，由城市管理主管部门责令改正，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b688ea95188a_30 := inBand 50000 100000
theorem rule_b688ea95188a_30 (fen : Nat) :
    check_b688ea95188a_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b688ea95188a_30 49999, check_b688ea95188a_30 50000, check_b688ea95188a_30 100000, check_b688ea95188a_30 100001) =
    (false, true, true, false) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文
第三十一条　违反本条例第二十条规定，在禁止时间内进行产生噪声污染的住宅装饰装修活动，或者在其他时间进行住宅装饰装修活动未采取有效措施造成噪声污染的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b688ea95188a_31 := inBand 20000 100000
theorem rule_b688ea95188a_31 (fen : Nat) :
    check_b688ea95188a_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b688ea95188a_31 19999, check_b688ea95188a_31 20000, check_b688ea95188a_31 100000, check_b688ea95188a_31 100001) =
    (false, true, true, false) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文
第三十二条　违反本条例第二十一条第一款规定，房地产开发企业未向买受人提供装饰装修工程竣工图、室内环境质量检测报告的，由城市管理主管部门责令限期改正；逾期不改正的，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_b688ea95188a_32 := inBand 1000000 2000000
theorem rule_b688ea95188a_32 (fen : Nat) :
    check_b688ea95188a_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_b688ea95188a_32 999999, check_b688ea95188a_32 1000000, check_b688ea95188a_32 2000000, check_b688ea95188a_32 2000001) =
    (false, true, true, false) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文
第三十三条　违反本条例第二十三条第二款规定，公共建筑装饰装修工程完工后，未经室内环境质量检测或者检测不合格投入使用的，由城市管理主管部门责令改正，并可以对装饰装修人处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b688ea95188a_33 := inBand 500000 2000000
theorem rule_b688ea95188a_33 (fen : Nat) :
    check_b688ea95188a_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b688ea95188a_33 499999, check_b688ea95188a_33 500000, check_b688ea95188a_33 2000000, check_b688ea95188a_33 2000001) =
    (false, true, true, false) := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第三十九条　在漳河水库设计洪水位以下的区域，禁止下列行为：
（一）从事经营性餐饮活动；
（二）烧烤、露营；
（三）施用农药（含除草剂）、化肥；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在漳河水库设计洪水位以下的区域，禁止下列行为：」
-/
def check_ba0116bd5c90_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ba0116bd5c90_39 (x1 x2 x3 x4 : Bool) :
    check_ba0116bd5c90_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ba0116bd5c90_39, and_assoc]
example : (check_ba0116bd5c90_39 false false false false, check_ba0116bd5c90_39 false false false true, check_ba0116bd5c90_39 true false false false) =
    (false, true, true) := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第六十条　违反本条例第十五条第二款规定，水利工程管理者未将生态用水调度纳入日常运行调度规程的，由水行政主管部门责令停止违法行为，给予警告，并处一万元以上十万元以下罚款；情节严重的，并处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ba0116bd5c90_60 := inBand 1000000 10000000
theorem rule_ba0116bd5c90_60 (fen : Nat) :
    check_ba0116bd5c90_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ba0116bd5c90_60 999999, check_ba0116bd5c90_60 1000000, check_ba0116bd5c90_60 10000000, check_ba0116bd5c90_60 10000001) =
    (false, true, true, false) := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第六十二条　违反本条例第三十条第三款规定，在沮漳河流域生产、销售含磷洗涤用品的，由市场监督管理主管部门责令停止生产、销售，没收违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额等值以上三倍以下罚款。服务业经营者以及工业企业使用含磷洗涤用品的，由生态环境主管部门责令停止使用，给予警告，并处二千元以上一万元以下罚款；情节严重的，并处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_ba0116bd5c90_62 := inBand 200000 1000000
theorem rule_ba0116bd5c90_62 (fen : Nat) :
    check_ba0116bd5c90_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ba0116bd5c90_62 199999, check_ba0116bd5c90_62 200000, check_ba0116bd5c90_62 1000000, check_ba0116bd5c90_62 1000001) =
    (false, true, true, false) := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第六十三条　违反本条例第三十九条第一项规定，在漳河水库设计洪水位以下的区域从事经营性餐饮活动的，由生态环境主管部门责令停止违法行为，可以处二万元以上十万元以下罚款。
违反本条例第三十九条第二项规定，在漳河水库设计洪水位以下的区域烧烤、露营的，由生态环境主管部门责令停止违法行为；拒不改正的，处二百元以下罚款。
违反本条例第三十九条第三项规定，在漳河水库设计洪水位以下的区域施用农药（含除草剂）、化肥的，由农业农村主管部门责令停止违法行为，对单位处一万元以上五万元以下罚款，对个人可以处二百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ba0116bd5c90_63 := inBand 2000000 10000000
theorem rule_ba0116bd5c90_63 (fen : Nat) :
    check_ba0116bd5c90_63 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ba0116bd5c90_63 1999999, check_ba0116bd5c90_63 2000000, check_ba0116bd5c90_63 10000000, check_ba0116bd5c90_63 10000001) =
    (false, true, true, false) := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第六十四条　违反本条例第四十一条第一款第二项规定，在饮用水水源二级保护区内新增经济林种植面积的，由生态环境主管部门责令停止违法行为，对单位处二万元以上十万元以下罚款，对个人可以处二百元以下罚款。
违反本条例第四十一条第一款第三项规定，在饮用水水源二级保护区内组织进行旅游或者其他可能污染水体的活动的，由生态环境主管部门责令停止违法行为，处一万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ba0116bd5c90_64 := inBand 2000000 10000000
theorem rule_ba0116bd5c90_64 (fen : Nat) :
    check_ba0116bd5c90_64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ba0116bd5c90_64 1999999, check_ba0116bd5c90_64 2000000, check_ba0116bd5c90_64 10000000, check_ba0116bd5c90_64 10000001) =
    (false, true, true, false) := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第六十六条　违反本条例第四十七条第一款规定，在漳河水库饮用水水源一级保护区内组织进行游泳的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；个人在漳河水库饮用水水源一级保护区内游泳的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
在漳河水库饮用水水源一级保护区外组织进行游泳的，由生态环境主管部门责令停止违法行为，处一万元以上五万元以下罚款；个人在漳河水库饮用水水源一级保护区外游泳的，由生态环境主管部门责令停止违法行为，可以处二百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ba0116bd5c90_66 := inBand 2000000 10000000
theorem rule_ba0116bd5c90_66 (fen : Nat) :
    check_ba0116bd5c90_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ba0116bd5c90_66 1999999, check_ba0116bd5c90_66 2000000, check_ba0116bd5c90_66 10000000, check_ba0116bd5c90_66 10000001) =
    (false, true, true, false) := by decide

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文
第二十六条　违反本条例第九条第二款规定的，由京山市文物行政主管部门责令改正，给予警告，可以并处五百元以下罚款；构成违反治安管理行为的，由京山市公安机关依法处理。
违反本条例第十条第二项规定的，由京山市文物行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，可以处一千元以上五千元以下罚款。
违反本条例第十条第三项规定的，由京山市文物行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，可以处五百元以上三千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4fc121543f21_26 := inBand 100000 500000
theorem rule_4fc121543f21_26 (fen : Nat) :
    check_4fc121543f21_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4fc121543f21_26 99999, check_4fc121543f21_26 100000, check_4fc121543f21_26 500000, check_4fc121543f21_26 500001) =
    (false, true, true, false) := by decide

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文
第二十九条　在长湖保护范围和长湖主要入湖河道管理范围内禁止下列行为：
（一）排放未达到国家和本省规定排放标准的污水；
（二）排放、倾倒工业废渣、城镇垃圾和其他废弃物，或者在最高水位线以下的滩地、岸坡堆放、贮存固体废弃物或者其他污染物；
（三）在水体清洗车辆或者装贮过油类、有毒有害污染物的容器；
（四）围网、网箱、围栏养殖，投肥、投粪养殖，养殖珍珠；
（五）使用电鱼、毒鱼、炸鱼等捕捞方法或者不符合规定的网具捕捞；
（六）法律、法规规定的其他污染水体的行为。
禁止行为 · 「在长湖保护范围和长湖主要入湖河道管理范围内禁止下列行为：」
-/
def check_855748727ad2_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_855748727ad2_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_855748727ad2_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_855748727ad2_29, and_assoc]
example : (check_855748727ad2_29 false false false false false false, check_855748727ad2_29 false false false false false true, check_855748727ad2_29 true false false false false false) =
    (false, true, true) := by decide

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文
第四十三条　违反本条例第二十九条第三项规定，由长湖管理机构或者生态环境主管部门按照下列规定予以处罚：
（一）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器的，责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
（二）在水体清洗前项规定以外的车辆的，责令停止违法行为，处五百元以上一千元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_855748727ad2_43 := inBand 2000000 20000000
theorem rule_855748727ad2_43 (fen : Nat) :
    check_855748727ad2_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_855748727ad2_43 1999999, check_855748727ad2_43 2000000, check_855748727ad2_43 20000000, check_855748727ad2_43 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
