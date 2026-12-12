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

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第三十一条　违反本条例规定，燃气汽车加气站从事其他用途的加气充装的，由燃气行政主管部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_a85441047056_31 := inBand 3000000 20000000
theorem rule_a85441047056_31 (fen : Nat) :
    check_a85441047056_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_a85441047056_31 2999999, check_a85441047056_31 3000000, check_a85441047056_31 20000000, check_a85441047056_31 20000001) =
    (false, true, true, false) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第三十五条　 公民应当遵守社会卫生行为规范，维护公共场所环境卫生，不得有下列行为：
（一）随地吐痰、吐槟榔渣汁、吐口香糖、便溺；
（二）乱扔瓜果皮、纸屑、烟蒂、包装物等废弃物；
（三）乱倒生活垃圾、污水、粪便，随意丢弃动物尸体；
（四）从楼房和各种车辆上向外抛丢弃物；
（五）在城市道路、建筑物、构筑物、设施上乱涂写、乱刻画、乱张贴；
（六）在指定地点外堆放建筑垃圾；
（七）不及时清除所饲养宠物的粪便；
（八）其他影响公共场所环境卫生的行为。
禁止行为 · 「公民应当遵守社会卫生行为规范，维护公共场所环境卫生，不得有下列行为：」
-/
def check_6b5b02c7cf71_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6b5b02c7cf71_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6b5b02c7cf71_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6b5b02c7cf71_35, and_assoc]
example : (check_6b5b02c7cf71_35 false false false false false false false false, check_6b5b02c7cf71_35 false false false false false false false true, check_6b5b02c7cf71_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第四十五条　 违反本办法第二十二条第一款规定，单位在禁止吸烟场所未实行禁烟的，由城市管理行政执法部门给予警告，责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
违反本办法第二十二条第二款规定，在禁止吸烟场所放置吸烟器具和附有烟草广告的标志和物品的，由城市管理行政执法部门给予警告，责令限期改正；逾期不改正的，处一百元以上一千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6b5b02c7cf71_45 := inBand 100000 1000000
theorem rule_6b5b02c7cf71_45 (fen : Nat) :
    check_6b5b02c7cf71_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6b5b02c7cf71_45 99999, check_6b5b02c7cf71_45 100000, check_6b5b02c7cf71_45 1000000, check_6b5b02c7cf71_45 1000001) =
    (false, true, true, false) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第四十七条　 违反本办法第三十一条规定，卫生设施不符合国家卫生城市标准要求，有下列情形之一的，由卫生、食药监等行政管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款；情节严重，拒绝监督、拒不改正的，处一万元以上三万元以下的罚款：
（一）未按照规定设置与其经营规模、项目相适应的清洗、消毒、保洁、盥洗等设施设备和公共卫生间，或者擅自停止使用、拆除上述设施设备，或者挪作他用的；\
（二）未按照规定配备预防控制鼠、蚊、蝇和蟑螂的设施设备以及废弃物存放专用设施设备，或者擅自停止使用、拆除预防控制鼠、蚊、蝇、蟑螂的设施设备以及废弃物存放专用设施设备的。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6b5b02c7cf71_47 := inBand 100000 1000000
theorem rule_6b5b02c7cf71_47 (fen : Nat) :
    check_6b5b02c7cf71_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6b5b02c7cf71_47 99999, check_6b5b02c7cf71_47 100000, check_6b5b02c7cf71_47 1000000, check_6b5b02c7cf71_47 1000001) =
    (false, true, true, false) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第四十八条　 违反本办法第三十二条第一款第（二）项规定，有下列情形之一的，由城市管理行政执法部门责令限期改正；逾期不改正的，处二千元以上一万元以下的罚款；情节严重，对居民日常生活和身体健康造成严重不良影响的，处一万元以上二万元以下的罚款：
（一）环卫设施严重缺乏，无法保证正常环卫需求的；
（二）不履行公共厕所的清扫保洁义务或者不按规定清运、处理公共厕所垃圾和粪便的；
（三）生活垃圾未实现收集清运密闭化，有暴露垃圾、卫生死角的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6b5b02c7cf71_48 := inBand 200000 1000000
theorem rule_6b5b02c7cf71_48 (fen : Nat) :
    check_6b5b02c7cf71_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6b5b02c7cf71_48 199999, check_6b5b02c7cf71_48 200000, check_6b5b02c7cf71_48 1000000, check_6b5b02c7cf71_48 1000001) =
    (false, true, true, false) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第四十九条　 违反本办法第三十三条第二款规定，单位有能力履行住宅小区公共场所的卫生管理职责而拒不履行，卫生工作不符合本办法第三十二条第一款第（二）项要求的，由城市管理行政执法部门责令限期改正；逾期不改正的，处二千元以上一万元以下的罚款；情节严重，对居民日常生活和身体健康造成严重不良影响的，处一万元以上二万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6b5b02c7cf71_49 := inBand 200000 1000000
