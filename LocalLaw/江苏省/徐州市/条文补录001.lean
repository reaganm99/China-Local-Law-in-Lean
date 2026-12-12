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

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第三十一条　违反本条例规定，有下列行为之一的，由风景区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处以五十万元以上一百万元以下罚款：
（一）在风景区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（二）在风景区核心景区内违反风景区规划或者法律、法规规定建设的。
任一情形 · 「违反本条例规定，有下列行为之一的，由风景区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处以五十万元以上一百万元以下罚款：」
-/
def check_1cd05361d3a9_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1cd05361d3a9_31 (x1 x2 : Bool) :
    check_1cd05361d3a9_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1cd05361d3a9_31]
example : (check_1cd05361d3a9_31 false false, check_1cd05361d3a9_31 false true, check_1cd05361d3a9_31 true false) =
    (false, true, true) := by decide

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第三十二条　违反本条例规定，未经风景区管理机构审核，进行建设活动的，由风景区管理机构责令停止建设、限期拆除，对个人处以二万元以上五万元以下罚款，对单位处以二十万元以上五十万元以下罚款。
违反本条例规定，未经风景区管理机构审核，设置围墙、护栏、铁塔、工棚等设施的，由风景区管理机构责令停止违法行为、限期拆除，并处以二千元以上二万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_1cd05361d3a9_32 := inBand 2000000 5000000
theorem rule_1cd05361d3a9_32 (fen : Nat) :
    check_1cd05361d3a9_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_1cd05361d3a9_32 1999999, check_1cd05361d3a9_32 2000000, check_1cd05361d3a9_32 5000000, check_1cd05361d3a9_32 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第三十三条　从事建设施工活动，违反本条例第十八条规定的，由风景区管理机构责令改正，可处以五千元以上二万元以下罚款；对工地周围景物、水体、植被和地形地貌造成破坏的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处以二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1cd05361d3a9_33 := inBand 500000 2000000
theorem rule_1cd05361d3a9_33 (fen : Nat) :
    check_1cd05361d3a9_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1cd05361d3a9_33 499999, check_1cd05361d3a9_33 500000, check_1cd05361d3a9_33 2000000, check_1cd05361d3a9_33 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第三十四条　违反本条例规定，有下列行为之一的，由风景区管理机构责令改正、恢复原状或者采取其他补救措施，按照以下规定处罚：
（一）攀折、钉拴林木，损坏绿地、草坪，或者擅自采摘花草、果实、竹笋的，处以五十元以上五百元以下罚款；
（二）擅自捕捞水生动植物的，没收捕捞工具、捕捞物和违法所得，并处以二百元以上一千元以下罚款；
（三）在风景区核心景区内从事规模养殖畜禽或者在云龙湖内从事养殖的，处以一千元以上一万元以下罚款；
（四）未经审核设置店招、指示牌等设施的，处以五百元以上五千元以下罚款；
（五）在景物、设施上刻划涂污或者擅自悬挂张贴影响景观的物品的，处以五十元罚款；
（六）焚烧物品，露天烧烤，或者在景区山林内使用明火、丢弃火种的，对个人处以五百元以上三千元以下罚款；对单位处以一万元以上五万元以下罚款；
（七）倾倒建筑垃圾、工程渣土的，处以一千元以上五千元以下罚款；倾倒其他垃圾的，处以二百元罚款；
（八）在草坪上搭设帐篷的，处以三百元以上三千元以下罚款；
（九）在划定的水域、时段外垂钓、游泳或者在云龙湖水体使用洗涤用品的，处以五十元以上二百元以下罚款；
（十）在水体及沿岸清洗车辆、洗刷器具及衣物或者携犬进入云龙湖水体的，处以五十元以上五百元以下罚款；
（十一）在水域内炸鱼、毒鱼、电鱼的，没收渔具和渔获物，对炸鱼、毒鱼的，处以一千元以上五千元以下罚款，对电鱼的，处以二百元以上一千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由风景区管理机构责令改正、恢复原状或者采取其他补救措施，按照以下规定处罚：」
-/
def check_1cd05361d3a9_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1cd05361d3a9_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1cd05361d3a9_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1cd05361d3a9_34, and_assoc]
example : (check_1cd05361d3a9_34 false false false false false false false false false false false, check_1cd05361d3a9_34 false false false false false false false false false false true, check_1cd05361d3a9_34 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第三十五条　违反本条例规定在风景区内店外经营或者擅自摆摊设点的，由风景区管理机构责令停止违法行为；拒不停止违法行为的，可以暂扣其兜售的物品及其装盛器具，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1cd05361d3a9_35 := inBand 10000 50000
theorem rule_1cd05361d3a9_35 (fen : Nat) :
    check_1cd05361d3a9_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1cd05361d3a9_35 9999, check_1cd05361d3a9_35 10000, check_1cd05361d3a9_35 50000, check_1cd05361d3a9_35 50001) =
    (false, true, true, false) := by decide

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第三十七条　违反本条例规定，有下列行为之一的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处以五万元以上十万元以下罚款；情节严重的，并处以十万元以上二十万元以下罚款。
（一）擅自占用、围圈、填埋、堵截风景区水体、水面的；
（二）未经风景区管理机构审核，设置户外广告、举办大型游乐促销、进行影视拍摄、新增石刻、开展水上训练比赛的；
（三）未经风景区管理机构审核，从事其他影响生态和景观活动的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1cd05361d3a9_37 := inBand 5000000 10000000
theorem rule_1cd05361d3a9_37 (fen : Nat) :
    check_1cd05361d3a9_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1cd05361d3a9_37 4999999, check_1cd05361d3a9_37 5000000, check_1cd05361d3a9_37 10000000, check_1cd05361d3a9_37 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第三十九条　风景区管理机构和相关主管部门及其工作人员有下列情形之一的，由有权机关依法给予行政处分：
（一）违反法律、法规和风景区规划进行审核的；
（二）发现违法行为未予查处的；
（三）其他违反法定职责的行为。
任一情形 · 「风景区管理机构和相关主管部门及其工作人员有下列情形之一的，由有权机关依法给予行政处分：」
-/
def check_1cd05361d3a9_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1cd05361d3a9_39 (x1 x2 x3 : Bool) :
    check_1cd05361d3a9_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1cd05361d3a9_39, and_assoc]
example : (check_1cd05361d3a9_39 false false false, check_1cd05361d3a9_39 false false true, check_1cd05361d3a9_39 true false false) =
    (false, true, true) := by decide

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文
第八条　代表提出的建议、批评和意见有下列情形之一的，由市人民代表大会常务委员会代表工作机构转作人民来信处理，并告知相关代表：
（一）涉及解决代表本人及其亲属个人问题的；
（二）代转人民群众来信的；
（三）其他不属于代表建议、批评和意见范围的。
任一情形 · 「代表提出的建议、批评和意见有下列情形之一的，由市人民代表大会常务委员会代表工作机构转作人民来信处理，并告知相关代表：」
-/
def check_521b9a902060_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_521b9a902060_8 (x1 x2 x3 : Bool) :
    check_521b9a902060_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_521b9a902060_8, and_assoc]
