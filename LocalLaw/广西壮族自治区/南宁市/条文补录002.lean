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

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文
第二十九条　在水库管理范围内除禁止本条例第二十八条规定的行为外，还禁止下列行为：
（一）围垦、填库、围库、拦截库汊；
（二）在大坝、溢洪道放牧、堆放物料和晾晒粮草；
（三）在坝顶路面和溢洪道桥上行驶履带车辆和超过核定载重的车辆；
（四）进行集中式畜禽养殖和设置屠宰场；
（五）毒鱼、炸鱼、电鱼，以及使用其他禁用的渔具进行捕鱼；
（六）在禁止的区域进行水产、畜禽等养殖活动；
（七）在禁止的区域游泳、水上娱乐、垂钓。
禁止行为 · 「在水库管理范围内除禁止本条例第二十八条规定的行为外，还禁止下列行为：」
-/
def check_1577178cee66_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1577178cee66_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1577178cee66_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1577178cee66_29, and_assoc]
example : (check_1577178cee66_29 false false false false false false false, check_1577178cee66_29 false false false false false false true, check_1577178cee66_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文
第三十三条　违反本条例规定，有下列行为之一的，由水行政主管部门或者相关部门责令改正、限期恢复原状或者采取其他补救措施，并按照下列规定予以处罚：
（一）在水库保护范围内实施爆破、打井、钻探、采矿（含砂、石）、取土、挖掘、修坟的，处二千元以上二万元以下的罚款；
（二）在水库保护范围内倾倒、堆放、掩埋垃圾、渣土和废弃物的，处二千元以上一万元以下罚款；
（三）在水库管理范围内大坝、溢洪道放牧、堆放物料和晾晒粮草的，处一百元以上一千元以下的罚款；情节严重的，处一千元以上一万元以下罚款；
（四）在水库管理范围内坝顶路面和溢洪道桥上行驶履带车辆和超过核定载重的车辆的，处五千元以上三万元以下的罚款；
（五）在水库管理范围内禁止养殖的区域进行养殖的，没收违法所得，并处五千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款；
（六）在水库禁止的区域内游泳、水上娱乐、垂钓的，处以五百元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由水行政主管部门或者相关部门责令改正、限期恢复原状或者采取其他补救措施，并按照下列规定予以处罚：」
-/
def check_1577178cee66_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1577178cee66_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1577178cee66_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1577178cee66_33, and_assoc]
example : (check_1577178cee66_33 false false false false false false, check_1577178cee66_33 false false false false false true, check_1577178cee66_33 true false false false false false) =
    (false, true, true) := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文
第十四条　在建筑物外立面设置广告设施应当符合消防安全要求，不得妨碍防火、逃生和灭火救援。有关主管部门对可能影响消防安全的户外广告作出设置许可前，应当书面征求消防救援机构的意见，消防救援机构应当在三个工作日内作出答复。
工作日数余量 · 「三个工作日内」
-/
def check_4ce3e9d15f02_14 := remaining .workday 3
theorem rule_4ce3e9d15f02_14 (used : Nat) :
    (∃ r : Int, check_4ce3e9d15f02_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4ce3e9d15f02_14 .workday 2, check_4ce3e9d15f02_14 .workday 3, check_4ce3e9d15f02_14 .workday 4, check_4ce3e9d15f02_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文
第三十一条　违反本条例第十条第一款规定，未配置逃生避难器材的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4ce3e9d15f02_31 := inBand 500000 2000000
theorem rule_4ce3e9d15f02_31 (fen : Nat) :
    check_4ce3e9d15f02_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4ce3e9d15f02_31 499999, check_4ce3e9d15f02_31 500000, check_4ce3e9d15f02_31 2000000, check_4ce3e9d15f02_31 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文
第三十二条　违反本条例第十七条第二款规定，销售产生或者使用明火且不可控制的空中飘移物的，在固定场所的由市场监督管理部门、在非固定场所的由城市管理行政主管部门予以没收，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4ce3e9d15f02_32 := inBand 50000 200000
theorem rule_4ce3e9d15f02_32 (fen : Nat) :
    check_4ce3e9d15f02_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4ce3e9d15f02_32 49999, check_4ce3e9d15f02_32 50000, check_4ce3e9d15f02_32 200000, check_4ce3e9d15f02_32 200001) =
    (false, true, true, false) := by decide

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文
第十九条　有下列行为之一的，由市、县民族事务行政主管部门给予警告，责令限期改正，并可处以一百元以上一千元以下罚款：
（一）违反第八条规定，清真食品生产经营者未按照清真要求屠宰禽畜或者加工、制作清真食品的；
（二）违反第十条规定，清真食品的原料不符合清真要求的；
（三）违反第十三条第一款规定，在字号、招牌以及清真食品名称、包装和宣传广告用语中，含有具有清真饮食习惯的少数民族禁忌的语言、文字或者图像的；
（四）违反第十三条第二款规定，非清真食品生产经营者在其字号、招牌、食品名称和包装上标有同“清真”的名称、标志相同或者近似的字样或者标识符号的；
（五）违反第十四条规定，清真食品生产经营者将清真食品专用包装物以及有同“清真”的名称、标志相同或者近似的字样或者标识符号的包装物用于非清真食品的。
任一情形 · 「有下列行为之一的，由市、县民族事务行政主管部门给予警告，责令限期改正，并可处以一百元以上一千元以下罚款：」
-/
def check_5663b490f8fb_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5663b490f8fb_19 (x1 x2 x3 x4 x5 : Bool) :
    check_5663b490f8fb_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5663b490f8fb_19, and_assoc]
example : (check_5663b490f8fb_19 false false false false false, check_5663b490f8fb_19 false false false false true, check_5663b490f8fb_19 true false false false false) =
    (false, true, true) := by decide

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文
第二十条　违反本条例第十一条第二款、第三款、第四款规定的，由市、县民族事务行政主管部门给予警告，责令限期改正，并可给予以下处罚：
（一）在清真食品生产经营场所制售具有清真饮食习惯的少数民族禁忌的食品的，处以二百元以上二千元以下罚款；
（二）商场、超市、农贸市场等场所内设置的清真食品专柜或者专区，未与清真禁忌食品、物品柜台或者摊点相隔离的，或者其工作人员混岗的，处以一百元以上五百元以下罚款；
（三）将清真食品的运输车辆、计量器具、储藏容器用于运送、称量、存放清真禁忌食品或者物品的，处以一百元以上一千元以下的罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_5663b490f8fb_20 := inBand 20000 200000
theorem rule_5663b490f8fb_20 (fen : Nat) :
    check_5663b490f8fb_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5663b490f8fb_20 19999, check_5663b490f8fb_20 20000, check_5663b490f8fb_20 200000, check_5663b490f8fb_20 200001) =
    (false, true, true, false) := by decide

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文
第二十一条　违反本条例第十八条第三款规定，伪造、转让、租借或者买卖清真标识牌的，由市、县民族事务行政主管部门收缴其清真标识牌，并处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_5663b490f8fb_21 := inBand 50000 500000
theorem rule_5663b490f8fb_21 (fen : Nat) :
    check_5663b490f8fb_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_5663b490f8fb_21 49999, check_5663b490f8fb_21 50000, check_5663b490f8fb_21 500000, check_5663b490f8fb_21 500001) =
    (false, true, true, false) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第十四条　管道燃气用户的用气量，以法定计量检定机构检定合格且在有效期内的燃气表的基表记录为准。