theorem rule_6b5b02c7cf71_49 (fen : Nat) :
    check_6b5b02c7cf71_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6b5b02c7cf71_49 199999, check_6b5b02c7cf71_49 200000, check_6b5b02c7cf71_49 1000000, check_6b5b02c7cf71_49 1000001) =
    (false, true, true, false) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第五十一条　 违反本办法第三十五条第（一）项至第（四）项规定的，由城市管理行政执法部门责令立即清除，处五十元的罚款。
违反本办法第三十五条第（五）项规定的，由城市管理行政执法部门责令清除，处二百元以上二千元以下的罚款。
违反本办法第三十五条第（六）项规定的，由城市管理行政执法部门责令立即清除，处二百元以上五百元以下的罚款。
违反本办法第三十五条第（七）项规定的，由城市管理行政执法部门责令饲养人立即清除，处五十元以上三百元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_6b5b02c7cf71_51 := inBand 20000 200000
theorem rule_6b5b02c7cf71_51 (fen : Nat) :
    check_6b5b02c7cf71_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_6b5b02c7cf71_51 19999, check_6b5b02c7cf71_51 20000, check_6b5b02c7cf71_51 200000, check_6b5b02c7cf71_51 200001) =
    (false, true, true, false) := by decide

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文
第三十六条　  生活垃圾分类投放管理责任人违反本办法第十九条第二项规定，未组织生活垃圾分类投放，或者未保持生活垃圾分类收集容器完好的，由综合行政执法部门责令限期改正；逾期不改正的，可处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_3275fa3ccb9d_36 := inBand 100000 500000
theorem rule_3275fa3ccb9d_36 (fen : Nat) :
    check_3275fa3ccb9d_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3275fa3ccb9d_36 99999, check_3275fa3ccb9d_36 100000, check_3275fa3ccb9d_36 500000, check_3275fa3ccb9d_36 500001) =
    (false, true, true, false) := by decide

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文
第三十七条　违反本办法第二十三条第一款规定，生活垃圾收集、运输单位将已分类的生活垃圾混合收集、运输的，由综合行政执法部门责令停止违法行为，限期改正，处一万元以上五万元以下的罚款；生活垃圾处置单位将已分类的生活垃圾混合处置的，由综合行政执法部门责令停止违法行为，限期改正，处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3275fa3ccb9d_37 := inBand 1000000 5000000
theorem rule_3275fa3ccb9d_37 (fen : Nat) :
    check_3275fa3ccb9d_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3275fa3ccb9d_37 999999, check_3275fa3ccb9d_37 1000000, check_3275fa3ccb9d_37 5000000, check_3275fa3ccb9d_37 5000001) =
    (false, true, true, false) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第九条　本办法颁布后60日内，质监部门应当会同公安交通、工商、环保部门，将符合国家标准的电动自行车产品编入《目录》，向社会公布电动自行车的生产厂家、产品种类、品牌、型号等。对《目录》作出修改的，应当重新公布。纳入《目录》管理的车型有效期3年。
