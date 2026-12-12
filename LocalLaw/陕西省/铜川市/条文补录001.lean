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

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
原文
第十六条　本条例自2026年4月1日起施行。
施行日 · 「本条例自2026年4月1日起施行。」
-/
def check_f2ddba0326f9_16 := reached 20260401
theorem rule_f2ddba0326f9_16 (d : Nat) (h : check_f2ddba0326f9_16 d) (later : Nat) (le : d ≤ later) :
    check_f2ddba0326f9_16 later := reached_later h le
example : ¬ check_f2ddba0326f9_16 20260331 ∧ check_f2ddba0326f9_16 20260401 := by
  unfold check_f2ddba0326f9_16 reached
  decide

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文
第七条　依法实行犬只狂犬病强制免疫制度。养犬人应当自饲养犬只之日起十五日内、犬龄满三个月之日起十五日内或者犬只免疫有效期满前，为犬只接种狂犬病疫苗，取得犬只免疫接种证明。
养犬人应当自取得犬只狂犬病免疫证明后十五日内申请办理养犬登记。未经登记，不得养犬。养犬登记证每年检验一次。
公安机关和农业农村部门应当依托养犬管理服务信息系统，实行信息共享，为犬只免疫与登记、发放养犬登记证和犬牌、植入电子标识提供一站式便民服务。
日数余量 · 「自饲养犬只之日起十五日内」
-/
def check_2ce4053916b3_7 := remaining .day 15
theorem rule_2ce4053916b3_7 (used : Nat) :
    (∃ r : Int, check_2ce4053916b3_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2ce4053916b3_7 .day 14, check_2ce4053916b3_7 .day 15, check_2ce4053916b3_7 .day 16, check_2ce4053916b3_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文
第十五条　有下列行为之一的，由公安机关处理：
（一）违反本条例第六条第一款规定，个人饲养烈性犬、大型犬的，没收犬只，每只处二百元以上一千元以下罚款；
（二）违反本条例第六条第三款规定，养犬超过限养数量的，责令改正；拒不改正的，没收超过限养数量的犬只，每只处二百元以上一千元以下罚款；
（三）违反本条例第七条第二款规定，养犬人未办理养犬登记的，责令改正；拒不改正的，没收犬只，处二百元以上一千元以下罚款；
（四）违反本条例第七条第二款规定，到期未对养犬登记证进行检验的，责令改正；拒不改正的，没收犬只，处五十元以上五百元以下罚款；
（五）违反本条例第八条第一、二款规定，未按期申请补办养犬登记证、犬牌的或者未按期申请办理变更登记的，责令改正；拒不改正的，处五十元以上五百元以下罚款；
（六）违反本条例第十条第一项规定，占用住宅小区楼顶（房顶）屋面、公共通道、楼道、地下室、车库、绿化带等公共区域和单位集体宿舍、开放式阳台饲养犬只的，物业服务人可以先行劝阻；也可以由公安机关责令改正，拒不改正的，没收犬只，处二百元以上一千元以下罚款；
（七）违反本条例第十条第二、三项规定，犬只吠叫、产生异味等干扰他人正常生活或者放任、驱使犬只恐吓、伤害他人的，按照《中华人民共和国治安管理处罚法》等法律、法规进行处理；构成犯罪的，依法追究刑事责任；
（八）违反本条例第十一条规定，携犬进入禁止犬只入内的场所或者区域的，责令改正；拒不改正的，处二十元以上二百元以下罚款；
（九）违反本条例第十二条第一、二、三项规定，责令改正；拒不改正的，处二十元以上二百元以下罚款；情节恶劣或者造成严重后果的，没收犬只，处二百元以上一千元以下罚款；
（十）违反本条例第十二条第五项规定，单位饲养的犬只，非因免疫、诊疗需要而外出的，责令改正；拒不改正的，没收犬只，对单位处一千元以上五千元以下罚款。
任一情形 · 「有下列行为之一的，由公安机关处理：」
-/
def check_2ce4053916b3_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_2ce4053916b3_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_2ce4053916b3_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_2ce4053916b3_15, and_assoc]
example : (check_2ce4053916b3_15 false false false false false false false false false false, check_2ce4053916b3_15 false false false false false false false false false true, check_2ce4053916b3_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文
第十六条　有下列行为之一的，由城市管理执法部门处理：
（一）违反本条例第八条第三款、第十二条第四项规定，随意丢弃犬只尸体的，对个人处二十元以上二百元以下罚款，对单位处二百元以上二千元以下罚款；未即时清理犬只粪便的，责令清理，处二十元以上五十元以下罚款；
（二）违反本条例第十条第一项规定，占用城市绿地、道路等公共区域饲养犬只的，责令改正；拒不改正的，处二百元以上一千元以下罚款；
（三）违反本条例第十四条第一项规定，违反规定占用道路、桥梁等公共场所从事犬只经营活动的，责令改正；拒不改正的，对个人处二十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。在查处过程中，可以对违法行为人的经营物品、工具实施暂扣，并依法处理。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_2ce4053916b3_16 := inBand 20000 200000
theorem rule_2ce4053916b3_16 (fen : Nat) :
    check_2ce4053916b3_16 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_2ce4053916b3_16 19999, check_2ce4053916b3_16 20000, check_2ce4053916b3_16 200000, check_2ce4053916b3_16 200001) =
    (false, true, true, false) := by decide

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文
第二十一条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_2ce4053916b3_21 := reached 20250501
theorem rule_2ce4053916b3_21 (d : Nat) (h : check_2ce4053916b3_21 d) (later : Nat) (le : d ≤ later) :
    check_2ce4053916b3_21 later := reached_later h le
