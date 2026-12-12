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

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第二十一条　任何单位和个人不得擅自占用道路、桥梁、地下通道及其他公共场所生产加工、摆设摊点、开办集市、维修清洗车辆、堆放物料，搭建建筑物、构筑物。
临街的经营者不得擅自超出门、窗进行店外经营或者摆放物品。
以机动车为工具占用城市道路从事经营活动的，由市容和环境卫生主管部门会同公安交通管理部门依法予以处理。
违反第一款规定，擅自占用道路、桥梁、地下通道及其他公共场所生产加工、摆设摊点、维修清洗车辆、堆放物料，责令限期改正，并处以五十元以上三百元以下的罚款；对开办集市的，处以一万元以上两万元以下的罚款；对擅自搭建建筑物、构筑物的，交由有关部门依法处理。
违反第二款规定的，责令限期改正，并处以三百元以上一千元以下的罚款。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_19bd959a2791_21 := inBand 5000 30000
theorem rule_19bd959a2791_21 (fen : Nat) :
    check_19bd959a2791_21 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_19bd959a2791_21 4999, check_19bd959a2791_21 5000, check_19bd959a2791_21 30000, check_19bd959a2791_21 30001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第二十四条　在道路两侧及其他公共场所设置候车亭、书报亭、工作亭，应当经市容和环境卫生主管部门同意后，按照有关规定办理手续。
经批准临时占用道路、广场等公共场所举办大型活动的，应当保持周围市容和环境卫生整洁。活动结束后，及时恢复原貌。
违反第一款规定的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，对个人处一千元以上三千元以下的罚款，对单位处五千元以上二万元以下的罚款。
违反第二款规定的，责令改正，并处以二百元以上一千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_19bd959a2791_24 := inBand 100000 300000
theorem rule_19bd959a2791_24 (fen : Nat) :
    check_19bd959a2791_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_19bd959a2791_24 99999, check_19bd959a2791_24 100000, check_19bd959a2791_24 300000, check_19bd959a2791_24 300001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第二十六条　拆除和新建、改建、扩建工程需要临时占用道路的，建设单位在开工前应当到市容和环境卫生主管部门办理施工占道手续。
拆除、建设工程的施工工地应当按照规定围挡，并保护好树木及市政、公用、环境卫生设施。
在施工中不得泥浆撒漏、污水外流。易于扬尘的物料应当采取覆盖措施，防止粉尘污染。建筑施工工地材料、设备和工具应当在规定范围内堆放整齐，出入口处应当硬面化铺装，并设置车辆冲洗设施。禁止车辆带泥行驶。
工程竣工后，应当及时将场地清理干净，拆除施工设施和各种临时建筑物。
违反第一款、第三款、第四款规定的，责令改正，并处以一千元以上三千元以下的罚款。
违反第二款规定的，责令限期改正；逾期不改正的，处以二千元以上一万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_19bd959a2791_26 := inBand 100000 300000
theorem rule_19bd959a2791_26 (fen : Nat) :
    check_19bd959a2791_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_19bd959a2791_26 99999, check_19bd959a2791_26 100000, check_19bd959a2791_26 300000, check_19bd959a2791_26 300001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第二十七条　大型户外广告设置及在公共场所利用条幅、旗帜、气球、充气式装置、实物造型等载体形式设置标语、宣传品的，应当经市容和环境卫生主管部门批准。
违反前款规定，未经市容和环境卫生主管部门同意，设置大型户外广告的，由市容和环境卫生主管部门责令停止违法行为、限期清理或者采取其他补救措施，并处以一千元以上五千元以下的罚款；情节严重的，处以五千元以上一万元以下的罚款。
违反第一款规定，在公共场所利用条幅、旗帜、气球、充气式装置、实物造型等载体形式设置标语、宣传品的，责令限期撤除；逾期不撤除的，处以五百元以上二千元以下的罚款；情节严重的，处以二千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_19bd959a2791_27 := inBand 100000 500000
theorem rule_19bd959a2791_27 (fen : Nat) :
    check_19bd959a2791_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_19bd959a2791_27 99999, check_19bd959a2791_27 100000, check_19bd959a2791_27 500000, check_19bd959a2791_27 500001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第三十二条　任何单位和个人不得擅自在公共场所散发、张贴宣传品、广告；不得在道路、建筑物、构筑物、电线杆、楼道内或者其他公共场所、设施上刻画、涂写、喷涂、张贴标语及宣传品、广告。
违反前款规定的，责令清除，对行为人处以一千元以上五千元以下的罚款；对组织者处以五千元以上一万元以下的罚款，情节严重的，处以一万元以上五万元以下的罚款。
在违法刻画、喷涂、张贴的宣传品、广告中标明其通信工具号码的，由市容和环境卫生主管部门核实后，通知违法行为人到指定地点接受处理，并通知电信部门暂停该通信工具号码的使用，有关电信部门应当在接到通知后予以暂停使用。违法行为人接受处理的，市容和环境卫生主管部门应当及时通知有关电信部门予以恢复使用。暂停及重新开通号码等所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_19bd959a2791_32 := inBand 100000 500000
theorem rule_19bd959a2791_32 (fen : Nat) :
    check_19bd959a2791_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_19bd959a2791_32 99999, check_19bd959a2791_32 100000, check_19bd959a2791_32 500000, check_19bd959a2791_32 500001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第三十七条　道路及其他公共场所的清扫保洁作业单位，应当按照作业规范和环境卫生质量标准，定时清扫，及时保洁。
道路及其他公共场所的清扫保洁作业，应当逐步提高机械化清扫率。
违反第一款规定的，责令改正，并处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_19bd959a2791_37 := inBand 10000 50000
theorem rule_19bd959a2791_37 (fen : Nat) :
    check_19bd959a2791_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_19bd959a2791_37 9999, check_19bd959a2791_37 10000, check_19bd959a2791_37 50000, check_19bd959a2791_37 50001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第三十八条　公园、绿地、花坛、道路绿化隔离带的责任人，应当保持责任区清洁。
有关单位和个人在栽培、修剪树木或者花卉等作业时，应当遵守下列规定：
（一）当日清除产生的枝叶、泥土，及时清运枯树和残枝等杂物；
（二）花坛、绿地、树穴周边的土面应当低于边沿侧石；
（三）施肥、移种花草、松土、除草、浇水时不得污染道路。
违反第一款、第二款规定的，责令限期改正；逾期不改正的，处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_19bd959a2791_38 := inBand 20000 100000
theorem rule_19bd959a2791_38 (fen : Nat) :
    check_19bd959a2791_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_19bd959a2791_38 19999, check_19bd959a2791_38 20000, check_19bd959a2791_38 100000, check_19bd959a2791_38 100001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第四十一条　维修、清疏、更换各类公共设施所产生的废弃物，作业单位应当当日清除，不得乱堆乱放。
违反前款规定的，责令限期清除；逾期不清除的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_19bd959a2791_41 := inBand 50000 200000
theorem rule_19bd959a2791_41 (fen : Nat) :
    check_19bd959a2791_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_19bd959a2791_41 49999, check_19bd959a2791_41 50000, check_19bd959a2791_41 200000, check_19bd959a2791_41 200001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第四十二条　本市逐步实行生活垃圾的分类投放、收集、运输和处置。相关部门应当逐步建设适应生活垃圾分类收集、运输和处置的环卫基础设施。
已经实行生活垃圾分类区域的单位和个人，应当按照规定在指定的地点分类投放生活垃圾。
鼓励社会资本参与生活垃圾分类收集、运输和处置。
违反第二款规定的，责令改正；情节严重的，对单位处以五万元以上五十万元以下的罚款，对个人依法处以罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_19bd959a2791_42 := inBand 5000000 50000000
theorem rule_19bd959a2791_42 (fen : Nat) :
    check_19bd959a2791_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_19bd959a2791_42 4999999, check_19bd959a2791_42 5000000, check_19bd959a2791_42 50000000, check_19bd959a2791_42 50000001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第四十五条　从事车辆清洗、修理和废品收购、废弃物接纳作业的单位和个人应当保持经营场所及周围环境卫生整洁，采取措施防止污水外流或者废弃物向外散落。
违反前款规定的，责令限期改正；逾期不改正的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_19bd959a2791_45 := inBand 50000 200000
theorem rule_19bd959a2791_45 (fen : Nat) :
    check_19bd959a2791_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_19bd959a2791_45 49999, check_19bd959a2791_45 50000, check_19bd959a2791_45 200000, check_19bd959a2791_45 200001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第四十六条　在公共场所禁止下列行为：
（一）随地吐痰、便溺，乱扔瓜果皮核、烟头、纸屑、香口胶、食品饮料包装物等废弃物；
（二）乱倒污水、污物；
（三）从车内抛撒废弃物；
（四）焚烧树枝树叶和其他废弃物；
（五）其他损害环境卫生的行为。
违反前款第一项规定的，责令改正；拒不改正的，处以二十元以上一百元以下的罚款。违反前款第二项规定的，责令改正；拒不改正的，处以一百元以上五百元以下的罚款。违反前款第三项规定，乘车人从车内抛撒废弃物的，由公安机关交通管理部门处以五十元的罚款；机动车驾驶人从车内抛撒废弃物的，由公安机关交通管理部门处以一百元的罚款。违反前款第四项规定的，责令改正；拒不改正的，处以二百元以上五百元以下的罚款。其他有关环境保护的法律、行政法规另有规定的，从其规定。
罚款区间 · 「二十元以上一百元以下的罚款」
-/
def check_19bd959a2791_46 := inBand 2000 10000
theorem rule_19bd959a2791_46 (fen : Nat) :
    check_19bd959a2791_46 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_19bd959a2791_46 1999, check_19bd959a2791_46 2000, check_19bd959a2791_46 10000, check_19bd959a2791_46 10001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第四十七条　禁止在城市建成区内饲养家禽家畜。因教学、科研以及其他特殊需要饲养的，依照有关规定执行。
违反前款规定的，责令限期改正；逾期不改正的，可以没收饲养的畜禽，并处以五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_19bd959a2791_47 := inBand 5000 50000
theorem rule_19bd959a2791_47 (fen : Nat) :
    check_19bd959a2791_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_19bd959a2791_47 4999, check_19bd959a2791_47 5000, check_19bd959a2791_47 50000, check_19bd959a2791_47 50001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第四十八条　居民饲养宠物应当遵守有关规定，不得影响环境卫生。对宠物在城市道路和其他公共场所排泄的粪便，物主应当即时清除。
对病死或者死因不明的宠物尸体，物主不得随意丢弃，应当按照《长春市无规定动物疫病区建设管理条例》的相关规定进行无害化处理。
违反第一款规定的，责令改正；拒不改正的，处以一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_19bd959a2791_48 := inBand 10000 20000
theorem rule_19bd959a2791_48 (fen : Nat) :
    check_19bd959a2791_48 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_19bd959a2791_48 9999, check_19bd959a2791_48 10000, check_19bd959a2791_48 20000, check_19bd959a2791_48 20001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第四十九条　任何单位和个人，均应当按照规定的时间、地点和方式倾倒生活垃圾。
生活垃圾应当做到日产日清，密闭运输，并清运到指定的垃圾消纳场所，不得乱堆乱倒。
因施工或者其他作业影响垃圾清运的，施工单位或者作业单位应当在事前报告所在县（市）区市容和环境卫生主管部门，并按照主管部门要求采取措施后，方可施工或者作业。
违反第一款、第二款规定的，责令改正，没收违法所得，对单位处以五万元以上五十万元以下的罚款，对个人处以一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_19bd959a2791_49 := inBand 5000000 50000000
theorem rule_19bd959a2791_49 (fen : Nat) :
    check_19bd959a2791_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_19bd959a2791_49 4999999, check_19bd959a2791_49 5000000, check_19bd959a2791_49 50000000, check_19bd959a2791_49 50000001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第五十条　厕所的粪便应当排入城市污水管网，不得排入雨水管网。不能排入城市污水管网的，由责任人负责及时清掏，并运送到粪便无害化处理厂。没有清掏、运送能力的，应当委托环境卫生作业单位有偿清掏、运送。
医疗单位厕所的粪便应当进行无害化处理，不得直接排入城市污水管网。
任何单位和个人不得向公共厕所内倾倒垃圾、污水、冰雪、残土和其他杂物。
违反第一款、第二款规定的，责令改正；拒不改正的，处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_19bd959a2791_50 := inBand 10000 50000
theorem rule_19bd959a2791_50 (fen : Nat) :
    check_19bd959a2791_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_19bd959a2791_50 9999, check_19bd959a2791_50 10000, check_19bd959a2791_50 50000, check_19bd959a2791_50 50001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第五十一条　因装饰、装修产生建筑垃圾的单位和个人，应当将所产生的建筑垃圾及时运送到指定垃圾消纳场所。没有运送能力的，可委托环境卫生作业单位有偿运送。
违反前款规定的，责令限期改正；逾期不改正的，对单位处以五百元以上一千元以下的罚款，对个人处以五十元以上一百元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_19bd959a2791_51 := inBand 50000 100000
theorem rule_19bd959a2791_51 (fen : Nat) :
    check_19bd959a2791_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_19bd959a2791_51 49999, check_19bd959a2791_51 50000, check_19bd959a2791_51 100000, check_19bd959a2791_51 100001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第五十二条　任何单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾。
违反前款规定的，责令限期改正；逾期不改正的，对单位处以五千元以上三万元以下的罚款，对个人处以五十元以上二百元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_19bd959a2791_52 := inBand 500000 3000000
theorem rule_19bd959a2791_52 (fen : Nat) :
    check_19bd959a2791_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_19bd959a2791_52 499999, check_19bd959a2791_52 500000, check_19bd959a2791_52 3000000, check_19bd959a2791_52 3000001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第五十三条　处置建筑垃圾的单位，应当向县（市）区市容和环境卫生主管部门提出申请，取得建筑垃圾处置核准后，方可处置。