质监部门应当会同公安交通、工商、环保部门及时公布《目录》中不符合国家标准的电动自行车产品，并将该产品从《目录》中删除。
日数余量 · 「60日内」
-/
def check_c6156c519629_9 := remaining .day 60
theorem rule_c6156c519629_9 (used : Nat) :
    (∃ r : Int, check_c6156c519629_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c6156c519629_9 .day 59, check_c6156c519629_9 .day 60, check_c6156c519629_9 .day 61, check_c6156c519629_9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第十四条　本办法施行前购买的电动自行车应当自本办法施行之日起90日内；本办法施行后购买的电动自行车应当自购车之日起15个工作日内，向市公安机关交通管理部门申请车辆注册登记。申请注册登记，应当现场交验车辆，并提供下列材料：
（一）车辆所有人的身份证明；
（二）车辆的来历凭证；
（三）车辆整车出厂合格证明；
（四）市人民政府规定的车辆其他注册登记证明。
市公安机关交通管理部门受理车辆注册登记申请后，除核实前款规定的材料外，还应当逐一核对《目录》中电动自行车产品的每一技术参数，参数与《目录》一致的，办理注册登记。参数与《目录》不一致的，市公安机关交通管理部门不予办理注册登记，并应当及时将该电动自行车产品名称、《目录》编号告知质监部门和工商部门。
质监部门和工商部门对市公安机关交通管理部门告知的参数与《目录》不一致的电动自行车产品，应当及时取证、查验并依法进行处理。
市公安机关交通管理部门在办理电动自行车注册登记时，可以对申请人进行道路交通安全法律、法规宣传教育。
日数余量 · 「自行车应当自本办法施行之日起90日内」
-/
def check_c6156c519629_14 := remaining .day 90
theorem rule_c6156c519629_14 (used : Nat) :
    (∃ r : Int, check_c6156c519629_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_c6156c519629_14 .day 89, check_c6156c519629_14 .day 90, check_c6156c519629_14 .day 91, check_c6156c519629_14 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第二十条　已注册登记的电动自行车、超标电动自行车，改变车身颜色，更换车身、车架，或者因质量问题更换整车的，车辆所有人应当在5个工作日内向市公安机关交通管理部门提交下列材料，交验车辆，申请变更登记：
（一）车辆所有人的身份证明；
（二）车辆的行驶证；
（三）属于因质量问题更换整车的，还应当出具生产企业或者经销商提供的有关证明。
工作日数余量 · 「5个工作日内」
-/
def check_c6156c519629_20 := remaining .workday 5
theorem rule_c6156c519629_20 (used : Nat) :
    (∃ r : Int, check_c6156c519629_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c6156c519629_20 .workday 4, check_c6156c519629_20 .workday 5, check_c6156c519629_20 .workday 6, check_c6156c519629_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第二十一条　已注册登记的电动自行车、超标电动自行车所有权发生转移的，现车辆所有人应当在车辆交付之日起15个工作日内，向市公安机关交通管理部门提交下列材料，交验车辆，申请转移登记：
（一）原车辆所有人和现车辆所有人的身份证明；
（二）原车辆的号牌、行驶证或者临时通行号牌、行驶证；
（三）车辆所有权转移的有关证明、凭证。
工作日数余量 · 「15个工作日内」
-/
def check_c6156c519629_21 := remaining .workday 15
theorem rule_c6156c519629_21 (used : Nat) :
    (∃ r : Int, check_c6156c519629_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c6156c519629_21 .workday 14, check_c6156c519629_21 .workday 15, check_c6156c519629_21 .workday 16, check_c6156c519629_21 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第二十二条　对符合规定条件的换领或者补领电动自行车、超标电动自行车行驶证和变更登记、转移登记的申请，市公安机关交通管理部门应当在2个工作日内办理完毕；对换领、补领号牌的，应当在15个工作日内办理完毕。
工作日数余量 · 「2个工作日内」
-/
def check_c6156c519629_22 := remaining .workday 2
theorem rule_c6156c519629_22 (used : Nat) :
    (∃ r : Int, check_c6156c519629_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_c6156c519629_22 .workday 1, check_c6156c519629_22 .workday 2, check_c6156c519629_22 .workday 3, check_c6156c519629_22 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第二十三条　已经注册登记的电动自行车、取得临时通行许可的超标电动自行车有下列情形之一的，车辆所有人应当向市公安机关交通管理部门申请注销登记：
（一）车辆灭失或者由于损坏不再使用的；
（二）因质量问题退车的；
（三）其他应当注销登记的情形。
任一情形 · 「已经注册登记的电动自行车、取得临时通行许可的超标电动自行车有下列情形之一的，车辆所有人应当向市公安机关交通管理部门申请注销登记：」
-/
def check_c6156c519629_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c6156c519629_23 (x1 x2 x3 : Bool) :
    check_c6156c519629_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c6156c519629_23, and_assoc]
example : (check_c6156c519629_23 false false false, check_c6156c519629_23 false false true, check_c6156c519629_23 true false false) =
    (false, true, true) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第四十四条　违反本办法第十一条第一款规定，电动自行车销售商未建立进货、销售台账的，由工商部门处1000元以上5000元以下罚款。
违反本办法第十一条第二款规定的，由工商部门处200元罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_c6156c519629_44 := inBand 100000 500000
theorem rule_c6156c519629_44 (fen : Nat) :
    check_c6156c519629_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c6156c519629_44 99999, check_c6156c519629_44 100000, check_c6156c519629_44 500000, check_c6156c519629_44 500001) =
    (false, true, true, false) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第四十五条　电动自行车生产企业、销售商、维修经营单位违反本办法第十二条规定的，由质监、工商部门按照各自职责分工，处2000元以上2万元以下的罚款，并收缴其违法装置。
使用电动自行车、超标电动自行车违反本办法第十二条规定的，处200元罚款，并收缴其违法装置。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_c6156c519629_45 := inBand 200000 2000000
theorem rule_c6156c519629_45 (fen : Nat) :
    check_c6156c519629_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c6156c519629_45 199999, check_c6156c519629_45 200000, check_c6156c519629_45 2000000, check_c6156c519629_45 2000001) =
    (false, true, true, false) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第四十六条　电动自行车销售商未按照本办法第十三条规定处置废旧电池的，由环保部门处5000元以上3万元以下罚款；逾期不按照要求处置的，由环保部门依法指定单位按照国家有关规定代为处置，处置费用由销售商承担。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_c6156c519629_46 := inBand 500000 3000000
theorem rule_c6156c519629_46 (fen : Nat) :
    check_c6156c519629_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c6156c519629_46 499999, check_c6156c519629_46 500000, check_c6156c519629_46 3000000, check_c6156c519629_46 3000001) =
    (false, true, true, false) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第五十二条　违反本办法第三十八条规定，使用电动自行车、超标电动自行车进行营业性旅客运输的，由交通行政主管部门处1000元以上2000元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_c6156c519629_52 := inBand 100000 200000
theorem rule_c6156c519629_52 (fen : Nat) :
    check_c6156c519629_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_c6156c519629_52 99999, check_c6156c519629_52 100000, check_c6156c519629_52 200000, check_c6156c519629_52 200001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第十条　电梯使用管理单位应当使用取得许可生产并经检验合格的电梯，在电梯投入使用前或者投入使用后三十日内向质监部门办理电梯使用登记，取得使用登记证书。
电梯使用管理单位发生变更的，电梯使用管理单位或者所有权人应当按照规定向质监部门办理变更登记。原电梯使用管理单位应当向新的电梯使用管理单位移交电梯安全技术档案。
日数余量 · 「三十日内」
-/
def check_fd313632330b_10 := remaining .day 30
theorem rule_fd313632330b_10 (used : Nat) :
    (∃ r : Int, check_fd313632330b_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fd313632330b_10 .day 29, check_fd313632330b_10 .day 30, check_fd313632330b_10 .day 31, check_fd313632330b_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第二十六条　发生电梯事故，有下列情形之一的，由质监部门对单位处五万元以上二十万元以下罚款；对主要负责人处一万元以上五万元以下罚款；主要负责人属于国家工作人员的，并依法给予处分：
（一）发生电梯事故时，不立即组织抢救或者在事故调查处理期间擅离职守或者逃匿的；
（二）对电梯事故迟报、谎报或者瞒报的。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_fd313632330b_26 := inBand 5000000 20000000
theorem rule_fd313632330b_26 (fen : Nat) :
    check_fd313632330b_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_fd313632330b_26 4999999, check_fd313632330b_26 5000000, check_fd313632330b_26 20000000, check_fd313632330b_26 20000001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第二十七条　电梯使用管理单位违反本规定第十条第一款、第十一条第五项和第十三条第一款规定，有下列情形之一的，由质监部门责令限期改正；逾期未改正的，责令停止使用有关电梯，处一万元以上十万元以下罚款:
（一）未按照规定在质监部门办理电梯使用登记的；
（二）未对电梯进行经常性维护保养和定期自行检查，并作出记录的；
（三）未建立电梯安全技术档案或者安全技术档案不符合规定要求的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_fd313632330b_27 := inBand 1000000 10000000
theorem rule_fd313632330b_27 (fen : Nat) :
    check_fd313632330b_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fd313632330b_27 999999, check_fd313632330b_27 1000000, check_fd313632330b_27 10000000, check_fd313632330b_27 10000001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第二十八条　电梯使用管理单位违反本规定第十一条第二项规定，未依法设置电梯安全管理机构或者配备电梯安全管理人员的，由质监部门责令限期改正，逾期未改正的，责令停止使用有关电梯或者停产停业整顿，处二万元以上十万元以下罚款；未对安全管理人员进行安全教育和技能培训的，由质监部门责令限期改正，逾期未改正的，责令停止使用有关电梯或者停产停业整顿，处一万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_fd313632330b_28 := inBand 2000000 10000000
theorem rule_fd313632330b_28 (fen : Nat) :
    check_fd313632330b_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fd313632330b_28 1999999, check_fd313632330b_28 2000000, check_fd313632330b_28 10000000, check_fd313632330b_28 10000001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第二十九条　电梯使用管理单位违反本规定第十一条第三项规定，未将电梯使用登记标志、定期检验标志置于电梯轿厢内显著位置的，由质监部门责令限期改正，逾期未改正的，责令停止使用有关电梯，处一万元以上十万元以下罚款；未将电梯警示标志、安全使用说明和安全注意事项置于电梯轿厢内显著位置的，由质监部门责令限期改正，逾期未改正的，责令停止使用有关电梯或者停产停业整顿，处二万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_fd313632330b_29 := inBand 1000000 10000000
theorem rule_fd313632330b_29 (fen : Nat) :
    check_fd313632330b_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fd313632330b_29 999999, check_fd313632330b_29 1000000, check_fd313632330b_29 10000000, check_fd313632330b_29 10000001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第三十条　电梯使用管理单位违反本规定第十一条第四项、第七项规定，有下列情形之一的，由质监部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款:
（一）电梯运行期间无值班人员在岗的；
（二）在电梯运载建筑材料、建筑垃圾以及大型家具、家电等易造成电梯损害的物品时，未采取有效的安全防护技术措施，或者未安排有关人员进行现场管理的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_fd313632330b_30 := inBand 1000000 10000000
theorem rule_fd313632330b_30 (fen : Nat) :
    check_fd313632330b_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fd313632330b_30 999999, check_fd313632330b_30 1000000, check_fd313632330b_30 10000000, check_fd313632330b_30 10000001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第三十一条　电梯使用管理单位违反本规定第十一条第八项规定，电梯出现故障或者发生异常情况，未对其进行全面检查、消除事故隐患，继续使用的，由质监部门责令停止使用有关电梯，处三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_fd313632330b_31 := inBand 3000000 30000000
theorem rule_fd313632330b_31 (fen : Nat) :
    check_fd313632330b_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_fd313632330b_31 2999999, check_fd313632330b_31 3000000, check_fd313632330b_31 30000000, check_fd313632330b_31 30000001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第三十二条　电梯使用管理单位违反本规定第十一条第十一项规定，未对学校、幼儿园、医院、车站、机场、客运码头、酒店、商场、体育场馆、展览馆、公园等公众聚集场所和人员密集场所的电梯实施实时监控并保存监控数据的，由质监部门责令限期改正；逾期未改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_fd313632330b_32 := inBand 2000000 5000000
theorem rule_fd313632330b_32 (fen : Nat) :
    check_fd313632330b_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_fd313632330b_32 1999999, check_fd313632330b_32 2000000, check_fd313632330b_32 5000000, check_fd313632330b_32 5000001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第三十三条　电梯维护保养单位违反本规定第十六条第三项、第四项规定，有下列情形之一的，由质监部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得：
（一）在维护保养期间未采取设置护栏、警示等现场安全防护措施的；
（二）未按规定对电梯进行清洁、润滑、调整和检查等维护保养的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_fd313632330b_33 := inBand 1000000 10000000
theorem rule_fd313632330b_33 (fen : Nat) :
    check_fd313632330b_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fd313632330b_33 999999, check_fd313632330b_33 1000000, check_fd313632330b_33 10000000, check_fd313632330b_33 10000001) =
    (false, true, true, false) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第三十七条　本规定自2018年6月1日起施行。
施行日 · 「本规定自2018年6月1日起施行。」
-/
def check_fd313632330b_37 := reached 20180601
theorem rule_fd313632330b_37 (d : Nat) (h : check_fd313632330b_37 d) (later : Nat) (le : d ≤ later) :
    check_fd313632330b_37 later := reached_later h le
example : ¬ check_fd313632330b_37 20180531 ∧ check_fd313632330b_37 20180601 := by
  unfold check_fd313632330b_37 reached
  decide

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文
第三十三条　市、区爱卫办应当建立病媒生物预防控制投诉处理制度，公布投诉电话，并应当自受理投诉之日起十五个工作日内将处理意见答复投诉人。
工作日数余量 · 「自受理投诉之日起十五个工作日内」
-/
def check_8d2962a991d6_33 := remaining .workday 15
theorem rule_8d2962a991d6_33 (used : Nat) :
    (∃ r : Int, check_8d2962a991d6_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_8d2962a991d6_33 .workday 14, check_8d2962a991d6_33 .workday 15, check_8d2962a991d6_33 .workday 16, check_8d2962a991d6_33 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文
第三十五条　违反本办法规定,有下列行为之一的，由市或者区爱卫办责令限期改正；逾期不改正的，由综合行政执法部门按照下列规定予以处罚：
（一）违反第十二条第二款的规定，机关、社会组织、企业事业单位、居民委员会、村民委员会等单位未建立日常的病媒生物预防控制制度、未采取有效措施清除病媒生物孳生地的，处一千元以上五千元以下的罚款；
（二）违反第十二条第三款的规定，病媒生物预防控制重点场所的经营管理单位未指定专人负责病媒生物的预防控制工作，或者未建立工作档案的，处二千元以上一万元以下的罚款；未按照规定设置相关病媒生物预防控制设施，或者擅自停止使用、拆除的，依照《海口市爱国卫生管理办法》等有关规定予以处罚；
（三）违反第十五条的规定，易孳生病媒生物场所的经营管理单位未将病媒生物密度控制在国家规定标准范围内的，处一千元以上一万元以下的罚款；
（四）违反第二十二条第二款的规定，无正当理由，单位或者个人拒不参加集中、统一的病媒生物预防控制活动的，对单位处五百元以上两千元以下的罚款，对个人处五十元以上五百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8d2962a991d6_35 := inBand 100000 500000
theorem rule_8d2962a991d6_35 (fen : Nat) :
    check_8d2962a991d6_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8d2962a991d6_35 99999, check_8d2962a991d6_35 100000, check_8d2962a991d6_35 500000, check_8d2962a991d6_35 500001) =
    (false, true, true, false) := by decide

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文
第三十六条　违反本办法第二十三条第二款的规定，拒绝市、区疾病预防控制机构的监测或者挪动监测器具的，由市或者区爱卫办责令改正；拒不改正的，由综合行政执法部门对单位或者个人处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_8d2962a991d6_36 := inBand 20000 100000
theorem rule_8d2962a991d6_36 (fen : Nat) :
    check_8d2962a991d6_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8d2962a991d6_36 19999, check_8d2962a991d6_36 20000, check_8d2962a991d6_36 100000, check_8d2962a991d6_36 100001) =
    (false, true, true, false) := by decide

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文
第十条　有下列情形之一且需要设立社区居委会的，其服务场所采取相应措施逐步解决：
（一）属单位型社区的，由单位按照标准解决社区居委会服务场所；单位特别困难的，市、区人民政府给予适当补助；
（二）属从国有企业剥离出来或者因国有企业改制等原因移交地方管理的社区，服务对象主要仍为原企业职工和家属的，由企业解决或者由企业在移交地方管理时一次性按照标准解决相应的社区居委会服务场所；企业特别困难的，市、区人民政府给予适当补助。
任一情形 · 「有下列情形之一且需要设立社区居委会的，其服务场所采取相应措施逐步解决：」
-/
def check_55762765ede7_10 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_55762765ede7_10 (x1 x2 : Bool) :
    check_55762765ede7_10 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_55762765ede7_10]