example : ¬ check_2ce4053916b3_21 20250430 ∧ check_2ce4053916b3_21 20250501 := by
  unfold check_2ce4053916b3_21 reached
  decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文
第七十四条　市人民政府的规章有下列情形之一的，由市人民代表大会常务委员会予以撤销：
（一）超越权限的；
（二）违反宪法、法律、行政法规、省和本市地方性法规规定的；
（三）违反省人民政府规章规定的；
（四）规章的规定被认为不适当，应当予以撤销的；
（五）违背法定程序的。
任一情形 · 「市人民政府的规章有下列情形之一的，由市人民代表大会常务委员会予以撤销：」
-/
def check_75f8636c416e_74 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_75f8636c416e_74 (x1 x2 x3 x4 x5 : Bool) :
    check_75f8636c416e_74 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_75f8636c416e_74, and_assoc]
example : (check_75f8636c416e_74 false false false false false, check_75f8636c416e_74 false false false false true, check_75f8636c416e_74 true false false false false) =
    (false, true, true) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文
第七十五条　市人民代表大会常务委员会应当在地方性法规公布后的五日内，将公布地方性法规的公告、地方性法规文本和有关资料报省人民代表大会常务委员会。
日数余量 · 「五日内」
-/
def check_75f8636c416e_75 := remaining .day 5
theorem rule_75f8636c416e_75 (used : Nat) :
    (∃ r : Int, check_75f8636c416e_75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_75f8636c416e_75 .day 4, check_75f8636c416e_75 .day 5, check_75f8636c416e_75 .day 6, check_75f8636c416e_75 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文
第七十六条　市人民政府制定的规章应当在公布后的三十日内报国务院备案，同时报市人民代表大会常务委员会、省人民代表大会常务委员会和省人民政府备案。
日数余量 · 「三十日内」
-/
def check_75f8636c416e_76 := remaining .day 30
theorem rule_75f8636c416e_76 (used : Nat) :
    (∃ r : Int, check_75f8636c416e_76 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_75f8636c416e_76 .day 29, check_75f8636c416e_76 .day 30, check_75f8636c416e_76 .day 31, check_75f8636c416e_76 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文
第二十条　二次供水设施运行维护管理单位应当每半年对供水设施清洗消毒，并委托有资质的单位对水质进行检测，保障二次供水水质符合国家标准。
水质检测结果应当在水质检测机构签发之日起七个工作日内向二次供水设施所属的住宅区或者单位公布，同时上报城市供水、卫生主管部门。
工作日数余量 · 「七个工作日内」
-/
def check_08fe3243240e_20 := remaining .workday 7
theorem rule_08fe3243240e_20 (used : Nat) :
    (∃ r : Int, check_08fe3243240e_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_08fe3243240e_20 .workday 6, check_08fe3243240e_20 .workday 7, check_08fe3243240e_20 .workday 8, check_08fe3243240e_20 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文
第二十四条　违反本条例第十二条第二款规定，未经验收或者验收不合格，擅自将二次供水设施与城市公共供水管网连接的，由城市供水主管部门责令改正，并处以一万元以上三万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_08fe3243240e_24 := inBand 1000000 3000000
theorem rule_08fe3243240e_24 (fen : Nat) :
    check_08fe3243240e_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_08fe3243240e_24 999999, check_08fe3243240e_24 1000000, check_08fe3243240e_24 3000000, check_08fe3243240e_24 3000001) =
    (false, true, true, false) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文
第二十五条　违反本条例第十六条规定，危害二次供水设施安全的，由城市供水主管部门责令改正，并处以五千元以上一万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
擅自改装、迁移或者拆除二次供水设施的，由城市供水主管部门责令改正，并处以五千元以上二万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_08fe3243240e_25 := inBand 500000 1000000
theorem rule_08fe3243240e_25 (fen : Nat) :
    check_08fe3243240e_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_08fe3243240e_25 499999, check_08fe3243240e_25 500000, check_08fe3243240e_25 1000000, check_08fe3243240e_25 1000001) =
    (false, true, true, false) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文
第二十七条　违反本条例第十八条规定，二次供水设施运行维护管理单位安排未取得健康合格证明的人员直接从事二次供水设施运行维护、清洗消毒等工作的，由卫生主管部门责令改正，并处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_08fe3243240e_27 := inBand 50000 100000
theorem rule_08fe3243240e_27 (fen : Nat) :
    check_08fe3243240e_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_08fe3243240e_27 49999, check_08fe3243240e_27 50000, check_08fe3243240e_27 100000, check_08fe3243240e_27 100001) =
    (false, true, true, false) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文