example : (check_521b9a902060_8 false false false, check_521b9a902060_8 false false true, check_521b9a902060_8 true false false) =
    (false, true, true) := by decide

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文
第十条　代表向市人民代表大会及其常务委员会提出的建议、批评和意见，由市人民代表大会常务委员会代表工作机构交由有关机关、组织办理；属于市人民政府及其有关部门办理的，由市人民代表大会常务委员会代表工作机构统一交市人民政府办公室，再由市人民政府办公室按照部门职责分工，落实具体承办单位并协调相关事宜。
涉及两个或者两个以上单位承办的代表建议、批评和意见，交办单位应当按照会办和分办两种形式进行交办。属于会办的应当确定主办单位和协办单位，属于分办的应当确定分办单位。
代表在市人民代表大会会议期间提出的建议、批评和意见，一般在市人民代表大会闭会后三十个工作日内交承办单位办理；代表在市人民代表大会闭会期间提出的建议、批评和意见，一般在收到代表建议、批评和意见之日起十个工作日内交承办单位办理。
工作日数余量 · 「三十个工作日内」
-/
def check_521b9a902060_10 := remaining .workday 30
theorem rule_521b9a902060_10 (used : Nat) :
    (∃ r : Int, check_521b9a902060_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_521b9a902060_10 .workday 29, check_521b9a902060_10 .workday 30, check_521b9a902060_10 .workday 31, check_521b9a902060_10 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第十四条　物业服务用房竣工验收后，建设单位应当自承接查验协议签订之日起十日内无偿移交。
建设单位在办理商品房预售许可、现房销售备案时，应当注明物业服务用房的位置和建筑面积，不得将物业服务用房计入公摊面积。
业主委员会办公、议事用房在物业服务用房中安排，具体位置由业主委员会与物业服务企业协商确定，一般按照建筑面积二十至四十平方米配置。
未经业主大会同意，物业服务企业、业主委员会不得改变物业服务用房的用途。
日数余量 · 「自承接查验协议签订之日起十日内」
-/
def check_80715d826da0_14 := remaining .day 10
theorem rule_80715d826da0_14 (used : Nat) :
    (∃ r : Int, check_80715d826da0_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_80715d826da0_14 .day 9, check_80715d826da0_14 .day 10, check_80715d826da0_14 .day 11, check_80715d826da0_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第十七条　符合召开首次业主大会会议条件的，建设单位应当在三十日内，向物业所在地街道办事处（镇人民政府）书面提出召开首次业主大会会议的申请，并依法报送筹备首次业主大会会议所需资料。已符合条件而建设单位尚未按照规定报送相关资料的，物业所在地街道办事处（镇人民政府）应当督促建设单位报送，建设单位应当及时报送。
十人以上业主公开联名可以向物业所在地街道办事处（镇人民政府）书面提出召开首次业主大会会议的申请。街道办事处（镇人民政府）应当及时审核，并在十个工作日内予以答复是否符合召开首次业主大会会议条件。
自然资源和规划行政主管部门、不动产登记机构等单位，应当对相关方就筹备成立业主大会所需要的信息资料查询依法予以配合。
日数余量 · 「三十日内」
-/
def check_80715d826da0_17 := remaining .day 30
theorem rule_80715d826da0_17 (used : Nat) :
    (∃ r : Int, check_80715d826da0_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_80715d826da0_17 .day 29, check_80715d826da0_17 .day 30, check_80715d826da0_17 .day 31, check_80715d826da0_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第十八条　符合成立业主大会条件的，街道办事处（镇人民政府）应当在收到提出筹备业主大会书面申请后六十日内，组织成立首次业主大会筹备组。
首次业主大会筹备组由业主、建设单位、街道办事处（镇人民政府）、社区居（村）民委员会等派员组成。筹备组中的业主成员由街道办事处（镇人民政府）组织业主推荐产生。建设单位不委派人员参加的，不影响筹备组的成立。筹备组成员人数应当为五至十一人的单数，其中业主成员不少于筹备组成员的百分之六十，筹备组组长由街道办事处（镇人民政府）指定人员担任。
筹备组应当自成立之日起七日内，将成员名单在住宅物业管理区域内显著位置公示五日。业主对筹备组成员有异议的，由街道办事处（镇人民政府）协调解决。
筹备组正式开展筹备工作前，县（市）、区物业管理主管部门、街道办事处（镇人民政府）应当对筹备组成员进行物业管理相关知识的培训。
日数余量 · 「六十日内」
-/
def check_80715d826da0_18 := remaining .day 60
theorem rule_80715d826da0_18 (used : Nat) :
    (∃ r : Int, check_80715d826da0_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_80715d826da0_18 .day 59, check_80715d826da0_18 .day 60, check_80715d826da0_18 .day 61, check_80715d826da0_18 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第二十条　首次业主大会筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）拟订管理规约、业主大会议事规则、业主委员会工作规则草案；
（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（四）提出首届业主委员会成员候选人条件、名单和选举办法；
（五）依法确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在住宅物业管理区域内显著位置公告，并书面通知全体业主。业主对业主身份和投票权数等提出异议的，筹备组应当予以复核并告知异议人复核结果。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。业主大会成立后，筹备组自行解散。
日数余量 · 「自成立之日起九十日内」
-/
def check_80715d826da0_20 := remaining .day 90
theorem rule_80715d826da0_20 (used : Nat) :
    (∃ r : Int, check_80715d826da0_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_80715d826da0_20 .day 89, check_80715d826da0_20 .day 90, check_80715d826da0_20 .day 91, check_80715d826da0_20 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第二十六条　业主委员会应当自选举产生之日起三十日内，持下列材料向物业所在地街道办事处（镇人民政府）备案：
（一）业主委员会备案申请书；
（二）业主委员会成员名单；
（三）业主大会议事规则和管理规约；
（四）业主大会会议记录；
（五）其他应当提供的材料。
备案材料齐全的，街道办事处（镇人民政府）应当在三个工作日内出具业主委员会备案证明；备案材料不齐全的，街道办事处（镇人民政府）应当当场一次性书面告知需要补正的材料。
街道办事处（镇人民政府）应当将备案的相关文件和资料与物业所在地县（市）、区物业管理主管部门、公安派出所、社区居（村）民委员会共享。
备案内容发生变更的，业主委员会应当自变更之日起十五日内重新办理备案。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_80715d826da0_26 := remaining .day 30
theorem rule_80715d826da0_26 (used : Nat) :
    (∃ r : Int, check_80715d826da0_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_80715d826da0_26 .day 29, check_80715d826da0_26 .day 30, check_80715d826da0_26 .day 31, check_80715d826da0_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第三十一条　业主委员会成员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定和决议；
（二）一年内缺席业主委员会会议总次数达到一半；
（三）利用职务之便接受减免物业费、停车费等相关费用；
（四）非法收受建设单位、物业服务企业或者其他利害关系人提供的利益、报酬或者向其索取利益、报酬；
（五）利用成员资格谋取私利损害业主共同利益；
（六）泄露业主信息；
（七）虚构、篡改、隐匿、销毁住宅物业管理活动中形成的文件资料；
（八）拒绝、拖延提供住宅物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（九）擅自使用业主委员会印章；
（十）违反业主大会议事规则或者未经业主大会授权，与物业服务企业签订、修改物业服务合同；
（十一）将业主共有财产借给他人、设定担保等挪用、侵占业主共有财产；
（十二）违反法律、法规以及管理规约的其他情形。
禁止行为 · 「业主委员会成员不得有下列行为：」
-/
def check_80715d826da0_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_80715d826da0_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_80715d826da0_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_80715d826da0_31, and_assoc]
example : (check_80715d826da0_31 false false false false false false false false false false false false, check_80715d826da0_31 false false false false false false false false false false false true, check_80715d826da0_31 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第三十三条　业主委员会应当自换届改选小组成立之日起十日内，将其保管的财务账簿凭证、业主名册、会议记录、文书档案等资料、印章及业主共有财产移交物业所在地街道办事处（镇人民政府）保管。不按时移交的，街道办事处（镇人民政府）应当责令其限期移交；拒不移交的，物业所在地的公安机关应当协助移交。
物业所在地街道办事处（镇人民政府）应当在新一届业主委员会备案后十日内，将其保管的前款所列资料、印章、财物移交新一届业主委员会。
日数余量 · 「自换届改选小组成立之日起十日内」
-/
def check_80715d826da0_33 := remaining .day 10
theorem rule_80715d826da0_33 (used : Nat) :
    (∃ r : Int, check_80715d826da0_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_80715d826da0_33 .day 9, check_80715d826da0_33 .day 10, check_80715d826da0_33 .day 11, check_80715d826da0_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第三十五条　物业管理委员会的任期一般不超过三年。期满仍未推动成立业主大会、选举产生业主委员会的，由物业所在地街道办事处（镇人民政府）重新组建物业管理委员会。
物业管理委员会自新一届业主委员会产生之日起停止履行职责，并应当在七日内向新一届业主委员会移交相关资料和财务，移交后自动解散。
日数余量 · 「七日内」
-/
def check_80715d826da0_35 := remaining .day 7
theorem rule_80715d826da0_35 (used : Nat) :
    (∃ r : Int, check_80715d826da0_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_80715d826da0_35 .day 6, check_80715d826da0_35 .day 7, check_80715d826da0_35 .day 8, check_80715d826da0_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第三十八条　建设单位销售物业前，应当参照物业管理主管部门提供的示范文本制定前期物业服务合同和临时管理规约；建设单位修改示范文本的，不得侵害物业买受人的合法权益。
建设单位销售物业时，应当将前期物业服务合同和临时管理规约向物业买受人明示并予以说明，依法签订买卖合同。
物业买受人在与建设单位签订买卖合同时，应当对遵守临时管理规约予以书面承诺。
物业服务企业应当自前期物业服务合同签订之日起三十日内，将前期物业服务合同、临时管理规约和项目负责人信息向县（市）、区物业管理主管部门备案。备案信息与物业所在地街道办事处（镇人民政府）共享。
日数余量 · 「自前期物业服务合同签订之日起三十日内」
-/
def check_80715d826da0_38 := remaining .day 30
theorem rule_80715d826da0_38 (used : Nat) :
    (∃ r : Int, check_80715d826da0_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_80715d826da0_38 .day 29, check_80715d826da0_38 .day 30, check_80715d826da0_38 .day 31, check_80715d826da0_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第三十九条　住宅物业管理区域内依法属于全体业主所有的共有资金包括：
（一）利用共有部分从事经营活动产生的收益；
（二）管理规约、业主大会议事规则约定或者业主大会决定由全体业主共同分摊缴交的费用；
（三）共用部位被依法征收的补偿费；
（四）共有资金产生的孳息；
（五）其他合法收入。
前期物业服务企业应当在与建设单位签订前期物业服务合同之日起十日内，设立该住宅物业管理区域业主共有资金专用账户，用于存储业主的共有资金。
业主大会或者业主委员会设立业主共有资金基本账户的，物业服务企业应当撤销业主共有资金专用账户，将业主共有的资金十五日内转入业主共有资金基本账户。
业主共有资金管理办法由市物业管理主管部门另行制定，报市人民政府批准后实施。
日数余量 · 「十日内」
-/
def check_80715d826da0_39 := remaining .day 10
theorem rule_80715d826da0_39 (used : Nat) :
    (∃ r : Int, check_80715d826da0_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_80715d826da0_39 .day 9, check_80715d826da0_39 .day 10, check_80715d826da0_39 .day 11, check_80715d826da0_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第四十七条　物业服务企业应当按照法律、法规规定和物业服务合同约定提供物业服务，不得有下列行为：
（一）违反物业服务合同约定降低物业服务标准；
（二）未经法定程序提高物业服务收费标准；
（三）未经业主大会同意或者未按照物业服务合同约定，处分属于业主共有的财产；
（四）未经业主大会同意或者未按照物业服务合同约定，将物业费、公共水电分摊费用、汽车停放费用等捆绑收取；
（五）采取停止供电、供水、供热、供燃气等方式催交物业费；
（六）法律、法规禁止的其他行为。
禁止行为 · 「物业服务企业应当按照法律、法规规定和物业服务合同约定提供物业服务，不得有下列行为：」
-/
def check_80715d826da0_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_80715d826da0_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_80715d826da0_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_80715d826da0_47, and_assoc]
example : (check_80715d826da0_47 false false false false false false, check_80715d826da0_47 false false false false false true, check_80715d826da0_47 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第五十条　一个住宅物业管理区域由一个物业服务企业提供物业服务，可以根据分期开发情况或者不同物业的使用性质，提供不同收费标准的服务。物业服务企业可以根据物业服务合同的约定预收物业费，预收物业费的期限最长不超过一年。
业主应当根据物业服务合同的约定交纳物业费等相关费用。业主自行管理的住宅物业管理区域，业主委员会可以向业主收取物业费等相关费用。
业主违反约定逾期不支付物业费的，物业服务企业可以催告其在合理期限内支付；合理期限届满仍不支付的，物业服务企业可以提起诉讼或者申请仲裁。
业主拒付物业费损害他人合法权益的，业主大会或者业主委员会有权依照法律、法规以及管理规约督促其支付。
业主转让或者出租物业时，应当将管理规约内容、物业服务收费标准等事项告知受让人或者承租人。物业所有权发生转移时，转让人应当与物业服务企业结清物业费；受让人应当在办理权属登记后三十日内，将物业权属转移情况、物业费结算情况、业主姓名、联系方式等告知物业服务企业。
已竣工但尚未售出或者尚未交付物业买受人的物业，物业费由建设单位全额承担。
物业服务合同未约定或者未经业主同意，物业服务企业自行提供的服务，不得向业主收取费用。
日数余量 · 「三十日内」
-/
def check_80715d826da0_50 := remaining .day 30
theorem rule_80715d826da0_50 (used : Nat) :
    (∃ r : Int, check_80715d826da0_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_80715d826da0_50 .day 29, check_80715d826da0_50 .day 30, check_80715d826da0_50 .day 31, check_80715d826da0_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第五十四条　物业服务企业应当在发生下列情形之日起十五日内退出住宅物业管理区域，合同另有约定的除外：
（一）物业服务合同依法、依约解除的；
（二）经人民法院判决或者仲裁机构裁决物业服务企业应当退出的；
（三）物业服务企业营业执照被依法吊销的；
（四）法律、法规规定的不得继续从事物业服务活动的其他情形。
物业服务企业不得以物业服务中的债权债务纠纷未解决、阶段工作未完成等理由拒绝退出。
日数余量 · 「十五日内」
-/
def check_80715d826da0_54 := remaining .day 15
theorem rule_80715d826da0_54 (used : Nat) :
    (∃ r : Int, check_80715d826da0_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_80715d826da0_54 .day 14, check_80715d826da0_54 .day 15, check_80715d826da0_54 .day 16, check_80715d826da0_54 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第七十七条　建设单位违反本条例规定，有下列情形之一的，由县（市）、区物业管理主管部门按照下列规定予以处罚：
（一）违反本条例第十七条第一款规定，未报送相应材料的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；
（二）违反本条例第十九条第一款规定，未按照规定交纳首次业主大会会议筹备费用的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；
（三）违反本条例第四十条第一款规定，未按照要求委托第三方机构进行评估的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；
（四）违反本条例第六十六条第二款规定，未按照要求交存物业专项维修资金的，责令限期改正；逾期不改正的，处应交存物业专项维修资金数额的百分之十以上百分之三十以下罚款。
任一情形 · 「建设单位违反本条例规定，有下列情形之一的，由县（市）、区物业管理主管部门按照下列规定予以处罚：」
-/
def check_80715d826da0_77 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_80715d826da0_77 (x1 x2 x3 x4 : Bool) :
    check_80715d826da0_77 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_80715d826da0_77, and_assoc]
example : (check_80715d826da0_77 false false false false, check_80715d826da0_77 false false false true, check_80715d826da0_77 true false false false) =
    (false, true, true) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第七十八条　物业服务企业违反本条例规定，有下列情形之一的，由县（市）、区物业管理主管部门按照下列规定进行处罚：
（一）违反本条例第四十二条第二款规定，未公告承接查验情况的，责令限期改正；逾期不改正的，处一万元以上十万元以下罚款；
（二）违反本条例第四十六条规定，未公布或者公示信息或者公布、公示虚假信息的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
物业服务企业违反价格管理规定的，由市场监督行政主管部门按照价格法律、法规的规定处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_80715d826da0_78 := inBand 1000000 10000000
theorem rule_80715d826da0_78 (fen : Nat) :
    check_80715d826da0_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_80715d826da0_78 999999, check_80715d826da0_78 1000000, check_80715d826da0_78 10000000, check_80715d826da0_78 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文
第二十八条　占用城市道路、公共场地设置道路停车泊位的，由城市管理行政主管部门会同公安机关交通管理部门批准后，按照相关规定公示并组织施划。
任何单位和个人不得有下列行为：
（一）擅自设置、占用停车泊位；
（二）采取地桩、地锁、接坡等方式涂改、毁坏停车泊位；
（三）擅自占用道路停车泊位从事经营性活动。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_afc6089e8fc8_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_afc6089e8fc8_28 (x1 x2 x3 : Bool) :
    check_afc6089e8fc8_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_afc6089e8fc8_28, and_assoc]
example : (check_afc6089e8fc8_28 false false false, check_afc6089e8fc8_28 false false true, check_afc6089e8fc8_28 true false false) =
    (false, true, true) := by decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文
第三十八条　违反本条例有下列情形之一的，由城市管理行政主管部门按照下列规定处罚:
（一）违反本条例第十七条第二款规定，公共停车场经营管理者未按照标准建设停车引导设施，设置电子引导屏的，责令限期改正；逾期未改正的，处以一万元以上二万元以下罚款；
（二）违反本条例第十九条第四款规定，公共停车场停业、歇业未及时向所在地城市管理行政主管部门报备的，责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款；
（三）违反本条例第二十八条第二款第一项规定，擅自占用停车泊位的，责令改正，并处以五百元罚款；
（四）违反本条例第二十八条第二款第二项规定，擅自在道路以外的公共场地设置地桩、地锁、接坡等涂改、毁坏停车泊位的，责令改正，并处以五百元以上一千元以下罚款；
（五）违反本条例第二十八条第二款第三项规定，擅自占用道路停车泊位从事经营性活动的，责令改正，并处以五百元以上一千元以下罚款；
（六）违反本条例第三十一条规定，持续占用免费道路停车泊位超过四十八小时的，责令改正；拒不改正的，处以二百元罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_afc6089e8fc8_38 := inBand 1000000 2000000
theorem rule_afc6089e8fc8_38 (fen : Nat) :
    check_afc6089e8fc8_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_afc6089e8fc8_38 999999, check_afc6089e8fc8_38 1000000, check_afc6089e8fc8_38 2000000, check_afc6089e8fc8_38 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文
第十八条　任何单位或者个人使用公共体育设施时，应当遵守设施管理单位的各项规定，不得有下列行为：
（一）侵占公共体育场所，妨碍设施使用；
（二）擅自拆除、迁移、损毁公共体育设施；
（三）影响他人的正常工作和生活。
禁止行为 · 「任何单位或者个人使用公共体育设施时，应当遵守设施管理单位的各项规定，不得有下列行为：」
-/
def check_92fbde378dae_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_92fbde378dae_18 (x1 x2 x3 : Bool) :
    check_92fbde378dae_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_92fbde378dae_18, and_assoc]
example : (check_92fbde378dae_18 false false false, check_92fbde378dae_18 false false true, check_92fbde378dae_18 true false false) =
    (false, true, true) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第九条　本市实行犬只狂犬病强制免疫和养犬登记制度，养犬人应当在取得动物诊疗机构出具的免疫证明之日起十日内，向公安部门申请登记。
日数余量 · 「十日内」
-/
def check_eec5fca10179_9 := remaining .day 10
theorem rule_eec5fca10179_9 (used : Nat) :
    (∃ r : Int, check_eec5fca10179_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_eec5fca10179_9 .day 9, check_eec5fca10179_9 .day 10, check_eec5fca10179_9 .day 11, check_eec5fca10179_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第十六条　养犬人、养犬人住所地或者犬只发生变更的，应当自变更之日起三十日内到原注册登记地办理变更手续。
养犬人拟弃养犬只的，应当妥善处理，并到原注册登记地办理注销登记。
犬只丢失或者死亡的，养犬人应当自丢失或者死亡之日起三十日内到原注册登记地办理注销登记。
日数余量 · 「自变更之日起三十日内」
-/
def check_eec5fca10179_16 := remaining .day 30
theorem rule_eec5fca10179_16 (used : Nat) :
    (∃ r : Int, check_eec5fca10179_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eec5fca10179_16 .day 29, check_eec5fca10179_16 .day 30, check_eec5fca10179_16 .day 31, check_eec5fca10179_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第十七条　养犬登记证、犬只识别标志或者犬只免疫证毁损、遗失的，养犬人应当在七日内向有关部门申请补发。
日数余量 · 「七日内」
-/
def check_eec5fca10179_17 := remaining .day 7
theorem rule_eec5fca10179_17 (used : Nat) :
    (∃ r : Int, check_eec5fca10179_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eec5fca10179_17 .day 6, check_eec5fca10179_17 .day 7, check_eec5fca10179_17 .day 8, check_eec5fca10179_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第二十一条　举办犬只展览、表演等活动的，应当向举办地的县（市、区）公安部门提出申请。县（市、区）公安部门应当在接到申请后的二十日内作出是否许可决定。对不予许可的，应当说明理由。
日数余量 · 「二十日内」
-/
def check_eec5fca10179_21 := remaining .day 20
theorem rule_eec5fca10179_21 (used : Nat) :
    (∃ r : Int, check_eec5fca10179_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_eec5fca10179_21 .day 19, check_eec5fca10179_21 .day 20, check_eec5fca10179_21 .day 21, check_eec5fca10179_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第二十二条　市、县（市、区）人民政府应当按照实际需要设立犬只留检场所，留检场所收留处理养犬人放弃饲养的犬只、因违反本条例被收留的犬只以及无主犬、流浪犬。犬只留检场所由公安部门进行监督管理。
留检场所收留的犬只，自收留之日起七日内原养犬人可以将犬只领回；逾期无人领回的，可以由其他人于三日内领养。领回、领养人应当符合养犬条件，并办理养犬登记和其他相关手续。未能领回、领养的，由公安部门予以处理。
农业农村部门应当对收留犬只进行检疫、防疫并依法组织对疫犬、无主犬尸的无害化处理。
日数余量 · 「自收留之日起七日内」
-/
def check_eec5fca10179_22 := remaining .day 7
theorem rule_eec5fca10179_22 (used : Nat) :
    (∃ r : Int, check_eec5fca10179_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eec5fca10179_22 .day 6, check_eec5fca10179_22 .day 7, check_eec5fca10179_22 .day 8, check_eec5fca10179_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第二十八条　未依法领取养犬登记证擅自养犬的，由公安部门将犬只送至犬只留检场所，责令养犬人七日内补办登记手续；逾期不补办手续的，由公安部门处理犬只，并可以对单位处以一千元以上三千元以下罚款，对个人处以四百元以上一千元以下罚款。
未按规定办理养犬延期注册手续继续养犬的，由公安部门责令限期补办；逾期不补办的，处以三百元罚款，并将犬只送至留检场所。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_eec5fca10179_28 := inBand 100000 300000
theorem rule_eec5fca10179_28 (fen : Nat) :
    check_eec5fca10179_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_eec5fca10179_28 99999, check_eec5fca10179_28 100000, check_eec5fca10179_28 300000, check_eec5fca10179_28 300001) =
    (false, true, true, false) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第二十九条　违反本条例第十条第一款规定，养犬人饲养禁养犬只的，由公安部门责令限期改正，处以五百元以上五千元以下罚款；逾期不改正的，没收犬只。
违反本条例第十条第一款规定，养犬人饲养犬只超过限养数量的，由公安部门责令限期改正，可以处以四百元以上一千元以下罚款；逾期不改正的，没收超过限养数量犬只。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_eec5fca10179_29 := inBand 50000 500000
theorem rule_eec5fca10179_29 (fen : Nat) :
    check_eec5fca10179_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_eec5fca10179_29 49999, check_eec5fca10179_29 50000, check_eec5fca10179_29 500000, check_eec5fca10179_29 500001) =
    (false, true, true, false) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第三十二条　违反本条例第十八条第一款第四项规定的，由公安部门责令限期改正；逾期未改正的，处以二百元以上一千元以下罚款，并可以没收其犬只，吊销养犬登记证。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_eec5fca10179_32 := inBand 20000 100000
theorem rule_eec5fca10179_32 (fen : Nat) :
    check_eec5fca10179_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_eec5fca10179_32 19999, check_eec5fca10179_32 20000, check_eec5fca10179_32 100000, check_eec5fca10179_32 100001) =
    (false, true, true, false) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第三十五条　违反本条例规定，擅自设立犬只养殖、寄养、培训、美容、诊疗等场所从事相关经营服务活动的，由市场监督管理、农业农村等部门予以查处，并按相应法律、法规的规定予以处罚。
擅自占用道路、公共场地摆摊设点进行犬只交易的，由城市管理部门按照市容管理方面的法律、法规予以处罚。
未经批准擅自举办犬只展览、表演等活动的，由县（市、区）公安部门予以查处，并处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eec5fca10179_35 := inBand 100000 500000
theorem rule_eec5fca10179_35 (fen : Nat) :
    check_eec5fca10179_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eec5fca10179_35 99999, check_eec5fca10179_35 100000, check_eec5fca10179_35 500000, check_eec5fca10179_35 500001) =
    (false, true, true, false) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第三十七条　公安部门和其他有关部门及其工作人员有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）为不符合条件的养犬人办理养犬登记或者延期手续的；
（二）对符合条件的养犬人，无正当理由不予办理或者未在规定的期限内办理养犬登记、延期、变更、注销等手续的；
（三）对犬只免疫监管不力，情节严重或者造成严重后果的；
（四）对已经发现的依法应当处罚的违法养犬行为未予处罚，情节严重的；
（五）对执法检查中发现的问题或者接到的举报，不依法处理或者相互推诿，或者对有关情况不及时通报的；
（六）玩忽职守、滥用职权、徇私舞弊的其他行为。
任一情形 · 「公安部门和其他有关部门及其工作人员有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_eec5fca10179_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_eec5fca10179_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_eec5fca10179_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_eec5fca10179_37, and_assoc]
example : (check_eec5fca10179_37 false false false false false false, check_eec5fca10179_37 false false false false false true, check_eec5fca10179_37 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文
第八条　联合收割机、拖拉机等农业机械在投入使用前，应当到所有人住所地的农业农村部门办理登记，申领牌证后方可使用。尚未登记需要临时使用或者新购农业机械在道路上行驶的，应当领取临时牌证。
农业农村部门对申请材料齐全并符合规定的，应当自受理申请之日起二个工作日内完成登记审查。对符合规定条件的应当发给相应的登记证书、号牌和行驶证。对申请材料不全或者不符合法定形式的，应当一次性告知申请人需要补正的全部内容。对不符合规定条件的，应当书面告知不予受理的理由。
工作日数余量 · 「自受理申请之日起二个工作日内」
-/
def check_98023ace6ed6_8 := remaining .workday 2
theorem rule_98023ace6ed6_8 (used : Nat) :
    (∃ r : Int, check_98023ace6ed6_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_98023ace6ed6_8 .workday 1, check_98023ace6ed6_8 .workday 2, check_98023ace6ed6_8 .workday 3, check_98023ace6ed6_8 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文
第十四条　任何单位或者个人不得有下列行为：
（一）拼装农业机械或者擅自改变农业机械已登记的结构、构造或者主要特征；
（二）改变农业机械型号、发动机号、车架号或者车辆识别代号；
（三）使用伪造、变造的农业机械号牌、行驶证、检验合格标志、驾驶（操作）证；
（四）使用其他农业机械的号牌、行驶证、检验合格标志。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_98023ace6ed6_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_98023ace6ed6_14 (x1 x2 x3 x4 : Bool) :
    check_98023ace6ed6_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_98023ace6ed6_14, and_assoc]
example : (check_98023ace6ed6_14 false false false false, check_98023ace6ed6_14 false false false true, check_98023ace6ed6_14 true false false false) =
    (false, true, true) := by decide

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文
第二十三条　违反本条例规定，有下列行为之一的，由农业农村部门按照以下规定给予处罚：
（一）未取得农业机械驾驶（操作）证、农业机械驾驶（操作）证被吊销或者暂扣期间驾驶（操作）农业机械的，责令改正，并处以一百元以上五百元以下的罚款；
（二）驾驶（操作）与准驾机型不符的农业机械的，予以批评教育，责令改正；拒不改正的，处以一百元以上五百元以下的罚款；情节严重的，吊销操作证件；
（三）将农业机械交由未取得农业机械驾驶（操作）证、驾驶（操作）证被吊销或者被暂扣期间的人员驾驶（操作）的，给予警告，可以并处以五十元以上二百元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由农业农村部门按照以下规定给予处罚：」
-/
def check_98023ace6ed6_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_98023ace6ed6_23 (x1 x2 x3 : Bool) :
    check_98023ace6ed6_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_98023ace6ed6_23, and_assoc]
example : (check_98023ace6ed6_23 false false false, check_98023ace6ed6_23 false false true, check_98023ace6ed6_23 true false false) =
    (false, true, true) := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文
第九条　在农村公路及其用地范围内禁止下列行为：
（一）摆摊设点，堆放物品，种植作物，打场晒粮，饲养禽畜；
（二）倾倒渣土、垃圾，焚烧秸秆和各类废弃物；
（三）挖沟引水，漫路灌溉，堵塞边沟；
（四）法律、法规规定禁止的其他行为。
禁止行为 · 「在农村公路及其用地范围内禁止下列行为：」
-/
def check_80198ae73d36_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_80198ae73d36_9 (x1 x2 x3 x4 : Bool) :
    check_80198ae73d36_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_80198ae73d36_9, and_assoc]
example : (check_80198ae73d36_9 false false false false, check_80198ae73d36_9 false false false true, check_80198ae73d36_9 true false false false) =
    (false, true, true) := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文
第二十五条　违反本条例第十六条第一款规定，货物装载源头单位未按照规定装载配载货物，或者未如实登记车辆证件信息、计重、开票、签发货运运单的，由市、县（市）、铜山区、贾汪区人民政府确定的部门责令改正，可以处以一万元以上三万元以下罚款。
违反本条例第十六条第一款规定，货物装载源头单位已出具货运运单但货运车辆驾驶人未随车携带，又不能提供有关证明的，交通运输主管部门可以对货运车辆驾驶人处以二百元罚款。
违反本条例第十六条第三款规定，重点货物装载源头单位未安装称重监控设施或者未确保正常使用的，由市、县（市）、铜山区、贾汪区人民政府确定的部门责令改正，逾期未改正的，处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_80198ae73d36_25 := inBand 1000000 3000000
theorem rule_80198ae73d36_25 (fen : Nat) :
    check_80198ae73d36_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_80198ae73d36_25 999999, check_80198ae73d36_25 1000000, check_80198ae73d36_25 3000000, check_80198ae73d36_25 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文
第二十六条　在农村公路上行驶的超载或者超限的机动车属于拼装的或者已经达到报废标准的，公安机关交通管理部门应当予以收缴，强制报废；对驾驶员处以二百元以上二千元以下罚款，并吊销机动车驾驶证。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_80198ae73d36_26 := inBand 20000 200000
theorem rule_80198ae73d36_26 (fen : Nat) :
    check_80198ae73d36_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_80198ae73d36_26 19999, check_80198ae73d36_26 20000, check_80198ae73d36_26 200000, check_80198ae73d36_26 200001) =
    (false, true, true, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第十三条　从事巡游车经营的企业，应当具备下列条件：
（一）依法取得巡游车车辆经营权；
（二）有符合运营要求的车辆及配套设施设备；
（三）有与经营规模相适应的经营场所和停车场地；
（四）有符合要求的管理人员和驾驶员；
（五）有健全的经营管理、安全生产、服务质量保障和投诉处理制度；
（六）法律、法规规定的其他条件。
全部条件 · 「从事巡游车经营的企业，应当具备下列条件：」
-/
def check_c6581baf50d3_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_c6581baf50d3_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c6581baf50d3_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_c6581baf50d3_13, and_assoc]
example : (check_c6581baf50d3_13 true true true true true true, check_c6581baf50d3_13 true true true true true false, check_c6581baf50d3_13 false true true true true true) =
    (true, false, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第十五条　投入运营的巡游车车辆，应当符合下列条件：
（一）具有本市机动车号牌的七座及以下乘用车，车辆使用性质登记为出租汽车客运；
（二）安装符合规定的计程计价设备；
（三）安装符合规定的具有行驶记录功能的车辆卫星定位装置、应急报警装置和视频监控系统，并接入交通运输主管部门监管系统；
（四）按照要求喷涂车身颜色和标识，设置有中英文“出租汽车”字样的顶灯和能显示空车、有客、预约等运营状态的标志；
（五）按照规定在车辆醒目位置标明运价标准、乘客须知、经营者名称和服务监督电话；
（六）车辆技术性能符合运营安全相关标准和要求；
（七）法律、法规规定的其他条件。
全部条件 · 「投入运营的巡游车车辆，应当符合下列条件：」
-/
def check_c6581baf50d3_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_c6581baf50d3_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c6581baf50d3_15 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_c6581baf50d3_15, and_assoc]
example : (check_c6581baf50d3_15 true true true true true true true, check_c6581baf50d3_15 true true true true true true false, check_c6581baf50d3_15 false true true true true true true) =
    (true, false, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第十九条　申请办理从业资格证的，应当符合下列条件：
（一）年龄符合国家有关规定，身体健康；
（二）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历，最近连续三个记分周期内没有记满十二分记录；
（三）近三年内无重大以上且负同等以上责任的交通事故；
（四）无交通肇事犯罪、危险驾驶犯罪、暴力犯罪记录，无吸毒记录，无饮酒后驾驶记录；
（五）经市交通运输主管部门考试合格；
（六）法律、法规规定的其他条件。
全部条件 · 「申请办理从业资格证的，应当符合下列条件：」
-/
def check_c6581baf50d3_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_c6581baf50d3_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c6581baf50d3_19 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_c6581baf50d3_19, and_assoc]
example : (check_c6581baf50d3_19 true true true true true true, check_c6581baf50d3_19 true true true true true false, check_c6581baf50d3_19 false true true true true true) =
    (true, false, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第二十五条　有下列情形之一，乘客有权拒付车费：
（一）巡游车驾驶员通过巡游方式揽客不按照规定使用计程计价设备或者计程计价设备发生故障时继续运营的；
（二）巡游车驾驶员未按照乘客要求出具合法有效票据的；
（三）驾驶员无故中断运输、倒客、多收费，或者未经乘客同意合载他人的；
（四）实际提供服务的网约车车辆、驾驶员与网络预约的车辆、驾驶员不一致的；
（五）驾驶员因发生道路交通安全违法行为接受处理，不能将乘客及时送达目的地的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一，乘客有权拒付车费：」
-/
def check_c6581baf50d3_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c6581baf50d3_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c6581baf50d3_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c6581baf50d3_25, and_assoc]
example : (check_c6581baf50d3_25 false false false false false false, check_c6581baf50d3_25 false false false false false true, check_c6581baf50d3_25 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第五十一条　违反本条例规定，出租汽车客运经营者有下列情形之一，由交通运输主管部门责令改正，处一千元以上三千元以下罚款；情节严重的，处三千元以上一万元以下罚款：
（一）未建立健全和落实驾驶员管理制度，或者未定期对驾驶员进行相关的法律法规、职业道德、行业服务规范、安全行车规程等方面培训的；
（二）未保证出租汽车运营设施设备符合行业服务规范和正常使用的；
（三）未及时处理投诉举报或者协助处理投诉举报的；
（四）将巡游车交付未经从业资格注册人员运营的；
（五）将巡游车委托中介机构代管的。
违反本条例规定，出租汽车经营者未按照规定投保承运人责任险或者投保的承运人责任险已过期，未继续投保的，由交通运输主管部门责令限期投保；拒不投保的，由交通运输主管部门吊销相应的经营许可证。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_c6581baf50d3_51 := inBand 100000 300000
theorem rule_c6581baf50d3_51 (fen : Nat) :
    check_c6581baf50d3_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_c6581baf50d3_51 99999, check_c6581baf50d3_51 100000, check_c6581baf50d3_51 300000, check_c6581baf50d3_51 300001) =
    (false, true, true, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第五十二条　违反本条例第三十五条第六项规定，网约车平台公司为未通过网络预约方式揽客的网约车提供信息对接开展网约车经营服务的，由交通运输主管部门责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
违反本条例第三十六条第一项规定，第三方聚合平台接入未取得经营许可的网约车平台公司的，由交通运输主管部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_c6581baf50d3_52 := inBand 500000 1000000
theorem rule_c6581baf50d3_52 (fen : Nat) :
    check_c6581baf50d3_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c6581baf50d3_52 499999, check_c6581baf50d3_52 500000, check_c6581baf50d3_52 1000000, check_c6581baf50d3_52 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第五十三条　违反本条例规定，出租汽车驾驶员有下列情形之一，由交通运输主管部门责令改正，处五十元以上二百元以下罚款：
（一）在车内吸烟，或者未按照乘客意愿使用空调等服务设备的；
（二）巡游车驾驶员未按照规定设置服务监督卡，或者未按照规定显示预约标志的。
任一情形 · 「违反本条例规定，出租汽车驾驶员有下列情形之一，由交通运输主管部门责令改正，处五十元以上二百元以下罚款：」
-/
def check_c6581baf50d3_53 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c6581baf50d3_53 (x1 x2 : Bool) :
    check_c6581baf50d3_53 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c6581baf50d3_53]
example : (check_c6581baf50d3_53 false false, check_c6581baf50d3_53 false true, check_c6581baf50d3_53 true false) =
    (false, true, true) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第五十四条　违反本条例规定，出租汽车驾驶员有下列情形之一，由交通运输主管部门责令改正，处二百元以上五百元以下罚款：
（一）语言不文明，服务态度蛮横或者威胁、辱骂乘客的；
（二）未按照乘客意愿或者合理线路行驶，无故中断运输、倒客、拒载、议价、多收费、绕道行驶，或者未经乘客同意合载他人的；
（三）在机场、车站、旅游景区及其他客流集中地方不遵守停车秩序、不服从管理人员的指挥和调度或者离开车辆揽客的；
（四）运营过程中，使用对讲机、手机等通信设备从事聊天、打电话等与经营无关的活动的；
（五）对举报、投诉其服务质量或者对其服务作出不满意评价的乘客实施报复行为的；
（六）巡游车驾驶员未按照规定使用计程计价设备，未按照乘客要求出具合法有效车费票据的；
（七）巡游车驾驶员擅自拆卸、故意损坏计程计价设备或者加装影响计程计价设备计费功能装置的；
（八）巡游车驾驶员通过网络预约方式提供服务，在接客途中再次接单、巡游揽客，或者未根据乘客在网约车平台选择的计价规则收取运费的；
（九）网约车未按照规定装配、使用专用设施设备的。
任一情形 · 「违反本条例规定，出租汽车驾驶员有下列情形之一，由交通运输主管部门责令改正，处二百元以上五百元以下罚款：」
-/
def check_c6581baf50d3_54 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c6581baf50d3_54 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c6581baf50d3_54 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c6581baf50d3_54, and_assoc]
example : (check_c6581baf50d3_54 false false false false false false false false false, check_c6581baf50d3_54 false false false false false false false false true, check_c6581baf50d3_54 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第五十五条　违反本条例规定，出租汽车客运经营者违规从事或变相从事道路旅客班线运输经营的，由交通运输主管部门责令改正，违法所得超过二万元的，没收违法所得，处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足二万元的，处一万元以上十万元以下罚款。
违反本条例第二十八条第二款规定，巡游车通过巡游揽客、站点候客等方式异地驻点经营的，由交通运输主管部门责令改正，处三千元以上一万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c6581baf50d3_55 := inBand 1000000 10000000
theorem rule_c6581baf50d3_55 (fen : Nat) :
    check_c6581baf50d3_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c6581baf50d3_55 999999, check_c6581baf50d3_55 1000000, check_c6581baf50d3_55 10000000, check_c6581baf50d3_55 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第五十六条　违反本条例第十一条规定，非出租汽车装置出租汽车专用或者相似的设施设备和标识的，由交通运输主管部门责令改正，并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_c6581baf50d3_56 := inBand 100000 300000
theorem rule_c6581baf50d3_56 (fen : Nat) :
    check_c6581baf50d3_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_c6581baf50d3_56 99999, check_c6581baf50d3_56 100000, check_c6581baf50d3_56 300000, check_c6581baf50d3_56 300001) =
    (false, true, true, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第五十九条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_c6581baf50d3_59 := reached 20260301
theorem rule_c6581baf50d3_59 (d : Nat) (h : check_c6581baf50d3_59 d) (later : Nat) (le : d ≤ later) :
    check_c6581baf50d3_59 later := reached_later h le
example : ¬ check_c6581baf50d3_59 20260228 ∧ check_c6581baf50d3_59 20260301 := by
  unfold check_c6581baf50d3_59 reached
  decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第十四条　常务委员会根据本市经济和社会发展的实际情况，结合省立法规划，在每届第一年度制定本届任期内的立法规划；根据本届任期内的立法规划和实际情况，在每年十二月三十一日前制定下一年的立法计划。
立法规划和立法计划由法制工作委员会组织编制，报主任会议讨论决定，印发常务委员会会议，并向社会公布。
立法规划应当在每届市人民代表大会第一年度，年度立法计划应当在上一年十二月三十一日前，专项立法计划应当在通过之日起十日内以书面形式报送省人民代表大会常务委员会。
日数余量 · 「十日内」
-/
def check_c2deb917b3d7_14 := remaining .day 10
theorem rule_c2deb917b3d7_14 (used : Nat) :
    (∃ r : Int, check_c2deb917b3d7_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c2deb917b3d7_14 .day 9, check_c2deb917b3d7_14 .day 10, check_c2deb917b3d7_14 .day 11, check_c2deb917b3d7_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第五十八条　市人民代表大会及其常务委员会制定的地方性法规，经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
公告和地方性法规文本以及草案的说明、审议结果报告等，应当及时在徐州人大网和《徐州市人民代表大会常务委员会公报》上刊登。地方性法规文本应当于批准之日起十五日内在《徐州日报》上刊登。在常务委员会公报上刊登的地方性法规文本为标准文本。
地方性法规部分条文被修改的，应当公布新的地方性法规文本。
地方性法规被废止的，应当予以公告。
日数余量 · 「十五日内」
-/
def check_c2deb917b3d7_58 := remaining .day 15
theorem rule_c2deb917b3d7_58 (used : Nat) :
    (∃ r : Int, check_c2deb917b3d7_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c2deb917b3d7_58 .day 14, check_c2deb917b3d7_58 .day 15, check_c2deb917b3d7_58 .day 16, check_c2deb917b3d7_58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第六十一条　法制工作委员会研究拟订地方性法规解释草案，由主任会议决定是否提请常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并及时在《徐州市人民代表大会常务委员会公报》、徐州人大网和《徐州日报》上刊登。
常务委员会对地方性法规的解释，应当在公布后三十日内报省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_c2deb917b3d7_61 := remaining .day 30
theorem rule_c2deb917b3d7_61 (used : Nat) :
    (∃ r : Int, check_c2deb917b3d7_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c2deb917b3d7_61 .day 29, check_c2deb917b3d7_61 .day 30, check_c2deb917b3d7_61 .day 31, check_c2deb917b3d7_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第六十二条　主要负责组织实施的单位在对地方性法规具体应用问题作出解释前，应当征求法制工作委员会和有关专门委员会、常务委员会工作机构的意见。
主要负责组织实施的单位对地方性法规具体应用问题的解释，应当在作出解释后三十日内报常务委员会备案。
日数余量 · 「三十日内」
-/
def check_c2deb917b3d7_62 := remaining .day 30
theorem rule_c2deb917b3d7_62 (used : Nat) :
    (∃ r : Int, check_c2deb917b3d7_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c2deb917b3d7_62 .day 29, check_c2deb917b3d7_62 .day 30, check_c2deb917b3d7_62 .day 31, check_c2deb917b3d7_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文
第三十四条　在历史文化名城、名镇的重点保护区范围内，禁止下列行为：
（一）修建损害传统风貌的建筑物、构筑物和其他设施；
（二）损毁保护规划确定保护的建筑物、构筑物和其他设施；
（三）进行危及文物古迹安全的建设以及改变文物古迹周围地形地貌的爆破、挖沙、取土等活动；
（四）占用或者破坏保护规划确定保护的道路街巷、园林绿地、河湖水系；
（五）对保护规划确定保护的建筑物、构筑物进行改变原风貌的维修或者装饰；
（六）设置破坏或者影响历史风貌的广告、标牌、招贴、小品；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在历史文化名城、名镇的重点保护区范围内，禁止下列行为：」
-/
def check_ce53811ab09c_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ce53811ab09c_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ce53811ab09c_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ce53811ab09c_34, and_assoc]
example : (check_ce53811ab09c_34 false false false false false false false, check_ce53811ab09c_34 false false false false false false true, check_ce53811ab09c_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文
第五十九条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑的，由住房和城乡建设部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，住房和城乡建设部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位处二十万元以上五十万元以下罚款，对个人处十万元以上二十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_ce53811ab09c_59 := inBand 20000000 50000000
theorem rule_ce53811ab09c_59 (fen : Nat) :
    check_ce53811ab09c_59 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_ce53811ab09c_59 19999999, check_ce53811ab09c_59 20000000, check_ce53811ab09c_59 50000000, check_ce53811ab09c_59 50000001) =
    (false, true, true, false) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文
第六十二条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_ce53811ab09c_62 := reached 20250801
theorem rule_ce53811ab09c_62 (d : Nat) (h : check_ce53811ab09c_62 d) (later : Nat) (le : d ≤ later) :
    check_ce53811ab09c_62 later := reached_later h le
example : ¬ check_ce53811ab09c_62 20250731 ∧ check_ce53811ab09c_62 20250801 := by
  unfold check_ce53811ab09c_62 reached
  decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文
第十四条　水行政主管部门应当划定水源井保护范围。在保护范围内，禁止下列行为：
（一）设置渗水厕所、渗水坑、粪坑、垃圾场；
（二）堆放、填埋垃圾和有毒有害物质；
（三）排放工业废水和生活污水；
（四）法律、法规规定的其他行为。
禁止行为 · 「在保护范围内，禁止下列行为：」
-/
def check_72edbd6f5322_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_72edbd6f5322_14 (x1 x2 x3 x4 : Bool) :
    check_72edbd6f5322_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_72edbd6f5322_14, and_assoc]
example : (check_72edbd6f5322_14 false false false false, check_72edbd6f5322_14 false false false true, check_72edbd6f5322_14 true false false false) =
    (false, true, true) := by decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文
第二十二条　违反本条例第十六条规定的，由水行政主管部门责令停止违法行为，限期采取补救措施，可以处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_72edbd6f5322_22 := inBand 500000 5000000
theorem rule_72edbd6f5322_22 (fen : Nat) :
    check_72edbd6f5322_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_72edbd6f5322_22 499999, check_72edbd6f5322_22 500000, check_72edbd6f5322_22 5000000, check_72edbd6f5322_22 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文
第十四条　市、县（市）人民政府及其有关部门对地名的命名、更名、注销的申请，应当自受理之日起三十日内予以批复。
地名命名、更名、注销后，由批准机关自批准之日起十五日内按照下列规定报送备案：
（一）市、县（市、区）人民政府批准的地名，报送上一级人民政府备案，备案材料径送上一级民政部门；
（二）市、县（市、区）民政部门批准的地名报送上一级民政部门备案；
（三）其他有关部门批准的地名报送同级民政部门备案。
日数余量 · 「自受理之日起三十日内」
-/
def check_9d4a8e95732d_14 := remaining .day 30
theorem rule_9d4a8e95732d_14 (used : Nat) :
    (∃ r : Int, check_9d4a8e95732d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9d4a8e95732d_14 .day 29, check_9d4a8e95732d_14 .day 30, check_9d4a8e95732d_14 .day 31, check_9d4a8e95732d_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文
第十六条　市、县（市、区）人民政府或者民政部门依法批准命名、更名和注销的地名，由民政部门在批准之日起十五日内向社会公告。其他有关部门批准的地名，自按照规定报送备案之日起十五日内，由同级民政部门向社会公告。
日数余量 · 「自按照规定报送备案之日起十五日内」
-/
def check_9d4a8e95732d_16 := remaining .day 15
theorem rule_9d4a8e95732d_16 (used : Nat) :
    (∃ r : Int, check_9d4a8e95732d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9d4a8e95732d_16 .day 14, check_9d4a8e95732d_16 .day 15, check_9d4a8e95732d_16 .day 16, check_9d4a8e95732d_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文
第二十一条　任何单位和个人不得有下列行为：
（一）擅自设置、拆除、移动、涂改、遮挡、损毁地名标志；
（二）侵占、破坏地名标志；
（三）在地名标志上拴、挂物品；
（四）影响地名标志使用功能的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_9d4a8e95732d_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9d4a8e95732d_21 (x1 x2 x3 x4 : Bool) :
    check_9d4a8e95732d_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9d4a8e95732d_21, and_assoc]
example : (check_9d4a8e95732d_21 false false false false, check_9d4a8e95732d_21 false false false true, check_9d4a8e95732d_21 true false false false) =
    (false, true, true) := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文
第二十八条　违反本条例第二十一条第一项、第二项规定的，由地名标志设置、管理部门责令改正，对责任人员处一千元以上五千元以下罚款。
违反本条例第二十一条第三项规定的，由地名标志设置、管理部门责令改正；拒不改正的，对责任人员处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9d4a8e95732d_28 := inBand 100000 500000
theorem rule_9d4a8e95732d_28 (fen : Nat) :
    check_9d4a8e95732d_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9d4a8e95732d_28 99999, check_9d4a8e95732d_28 100000, check_9d4a8e95732d_28 500000, check_9d4a8e95732d_28 500001) =
    (false, true, true, false) := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文
第二十九条　违反本条例第二十四条、第二十五条规定，未使用或者未规范使用标准地名的，由民政部门或者其他有关部门责令限期改正；逾期未改正的，对违法单位通报批评，并通知有关主管部门依法处理；对违法单位的法定代表人或者主要负责人、直接负责的主管人员和其他直接责任人员，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9d4a8e95732d_29 := inBand 200000 1000000
theorem rule_9d4a8e95732d_29 (fen : Nat) :
    check_9d4a8e95732d_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9d4a8e95732d_29 199999, check_9d4a8e95732d_29 200000, check_9d4a8e95732d_29 1000000, check_9d4a8e95732d_29 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第三十二条　禁止下列危害城乡供水设施安全的行为：
（一）占压原水管线；
（二）在城乡供水设施保护范围内进行爆破作业、存放易燃易爆物品、倾倒腐蚀性及有毒物品；
（三）擅自启闭供水设施或者拆改警示标志、保护标志；
（四）将避雷装置和电气设备的接地线连接在供水设施上；
（五）将输送不同水质的管网与饮用水供水设施连接；
（六）损坏公共供水设施；
（七）法律、法规规定的其他危害城乡供水设施安全的行为。
禁止行为 · 「禁止下列危害城乡供水设施安全的行为：」
-/
def check_150bbff7aa16_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_150bbff7aa16_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_150bbff7aa16_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_150bbff7aa16_32, and_assoc]
example : (check_150bbff7aa16_32 false false false false false false false, check_150bbff7aa16_32 false false false false false false true, check_150bbff7aa16_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第四十四条　禁止下列用水行为：
（一）未经供水单位同意，在城乡公共供水管网系统上直接取水；
（二）擅自开启消火栓和消防防险装置取水；
（三）绕过计量水表接管取水；
（四）拆除、伪造、开启法定计量检定机构加封的计量水表或者设施封印；
（五）私装、改装、毁坏计量水表或者干扰计量水表正常计量；
（六）隐瞒或者未经供水单位同意改变用水类别。
禁止行为 · 「禁止下列用水行为：」
-/
def check_150bbff7aa16_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_150bbff7aa16_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_150bbff7aa16_44 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_150bbff7aa16_44, and_assoc]
example : (check_150bbff7aa16_44 false false false false false false, check_150bbff7aa16_44 false false false false false true, check_150bbff7aa16_44 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第四十五条　违反本条例规定，在饮用水水源保护区内围垦河道和滩地，围网养殖，设置集中式畜禽饲养场、屠宰场、水上餐饮设施、娱乐设施的，由城乡供水主管部门责令停止违法行为，并处以三千元以上一万元以下罚款。
违反本条例规定，在饮用水水源保护区内采砂的，由城乡供水主管部门责令停止违法行为，没收违法所得，并处以五万元以上十五万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_150bbff7aa16_45 := inBand 300000 1000000
theorem rule_150bbff7aa16_45 (fen : Nat) :
    check_150bbff7aa16_45 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_150bbff7aa16_45 299999, check_150bbff7aa16_45 300000, check_150bbff7aa16_45 1000000, check_150bbff7aa16_45 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第四十六条　违反本条例规定，建设单位在城乡供水工程竣工验收合格后六个月内，未将供水工程竣工验收资料移交城建档案管理机构存档的，由城乡规划部门责令限期补报，逾期不补报的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_150bbff7aa16_46 := inBand 1000000 5000000
theorem rule_150bbff7aa16_46 (fen : Nat) :
    check_150bbff7aa16_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_150bbff7aa16_46 999999, check_150bbff7aa16_46 1000000, check_150bbff7aa16_46 5000000, check_150bbff7aa16_46 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第四十八条　违反本条例规定，隐瞒或者未经供水单位同意改变用水类别的，由城乡供水主管部门责令改正，有违法所得的没收违法所得，并处以三千元以上三万元以下罚款；造成损失的，赔偿损失。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_150bbff7aa16_48 := inBand 300000 3000000
theorem rule_150bbff7aa16_48 (fen : Nat) :
    check_150bbff7aa16_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_150bbff7aa16_48 299999, check_150bbff7aa16_48 300000, check_150bbff7aa16_48 3000000, check_150bbff7aa16_48 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第五十条　违反本条例规定，有下列行为之一的，由城乡供水主管部门责令改正，并对单位处以一万元以上五万元以下罚款，对个人处以一千元以上五千元以下的罚款；造成损失的，赔偿损失：
（一）擅自启闭供水设施或者拆改保护标志的；
（二）损坏公共供水设施的；
（三）将避雷装置和电气设备的接地线连接在供水设施上的；
（四）将输送不同水质的管网与饮用水供水设施连接的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_150bbff7aa16_50 := inBand 1000000 5000000
theorem rule_150bbff7aa16_50 (fen : Nat) :
    check_150bbff7aa16_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_150bbff7aa16_50 999999, check_150bbff7aa16_50 1000000, check_150bbff7aa16_50 5000000, check_150bbff7aa16_50 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文
第九条　专职网格员具体从事所在网格的服务管理工作。专职网格员可以从现有社区工作者和相关部门基层辅助人员中选任，或者由县（市）、区、镇（街道）按照规定统一招聘。
具有下列情形之一的人员，不得担任专职网格员：
（一）受过刑事处罚或者涉嫌犯罪尚未结案的；
（二）曾被行政拘留、司法拘留的；
（三）曾被国家机关、事业单位开除公职的；
（四）被依法列为失信联合惩戒对象的；
（五）法律、法规规定的其他情形。
任一情形 · 「具有下列情形之一的人员，不得担任专职网格员：」
-/
def check_82a0736ffbda_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_82a0736ffbda_9 (x1 x2 x3 x4 x5 : Bool) :
    check_82a0736ffbda_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_82a0736ffbda_9, and_assoc]
example : (check_82a0736ffbda_9 false false false false false, check_82a0736ffbda_9 false false false false true, check_82a0736ffbda_9 true false false false false) =
    (false, true, true) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第三十六条　取得建设工程规划许可证、乡村建设规划许可证的建设项目，建设工程放线后，建设单位或者个人应当向自然资源和规划主管部门申请验线；建设工程基础完工时，建设单位或者个人应当向自然资源和规划主管部门申请验基础。
自然资源和规划主管部门应当在接到验线、验基础的申请后三个工作日内组织具有相应测绘资质的单位进行验线、验基础。未经验线，不得开工建设。
农村集体土地上的农村村民自建住房的规划验线，自然资源和规划主管部门可以委托镇人民政府进行。
工作日数余量 · 「三个工作日内」
-/
def check_759c76a728db_36 := remaining .workday 3
theorem rule_759c76a728db_36 (used : Nat) :
    (∃ r : Int, check_759c76a728db_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_759c76a728db_36 .workday 2, check_759c76a728db_36 .workday 3, check_759c76a728db_36 .workday 4, check_759c76a728db_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第三十七条　建设工程完工后，建设单位或者个人应当就建设工程是否符合规划条件和规划许可内容，向自然资源和规划主管部门申请规划核实。
申请规划核实，应当提交下列材料：
（一）建设工程规划核实申请书；
（二）具有相应测绘资质单位出具的竣工测绘报告；
（三）法律、法规规定的其他材料。
自然资源和规划主管部门应当在接到申请后十个工作日内核实完毕。符合规划条件、规划许可内容的，发放规划核实认可文件。
农村集体土地上的农村村民自建住房，自然资源和规划主管部门可以委托镇人民政府进行规划核实。
未取得建设工程规划核实认可文件的，有关部门不得办理竣工验收备案和房屋登记。
工作日数余量 · 「十个工作日内」
-/
def check_759c76a728db_37 := remaining .workday 10
theorem rule_759c76a728db_37 (used : Nat) :
    (∃ r : Int, check_759c76a728db_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_759c76a728db_37 .workday 9, check_759c76a728db_37 .workday 10, check_759c76a728db_37 .workday 11, check_759c76a728db_37 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第五十二条　临时建设工程有下列情形之一的，由自然资源和规划主管部门责令限期拆除，可以并处违法建设工程整体造价百分之五十以上一倍以下罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）擅自改变临时建筑物、构筑物使用性质的；
（四）临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「临时建设工程有下列情形之一的，由自然资源和规划主管部门责令限期拆除，可以并处违法建设工程整体造价百分之五十以上一倍以下罚款：」
-/
def check_759c76a728db_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_759c76a728db_52 (x1 x2 x3 x4 : Bool) :
    check_759c76a728db_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_759c76a728db_52, and_assoc]
example : (check_759c76a728db_52 false false false false, check_759c76a728db_52 false false false true, check_759c76a728db_52 true false false false) =
    (false, true, true) := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文
第五十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_54790fd5b64a_52 := reached 20240501
theorem rule_54790fd5b64a_52 (d : Nat) (h : check_54790fd5b64a_52 d) (later : Nat) (le : d ≤ later) :
    check_54790fd5b64a_52 later := reached_later h le
example : ¬ check_54790fd5b64a_52 20240430 ∧ check_54790fd5b64a_52 20240501 := by
  unfold check_54790fd5b64a_52 reached
  decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文
第三十五条　违反本条例第七条、第八条第一款、第二款、第九条第一款规定行为之一的，由城市市容环境卫生行政主管部门责令改正、限期清除，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_17f102269b67_35 := inBand 10000 50000
theorem rule_17f102269b67_35 (fen : Nat) :
    check_17f102269b67_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_17f102269b67_35 9999, check_17f102269b67_35 10000, check_17f102269b67_35 50000, check_17f102269b67_35 50001) =
    (false, true, true, false) := by decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文
第三十六条　有下列行为之一的，由城市市容环境卫生行政主管部门或者其委托的单位责令纠正，并按照下列规定予以罚款：
（一）违反本条例第二十三条规定的，处以二十元以上二百元以下罚款；
（二）违反本条例第二十八条规定的，处以二十元以上二百元以下罚款；
（三）违反本条例第二十四条、第二十五条、第三十条、第三十二条第二款规定的，处以五十元以上二百元以下罚款；
（四）违反本条例第三十三条第一款规定的，按照每只（头）处以二十元以上五十元以下罚款；
（五）违反本条例第十二条规定的，处以一百元以上五百元以下罚款；
（六）违反本条例第二十条第二款规定的，处以一百元以上一千元以下罚款；
（七）违反本条例第十七条、第十九条规定的，处以五百元以上三千元以下罚款；
（八）违反本条例第八条第三款、第四款、第二十六条规定的，处以五百元以上五千元以下罚款。
任一情形 · 「有下列行为之一的，由城市市容环境卫生行政主管部门或者其委托的单位责令纠正，并按照下列规定予以罚款：」
-/
def check_17f102269b67_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_17f102269b67_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_17f102269b67_36 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_17f102269b67_36, and_assoc]
example : (check_17f102269b67_36 false false false false false false false false, check_17f102269b67_36 false false false false false false false true, check_17f102269b67_36 true false false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文
第三十七条　有下列行为之一的，由城市市容环境卫生行政主管部门或者其委托的单位责令纠正，可以并处警告、罚款：
（一）擅自设置商亭（棚）、摆摊设点的，处以五十元以上一百元以下罚款；
（二）不履行包秩序、包绿化、包卫生责任的，对责任单位处以五百元以上一千元以下罚款，对责任个人处以五十元以上一百元以下罚款；
（三）挖掘道路未备案的，处以一百元以上五百元以下罚款；未按期恢复路面的，按未恢复道路面积处以每平方米三十元以上五十元以下罚款；
（四）垃圾容器摆放不整齐和容器周围遗撒垃圾的，对其管理部门处以每处五十元以上一百元以下罚款；
（五）在居民小区楼房周围堆放杂物的，处以五十元以下罚款；
（六）擅自设置停车场、停车点的，处以五百元以上三千元以下罚款。
任一情形 · 「有下列行为之一的，由城市市容环境卫生行政主管部门或者其委托的单位责令纠正，可以并处警告、罚款：」
-/
def check_17f102269b67_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_17f102269b67_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_17f102269b67_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_17f102269b67_37, and_assoc]
example : (check_17f102269b67_37 false false false false false false, check_17f102269b67_37 false false false false false true, check_17f102269b67_37 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文
第三十八条　有下列行为之一的，由市政、园林、公安、环保、规划等部门按各自职责，依法处罚：
（一）违反本条例第十条规定擅自挖掘、占用道路的；
（二）违反本条例第十五条规定的；
（三）违反本条例第三十一条规定的；
（四）违反本条例第三十三条第二款规定的；
（五）违反本条例规定搭建建筑物、构筑物的。
任一情形 · 「有下列行为之一的，由市政、园林、公安、环保、规划等部门按各自职责，依法处罚：」
-/
def check_17f102269b67_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_17f102269b67_38 (x1 x2 x3 x4 x5 : Bool) :
    check_17f102269b67_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_17f102269b67_38, and_assoc]
example : (check_17f102269b67_38 false false false false false, check_17f102269b67_38 false false false false true, check_17f102269b67_38 true false false false false) =
    (false, true, true) := by decide

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文
第六条　市城市管理主管部门应当会同有关部门根据相关国土空间规划以及国家和省现行有关标准，结合本市实际制定市城市建筑外立面容貌标准，报市人民政府批准后实施。
市城市建筑外立面容貌标准应当在市人民政府批准后三十日内向社会公布。
日数余量 · 「三十日内」
-/
def check_c7341430f932_6 := remaining .day 30
theorem rule_c7341430f932_6 (used : Nat) :
    (∃ r : Int, check_c7341430f932_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c7341430f932_6 .day 29, check_c7341430f932_6 .day 30, check_c7341430f932_6 .day 31, check_c7341430f932_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第十三条　城市绿化工程和建设工程项目附属绿化工程竣工后，建设单位应当依法组织验收，并在验收合格后十五日内将绿化工程竣工验收资料报送园林绿化主管部门备案。
规划主管部门应当按照规定对相关绿化工程面积和位置是否符合规划许可事项予以核实；园林绿化主管部门应当对相关绿化工程是否符合设计方案予以核实。
日数余量 · 「十五日内」
-/
def check_8d4a2f4ec2d1_13 := remaining .day 15
theorem rule_8d4a2f4ec2d1_13 (used : Nat) :
    (∃ r : Int, check_8d4a2f4ec2d1_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d4a2f4ec2d1_13 .day 14, check_8d4a2f4ec2d1_13 .day 15, check_8d4a2f4ec2d1_13 .day 16, check_8d4a2f4ec2d1_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第十八条　申请临时占用城市绿地许可证应当提交下列材料：
（一）申请书和绿地恢复承诺书；
（二）工程立项或者用地、规划等有效证明文件；
（三）城市绿地保护管理责任人的书面意见。
园林绿化主管部门应当自受理之日起十五日内作出是否许可的决定。不予许可的，应当书面说明理由；准予许可的，发给临时占用城市绿地许可证。
因抢险救灾确需临时占用绿地的，可以先行占用，抢险救灾后应当恢复原状。
日数余量 · 「自受理之日起十五日内」
-/
def check_8d4a2f4ec2d1_18 := remaining .day 15
theorem rule_8d4a2f4ec2d1_18 (used : Nat) :
    (∃ r : Int, check_8d4a2f4ec2d1_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d4a2f4ec2d1_18 .day 14, check_8d4a2f4ec2d1_18 .day 15, check_8d4a2f4ec2d1_18 .day 16, check_8d4a2f4ec2d1_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第二十二条　申请大修剪、移植或者砍伐树木，应当提交下列材料：
（一）申请书；
（二）实施方案；
（三）城市绿地保护管理责任人或者树木所有权人的书面意见；
（四）法律、法规规定的其他材料。
园林绿化主管部门应当在受理后进行现场查验，并自受理之日起十五日内作出是否许可的决定。不予许可的，应当书面说明理由。
申请移植、砍伐树木二十棵以上的，由园林绿化主管部门组织论证后提出审核意见，报本级人民政府批准。
日数余量 · 「自受理之日起十五日内」
-/
def check_8d4a2f4ec2d1_22 := remaining .day 15
theorem rule_8d4a2f4ec2d1_22 (used : Nat) :
    (∃ r : Int, check_8d4a2f4ec2d1_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d4a2f4ec2d1_22 .day 14, check_8d4a2f4ec2d1_22 .day 15, check_8d4a2f4ec2d1_22 .day 16, check_8d4a2f4ec2d1_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第二十七条　因抢险救灾确需大修剪、移植或者砍伐树木的，可以先行实施大修剪、移植或者砍伐，并及时报告园林绿化主管部门和城市绿地保护管理责任人，在险情排除后五日内补办有关手续。
日数余量 · 「五日内」
-/
def check_8d4a2f4ec2d1_27 := remaining .day 5
theorem rule_8d4a2f4ec2d1_27 (used : Nat) :
    (∃ r : Int, check_8d4a2f4ec2d1_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8d4a2f4ec2d1_27 .day 4, check_8d4a2f4ec2d1_27 .day 5, check_8d4a2f4ec2d1_27 .day 6, check_8d4a2f4ec2d1_27 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第二十九条　禁止下列损害城市绿化以及绿化设施的行为：
（一）损毁绿化设施；
（二）在绿地内非法设置营业摊点、非法设置广告设施；
（三）在草坪内停放车辆；
（四）在花坛、绿地内堆放物品、倾倒垃圾；
（五）在绿地内取土、挖石、填埋、焚烧物品；
（六）擅自采摘花果枝叶、攀折花木、掘取树根、剥取树皮；
（七）依树搭建或者在树木及绿化设施上拴挂、钉钉、刻划、晾晒衣物、涂抹、粘贴宣传品；
（八）在绿地内种植蔬菜等农作物或者饲养家禽家畜；
（九）向树穴、树池内倾倒热水、酸液、机油等妨害树木正常生长的物质或者硬化树穴、树池；
（十）其他损害绿化及其设施的行为。
禁止行为 · 「禁止下列损害城市绿化以及绿化设施的行为：」
-/
def check_8d4a2f4ec2d1_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8d4a2f4ec2d1_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8d4a2f4ec2d1_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8d4a2f4ec2d1_29, and_assoc]
example : (check_8d4a2f4ec2d1_29 false false false false false false false false false false, check_8d4a2f4ec2d1_29 false false false false false false false false false true, check_8d4a2f4ec2d1_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第四十一条　违反本条例规定，有下列情形之一的，由园林绿化主管部门给予处罚；应当给予治安处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）违反第九条规定，附属绿化工程未在主体工程建成后第一个绿化季节完成的，责令限期完成；逾期不完成的，处以绿化工程总造价百分之十以上百分之二十以下罚款；
（二）违反第十三条规定，城市绿化工程和建设工程项目附属绿化工程竣工验收后，未将绿化工程竣工验收资料报送备案的，责令限期报送；逾期不报送的，对建设单位处以二千元以上二万元以下罚款；
（三）违反第二十四条规定，未按照规定补植树木的，责令限期补植；逾期不补植的，按照未补植棵数处以每棵五百元以上二千元以下罚款；
（四）违反第二十八条规定，敷设管线距树干外缘不符合规定要求的，责令停止侵害，恢复原状，并处以五百元以上五千元以下罚款；
（五）违反第二十九条第一项、第三项至第八项规定的，责令停止侵害，恢复原状，造成损失的，应当赔偿损失，可以并处损失额三倍以上五倍以下罚款；未造成损失的，可以并处五十元以上五百元以下罚款；
（六）违反第二十九条第二项规定在绿地内非法设置营业摊点的，给予警告，可以并处一千元以上五千元以下罚款；情节严重的，可以提请市场监督管理部门吊销营业执照。
（七）违反第二十九条第九项规定的，责令停止侵害，恢复原状，造成损失的，应当赔偿损失，可以并处五百元以上五千元以下罚款；
（八）违反本条例规定，擅自占用城市绿地或者临时占用绿地期满，逾期未恢复原状的，责令限期退还，恢复原状，可以并处所占绿地面积每平方米五百元以上一千元以下罚款；造成损失的，应当赔偿损失；
（九）违反本条例规定，擅自大修剪、砍伐、移植城市树木的，责令停工，赔偿损失，可以并处损失额三倍以上五倍以下罚款；
（十）违反本条例规定，砍伐、擅自迁移、大修剪古树名木或者因违反管理规定致使古树名木死亡的，责令停止侵害，赔偿损失，可以并处损失额三倍以上五倍以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_8d4a2f4ec2d1_41 := inBand 200000 2000000
theorem rule_8d4a2f4ec2d1_41 (fen : Nat) :
    check_8d4a2f4ec2d1_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8d4a2f4ec2d1_41 199999, check_8d4a2f4ec2d1_41 200000, check_8d4a2f4ec2d1_41 2000000, check_8d4a2f4ec2d1_41 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文
第七条　不得擅自占用重点绿地或者改变其规划用途。因公共利益需要占用重点绿地或者改变其规划用途的，绿地主管部门应当会同管理养护部门组织听证会，征求专家、群众代表、利害关系人和有关方面的意见后，由本级人民政府提请同级人大常委会审议决定；重点绿地在云龙湖风景名胜区内的，由市人民政府提请市人大常委会审议决定。
在山林红线保护区内的重点绿地，占用或者改变其规划用途的，依照《徐州市山林资源保护条例》的规定执行。
铜山区、贾汪区管辖范围内的重点绿地，需要占用或者改变其规划用途的，铜山区、贾汪区人大常委会应当于审议决定后十日内报市人大常委会备案。
日数余量 · 「十日内」
-/
def check_5cc5a206a9e2_7 := remaining .day 10
theorem rule_5cc5a206a9e2_7 (used : Nat) :
    (∃ r : Int, check_5cc5a206a9e2_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5cc5a206a9e2_7 .day 9, check_5cc5a206a9e2_7 .day 10, check_5cc5a206a9e2_7 .day 11, check_5cc5a206a9e2_7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文
第十三条　重点绿地内禁止下列行为：
（一）损毁座椅、果皮箱、护栏、标识牌、廊架、凉亭、雕塑、亮化灯具、地面铺装等设施；
（二）擅自设置广告设施；
（三）取土、挖石、焚烧物品；
（四）违反规定野炊、停放车辆、设置帐篷；
（五）放牧、种植蔬菜或者其他农作物；
（六）其他损坏绿地的行为。
禁止行为 · 「重点绿地内禁止下列行为：」
-/
def check_5cc5a206a9e2_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5cc5a206a9e2_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5cc5a206a9e2_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5cc5a206a9e2_13, and_assoc]
example : (check_5cc5a206a9e2_13 false false false false false false, check_5cc5a206a9e2_13 false false false false false true, check_5cc5a206a9e2_13 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文
第十八条　相关行政管理机关、管理养护部门或者国有企业事业单位违反本条例，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行拟定重点绿地名录和绿线职责的；
（二）擅自占用重点绿地进行建设或者改变重点绿地规划用途的；
（三）擅自扩建重点绿地内配套建设的公共建筑及其他设施或者改变其性质和用途的；
（四）违法办理行政许可手续的；
（五）对发现或者举报的违反本条例行为，依照职责应予查处而不予查处的。
任一情形 · 「相关行政管理机关、管理养护部门或者国有企业事业单位违反本条例，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5cc5a206a9e2_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5cc5a206a9e2_18 (x1 x2 x3 x4 x5 : Bool) :
    check_5cc5a206a9e2_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5cc5a206a9e2_18, and_assoc]
example : (check_5cc5a206a9e2_18 false false false false false, check_5cc5a206a9e2_18 false false false false true, check_5cc5a206a9e2_18 true false false false false) =
    (false, true, true) := by decide

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文
第二十条　市、县（市）、区教育主管部门应当建立健全师德师风建设机制，提升教师思想政治素质和师德水平。
教师不得有下列行为：
（一）在课堂、论坛、讲座上或者利用信息网络以及其他渠道发表、转发违背党和国家政策的观点，或者编造、散布虚假信息、不良信息；
（二）歧视、侮辱学生，虐待、伤害学生；
（三）在学生招生、考试、推优、保送以及教职工绩效考核、岗位聘用、职称评聘、评优评奖等工作中徇私舞弊、弄虚作假；
（四）索要、收受学生以及家长财物，或者参加由学生以及家长付费的宴请、旅游、娱乐休闲等活动；
（五）组织、参与有偿补课，或者为校外培训机构和他人介绍生源、提供相关信息；
（六）其他违反教师职业道德的行为。
禁止行为 · 「教师不得有下列行为：」
-/
def check_66676db82969_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_66676db82969_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_66676db82969_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_66676db82969_20, and_assoc]
example : (check_66676db82969_20 false false false false false false, check_66676db82969_20 false false false false false true, check_66676db82969_20 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文
第十五条　禁止下列危及堤坝安全的行为：
（一）在堤身、坝身种植农作物；
（二）利用堤坝进行集市贸易；
（三）防汛抢险期间非防汛抢险机动车在堤坝上行驶；
（四）非堤坝管理人员操作堤坝上的泄洪闸、输水闸以及其他设施；
（五）毁坏护坡草皮、块石；
（六）法律、法规规定的其他危及堤坝安全的行为。
禁止行为 · 「禁止下列危及堤坝安全的行为：」
-/
def check_84b1cc281337_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_84b1cc281337_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_84b1cc281337_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_84b1cc281337_15, and_assoc]
example : (check_84b1cc281337_15 false false false false false false, check_84b1cc281337_15 false false false false false true, check_84b1cc281337_15 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文
第十条　举办学前教育机构应当具备下列条件：
（一）有组织机构和章程；
（二）有符合规定标准的固定场所和配套设施；
（三）有相应的资产和稳定的经费来源，其中，城市学前教育机构的注册资本不得低于十万元，农村学前教育机构的注册资本不得低于五万元；
（四）有符合国家规定的保育、教育等人员。
全部条件 · 「举办学前教育机构应当具备下列条件：」
-/
def check_1c57a82d2139_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_1c57a82d2139_10 (x1 x2 x3 x4 : Bool) :
    check_1c57a82d2139_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_1c57a82d2139_10, and_assoc]
example : (check_1c57a82d2139_10 true true true true, check_1c57a82d2139_10 true true true false, check_1c57a82d2139_10 false true true true) =
    (true, false, false) := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文
第二十六条　违反本条例，有下列情形之一的，由教育行政部门或者有关部门对直接责任人员给予警告，可以处以五百元以上三千元以下罚款：
（一）违反有关规定收费的；
（二）克扣、挪用学前教育机构经费及学龄前儿童伙食费的；
（三）聘用慢性传染病患者、精神病患者，没有及时调离的；
（四）学前教育机构违反规定使用校车和聘用驾驶员的；
（五）在学前教育机构周围设置有危险、有污染或者影响采光、通风的建筑和设施的。
公办学前教育机构有上述情形之一的，教育行政部门应当同时建议有关单位对直接责任人员给予行政处分。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_1c57a82d2139_26 := inBand 50000 300000
theorem rule_1c57a82d2139_26 (fen : Nat) :
    check_1c57a82d2139_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_1c57a82d2139_26 49999, check_1c57a82d2139_26 50000, check_1c57a82d2139_26 300000, check_1c57a82d2139_26 300001) =
    (false, true, true, false) := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文
第二十八条　违反本条例，擅自改变学前教育设施用途的，由教育行政部门责令限期改正；逾期未改正的，可以处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_1c57a82d2139_28 := inBand 300000 1000000
theorem rule_1c57a82d2139_28 (fen : Nat) :
    check_1c57a82d2139_28 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_1c57a82d2139_28 299999, check_1c57a82d2139_28 300000, check_1c57a82d2139_28 1000000, check_1c57a82d2139_28 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第四十五条　违反本条例第十四条第一款、第二款、第十五条规定，生产经营单位未按照规定设置安全生产管理机构或者配备人员、注册安全工程师的，责令限期改正，处一万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5de143724a26_45 := inBand 1000000 10000000
theorem rule_5de143724a26_45 (fen : Nat) :
    check_5de143724a26_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5de143724a26_45 999999, check_5de143724a26_45 1000000, check_5de143724a26_45 10000000, check_5de143724a26_45 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第四十七条　违反本条例第三十条第一项、第二项规定，以液氨为介质的冷库及制冷系统的安全设施、条件、工艺和生产不符合要求，构成生产安全事故隐患的，责令立即消除或者限期消除事故隐患，处五万元以下罚款；拒不执行的，责令停产停业整顿，对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；构成犯罪的，依照刑法有关规定追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5de143724a26_47 := inBand 5000000 10000000
theorem rule_5de143724a26_47 (fen : Nat) :
    check_5de143724a26_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5de143724a26_47 4999999, check_5de143724a26_47 5000000, check_5de143724a26_47 10000000, check_5de143724a26_47 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文
第十四条　确因公益性工程、旅游开发等建设需要占用或者征收、征用山林红线保护区内林地的，林业主管部门应当组织听证会，听取专家、群众代表、利害关系人和有关方面的意见后，由市、县（市）、贾汪区人民政府提请同级人大常委会审议决定；林地在云龙湖风景名胜区范围内的，由市林业主管部门组织听证会听取有关方面意见后，由市人民政府提请市人大常委会审议决定；林地同时又用作城市绿地的，由市、县（市）、贾汪区人民政府指定的部门组织听证会。
经人大常委会审议决定可以占用或者征收、征用林地、城市绿地的，由有关部门依法办理审批手续。
徐州市城市规划区范围内，属县（市）、贾汪区管理的山林红线保护区内的林地，需要占用或者征收、征用的，县（市）、贾汪区人大常委会应当于审议同意后十日内报市人大常委会备案审查。
日数余量 · 「十日内」
-/
def check_3c4888a1fbf9_14 := remaining .day 10
theorem rule_3c4888a1fbf9_14 (used : Nat) :
    (∃ r : Int, check_3c4888a1fbf9_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3c4888a1fbf9_14 .day 9, check_3c4888a1fbf9_14 .day 10, check_3c4888a1fbf9_14 .day 11, check_3c4888a1fbf9_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文
第十六条　山林红线保护区内禁止下列行为：
（一）擅自搭建建筑物、构筑物或者改变林地用途；
（二）擅自砍伐、采挖林木，采叶、采花、采果、采种、挖掘树根、剥树皮等损毁树木、野生植物；
（三）开垦、采砂、取土、建坟；
（四）在禁火区内吸烟、焚烧垃圾以及擅自燃烧树叶、荒草等用火；
（五）倾倒垃圾、排放污水；
（六）擅自挖掘、迁移国有文物和遗存；
（七）砍柴、放牧、捕猎野生动物；
（八）非法收购、运输或者加工林木、野生动植物、砂石；
（九）其他损毁山林的行为。
禁止行为 · 「山林红线保护区内禁止下列行为：」
-/
def check_3c4888a1fbf9_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_3c4888a1fbf9_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_3c4888a1fbf9_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_3c4888a1fbf9_16, and_assoc]
example : (check_3c4888a1fbf9_16 false false false false false false false false false, check_3c4888a1fbf9_16 false false false false false false false false true, check_3c4888a1fbf9_16 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文
第八条　工会劳动法律监督员应当符合下列条件：
（一）熟悉劳动法律、法规；
（二）遵纪守法、公道正派，能够维护职工合法权益；
（三）经过县级以上总工会培训合格，取得工会劳动法律监督证。
全部条件 · 「工会劳动法律监督员应当符合下列条件：」
-/
def check_48f8df0f15a1_8 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_48f8df0f15a1_8 (x1 x2 x3 : Bool) :
    check_48f8df0f15a1_8 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_48f8df0f15a1_8, and_assoc]
example : (check_48f8df0f15a1_8 true true true, check_48f8df0f15a1_8 true true false, check_48f8df0f15a1_8 false true true) =
    (true, false, false) := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第十五条　设立农贸市场应当符合下列条件：
（一）有符合农贸市场专项规划和建设标准的场所、设施；
（二）有相应的管理机构和专职管理人员；
（三）法律、法规规定的其他条件。
全部条件 · 「设立农贸市场应当符合下列条件：」
-/
def check_43566d1db24d_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_43566d1db24d_15 (x1 x2 x3 : Bool) :
    check_43566d1db24d_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_43566d1db24d_15, and_assoc]
example : (check_43566d1db24d_15 true true true, check_43566d1db24d_15 true true false, check_43566d1db24d_15 false true true) =
    (true, false, false) := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第二十八条　违反本条例第二十条第一款规定，农贸市场经营管理者有下列行为之一的，由市场监督管理部门按照以下规定处罚：
（一）违反第二项规定，未核验和复印保存场内经营者的证照等资料的，责令限期改正，可以根据情节单处或者并处警告、五千元以上五万元以下罚款；情节严重的，责令停业整顿。
（二）违反第三项规定，未在市场明显位置设置合格计量器具，无偿提供消费者复核计量数据的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
（三）违反第四项、第五项、第十项规定，未按照规定查验并留存食用农产品产地证明或者购货凭证、合格证明文件，未经抽样检验或者快速检测合格允许无产地证明或者购货凭证、合格证明文件的食用农产品入场销售，或者未按照规定实行分区销售的，责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
违反本条例第二十条第二款规定，农产品批发市场经营管理者未印制统一格式的销售凭证的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_43566d1db24d_28 := inBand 500000 5000000
theorem rule_43566d1db24d_28 (fen : Nat) :
    check_43566d1db24d_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_43566d1db24d_28 499999, check_43566d1db24d_28 500000, check_43566d1db24d_28 5000000, check_43566d1db24d_28 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第二十九条　违反本条例第二十条第一款第六项规定，农贸市场经营管理者经营动物、动物产品不具备规定的动物防疫条件的，由农业农村主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
违反本条例第二十三条第二款规定，未配备国家规定的病死动物和病害动物产品无害化处理设施、设备的，由农业农村主管部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_43566d1db24d_29 := inBand 300000 3000000
theorem rule_43566d1db24d_29 (fen : Nat) :
    check_43566d1db24d_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_43566d1db24d_29 299999, check_43566d1db24d_29 300000, check_43566d1db24d_29 3000000, check_43566d1db24d_29 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第三十条　违反本条例第二十条第一款规定，农贸市场经营管理者有下列行为之一的，由城市管理部门按照以下规定处罚：
（一）违反第七项规定，未设置符合标准的垃圾分类收集容器的，责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
（二）违反第八项规定，不履行市容和环卫责任的，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_43566d1db24d_30 := inBand 100000 1000000
theorem rule_43566d1db24d_30 (fen : Nat) :
    check_43566d1db24d_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_43566d1db24d_30 99999, check_43566d1db24d_30 100000, check_43566d1db24d_30 1000000, check_43566d1db24d_30 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第三十二条　相关部门或者机构及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违法颁发相关证照或者办理相关批准手续的；
（二）发现违法行为不予查处的；
（三）在农贸市场外违法设置摊点收取费用，或者以罚代管的；
（四）擅自改变农贸市场用途的；
（五）利用职务之便，索取、收受他人财物或者谋取其他利益的；
（六）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「相关部门或者机构及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_43566d1db24d_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_43566d1db24d_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_43566d1db24d_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_43566d1db24d_32, and_assoc]
example : (check_43566d1db24d_32 false false false false false false, check_43566d1db24d_32 false false false false false true, check_43566d1db24d_32 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第十一条　责任人应当履行下列市容和环境卫生责任：
（一）保持市容和环境卫生整洁；
（二）保持环境卫生设施完好；
（三）及时清除积雪残冰、积水；
（四）城市容貌标准和环境卫生质量标准规定的其他要求。
责任人对责任区内违反市容和环境卫生管理规定的行为，应当予以劝阻和制止；劝阻、制止无效的，向所在地市容环卫等有关部门或者镇人民政府、街道办事处报告。
对责任人报告的违反市容和环境卫生管理规定的行为，市容环卫等有关部门或者镇人民政府、街道办事处应当及时处理，将处理结果予以反馈，并对报告人的相关信息予以保密。
违反第一款规定，不履行市容和环境卫生责任的，责令限期改正；逾期未改正的，给予警告，可以并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8f2932b79cb1_11 := inBand 20000 200000
theorem rule_8f2932b79cb1_11 (fen : Nat) :
    check_8f2932b79cb1_11 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8f2932b79cb1_11 19999, check_8f2932b79cb1_11 20000, check_8f2932b79cb1_11 200000, check_8f2932b79cb1_11 200001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第十七条　市容环卫部门可以利用城市道路、公共场地设置非机动车停放点。
沿街单位的非机动车应当停放在单位内部；单位内部无停放条件的，应当停放在市容环卫部门设置的停放点。
擅自占用城市道路、公共场地设置非机动车停放点的，责令改正，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_8f2932b79cb1_17 := inBand 100000 300000
theorem rule_8f2932b79cb1_17 (fen : Nat) :
    check_8f2932b79cb1_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_8f2932b79cb1_17 99999, check_8f2932b79cb1_17 100000, check_8f2932b79cb1_17 300000, check_8f2932b79cb1_17 300001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第十九条　设置机动车清洗场，应当符合环境卫生专项规划、机动车清洗场设置标准和技术规范。
下列区域禁止设置机动车清洗场：
（一）居住区住宅楼内；
（二）城市快速路、主干道两侧红线控制区域范围；
（三）公共场地、城市绿地；
（四）法律、法规规定的其他区域。
违反第二款第一、二、三项规定设置机动车清洗场的，责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8f2932b79cb1_19 := inBand 1000000 5000000
theorem rule_8f2932b79cb1_19 (fen : Nat) :
    check_8f2932b79cb1_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8f2932b79cb1_19 999999, check_8f2932b79cb1_19 1000000, check_8f2932b79cb1_19 5000000, check_8f2932b79cb1_19 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十一条　从事洗车经营，禁止下列行为：
（一）占用道路洗车作业、堆放或者晾晒物品；
（二）占用道路搭建建（构）筑物或者其他设施；
（三）堵塞排水管道，损坏城市道路、排水管道等市政设施；
（四）未按照相关技术规范处置洗车污水、污泥。
禁止行为 · 「从事洗车经营，禁止下列行为：」
-/
def check_8f2932b79cb1_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8f2932b79cb1_21 (x1 x2 x3 x4 : Bool) :
    check_8f2932b79cb1_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8f2932b79cb1_21, and_assoc]
example : (check_8f2932b79cb1_21 false false false false, check_8f2932b79cb1_21 false false false true, check_8f2932b79cb1_21 true false false false) =
    (false, true, true) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十二条　市、县（市、区）以及镇人民政府应当合理布局、规范设置临时经营场所。
国家机关、主要道路、车站、医院、学校和幼儿园周边不得设置临时经营场所。
摊贩不得在规范设置的临时经营场所外占用城市道路、公共场地摆摊设点。
进入临时经营场所经营的摊贩，应当按照规定的时间、业态从事经营，配备垃圾收集容器，保持环境卫生整洁。
违反第四款规定，未按照规定的时间、业态从事经营的，责令改正，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8f2932b79cb1_22 := inBand 5000 20000
theorem rule_8f2932b79cb1_22 (fen : Nat) :
    check_8f2932b79cb1_22 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8f2932b79cb1_22 4999, check_8f2932b79cb1_22 5000, check_8f2932b79cb1_22 20000, check_8f2932b79cb1_22 20001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十三条　沿街和公共广场周围建（构）筑物内的经营者应当按照市容和环境卫生责任要求履行相应责任，不得违反市容和环境卫生、道路通行等规定，擅自超出门窗、外墙进行店外占道经营、作业或者展示商品。
市、县（市、区）、镇人民政府可以根据需要，确定并公布允许超出门窗、外墙进行店外经营、作业或者展示商品的区域范围、时段、业态，明确经营者的市容和环境卫生责任等管理要求。
违反第一款规定，擅自超出门窗、外墙进行店外占道经营、作业或者展示商品，影响市容的，责令限期改正；逾期不改正的，处以一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_8f2932b79cb1_23 := inBand 10000 100000
theorem rule_8f2932b79cb1_23 (fen : Nat) :
    check_8f2932b79cb1_23 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_8f2932b79cb1_23 9999, check_8f2932b79cb1_23 10000, check_8f2932b79cb1_23 100000, check_8f2932b79cb1_23 100001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十四条　因建设、公共服务等需要，在道路两侧和公共场地搭建非永久性建（构）筑物或者其他设施的，应当征得市容环卫部门同意，并依法办理审批手续。期限届满后，应当及时拆除搭建物和设施，清除废弃物。
违反前款规定，影响市容的，责令限期改正；逾期不改正的，对单位处以五千元以上五万元以下罚款，对个人处以五百元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8f2932b79cb1_24 := inBand 500000 5000000
theorem rule_8f2932b79cb1_24 (fen : Nat) :
    check_8f2932b79cb1_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8f2932b79cb1_24 499999, check_8f2932b79cb1_24 500000, check_8f2932b79cb1_24 5000000, check_8f2932b79cb1_24 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十五条　不得在城市道路散发印刷品。
违反前款规定的，没收散发的印刷品，对单位处以一千元以上五千元以下罚款，对个人处以五十元以上二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8f2932b79cb1_25 := inBand 100000 500000
theorem rule_8f2932b79cb1_25 (fen : Nat) :
    check_8f2932b79cb1_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8f2932b79cb1_25 99999, check_8f2932b79cb1_25 100000, check_8f2932b79cb1_25 500000, check_8f2932b79cb1_25 500001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十六条　道路、桥梁及公共场地的护栏、路牌、杆线、树木、绿篱、草坪、花坛等不得晾晒、吊挂物品。
违反前款规定，影响市容的，责令改正；拒不改正的，给予警告，并可以对单位处以一百元以上一千元以下罚款，对个人处以五十元以上二百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_8f2932b79cb1_26 := inBand 10000 100000
theorem rule_8f2932b79cb1_26 (fen : Nat) :
    check_8f2932b79cb1_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_8f2932b79cb1_26 9999, check_8f2932b79cb1_26 10000, check_8f2932b79cb1_26 100000, check_8f2932b79cb1_26 100001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十七条　新建管线设施一般应当入地埋设。现有架空管线应当按照城市容貌标准，逐步改造或者采取隐蔽措施，并定期维护。
废弃杆、管、箱等设施，所有权人或者管理人应当及时清除。
违反第二款规定的，责令限期清除；逾期未清除的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8f2932b79cb1_27 := inBand 100000 500000
theorem rule_8f2932b79cb1_27 (fen : Nat) :
    check_8f2932b79cb1_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8f2932b79cb1_27 99999, check_8f2932b79cb1_27 100000, check_8f2932b79cb1_27 500000, check_8f2932b79cb1_27 500001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第三十条　设置户外广告设施应当向市容环卫部门申请行政许可。经营性户外广告设施设置权应当通过公开招标、拍卖或者协议出让等公平竞争方式有偿取得。
违反前款规定，未经批准设置户外广告设施的，责令限期改正或者拆除，并依照有关法律、法规的规定予以处罚；法律、法规没有规定的，可以处以一万元以上五万元以下罚款；逾期未拆除的，依法拆除。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8f2932b79cb1_30 := inBand 1000000 5000000
theorem rule_8f2932b79cb1_30 (fen : Nat) :
    check_8f2932b79cb1_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8f2932b79cb1_30 999999, check_8f2932b79cb1_30 1000000, check_8f2932b79cb1_30 5000000, check_8f2932b79cb1_30 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第三十一条　因组织大型文化、旅游、体育、商品展销、商业宣传等活动，需要设置临时户外广告设施的，应当向市容环卫部门申请。
临时户外广告设施设置期限届满，设置人应当及时拆除。
违反第一款、第二款规定的，责令限期改正；逾期未改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8f2932b79cb1_31 := inBand 200000 1000000
theorem rule_8f2932b79cb1_31 (fen : Nat) :
    check_8f2932b79cb1_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8f2932b79cb1_31 199999, check_8f2932b79cb1_31 200000, check_8f2932b79cb1_31 1000000, check_8f2932b79cb1_31 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第三十二条　户外广告设施设置人应当履行下列义务：
（一）保持设施整洁、完好，对破损、脱色、字体残缺、灯光或者屏幕显示不完整的，及时维护；
（二）保持设施安全牢固，定期进行安全检查；
（三）遇大风、暴雨或者其他恶劣天气预警时，及时采取安全防范措施；
（四）出现安全隐患的，立即予以修复或者拆除。
违反前款第一项规定，影响市容的，责令限期改正；逾期不改正的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8f2932b79cb1_32 := inBand 20000 200000
theorem rule_8f2932b79cb1_32 (fen : Nat) :
    check_8f2932b79cb1_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8f2932b79cb1_32 19999, check_8f2932b79cb1_32 20000, check_8f2932b79cb1_32 200000, check_8f2932b79cb1_32 200001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第三十三条　户外广告设施设置人应当按照批准文件规定的地点、期限、规格、设计图、效果图和其他内容实施。确需变更的，应当按照原审批程序办理变更手续。
期限届满需要继续设置的，设置人应当在期限届满三十日前向原审批部门提出延期设置申请。期限届满后不再设置或者未取得延期设置许可的，设置人应当在期限届满之日起五日内自行拆除。
违反第一款规定的，责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款。
违反第二款规定，设置人不自行拆除的，责令限期拆除；逾期未拆除的，处以二千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8f2932b79cb1_33 := inBand 100000 500000
theorem rule_8f2932b79cb1_33 (fen : Nat) :
    check_8f2932b79cb1_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8f2932b79cb1_33 99999, check_8f2932b79cb1_33 100000, check_8f2932b79cb1_33 500000, check_8f2932b79cb1_33 500001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第三十四条　设置招牌、标识应当符合规划要求、容貌标准、技术规范和设置指引。
招牌、标识应当保持清洁、完好，用字规范，并确保其牢固、安全。招牌、标识残缺破损、污渍明显的，设置人应当及时更换、修复。
违反第二款规定的，责令限期改正；逾期未改正的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8f2932b79cb1_34 := inBand 20000 200000
theorem rule_8f2932b79cb1_34 (fen : Nat) :
    check_8f2932b79cb1_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8f2932b79cb1_34 19999, check_8f2932b79cb1_34 20000, check_8f2932b79cb1_34 200000, check_8f2932b79cb1_34 200001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第三十八条　从事生活垃圾经营性清扫、收集、运输、处理的经营者，应当取得服务许可。
市容环卫等有关部门应当在各自职责范围内组织对生活垃圾进行清扫、收集、运输和处理，可以依法通过招标等公平竞争方式确定经营者，并与其签订经营协议。
中标人承揽的服务项目不得转包、分包。
违反第一款、第三款规定的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8f2932b79cb1_38 := inBand 1000000 3000000
theorem rule_8f2932b79cb1_38 (fen : Nat) :
    check_8f2932b79cb1_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8f2932b79cb1_38 999999, check_8f2932b79cb1_38 1000000, check_8f2932b79cb1_38 3000000, check_8f2932b79cb1_38 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第三十九条　从事餐饮、娱乐、宾馆等服务的单位和其他生产经营者，应当按照规定设置餐厨废弃物收集点和收集容器，定期申报餐厨废弃物产生情况，并将餐厨废弃物交由依法取得生活垃圾经营服务许可的企业收集、运输、处理。
违反前款规定，将餐厨废弃物交由未取得经营服务许可的单位或者个人收集、运输的，责令改正，处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_8f2932b79cb1_39 := inBand 500000 3000000
theorem rule_8f2932b79cb1_39 (fen : Nat) :
    check_8f2932b79cb1_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8f2932b79cb1_39 499999, check_8f2932b79cb1_39 500000, check_8f2932b79cb1_39 3000000, check_8f2932b79cb1_39 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第四十条　设置建筑垃圾处置设施、场所应当经市容环卫部门批准，并依法向其他部门办理相关手续。
建筑垃圾处置设施、场所应当设置封闭围挡，出入口路面应当硬化处理，设置车辆清洗设施、设备，采取喷淋等有效措施，防止污染环境。
违反第二款规定的，责令改正，处以一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8f2932b79cb1_40 := inBand 1000000 10000000
theorem rule_8f2932b79cb1_40 (fen : Nat) :
    check_8f2932b79cb1_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8f2932b79cb1_40 999999, check_8f2932b79cb1_40 1000000, check_8f2932b79cb1_40 10000000, check_8f2932b79cb1_40 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第四十一条　从事建筑垃圾运输应当具备下列条件，经市容环卫部门核准：
（一）具有企业主体资格；
（二）有适度规模的自有运输车辆、装载车辆；
（三）有与车辆规模相适应的符合条件的驾驶员；
（四）有健全的运输车辆运营、安全、质量、保养和监测等管理制度；
（五）有与车辆规模相适应的停车场地和车辆冲洗设备；
（六）有全密闭运输机械装置或者密闭苫盖装置，安装行驶、定位及装卸记录仪；
（七）车辆按照规定喷印所属企业名称、标志、编号、反光标贴及放大号牌，车身颜色醒目且相对统一；
（八）法律、法规规定的其他条件。
未经核准从事建筑垃圾运输的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8f2932b79cb1_41 := inBand 1000000 5000000
theorem rule_8f2932b79cb1_41 (fen : Nat) :
    check_8f2932b79cb1_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8f2932b79cb1_41 999999, check_8f2932b79cb1_41 1000000, check_8f2932b79cb1_41 5000000, check_8f2932b79cb1_41 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第四十二条　建设单位、施工或者运输单位不得将建筑垃圾交给个人或者未经市容环卫部门核准从事建筑垃圾运输的单位运输。
个人装饰、装修房屋产生的建筑垃圾，应当在装修垃圾管理责任人设置或者镇人民政府、街道办事处指定的地点堆放。
违反第一款规定的，责令限期改正，给予警告，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8f2932b79cb1_42 := inBand 1000000 10000000
theorem rule_8f2932b79cb1_42 (fen : Nat) :
    check_8f2932b79cb1_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8f2932b79cb1_42 999999, check_8f2932b79cb1_42 1000000, check_8f2932b79cb1_42 10000000, check_8f2932b79cb1_42 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第四十三条　运输建筑垃圾应当遵守下列规定：
（一）随车携带市容环卫和公安交通管理部门核发的相关许可文件；
（二）按照规定的时间和路线运输；
（三）采取密闭或者其他有效措施运送到指定场地处置；
（四）放大号牌必须清晰，不得关闭行驶、定位及装卸记录仪；
（五）不得遗洒、飘散建筑垃圾。
违反第一款第一项、第四项规定的，处以一千元以上五千元以下罚款。
违反第一款第二项、第三项、第五项规定的，责令改正、采取补救措施，处以二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶；造成路面污染的，责令经营者或者车辆驾驶人员立即清除。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8f2932b79cb1_43 := inBand 100000 500000
theorem rule_8f2932b79cb1_43 (fen : Nat) :
    check_8f2932b79cb1_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8f2932b79cb1_43 99999, check_8f2932b79cb1_43 100000, check_8f2932b79cb1_43 500000, check_8f2932b79cb1_43 500001) =
    (false, true, true, false) := by decide

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文
第二十八条　违反本条例第十八条第一款第一项规定，装修垃圾管理责任人未按照规范设置装修垃圾贮存设施、场所的，由环境卫生主管部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_9489090903e0_28 := inBand 50000 500000
theorem rule_9489090903e0_28 (fen : Nat) :
    check_9489090903e0_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9489090903e0_28 49999, check_9489090903e0_28 50000, check_9489090903e0_28 500000, check_9489090903e0_28 500001) =
    (false, true, true, false) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第十一条　禁止下列建筑装饰装修行为：
（一）损坏建（构）筑物原有节能设施或者无障碍设施；
（二）未经有关部门批准，改变建筑物使用功能、原外观设计；
（三）擅自拆除与消防安全有关的建筑设施、建筑构配件，或者擅自改变建筑物防火间距、耐火等级、防火分区、消防安全疏散条件等影响消防安全的行为；
（四）违反房屋使用安全管理规定进行装饰装修的行为。
禁止行为 · 「禁止下列建筑装饰装修行为：」
-/
def check_b363c780c26b_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b363c780c26b_11 (x1 x2 x3 x4 : Bool) :
    check_b363c780c26b_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b363c780c26b_11, and_assoc]
example : (check_b363c780c26b_11 false false false false, check_b363c780c26b_11 false false false true, check_b363c780c26b_11 true false false false) =
    (false, true, true) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第二十一条　申领施工许可证应当符合下列条件：
（一）施工场地已经具备施工条件；
（二）施工单位已经确定；
（三）施工图设计文件已按规定通过了审图机构审查；
（四）有保证工程质量和安全的具体措施；
（五）资金已经落实；
（六）大中型或者受保护的建筑物外立面装饰装修，已办理规划许可手续；
（七）法律、行政法规规定的其他条件。
住房和城乡建设部门应当自收到申请之日起七日内，作出许可或者不予许可的决定。予以许可的，向申请人颁发施工许可证；不予许可的，应当书面通知申请人并说明理由。
日数余量 · 「自收到申请之日起七日内」
-/
def check_b363c780c26b_21 := remaining .day 7
theorem rule_b363c780c26b_21 (used : Nat) :
    (∃ r : Int, check_b363c780c26b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b363c780c26b_21 .day 6, check_b363c780c26b_21 .day 7, check_b363c780c26b_21 .day 8, check_b363c780c26b_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第二十三条　建筑装饰装修工程竣工后，装修人应当依法组织竣工验收，并自验收合格之日起十五日内将竣工验收报告、室内环境质量验收报告和有关资料报住房和城乡建设部门备案。个人住宅和依法不需要竣工验收备案的装饰装修工程除外。
日数余量 · 「自验收合格之日起十五日内」
-/
def check_b363c780c26b_23 := remaining .day 15
theorem rule_b363c780c26b_23 (used : Nat) :
    (∃ r : Int, check_b363c780c26b_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b363c780c26b_23 .day 14, check_b363c780c26b_23 .day 15, check_b363c780c26b_23 .day 16, check_b363c780c26b_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第二十六条　物业服务企业在建筑装饰装修管理活动中，不得有下列行为：
（一）排斥装修企业或者装修作业人员进入本物业管理区域；
（二）排斥装修人购置的装饰装修产品进入本物业管理区域；
（三）违背装修人意愿直接或者间接提供各种与装修活动相关的有偿服务；
（四）违法收取各种费用。
禁止行为 · 「物业服务企业在建筑装饰装修管理活动中，不得有下列行为：」
-/
def check_b363c780c26b_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b363c780c26b_26 (x1 x2 x3 x4 : Bool) :
    check_b363c780c26b_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b363c780c26b_26, and_assoc]
example : (check_b363c780c26b_26 false false false false, check_b363c780c26b_26 false false false true, check_b363c780c26b_26 true false false false) =
    (false, true, true) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第三十条　违反本条例第十二条第二款规定，对已竣工交付使用的建筑物进行室内装修活动，未按照规定在限定的作业时间内进行，或者未采取有效措施避免、减轻噪声污染的，由公安机关说服教育、责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b363c780c26b_30 := inBand 20000 100000
theorem rule_b363c780c26b_30 (fen : Nat) :
    check_b363c780c26b_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b363c780c26b_30 19999, check_b363c780c26b_30 20000, check_b363c780c26b_30 100000, check_b363c780c26b_30 100001) =
    (false, true, true, false) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第三十一条　违反本条例第二十二条规定，公共建筑未经室内环境质量检测或者检测不合格投入使用的，由住房和城乡建设部门责令限期改正；逾期不改正的，对装修人处五万元以上二十万元以下的罚款；检测机构提供虚假检测报告的，责令改正，可以处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_b363c780c26b_31 := inBand 5000000 20000000
theorem rule_b363c780c26b_31 (fen : Nat) :
    check_b363c780c26b_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b363c780c26b_31 4999999, check_b363c780c26b_31 5000000, check_b363c780c26b_31 20000000, check_b363c780c26b_31 20000001) =
    (false, true, true, false) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第三十二条　违反本条例第二十六条规定的，由住房和城乡建设部门责令限期改正；逾期不改正的，处五千元以上二万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_b363c780c26b_32 := inBand 500000 2000000
theorem rule_b363c780c26b_32 (fen : Nat) :
    check_b363c780c26b_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b363c780c26b_32 499999, check_b363c780c26b_32 500000, check_b363c780c26b_32 2000000, check_b363c780c26b_32 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第三十三条　违反本条例第二十八条第二款规定，房地产开发企业交付统一进行装饰装修的商品房时，未向买受人提供装饰装修工程竣工图、室内空气质量抽样检测报告或者包含装饰装修内容的质量保证书、使用说明书的，由住房和城乡建设部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_b363c780c26b_33 := inBand 1000000 3000000
theorem rule_b363c780c26b_33 (fen : Nat) :
    check_b363c780c26b_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b363c780c26b_33 999999, check_b363c780c26b_33 1000000, check_b363c780c26b_33 3000000, check_b363c780c26b_33 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文
第二十五条　经营快递业务的企业及其分支机构开办快递末端服务网点的，应当自开办之日起二十日内向邮政管理部门备案。快递末端服务网点经营多个快递品牌的，由各经营快递业务的企业及其分支机构分别备案。
开办快递末端服务网点的企业及其分支机构撤销快递末端服务网点或者快递末端服务网点的备案信息发生变化的，应当按照规定向备案机关撤销、变更备案，并及时妥善处理收寄的快件。
日数余量 · 「自开办之日起二十日内」
-/
def check_6d93102ff9e3_25 := remaining .day 20
theorem rule_6d93102ff9e3_25 (used : Nat) :
    (∃ r : Int, check_6d93102ff9e3_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6d93102ff9e3_25 .day 19, check_6d93102ff9e3_25 .day 20, check_6d93102ff9e3_25 .day 21, check_6d93102ff9e3_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文
第四十八条　经营快递业务的企业违反本条例第二十八条第一款第五项规定，以抛扔、踩踏等方式暴力分拣快件造成快件损毁的，由邮政管理部门予以通报批评，可以处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_6d93102ff9e3_48 := inBand 300000 1000000
theorem rule_6d93102ff9e3_48 (fen : Nat) :
    check_6d93102ff9e3_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_6d93102ff9e3_48 299999, check_6d93102ff9e3_48 300000, check_6d93102ff9e3_48 1000000, check_6d93102ff9e3_48 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文
第四十九条　经营快递业务的企业违反本条例第二十九条第二款规定，未经收件人同意擅自将快件投递到快递末端服务网点、设施或者代为确认收到快件的，收件人投诉后，未在规定期限内予以处理的，由邮政管理部门予以通报批评，可以处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_6d93102ff9e3_49 := inBand 300000 1000000
theorem rule_6d93102ff9e3_49 (fen : Nat) :
    check_6d93102ff9e3_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_6d93102ff9e3_49 299999, check_6d93102ff9e3_49 300000, check_6d93102ff9e3_49 1000000, check_6d93102ff9e3_49 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文
第五十一条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_6d93102ff9e3_51 := reached 20231201
theorem rule_6d93102ff9e3_51 (d : Nat) (h : check_6d93102ff9e3_51 d) (later : Nat) (le : d ≤ later) :
    check_6d93102ff9e3_51 later := reached_later h le
example : ¬ check_6d93102ff9e3_51 20231130 ∧ check_6d93102ff9e3_51 20231201 := by
  unfold check_6d93102ff9e3_51 reached
  decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第十五条　禁止下列危害或者可能危害房屋使用安全的行为：
（一）拆改房屋主要承重构件、抗震措施、防火措施；
（二）超过设计标准增大荷载；
（三）在建成房屋下开挖、扩建地下室，或者降低底层室内标高；
（四）未采取安全保障措施，紧邻或者穿越房屋基础进行深基坑、地下工程等施工；
（五）在梁、柱等主要承重构件上增开孔洞；
（六）损坏或者擅自占用、改建房屋共有部分；
（七）存放易燃、易爆、剧毒、放射性物质或者超负重等违反安全规定的物品；
（八）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列危害或者可能危害房屋使用安全的行为：」
-/
def check_63d14417e4a3_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_63d14417e4a3_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_63d14417e4a3_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_63d14417e4a3_15, and_assoc]
example : (check_63d14417e4a3_15 false false false false false false false false, check_63d14417e4a3_15 false false false false false false false true, check_63d14417e4a3_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第三十条　房屋安全鉴定单位进行鉴定时，应当有两名以上鉴定人员参加，鉴定的程序、方法和鉴定报告应当符合国家、行业、地方相关标准和规范。
房屋安全鉴定单位应当在合同约定的时间内出具鉴定报告，没有约定或者约定不明确的，应当在接受委托之日起二十日内向委托人出具鉴定报告。鉴定报告应当明确房屋的安全状况，对危险房屋提出治理意见。
房屋安全鉴定报告应当报县（市）、区房屋安全行政主管部门备案；对鉴定为危险房屋的，应当在作出鉴定报告后24小时内备案并书面通知委托人。
日数余量 · 「二十日内」
-/
def check_63d14417e4a3_30 := remaining .day 20
theorem rule_63d14417e4a3_30 (used : Nat) :
    (∃ r : Int, check_63d14417e4a3_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_63d14417e4a3_30 .day 19, check_63d14417e4a3_30 .day 20, check_63d14417e4a3_30 .day 21, check_63d14417e4a3_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第四十三条　房屋使用安全责任人、装饰装修企业违反本条例第十五条第一项、第二项、第三项、第五项、第八项规定，实施危害或者可能危害房屋使用安全行为的，由房屋安全行政主管部门责令限期改正，恢复原状，对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款；情节严重的，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款。
施工单位违反本条例第十五条第四项规定，未采取安全保障措施，紧邻或者穿越房屋基础进行深基坑、地下工程等施工的，由建设行政主管部门责令停止违法行为，采取措施排除危害，处一万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_63d14417e4a3_43 := inBand 200000 1000000
theorem rule_63d14417e4a3_43 (fen : Nat) :
    check_63d14417e4a3_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_63d14417e4a3_43 199999, check_63d14417e4a3_43 200000, check_63d14417e4a3_43 1000000, check_63d14417e4a3_43 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第四十四条　违反本条例第十六条规定，未办理房屋结构变动安全许可的，由房屋安全行政主管部门责令停止违法行为，恢复原状；拒不停止违法行为，恢复原状的，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_63d14417e4a3_44 := inBand 1000000 5000000
theorem rule_63d14417e4a3_44 (fen : Nat) :
    check_63d14417e4a3_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_63d14417e4a3_44 999999, check_63d14417e4a3_44 1000000, check_63d14417e4a3_44 5000000, check_63d14417e4a3_44 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第四十五条　建设单位违反本条例第二十八条规定，未采取安全防护措施或者拒不委托鉴定的，由房屋安全行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款；造成严重后果的，处十万元以上二十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_63d14417e4a3_45 := inBand 1000000 10000000
theorem rule_63d14417e4a3_45 (fen : Nat) :
    check_63d14417e4a3_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_63d14417e4a3_45 999999, check_63d14417e4a3_45 1000000, check_63d14417e4a3_45 10000000, check_63d14417e4a3_45 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第四十七条　违反本条例第三十三条规定，拒绝或者拖延履行危险房屋治理责任的，由房屋安全行政主管部门责令限期治理；逾期仍不治理的，对单位处三万元以上十万元以下罚款，对个人处五千元以上三万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_63d14417e4a3_47 := inBand 3000000 10000000
theorem rule_63d14417e4a3_47 (fen : Nat) :
    check_63d14417e4a3_47 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_63d14417e4a3_47 2999999, check_63d14417e4a3_47 3000000, check_63d14417e4a3_47 10000000, check_63d14417e4a3_47 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第四十八条　单位或者个人违反本条例第四十一条规定，阻挠实施危险房屋应急处置措施的，由房屋安全行政主管部门责令改正，对单位处三万元以上十万元以下罚款，对个人处五千元以上三万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_63d14417e4a3_48 := inBand 3000000 10000000
theorem rule_63d14417e4a3_48 (fen : Nat) :
    check_63d14417e4a3_48 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_63d14417e4a3_48 2999999, check_63d14417e4a3_48 3000000, check_63d14417e4a3_48 10000000, check_63d14417e4a3_48 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第四十二条　违反本条例第十三条第六项规定，工程建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房和城乡建设等主管部门根据职责分工，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_daf7360b461e_42 := inBand 1000000 10000000
theorem rule_daf7360b461e_42 (fen : Nat) :
    check_daf7360b461e_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_daf7360b461e_42 999999, check_daf7360b461e_42 1000000, check_daf7360b461e_42 10000000, check_daf7360b461e_42 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第四十三条　工程施工单位有下列行为之一的，由住房和城乡建设等主管部门根据职责分工，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）违反本条例第十四条第一款第二项规定，未制定扬尘污染防治方案的；
（二）违反本条例第十六条、第十八条规定，未采取扬尘污染防治措施的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_daf7360b461e_43 := inBand 1000000 10000000
theorem rule_daf7360b461e_43 (fen : Nat) :
    check_daf7360b461e_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_daf7360b461e_43 999999, check_daf7360b461e_43 1000000, check_daf7360b461e_43 10000000, check_daf7360b461e_43 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第四十四条　有下列行为之一，由住房和城乡建设等主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，责令停工整治：
（一）房屋建筑及其附属设施建设工程施工单位违反本条例第十七条第一项、第二项规定，未采取相应扬尘污染防治措施的；
（二）城市道路、桥梁、管线、水利（务）等工程施工单位违反本条例第十九条第一项、第二项、第三项、第五项规定，未采取相应扬尘污染防治措施的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_daf7360b461e_44 := inBand 200000 2000000
theorem rule_daf7360b461e_44 (fen : Nat) :
    check_daf7360b461e_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_daf7360b461e_44 199999, check_daf7360b461e_44 200000, check_daf7360b461e_44 2000000, check_daf7360b461e_44 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第四十五条　违反本条例第二十条规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由城市管理、交通运输等主管部门根据各自职责，责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_daf7360b461e_45 := inBand 200000 2000000
theorem rule_daf7360b461e_45 (fen : Nat) :
    check_daf7360b461e_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_daf7360b461e_45 199999, check_daf7360b461e_45 200000, check_daf7360b461e_45 2000000, check_daf7360b461e_45 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第四十六条　违反本条例第二十一条第二项、第三项、第四项规定，未采取扬尘污染防治措施的，由生态环境等主管部门根据职责分工，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_daf7360b461e_46 := inBand 1000000 10000000
theorem rule_daf7360b461e_46 (fen : Nat) :
    check_daf7360b461e_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_daf7360b461e_46 999999, check_daf7360b461e_46 1000000, check_daf7360b461e_46 10000000, check_daf7360b461e_46 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第四十七条　违反本条例第二十二条规定，未采取有效扬尘污染防治措施的，由自然资源和规划部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_daf7360b461e_47 := inBand 1000000 10000000
theorem rule_daf7360b461e_47 (fen : Nat) :
    check_daf7360b461e_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_daf7360b461e_47 999999, check_daf7360b461e_47 1000000, check_daf7360b461e_47 10000000, check_daf7360b461e_47 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第四十九条　违反本条例第三十二条第二款规定，拒不执行停止工地土石方作业或者建（构）筑物拆除施工等重污染天气应对措施的，由住房和城乡建设等主管部门根据职责分工，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_daf7360b461e_49 := inBand 1000000 10000000
theorem rule_daf7360b461e_49 (fen : Nat) :
    check_daf7360b461e_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_daf7360b461e_49 999999, check_daf7360b461e_49 1000000, check_daf7360b461e_49 10000000, check_daf7360b461e_49 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第五十条　违反本条例第三十三条规定，未按照规定安装、使用扬尘自动监测监控设备或者未按照规定联网的，由有关监督管理部门根据职责分工，责令改正，处二万元以上二十万元以下罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_daf7360b461e_50 := inBand 2000000 20000000
theorem rule_daf7360b461e_50 (fen : Nat) :
    check_daf7360b461e_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_daf7360b461e_50 1999999, check_daf7360b461e_50 2000000, check_daf7360b461e_50 20000000, check_daf7360b461e_50 20000001) =
    (false, true, true, false) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第三十二条　禁止下列危及排水与污水处理设施安全的行为：
（一）向排水设施排放腐蚀性、放射性、易燃易爆等有毒有害物质和气体；
（二）向排水设施内倾倒垃圾、渣土、油脂、污泥等易堵塞物；
（三）损毁、占压、拆卸、移动、填埋或者穿凿排水设施；
（四）向公共排水设施加压排放污水；
（五）擅自在排水与污水处理设施保护范围内取土、挖掘、砍伐、立杆、爆破、打桩、埋设管道；
（六）在雨水行泄通道内设障；
（七）其他危及排水与污水处理设施安全的行为。
禁止行为 · 「禁止下列危及排水与污水处理设施安全的行为：」
-/
def check_a5a38bfea25f_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a5a38bfea25f_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a5a38bfea25f_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a5a38bfea25f_32, and_assoc]
example : (check_a5a38bfea25f_32 false false false false false false false, check_a5a38bfea25f_32 false false false false false false true, check_a5a38bfea25f_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第三十六条　违反本条例第十一条第二款规定，擅自从事填沟造地和非因防洪需要的河道硬化、截弯取直等影响排水功能的行为的，由排水行政主管部门责令停止违法行为，限期恢复原状，处二万元以上二十万元以下罚款；逾期未恢复原状的，代为恢复原状，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_a5a38bfea25f_36 := inBand 2000000 20000000
theorem rule_a5a38bfea25f_36 (fen : Nat) :
    check_a5a38bfea25f_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a5a38bfea25f_36 1999999, check_a5a38bfea25f_36 2000000, check_a5a38bfea25f_36 20000000, check_a5a38bfea25f_36 20000001) =
    (false, true, true, false) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第三十七条　违反本条例第十四条第一款规定，建设单位未在六个月内，将排水设施竣工验收资料报送城建档案管理机构的，由自然资源和规划部门责令限期补报，逾期不补报的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a5a38bfea25f_37 := inBand 1000000 5000000
theorem rule_a5a38bfea25f_37 (fen : Nat) :
    check_a5a38bfea25f_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a5a38bfea25f_37 999999, check_a5a38bfea25f_37 1000000, check_a5a38bfea25f_37 5000000, check_a5a38bfea25f_37 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第三十八条　违反本条例第二十条第一款、第三十四条规定，未在接入公共排水设施点前井口处设置标识的或者在非排水功能的井口使用标有雨水功能或者污水功能的排水井盖的，由排水行政主管部门责令限期改正，逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_a5a38bfea25f_38 := inBand 50000 200000
theorem rule_a5a38bfea25f_38 (fen : Nat) :
    check_a5a38bfea25f_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a5a38bfea25f_38 49999, check_a5a38bfea25f_38 50000, check_a5a38bfea25f_38 200000, check_a5a38bfea25f_38 200001) =
    (false, true, true, false) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第三十九条　违反本条例第二十九条规定，排水设施养护维修单位有下列情形之一的，由排水行政主管部门责令限期改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未按照国家规定履行巡查、维修和养护责任的；
（二）发现排水设施异常情况，未及时采取警示、围蔽、疏通、维修、导流等处理措施的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a5a38bfea25f_39 := inBand 10000000 50000000
theorem rule_a5a38bfea25f_39 (fen : Nat) :
    check_a5a38bfea25f_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a5a38bfea25f_39 9999999, check_a5a38bfea25f_39 10000000, check_a5a38bfea25f_39 50000000, check_a5a38bfea25f_39 50000001) =
    (false, true, true, false) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第四十条　违反本条例第三十二条规定，危及排水设施安全的，由排水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_a5a38bfea25f_40 := inBand 10000000 30000000
theorem rule_a5a38bfea25f_40 (fen : Nat) :
    check_a5a38bfea25f_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_a5a38bfea25f_40 9999999, check_a5a38bfea25f_40 10000000, check_a5a38bfea25f_40 30000000, check_a5a38bfea25f_40 30000001) =
    (false, true, true, false) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第四十一条　违反本条例第三十三条规定，建设单位、施工单位混接雨水、污水管网的，由排水行政主管部门责令改正，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a5a38bfea25f_41 := inBand 5000000 10000000
theorem rule_a5a38bfea25f_41 (fen : Nat) :
    check_a5a38bfea25f_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a5a38bfea25f_41 4999999, check_a5a38bfea25f_41 5000000, check_a5a38bfea25f_41 10000000, check_a5a38bfea25f_41 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文
第五十三条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_bbd1aecc70a7_53 := reached 20260701
theorem rule_bbd1aecc70a7_53 (d : Nat) (h : check_bbd1aecc70a7_53 d) (later : Nat) (le : d ≤ later) :
    check_bbd1aecc70a7_53 later := reached_later h le
example : ¬ check_bbd1aecc70a7_53 20260630 ∧ check_bbd1aecc70a7_53 20260701 := by
  unfold check_bbd1aecc70a7_53 reached
  decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第五十条　市、县（市）、区人民政府应当设立或者指定统一的旅游投诉受理机构，并公布投诉电话、网站等。
旅游主管部门收到旅游者投诉后，属于本部门处理的，应当在三十个工作日内作出处理决定；属于其他部门处理的，应当在五个工作日内转交有关部门处理，并告知投诉者。
旅游主管部门和公安、交通运输、市场监督管理、卫生健康、发展和改革等有关部门，可以在旅游旺季旅游者密集的景区、景点现场受理和解决旅游投诉。对于违法事实清楚、证据确凿充分的旅游经营违法行为，应当依法及时作出处理决定。
工作日数余量 · 「三十个工作日内」
-/
def check_fd78f67ece92_50 := remaining .workday 30
theorem rule_fd78f67ece92_50 (used : Nat) :
    (∃ r : Int, check_fd78f67ece92_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_fd78f67ece92_50 .workday 29, check_fd78f67ece92_50 .workday 30, check_fd78f67ece92_50 .workday 31, check_fd78f67ece92_50 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第五十一条　违反本条例第二十七条规定，未取得旅行社经营许可从事旅行社业务的，由旅游主管部门或者市场监督管理部门责令改正，没收违法所得，并处二万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_fd78f67ece92_51 := inBand 2000000 10000000
theorem rule_fd78f67ece92_51 (fen : Nat) :
    check_fd78f67ece92_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fd78f67ece92_51 1999999, check_fd78f67ece92_51 2000000, check_fd78f67ece92_51 10000000, check_fd78f67ece92_51 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第五十二条　有以下情形之一的，由旅游主管部门或者市场监督管理部门责令改正，没收违法所得，违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；违法所得不足十万元或者没有违法所得的，并处十万元以上五十万元以下罚款：
（一）违反本条例第二十八条第一款规定，分社的经营范围超出设立分社的旅行社的经营范围的；
（二）违反本条例第二十八条第二款规定，旅行社服务网点从事招徕、咨询以外的活动的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_fd78f67ece92_52 := inBand 10000000 50000000
theorem rule_fd78f67ece92_52 (fen : Nat) :
    check_fd78f67ece92_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_fd78f67ece92_52 9999999, check_fd78f67ece92_52 10000000, check_fd78f67ece92_52 50000000, check_fd78f67ece92_52 50000001) =
    (false, true, true, false) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第五十三条　旅行社有下列行为之一的，由旅游主管部门或者市场监督管理部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款：
（一）违反本条例第二十九条第一款规定，发布虚假、模糊旅游信息，误导旅游者的；
（二）违反本条例第四十二条规定，选择未取得相应客运经营资格的单位或者个人承担旅游运输的；
（三）违反本条例第四十三条规定，将旅游客运业务交给不符合要求的车辆或者船舶承担旅游运输的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_fd78f67ece92_53 := inBand 500000 5000000
theorem rule_fd78f67ece92_53 (fen : Nat) :
    check_fd78f67ece92_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fd78f67ece92_53 499999, check_fd78f67ece92_53 500000, check_fd78f67ece92_53 5000000, check_fd78f67ece92_53 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第五十四条　违反本条例第二十九条第二款规定，以不合理低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益的，由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处五万元以上三十万元以下罚款；违法所得三十万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，没收违法所得，处五千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_fd78f67ece92_54 := inBand 5000000 30000000
theorem rule_fd78f67ece92_54 (fen : Nat) :
    check_fd78f67ece92_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_fd78f67ece92_54 4999999, check_fd78f67ece92_54 5000000, check_fd78f67ece92_54 30000000, check_fd78f67ece92_54 30000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