example : (check_55762765ede7_10 false false, check_55762765ede7_10 false true, check_55762765ede7_10 true false) =
    (false, true, true) := by decide

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文
第三十二条　科普组织、科普工作者及其他企业、个人在开展科普活动中不得有下列行为：
（一）进行有损社会公共利益或者扰乱社会秩序的活动；
（二）宣传封建迷信、反科学或者伪科学的内容；
（三）传播不健康、不文明的内容；
（四）变相骗取财物或违法推销产品；
（五）法律、法规禁止的其他行为。
禁止行为 · 「科普组织、科普工作者及其他企业、个人在开展科普活动中不得有下列行为：」
-/
def check_beea3571e9a6_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_beea3571e9a6_32 (x1 x2 x3 x4 x5 : Bool) :
    check_beea3571e9a6_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_beea3571e9a6_32, and_assoc]
example : (check_beea3571e9a6_32 false false false false false, check_beea3571e9a6_32 false false false false true, check_beea3571e9a6_32 true false false false false) =
    (false, true, true) := by decide

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文
第三十三条　本条例自2025年2月1日起施行。
施行日 · 「本条例自2025年2月1日起施行。」
-/
def check_199af14e04bf_33 := reached 20250201
theorem rule_199af14e04bf_33 (d : Nat) (h : check_199af14e04bf_33 d) (later : Nat) (le : d ≤ later) :
    check_199af14e04bf_33 later := reached_later h le