第二十八条　违反本条例第二十条规定，二次供水设施运行维护管理单位未按规定对其供水设施进行清洗消毒，由城市供水主管部门责令改正，并处以一万元以上二万元以下罚款。
二次供水设施运行维护管理单位未按规定对二次供水水质进行委托检测的，由城市供水主管部门给予警告，并处以三万元的罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_08fe3243240e_28 := inBand 1000000 2000000
theorem rule_08fe3243240e_28 (fen : Nat) :
    check_08fe3243240e_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_08fe3243240e_28 999999, check_08fe3243240e_28 1000000, check_08fe3243240e_28 2000000, check_08fe3243240e_28 2000001) =
    (false, true, true, false) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文
第三十三条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_08fe3243240e_33 := reached 20181201
theorem rule_08fe3243240e_33 (d : Nat) (h : check_08fe3243240e_33 d) (later : Nat) (le : d ≤ later) :
    check_08fe3243240e_33 later := reached_later h le
example : ¬ check_08fe3243240e_33 20181130 ∧ check_08fe3243240e_33 20181201 := by
  unfold check_08fe3243240e_33 reached
  decide

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文
第三十一条　违反本条例第十九条规定，有下列行为之一的，由生态环境主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）未密闭煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料的；
（二）对不能密闭的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的；
（三）装卸物料未采取密闭或者喷淋等方式防治扬尘污染的；
（四）单位存放煤炭、煤矸石、煤渣、煤灰等物料，未采取防燃措施的；
（五）矿山、填埋场和消纳场未实施分区作业并采取有效措施防治扬尘污染的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_4b13ea9cd0e2_31 := inBand 1000000 10000000
theorem rule_4b13ea9cd0e2_31 (fen : Nat) :
    check_4b13ea9cd0e2_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4b13ea9cd0e2_31 999999, check_4b13ea9cd0e2_31 1000000, check_4b13ea9cd0e2_31 10000000, check_4b13ea9cd0e2_31 10000001) =
    (false, true, true, false) := by decide

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文
第三十二条　违反本条例第二十条规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆、水泥等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，或者未按照规定路线行驶的，由公安机关交通管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_4b13ea9cd0e2_32 := inBand 200000 2000000
theorem rule_4b13ea9cd0e2_32 (fen : Nat) :
    check_4b13ea9cd0e2_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4b13ea9cd0e2_32 199999, check_4b13ea9cd0e2_32 200000, check_4b13ea9cd0e2_32 2000000, check_4b13ea9cd0e2_32 2000001) =
    (false, true, true, false) := by decide

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文
第三十四条　违反本条例第二十五条第四款规定，在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理执法主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_4b13ea9cd0e2_34 := inBand 50000 500000
theorem rule_4b13ea9cd0e2_34 (fen : Nat) :
    check_4b13ea9cd0e2_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4b13ea9cd0e2_34 49999, check_4b13ea9cd0e2_34 50000, check_4b13ea9cd0e2_34 500000, check_4b13ea9cd0e2_34 500001) =
    (false, true, true, false) := by decide

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文
第三十七条　违反本条例第十条第一款规定，有下列行为之一的，在城市建成区以及市、区（县）人民政府确定实行城镇化管理的其他区域，由城市管理综合执法主管部门除责令其纠正违法行为、采取补救措施外，可以按以下规定予以处罚：
（一）随地吐痰、便溺的，处以警告、二十元以上五十元以下罚款；
（二）在城市的建筑物、构筑物、公共设施、路面和树木等处刻画、涂写，处以警告、二百元以上五百元以下罚款。
任一情形 · 「违反本条例第十条第一款规定，有下列行为之一的，在城市建成区以及市、区（县）人民政府确定实行城镇化管理的其他区域，由城市管理综合执法主管部门除责令其纠正违法行为、采取补救措施外，可以按以下规定予以处罚：」
-/
def check_f20c5e627f87_37 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f20c5e627f87_37 (x1 x2 : Bool) :
    check_f20c5e627f87_37 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f20c5e627f87_37]