县（市）区市容和环境卫生主管部门应当在接到申请后十五日内作出是否核准的决定。予以核准的，应当提供运输路线和建筑垃圾处置场所，并颁发核准文件；不予核准的，应当告知申请人，并书面说明理由。
违反第一款规定的，责令限期改正，给予警告，对施工单位处以一万元以上十万元以下的罚款，对建设单位、运输建筑垃圾的单位处以五千元以上三万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_19bd959a2791_53 := inBand 1000000 10000000
theorem rule_19bd959a2791_53 (fen : Nat) :
    check_19bd959a2791_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_19bd959a2791_53 999999, check_19bd959a2791_53 1000000, check_19bd959a2791_53 10000000, check_19bd959a2791_53 10000001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第五十四条　从事城市生活垃圾经营性清扫、收集、运输、处置的企业，应当取得市容和环境卫生主管部门颁发的城市生活垃圾经营性清扫、收集、运输、处置服务许可证。
违反前款规定，未经批准从事城市生活垃圾经营性清扫、收集、运输或者处置活动的，责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_19bd959a2791_54 := inBand 1000000 3000000
theorem rule_19bd959a2791_54 (fen : Nat) :
    check_19bd959a2791_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_19bd959a2791_54 999999, check_19bd959a2791_54 1000000, check_19bd959a2791_54 3000000, check_19bd959a2791_54 3000001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第五十五条　运输垃圾、砂石、灰浆、煤炭、渣土、土方等散体、流体物料的车辆应当密闭运输，不得泄漏、遗撒。
违反前款规定，运输车辆未采取密闭或者其他措施防止物料遗撒的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_19bd959a2791_55 := inBand 200000 2000000
theorem rule_19bd959a2791_55 (fen : Nat) :
    check_19bd959a2791_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_19bd959a2791_55 199999, check_19bd959a2791_55 200000, check_19bd959a2791_55 2000000, check_19bd959a2791_55 2000001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第五十九条　环境卫生设施的设置与建设应当达到国家规定的标准。
责任人对环境卫生设施应当及时修饰、洗刷、消毒，保持整洁完好。
违反第二款规定的，责令改正，并处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_19bd959a2791_59 := inBand 10000 50000
theorem rule_19bd959a2791_59 (fen : Nat) :
    check_19bd959a2791_59 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_19bd959a2791_59 9999, check_19bd959a2791_59 10000, check_19bd959a2791_59 50000, check_19bd959a2791_59 50001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第六十三条　禁止擅自关闭、闲置或者拆除生活垃圾处理设施、场所；确有必要关闭、闲置或者拆除的，应当经市容和环境卫生主管部门商生态环境主管部门同意后核准，并采取防止污染环境的措施。
违反前款规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由市容和环境卫生主管部门责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_19bd959a2791_63 := inBand 10000000 100000000
theorem rule_19bd959a2791_63 (fen : Nat) :
    check_19bd959a2791_63 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_19bd959a2791_63 9999999, check_19bd959a2791_63 10000000, check_19bd959a2791_63 100000000, check_19bd959a2791_63 100000001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第六十四条　集贸市场、商场、餐馆、影剧院、公园、体育场（馆）、客运站、火车站、机场等公共场所以及建筑施工工地，管理单位应当按照规定标准设置公共厕所、垃圾收集容器等环境卫生设施，并做到垃圾日产日清。
违反前款规定，未设置公共厕所的，责令限期改正；逾期不改正的，处以一千元以上五千元以下的罚款。未设置垃圾收集容器的，责令限期改正；逾期不改正的，处以一百元以上五百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_19bd959a2791_64 := inBand 100000 500000
theorem rule_19bd959a2791_64 (fen : Nat) :
    check_19bd959a2791_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_19bd959a2791_64 99999, check_19bd959a2791_64 100000, check_19bd959a2791_64 500000, check_19bd959a2791_64 500001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第六十五条　市、县（市）区市容和环境卫生主管部门应当根据环境卫生专项规划组织建设垃圾转运站、生活垃圾处理场（厂）、建筑垃圾消纳场等。
任何单位和个人不得擅自设立生活垃圾处理场（厂）、建筑垃圾消纳场；不得擅自收纳生活垃圾和建筑垃圾。
违反第二款规定的，责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_19bd959a2791_65 := inBand 1000000 3000000
theorem rule_19bd959a2791_65 (fen : Nat) :
    check_19bd959a2791_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_19bd959a2791_65 999999, check_19bd959a2791_65 1000000, check_19bd959a2791_65 3000000, check_19bd959a2791_65 3000001) =
    (false, true, true, false) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第二十八条　城市地下管线设施突发故障，需要挖掘城市道路抢修的，可以先行施工，同时向市政设施、公安交通主管部门报告，并在一个工作日内补办审批手续。
因城市地下管线泄漏、爆裂等事故损坏其他市政设施的，城市地下管线设施的产权单位或者管理单位应当先行承担修复责任。
工作日数余量 · 「一个工作日内」
-/
def check_232aed0c9b24_28 := remaining .workday 1
theorem rule_232aed0c9b24_28 (used : Nat) :
    (∃ r : Int, check_232aed0c9b24_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_232aed0c9b24_28 .workday 0, check_232aed0c9b24_28 .workday 1, check_232aed0c9b24_28 .workday 2, check_232aed0c9b24_28 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第三十八条　在城市桥涵管理范围及安全区域内，禁止下列行为：
（一）擅自占用城市桥涵及其附属设施；
（二）损坏、移动城市桥涵附属设施及测量标志；
（三）擅自挖沙取土、施工作业、堆放物料、装置设施或者进行经营活动；
（四）擅自设置广告牌或者其他挂浮物，张贴广告、标语；
（五）擅自建设建筑物、构筑物；
（六）履带车、铁轮车、超重、超高、超长车擅自在城市桥涵上通行；
（七）在城市桥涵上停放、清洗、练试、修理机动车；
（八）机动车在桥梁上试刹车；
（九）在桥梁上架设压力在4公斤/平方厘米（0.4兆帕）以上的燃气管道、十千伏以上的高压电线和其他易燃易爆管线；
（十）其他侵占、损害城市桥涵及其附属设施的行为。
禁止行为 · 「在城市桥涵管理范围及安全区域内，禁止下列行为：」
-/
def check_232aed0c9b24_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_232aed0c9b24_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_232aed0c9b24_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_232aed0c9b24_38, and_assoc]
example : (check_232aed0c9b24_38 false false false false false false false false false false, check_232aed0c9b24_38 false false false false false false false false false true, check_232aed0c9b24_38 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第四十九条　因特殊情况须迁移、改动、拆除城市照明设施或者在路灯上接线、接灯及安装其他电器设施的，应当经市政设施主管部门批准后，由城市照明设施所有人或者管理人负责实施，所需费用由申请人承担。
因抢险救灾等紧急情况需要迁移、改动、拆除城市照明设施的，应当及时告知市政设施主管部门，并在一个工作日内补办审批手续。
工作日数余量 · 「一个工作日内」
-/
def check_232aed0c9b24_49 := remaining .workday 1
theorem rule_232aed0c9b24_49 (used : Nat) :
    (∃ r : Int, check_232aed0c9b24_49 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_232aed0c9b24_49 .workday 0, check_232aed0c9b24_49 .workday 1, check_232aed0c9b24_49 .workday 2, check_232aed0c9b24_49 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第五十条　对城市照明设施，禁止下列行为：
（一）擅自迁移、改动、拆除城市照明设施；
（二）在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；
（三）在路灯柱周围一米内堆放各种物料；
（四）擅自在城市照明设施上架设线缆、安置其他设施或者接用电源；
（五）擅自在城市照明灯杆上安置广告牌或者其他挂浮物，张贴广告、标语；
（六）非城市照明设施管理人员攀登路灯灯柱、变压器台或者开启控制箱；
（七）损坏、盗窃灯具、电线等城市照明设施及附属设备；
（八）非法占用城市照明设施；
（九）在城市照明设施上刻划、涂污；
（十）其他损害城市照明设施的行为。
禁止行为 · 「对城市照明设施，禁止下列行为：」
-/
def check_232aed0c9b24_50 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_232aed0c9b24_50 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_232aed0c9b24_50 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_232aed0c9b24_50, and_assoc]
example : (check_232aed0c9b24_50 false false false false false false false false false false, check_232aed0c9b24_50 false false false false false false false false false true, check_232aed0c9b24_50 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第六十九条　违反本条例规定，城市地下管线设施产权单位或者管理单位有下列行为之一的，由市政设施主管部门责令限期改正；逾期不改正的，可以处以一千元以上五千元以下罚款：
（一）未对井具设施建立日常巡查和维修养护责任制度的；
（二）未对废弃的检查井、阀门井做填埋处理的；
（三）设置井盖不具有防盗功能的；
（四）井深超过一点五米的检查井未设立防坠落保护装置和防盗保护装置的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_232aed0c9b24_69 := inBand 100000 500000
theorem rule_232aed0c9b24_69 (fen : Nat) :
    check_232aed0c9b24_69 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_232aed0c9b24_69 99999, check_232aed0c9b24_69 100000, check_232aed0c9b24_69 500000, check_232aed0c9b24_69 500001) =
    (false, true, true, false) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第七十二条　违反本条例规定，有下列行为之一的，由城市管理部门责令限期改正，可以处以五百元以上一千元以下罚款：
（一）擅自取消缘石坡道和盲道的；
（二）擅自在城市道路上搅拌混凝土和砂浆的；
（三）损坏、移动城市桥涵附属设施及测量标志的；
（四）擅自在城市桥涵管理范围及安全区域内挖沙取土、施工作业、堆放物料、装置设施或者进行经营活动的；
（五）在城市桥涵上停放、清洗、练试、修理机动车的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理部门责令限期改正，可以处以五百元以上一千元以下罚款：」
-/
def check_232aed0c9b24_72 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_232aed0c9b24_72 (x1 x2 x3 x4 x5 : Bool) :
    check_232aed0c9b24_72 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_232aed0c9b24_72, and_assoc]
example : (check_232aed0c9b24_72 false false false false false, check_232aed0c9b24_72 false false false false true, check_232aed0c9b24_72 true false false false false) =
    (false, true, true) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第七十三条　违反本条例规定，有下列行为之一的，由城市管理部门责令限期改正，对个人处以二百元以上一千元以下罚款；对单位处以一千元以上三万元以下罚款；造成损失的，依法承担赔偿责任：
（一）擅自迁移、改动、拆除城市照明设施的；
（二）在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体的；
（三）在路灯柱周围一米内堆放各种物料的；
（四）擅自在城市照明设施上架设线缆、安置其他设施或者接用电源的；
（五）非城市照明设施管理人员攀登路灯灯柱、变压器台或者开启控制箱的；
（六）损坏、盗窃灯具、电线等城市照明设施及附属设备的；
（七）非法占用城市照明设施的；
（八）在城市照明设施上刻划、涂污的；
（九）其他损害城市照明设施的行为。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_232aed0c9b24_73 := inBand 20000 100000
theorem rule_232aed0c9b24_73 (fen : Nat) :
    check_232aed0c9b24_73 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_232aed0c9b24_73 19999, check_232aed0c9b24_73 20000, check_232aed0c9b24_73 100000, check_232aed0c9b24_73 100001) =
    (false, true, true, false) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第七十四条　违反本条例规定，建设工程施工范围内有排水管网等城市排水设施的，建设单位未与施工单位、设施维护运营单位等共同制定设施保护方案，并采取相应的安全防护措施的，由市政设施主管部门责令改正，处以二万元以上五万元以下罚款；造成严重后果的，处以五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
擅自拆除、改动城市排水设施的，由市政设施主管部门责令改正，恢复原状或者采取其他补救措施，处以五万元以上十万元以下罚款;造成严重后果的，处以十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_232aed0c9b24_74 := inBand 2000000 5000000
theorem rule_232aed0c9b24_74 (fen : Nat) :
    check_232aed0c9b24_74 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_232aed0c9b24_74 1999999, check_232aed0c9b24_74 2000000, check_232aed0c9b24_74 5000000, check_232aed0c9b24_74 5000001) =
    (false, true, true, false) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第七十五条　违反本条例规定，有损坏城市排水设施行为的，由市政设施主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处以十万元以上三十万元以下罚款，对个人处以二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_232aed0c9b24_75 := inBand 10000000 30000000
theorem rule_232aed0c9b24_75 (fen : Nat) :
    check_232aed0c9b24_75 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_232aed0c9b24_75 9999999, check_232aed0c9b24_75 10000000, check_232aed0c9b24_75 30000000, check_232aed0c9b24_75 30000001) =
    (false, true, true, false) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第七十九条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_232aed0c9b24_79 := reached 20211101
theorem rule_232aed0c9b24_79 (d : Nat) (h : check_232aed0c9b24_79 d) (later : Nat) (le : d ≤ later) :
    check_232aed0c9b24_79 later := reached_later h le
example : ¬ check_232aed0c9b24_79 20211031 ∧ check_232aed0c9b24_79 20211101 := by
  unfold check_232aed0c9b24_79 reached
  decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第三十一条　经依法登记的房屋有下列情形之一，但不发生房屋所有权转移的，权利人应当申请房屋所有权变更登记：
（一）房屋权利人姓名或者名称改变的；
（二）房屋坐落的街路名称、门牌号发生改变的；
（三）依法改变房屋面积、层数的；
（四）同一所有权人分割、合并房屋的；
（五）房屋用途依法改变的；
（六）法律、法规规定的其他情形。
任一情形 · 「经依法登记的房屋有下列情形之一，但不发生房屋所有权转移的，权利人应当申请房屋所有权变更登记：」
-/
def check_d00e61dcbfa1_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d00e61dcbfa1_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d00e61dcbfa1_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d00e61dcbfa1_31, and_assoc]
example : (check_d00e61dcbfa1_31 false false false false false false, check_d00e61dcbfa1_31 false false false false false true, check_d00e61dcbfa1_31 true false false false false false) =
    (false, true, true) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第六十五条　异议登记申请人在异议登记之日起十五日内，不能提交起诉、仲裁已受理的证明材料的，异议登记失效。登记机构应当注销异议登记。