example : ¬ check_199af14e04bf_33 20250131 ∧ check_199af14e04bf_33 20250201 := by
  unfold check_199af14e04bf_33 reached
  decide

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文
第十七条　在美舍河保护管理范围内，禁止下列行为：
（一）建设畜禽养殖场、屠宰厂（场）；
（二）在水体清洗装贮过油类、有毒污染物的车辆或者容器；
（三）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物；
（四）在美舍河最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物；
（五）利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物；
（六）违法将污水排入雨水管网；
（七）破坏河道护岸、沿河栏杆、栈道、园林绿化设施等公共设施；
（八）炸鱼、毒鱼、电鱼以及在禁止区域内垂钓、围网鱼虾等水生动物；
（九）猎捕、惊吓鸟类，捡拾鸟蛋，毁巢，干扰鸟类觅食、繁殖；
（十）擅自砍伐、移植树木，偷盗、践踏或者损毁树木花草；
（十一）擅自采摘椰子、芒果等园林景观树木的果实；
（十二）其他破坏美舍河河道、生态环境以及相关设施的行为。
禁止行为 · 「在美舍河保护管理范围内，禁止下列行为：」
-/
def check_c31ffc7ce71c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_c31ffc7ce71c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_c31ffc7ce71c_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_c31ffc7ce71c_17, and_assoc]
example : (check_c31ffc7ce71c_17 false false false false false false false false false false false false, check_c31ffc7ce71c_17 false false false false false false false false false false false true, check_c31ffc7ce71c_17 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文
第二十五条　本规定自2018年1月1日起施行。
施行日 · 「本规定自2018年1月1日起施行。」
-/
def check_c31ffc7ce71c_25 := reached 20180101
theorem rule_c31ffc7ce71c_25 (d : Nat) (h : check_c31ffc7ce71c_25 d) (later : Nat) (le : d ≤ later) :
    check_c31ffc7ce71c_25 later := reached_later h le
example : ¬ check_c31ffc7ce71c_25 20171231 ∧ check_c31ffc7ce71c_25 20180101 := by
  unfold check_c31ffc7ce71c_25 reached
  decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文
第二十条　城镇违法建筑自行拆除后，违法建筑建设单位或者个人应当在15个工作日内清理现场。逾期未清理的，由城管执法部门责令限期清理，逾期仍未清理的，由城管执法部门代履行或者委托没有利害关系的第三人代履行，费用按照清理成本合理确定，由违法建筑建设单位或者个人承担，并处以2000元以上2万元以下的罚款；建筑垃圾造成严重环境污染或者严重堵塞交通等后果的，对建设单位处以5000元以上5万元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_8ed4966f512e_20 := inBand 200000 2000000
theorem rule_8ed4966f512e_20 (fen : Nat) :
    check_8ed4966f512e_20 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8ed4966f512e_20 199999, check_8ed4966f512e_20 200000, check_8ed4966f512e_20 2000000, check_8ed4966f512e_20 2000001) =
    (false, true, true, false) := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文