example : (check_f20c5e627f87_37 false false, check_f20c5e627f87_37 false true, check_f20c5e627f87_37 true false) =
    (false, true, true) := by decide

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文
第三十一条　违反本条例第十二条第二款和第十六条第一款第一项以及第二款规定，有下列行为之一的，由水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状，处五万元以上三十万元以下罚款；逾期不拆除或者不恢复原状的，由水行政主管部门强制拆除或者代为恢复原状，所需费用由违法者承担：
（一）建设跨河、穿河、穿堤、临河的工程设施，降低行洪和调蓄能力或者缩小水域面积，未建设等效替代工程或者采取其他功能补救措施；
（二）在河道管理范围内修建围堤、阻水渠道、阻水道路等妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（三）在堤防、护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_a8855950f0cf_31 := inBand 5000000 30000000
theorem rule_a8855950f0cf_31 (fen : Nat) :
    check_a8855950f0cf_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_a8855950f0cf_31 4999999, check_a8855950f0cf_31 5000000, check_a8855950f0cf_31 30000000, check_a8855950f0cf_31 30000001) =
    (false, true, true, false) := by decide

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文
第三十四条　违反本条例第二十条规定，未经批准或者不按照水行政主管部门的规定，在河道管理范围内爆破、钻探、挖筑鱼塘的，取土、淘金、弃置砂石或者淤泥的，在河道滩地存放物料、修建厂房或者设置其他建筑设施的，在河道滩地开采地下资源或者进行考古发掘的，以及从事其他影响河道和堤防安全的活动的，由水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状，处五万元以上三十万元以下罚款；逾期不拆除或者不恢复原状的，强制拆除或者代为恢复原状，所需费用由违法者承担。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_a8855950f0cf_34 := inBand 5000000 30000000
theorem rule_a8855950f0cf_34 (fen : Nat) :
    check_a8855950f0cf_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_a8855950f0cf_34 4999999, check_a8855950f0cf_34 5000000, check_a8855950f0cf_34 30000000, check_a8855950f0cf_34 30000001) =
    (false, true, true, false) := by decide

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文
第三十五条　违反本条例第二十条、第二十一条规定，无证采砂或者在禁采期、禁采区采砂的，由水行政主管部门责令停止违法行为，没收违法所得和采砂作业设备、工具，处十万元以上五十万元以下罚款。
未按规定采砂作业的，由水行政主管部门责令停止违法行为，没收违法所得，处五万元以上二十万元以下罚款。情节严重的，没收采砂作业设备和工具。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a8855950f0cf_35 := inBand 10000000 50000000
theorem rule_a8855950f0cf_35 (fen : Nat) :
    check_a8855950f0cf_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a8855950f0cf_35 9999999, check_a8855950f0cf_35 10000000, check_a8855950f0cf_35 50000000, check_a8855950f0cf_35 50000001) =
    (false, true, true, false) := by decide

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文
第二十六条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_68bf4bd9a833_26 := reached 20240201
theorem rule_68bf4bd9a833_26 (d : Nat) (h : check_68bf4bd9a833_26 d) (later : Nat) (le : d ≤ later) :
    check_68bf4bd9a833_26 later := reached_later h le