异议登记不当，造成权利人损害的，权利人可以向申请人请求损害赔偿。
日数余量 · 「十五日内」
-/
def check_d00e61dcbfa1_65 := remaining .day 15
theorem rule_d00e61dcbfa1_65 (used : Nat) :
    (∃ r : Int, check_d00e61dcbfa1_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d00e61dcbfa1_65 .day 14, check_d00e61dcbfa1_65 .day 15, check_d00e61dcbfa1_65 .day 16, check_d00e61dcbfa1_65 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文
第二十三条　建设工程或者农业生产中，任何单位或者个人发现文物，应当保护现场，并立即报告文物主管部门。
文物主管部门接到报告后，应当在二十四小时内赶赴现场，并在七个工作日内提出处理意见，发现重要文物的，应当立即上报。
文物主管部门可以报请当地人民政府，由公安机关协助保护现场。
工作日数余量 · 「七个工作日内」
-/
def check_5308d29a92f2_23 := remaining .workday 7
theorem rule_5308d29a92f2_23 (used : Nat) :
    (∃ r : Int, check_5308d29a92f2_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_5308d29a92f2_23 .workday 6, check_5308d29a92f2_23 .workday 7, check_5308d29a92f2_23 .workday 8, check_5308d29a92f2_23 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文
第三十条　违反本条例第十三条、第十四条、第十九条、第二十条规定，有下列行为之一的，由文物主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任。
（一）擅自在文物保护单位的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业；
（二）在文物保护单位的建设控制地带内进行建设工程，其设计方案未经文物主管部门同意和规划和自然资源部门批准，对文物保护单位的历史风貌造成破坏；
（三）擅自拆除不可移动文物；
（四）擅自修缮文物保护单位，明显改变其外观风貌、结构体系和基本空间布局；
（五）未取得相应资质证书的施工单位，擅自从事文物修缮。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_5308d29a92f2_30 := inBand 5000000 50000000
theorem rule_5308d29a92f2_30 (fen : Nat) :
    check_5308d29a92f2_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5308d29a92f2_30 4999999, check_5308d29a92f2_30 5000000, check_5308d29a92f2_30 50000000, check_5308d29a92f2_30 50000001) =
    (false, true, true, false) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文
第三十一条　违反本条例第二十七条规定，买卖国家禁止买卖的文物，尚不构成犯罪的，由文物主管部门责令改正，没收违法所得，违法经营额一万元以上的，并处违法经营额二倍以上五倍以下的罚款；违法经营额不足一万元的，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5308d29a92f2_31 := inBand 500000 2000000
theorem rule_5308d29a92f2_31 (fen : Nat) :
    check_5308d29a92f2_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5308d29a92f2_31 499999, check_5308d29a92f2_31 500000, check_5308d29a92f2_31 2000000, check_5308d29a92f2_31 2000001) =
    (false, true, true, false) := by decide

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文
第五十三条　违反本条例第四十八条第三项规定的，旅游经营者在旅游经营活动中，进行虚假宣传，欺骗和误导消费者的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a355a167776d_53 := inBand 1000000 5000000
theorem rule_a355a167776d_53 (fen : Nat) :
    check_a355a167776d_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a355a167776d_53 999999, check_a355a167776d_53 1000000, check_a355a167776d_53 5000000, check_a355a167776d_53 5000001) =
    (false, true, true, false) := by decide

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文
第五十六条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_a355a167776d_56 := reached 20230501
theorem rule_a355a167776d_56 (d : Nat) (h : check_a355a167776d_56 d) (later : Nat) (le : d ≤ later) :
    check_a355a167776d_56 later := reached_later h le
example : ¬ check_a355a167776d_56 20230430 ∧ check_a355a167776d_56 20230501 := by
  unfold check_a355a167776d_56 reached
  decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第四十四条　违反本条例第十六条第三款、第三十五条第三款规定，饲养动物的单位和个人未依法履行规定动物疫病的强制免疫义务或者动物、动物产品的运载工具在装载前和卸载后未按照规定及时清洗、消毒的，由畜牧兽医主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由畜牧兽医主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需处理费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_415d0b1a74dd_44 := inBand 100000 500000
theorem rule_415d0b1a74dd_44 (fen : Nat) :
    check_415d0b1a74dd_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_415d0b1a74dd_44 99999, check_415d0b1a74dd_44 100000, check_415d0b1a74dd_44 500000, check_415d0b1a74dd_44 500001) =
    (false, true, true, false) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第四十五条　违反本条例第十八条第一款、第三十二条、第三十五条第二款、第三十六条规定，有下列行为之一的，由畜牧兽医主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款：
（一）开办动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，未取得动物防疫条件合格证的；
（二）未经检疫合格，向无规定动物疫病区输入动物、动物产品的；
（三）未经备案从事动物运输的；
（四）未按照规定保存行程路线和托运人提供的动物名称、检疫证明编号、数量等信息的；
（五）未按照规定处理或者随意弃置病死动物、病害动物产品的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_415d0b1a74dd_45 := inBand 300000 3000000
theorem rule_415d0b1a74dd_45 (fen : Nat) :
    check_415d0b1a74dd_45 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_415d0b1a74dd_45 299999, check_415d0b1a74dd_45 300000, check_415d0b1a74dd_45 3000000, check_415d0b1a74dd_45 3000001) =
    (false, true, true, false) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第四十六条　违反本条例第二十二条规定，未实行舍饲圈养或者定点放养的，由畜牧兽医主管部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_415d0b1a74dd_46 := inBand 50000 200000
theorem rule_415d0b1a74dd_46 (fen : Nat) :
    check_415d0b1a74dd_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_415d0b1a74dd_46 49999, check_415d0b1a74dd_46 50000, check_415d0b1a74dd_46 200000, check_415d0b1a74dd_46 200001) =
    (false, true, true, false) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第四十七条　违反本条例第二十四条第一款规定，屠宰、经营、运输动物或者生产、经营、加工、贮藏、运输动物产品的，由畜牧兽医主管部门责令改正、采取补救措施，没收动物和动物产品、违法所得，并处同类检疫合格动物、动物产品货值金额十五倍以上三十倍以下罚款；同类检疫合格动物、动物产品货值金额不足一万元的，并处五万元以上十五万元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_415d0b1a74dd_47 := inBand 5000000 15000000
theorem rule_415d0b1a74dd_47 (fen : Nat) :
    check_415d0b1a74dd_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_415d0b1a74dd_47 4999999, check_415d0b1a74dd_47 5000000, check_415d0b1a74dd_47 15000000, check_415d0b1a74dd_47 15000001) =
    (false, true, true, false) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第四十八条　违反本条例第二十六条第一款规定，从事动物疫病研究、诊疗和动物饲养、屠宰、经营、隔离、运输等活动的单位和个人，发现动物染疫、疑似染疫未报告，或者未采取隔离等控制措施的，由畜牧兽医主管部门责令改正，可以处一万元以下罚款；拒不改正的，处一万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_415d0b1a74dd_48 := inBand 1000000 5000000
theorem rule_415d0b1a74dd_48 (fen : Nat) :
    check_415d0b1a74dd_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_415d0b1a74dd_48 999999, check_415d0b1a74dd_48 1000000, check_415d0b1a74dd_48 5000000, check_415d0b1a74dd_48 5000001) =
    (false, true, true, false) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第五十四条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_415d0b1a74dd_54 := reached 20230501
theorem rule_415d0b1a74dd_54 (d : Nat) (h : check_415d0b1a74dd_54 d) (later : Nat) (le : d ≤ later) :
    check_415d0b1a74dd_54 later := reached_later h le
example : ¬ check_415d0b1a74dd_54 20230430 ∧ check_415d0b1a74dd_54 20230501 := by
  unfold check_415d0b1a74dd_54 reached
  decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第四十条　违反本条例第十八条第一款规定，未办理市场主体登记从事停车场经营活动的，由市场监督管理部门依法予以处罚。投入使用的经营性停车场未办理备案的，由城市管理部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
违反本条例第十八条第三款规定，备案事项发生变更未补充备案的，由建设主管部门责令限期改正；逾期未改正的，处二千元以上五千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a13915b9f595_40 := inBand 500000 1000000
theorem rule_a13915b9f595_40 (fen : Nat) :
    check_a13915b9f595_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a13915b9f595_40 499999, check_a13915b9f595_40 500000, check_a13915b9f595_40 1000000, check_a13915b9f595_40 1000001) =
    (false, true, true, false) := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第四十一条　违反本条例第二十一条第一款、第三十二条规定，停车场经营者、收费道路停车泊位管理者未遵守相关规定的，由建设主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a13915b9f595_41 := inBand 500000 1000000
theorem rule_a13915b9f595_41 (fen : Nat) :
    check_a13915b9f595_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a13915b9f595_41 499999, check_a13915b9f595_41 500000, check_a13915b9f595_41 1000000, check_a13915b9f595_41 1000001) =
    (false, true, true, false) := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第四十二条　违反本条例第三十三条第一项、第三项和第四项规定的，由城市管理部门责令改正；拒不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_a13915b9f595_42 := inBand 200000 500000
theorem rule_a13915b9f595_42 (fen : Nat) :
    check_a13915b9f595_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_a13915b9f595_42 199999, check_a13915b9f595_42 200000, check_a13915b9f595_42 500000, check_a13915b9f595_42 500001) =
    (false, true, true, false) := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第四十三条　违反本条例第三十四条规定，在道路和其他公共区域设置地桩、地锁或者其他障碍物影响机动车停放的，由城市管理部门责令限期拆除，逾期未拆除的，城市管理部门应当依法实施代履行拆除，可以并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_a13915b9f595_43 := inBand 200000 1000000
theorem rule_a13915b9f595_43 (fen : Nat) :
    check_a13915b9f595_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a13915b9f595_43 199999, check_a13915b9f595_43 200000, check_a13915b9f595_43 1000000, check_a13915b9f595_43 1000001) =
    (false, true, true, false) := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第四十六条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_a13915b9f595_46 := reached 20230501
theorem rule_a13915b9f595_46 (d : Nat) (h : check_a13915b9f595_46 d) (later : Nat) (le : d ≤ later) :
    check_a13915b9f595_46 later := reached_later h le
example : ¬ check_a13915b9f595_46 20230430 ∧ check_a13915b9f595_46 20230501 := by
  unfold check_a13915b9f595_46 reached
  decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文
第四十三条　违反本条例第十五条规定，在森林防火期违反规定用火的，处以10元以上50元以下的罚款；违反规定用火引起森林火灾的，责令限期更新造林，赔偿损失，并处以50元以上500以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「10元以上50元以下的罚款」
-/
def check_08b28a7c83e7_43 := inBand 1000 5000
theorem rule_08b28a7c83e7_43 (fen : Nat) :
    check_08b28a7c83e7_43 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_08b28a7c83e7_43 999, check_08b28a7c83e7_43 1000, check_08b28a7c83e7_43 5000, check_08b28a7c83e7_43 5001) =
    (false, true, true, false) := by decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文
第四十四条　违反本条例第十八条第三款规定造成蔓延成灾的，由林业行政主管部门责令其限期除治、赔偿损失，并处以100元以上2000元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「100元以上2000元以下的罚款」
-/
def check_08b28a7c83e7_44 := inBand 10000 200000
theorem rule_08b28a7c83e7_44 (fen : Nat) :
    check_08b28a7c83e7_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (check_08b28a7c83e7_44 9999, check_08b28a7c83e7_44 10000, check_08b28a7c83e7_44 200000, check_08b28a7c83e7_44 200001) =
    (false, true, true, false) := by decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文
第五十五条　违反本条例有关规定，伪造或者倒卖林木采伐许可证的，由林业行政主管部门没收证件和违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，可以处二万元以下的罚款。
伪造、涂改、买卖、转让植物检疫证书的，由林业行政主管部门责令纠正，没收非法所得，造成损失的，应当责令赔偿，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_08b28a7c83e7_55 := inBand 1000000 5000000
theorem rule_08b28a7c83e7_55 (fen : Nat) :
    check_08b28a7c83e7_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_08b28a7c83e7_55 999999, check_08b28a7c83e7_55 1000000, check_08b28a7c83e7_55 5000000, check_08b28a7c83e7_55 5000001) =
    (false, true, true, false) := by decide

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文
第十八条　有下列行为之一的，由有关部门责令改正或者依法处理：
（一）普通教育机构对具有接受普通教育能力的残疾人因其残疾拒绝招收就学或者在国家规定的录取条件以外附加限制条件的；
（二）用人单位无法定理由拒不安排残疾人就业的；
（三）用人单位未依法为残疾人缴纳相关社会保险费用的；
（四）拒绝残疾人乘坐市内公共汽（电）车、轻轨、地铁等公共交通工具，并携带随身必备辅助器具的；
（五）公园、旅游景区等公共场所举办非商业性活动时，拒绝持有残疾人证的残疾人免费进入的；
（六）未执行无障碍建设强制性标准规定的，或者对无障碍设施未及时进行维修和保护的。
任一情形 · 「有下列行为之一的，由有关部门责令改正或者依法处理：」
-/
def check_173809891173_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_173809891173_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_173809891173_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_173809891173_18, and_assoc]
example : (check_173809891173_18 false false false false false false, check_173809891173_18 false false false false false true, check_173809891173_18 true false false false false false) =
    (false, true, true) := by decide

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文
第五十五条　本条例自2026年4月1日起施行。
施行日 · 「本条例自2026年4月1日起施行。」
-/
def check_496f77c7568f_55 := reached 20260401
theorem rule_496f77c7568f_55 (d : Nat) (h : check_496f77c7568f_55 d) (later : Nat) (le : d ≤ later) :
    check_496f77c7568f_55 later := reached_later h le