用户对燃气表的准确度有异议的，可以向供气的管道燃气经营企业提出检测申请，管道燃气经营企业应当按照与用户约定的时间或者在接到申请之日起3日内，委托法定的计量检定机构进行检测。经检测燃气表误差在国家允许范围的，因检测产生的费用由用户承担；误差超过国家允许范围的，检测费用由管道燃气经营企业承担，并免费为用户更换合格的燃气表，燃气费用按用气量的检测结果多退少补。
日数余量 · 「3日内」
-/
def check_03e98c852a3e_14 := remaining .day 3
theorem rule_03e98c852a3e_14 (used : Nat) :
    (∃ r : Int, check_03e98c852a3e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_03e98c852a3e_14 .day 2, check_03e98c852a3e_14 .day 3, check_03e98c852a3e_14 .day 4, check_03e98c852a3e_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第二十三条　住房和城乡建设行政主管部门或者其他负有安全生产监督管理职责的部门依法进行燃气安全监督检查时，对于不符合保障安全生产的国家标准或者行业标准的设施、设备、器材应当依法予以查封或者扣押，并在十五日内依法作出处理决定。
日数余量 · 「十五日内」
-/
def check_03e98c852a3e_23 := remaining .day 15
theorem rule_03e98c852a3e_23 (used : Nat) :
    (∃ r : Int, check_03e98c852a3e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_03e98c852a3e_23 .day 14, check_03e98c852a3e_23 .day 15, check_03e98c852a3e_23 .day 16, check_03e98c852a3e_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第二十五条　违反本条例第五条规定，擅自在管道燃气已覆盖的区域内新建气化站、瓶组气化站等管道供气装置的，由住房和城乡建设行政主管部门责令停止建设或者停止使用，并处五万元以上十万元以下罚款；造成用户损失的，由建设单位给予赔偿。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_03e98c852a3e_25 := inBand 5000000 10000000
theorem rule_03e98c852a3e_25 (fen : Nat) :
    check_03e98c852a3e_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_03e98c852a3e_25 4999999, check_03e98c852a3e_25 5000000, check_03e98c852a3e_25 10000000, check_03e98c852a3e_25 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第二十六条　违反本条例第十条规定，设立燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站等燃气设施或者擅自变更设立地点的，由住房和城乡建设行政主管部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_03e98c852a3e_26 := inBand 3000000 20000000
theorem rule_03e98c852a3e_26 (fen : Nat) :
    check_03e98c852a3e_26 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_03e98c852a3e_26 2999999, check_03e98c852a3e_26 3000000, check_03e98c852a3e_26 20000000, check_03e98c852a3e_26 20000001) =
    (false, true, true, false) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第二十七条　违反本条例第十五条规定，由住房和城乡建设行政主管部门责令停止违法行为，限期改正，并按以下规定进行处罚；造成损失的，依法承担赔偿责任：
（一）建设单位违反第一款规定，在工程开工前未查明建设工程施工范围内地下燃气管线的相关情况的，处一万元以上五万元以下罚款；
（二）施工单位违反第二款第三项、第四项规定进行施工作业的，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_03e98c852a3e_27 := inBand 1000000 5000000
theorem rule_03e98c852a3e_27 (fen : Nat) :
    check_03e98c852a3e_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_03e98c852a3e_27 999999, check_03e98c852a3e_27 1000000, check_03e98c852a3e_27 5000000, check_03e98c852a3e_27 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第二十八条　违反本条例第二十条规定，燃气经营企业向用户使用的燃气钢瓶充装燃气时，混装不同种类的燃气或者充装不符合国家标准的燃气的，由市场监督管理部门责令限期改正，没收违法所得，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_03e98c852a3e_28 := inBand 2000000 10000000
theorem rule_03e98c852a3e_28 (fen : Nat) :
    check_03e98c852a3e_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_03e98c852a3e_28 1999999, check_03e98c852a3e_28 2000000, check_03e98c852a3e_28 10000000, check_03e98c852a3e_28 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文
第四十五条　违反本条例第二十一条第二项、第三项规定，在禁止吸烟场所、区域配备与吸烟有关的器具或者附有烟草广告的物品，或者未按照规定设置禁止吸烟标识的，由有关行政管理部门按照职责责令限期改正；逾期不改正的，对该场所、区域的经营者或者管理者处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5c3f6b84805c_45 := inBand 100000 500000
theorem rule_5c3f6b84805c_45 (fen : Nat) :
    check_5c3f6b84805c_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5c3f6b84805c_45 99999, check_5c3f6b84805c_45 100000, check_5c3f6b84805c_45 500000, check_5c3f6b84805c_45 500001) =
    (false, true, true, false) := by decide

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文
第四十六条　违反本条例第四十一条第一款规定，病媒生物预防控制措施不符合有关技术标准和操作规程或者使用的药物、器械不符合国家有关规定的，由卫生健康行政部门责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_5c3f6b84805c_46 := inBand 200000 500000
theorem rule_5c3f6b84805c_46 (fen : Nat) :
    check_5c3f6b84805c_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_5c3f6b84805c_46 199999, check_5c3f6b84805c_46 200000, check_5c3f6b84805c_46 500000, check_5c3f6b84805c_46 500001) =
    (false, true, true, false) := by decide

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文
第四十八条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_5c3f6b84805c_48 := reached 20230901
theorem rule_5c3f6b84805c_48 (d : Nat) (h : check_5c3f6b84805c_48 d) (later : Nat) (le : d ≤ later) :
    check_5c3f6b84805c_48 later := reached_later h le
example : ¬ check_5c3f6b84805c_48 20230831 ∧ check_5c3f6b84805c_48 20230901 := by
  unfold check_5c3f6b84805c_48 reached
  decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文
第十八条　违反本规定第十条规定，不按照规定安装视频监控设备或者设备不正常运行的，由公安机关责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；不按照规定期限保存视频监控录像资料的，处五百元以上二千元以下罚款；删改、传播、非法使用视频监控录像资料或者非法透露有关个人信息的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_18dd069506f0_18 := inBand 100000 500000
theorem rule_18dd069506f0_18 (fen : Nat) :
    check_18dd069506f0_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_18dd069506f0_18 99999, check_18dd069506f0_18 100000, check_18dd069506f0_18 500000, check_18dd069506f0_18 500001) =
    (false, true, true, false) := by decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文
第二十条　违反本规定第十六条第二款规定，按摩服务业经营者未按照规定记录信息的，由公安机关责令改正，对经营者处一千元以上五千元以下罚款，对直接负责的主管人员和其他直接责任人员处二百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_18dd069506f0_20 := inBand 100000 500000
theorem rule_18dd069506f0_20 (fen : Nat) :
    check_18dd069506f0_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_18dd069506f0_20 99999, check_18dd069506f0_20 100000, check_18dd069506f0_20 500000, check_18dd069506f0_20 500001) =
    (false, true, true, false) := by decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文
第三十二条　有下列行为之一的，由公安机关给予警告，警告后不改正的，处二百元以上五百元以下的罚款：
（一）违反本条例第二十六条、第二十七条规定的；
（二）违反本条例第二十九条规定，居民家庭使用音响器材、各类乐器或进行娱乐等活动未采取有效措施控制音量，严重干扰周围居民生活的；
（三）违反本条例第三十条第一款规定，在居住区、广场、公园等区域，午间、夜间进行产生环境噪声、影响周边居民正常休息的体育锻炼、娱乐等活动的。
任一情形 · 「有下列行为之一的，由公安机关给予警告，警告后不改正的，处二百元以上五百元以下的罚款：」
-/
def check_19822b9404c3_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_19822b9404c3_32 (x1 x2 x3 : Bool) :
    check_19822b9404c3_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_19822b9404c3_32, and_assoc]