第二十四条　违法建筑建设单位或者个人或者其他相关人员有下列情形之一的，由公安机关依法查处：
（一）隐藏、转移、变卖或者损毁执法部门依法查封的财物的；
（二）阻碍或者组织、策划、教唆、煽动群众阻碍执法部门依法查处、查封、强制拆除违法建筑的；
（三）其他妨碍执法人员依法执行公务的。
任一情形 · 「违法建筑建设单位或者个人或者其他相关人员有下列情形之一的，由公安机关依法查处：」
-/
def check_8ed4966f512e_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8ed4966f512e_24 (x1 x2 x3 : Bool) :
    check_8ed4966f512e_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8ed4966f512e_24, and_assoc]
example : (check_8ed4966f512e_24 false false false, check_8ed4966f512e_24 false false true, check_8ed4966f512e_24 true false false) =
    (false, true, true) := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文
第二十六条　供水、供电、供气、生产销售商品混凝土等企业违反本规定第十二条第（二）项规定对违法在建项目提供服务或者商品的，由城管执法部门责令停止提供服务或者商品，没收违法所得；拒不停止提供服务或者商品的，处以5万元以上10万元以下的罚款。
建设工程设计、施工单位违反本规定第十二条第（三）、（四）项规定对违法建设项目提供服务或者施工的，由城管执法部门责令停止服务或者施工，没收违法所得；拒不停止服务或者施工的，处以1万元以上5万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_8ed4966f512e_26 := inBand 5000000 10000000
theorem rule_8ed4966f512e_26 (fen : Nat) :
    check_8ed4966f512e_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8ed4966f512e_26 4999999, check_8ed4966f512e_26 5000000, check_8ed4966f512e_26 10000000, check_8ed4966f512e_26 10000001) =
    (false, true, true, false) := by decide

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文
第二十七条　本规定自2025年12月1日起施行。
施行日 · 「本规定自2025年12月1日起施行。」
-/
def check_52658ddc8f99_27 := reached 20251201
theorem rule_52658ddc8f99_27 (d : Nat) (h : check_52658ddc8f99_27 d) (later : Nat) (le : d ≤ later) :
    check_52658ddc8f99_27 later := reached_later h le