example : ¬ check_496f77c7568f_55 20260331 ∧ check_496f77c7568f_55 20260401 := by
  unfold check_496f77c7568f_55 reached
  decide

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文
第二十六条　违反本条例规定，在禁止区域内进行取土、挖砂、采石等可能造成水土流失活动的，由市、县（市）、双阳区、九台区人民政府水土保持主管部门责令停止违法行为，没收违法所得，并按照以下标准处罚：
（一）对个人采挖量在三百立方米以下的，处一千元以上五千元以下的罚款；三百立方米至五百立方米的，处五千元以上七千元以下的罚款；五百立方米以上的，处七千元以上一万元以下的罚款；
（二）对单位采挖量在一千立方米以下的，处二万元以上五万元以下的罚款；一千立方米至五千立方米的，处五万元以上十万元以下的罚款；五千立方米以上的，处十万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_1bdda1a1df97_26 := inBand 100000 500000
theorem rule_1bdda1a1df97_26 (fen : Nat) :
    check_1bdda1a1df97_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1bdda1a1df97_26 99999, check_1bdda1a1df97_26 100000, check_1bdda1a1df97_26 500000, check_1bdda1a1df97_26 500001) =
    (false, true, true, false) := by decide

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文
第二十七条　违反本条例规定，有下列行为之一的，由市、县（市）、双阳区、九台区人民政府水土保持主管部门责令停止违法行为，限期补办手续；逾期不补办手续的，处五万元以上五十万元以下的罚款：
（一）依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二）水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_1bdda1a1df97_27 := inBand 5000000 50000000
theorem rule_1bdda1a1df97_27 (fen : Nat) :
    check_1bdda1a1df97_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1bdda1a1df97_27 4999999, check_1bdda1a1df97_27 5000000, check_1bdda1a1df97_27 50000000, check_1bdda1a1df97_27 50000001) =
    (false, true, true, false) := by decide

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文
第三十条　违反本条例规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等的，由市、县（市）、双阳区、九台区水土保持主管部门责令停止违法行为，限期清理，按照倾倒数量处每立方米十元以上二十元以下的罚款；逾期仍不清理的，市、县（市）、双阳区、九台区水土保持主管部门可以指定有清理能力的单位代为清理，所需费用由违法行为人承担。
罚款区间 · 「十元以上二十元以下的罚款」
-/
def check_1bdda1a1df97_30 := inBand 1000 2000
theorem rule_1bdda1a1df97_30 (fen : Nat) :
    check_1bdda1a1df97_30 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_1bdda1a1df97_30 999, check_1bdda1a1df97_30 1000, check_1bdda1a1df97_30 2000, check_1bdda1a1df97_30 2001) =
    (false, true, true, false) := by decide

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文
第二十一条　有下列情形之一的，水行政主管部门经同级人民政府批准，可以对取水人的取水量予以核减或者限制：
（一）上级水行政主管部门下达的年度取水计划不能满足正常取水需要的；
（二）由于自然原因等使水资源不能满足正常供水的；
（三）地下水严重超采或者因地下水开采引起地面沉降等地质灾害的；
（四）社会总取水量增加而又无法另得水源的；
（五）出现需要核减或限制取水量的其它特殊情况。
任一情形 · 「有下列情形之一的，水行政主管部门经同级人民政府批准，可以对取水人的取水量予以核减或者限制：」
-/
def check_16ca5008cc00_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_16ca5008cc00_21 (x1 x2 x3 x4 x5 : Bool) :
    check_16ca5008cc00_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_16ca5008cc00_21, and_assoc]
example : (check_16ca5008cc00_21 false false false false false, check_16ca5008cc00_21 false false false false true, check_16ca5008cc00_21 true false false false false) =
    (false, true, true) := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文
第十九条　永久基本农田内禁止下列行为：
（一）擅自将耕地转为非耕地；
（二）建窑、建坟和非农业生产性建房；
（三）擅自挖沙、采石、采矿、取土；
（四）擅自倾倒垃圾、堆放固体废弃物；
（五）毁坏水利、水土保持设施和农田防护林，排放对农田有害的污水；
（六）其他破坏永久基本农田的行为。
禁止行为 · 「永久基本农田内禁止下列行为：」
-/
def check_ed6aa9107147_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ed6aa9107147_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ed6aa9107147_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ed6aa9107147_19, and_assoc]
example : (check_ed6aa9107147_19 false false false false false false, check_ed6aa9107147_19 false false false false false true, check_ed6aa9107147_19 true false false false false false) =
    (false, true, true) := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文
第三十二条　违反本条例规定，有下列行为之一的，依照《中华人民共和国土地管理法》和《中华人民共和国土地管理法实施条例》的有关规定，从重给予处罚：
（一）未经批准或者采取欺骗手段骗取批准，非法占用永久基本农田的；
（二）无权批准征用、使用永久基本农田的单位或者个人非法批准占用的；
（三）买卖或者以其它形式非法转让永久基本农田的；
（四）未经批准擅自将永久基本农田转为非耕地的。
任一情形 · 「违反本条例规定，有下列行为之一的，依照《中华人民共和国土地管理法》和《中华人民共和国土地管理法实施条例》的有关规定，从重给予处罚：」
-/
def check_ed6aa9107147_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ed6aa9107147_32 (x1 x2 x3 x4 : Bool) :
    check_ed6aa9107147_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ed6aa9107147_32, and_assoc]
example : (check_ed6aa9107147_32 false false false false, check_ed6aa9107147_32 false false false true, check_ed6aa9107147_32 true false false false) =
    (false, true, true) := by decide

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文
第三十二条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_8538a111b5d9_32 := reached 20231101
theorem rule_8538a111b5d9_32 (d : Nat) (h : check_8538a111b5d9_32 d) (later : Nat) (le : d ≤ later) :
    check_8538a111b5d9_32 later := reached_later h le
example : ¬ check_8538a111b5d9_32 20231031 ∧ check_8538a111b5d9_32 20231101 := by
  unfold check_8538a111b5d9_32 reached
  decide

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文
第十条　违反本条例第四条、第五条、第六条、第八条规定燃放烟花爆竹的，由公安部门责令停止燃放，处一百元以上五百元以下罚款；从事经营性活动燃放烟花爆竹的，处一万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_6ec4b6f58f1c_10 := inBand 10000 50000
theorem rule_6ec4b6f58f1c_10 (fen : Nat) :
    check_6ec4b6f58f1c_10 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_6ec4b6f58f1c_10 9999, check_6ec4b6f58f1c_10 10000, check_6ec4b6f58f1c_10 50000, check_6ec4b6f58f1c_10 50001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第十七条　本市对燃气经营实行许可证制度。
从事燃气经营活动的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
全部条件 · 「从事燃气经营活动的企业，应当具备下列条件：」
-/
def check_efdbfeede6b7_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_efdbfeede6b7_17 (x1 x2 x3 x4 x5 : Bool) :
    check_efdbfeede6b7_17 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_efdbfeede6b7_17, and_assoc]
example : (check_efdbfeede6b7_17 true true true true true, check_efdbfeede6b7_17 true true true true false, check_efdbfeede6b7_17 false true true true true) =
    (true, false, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第十九条　申请管道燃气经营许可的企业，应当向市或者双阳区、九台区燃气主管部门提出申请；申请其他燃气经营许可的企业，应当向所在地的区燃气主管部门提出申请。燃气主管部门应当自收到申请材料之日起十五日内审核完毕。对符合条件的，依法核发燃气经营许可证；不符合条件的，书面告知申请人并说明理由。
日数余量 · 「自收到申请材料之日起十五日内」
-/
def check_efdbfeede6b7_19 := remaining .day 15
theorem rule_efdbfeede6b7_19 (used : Nat) :
    (∃ r : Int, check_efdbfeede6b7_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_efdbfeede6b7_19 .day 14, check_efdbfeede6b7_19 .day 15, check_efdbfeede6b7_19 .day 16, check_efdbfeede6b7_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第二十一条　燃气经营企业不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）冒用其他企业名称或者标志从事燃气经营、服务活动。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_efdbfeede6b7_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_efdbfeede6b7_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_efdbfeede6b7_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_efdbfeede6b7_21, and_assoc]
example : (check_efdbfeede6b7_21 false false false false false false false, check_efdbfeede6b7_21 false false false false false false true, check_efdbfeede6b7_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第四十八条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）将管道燃气设施砌入墙体或者采取可能影响管道燃气设施安全的其他方式遮盖、隐蔽管道燃气设施；
（六）在有管道燃气设施的房间内住宿或者存放易燃、易爆物品；
（七）在不具备安全使用条件的场所使用、储存燃气；
（八）盗用燃气；
（九）改变燃气用途或者转供燃气。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_efdbfeede6b7_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_efdbfeede6b7_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_efdbfeede6b7_48 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_efdbfeede6b7_48, and_assoc]
example : (check_efdbfeede6b7_48 false false false false false false false false false, check_efdbfeede6b7_48 false false false false false false false false true, check_efdbfeede6b7_48 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第六十四条　违反本条例规定，新建、扩建、改建燃气设施建设工程项目未经燃气主管部门审查同意的，由燃气主管部门责令限期改正；逾期拒不改正的，没收违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_efdbfeede6b7_64 := inBand 1000000 5000000
theorem rule_efdbfeede6b7_64 (fen : Nat) :
    check_efdbfeede6b7_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_efdbfeede6b7_64 999999, check_efdbfeede6b7_64 1000000, check_efdbfeede6b7_64 5000000, check_efdbfeede6b7_64 5000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第六十五条　违反本条例规定，未取得燃气经营许可证从事燃气经营活动的，由燃气主管部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_efdbfeede6b7_65 := inBand 5000000 50000000
theorem rule_efdbfeede6b7_65 (fen : Nat) :
    check_efdbfeede6b7_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_efdbfeede6b7_65 4999999, check_efdbfeede6b7_65 5000000, check_efdbfeede6b7_65 50000000, check_efdbfeede6b7_65 50000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第六十六条　违反本条例规定，燃气经营企业不按照燃气经营许可证的规定从事燃气经营活动的，由燃气主管部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_efdbfeede6b7_66 := inBand 3000000 20000000
theorem rule_efdbfeede6b7_66 (fen : Nat) :
    check_efdbfeede6b7_66 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_efdbfeede6b7_66 2999999, check_efdbfeede6b7_66 3000000, check_efdbfeede6b7_66 20000000, check_efdbfeede6b7_66 20000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第六十七条　违反本条例规定，燃气经营企业有下列行为之一的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证的；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业的；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气的；
（五）在不具备安全条件的场所储存燃气的；
（六）要求燃气用户购买其指定的产品或者接受其提供服务的；
（七）未向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，或者未对燃气用户的燃气设施定期进行安全检查的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_efdbfeede6b7_67 := inBand 1000000 10000000
theorem rule_efdbfeede6b7_67 (fen : Nat) :
    check_efdbfeede6b7_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_efdbfeede6b7_67 999999, check_efdbfeede6b7_67 1000000, check_efdbfeede6b7_67 10000000, check_efdbfeede6b7_67 10000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第六十八条　违反本条例规定，燃气经营企业用不合格的液化石油气气瓶充装液化石油气或者用液化石油气气瓶相互转充液化石油气的，由燃气主管部门责令改正；拒不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_efdbfeede6b7_68 := inBand 300000 1000000
theorem rule_efdbfeede6b7_68 (fen : Nat) :
    check_efdbfeede6b7_68 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_efdbfeede6b7_68 299999, check_efdbfeede6b7_68 300000, check_efdbfeede6b7_68 1000000, check_efdbfeede6b7_68 1000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第六十九条　违反本条例规定，用液化石油气槽车直接向液化石油气气瓶充装液化石油气的，由燃气主管部门责令改正，没收违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_efdbfeede6b7_69 := inBand 1000000 5000000
theorem rule_efdbfeede6b7_69 (fen : Nat) :
    check_efdbfeede6b7_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_efdbfeede6b7_69 999999, check_efdbfeede6b7_69 1000000, check_efdbfeede6b7_69 5000000, check_efdbfeede6b7_69 5000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第七十一条　违反本条例规定，在燃气设施安全保护范围内从事下列活动之一的，由燃气主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）进行爆破、取土等作业或者动用明火的；
（二）倾倒、排放腐蚀性物质的；
（三）放置易燃易爆危险物品或者种植深根植物的；
（四）未与燃气经营企业共同制定燃气设施保护方案，采取相应的安全保护措施，从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的。
违反本条例规定，在燃气设施安全保护范围内建设占压地下燃气管线的建筑物、构筑物或者其他设施的，依照有关城乡规划的法律、行政法规的规定进行处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_efdbfeede6b7_71 := inBand 5000000 10000000
theorem rule_efdbfeede6b7_71 (fen : Nat) :
    check_efdbfeede6b7_71 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_efdbfeede6b7_71 4999999, check_efdbfeede6b7_71 5000000, check_efdbfeede6b7_71 10000000, check_efdbfeede6b7_71 10000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第七十二条　违反本条例规定，燃气经营企业未按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、防冻、绝缘、防雷、降压、隔离等保护装置和安全警示标志的，或者未定期进行巡查、检测、维修和维护的，或者未采取措施及时消除燃气安全事故隐患的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_efdbfeede6b7_72 := inBand 1000000 10000000
theorem rule_efdbfeede6b7_72 (fen : Nat) :
    check_efdbfeede6b7_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_efdbfeede6b7_72 999999, check_efdbfeede6b7_72 1000000, check_efdbfeede6b7_72 10000000, check_efdbfeede6b7_72 10000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第七十三条　违反本条例规定，侵占、毁损、擅自拆除、移动燃气设施或者擅自改动市政燃气设施的，由燃气主管部门责令限期改正，恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例规定，毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志的，由燃气主管部门责令限期改正，恢复原状，可以处五千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_efdbfeede6b7_73 := inBand 5000000 10000000
theorem rule_efdbfeede6b7_73 (fen : Nat) :
    check_efdbfeede6b7_73 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_efdbfeede6b7_73 4999999, check_efdbfeede6b7_73 5000000, check_efdbfeede6b7_73 10000000, check_efdbfeede6b7_73 10000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第七十四条　违反本条例规定，建设工程施工范围内有地下燃气管线等重要燃气设施，建设单位未会同施工单位与管道燃气经营企业共同制定燃气设施保护方案，或者建设单位、施工单位未采取相应的安全保护措施的，由燃气主管部门责令改正，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_efdbfeede6b7_74 := inBand 1000000 10000000
theorem rule_efdbfeede6b7_74 (fen : Nat) :
    check_efdbfeede6b7_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_efdbfeede6b7_74 999999, check_efdbfeede6b7_74 1000000, check_efdbfeede6b7_74 10000000, check_efdbfeede6b7_74 10000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第七十六条　违反本条例规定，未取得《燃气燃烧器具安装维修企业资质证书》从事燃气燃烧器具安装、维修业务的，由燃气主管部门处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_efdbfeede6b7_76 := inBand 1000000 3000000
theorem rule_efdbfeede6b7_76 (fen : Nat) :
    check_efdbfeede6b7_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_efdbfeede6b7_76 999999, check_efdbfeede6b7_76 1000000, check_efdbfeede6b7_76 3000000, check_efdbfeede6b7_76 3000001) =
    (false, true, true, false) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文
第五十二条　违反本条例第三十二条第二项规定，从事生活垃圾分类收集、运输作业的服务企业未按照生活垃圾分类的类别，分别配置相应运输作业车辆，并设置明显分类标识的，由市、县（市）区城市管理主管部门责令限期改正；逾期不改正的，处以一千元以上五千元以下的罚款。
违反本条例第三十二条第三、四、五项规定，从事生活垃圾分类收集、运输作业的服务企业有下列行为之一的，由市、县（市）区城市管理主管部门予以警告,责令其纠正违法行为、采取补救措施,并处以一千元以上五千元以下的罚款：
1.  运输作业车辆和生活垃圾分类收集设备未密闭、完好、整洁的；
（二）收集、运输生活垃圾后，未将生活垃圾分类收集容器复位，并清扫作业场地的；
（三）收集和运输过程中丢弃、撒落生活垃圾和滴漏污水，进行敞开式分拣、压缩和转运的。
违反本条例第三十二条第六项规定，从事生活垃圾分类收集、运输作业的服务企业分类收集后暂存的生活垃圾，未密闭存放、及时转运，存放时间超过十二小时的，由市、县（市）区城市管理主管部门责令限期改正，可处以五千元以上五万元以下的罚款。
违反本条例第三十二条第七项规定，从事生活垃圾分类收集、运输作业的服务企业未按照规定时间分类收集生活垃圾，并运送至市、县（市）区城市管理主管部门确定的分类处置场所的，由市、县（市）区城市管理主管部门责令限期改正，并可处以五千元以上三万元以下的罚款。
违反本条例第三十二条第九项规定，从事生活垃圾分类收集、运输作业的服务企业擅自停业、歇业的，由市、县（市）区城市管理主管部门责令限期改正，并可处以一万元以上三万元以下的罚款。
违反本条例第三十二条第十项规定，从事生活垃圾分类收集、运输作业的服务企业倒卖、转让餐厨垃圾的，由市、县（市）区城市管理主管部门责令限期改正，并处以五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_37a5d2476fb6_52 := inBand 500000 5000000
theorem rule_37a5d2476fb6_52 (fen : Nat) :
    check_37a5d2476fb6_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_37a5d2476fb6_52 499999, check_37a5d2476fb6_52 500000, check_37a5d2476fb6_52 5000000, check_37a5d2476fb6_52 5000001) =
    (false, true, true, false) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文