example : (check_19822b9404c3_32 false false false, check_19822b9404c3_32 false false true, check_19822b9404c3_32 true false false) =
    (false, true, true) := by decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文
第三十四条　有以下行为的，由生态环境主管部门按照下列规定予以处罚：
（一）违反本条例第十一条规定，在限制作业区域、时间从事建筑施工等产生环境噪声活动的，责令改正，处五千元以上五万元以下的罚款；
（二）违反本条例第十七条规定，在噪声敏感建筑物集中区域内，从事机械切割、加工等严重干扰居民正常休息的工业生产活动的，责令其限期改正；逾期不改正的，责令拆除产生环境噪声的设施或者设备，并可以处五百元以上五千元以下罚款；
（三）违反本条例第二十二条规定，未取得相对集中行政审批部门出具的证明文件，在城市市区范围内进行产生环境噪声污染的午间、夜间施工作业的，责令改正；情节严重的，对单位处五千元以上二万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_19822b9404c3_34 := inBand 500000 5000000
theorem rule_19822b9404c3_34 (fen : Nat) :
    check_19822b9404c3_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_19822b9404c3_34 499999, check_19822b9404c3_34 500000, check_19822b9404c3_34 5000000, check_19822b9404c3_34 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文
第五十条　违反本条例第二十三条规定，从事生活垃圾运输的单位有下列情形之一的，由城市管理综合行政执法部门或者县环境卫生主管部门责令改正，并按照以下规定处以罚款：
（一）违反第一项规定，混装、混运生活垃圾的，处五千元以上二万元以下罚款；未在运输车辆外部清晰标示所运输生活垃圾的类别的，处五百元以上二千元以下罚款；
（二）违反第二项规定，在运输过程中沿途滴漏污水的，处二千元以上一万元以下罚款；
（三）违反第三项规定，未按照规定的时间运输生活垃圾的，处五百元以上二千元以下罚款；
（四）违反第四项规定，垃圾转运站的生活垃圾未密闭存放或者存放时间超过二十四小时的，处五千元以上一万元以下罚款；
（五）违反第六项规定，运输车辆未安装卫星定位和监控系统，或者未保持定位和监控系统正常运行的，处一千元以上五千元以下罚款。
任一情形 · 「违反本条例第二十三条规定，从事生活垃圾运输的单位有下列情形之一的，由城市管理综合行政执法部门或者县环境卫生主管部门责令改正，并按照以下规定处以罚款：」
-/
def check_6a263c1c4962_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6a263c1c4962_50 (x1 x2 x3 x4 x5 : Bool) :
    check_6a263c1c4962_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6a263c1c4962_50, and_assoc]
example : (check_6a263c1c4962_50 false false false false false, check_6a263c1c4962_50 false false false false true, check_6a263c1c4962_50 true false false false false) =
    (false, true, true) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文
第五十一条　违反本条例第二十六条第一款规定，生活垃圾处置单位具有下列情形之一的，由有关部门按照以下规定处理：
（一）违反第五项规定，未委托具有相应检测资质的单位定期进行环境监测的，由生态环境主管部门责令改正，处二千元以上五千元以下罚款；拒不改正的，处五千元以上三万元以下罚款；未报告监测结果的，由环境卫生主管部门或者生态环境主管部门责令改正；拒不改正的，处一万元以上二万元以下罚款；
（二）违反第八项规定，未如实完整记录处置生活垃圾过程中排放的废水、废气、废渣、噪声等污染物的情况的，由生态环境主管部门责令限期改正；逾期不改正的，处三万元以上五万元以下罚款。
违反本条例第二十六条第二款规定，生活垃圾处置单位擅自停业、歇业的，由城市管理综合行政执法部门或者县环境卫生主管部门责令改正，并处十万元以上一百万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_6a263c1c4962_51 := inBand 200000 500000
theorem rule_6a263c1c4962_51 (fen : Nat) :
    check_6a263c1c4962_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_6a263c1c4962_51 199999, check_6a263c1c4962_51 200000, check_6a263c1c4962_51 500000, check_6a263c1c4962_51 500001) =
    (false, true, true, false) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第十四条　电动自行车所有人应当自购车之日起三十日内，向公安机关交通管理部门申请办理注册登记，交验车辆，并提交下列材料：
（一）车辆所有人的身份证明；
（二）购车发票或者车辆合法来历证明；
（三）产品合格证。
对申请材料齐全的电动自行车，公安机关交通管理部门应当对车辆进行确认后，办理注册登记，免费核发电动自行车号牌和行驶证；申请材料不齐全的，应当一次性告知需要补充的材料。
公安机关交通管理部门应当制作电动自行车行驶证电子信息，经电动自行车所有人认证后形成电子行驶证。电子行驶证与行驶证具有同等法律效力。
公安机关交通管理部门在办理电动自行车注册登记时，应当对电动自行车所有人进行道路交通安全教育。
日数余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def check_35a80e532b79_14 := remaining .day 30
theorem rule_35a80e532b79_14 (used : Nat) :
    (∃ r : Int, check_35a80e532b79_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35a80e532b79_14 .day 29, check_35a80e532b79_14 .day 30, check_35a80e532b79_14 .day 31, check_35a80e532b79_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第十六条　有下列情形之一的，公安机关交通管理部门不予注册登记：
（一）购车发票、电动自行车来历证明、产品合格证被涂改或者与车辆信息不符的；
（二）购车发票未载明车辆的品牌、型号、整车编码、电动机编码的；
（三）车辆未经强制性产品认证的；
（四）电动自行车的铭牌、整车编码或者电动机编码有凿改、挖补、打磨痕迹，或者有增加垫片、另行刻印等篡改情形的；
（五）法律、法规、规章规定不予办理注册登记的其他情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门不予注册登记：」
-/
def check_35a80e532b79_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_35a80e532b79_16 (x1 x2 x3 x4 x5 : Bool) :
    check_35a80e532b79_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_35a80e532b79_16, and_assoc]
example : (check_35a80e532b79_16 false false false false false, check_35a80e532b79_16 false false false false true, check_35a80e532b79_16 true false false false false) =
    (false, true, true) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第十七条　电动自行车的号牌、行驶证丢失或者损毁的，车辆所有人应当在三十日内向登记机关申请补领或者换领。补领或者换领车辆号牌、行驶证前，电动自行车不得在道路上行驶。