example : ¬ check_52658ddc8f99_27 20251130 ∧ check_52658ddc8f99_27 20251201 := by
  unfold check_52658ddc8f99_27 reached
  decide

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文
第十三条　禁止刻划、涂污、损坏或者擅自移动革命历史文化遗存及其保护标志。
在革命历史文化遗存保护范围内，禁止下列行为：
（一）生产、存储或者经营易燃、易爆、易腐蚀等危及革命历史文化遗存安全的物品；
（二）从事有损革命历史文化环境和氛围的活动；
（三）侵占革命历史文化遗存的土地和设施；
（四）设置户外商业广告；
（五）随意倾倒、抛撒、堆放或者焚烧垃圾和其他废弃物；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在革命历史文化遗存保护范围内，禁止下列行为：」
-/
def check_b695aa2c037e_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b695aa2c037e_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b695aa2c037e_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b695aa2c037e_13, and_assoc]
example : (check_b695aa2c037e_13 false false false false false false, check_b695aa2c037e_13 false false false false false true, check_b695aa2c037e_13 true false false false false false) =
    (false, true, true) := by decide

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文
第二十七条　本条例自2025年5月10日起施行。
施行日 · 「本条例自2025年5月10日起施行。」
-/
def check_b695aa2c037e_27 := reached 20250510
theorem rule_b695aa2c037e_27 (d : Nat) (h : check_b695aa2c037e_27 d) (later : Nat) (le : d ≤ later) :
    check_b695aa2c037e_27 later := reached_later h le