第五十三条　违反本条例第三十三条第一、二、三、四项规定，从事生活垃圾分类处置的单位有下列行为之一的，由市、县（市）区城市管理主管部门责令限期改正，并可处以三万元以上十万元以下的罚款。造成损失的，依法承担赔偿责任：
（一）未按照规定配置处理设施以及相应的管理人员和操作人员的；
（二）未对生活垃圾进行称重计量，记录每日生活垃圾的处置种类和数量，未将相关数据及时报送市、县（市）区城市管理主管部门的；
（三）未按照规定处理生活垃圾处置过程中产生的污水、废气、废渣、粉尘等，未定期进行水、气、噪声、土壤等环境影响监测，污染周边环境的；
（四）未对生活垃圾处理设施的性能和环保指标进行检测、评价，未向所在地城市管理主管部门报告检测、评价结果的。
违反本条例第三十三条第五项规定，从事生活垃圾分类处置的单位擅自停业、歇业的，由市、县（市）区城市管理主管部门责令限期改正，并可处以五万元以上十万元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_37a5d2476fb6_53 := inBand 3000000 10000000
theorem rule_37a5d2476fb6_53 (fen : Nat) :
    check_37a5d2476fb6_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_37a5d2476fb6_53 2999999, check_37a5d2476fb6_53 3000000, check_37a5d2476fb6_53 10000000, check_37a5d2476fb6_53 10000001) =
    (false, true, true, false) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文
第五十六条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_37a5d2476fb6_56 := reached 20190501
theorem rule_37a5d2476fb6_56 (d : Nat) (h : check_37a5d2476fb6_56 d) (later : Nat) (le : d ≤ later) :
    check_37a5d2476fb6_56 later := reached_later h le
example : ¬ check_37a5d2476fb6_56 20190430 ∧ check_37a5d2476fb6_56 20190501 := by
  unfold check_37a5d2476fb6_56 reached
  decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第十四条　电梯安装、改造、修理单位，应当遵守下列规定：
（一）施工前，应当将施工的时间、地点和内容等情况，书面告知所在地特种设备监管部门；
（二）施工时，应当检查电梯机房、井道、底坑、通道等工程是否符合电梯安全使用要求，落实安全防护措施；
（三）按照法律、法规以及安全技术规范的要求进行施工，如实记录施工过程，并在竣工验收后三十日内将监督检验报告、质量证明文件、隐蔽工程资料以及施工过程记录、重大技术问题处理文件等技术资料移交给电梯所有权人或者其委托的电梯使用管理单位，电梯在交付使用前，应当采取措施防止电梯被他人使用；
（四）安装、改造和重大修理过程，应当经检验、检测机构进行监督检验，未经监督检验或者监督检验不合格的不得交付使用。
日数余量 · 「三十日内」
-/
def check_e17ad2032e30_14 := remaining .day 30
theorem rule_e17ad2032e30_14 (used : Nat) :
    (∃ r : Int, check_e17ad2032e30_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e17ad2032e30_14 .day 29, check_e17ad2032e30_14 .day 30, check_e17ad2032e30_14 .day 31, check_e17ad2032e30_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第三十五条　电梯有下列情形之一的，电梯使用管理单位可以委托检验、检测机构进行安全评估：
（一）使用年限超过十五年的；
（二）因电梯故障导致人员伤亡的；
（三）曾遭受水浸、火灾、雷击、地震等灾害影响的；
（四）故障频率高，电梯使用管理单位认为需要安全评估且经业主同意的；
（五）其他需要进行安全评估的。
任一情形 · 「电梯有下列情形之一的，电梯使用管理单位可以委托检验、检测机构进行安全评估：」
-/
def check_e17ad2032e30_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e17ad2032e30_35 (x1 x2 x3 x4 x5 : Bool) :
    check_e17ad2032e30_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e17ad2032e30_35, and_assoc]
example : (check_e17ad2032e30_35 false false false false false, check_e17ad2032e30_35 false false false false true, check_e17ad2032e30_35 true false false false false) =
    (false, true, true) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第四十二条　特种设备监管部门在实施电梯安全监督检查过程中，发现有下列情形之一的，应当提请所在地相关部门依法查处：
（一）物业服务企业未落实电梯安全管理责任，经发出安全监察指令书拒不改正，或者因不履行物业服务合同约定致使电梯发生安全责任事故，需要对物业服务企业进行处理的；
（二）项目建设单位、电梯使用管理单位未履行电梯安全管理职责，需要追究其责任的；
（三）建筑物或者建筑结构存在影响电梯安全运行因素的。
任一情形 · 「特种设备监管部门在实施电梯安全监督检查过程中，发现有下列情形之一的，应当提请所在地相关部门依法查处：」
-/
def check_e17ad2032e30_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e17ad2032e30_42 (x1 x2 x3 : Bool) :
    check_e17ad2032e30_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e17ad2032e30_42, and_assoc]
example : (check_e17ad2032e30_42 false false false, check_e17ad2032e30_42 false false true, check_e17ad2032e30_42 true false false) =
    (false, true, true) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第四十五条　有关行政机关及其工作人员违反本条例规定，有下列情形之一的，由其上级机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）接到投诉举报后未及时处理的；
（二）发现在用电梯存在严重事故隐患未及时处理的；
（三）发现危害电梯安全的行为未依法进行查处的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有关行政机关及其工作人员违反本条例规定，有下列情形之一的，由其上级机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_e17ad2032e30_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e17ad2032e30_45 (x1 x2 x3 x4 : Bool) :
    check_e17ad2032e30_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e17ad2032e30_45, and_assoc]
example : (check_e17ad2032e30_45 false false false false, check_e17ad2032e30_45 false false false true, check_e17ad2032e30_45 true false false false) =
    (false, true, true) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第四十六条　建设单位违反本条例规定，未向电梯使用管理单位移交完整的电梯安全技术档案及电梯使用标志的，由特种设备监管部门责令限期改正；逾期未改正的，　处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e17ad2032e30_46 := inBand 1000000 3000000
theorem rule_e17ad2032e30_46 (fen : Nat) :
    check_e17ad2032e30_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e17ad2032e30_46 999999, check_e17ad2032e30_46 1000000, check_e17ad2032e30_46 3000000, check_e17ad2032e30_46 3000001) =
    (false, true, true, false) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第四十七条　电梯安装、改造、修理单位违反本条例规定，未向电梯使用管理单位移交完整的技术资料的，由特种设备监管部门责令限期改正；逾期未改正的，　处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e17ad2032e30_47 := inBand 1000000 3000000
theorem rule_e17ad2032e30_47 (fen : Nat) :
    check_e17ad2032e30_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e17ad2032e30_47 999999, check_e17ad2032e30_47 1000000, check_e17ad2032e30_47 3000000, check_e17ad2032e30_47 3000001) =
    (false, true, true, false) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第四十八条　电梯使用管理单位违反本条例规定，有下列行为之一的，由特种设备监管部门予以处罚：
（一）电梯使用管理单位发生变更，原电梯使用管理单位未将电梯安全技术档案完整移交接管单位的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；
（二）未设置安全管理机构或者配备专职、兼职的电梯安全管理人员的，责令限期改正；逾期未改正的，　处二万元以上五万元以下罚款；
（三）未在电梯的显著位置张贴有效的电梯使用标志、安全注意事项、警示标志、应急救援电话的，责令限期改正；逾期未改正的，处二万元罚款；
（四）张贴虚假电梯使用标志的，处五万元罚款；
（五）电梯紧急报警装置不能有效使用或者值班人员在电梯运行期间不在岗的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；
（六）未委托具有相应许可的电梯制造、安装、改造、修理单位对电梯进行维护保养和定期检查的，责令改正，处一万元以上五万元以下罚款；
（七）未按照规定使用电梯钥匙和机房钥匙的，责令改正，处一万元以上三万元以下罚款；
（八）停用电梯未设置停用标志和防护措施，或者未切断电梯主电源的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；
（九）发生乘客被困事故时，具备救援条件而未立即赶赴现场组织实施救援的，或者不具备应急救援条件而未立即通知电梯维护保养单位或者报告应急救援机构的，处五万元罚款。
任一情形 · 「电梯使用管理单位违反本条例规定，有下列行为之一的，由特种设备监管部门予以处罚：」
-/
def check_e17ad2032e30_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_e17ad2032e30_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_e17ad2032e30_48 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_e17ad2032e30_48, and_assoc]
example : (check_e17ad2032e30_48 false false false false false false false false false, check_e17ad2032e30_48 false false false false false false false false true, check_e17ad2032e30_48 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第四十九条　物业服务企业违反本条例规定，有下列情形之一的，由物业主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）电梯费未单独设立账户、专款专用的；
（二）未按照规定公布电梯安全管理的相关记录和电梯运行维护费用使用情况的；
（三）未对电梯费中包含电梯安全责任保险的电梯投保电梯安全责任保险的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e17ad2032e30_49 := inBand 1000000 3000000
theorem rule_e17ad2032e30_49 (fen : Nat) :
    check_e17ad2032e30_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e17ad2032e30_49 999999, check_e17ad2032e30_49 1000000, check_e17ad2032e30_49 3000000, check_e17ad2032e30_49 3000001) =
    (false, true, true, false) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第五十条　维护保养单位违反本条例规定，有下列行为之一的，由特种设备监管部门予以处罚：