日数余量 · 「三十日内」
-/
def check_35a80e532b79_17 := remaining .day 30
theorem rule_35a80e532b79_17 (used : Nat) :
    (∃ r : Int, check_35a80e532b79_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35a80e532b79_17 .day 29, check_35a80e532b79_17 .day 30, check_35a80e532b79_17 .day 31, check_35a80e532b79_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第十八条　已注册登记的电动自行车所有权发生转移的，当事人应当自车辆交付之日起三十日内携带双方身份证明、车辆及其号牌、行驶证，向登记机关申请办理转移登记。
日数余量 · 「自车辆交付之日起三十日内」
-/
def check_35a80e532b79_18 := remaining .day 30
theorem rule_35a80e532b79_18 (used : Nat) :
    (∃ r : Int, check_35a80e532b79_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35a80e532b79_18 .day 29, check_35a80e532b79_18 .day 30, check_35a80e532b79_18 .day 31, check_35a80e532b79_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第十九条　已注册登记的电动自行车更换电动机或者车架的，车辆所有人应当自更换之日起三十日内携带本人身份证明、车辆及其号牌、行驶证向登记机关申请变更登记。逾期未办理变更登记的电动自行车，不得上道路行驶。
日数余量 · 「自更换之日起三十日内」
-/
def check_35a80e532b79_19 := remaining .day 30
theorem rule_35a80e532b79_19 (used : Nat) :
    (∃ r : Int, check_35a80e532b79_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35a80e532b79_19 .day 29, check_35a80e532b79_19 .day 30, check_35a80e532b79_19 .day 31, check_35a80e532b79_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第二十条　已注册登记的电动自行车被盗、遗失、灭失，或者有因质量原因退车、号牌有效期届满未予延续等情形的，车辆所有人应当在三十日内携带本人身份证明、行驶证向登记机关申请办理注销登记。
日数余量 · 「三十日内」
-/
def check_35a80e532b79_20 := remaining .day 30
theorem rule_35a80e532b79_20 (used : Nat) :
    (∃ r : Int, check_35a80e532b79_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35a80e532b79_20 .day 29, check_35a80e532b79_20 .day 30, check_35a80e532b79_20 .day 31, check_35a80e532b79_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第三十七条　违反本条例第八条规定，电动自行车销售者未按照要求在购车发票中载明电动自行车相关信息的，由市场监督管理部门责令改正，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_35a80e532b79_37 := inBand 100000 1000000
theorem rule_35a80e532b79_37 (fen : Nat) :
    check_35a80e532b79_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_35a80e532b79_37 99999, check_35a80e532b79_37 100000, check_35a80e532b79_37 1000000, check_35a80e532b79_37 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第四十三条　违反本条例第三十四条第一款第一项、第二项、第三项、第五项及第二款规定的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_35a80e532b79_43 := inBand 500000 5000000
theorem rule_35a80e532b79_43 (fen : Nat) :
    check_35a80e532b79_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_35a80e532b79_43 499999, check_35a80e532b79_43 500000, check_35a80e532b79_43 5000000, check_35a80e532b79_43 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第四十四条　有下列情形之一的，纳入个人信用记录管理：
（一）驾驶非法拼装、改装电动自行车，拒不恢复原状的；
（二）驾驶过渡期满或者号牌已被注销的不符合国家强制性标准的电动自行车上道路行驶，被行政处罚三次以上的。
任一情形 · 「有下列情形之一的，纳入个人信用记录管理：」
-/
def check_35a80e532b79_44 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_35a80e532b79_44 (x1 x2 : Bool) :
    check_35a80e532b79_44 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_35a80e532b79_44]
example : (check_35a80e532b79_44 false false, check_35a80e532b79_44 false true, check_35a80e532b79_44 true false) =
    (false, true, true) := by decide

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文
第二十五条　禁止下列扰乱社会急救医疗秩序的行为：
（一）擅自设立急救医疗中心、急救医疗站（点）或者冒用急救医疗中心、急救医疗站（点）名义开展社会急救医疗活动；
（二）擅自设置其他形式的急救电话；
（三）拨打“120”特别服务电话提供虚假信息、恶意呼救；
（四）阻碍执行急救医疗任务的救护车通行；
（五）妨碍急救医护人员施救工作；
（六）法律、法规规定的其他扰乱社会急救医疗秩序的行为。
禁止行为 · 「禁止下列扰乱社会急救医疗秩序的行为：」
-/
def check_22dd605bb453_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_22dd605bb453_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_22dd605bb453_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_22dd605bb453_25, and_assoc]
example : (check_22dd605bb453_25 false false false false false false, check_22dd605bb453_25 false false false false false true, check_22dd605bb453_25 true false false false false false) =
    (false, true, true) := by decide

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文
第三十五条　违反本条例第十六条第三款规定和第十九条规定，急救医疗站（点）拒绝出诊或者拒治、拒运伤病员或者接诊医疗机构拒绝收治转送的伤病员的，由卫生健康主管部门责令改正，并可处以5000元以上20000元以下的罚款；造成严重后果的，处以20000元以上50000元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上20000元以下的罚款」
-/
def check_22dd605bb453_35 := inBand 500000 2000000
theorem rule_22dd605bb453_35 (fen : Nat) :
    check_22dd605bb453_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_22dd605bb453_35 499999, check_22dd605bb453_35 500000, check_22dd605bb453_35 2000000, check_22dd605bb453_35 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第十八条　保护范围内禁止下列行为：
（一）擅自拦河筑坝，围垦、填埋、占用湿地或者改变湿地用途；
（二）擅自挖塘、采砂、采矿、取土、烧荒；
（三）建设污染环境的生产设施、设置废弃物倾倒或者填埋场地，排放不符合国家标准的废水、污水或者倾倒废弃物和污染物，投放有毒有害物质，在水体内清洗有毒有害污染物；
（四）使用围堤进行水产养殖以及规模化畜禽养殖；
（五）猎捕、杀害、买卖野生保护动物，捡拾、损坏鸟卵或者破坏野生动物栖息的巢、穴、洞；
（六）破坏湿地植被，擅自挖掘、采集国家重点保护野生植物；
（七）法律、法规禁止的其他破坏湿地的行为。
禁止行为 · 「保护范围内禁止下列行为：」
-/
def check_c5f3aacb4d97_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c5f3aacb4d97_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c5f3aacb4d97_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c5f3aacb4d97_18, and_assoc]
example : (check_c5f3aacb4d97_18 false false false false false false false, check_c5f3aacb4d97_18 false false false false false false true, check_c5f3aacb4d97_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第十九条　除本条例第十八条规定禁止的行为外，湿地公园还禁止下列行为：
（一）使用网箱、拦网进行水产养殖；
（二）炸鱼、毒鱼、电鱼或者使用迷魂阵、地笼、大缯等破坏渔业资源的捕捞方法，或者用禁用的渔具进行捕捞，或者在禁渔期、禁渔区内进行捕捞；
（三）擅自设置广告，安装、铺设管（杆）线等设施；
（四）焚烧农业废弃物、垃圾；
（五）燃放烟花爆竹以及许愿灯、孔明灯等使用明火的灯具；
（六）损坏树木、绿地及擅自采摘花草、果实；
（七）损毁环境卫生设施和安全设施等公共设施。
禁止行为 · 「除本条例第十八条规定禁止的行为外，湿地公园还禁止下列行为：」
-/
def check_c5f3aacb4d97_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c5f3aacb4d97_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c5f3aacb4d97_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c5f3aacb4d97_19, and_assoc]
example : (check_c5f3aacb4d97_19 false false false false false false false, check_c5f3aacb4d97_19 false false false false false false true, check_c5f3aacb4d97_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第三十三条　违反本条例第十九条规定，有下列情形之一的，由管理机构责令停止违法行为、限期改正、恢复原状或者采取其他补救措施，并处以罚款：
（一）擅自设置广告或者安装、铺设管（杆）线等设施，处每处一千元以上五千元以下罚款；
（二）损毁环境卫生设施和安全设施等公共设施的，赔偿损失，处一百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款；
（三）焚烧农业废弃物、垃圾的，处五百元以上二千元以下的罚款；
（四）燃放烟花爆竹以及许愿灯、孔明灯等使用明火的灯具的，处一百元以上五百元以下罚款。
任一情形 · 「违反本条例第十九条规定，有下列情形之一的，由管理机构责令停止违法行为、限期改正、恢复原状或者采取其他补救措施，并处以罚款：」
-/
def check_c5f3aacb4d97_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c5f3aacb4d97_33 (x1 x2 x3 x4 : Bool) :
    check_c5f3aacb4d97_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c5f3aacb4d97_33, and_assoc]
example : (check_c5f3aacb4d97_33 false false false false, check_c5f3aacb4d97_33 false false false true, check_c5f3aacb4d97_33 true false false false) =
    (false, true, true) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第三十四条　违反本条例第二十条第二款规定，在湿地公园内新增使用燃油机动船只的，由管理机构责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c5f3aacb4d97_34 := inBand 100000 1000000
theorem rule_c5f3aacb4d97_34 (fen : Nat) :
    check_c5f3aacb4d97_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c5f3aacb4d97_34 99999, check_c5f3aacb4d97_34 100000, check_c5f3aacb4d97_34 1000000, check_c5f3aacb4d97_34 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第三十五条　违反本条例第二十二条第二款规定新建坟墓的，由所在地的镇人民政府或者管理机构责令改正、恢复原状；拒不改正的，处每座坟墓一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c5f3aacb4d97_35 := inBand 100000 1000000
theorem rule_c5f3aacb4d97_35 (fen : Nat) :
    check_c5f3aacb4d97_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c5f3aacb4d97_35 99999, check_c5f3aacb4d97_35 100000, check_c5f3aacb4d97_35 1000000, check_c5f3aacb4d97_35 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第三十六条　违反本条例第二十三条规定，不采取污染防治和水土保持措施进行施工的，由所在地的镇人民政府或者管理机构责令停工，处五千元以上五万元以下罚款；施工结束后不恢复生态环境的，责令限期恢复原状或者采取其他补救措施，处一万元以上五万元以下罚款；情节严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c5f3aacb4d97_36 := inBand 500000 5000000
theorem rule_c5f3aacb4d97_36 (fen : Nat) :
    check_c5f3aacb4d97_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c5f3aacb4d97_36 499999, check_c5f3aacb4d97_36 500000, check_c5f3aacb4d97_36 5000000, check_c5f3aacb4d97_36 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第三十七条　违反本条例第二十八条第二款规定，不符合服务网点布局规划或者乱搭乱盖设施、乱摆卖的，由管理机构责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_c5f3aacb4d97_37 := inBand 20000 200000
theorem rule_c5f3aacb4d97_37 (fen : Nat) :
    check_c5f3aacb4d97_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c5f3aacb4d97_37 19999, check_c5f3aacb4d97_37 20000, check_c5f3aacb4d97_37 200000, check_c5f3aacb4d97_37 200001) =
    (false, true, true, false) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第三十八条　违反本条例第二十九条规定，造成生态环境破坏的，由管理机构责令限期恢复原状或者采取其他补救措施，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c5f3aacb4d97_38 := inBand 1000000 5000000