example : ¬ check_68bf4bd9a833_26 20240131 ∧ check_68bf4bd9a833_26 20240201 := by
  unfold check_68bf4bd9a833_26 reached
  decide

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文
第五十一条　违反本条例规定，从事生活垃圾分类收集、运输的单位有下列行为的，由环境卫生主管部门责令改正，处以罚款：
（一）将已分类的生活垃圾混装混运的，处以五千元以上五万元以下的罚款；
（二）未经批准擅自停业、歇业的，处以一万元以上三万元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b3e9e3a88205_51 := inBand 500000 5000000
theorem rule_b3e9e3a88205_51 (fen : Nat) :
    check_b3e9e3a88205_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b3e9e3a88205_51 499999, check_b3e9e3a88205_51 500000, check_b3e9e3a88205_51 5000000, check_b3e9e3a88205_51 5000001) =
    (false, true, true, false) := by decide

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文
第二十二条　本条例自2026年12月1日起施行。
施行日 · 「本条例自2026年12月1日起施行。」
-/
def check_5f837c21fe33_22 := reached 20261201
theorem rule_5f837c21fe33_22 (d : Nat) (h : check_5f837c21fe33_22 d) (later : Nat) (le : d ≤ later) :
    check_5f837c21fe33_22 later := reached_later h le
example : ¬ check_5f837c21fe33_22 20261130 ∧ check_5f837c21fe33_22 20261201 := by
  unfold check_5f837c21fe33_22 reached
  decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第二十条　照金革命旧址保护范围内禁止下列行为：
（一）在旧址和标志上刻划、涂画、张贴；
（二）排放污水、挖砂取土取石、修建坟墓、堆放垃圾和其他可能损害旧址安全的行为；
（三）焚烧树叶、荒草、垃圾等易燃物；
（四）生产、存储易燃易爆等危险物品；
（五）设置户外广告设施，修建人造景点和其他与旧址保护无关的工程；
（六）侵占旧址的土地和设施；
（七）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（八）从事有损旧址氛围和环境的娱乐、商业活动。
禁止行为 · 「照金革命旧址保护范围内禁止下列行为：」
-/
def check_0b59817a509b_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0b59817a509b_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0b59817a509b_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0b59817a509b_20, and_assoc]
example : (check_0b59817a509b_20 false false false false false false false false, check_0b59817a509b_20 false false false false false false false true, check_0b59817a509b_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第三十二条　违反本条例第十九条规定，有下列行为之一，尚不构成犯罪的，由县级以上人民政府文物主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书：
（一）擅自拆除、迁移照金革命旧址的；
（二）施工单位未取得文物保护工程资质证书，擅自进行照金革命旧址迁移的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0b59817a509b_32 := inBand 5000000 50000000
theorem rule_0b59817a509b_32 (fen : Nat) :
    check_0b59817a509b_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0b59817a509b_32 4999999, check_0b59817a509b_32 5000000, check_0b59817a509b_32 50000000, check_0b59817a509b_32 50000001) =
    (false, true, true, false) := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第三十四条　违反本条例第二十条第（二）项规定，在核定公布为文物保护单位的照金革命旧址保护范围内排放污水、挖砂取土取石、修建坟墓、堆放垃圾和其他可能损害旧址安全的，由县级以上人民政府文物行政主管部门责令限期改正或者恢复原状，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_0b59817a509b_34 := inBand 20000 100000