（一）未按照规定将维护保养单位名称、许可范围、办公地址等信息录入特种设备安全管理系统的，责令限期改正；逾期未改正的，处一万元以上二万元以下罚款；
（二）未按照规定在电梯显著位置标明维护保养单位名称以及应急救援和投诉电话的，责令改正；逾期未改正的，处一万元以上二万元以下罚款；
（三）未按照规定公布维护保养信息的，责令限期改正；逾期未改正的，处五千元以上一万元以下罚款；
（四）应急救援电话不能有效应答，或者在乘客被困报警后三十分钟内未及时救援的，处一万元以上三万元以下罚款；
（五）电梯存在安全隐患，维护保养单位未及时向业主或者使用人公示告知的，处二万元以上五万元以下罚款；
（六）未按照规定对维护保养的电梯进行定期维护保养、未按照规定建立和保存维护保养和故障记录的，责令改正，处一万元以上二万元以下罚款；
（七）将电梯维护保养业务转包、分包或者变相转包、分包的，没收违法所得，处二万元以上三万元以下罚款。
任一情形 · 「维护保养单位违反本条例规定，有下列行为之一的，由特种设备监管部门予以处罚：」
-/
def check_e17ad2032e30_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e17ad2032e30_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e17ad2032e30_50 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e17ad2032e30_50, and_assoc]
example : (check_e17ad2032e30_50 false false false false false false false, check_e17ad2032e30_50 false false false false false false true, check_e17ad2032e30_50 true false false false false false false) =
    (false, true, true) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第五十一条　电梯检验机构及其检验人员有下列情形之一的，由市特种设备监管部门责令改正，对机构处五万元罚款，对直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款：
（一）发现电梯存在事故隐患或者严重事故隐患，未按照规定书面告知电梯使用管理单位或者未向特种设备监管部门报告的；
（二）从事电梯生产、经营或者以检验、检测机构名义推荐、监制、监销电梯，推荐电梯生产、维护保养单位的；
（三）利用检验、检测工作故意刁难电梯生产、使用管理单位的。
任一情形 · 「电梯检验机构及其检验人员有下列情形之一的，由市特种设备监管部门责令改正，对机构处五万元罚款，对直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款：」
-/
def check_e17ad2032e30_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e17ad2032e30_51 (x1 x2 x3 : Bool) :
    check_e17ad2032e30_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e17ad2032e30_51, and_assoc]
example : (check_e17ad2032e30_51 false false false, check_e17ad2032e30_51 false false true, check_e17ad2032e30_51 true false false) =
    (false, true, true) := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文
第四十条　禁止下列扰乱院前医疗急救秩序的行为：
（一）故意损毁急救医疗设备、设施和急救车辆；
（二）以侮辱、殴打等方式妨碍院前医疗急救人员实施急救；
（三）阻碍执行院前医疗急救任务的急救车辆通行；
（四）违反规定设置、使用急救车辆警报器、标志灯具；
（五）恶意拨打“120”急救呼叫电话，编造虚假信息干扰院前医疗急救工作；
（六）盗用、冒用院前医疗急救机构名义；
（七）擅自设立院前医疗急救机构、非法从事院前医疗急救活动；
（八）其他扰乱院前医疗急救秩序的行为。
禁止行为 · 「禁止下列扰乱院前医疗急救秩序的行为：」
-/
def check_ce4d30c74586_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ce4d30c74586_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ce4d30c74586_40 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ce4d30c74586_40, and_assoc]
example : (check_ce4d30c74586_40 false false false false false false false false, check_ce4d30c74586_40 false false false false false false false true, check_ce4d30c74586_40 true false false false false false false false) =
    (false, true, true) := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文
第四十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_ce4d30c74586_48 := reached 20250501
theorem rule_ce4d30c74586_48 (d : Nat) (h : check_ce4d30c74586_48 d) (later : Nat) (le : d ≤ later) :
    check_ce4d30c74586_48 later := reached_later h le
example : ¬ check_ce4d30c74586_48 20250430 ∧ check_ce4d30c74586_48 20250501 := by
  unfold check_ce4d30c74586_48 reached
  decide

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文
第十一条　有下列情形之一的成果，不得申报社会科学优秀成果奖：
（一）已经在相当于或者高于本条例奖励级别的评奖中获奖的；
（二）著作权有争议尚未解决的；
（三）法律法规及规章规定属于保密范围内的；
（四）大事记、概览、辑集的人物传略、统计资料、年鉴、文件、领导讲话、工作总结和工作汇报等。
任一情形 · 「有下列情形之一的成果，不得申报社会科学优秀成果奖：」
-/
def check_bc76fff56a18_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bc76fff56a18_11 (x1 x2 x3 x4 : Bool) :
    check_bc76fff56a18_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bc76fff56a18_11, and_assoc]
example : (check_bc76fff56a18_11 false false false false, check_bc76fff56a18_11 false false false true, check_bc76fff56a18_11 true false false false) =
    (false, true, true) := by decide

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文
第三十七条　违反本条例第二十二条第二款、第二十五条第二款规定的，由卫生计生部门、工商行政管理部门依据各自职责责令改正，给予警告，并处五千元以上一万元以下罚款，有违法所得的，没收违法所得；造成严重后果的，责令暂停六个月以上一年以下执业活动，直至吊销执业证书或者营业执照。
心理咨询人员、专门从事心理治疗的人员在心理咨询、心理治疗活动中造成他人人身、财产或者其他损害的，依法承担民事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8107e6000256_37 := inBand 500000 1000000
theorem rule_8107e6000256_37 (fen : Nat) :
    check_8107e6000256_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8107e6000256_37 499999, check_8107e6000256_37 500000, check_8107e6000256_37 1000000, check_8107e6000256_37 1000001) =
    (false, true, true, false) := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文
第四十八条　违反本条例规定，作为统计调查对象的国家机关、企业事业单位或者其他组织有下列行为之一的，由市、县（市）区人民政府统计机构责令改正，给予警告，可以予以通报；其直接负责的主管人员和其他直接责任人员属于国家工作人员的，由有权机关依法给予处分：
（一）拒绝提供统计资料或者经催报后仍未按时提供统计资料的；
（二）提供不真实或者不完整的统计资料的；
（三）拒绝答复或者不如实答复统计检查查询书的；
（四）拒绝、阻碍统计调查、统计检查的；
（五）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的。
企业事业单位或者其他组织有前款所列行为之一的，可以并处五万元以下罚款；情节严重的，并处五万元以上二十万元以下罚款。
个体工商户有本条第一款所列行为之一的，由市、县（市）区人民政府统计机构责令改正，给予警告，可以并处一万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b878de13e74a_48 := inBand 5000000 20000000
theorem rule_b878de13e74a_48 (fen : Nat) :
    check_b878de13e74a_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b878de13e74a_48 4999999, check_b878de13e74a_48 5000000, check_b878de13e74a_48 20000000, check_b878de13e74a_48 20000001) =
    (false, true, true, false) := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文
第五十一条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_b878de13e74a_51 := reached 20200101
theorem rule_b878de13e74a_51 (d : Nat) (h : check_b878de13e74a_51 d) (later : Nat) (le : d ≤ later) :
    check_b878de13e74a_51 later := reached_later h le
example : ¬ check_b878de13e74a_51 20191231 ∧ check_b878de13e74a_51 20200101 := by
  unfold check_b878de13e74a_51 reached
  decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第三十四条　违反本条例规定，未取得畜禽屠宰许可证擅自从事屠宰畜禽活动的，由畜牧业主管部门依法予以取缔，没收畜禽、肉品、屠宰工具和设备及违法所得，并处以货值金额三倍以上五倍以下的罚款；货值金额难以确定的，对单位并处以十万元以上二十万元以下的罚款，对个人并处以五千元以上一万元以下的罚款。
明知他人违法屠宰畜禽，仍为其提供屠宰场所、肉品贮存场所或者设施的，由畜牧业主管部门责令停止违法行为，没收违法所得，对单位并处以二万元以上五万元以下的罚款，对个人并处以五千元以上一万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_d77b6c85b624_34 := inBand 10000000 20000000
theorem rule_d77b6c85b624_34 (fen : Nat) :
    check_d77b6c85b624_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_d77b6c85b624_34 9999999, check_d77b6c85b624_34 10000000, check_d77b6c85b624_34 20000000, check_d77b6c85b624_34 20000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第三十五条　违反本条例规定，在有活禽交易的市场内，市场开办者未按照有关规定履行检查、报告义务的，由市场监督主管部门责令改正，没收违法所得，并处以五万元以上二十万元以下的罚款；造成严重后果的，责令停业，直至原发证机关依法吊销相关许可证。经营业主违反动物防疫、卫生、活禽宰杀等有关规定的，由市场监督主管部门按照有关规定进行处罚。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_d77b6c85b624_35 := inBand 5000000 20000000
theorem rule_d77b6c85b624_35 (fen : Nat) :
    check_d77b6c85b624_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d77b6c85b624_35 4999999, check_d77b6c85b624_35 5000000, check_d77b6c85b624_35 20000000, check_d77b6c85b624_35 20000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第三十六条　违反本条例规定，畜禽屠宰厂（场）生产区域未定期清洗消毒，保持清洁；出厂（场）的肉品带有污血、伤斑、病灶及有害腺体的，由畜牧业主管部门责令改正，并处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_d77b6c85b624_36 := inBand 100000 1000000
theorem rule_d77b6c85b624_36 (fen : Nat) :
    check_d77b6c85b624_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d77b6c85b624_36 99999, check_d77b6c85b624_36 100000, check_d77b6c85b624_36 1000000, check_d77b6c85b624_36 1000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第三十七条　违反本条例规定，畜禽屠宰厂（场）、其他组织或者个人对畜禽、肉品注入水或者注入其他物质的，由畜牧业主管部门没收注入水或者注入其他物质的畜禽、肉品、注入工具和设备以及违法所得，并处以货值金额三倍以上五倍以下的罚款，对畜禽屠宰厂（场）或者其他组织的主要负责人处以一万元以上二万元以下的罚款；货值金额难以确定的，对畜禽屠宰厂（场）或者其他组织并处以五万元以上十万元以下的罚款，对个人并处以一万元以上二万元以下的罚款。
畜禽屠宰厂（场）对畜禽、肉品注入水或者注入其他物质的，除依照前款规定处罚外，还应当由畜牧业主管部门责令停业整顿；造成严重后果，或者两次以上对畜禽、肉品注入水或者注入其他物质的，由市、县（市）人民政府吊销其畜禽屠宰许可证。
畜禽屠宰厂（场）屠宰注入水或者注入其他物质的畜禽的，由畜牧业主管部门责令改正，没收注入水或者注入其他物质的畜禽、肉品以及违法所得，并处以货值金额一倍以上三倍以下的罚款，对其主要负责人处以一万元以上二万元以下的罚款；货值金额难以确定的，并处以二万元以上五万元以下的罚款；拒不改正的，责令停业整顿；造成严重后果的，由市、县（市）人民政府吊销其畜禽屠宰许可证。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d77b6c85b624_37 := inBand 5000000 10000000
theorem rule_d77b6c85b624_37 (fen : Nat) :
    check_d77b6c85b624_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d77b6c85b624_37 4999999, check_d77b6c85b624_37 5000000, check_d77b6c85b624_37 10000000, check_d77b6c85b624_37 10000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第三十八条　违反本条例规定，畜禽屠宰厂（场）有下列情形之一的，由畜牧业主管部门责令限期改正，处以二万元以上五万元以下的罚款；逾期不改正的，责令停业整顿，对其主要负责人处以五千元以上一万元以下的罚款：
（一）屠宰畜禽和肉品品质检验不符合国家、省规定的操作规程和技术要求的；
（二）对品质检验不合格的肉品，未按照国家和省有关规定处理并如实记录处理情况的；
（三）未建立肉品质量安全追溯体系，未采用信息化手段采集、留存生产经营信息的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d77b6c85b624_38 := inBand 2000000 5000000
theorem rule_d77b6c85b624_38 (fen : Nat) :
    check_d77b6c85b624_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d77b6c85b624_38 1999999, check_d77b6c85b624_38 2000000, check_d77b6c85b624_38 5000000, check_d77b6c85b624_38 5000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第三十九条　违反本条例规定，畜禽屠宰厂（场）出厂（场）未经肉品品质检验或者检验不合格肉品的，由畜牧业主管部门责令停业整顿，没收肉品和违法所得，并处以货值金额一倍以上三倍以下的罚款，对其主要负责人处以一万元以上二万元以下的罚款；货值金额难以确定的，并处以五万元以上十万元以下的罚款；造成严重后果的，由市、县（市）人民政府吊销其畜禽屠宰许可证。
出厂未经检疫或者检疫不合格的畜禽肉品，由动物卫生监督机构按照有关法律、法规的规定予以处罚。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_d77b6c85b624_39 := inBand 1000000 2000000
theorem rule_d77b6c85b624_39 (fen : Nat) :
    check_d77b6c85b624_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_d77b6c85b624_39 999999, check_d77b6c85b624_39 1000000, check_d77b6c85b624_39 2000000, check_d77b6c85b624_39 2000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十条　违反本条例规定，畜禽屠宰厂（场）出厂（场）的种公母猪和晚阉猪肉品，未加施专用检验标识的，由畜牧业主管部门责令立即改正，可以处三千元以上五千元以下的罚款；拒不改正的，没收相应肉品。
罚款区间 · 「三千元以上五千元以下的罚款」
-/
def check_d77b6c85b624_40 := inBand 300000 500000
theorem rule_d77b6c85b624_40 (fen : Nat) :
    check_d77b6c85b624_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_d77b6c85b624_40 299999, check_d77b6c85b624_40 300000, check_d77b6c85b624_40 500000, check_d77b6c85b624_40 500001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十一条　销售种公母猪和晚阉猪肉品，未在销售场所明示告知消费者的，由市场监督主管部门责令立即改正；拒不改正的，没收相应肉品，并处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_d77b6c85b624_41 := inBand 500000 1000000