theorem rule_c5f3aacb4d97_38 (fen : Nat) :
    check_c5f3aacb4d97_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c5f3aacb4d97_38 999999, check_c5f3aacb4d97_38 1000000, check_c5f3aacb4d97_38 5000000, check_c5f3aacb4d97_38 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文
第十六条　本规定自2023年9月1日起施行。
施行日 · 「本规定自2023年9月1日起施行。」
-/
def check_cdbf14db2846_16 := reached 20230901
theorem rule_cdbf14db2846_16 (d : Nat) (h : check_cdbf14db2846_16 d) (later : Nat) (le : d ≤ later) :
    check_cdbf14db2846_16 later := reached_later h le
example : ¬ check_cdbf14db2846_16 20230831 ∧ check_cdbf14db2846_16 20230901 := by
  unfold check_cdbf14db2846_16 reached
  decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第十五条　对已建的违法建（构）筑物，查处机关应当在确认违法建（构）筑物后一个工作日内，通知利用违法建（构）筑物作为生产经营场所的单位和个人，并通知公共服务单位停止提供服务，公共服务单位应当自接到通知后三个工作日内停止提供服务。
工作日数余量 · 「一个工作日内」
-/
def check_c3eb31063bae_15 := remaining .workday 1
theorem rule_c3eb31063bae_15 (used : Nat) :
    (∃ r : Int, check_c3eb31063bae_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_c3eb31063bae_15 .workday 0, check_c3eb31063bae_15 .workday 1, check_c3eb31063bae_15 .workday 2, check_c3eb31063bae_15 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第十七条　违法建设无法采取改正措施消除对规划实施的影响的，查处机关应当依法作出限期拆除决定。
违法建设有下列情形之一的，属于无法采取改正措施消除对规划实施的影响：
（一）侵占城乡规划法明确禁止擅自改变用途的用地的；
（二）占用基本农田或者具有其他不符合土地利用总体规划的情形的；
（三）危及防洪、消防、人防等防灾设施正常运行，给公共安全造成隐患的；
（四）擅自改变或者突破强制性规划控制指标的；
（五）在具有革命历史纪念意义或者科学文化价值的建筑物、文物古迹、风景名胜保护范围内进行建设的；
（六）其他无法采取改正措施消除对规划实施的影响的。
查处机关难以认定违法建设是否属于无法采取改正措施消除对规划实施的影响的，应当书面征询城乡规划行政主管部门的意见，城乡规划行政主管部门应当在五个工作日内作出书面答复，情况复杂的可延长至十五个工作日。
工作日数余量 · 「五个工作日内」
-/
def check_c3eb31063bae_17 := remaining .workday 5
theorem rule_c3eb31063bae_17 (used : Nat) :
    (∃ r : Int, check_c3eb31063bae_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c3eb31063bae_17 .workday 4, check_c3eb31063bae_17 .workday 5, check_c3eb31063bae_17 .workday 6, check_c3eb31063bae_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第二十一条　查处机关作出限期拆除决定后，当事人逾期不拆除的，具有强制拆除权的机关应当在二个工作日内，同时在违法建设项目的显著位置和本级人民政府、本单位门户网站或者市级公开发行的报刊上张贴或者刊登催告书，催告限期拆除；催告期不少于三日，最长不超过七日。
经催告仍不自行拆除的，依法作出强制拆除决定，同时公告限定当事人在三日内自行拆除。当事人逾期不拆除的，具有强制拆除权的机关应当按照法定程序实施强制拆除。
工作日数余量 · 「二个工作日内」
-/
def check_c3eb31063bae_21 := remaining .workday 2
theorem rule_c3eb31063bae_21 (used : Nat) :
    (∃ r : Int, check_c3eb31063bae_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_c3eb31063bae_21 .workday 1, check_c3eb31063bae_21 .workday 2, check_c3eb31063bae_21 .workday 3, check_c3eb31063bae_21 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第二十二条　实施强制拆除的机关应当责令当事人限期自行搬出违法建（构）筑物内的财物。当事人逾期不搬出财物的，实施强制拆除前应当通知当事人，同时邀请基层组织代表或者公证机关到场见证，对相关财物进行登记，并将物品和清单当场交付当事人。
当事人拒不到场的，通知其十日内到指定地点领取违法建构（筑）物内搬出的财物。逾期不领取的，实施强制拆除的机关应当在十个工作日内移交财政等有关部门参照本市处理查封扣押物品的相关规定进行处理。鲜活物品和其他不易保管的物品，可先行拍卖或者变卖。
工作日数余量 · 「十个工作日内」
-/
def check_c3eb31063bae_22 := remaining .workday 10
theorem rule_c3eb31063bae_22 (used : Nat) :
    (∃ r : Int, check_c3eb31063bae_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c3eb31063bae_22 .workday 9, check_c3eb31063bae_22 .workday 10, check_c3eb31063bae_22 .workday 11, check_c3eb31063bae_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第二十六条　违反本条例规定，自用或者向他人提供违法建（构）筑物作为生产经营场所的，责令改正，没收违法所得，并处以三千元以上一万元以下罚款；情节严重的，并处以一万元以上十万元以下罚款。明知是违法建（构）筑物而使（租）用该场地作为生产经营场所的，责令改正，没收违法所得，并处以一千元以上五千元以下罚款；情节严重的，并处以五千元以上五万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_c3eb31063bae_26 := inBand 300000 1000000
theorem rule_c3eb31063bae_26 (fen : Nat) :
    check_c3eb31063bae_26 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_c3eb31063bae_26 299999, check_c3eb31063bae_26 300000, check_c3eb31063bae_26 1000000, check_c3eb31063bae_26 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第二十七条　违反本条例规定，供水、供电、管道燃气等公共服务单位为违法建设提供相关服务或者未按要求停止提供服务的，由查处机关责令改正，没收违法所得，并处一万元以上五万元以下罚款。其他单位和个人向违法建设提供水、电接驳的，由查处机关处以二千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c3eb31063bae_27 := inBand 1000000 5000000
theorem rule_c3eb31063bae_27 (fen : Nat) :
    check_c3eb31063bae_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c3eb31063bae_27 999999, check_c3eb31063bae_27 1000000, check_c3eb31063bae_27 5000000, check_c3eb31063bae_27 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第二十八条　违反本条例规定，施工单位承建违法建设项目的，由建设行政主管部门依法处罚，并将有资质的施工单位的违法行为记入建筑企业信用信息档案。个人承建违法建设项目的，由建设行政主管部门没收违法所得，并处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c3eb31063bae_28 := inBand 100000 1000000
theorem rule_c3eb31063bae_28 (fen : Nat) :
    check_c3eb31063bae_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c3eb31063bae_28 99999, check_c3eb31063bae_28 100000, check_c3eb31063bae_28 1000000, check_c3eb31063bae_28 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第八条　占用城市道路影响交通的，申请人申请城市道路临时占用许可时应当同时提交交通组织方案，审批部门应当就交通组织方案征求公安机关交通管理部门的意见。公安机关交通管理部门应当在三个工作日内反馈意见。
申请人取得许可后，应当按照审定的交通组织方案设置、维护临时交通安全设施。占道结束后，申请人应当恢复道路原有的交通安全设施，并经有关部门验收合格后方可恢复道路通行。
工作日数余量 · 「三个工作日内」
-/
def check_c0ea741b3101_8 := remaining .workday 3
theorem rule_c0ea741b3101_8 (used : Nat) :
    (∃ r : Int, check_c0ea741b3101_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c0ea741b3101_8 .workday 2, check_c0ea741b3101_8 .workday 3, check_c0ea741b3101_8 .workday 4, check_c0ea741b3101_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第三十二条　驾驶电动自行车、残疾人机动轮椅车不得有下列行为：
（一）以手持方式使用通讯工具，手离车把、手中持物或者在车把上悬挂物品，以及吸烟、饮食等妨碍安全驾驶的行为；
（二）向道路上抛撒物品。
禁止行为 · 「驾驶电动自行车、残疾人机动轮椅车不得有下列行为：」
-/
def check_c0ea741b3101_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c0ea741b3101_32 (x1 x2 : Bool) :
    check_c0ea741b3101_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c0ea741b3101_32]
example : (check_c0ea741b3101_32 false false, check_c0ea741b3101_32 false true, check_c0ea741b3101_32 true false) =
    (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第三十九条　申办机动车驾驶证、行驶证的，申请人应当提供住所地址（经常居住地与住所地不一致的，提供经常居住地地址）、移动电话号码、电子邮箱等联系方式，并确定其中一种联系方式作为接收公安机关交通管理部门信息通知的方式。
机动车所有人、驾驶人的住址、联系方式等信息变更的，应当在变更后三十日内向公安机关交通管理部门车辆管理所申请备案。
日数余量 · 「三十日内」
-/
def check_c0ea741b3101_39 := remaining .day 30
theorem rule_c0ea741b3101_39 (used : Nat) :
    (∃ r : Int, check_c0ea741b3101_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c0ea741b3101_39 .day 29, check_c0ea741b3101_39 .day 30, check_c0ea741b3101_39 .day 31, check_c0ea741b3101_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第四十条　有下列情形之一的，公安机关交通管理部门应当通过当事人指定的通知方式以及公共信息平台、微信等公众服务方式，对在本市注册登记的驾驶人、机动车所有人或者管理人进行提醒：
（一）道路交通安全违法行为记分达九分及以上的；
（二）逾期未办理机动车驾驶证审验、换发手续的；
（三）逾期未办理车辆安全技术检验手续的；
（四）机动车临近报废期的；
（五）法律、法规、规章规定的其他需要提醒的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当通过当事人指定的通知方式以及公共信息平台、微信等公众服务方式，对在本市注册登记的驾驶人、机动车所有人或者管理人进行提醒：」
-/
def check_c0ea741b3101_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c0ea741b3101_40 (x1 x2 x3 x4 x5 : Bool) :
    check_c0ea741b3101_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c0ea741b3101_40, and_assoc]
example : (check_c0ea741b3101_40 false false false false false, check_c0ea741b3101_40 false false false false true, check_c0ea741b3101_40 true false false false false) =
    (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第四十三条　公安机关交通管理部门应当在十五日内将交通技术监控设备记录的道路交通安全违法行为记录告知当事人。
当事人对交通技术监控设备记录的道路交通安全违法行为提出书面异议的，公安机关交通管理部门应当自收到异议之日起十个工作日内复核。下列情形的道路交通安全违法记录，公安机关交通管理部门应当予以消除：
（一）警车、消防车、救护车、工程救险车执行紧急任务，以及其他车辆因避让前述执行紧急任务的车辆造成的；
（二）机动车被盗抢期间发生的；
（三）因救助危难或者紧急避险造成的；
（四）现场已被交通警察处理的；
（五）因交通信号指示不一致造成的；
（六）不能清晰、准确地反映机动车类型、号牌、外观等特征以及违法时间、地点、事实的；
（七）因机动车号牌信息错误造成的；
（八）因其他车辆使用伪造、变造机动车号牌发生违法行为造成合法机动车被记录的；
（九）其他应当消除的情形。
日数余量 · 「十五日内」
-/
def check_c0ea741b3101_43 := remaining .day 15
theorem rule_c0ea741b3101_43 (used : Nat) :
    (∃ r : Int, check_c0ea741b3101_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c0ea741b3101_43 .day 14, check_c0ea741b3101_43 .day 15, check_c0ea741b3101_43 .day 16, check_c0ea741b3101_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第五十条　违反本条例第八条第二款、第九条规定，未按照审定的交通组织方案设置、维护临时交通安全设施，以及未按规定设置相应的警示标志或者采取安全防范措施的，责令限期改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c0ea741b3101_50 := inBand 100000 1000000
theorem rule_c0ea741b3101_50 (fen : Nat) :
    check_c0ea741b3101_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c0ea741b3101_50 99999, check_c0ea741b3101_50 100000, check_c0ea741b3101_50 1000000, check_c0ea741b3101_50 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第五十一条　违反本条例第十一条规定，未按规定设置出入口机动车道匝的，由规划行政主管部门责令限期改正；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c0ea741b3101_51 := inBand 500000 2000000
theorem rule_c0ea741b3101_51 (fen : Nat) :
    check_c0ea741b3101_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c0ea741b3101_51 499999, check_c0ea741b3101_51 500000, check_c0ea741b3101_51 2000000, check_c0ea741b3101_51 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第五十七条　违反本条例规定，有下列行为之一的，责令改正，处五十元罚款：
（一）违反第二十三条第二款规定，非机动车未根据信号灯指示行驶，并避让被放行的车辆、行人的；
（二）违反第二十九条规定，电动自行车驾驶人未按规定开启转向灯、前照灯的；
（三）违反第三十条规定，残疾人机动轮椅车驾驶人未随身携带车辆行驶证的；
（四）违反第三十二条规定，电动自行车、残疾人机动轮椅车驾驶人有以手持方式使用通讯工具，手离车把、手中持物或者在车把上悬挂物品，以及吸烟、饮食等妨碍安全驾驶的行为，或者向道路上抛撒物品的。
任一情形 · 「违反本条例规定，有下列行为之一的，责令改正，处五十元罚款：」
-/
def check_c0ea741b3101_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c0ea741b3101_57 (x1 x2 x3 x4 : Bool) :
    check_c0ea741b3101_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c0ea741b3101_57, and_assoc]
example : (check_c0ea741b3101_57 false false false false, check_c0ea741b3101_57 false false false true, check_c0ea741b3101_57 true false false false) =
    (false, true, true) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第五十九条　违反本条例第四十五条规定，实施或者为实施扰乱道路交通安全管理行为提供中介服务，或者强迫、指使他人实施扰乱道路交通安全管理行为的，责令改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。有违法所得的，没收违法所得。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c0ea741b3101_59 := inBand 100000 500000
theorem rule_c0ea741b3101_59 (fen : Nat) :
    check_c0ea741b3101_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c0ea741b3101_59 99999, check_c0ea741b3101_59 100000, check_c0ea741b3101_59 500000, check_c0ea741b3101_59 500001) =
    (false, true, true, false) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第六十一条　电动自行车、残疾人机动轮椅车因道路交通安全违法行为被公安机关交通管理部门扣留的，违法行为人应当在十五日内到公安机关交通管理部门接受处理；因交通事故被公安机关交通管理部门扣留车辆的，驾驶人应当按交通警察指定的时间到公安机关交通管理部门接受处理。
日数余量 · 「十五日内」
-/
def check_c0ea741b3101_61 := remaining .day 15
theorem rule_c0ea741b3101_61 (used : Nat) :
    (∃ r : Int, check_c0ea741b3101_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c0ea741b3101_61 .day 14, check_c0ea741b3101_61 .day 15, check_c0ea741b3101_61 .day 16, check_c0ea741b3101_61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第六十二条　有下列情形之一的，纳入个人信用记录管理：
（一）饮酒后驾驶机动车的；
（二）未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间驾驶机动车的；
（三）由他人替代或者替代他人接受交通违法处罚的；
（四）发生交通事故后逃逸的；
（五）三次以上逾期不履行道路交通违法处罚决定的；
（六）在道路上驾驶机动车、非机动车进行互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全行为的；
（七）服用国家管制的精神药品或者麻醉药品仍继续驾驶机动车的；
（八）驾驶载客汽车载人超过核定人数的；
（九）驾驶机动车、电动自行车、残疾人机动轮椅车上道路行驶未悬挂号牌或者故意遮挡、污损号牌的；
（十）违反交通管制规定强行通行，不听劝阻的。
任一情形 · 「有下列情形之一的，纳入个人信用记录管理：」
-/
def check_c0ea741b3101_62 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c0ea741b3101_62 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c0ea741b3101_62 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c0ea741b3101_62, and_assoc]
example : (check_c0ea741b3101_62 false false false false false false false false false false, check_c0ea741b3101_62 false false false false false false false false false true, check_c0ea741b3101_62 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文
第二十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_720546f42490_24 := reached 20240301
theorem rule_720546f42490_24 (d : Nat) (h : check_720546f42490_24 d) (later : Nat) (le : d ≤ later) :
    check_720546f42490_24 later := reached_later h le
example : ¬ check_720546f42490_24 20240229 ∧ check_720546f42490_24 20240301 := by
  unfold check_720546f42490_24 reached
  decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文
第二十六条　排放水污染物超过国家或者地方排放标准，或者超过重点污染物排放总量控制指标的，环境保护行政主管部门应当作出限期治理的决定，责令其限制生产、限制排放或者停产整治。
被责令限期治理的，应当向环境保护行政主管部门作出治理承诺，提交治理、整改方案，并定期报告实施进度。环境保护行政主管部门应当对排污单位在限期治理期间的水污染物排放情况实行跟踪检查，并将其违法信息记入社会诚信档案，及时向社会公布其名单。
限期治理期限届满，环境保护行政主管部门应当对被责令限期治理的排污单位的治理情况进行验收。限期治理提前完成的，排污单位也可以申请提前验收。环境保护行政主管部门应当在限期治理期限届满之日起或者接到提前验收申请之日起七个工作日内组织现场核查。对验收合格的，解除限期治理。
工作日数余量 · 「七个工作日内」
-/
def check_04302eb74247_26 := remaining .workday 7
theorem rule_04302eb74247_26 (used : Nat) :
    (∃ r : Int, check_04302eb74247_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_04302eb74247_26 .workday 6, check_04302eb74247_26 .workday 7, check_04302eb74247_26 .workday 8, check_04302eb74247_26 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文
第三十二条　违反本条例第十三条规定，不按照规定设置排污口、污水采样口或者标识牌的，由环境保护行政主管部门责令限期改正，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_04302eb74247_32 := inBand 300000 1000000
theorem rule_04302eb74247_32 (fen : Nat) :
    check_04302eb74247_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_04302eb74247_32 299999, check_04302eb74247_32 300000, check_04302eb74247_32 1000000, check_04302eb74247_32 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文
第三十三条　违反本条例第十八条规定，将未经预处理的污水、废水排入城镇污水集中处理设施配套管网的，由环境保护行政主管部门责令限期改正，处以二万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五十万元以下罚款」
-/
def check_04302eb74247_33 := inBand 2000000 50000000
theorem rule_04302eb74247_33 (fen : Nat) :
    check_04302eb74247_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 48000000 :=
  offset_iff 2000000 50000000 fen (by decide)
example : (check_04302eb74247_33 1999999, check_04302eb74247_33 2000000, check_04302eb74247_33 50000000, check_04302eb74247_33 50000001) =
    (false, true, true, false) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文
第三十四条　违反本条例第十九条规定，以禁止的方式排放水污染物的，由环境保护行政主管部门处以二万元以上十万元以下的罚款；有其他严重情节的，可以报经有批准权的人民政府批准，责令停产整顿。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_04302eb74247_34 := inBand 2000000 10000000
theorem rule_04302eb74247_34 (fen : Nat) :
    check_04302eb74247_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_04302eb74247_34 1999999, check_04302eb74247_34 2000000, check_04302eb74247_34 10000000, check_04302eb74247_34 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文
第三十五条　违反本条例第二十五条规定，进行畜禽规模养殖和定点屠宰活动造成水环境污染的，分别由环境保护行政主管部门和水产畜牧兽医部门责令停止违法行为，处以五千元以上二万元以下罚款；进行畜禽非规模养殖活动造成水环境污染的，由水产畜牧兽医部门责令停止违法行为，处以二千元以上二万元以下罚款；向水体丢弃动物尸体和动物产品的，由水产畜牧兽医部门责令无害化处理，所需处理费用由违法行为人承担，可以处三千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_04302eb74247_35 := inBand 500000 2000000
theorem rule_04302eb74247_35 (fen : Nat) :
    check_04302eb74247_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_04302eb74247_35 499999, check_04302eb74247_35 500000, check_04302eb74247_35 2000000, check_04302eb74247_35 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文
第二十条　在饮用水水源准保护区范围内禁止下列行为：
（一）新建、改建、扩建印染、印花、造纸、制革、电镀、化工、冶炼、酿造、化肥、染料、农药等对水体污染严重的项目；
（二）新建、改建、扩建产生含汞、镉、铬、砷、铅、镍、氰化物、放射性等有毒有害物质的项目和设施；
（三）种植速生桉树；
（四）建设畜禽养殖场、养殖小区或者从事其他严重污染水源的养殖；
（五）其他严重污染水体的行为。
禁止行为 · 「在饮用水水源准保护区范围内禁止下列行为：」
-/
def check_0c6ee43ad832_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0c6ee43ad832_20 (x1 x2 x3 x4 x5 : Bool) :
    check_0c6ee43ad832_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0c6ee43ad832_20, and_assoc]
example : (check_0c6ee43ad832_20 false false false false false, check_0c6ee43ad832_20 false false false false true, check_0c6ee43ad832_20 true false false false false) =
    (false, true, true) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文
第二十二条　在饮用水水源一级保护区内，除禁止本条例第二十条、第二十一条规定的行为外，还禁止下列行为：
（一） 建设与供水设施和保护饮用水水源无关的建设项目；
（二）停靠与饮用水水源保护无关的船舶；
（三）种植农作物、从事捕捞活动、放养禽畜和网箱养殖；
（四）旅游、游泳、垂钓或者从事其他可能污染饮用水水体的活动。
禁止行为 · 「在饮用水水源一级保护区内，除禁止本条例第二十条、第二十一条规定的行为外，还禁止下列行为：」
-/
def check_0c6ee43ad832_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0c6ee43ad832_22 (x1 x2 x3 x4 : Bool) :
    check_0c6ee43ad832_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0c6ee43ad832_22, and_assoc]
example : (check_0c6ee43ad832_22 false false false false, check_0c6ee43ad832_22 false false false true, check_0c6ee43ad832_22 true false false false) =
    (false, true, true) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文
第三十四条　违反第十八条第三款规定，破坏、擅自移动保护区隔离设施、标志牌或者标志桩的，由水行政主管部门责令其限期改正，对个人处以一百元以上一千元以下罚款，对单位处以一千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_0c6ee43ad832_34 := inBand 10000 100000
theorem rule_0c6ee43ad832_34 (fen : Nat) :
    check_0c6ee43ad832_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_0c6ee43ad832_34 9999, check_0c6ee43ad832_34 10000, check_0c6ee43ad832_34 100000, check_0c6ee43ad832_34 100001) =
    (false, true, true, false) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文
第三十五条　违反本条例第二十条规定的，按下列规定处理：
（一）新建、改建、扩建对水体污染严重的建设项目及产生有毒有害物质的项目和设施的，由所在地人民政府责令关闭；
（二）种植速生桉树的，由林业行政主管部门处以每亩三千元罚款，并限期更新为适宜涵养水源的其他树种，逾期不更新的，由林业行政主管部门依法作出代履行决定并实施；
（三）从事其他严重污染水源的养殖的，由环境保护行政主管部门责令停止违法行为，处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0c6ee43ad832_35 := inBand 2000000 10000000
theorem rule_0c6ee43ad832_35 (fen : Nat) :
    check_0c6ee43ad832_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0c6ee43ad832_35 1999999, check_0c6ee43ad832_35 2000000, check_0c6ee43ad832_35 10000000, check_0c6ee43ad832_35 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文
第三十六条　违反第二十一条规定的，按下列规定处理：
（一）堆放危险废物和废弃物的，由环境保护行政主管部门责令其停止违法行为，限期采取治理措施，消除污染，处以一万元以上十万元以下罚款；
（二）淘金、采矿、开山采石的，由水行政主管部门或者国土资源行政主管部门责令其停止违法行为，处以一万元以上五万元以下罚款；情节严重的，处以五万元以上五十万元以下罚款；当事人在接受处理期间，继续实施上述违法行为的，可扣押其淘金、采矿船只和设备；
（三）围水造田和五度以上坡地开垦种植农作物的，由水行政主管部门责令其停止违法行为并恢复植被，处以一千元以上一万元以下罚款；情节严重的，处以一万元以上十万元以下罚款；
（四）停靠加油船的，由海事管理部门责令其立即驶离，处以一千元以上一万元以下罚款；
（五）建设屠宰场的，由畜牧水产部门责令限期改正，处以一万元以上五万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_0c6ee43ad832_36 := inBand 5000000 50000000
theorem rule_0c6ee43ad832_36 (fen : Nat) :
    check_0c6ee43ad832_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0c6ee43ad832_36 4999999, check_0c6ee43ad832_36 5000000, check_0c6ee43ad832_36 50000000, check_0c6ee43ad832_36 50000001) =
    (false, true, true, false) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文
第三十七条　违反本条例第二十二条规定的，按下列规定处理：
（一）在饮用水水源一级保护区内新建、扩建与供水设施和保护饮用水水源无关的建设项目的，由环境保护行政主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令限期拆除或者关闭；
（二）在饮用水水源一级保护区内停靠船舶的，由海事管理部门责令其立即驶离，并可处以一千元以上一万元以下罚款；
（三）在饮用水水源一级保护区内种植农作物的，由农业行政主管部门责令其停止违法行为，并可处以一百元以上一千元以下罚款；
（四）在饮用水水源一级保护区内从事捕捞活动、放养禽畜和网箱养殖的，由环境保护行政主管部门责令停止违法行为，处二万元以上十万元以下的罚款；
（五）在饮用水水源一级保护区内组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由环境保护行政主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由环境保护行政主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_0c6ee43ad832_37 := inBand 10000000 50000000
theorem rule_0c6ee43ad832_37 (fen : Nat) :
    check_0c6ee43ad832_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0c6ee43ad832_37 9999999, check_0c6ee43ad832_37 10000000, check_0c6ee43ad832_37 50000000, check_0c6ee43ad832_37 50000001) =
    (false, true, true, false) := by decide

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文
第三十三条　有下列情形之一的，不得使用横县茉莉花及其制品地理标志专用标志：
（一）生产者未获批准使用地理标志专用标志；
（二）产品不符合地理标志产品标准和管理规范要求；
（三）非横州市辖区内从事地理标志产品生产、加工的企业；
（四）地理标志产品的生产、加工企业在横州市辖区以外的车间、分厂、联营厂所加工的产品；
（五）法律、法规规定不得使用地理标志专用标志的其他情形。
任一情形 · 「有下列情形之一的，不得使用横县茉莉花及其制品地理标志专用标志：」
-/
def check_849bde8cc364_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_849bde8cc364_33 (x1 x2 x3 x4 x5 : Bool) :
    check_849bde8cc364_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_849bde8cc364_33, and_assoc]
example : (check_849bde8cc364_33 false false false false false, check_849bde8cc364_33 false false false false true, check_849bde8cc364_33 true false false false false) =
    (false, true, true) := by decide

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文
第四十六条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_849bde8cc364_46 := reached 20220101
theorem rule_849bde8cc364_46 (d : Nat) (h : check_849bde8cc364_46 d) (later : Nat) (le : d ≤ later) :
    check_849bde8cc364_46 later := reached_later h le
example : ¬ check_849bde8cc364_46 20211231 ∧ check_849bde8cc364_46 20220101 := by
  unfold check_849bde8cc364_46 reached
  decide

end LocalLaw.Supplement