theorem rule_0b59817a509b_34 (fen : Nat) :
    check_0b59817a509b_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0b59817a509b_34 19999, check_0b59817a509b_34 20000, check_0b59817a509b_34 100000, check_0b59817a509b_34 100001) =
    (false, true, true, false) := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第三十五条　违反本条例第二十条第（七）项规定，在核定公布为文物保护单位的照金革命旧址保护范围内擅自进行建设工程或者爆破、钻探、挖掘等作业的，尚不构成犯罪的，由县级以上人民政府文物行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0b59817a509b_35 := inBand 5000000 50000000
theorem rule_0b59817a509b_35 (fen : Nat) :
    check_0b59817a509b_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0b59817a509b_35 4999999, check_0b59817a509b_35 5000000, check_0b59817a509b_35 50000000, check_0b59817a509b_35 50000001) =
    (false, true, true, false) := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第三十六条　违反本条例第二十四条规定，有下列行为之一，尚不构成犯罪的，由县级以上人民政府文物行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书：
（一）擅自修缮照金革命旧址，明显改变旧址原状的；
（二）擅自在照金革命旧址原址重建已全部毁坏的旧址，造成旧址破坏的；
（三）施工单位未取得文物保护工程资质证书，擅自从事照金革命旧址修缮、重建的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0b59817a509b_36 := inBand 5000000 50000000
theorem rule_0b59817a509b_36 (fen : Nat) :
    check_0b59817a509b_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0b59817a509b_36 4999999, check_0b59817a509b_36 5000000, check_0b59817a509b_36 50000000, check_0b59817a509b_36 50000001) =
    (false, true, true, false) := by decide

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文
第十三条　在饮用水水源保护区、准保护区和分散式饮用水水源保护范围内，禁止下列活动：
（一）在饮用水水体或者河道内从事洗涤清洁或者露营、戏水、烧烤等行为；
（二）堆放、倾倒生活垃圾、核桃蒲壳等其他废弃物；
（三）其他可能污染饮用水水体的行为。
一级保护区内，违反前款第一项、第三项规定的，负有监管职责的工作人员应当劝阻、制止，经劝阻、制止无效的，及时报告生态环境主管部门，由生态环境主管部门责令停止违法行为，处五百元以下罚款。违反前款第二项规定的，由环境卫生行政主管部门责令改正，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款，并没收违法所得。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_7cbd50ff406f_13 := inBand 5000000 50000000
theorem rule_7cbd50ff406f_13 (fen : Nat) :
    check_7cbd50ff406f_13 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_7cbd50ff406f_13 4999999, check_7cbd50ff406f_13 5000000, check_7cbd50ff406f_13 50000000, check_7cbd50ff406f_13 50000001) =
    (false, true, true, false) := by decide

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文
第十四条　禁止损毁或者擅自改变饮用水水源保护区和分散式饮用水水源保护范围的地理界标、警示标志、隔离防护设施或者监控设施。
违反前款规定的，由市、县（区）人民政府确定的监督管理部门责令停止违法行为，限期恢复原状；情节严重的，对个人处以五百元以上二千元以下罚款，对单位处以二千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7cbd50ff406f_14 := inBand 50000 200000
theorem rule_7cbd50ff406f_14 (fen : Nat) :
    check_7cbd50ff406f_14 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7cbd50ff406f_14 49999, check_7cbd50ff406f_14 50000, check_7cbd50ff406f_14 200000, check_7cbd50ff406f_14 200001) =
    (false, true, true, false) := by decide

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文
第十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_7cbd50ff406f_18 := reached 20260101
theorem rule_7cbd50ff406f_18 (d : Nat) (h : check_7cbd50ff406f_18 d) (later : Nat) (le : d ≤ later) :
    check_7cbd50ff406f_18 later := reached_later h le
example : ¬ check_7cbd50ff406f_18 20251231 ∧ check_7cbd50ff406f_18 20260101 := by
  unfold check_7cbd50ff406f_18 reached
  decide

end LocalLaw.Supplement