theorem rule_d77b6c85b624_41 (fen : Nat) :
    check_d77b6c85b624_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d77b6c85b624_41 499999, check_d77b6c85b624_41 500000, check_d77b6c85b624_41 1000000, check_d77b6c85b624_41 1000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十二条　违反本条例规定，收购、加工、经营法定禁止收购、加工、经营的肉品，尚不构成犯罪的，由市场监督主管部门没收尚未销售、加工的肉品以及违法所得，并可以没收用于违法收购、加工、经营的工具、设备、原料等物品；违法生产经营的肉品货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；情节严重的，吊销食品生产经营许可证。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_d77b6c85b624_42 := inBand 10000000 15000000
theorem rule_d77b6c85b624_42 (fen : Nat) :
    check_d77b6c85b624_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_d77b6c85b624_42 9999999, check_d77b6c85b624_42 10000000, check_d77b6c85b624_42 15000000, check_d77b6c85b624_42 15000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十三条　违反本条例规定，肉品经营者有下列情形之一的，由市场监督主管部门责令改正，给予警告；拒不改正的，对单位处一千元以上一万元以下的罚款；对个人处二百元以上一千元以下的罚款：
（一）加工、销售肉品，未穿戴清洁工作衣、帽等的；
（二）销售肉品未在摊位（柜台）明显位置，明示销售者姓名或者名称等有关信息、肉品来源、检疫和检验合格证明的；
（三）销售肉品未使用肉品专用工具和防蝇、防尘设施，露天销售肉品的。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_d77b6c85b624_43 := inBand 100000 1000000
theorem rule_d77b6c85b624_43 (fen : Nat) :
    check_d77b6c85b624_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d77b6c85b624_43 99999, check_d77b6c85b624_43 100000, check_d77b6c85b624_43 1000000, check_d77b6c85b624_43 1000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十四条　违反本条例规定，有下列情形之一的，由市场监督主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，依法责令停产停业，直至吊销许可证：
（一）肉品加工、经营企业未制定肉品质量安全事故处置方案的；
（二）加工、销售肉品的人员，未取得健康证明的；
（三）肉品加工、经营企业未按照规定留存肉品质量和来源等有关信息记录的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_d77b6c85b624_44 := inBand 500000 5000000
theorem rule_d77b6c85b624_44 (fen : Nat) :
    check_d77b6c85b624_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d77b6c85b624_44 499999, check_d77b6c85b624_44 500000, check_d77b6c85b624_44 5000000, check_d77b6c85b624_44 5000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十五条　违反本条例第二十三条规定，销售熟肉制品的，由市场监督主管部门责令改正，给予警告；拒不改正的，处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_d77b6c85b624_45 := inBand 500000 3000000
theorem rule_d77b6c85b624_45 (fen : Nat) :
    check_d77b6c85b624_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_d77b6c85b624_45 499999, check_d77b6c85b624_45 500000, check_d77b6c85b624_45 3000000, check_d77b6c85b624_45 3000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十六条　违反本条例第二十四条规定，销售肉品未按照要求明示相关信息的，由市场监督主管部门责令改正，给予警告；拒不改正的，处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_d77b6c85b624_46 := inBand 500000 1000000
theorem rule_d77b6c85b624_46 (fen : Nat) :
    check_d77b6c85b624_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d77b6c85b624_46 499999, check_d77b6c85b624_46 500000, check_d77b6c85b624_46 1000000, check_d77b6c85b624_46 1000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十七条　违反本条例规定，市场开办者未建立和落实肉品质量安全管理制度，配备肉品质量安全管理人员，每日未对肉品查验证明，核对种类、数量的，由市场监督主管部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_d77b6c85b624_47 := inBand 500000 3000000
theorem rule_d77b6c85b624_47 (fen : Nat) :
    check_d77b6c85b624_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_d77b6c85b624_47 499999, check_d77b6c85b624_47 500000, check_d77b6c85b624_47 3000000, check_d77b6c85b624_47 3000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第四十八条　违反本条例规定贮存或者运输肉品的，由畜牧业、市场监督主管部门按照各自的职责责令改正；拒不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_d77b6c85b624_48 := inBand 1000000 3000000
theorem rule_d77b6c85b624_48 (fen : Nat) :
    check_d77b6c85b624_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d77b6c85b624_48 999999, check_d77b6c85b624_48 1000000, check_d77b6c85b624_48 3000000, check_d77b6c85b624_48 3000001) =
    (false, true, true, false) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第五十一条　本条例自2019年 5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_d77b6c85b624_51 := reached 20190501
theorem rule_d77b6c85b624_51 (d : Nat) (h : check_d77b6c85b624_51 d) (later : Nat) (le : d ≤ later) :
    check_d77b6c85b624_51 later := reached_later h le
example : ¬ check_d77b6c85b624_51 20190430 ∧ check_d77b6c85b624_51 20190501 := by
  unfold check_d77b6c85b624_51 reached
  decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文
第十六条　因建设施工等需要临时用水的，应当向辖区水行政主管部门或者城市节约用水主管部门书面申请临时用水计划指标。
水行政主管部门或者城市节约用水主管部门应当自收到申请之日起十五个工作日内决定是否予以批准，并给予书面答复。
获得批准的临时计划用水户应当及时办理临时用水手续，按照规定安装符合要求的用水计量设施、缴纳水费或者水资源费，并指派专人管理临时用水。
工作日数余量 · 「自收到申请之日起十五个工作日内」
-/
def check_3cc866b87cd9_16 := remaining .workday 15
theorem rule_3cc866b87cd9_16 (used : Nat) :
    (∃ r : Int, check_3cc866b87cd9_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_3cc866b87cd9_16 .workday 14, check_3cc866b87cd9_16 .workday 15, check_3cc866b87cd9_16 .workday 16, check_3cc866b87cd9_16 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文
第二十三条　新建、改建、扩建的建设项目，建设单位应当依据相关规定制定节水措施方案，配套建设节水设施。新建建设项目的节水措施方案，报水行政主管部门会同相关主管部门审核；改建、扩建建设项目的节水措施方案，报用水计划下达部门会同相关主管部门审核。
节水设施应当与主体工程同时设计、同时施工、同时投产。
节水设施或者单项节水工程竣工后，建设单位应当在十五个工作日内向水行政主管部门或者城市节约用水主管部门提出验收申请，经验收合格后方可投入使用。
工作日数余量 · 「十五个工作日内」
-/
def check_3cc866b87cd9_23 := remaining .workday 15
theorem rule_3cc866b87cd9_23 (used : Nat) :
    (∃ r : Int, check_3cc866b87cd9_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_3cc866b87cd9_23 .workday 14, check_3cc866b87cd9_23 .workday 15, check_3cc866b87cd9_23 .workday 16, check_3cc866b87cd9_23 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文
第四十三条　违反本条例第十一条、第十七条第一款规定，未按规定报送下一年度用水计划申请或者调整用水计划未获批准而擅自增加用水的，由水行政主管部门和城市节约用水主管部门责令限期改正，并处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_3cc866b87cd9_43 := inBand 200000 500000
theorem rule_3cc866b87cd9_43 (fen : Nat) :
    check_3cc866b87cd9_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_3cc866b87cd9_43 199999, check_3cc866b87cd9_43 200000, check_3cc866b87cd9_43 500000, check_3cc866b87cd9_43 500001) =
    (false, true, true, false) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文
第四十四条　违反本条例第十六条第一款规定，临时用水未办理手续的，由水行政主管部门或者城市节约用水主管部门责令停止违法行为，限五个工作日内补办临时用水手续；逾期不补办的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_3cc866b87cd9_44 := inBand 200000 500000
theorem rule_3cc866b87cd9_44 (fen : Nat) :
    check_3cc866b87cd9_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_3cc866b87cd9_44 199999, check_3cc866b87cd9_44 200000, check_3cc866b87cd9_44 500000, check_3cc866b87cd9_44 500001) =
    (false, true, true, false) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文
第四十五条　违反本条例第十八条第一款规定，未安装用水计量设施的，由水行政主管部门或者城市节约用水主管部门处五千元以上二万元以下罚款；计量设施不能正常运行的，责令改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3cc866b87cd9_45 := inBand 500000 2000000
theorem rule_3cc866b87cd9_45 (fen : Nat) :
    check_3cc866b87cd9_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3cc866b87cd9_45 499999, check_3cc866b87cd9_45 500000, check_3cc866b87cd9_45 2000000, check_3cc866b87cd9_45 2000001) =
    (false, true, true, false) := by decide

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文
第五十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_f05c7bb461dc_50 := reached 20230101
theorem rule_f05c7bb461dc_50 (d : Nat) (h : check_f05c7bb461dc_50 d) (later : Nat) (le : d ≤ later) :
    check_f05c7bb461dc_50 later := reached_later h le
example : ¬ check_f05c7bb461dc_50 20221231 ∧ check_f05c7bb461dc_50 20230101 := by
  unfold check_f05c7bb461dc_50 reached
  decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文
第三十二条　禁止下列损害轨道交通设施和影响运营安全的行为：
（一）擅自操作有警示标识的按钮、开关装置，非紧急情况下动用应急或者安全装置；
（二）损坏列车、隧道、轨道、路基、桥梁、车站等设施设备；
（三）损坏和干扰机电设备、电缆、通信信号系统、供电系统、防护监视系统；
（四）毁损、遮盖或者移动安全、消防警示标识和疏散导向、站牌等标识以及防护监视设备；
（五）非法拦截列车或者在轨道上丢弃物品、放置障碍物；
（六）擅自进入轨道、隧道或者其他有禁止进入标识的区域；
（七）攀爬或者翻越围墙、栏杆、闸机、机车等；
（八）阻碍安全门、屏蔽门、列车门关闭，强行上下车；
（九）在通风亭、冷却塔外侧十米内堆放物品，或者在通风口、车站出入口五十米范围内存放易燃、易爆、有毒、放射性及危害他人安全和健康的危险物品；
（十）在轨道交通地面线路和高架线路弯道两侧修建妨碍行车瞭望的建（构）筑物，或者种植妨碍行车瞭望的树木；
（十一）其他损害轨道交通设施和影响运营安全的行为。
禁止行为 · 「禁止下列损害轨道交通设施和影响运营安全的行为：」
-/
def check_2ed894ca30c5_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_2ed894ca30c5_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_2ed894ca30c5_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_2ed894ca30c5_32, and_assoc]
example : (check_2ed894ca30c5_32 false false false false false false false false false false false, check_2ed894ca30c5_32 false false false false false false false false false false true, check_2ed894ca30c5_32 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文
第四十九条　违反本条例规定，轨道交通运营单位有下列情形之一的，由市交通运输主管部门责令改正，并可处五千元以下罚款：
（一）违反本条例第二十四条第二款规定，未按照规定公布有关事项的；
（二）违反本条例第二十六条第一款规定，未统一设置安全、消防、疏散等各类导向标识的。
任一情形 · 「违反本条例规定，轨道交通运营单位有下列情形之一的，由市交通运输主管部门责令改正，并可处五千元以下罚款：」
-/
def check_2ed894ca30c5_49 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2ed894ca30c5_49 (x1 x2 : Bool) :
    check_2ed894ca30c5_49 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2ed894ca30c5_49]
example : (check_2ed894ca30c5_49 false false, check_2ed894ca30c5_49 false true, check_2ed894ca30c5_49 true false) =
    (false, true, true) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文
第五十条　违反本条例规定，轨道交通运营单位有下列情形之一的，由市交通运输主管部门责令改正，并可处一万元以下罚款：
（一）违反本条例第二十七条规定，未按照国家和省、市有关轨道交通设施的安全标准和技术规范设置安全器材和设备，或者未保持完好的；
（二）违反本条例第四十二条第二款规定，未按照规定制定运营突发事件应急处置方案的。
任一情形 · 「违反本条例规定，轨道交通运营单位有下列情形之一的，由市交通运输主管部门责令改正，并可处一万元以下罚款：」
-/
def check_2ed894ca30c5_50 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2ed894ca30c5_50 (x1 x2 : Bool) :
    check_2ed894ca30c5_50 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2ed894ca30c5_50]
example : (check_2ed894ca30c5_50 false false, check_2ed894ca30c5_50 false true, check_2ed894ca30c5_50 true false) =
    (false, true, true) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文
第五十四条　违反本条例第三十三条规定，在车站和列车内，有影响轨道交通行为的，由轨道交通运营单位责令改正；拒不改正的，处二十元以上五十元以下罚款；情节严重的，处五十元以上二百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_2ed894ca30c5_54 := inBand 2000 5000
theorem rule_2ed894ca30c5_54 (fen : Nat) :
    check_2ed894ca30c5_54 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_2ed894ca30c5_54 1999, check_2ed894ca30c5_54 2000, check_2ed894ca30c5_54 5000, check_2ed894ca30c5_54 5001) =
    (false, true, true, false) := by decide

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文
第二十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a5f58f2ad871_22 := reached 20240101
theorem rule_a5f58f2ad871_22 (d : Nat) (h : check_a5f58f2ad871_22 d) (later : Nat) (le : d ≤ later) :
    check_a5f58f2ad871_22 later := reached_later h le
example : ¬ check_a5f58f2ad871_22 20231231 ∧ check_a5f58f2ad871_22 20240101 := by
  unfold check_a5f58f2ad871_22 reached
  decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第三十一条　违反本条例第十五条第一款规定，邮政企业提供邮政普遍服务不符合邮政普遍服务标准的，由市邮政管理部门责令改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款；对直接负责的主管人员和其他直接责任人员给予处分。