example : ¬ check_b695aa2c037e_27 20250509 ∧ check_b695aa2c037e_27 20250510 := by
  unfold check_b695aa2c037e_27 reached
  decide

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文
第二十七条　违反本规定第十一条、第十二条规定，在龙塘饮用水水源一级、二级保护区内设置排污口的，由市、区人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
违反本规定第十一条第一款第四项规定，与供水设施建设和保护水源无关的载货汽车从龙塘水坝通行的，由公安机关交通管理部门处一千元以上五千元以下的罚款；情节严重的，处一万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_c3860c10e9f3_27 := inBand 10000000 50000000
theorem rule_c3860c10e9f3_27 (fen : Nat) :
    check_c3860c10e9f3_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c3860c10e9f3_27 9999999, check_c3860c10e9f3_27 10000000, check_c3860c10e9f3_27 50000000, check_c3860c10e9f3_27 50000001) =
    (false, true, true, false) := by decide

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文
第二十八条　违反本规定第十二条第一款第三项规定，在龙塘饮用水水源一级保护区内放养畜禽、洗涤的，由生态环境保护行政主管部门责令改正，处五百元以上五千元以下的罚款。
违反本规定第十二条第一款第三项规定，在龙塘饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓的，由生态环境保护行政主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人在饮用水水源一级保护区内游泳、垂钓的，由生态环境保护行政主管部门责令停止违法行为，处五百元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_c3860c10e9f3_28 := inBand 50000 500000
theorem rule_c3860c10e9f3_28 (fen : Nat) :
    check_c3860c10e9f3_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c3860c10e9f3_28 49999, check_c3860c10e9f3_28 50000, check_c3860c10e9f3_28 500000, check_c3860c10e9f3_28 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