违反本条例第十五条第二款规定，快递企业提供快递服务违反快递服务标准，严重损害用户利益的，由市邮政管理部门责令改正，处五千元以上三万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ecc38452e79c_31 := inBand 1000000 5000000
theorem rule_ecc38452e79c_31 (fen : Nat) :
    check_ecc38452e79c_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ecc38452e79c_31 999999, check_ecc38452e79c_31 1000000, check_ecc38452e79c_31 5000000, check_ecc38452e79c_31 5000001) =
    (false, true, true, false) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第三十二条　违反本条例第十七条第一款、第四款、第五款规定，邮政企业、快递企业不建立或者不执行收寄验视制度，违反法律、行政法规以及国务院和国务院有关部门关于禁止寄递或者限制寄递物品的规定，收寄邮件、快件未查验寄件人身份并登记身份信息，发现寄件人提供身份信息不实仍予收寄，或者未按照规定对邮件、快件进行安全检查的，由市邮政管理部门依照《中华人民共和国邮政法》、《中华人民共和国反恐怖主义法》的规定予以处罚。
违反本条例第十七条第三款规定，邮政企业、快递企业未按照规定加盖收寄验视戳记的，由市邮政管理部门责令改正，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_ecc38452e79c_32 := inBand 200000 500000
theorem rule_ecc38452e79c_32 (fen : Nat) :
    check_ecc38452e79c_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_ecc38452e79c_32 199999, check_ecc38452e79c_32 200000, check_ecc38452e79c_32 500000, check_ecc38452e79c_32 500001) =
    (false, true, true, false) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第三十三条　违反本条例第二十条第（一）项规定，私自开拆、隐匿、毁弃、盗窃邮件、快件，尚不构成犯罪的，依法给予治安管理处罚。
违反本条例第二十条第（二）项、第（三）项、第（四）项规定的，由邮政管理部门责令改正，可以处三千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_ecc38452e79c_33 := inBand 300000 1000000
theorem rule_ecc38452e79c_33 (fen : Nat) :
    check_ecc38452e79c_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_ecc38452e79c_33 299999, check_ecc38452e79c_33 300000, check_ecc38452e79c_33 1000000, check_ecc38452e79c_33 1000001) =
    (false, true, true, false) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第三十四条　违反本条例第二十二条规定，邮政企业、快递企业未定期报送相关经营信息的，由市邮政管理部门责令改正，可以处五千元以下罚款；逾期未改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_ecc38452e79c_34 := inBand 500000 1000000
theorem rule_ecc38452e79c_34 (fen : Nat) :
    check_ecc38452e79c_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ecc38452e79c_34 499999, check_ecc38452e79c_34 500000, check_ecc38452e79c_34 1000000, check_ecc38452e79c_34 1000001) =
    (false, true, true, false) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第三十五条　违反本条例第二十五条第二款规定，邮政企业利用邮政专用车辆从事邮件运递以外的经营性活动，或者以出租等方式允许其他单位或者个人使用带有邮政专用标志的车辆的，由市邮政管理部门责令改正，没收违法所得，可以并处二万元以下的罚款；情节严重的，并处二万元以上十万元以下的罚款；对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_ecc38452e79c_35 := inBand 2000000 10000000
theorem rule_ecc38452e79c_35 (fen : Nat) :
    check_ecc38452e79c_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ecc38452e79c_35 1999999, check_ecc38452e79c_35 2000000, check_ecc38452e79c_35 10000000, check_ecc38452e79c_35 10000001) =
    (false, true, true, false) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第三十六条　违反本条例第二十八条规定，邮政企业、快递企业违法泄露用户使用邮政服务或者快递服务信息，尚不构成犯罪的，由市邮政管理部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；对邮政企业直接负责的主管人员和其他直接责任人员给予处分；对快递企业，邮政管理部门可以责令停业整顿直至吊销其快递业务经营许可证。
邮政企业、快递企业从业人员有前款规定的违法行为，由市邮政管理部门责令改正，没收违法所得，并处五千元以上一万元以下的罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ecc38452e79c_36 := inBand 1000000 5000000
theorem rule_ecc38452e79c_36 (fen : Nat) :
    check_ecc38452e79c_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ecc38452e79c_36 999999, check_ecc38452e79c_36 1000000, check_ecc38452e79c_36 5000000, check_ecc38452e79c_36 5000001) =
    (false, true, true, false) := by decide

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文
第三十一条　任何单位和个人不得有下列行为：
（一）用野生动物及其制品加工制作食品；
（二）为用野生动物及其制品加工制作食品以及食用该食品
提供交易、消费条件、场所或者其他服务；
（三）用野生动物及其制品的名称、别称、图案等制作餐饮招牌、菜谱；
（四）为违法出售、购买、利用野生动物及其制品发布广告。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_0c94c44f86b9_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0c94c44f86b9_31 (x1 x2 x3 x4 : Bool) :
    check_0c94c44f86b9_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0c94c44f86b9_31, and_assoc]
example : (check_0c94c44f86b9_31 false false false false, check_0c94c44f86b9_31 false false false true, check_0c94c44f86b9_31 true false false false) =
    (false, true, true) := by decide

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文
第四十四条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_0c94c44f86b9_44 := reached 20201001
theorem rule_0c94c44f86b9_44 (d : Nat) (h : check_0c94c44f86b9_44 d) (later : Nat) (le : d ≤ later) :
    check_0c94c44f86b9_44 later := reached_later h le
example : ¬ check_0c94c44f86b9_44 20200930 ∧ check_0c94c44f86b9_44 20201001 := by
  unfold check_0c94c44f86b9_44 reached
  decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文
第二十二条　受害人住所地或者经常居住地公安派出所应当在告诫书送达之日起的十日内对收到告诫书的加害人、受害人进行回访，并根据回访情况会同加害人、受害人住所地或者经常居住地的居民委员会或者村民委员会继续做好加害人、受害人的法治教育、跟踪调解、心理疏导、家庭关系指导等工作，监督加害人不再实施家庭暴力，并做好查访记录。
日数余量 · 「十日内」
-/
def check_b285b05dbf89_22 := remaining .day 10
theorem rule_b285b05dbf89_22 (used : Nat) :
    (∃ r : Int, check_b285b05dbf89_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b285b05dbf89_22 .day 9, check_b285b05dbf89_22 .day 10, check_b285b05dbf89_22 .day 11, check_b285b05dbf89_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第三十二条　有下列行为之一的，由生态环境部门责令停止违法行为，处十万元以上二十万元以下罚款，情节严重的处二十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭，并进行生态修复：
（一）在一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在准保护区内新建、扩建制药、化工、造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼油、电镀、农药等对水体污染严重的建设项目，或者改建建设项目增加排污量的。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_5c11ad1a5271_32 := inBand 10000000 20000000
theorem rule_5c11ad1a5271_32 (fen : Nat) :
    check_5c11ad1a5271_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_5c11ad1a5271_32 9999999, check_5c11ad1a5271_32 10000000, check_5c11ad1a5271_32 20000000, check_5c11ad1a5271_32 20000001) =
    (false, true, true, false) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第三十三条　在保护区内设置排污口的，由市、县（市）区人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_5c11ad1a5271_33 := inBand 10000000 50000000
theorem rule_5c11ad1a5271_33 (fen : Nat) :
    check_5c11ad1a5271_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5c11ad1a5271_33 9999999, check_5c11ad1a5271_33 10000000, check_5c11ad1a5271_33 50000000, check_5c11ad1a5271_33 50000001) =
    (false, true, true, false) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第三十五条　在保护区内，建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场的，由生态环境部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_5c11ad1a5271_35 := inBand 10000000 100000000
theorem rule_5c11ad1a5271_35 (fen : Nat) :
    check_5c11ad1a5271_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_5c11ad1a5271_35 9999999, check_5c11ad1a5271_35 10000000, check_5c11ad1a5271_35 100000000, check_5c11ad1a5271_35 100000001) =
    (false, true, true, false) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第三十六条　在一级保护区内从事畜禽养殖、网箱养殖或者组织进行旅游、游泳、垂钓或者其他可能污染饮用水水体的活动，以及在保护区内开矿、采砂、放牧的，由生态环境部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_5c11ad1a5271_36 := inBand 2000000 10000000
theorem rule_5c11ad1a5271_36 (fen : Nat) :
    check_5c11ad1a5271_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5c11ad1a5271_36 1999999, check_5c11ad1a5271_36 2000000, check_5c11ad1a5271_36 10000000, check_5c11ad1a5271_36 10000001) =
    (false, true, true, false) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第三十八条　在保护范围内，有下列行为之一的，由生态环境部门或者县（市）区人民政府指定的监督管理部门责令改正，并处两千元以上一万元以下的罚款：
（一）设置渗水的厕所、粪坑、垃圾堆、畜圈、渗水坑、化粪池；
（二）设立粪便、生活垃圾的收集、转运站；
（三）建设畜禽养殖设施；
（四）从事洗涤、旅游、水产养殖或者其他可能污染饮用水水体的活动。
任一情形 · 「在保护范围内，有下列行为之一的，由生态环境部门或者县（市）区人民政府指定的监督管理部门责令改正，并处两千元以上一万元以下的罚款：」
-/
def check_5c11ad1a5271_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5c11ad1a5271_38 (x1 x2 x3 x4 : Bool) :
    check_5c11ad1a5271_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5c11ad1a5271_38, and_assoc]
example : (check_5c11ad1a5271_38 false false false false, check_5c11ad1a5271_38 false false false true, check_5c11ad1a5271_38 true false false false) =
    (false, true, true) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第三十九条　在保护范围内，有下列行为之一的，由生态环境部门或者县（市）区人民政府指定的监督管理部门责令改正，并处一万元以上十万元以下的罚款：
（一）施用高残留、高毒农药，随意丢弃和处置农药包装物及清洗器械；
（二）新建、改建、扩建排放污染物的建设项目。
任一情形 · 「在保护范围内，有下列行为之一的，由生态环境部门或者县（市）区人民政府指定的监督管理部门责令改正，并处一万元以上十万元以下的罚款：」
-/
def check_5c11ad1a5271_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5c11ad1a5271_39 (x1 x2 : Bool) :
    check_5c11ad1a5271_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5c11ad1a5271_39]
example : (check_5c11ad1a5271_39 false false, check_5c11ad1a5271_39 false true, check_5c11ad1a5271_39 true false) =
    (false, true, true) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第四十二条　以拖延、围堵、滞留执法人员等方式拒绝、阻挠生态环境部门或者其他依法行使监督管理权的部门的监督检查，或者在接受监督检查时弄虚作假的，由生态环境部门或者其他依法行使监督管理权的部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5c11ad1a5271_42 := inBand 2000000 20000000
theorem rule_5c11ad1a5271_42 (fen : Nat) :
    check_5c11ad1a5271_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5c11ad1a5271_42 1999999, check_5c11ad1a5271_42 2000000, check_5c11ad1a5271_42 20000000, check_5c11ad1a5271_42 20000001) =
    (false, true, true, false) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第四十三条　市生态环境部门或者其他依照本条例规定行使监督管理权的部门，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可或者办理批准文件的；
（二）发现违法行为或者接到对违法行为的举报后不予查处的；
（三）滥用职权、玩忽职守、徇私舞弊的；
（四）有其他未依照本条例规定履行职责的行为的。
任一情形 · 「市生态环境部门或者其他依照本条例规定行使监督管理权的部门，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5c11ad1a5271_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5c11ad1a5271_43 (x1 x2 x3 x4 : Bool) :
    check_5c11ad1a5271_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5c11ad1a5271_43, and_assoc]
example : (check_5c11ad1a5271_43 false false false false, check_5c11ad1a5271_43 false false false true, check_5c11ad1a5271_43 true false false false) =
    (false, true, true) := by decide

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文
第二十二条　禁止在度假区内实施下列行为：
（一）采石、挖沙（采砂）、砂石料加工、开山、修坟（埋坟）立碑，以及擅自打井、钻探等破坏地形地貌的行为；
（二）损毁林木、开垦、烧荒及非法采挖苗木等破坏森林植被的行为；
（三）在林区吸烟、祭祀烧纸、野炊、建筑围墙（栏）、围圈铁丝网等危害森林消防安全的行为；
（四）向河道、水库、沟渠内倾倒排泄垃圾、废物、污水、动物尸体等污染水体和环境的行为；
（五）擅自开挖河道、沟渠、塘坝，或在河道、沟渠内修筑水坝、挖建鱼池（塘）等破坏或占用河道水系的行为；
（六）非法买卖、运输、加工野生保护动物及其制品，携带、运输未经检疫合格的动物、植物，擅自放生动物或引进（种植）未经检疫合格的植物（含植物种子），或者在生态保护区内开矿、砍伐、狩猎、捕捞、放牧、采药等危害生态安全的行为；
（七）损毁古迹、文物、历史建筑、旅游设施、花草、绿地等破坏人文和自然景观、景物的行为；
（八）露天焚烧秸秆、落叶、垃圾、废弃物等污染大气环境的行为；
（九）在垃圾场（站）以外区域或非指定区域倾倒垃圾、渣土、废弃物等污染环境的行为；
（十）非法生产、运输、存储、销售、处置易燃易爆物品及危险化学品的行为；
（十一）擅自开挖公路、在公路两侧开设道口、机动车超载超限运输等破坏公路和妨碍交通安全的行为；
（十二）其他破坏或危害生态、环境、资源、景观、安全和管理秩序的行为。
禁止行为 · 「禁止在度假区内实施下列行为：」
-/
def check_1be11c7ab170_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_1be11c7ab170_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_1be11c7ab170_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_1be11c7ab170_22, and_assoc]
example : (check_1be11c7ab170_22 false false false false false false false false false false false false, check_1be11c7ab170_22 false false false false false false false false false false false true, check_1be11c7ab170_22 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文
第三十三条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_1be11c7ab170_33 := reached 20181101
theorem rule_1be11c7ab170_33 (d : Nat) (h : check_1be11c7ab170_33 d) (later : Nat) (le : d ≤ later) :
    check_1be11c7ab170_33 later := reached_later h le
example : ¬ check_1be11c7ab170_33 20181031 ∧ check_1be11c7ab170_33 20181101 := by
  unfold check_1be11c7ab170_33 reached
  decide

end LocalLaw.Supplement
