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

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第七十五条　违反本条例第二十六条第一款规定，新建项目配套建设自备燃煤电站的，由生态环境主管部门责令停止违法行为，处五万元以上二十万元以下罚款，并报经有批准权的人民政府批准，责令关闭或者限期拆除。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_30fd59594ff7_75 := inBand 5000000 20000000
theorem rule_30fd59594ff7_75 (fen : Nat) :
    check_30fd59594ff7_75 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_30fd59594ff7_75 4999999, check_30fd59594ff7_75 5000000, check_30fd59594ff7_75 20000000, check_30fd59594ff7_75 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第七十六条　有下列行为之一的，由生态环境主管部门没收相关设施并组织拆除，处二万元以上二十万元以下罚款：
（一）违反本条例第二十八条第二款规定，在燃气管网和集中供热管网覆盖范围内，新建、扩建燃用煤炭、重油、渣油的设施；
（二）违反本条例第二十九条第二款规定，在高污染燃料禁燃区内新建、扩建燃用高污染燃料设施，或者在规定的期限届满后，继续燃用高污染燃料。
任一情形 · 「有下列行为之一的，由生态环境主管部门没收相关设施并组织拆除，处二万元以上二十万元以下罚款：」
-/
def check_30fd59594ff7_76 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_30fd59594ff7_76 (x1 x2 : Bool) :
    check_30fd59594ff7_76 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_30fd59594ff7_76]
example : (check_30fd59594ff7_76 false false, check_30fd59594ff7_76 false true, check_30fd59594ff7_76 true false) =
    (false, true, true) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第七十七条　违反本条例第三十条第一款规定，在城市建成区新建除热电联产以外的燃煤锅炉，或者在其他地区新建每小时十蒸吨及以下的燃煤锅炉的，由生态环境主管部门没收相关设施并组织拆除，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_30fd59594ff7_77 := inBand 2000000 10000000
theorem rule_30fd59594ff7_77 (fen : Nat) :
    check_30fd59594ff7_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_30fd59594ff7_77 1999999, check_30fd59594ff7_77 2000000, check_30fd59594ff7_77 10000000, check_30fd59594ff7_77 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第八十条　违反本条例第三十九条第一款规定，储油库、加油站、油罐车等擅自拆除、闲置、更改油气回收装置的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_30fd59594ff7_80 := inBand 2000000 20000000
theorem rule_30fd59594ff7_80 (fen : Nat) :
    check_30fd59594ff7_80 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_30fd59594ff7_80 1999999, check_30fd59594ff7_80 2000000, check_30fd59594ff7_80 20000000, check_30fd59594ff7_80 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第八十二条　有下列行为之一的，由生态环境、住房城乡建设、交通运输、水行政等部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）违反本条例第四十九条规定，未采取扬尘防治措施；
（二）违反本条例第五十条第二款规定，未制定扬尘污染防治方案或者未按照方案采取防尘降尘措施；
（三）违反本条例第五十一条第一款规定，拆除房屋或者其他建（构）筑物时未设置围挡、采取持续加压喷淋等措施，或者未在爆破作业区外围洒水喷湿；
（四）违反本条例第五十一条第二款规定，不停止房屋或者其他建（构）筑物爆破或者拆除作业；
（五）违反本条例第五十一条第三款规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_30fd59594ff7_82 := inBand 1000000 10000000
theorem rule_30fd59594ff7_82 (fen : Nat) :
    check_30fd59594ff7_82 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_30fd59594ff7_82 999999, check_30fd59594ff7_82 1000000, check_30fd59594ff7_82 10000000, check_30fd59594ff7_82 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第八十三条　违反本条例第六十条规定，在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质，或者在其他区域露天焚烧上述物质的，由生态环境主管部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_30fd59594ff7_83 := inBand 1000000 10000000
theorem rule_30fd59594ff7_83 (fen : Nat) :
    check_30fd59594ff7_83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_30fd59594ff7_83 999999, check_30fd59594ff7_83 1000000, check_30fd59594ff7_83 10000000, check_30fd59594ff7_83 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文
第四十五条　太湖流域二级保护区禁止下列行为：
（一）新建、扩建化工、医药生产项目；
（二）新建、扩建污水集中处理设施排污口以外的排污口；
（三）扩大水产养殖规模；
（四）法律、法规禁止的其他行为。
禁止行为 · 「太湖流域二级保护区禁止下列行为：」
-/
def check_f5c26ac4078e_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f5c26ac4078e_45 (x1 x2 x3 x4 : Bool) :
    check_f5c26ac4078e_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f5c26ac4078e_45, and_assoc]
example : (check_f5c26ac4078e_45 false false false false, check_f5c26ac4078e_45 false false false true, check_f5c26ac4078e_45 true false false false) =
    (false, true, true) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文
第五十六条　违反本条例第二十四条第一款规定，未按照国家有关规定设置排污口或者私设排污口的，由生态环境主管部门责令限期拆除，处二万元以上十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下罚款；情节严重的，可以责令停产整治。
违反本条例第二十四条第二款规定，不按照申报时间排放污染物的，由生态环境主管部门处一万元以上十万元以下罚款；情节严重的，责令停产整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f5c26ac4078e_56 := inBand 2000000 10000000
theorem rule_f5c26ac4078e_56 (fen : Nat) :
    check_f5c26ac4078e_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f5c26ac4078e_56 1999999, check_f5c26ac4078e_56 2000000, check_f5c26ac4078e_56 10000000, check_f5c26ac4078e_56 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文
第五十八条　违反本条例第二十八条第一款规定，重点排污单位及城镇污水集中处理设施运营单位未按照规定安装水污染物排放自动监测设备，未按照规定与生态环境主管部门的监控设备联网，或者未保证监测设备正常运行的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_f5c26ac4078e_58 := inBand 2000000 20000000
theorem rule_f5c26ac4078e_58 (fen : Nat) :
    check_f5c26ac4078e_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_f5c26ac4078e_58 1999999, check_f5c26ac4078e_58 2000000, check_f5c26ac4078e_58 20000000, check_f5c26ac4078e_58 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文
第五十九条　违反本条例第三十条规定，污染防治设施的设计、施工单位为排污单位设计、建设不符合环境影响评价文件及审批意见要求的排污口、排污通道的，由生态环境主管部门责令改正违法行为，并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_f5c26ac4078e_59 := inBand 5000000 50000000
theorem rule_f5c26ac4078e_59 (fen : Nat) :
    check_f5c26ac4078e_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f5c26ac4078e_59 4999999, check_f5c26ac4078e_59 5000000, check_f5c26ac4078e_59 50000000, check_f5c26ac4078e_59 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文
第六十条　违反本条例第四十一条第三款规定，在太湖流域水上运输剧毒化学品和国家规定禁止通过内河运输的其他危险化学品，或者运输剧毒化学品和其他危险化学品的船舶进入太湖湖体的，由交通运输部门或者海事管理机构责令改正，没收违法所得，并处二十万元以上二百万元以下罚款，对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；情节严重的，责令停业整顿，或者吊销相关许可证。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_f5c26ac4078e_60 := inBand 20000000 200000000
theorem rule_f5c26ac4078e_60 (fen : Nat) :
    check_f5c26ac4078e_60 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_f5c26ac4078e_60 19999999, check_f5c26ac4078e_60 20000000, check_f5c26ac4078e_60 200000000, check_f5c26ac4078e_60 200000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文
第三十三条　违反本条例规定，有下列行为之一的，由市、县管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处以五十万元以上一百万元以下的罚款：
（一）在太湖风景名胜区内进行开山、采石、开矿、填湖等破坏景观、植被、地形地貌活动的；
（二）在太湖风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品设施或者堆放、弃置、处理废渣、尾矿、油料、含病原体污染物以及其他有毒有害物质的；
（三）在核心景区内建设宾馆、招待所、培训中心、疗养院、商业用房、住宅、餐厅以及与太湖风景名胜资源保护无关的其他建筑物的。
县级以上地方人民政府及其有关部门批准实施前款规定的行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_7cb34833cf75_33 := inBand 50000000 100000000
theorem rule_7cb34833cf75_33 (fen : Nat) :
    check_7cb34833cf75_33 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_7cb34833cf75_33 49999999, check_7cb34833cf75_33 50000000, check_7cb34833cf75_33 100000000, check_7cb34833cf75_33 100000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文
第三十五条　违反本条例规定，在太湖风景名胜区内从事法律、行政法规禁止范围以外的建设活动，未经省或者市、县管理机构审核的，由省或者市、县管理机构责令停止建设、限期拆除，对个人处以二万元以上五万元以下的罚款，对单位处以二十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_7cb34833cf75_35 := inBand 2000000 5000000
theorem rule_7cb34833cf75_35 (fen : Nat) :
    check_7cb34833cf75_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_7cb34833cf75_35 1999999, check_7cb34833cf75_35 2000000, check_7cb34833cf75_35 5000000, check_7cb34833cf75_35 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文
第三十八条　违反本条例规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由市、县管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处以二万元以上十万元以下的罚款；逾期未恢复原状或者采取有效措施的，责令停止施工。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_7cb34833cf75_38 := inBand 2000000 10000000
theorem rule_7cb34833cf75_38 (fen : Nat) :
    check_7cb34833cf75_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7cb34833cf75_38 1999999, check_7cb34833cf75_38 2000000, check_7cb34833cf75_38 10000000, check_7cb34833cf75_38 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文
第四十条　本条例自2007年6月1日起施行。
施行日 · 「本条例自2007年6月1日起施行。」
-/
def check_7cb34833cf75_40 := reached 20070601
theorem rule_7cb34833cf75_40 (d : Nat) (h : check_7cb34833cf75_40 d) (later : Nat) (le : d ≤ later) :
    check_7cb34833cf75_40 later := reached_later h le
example : ¬ check_7cb34833cf75_40 20070531 ∧ check_7cb34833cf75_40 20070601 := by
  unfold check_7cb34833cf75_40 reached
  decide

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文
第十条　符合本条例规定，行为人有下列行为之一，且表现突出的，应当确认为见义勇为人员：
（一）同危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为作斗争的；
（二）同侵害国家、集体财产或者他人的人身、财产安全的违法犯罪行为作斗争的；
（三）协助追捕犯罪嫌疑人、被告人、罪犯或者协助侦破重大刑事案件的；
（四）抢险、救灾、救人的；
（五）其他属于见义勇为的行为。
任一情形 · 「符合本条例规定，行为人有下列行为之一，且表现突出的，应当确认为见义勇为人员：」
-/
def check_2e4bcff4c1f2_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2e4bcff4c1f2_10 (x1 x2 x3 x4 x5 : Bool) :
    check_2e4bcff4c1f2_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2e4bcff4c1f2_10, and_assoc]
example : (check_2e4bcff4c1f2_10 false false false false false, check_2e4bcff4c1f2_10 false false false false true, check_2e4bcff4c1f2_10 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文
第六十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_d09616cdb5f5_65 := reached 20251001
theorem rule_d09616cdb5f5_65 (d : Nat) (h : check_d09616cdb5f5_65 d) (later : Nat) (le : d ≤ later) :
    check_d09616cdb5f5_65 later := reached_later h le
example : ¬ check_d09616cdb5f5_65 20250930 ∧ check_d09616cdb5f5_65 20251001 := by
  unfold check_d09616cdb5f5_65 reached
  decide

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文
第四十三条　行政机关违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）下达升学指标的；
（二）以升学率或者考试成绩为标准对学校进行排名的；
（三）未定期公布本地区学生体质健康状况监测结果的；
（四）有其他违反本条例行为的。
任一情形 · 「行政机关违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_13606added3b_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_13606added3b_43 (x1 x2 x3 x4 : Bool) :
    check_13606added3b_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_13606added3b_43, and_assoc]
example : (check_13606added3b_43 false false false false, check_13606added3b_43 false false false true, check_13606added3b_43 true false false false) =
    (false, true, true) := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第六十九条　生产经营单位违反本条例第十六条第一款、第二款、第十八条规定，未按照规定设置安全生产管理机构或者配备安全生产管理人员、注册安全工程师的，责令限期改正，处一万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_003a0d56f5bc_69 := inBand 1000000 10000000
theorem rule_003a0d56f5bc_69 (fen : Nat) :
    check_003a0d56f5bc_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_003a0d56f5bc_69 999999, check_003a0d56f5bc_69 1000000, check_003a0d56f5bc_69 10000000, check_003a0d56f5bc_69 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第七十条　生产经营单位的安全生产管理人员违反本条例第十七条规定，未履行安全生产职责的，责令限期改正，处一万元以上三万元以下的罚款；导致发生生产安全事故的，暂停或者吊销其与安全生产有关的资格，并处上一年年收入百分之二十以上百分之五十以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_003a0d56f5bc_70 := inBand 1000000 3000000
theorem rule_003a0d56f5bc_70 (fen : Nat) :
    check_003a0d56f5bc_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_003a0d56f5bc_70 999999, check_003a0d56f5bc_70 1000000, check_003a0d56f5bc_70 3000000, check_003a0d56f5bc_70 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第七十一条　生产经营单位违反本条例第二十一条第一款规定，未对有关从业人员进行安全生产教育和培训的，责令限期改正，处一万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_003a0d56f5bc_71 := inBand 1000000 10000000
theorem rule_003a0d56f5bc_71 (fen : Nat) :
    check_003a0d56f5bc_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_003a0d56f5bc_71 999999, check_003a0d56f5bc_71 1000000, check_003a0d56f5bc_71 10000000, check_003a0d56f5bc_71 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第七十二条　矿山、金属冶炼、建筑施工、船舶修造、船舶拆解、运输单位和危险物品的生产、经营、储存、装卸单位违反本条例第二十二条第一款、第二款规定，主要负责人或者安全生产管理人员未按照规定经考核合格或者未按照规定参加安全生产知识再培训的，责令限期改正，处一万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_003a0d56f5bc_72 := inBand 1000000 10000000
theorem rule_003a0d56f5bc_72 (fen : Nat) :
    check_003a0d56f5bc_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_003a0d56f5bc_72 999999, check_003a0d56f5bc_72 1000000, check_003a0d56f5bc_72 10000000, check_003a0d56f5bc_72 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第七十三条　生产经营单位违反本条例第二十六条规定，有下列情形之一的，责令限期改正，处一万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
（一）未组织对安全风险进行辨识评估，确定安全风险等级的；
（二）对安全风险未逐项制定管控措施，编制安全风险管控清单的；
（三）未按照安全风险等级实施分级管控的；
（四）未对重大安全风险制定专项管控方案的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_003a0d56f5bc_73 := inBand 1000000 10000000
theorem rule_003a0d56f5bc_73 (fen : Nat) :
    check_003a0d56f5bc_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_003a0d56f5bc_73 999999, check_003a0d56f5bc_73 1000000, check_003a0d56f5bc_73 10000000, check_003a0d56f5bc_73 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第七十四条　生产经营单位违反本条例第三十条第一款规定，将生产经营项目、场所、设备发包或者出租，未履行相关安全生产职责的，责令限期改正，处五千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一千元以上一万元以下的罚款；逾期未改正的，责令停产停业整顿。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_003a0d56f5bc_74 := inBand 500000 5000000
theorem rule_003a0d56f5bc_74 (fen : Nat) :
    check_003a0d56f5bc_74 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_003a0d56f5bc_74 499999, check_003a0d56f5bc_74 500000, check_003a0d56f5bc_74 5000000, check_003a0d56f5bc_74 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文
第十八条　宗教活动场所应当成立管理组织，其成员由宗教教职人员或者符合本宗教规定的主持宗教活动的其他人员和所在地信教公民代表等组成。管理组织成立及成员变更情况应当在组织成立或者成员变更之日起三十日内报该场所的登记管理机关备案。管理组织实行任期制，每届任期不超过五年。
管理组织实行民主管理，履行以下职责：
（一）宣传贯彻宪法、法律、法规、规章和国家宗教工作政策，团结和教育信教公民；
（二）制定本场所人员、教务、财务、资产、会计、治安、消防、文物保护、卫生防疫等管理制度；
（三）安排宗教活动；
（四）教育、培养和管理本场所宗教教职人员和其他人员；
（五）管理本场所财产，向信教公民公布收支等情况；
（六）对经常参加本场所宗教活动的信教公民进行登记；
（七）维护信教公民合法权益，接受信教公民的监督；
（八）依法管理本场所的其他事务。
管理组织应当按照规定向所在地县（市、区）宗教事务部门提交年度工作情况、财务收支报告。
日数余量 · 「三十日内」
-/
def check_35d9f85b351c_18 := remaining .day 30
theorem rule_35d9f85b351c_18 (used : Nat) :
    (∃ r : Int, check_35d9f85b351c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35d9f85b351c_18 .day 29, check_35d9f85b351c_18 .day 30, check_35d9f85b351c_18 .day 31, check_35d9f85b351c_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文
第三十一条　宗教活动场所内宗教教职人员发生变动的，应当在发生变动之日起三十日内报告所在地宗教团体和县（市、区）宗教事务部门。宗教活动场所接收外省宗教教职人员的，还需经该场所所在地宗教团体同意，并报宗教事务部门备案。
宗教教职人员担任或者离任宗教活动场所主要教职，经所在地宗教团体同意后，由宗教活动场所报宗教事务部门备案。
宗教教职人员一般只能担任一个宗教活动场所的主要教职。特殊情况下，需要兼任另外一个宗教活动场所的主要教职的，应当由该宗教活动场所征得所在地宗教团体同意后，报宗教事务部门备案。
日数余量 · 「三十日内」
-/
def check_35d9f85b351c_31 := remaining .day 30
theorem rule_35d9f85b351c_31 (used : Nat) :
    (∃ r : Int, check_35d9f85b351c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35d9f85b351c_31 .day 29, check_35d9f85b351c_31 .day 30, check_35d9f85b351c_31 .day 31, check_35d9f85b351c_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文
第三十二条　宗教教职人员有下列情形之一的，原认定该宗教教职人员资格的宗教团体应当到原备案的宗教事务部门办理注销备案手续，收回其教职人员证书，并以适当方式公告：
（一）被宗教团体解除或者取消宗教教职人员资格的；
（二）放弃宗教教职人员资格的；
（三）因其他原因丧失宗教教职人员资格的。
任一情形 · 「宗教教职人员有下列情形之一的，原认定该宗教教职人员资格的宗教团体应当到原备案的宗教事务部门办理注销备案手续，收回其教职人员证书，并以适当方式公告：」
-/
def check_35d9f85b351c_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_35d9f85b351c_32 (x1 x2 x3 : Bool) :
    check_35d9f85b351c_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_35d9f85b351c_32, and_assoc]
example : (check_35d9f85b351c_32 false false false, check_35d9f85b351c_32 false false true, check_35d9f85b351c_32 true false false) =
    (false, true, true) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文
第六十五条　违反本条例规定，在寺观教堂外利用投影、灯光或者其他手段营造大型露天宗教造像效果的图像、影像的，由宗教事务部门责令停止活动，情节严重的，处一千元以上一万元以下罚款，有违法所得、非法财物的，没收违法所得和非法财物。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_35d9f85b351c_65 := inBand 100000 1000000
theorem rule_35d9f85b351c_65 (fen : Nat) :
    check_35d9f85b351c_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_35d9f85b351c_65 99999, check_35d9f85b351c_65 100000, check_35d9f85b351c_65 1000000, check_35d9f85b351c_65 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文
第三十八条　集中式供水单位供应的饮用水不符合国家规定的生活饮用水卫生标准的，由县级以上政府卫生行政部门责令限期改正，可以处五百元以上五千元以下罚款；情节较严重的，可以处五千元以上二万元以下的罚款，对主管人员和直接责任人员由其所在单位或者上级机关给予行政处分。
有造成传染病流行危险的，由政府卫生行政部门报请同级人民政府采取强制措施。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2393661c19f3_38 := inBand 50000 500000
theorem rule_2393661c19f3_38 (fen : Nat) :
    check_2393661c19f3_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2393661c19f3_38 49999, check_2393661c19f3_38 50000, check_2393661c19f3_38 500000, check_2393661c19f3_38 500001) =
    (false, true, true, false) := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文
第四十一条　有下列行为之一的，由县级以上政府卫生行政部门责令限期改正，并可处二百元以上一千元以下罚款：
（一）甲类传染病病人、病原携带者、疑似传染病病人，乙类传染病中的艾滋病、肺炭疽病人，拒绝隔离治疗或者擅自脱离隔离治疗的；
（二）拒绝依照有关规定对患鼠疫、霍乱、肺炭疽死亡的病人尸体进行卫生处理的；
（三）妨碍传染病管理监督员、传染病管理检查员执行任务的。
有造成传染病流行危险的，由政府卫生行政部门报请同级人民政府采取强制措施。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2393661c19f3_41 := inBand 20000 100000
theorem rule_2393661c19f3_41 (fen : Nat) :
    check_2393661c19f3_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2393661c19f3_41 19999, check_2393661c19f3_41 20000, check_2393661c19f3_41 100000, check_2393661c19f3_41 100001) =
    (false, true, true, false) := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文
第四十四条　违反传染病防治法律、法规，造成甲类传染病、艾滋病、肺炭疽的病原体污染的，或者造成传染病菌（毒）种扩散的，以及造成传染病暴发、流行的，由县级以上政府卫生行政部门处五千元以上二万元以下罚款。对主管人员和直接责任人员，由各有关主管部门给予行政处分，情节严重构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_2393661c19f3_44 := inBand 500000 2000000
theorem rule_2393661c19f3_44 (fen : Nat) :
    check_2393661c19f3_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2393661c19f3_44 499999, check_2393661c19f3_44 500000, check_2393661c19f3_44 2000000, check_2393661c19f3_44 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文
第四十二条　本办法自2017年5月1日起施行。
施行日 · 「本办法自2017年5月1日起施行。」
-/
def check_ca67efd60384_42 := reached 20170501
theorem rule_ca67efd60384_42 (d : Nat) (h : check_ca67efd60384_42 d) (later : Nat) (le : d ≤ later) :
    check_ca67efd60384_42 later := reached_later h le
example : ¬ check_ca67efd60384_42 20170430 ∧ check_ca67efd60384_42 20170501 := by
  unfold check_ca67efd60384_42 reached
  decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文
第十八条　经营者的合法权益受到不正当竞争行为侵害的，有权向监督检查部门投诉；监督检查部门收到当事人的投诉后，应当在十日内做出是否受理的决定，并通知当事人。监督检查部门对决定受理的投诉，应当在国家规定的期限内作出处理。
日数余量 · 「十日内」
-/
def check_25d9b6c42f86_18 := remaining .day 10
theorem rule_25d9b6c42f86_18 (used : Nat) :
    (∃ r : Int, check_25d9b6c42f86_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_25d9b6c42f86_18 .day 9, check_25d9b6c42f86_18 .day 10, check_25d9b6c42f86_18 .day 11, check_25d9b6c42f86_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文
第二十四条　违反本办法第九条、第十条规定的，由省级或者设区的市级监督检查部门责令停止违法行为，并可以根据情节处以五万元以上二十万元以下的罚款；被指定的经营者借此销售质次价高商品或者滥收费用的，监督检查部门应当没收违法所得，并可以根据情节处以违法所得一倍以上三倍以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_25d9b6c42f86_24 := inBand 5000000 20000000
theorem rule_25d9b6c42f86_24 (fen : Nat) :
    check_25d9b6c42f86_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_25d9b6c42f86_24 4999999, check_25d9b6c42f86_24 5000000, check_25d9b6c42f86_24 20000000, check_25d9b6c42f86_24 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文
第二十五条　违反本办法第十一条第一款、第十四条、第十五条、第十六条规定的，监督检查部门应当责令停止违法行为，并可以根据情节处以一万元以上二十万元以下的罚款。违反本办法第十一条规定的，监督检查部门应当责令返还或者收缴商业秘密载体。违反本办法第十四条规定的，其中标无效。
罚款区间 · 「一万元以上二十万元以下的罚款」
-/
def check_25d9b6c42f86_25 := inBand 1000000 20000000
theorem rule_25d9b6c42f86_25 (fen : Nat) :
    check_25d9b6c42f86_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_25d9b6c42f86_25 999999, check_25d9b6c42f86_25 1000000, check_25d9b6c42f86_25 20000000, check_25d9b6c42f86_25 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文
第二十三条　本办法自2006年3月1日起施行。
施行日 · 「本办法自2006年3月1日起施行。」
-/
def check_19eec91bc319_23 := reached 20060301
theorem rule_19eec91bc319_23 (d : Nat) (h : check_19eec91bc319_23 d) (later : Nat) (le : d ≤ later) :
    check_19eec91bc319_23 later := reached_later h le
example : ¬ check_19eec91bc319_23 20060228 ∧ check_19eec91bc319_23 20060301 := by
  unfold check_19eec91bc319_23 reached
  decide

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文
第三十九条　违反《工会法》和本办法规定，有下列情形之一的，由地方总工会提请县级以上地方人民政府责令改正，依法处理：
（一）妨碍工会组织职工通过职工代表大会（职工大会）和其他形式依法行使民主权利的；
（二）非法撤销、合并工会组织及其工作机构，或者将工会工作机构归属其他工作部门的；
（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的；
（四）无正当理由拒绝进行平等协商，或者阻挠上级工会帮助、指导下级工会进行平等协商、签订集体合同的。
任一情形 · 「违反《工会法》和本办法规定，有下列情形之一的，由地方总工会提请县级以上地方人民政府责令改正，依法处理：」
-/
def check_7c677d2a6b44_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7c677d2a6b44_39 (x1 x2 x3 x4 : Bool) :
    check_7c677d2a6b44_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7c677d2a6b44_39, and_assoc]
example : (check_7c677d2a6b44_39 false false false false, check_7c677d2a6b44_39 false false false true, check_7c677d2a6b44_39 true false false false) =
    (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文
第三十三条　除法律规定不需要申请采伐许可证的情形外，单位和个人需要采伐林地上林木的，应当向所在地县级林业主管部门提出申请，由县级林业主管部门按照规定的批准权限，在本级人民政府控制的年森林采伐限额内核发采伐许可证。涉及下列情形的，由县级林业主管部门申请办理林木采伐批准文件后核发采伐许可证：
（一）国家级、省级生态公益林以及市属国有林场内的林木采伐，由省林业主管部门批准；
（二）除前项规定外，自然保护地、生态保护红线、生态管控区内林地上的林木采伐，由设区的市林业主管部门批准。
遇有紧急抢险情况，必须就地采伐林地上的林木的，可以免除申请；组织抢险的部门或者单位应当自紧急情况结束之日起三十日内，将采伐林木的情况报县级林业主管部门备案。
非林地上的农田防护林、护路林、护岸护堤林和城镇林木等的更新采伐，由有关主管部门按照有关规定管理。
采挖移植林木按照采伐林木管理。
日数余量 · 「自紧急情况结束之日起三十日内」
-/
def check_00d744c7fbe9_33 := remaining .day 30
theorem rule_00d744c7fbe9_33 (used : Nat) :
    (∃ r : Int, check_00d744c7fbe9_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_00d744c7fbe9_33 .day 29, check_00d744c7fbe9_33 .day 30, check_00d744c7fbe9_33 .day 31, check_00d744c7fbe9_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文
第六条　从事母婴保健工作的单位和人员，有下列情形之一的，由县级以上地方人民政府或者卫生健康行政部门给予奖励：
（一）在母婴保健工作中做出显著成绩的；
（二）在母婴保健科学研究中取得显著成果的；
（三）在研究推广母婴保健先进实用技术、普及母婴保健知识和宣传教育中作出突出贡献的。
任一情形 · 「从事母婴保健工作的单位和人员，有下列情形之一的，由县级以上地方人民政府或者卫生健康行政部门给予奖励：」
-/
def check_74545fd0383b_6 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_74545fd0383b_6 (x1 x2 x3 : Bool) :
    check_74545fd0383b_6 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_74545fd0383b_6, and_assoc]
example : (check_74545fd0383b_6 false false false, check_74545fd0383b_6 false false true, check_74545fd0383b_6 true false false) =
    (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文
第十二条　申请举行的集会、游行、示威有下列情形之一的，在决定许可时或者决定许可后，主管机关可以依照国家法律法规的规定变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：
（一）在交通高峰路段、高峰期内的；
（二）在同一时间、地点、路线已有他人申请并已获许可的；
（三）在重大节日或者外事活动期间的；
（四）在大型文艺、体育及其他重大活动期间的；
（五）正在进行道路施工或市政建设的；
（六）暴发传染病的；
（七）其他将对交通秩序和社会秩序造成严重影响的。
任一情形 · 「申请举行的集会、游行、示威有下列情形之一的，在决定许可时或者决定许可后，主管机关可以依照国家法律法规的规定变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：」
-/
def check_222e627e9f62_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_222e627e9f62_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_222e627e9f62_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_222e627e9f62_12, and_assoc]
example : (check_222e627e9f62_12 false false false false false false false, check_222e627e9f62_12 false false false false false false true, check_222e627e9f62_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文
第十三条　申请举行的集会、游行、示威有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一，主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威有下列情形之一的，不予许可：」
-/
def check_222e627e9f62_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_222e627e9f62_13 (x1 x2 x3 x4 : Bool) :
    check_222e627e9f62_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_222e627e9f62_13, and_assoc]
example : (check_222e627e9f62_13 false false false false, check_222e627e9f62_13 false false false true, check_222e627e9f62_13 true false false false) =
    (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文
第十七条　对于依法举行的集会、游行、示威，公安机关应当派出人民警察维持交通秩序和社会秩序。遇有下列情形之一，应当依法采取措施予以制止：
（一）以暴力、胁迫手段扰乱集会、游行、示威的；
（二）聚众冲击集会、游行、示威队伍的；
（三）其他人员加入集会、游行、示威队伍的；
（四）以其他方式非法干扰集会、游行、示威正常进行的。
任一情形 · 「遇有下列情形之一，应当依法采取措施予以制止：」
-/
def check_222e627e9f62_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_222e627e9f62_17 (x1 x2 x3 x4 : Bool) :
    check_222e627e9f62_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_222e627e9f62_17, and_assoc]
example : (check_222e627e9f62_17 false false false false, check_222e627e9f62_17 false false false true, check_222e627e9f62_17 true false false false) =
    (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文
第二十一条　游行在进行中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线：
（一）发生重大交通事故或交通堵塞的；
（二）发生火灾事故的；
（三）发生重大治安事件、刑事案件的；
（四）遇有其他重大意外情况的。
任一情形 · 「游行在进行中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线：」
-/
def check_222e627e9f62_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_222e627e9f62_21 (x1 x2 x3 x4 : Bool) :
    check_222e627e9f62_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_222e627e9f62_21, and_assoc]
example : (check_222e627e9f62_21 false false false false, check_222e627e9f62_21 false false false true, check_222e627e9f62_21 true false false false) =
    (false, true, true) := by decide

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文
第四十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_6974c5038d16_40 := reached 20240101
theorem rule_6974c5038d16_40 (d : Nat) (h : check_6974c5038d16_40 d) (later : Nat) (le : d ≤ later) :
    check_6974c5038d16_40 later := reached_later h le
example : ¬ check_6974c5038d16_40 20231231 ∧ check_6974c5038d16_40 20240101 := by
  unfold check_6974c5038d16_40 reached
  decide

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文
第五十五条　人力资源服务机构从事就业服务活动，应当遵循合法、诚信、公平、公开的要求，保证服务质量。
人力资源服务机构不得有下列行为：
（一）采取欺诈、暴力、胁迫或者其他不正当手段从事就业服务活动；
（二）以招聘为名牟取不正当利益；
（三）损害劳动者和用人单位的合法权益；
（四）垄断用工市场、哄抬服务价格、不当限制用工输出等；
（五）其他违反法律、法规规定的行为。
禁止行为 · 「人力资源服务机构不得有下列行为：」
-/
def check_496d2491ef89_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_496d2491ef89_55 (x1 x2 x3 x4 x5 : Bool) :
    check_496d2491ef89_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_496d2491ef89_55, and_assoc]
example : (check_496d2491ef89_55 false false false false false, check_496d2491ef89_55 false false false false true, check_496d2491ef89_55 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文
第八十七条　违反本条例第四十二条第二款规定，用人单位、人力资源服务机构发布的招聘信息不真实、不合法，含有歧视性内容的，由人力资源社会保障部门依法责令改正；有违法所得的，没收违法所得；拒不改正的，处一万元以上五万元以下罚款；情节严重的，吊销人力资源服务许可证；给个人造成损害的，依法承担民事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_496d2491ef89_87 := inBand 1000000 5000000
theorem rule_496d2491ef89_87 (fen : Nat) :
    check_496d2491ef89_87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_496d2491ef89_87 999999, check_496d2491ef89_87 1000000, check_496d2491ef89_87 5000000, check_496d2491ef89_87 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文
第二十条　用人单位存在违反劳动法律法规、侵害劳动者合法权益行为的，工会应当督促其及时改正，必要时发出《工会劳动法律监督意见书》。
用人单位接到《工会劳动法律监督意见书》后，应当在十五个工作日内作出处理意见，并书面告知工会。
工作日数余量 · 「十五个工作日内」
-/
def check_9ceba6c05c3d_20 := remaining .workday 15
theorem rule_9ceba6c05c3d_20 (used : Nat) :
    (∃ r : Int, check_9ceba6c05c3d_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_9ceba6c05c3d_20 .workday 14, check_9ceba6c05c3d_20 .workday 15, check_9ceba6c05c3d_20 .workday 16, check_9ceba6c05c3d_20 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文
第二十三条　人力资源社会保障等有关部门收到《工会劳动法律监督建议书》，符合立案条件的，应当在五个工作日内立案；认为不符合立案条件的，应当书面说明理由。
人力资源社会保障等有关部门立案后，应当依法查处，并及时向工会反馈处理结果。
工作日数余量 · 「五个工作日内」
-/
def check_9ceba6c05c3d_23 := remaining .workday 5
theorem rule_9ceba6c05c3d_23 (used : Nat) :
    (∃ r : Int, check_9ceba6c05c3d_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9ceba6c05c3d_23 .workday 4, check_9ceba6c05c3d_23 .workday 5, check_9ceba6c05c3d_23 .workday 6, check_9ceba6c05c3d_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第十九条　用人单位与劳动者依法解除或者终止劳动关系的，应当在劳动关系解除或者终止之日起两个工作日内一次性付清劳动者工资。双方另有约定的除外。
劳动者死亡的，用人单位应当按照满一个工资支付周期支付其工资。
工作日数余量 · 「两个工作日内」
-/
def check_3a48a7636af6_19 := remaining .workday 2
theorem rule_3a48a7636af6_19 (used : Nat) :
    (∃ r : Int, check_3a48a7636af6_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_3a48a7636af6_19 .workday 1, check_3a48a7636af6_19 .workday 2, check_3a48a7636af6_19 .workday 3, check_3a48a7636af6_19 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第二十六条　劳动者有下列情形之一的，用人单位可以不予支付其期间的工资：
（一）在事假期间；
（二）无正当理由未提供劳动；
（三）由于劳动者本人的原因中止劳动合同。
任一情形 · 「劳动者有下列情形之一的，用人单位可以不予支付其期间的工资：」
-/
def check_3a48a7636af6_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3a48a7636af6_26 (x1 x2 x3 : Bool) :
    check_3a48a7636af6_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3a48a7636af6_26, and_assoc]
example : (check_3a48a7636af6_26 false false false, check_3a48a7636af6_26 false false true, check_3a48a7636af6_26 true false false) =
    (false, true, true) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第三十九条　由于不可抗力原因，导致延期支付劳动者工资的，应当在不可抗力原因消除后三十日内支付劳动者工资。
用人单位确因生产经营困难，资金周转受到严重影响无法在约定的工资支付周期内支付劳动者工资的，应当以书面形式向劳动者说明情况，在征得工会或者职工代表大会（职工大会）的同意后，可以延期支付工资，但最长不得超过三十日。
日数余量 · 「三十日内」
-/
def check_3a48a7636af6_39 := remaining .day 30
theorem rule_3a48a7636af6_39 (used : Nat) :
    (∃ r : Int, check_3a48a7636af6_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a48a7636af6_39 .day 29, check_3a48a7636af6_39 .day 30, check_3a48a7636af6_39 .day 31, check_3a48a7636af6_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第四十四条　人力资源社会保障行政部门应当建立健全对工资支付违法行为的举报制度，设立举报信箱，公布举报电话，为劳动者举报提供便利条件，并为举报人保密。
人力资源社会保障行政部门接到举报后，应当在七个工作日决定是否立案并告知举报人；立案后对违法行为的查处，应当自立案之日起三十日内办结；情况复杂确需延长时间的，应当人力资源社会保障行政部门负责人批准，但延长时间最长不得超过三十日。
日数余量 · 「自立案之日起三十日内」
-/
def check_3a48a7636af6_44 := remaining .day 30
theorem rule_3a48a7636af6_44 (used : Nat) :
    (∃ r : Int, check_3a48a7636af6_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a48a7636af6_44 .day 29, check_3a48a7636af6_44 .day 30, check_3a48a7636af6_44 .day 31, check_3a48a7636af6_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第四十九条　用人单位有下列情形之一的，劳动者有权举报，也可以依法申请调解、仲裁，或者依法提起诉讼：
（一）未按照约定支付劳动者工资；
（二）违反最低工资保障规定；
（三）克扣、无故拖欠劳动者工资；
（四）不按照规定支付劳动者加班加点工资；
（五）未按照劳动合同、集体合同的约定增加劳动者工资；
（六）其他侵害劳动者劳动报酬等合法权益的行为。
任一情形 · 「用人单位有下列情形之一的，劳动者有权举报，也可以依法申请调解、仲裁，或者依法提起诉讼：」
-/
def check_3a48a7636af6_49 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3a48a7636af6_49 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3a48a7636af6_49 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3a48a7636af6_49, and_assoc]
example : (check_3a48a7636af6_49 false false false false false false, check_3a48a7636af6_49 false false false false false true, check_3a48a7636af6_49 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第五十四条　用人单位违反本条例第六条规定，未制定、公布工资分配、工资支付规章制度，或者制定工资分配、工资支付规章制度未听取本单位职工代表大会（职工大会）或者工会组织的意见的，由人力资源社会保障行政部门责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款，并可以对其法定代表人或者主要负责人处以一千元以上五千元以下的罚款。
用人单位违反本条例第十七条、第十八条第一款规定，未记录劳动者出勤情况、出勤记录保存期限少于二年的，或者未提供劳动者工资清单，由人力资源社会保障行政部门责令限期改正；逾期不改正的，对单位处以二万元以上五万元以下的罚款，对其法定代表人或者主要负责人、直接负责的主管人员和其他直接责任人员处以一万元以上三万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_3a48a7636af6_54 := inBand 100000 1000000
theorem rule_3a48a7636af6_54 (fen : Nat) :
    check_3a48a7636af6_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3a48a7636af6_54 99999, check_3a48a7636af6_54 100000, check_3a48a7636af6_54 1000000, check_3a48a7636af6_54 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第五十六条　用人单位违反本条例第十五条规定，未以货币形式支付劳动者工资，或者指定劳动者消费地点、场合、限制消费方式的，由人力资源社会保障行政部门责令限期改正；逾期不改正的，对用人单位处以二万元以上五万元以下的罚款，对其法定代表人或者主要负责人处以一万元以上三万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_3a48a7636af6_56 := inBand 2000000 5000000
theorem rule_3a48a7636af6_56 (fen : Nat) :
    check_3a48a7636af6_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_3a48a7636af6_56 1999999, check_3a48a7636af6_56 2000000, check_3a48a7636af6_56 5000000, check_3a48a7636af6_56 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第五十七条　用人单位违反本条例第三十六条规定未报告的，由人力资源社会保障行政部门责令限期改正；逾期不改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_3a48a7636af6_57 := inBand 100000 500000
theorem rule_3a48a7636af6_57 (fen : Nat) :
    check_3a48a7636af6_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3a48a7636af6_57 99999, check_3a48a7636af6_57 100000, check_3a48a7636af6_57 500000, check_3a48a7636af6_57 500001) =
    (false, true, true, false) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第五十八条　用人单位违反本条例第四十三条第二款规定，弄虚作假或者阻碍、拒绝监督检查的，由人力资源社会保障行政部门责令改正，处以二千元以上二万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_3a48a7636af6_58 := inBand 200000 2000000
theorem rule_3a48a7636af6_58 (fen : Nat) :
    check_3a48a7636af6_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3a48a7636af6_58 199999, check_3a48a7636af6_58 200000, check_3a48a7636af6_58 2000000, check_3a48a7636af6_58 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第五十九条　人力资源社会保障行政部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未如实向社会公布用人单位克扣、无故拖欠工资等有关情况；
（二）未建立用人单位工资支付违法行为举报制度；
（三）未为举报人保密；
（四）未依法及时处理劳动者举报或者工会组织处理建议。
任一情形 · 「人力资源社会保障行政部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_3a48a7636af6_59 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3a48a7636af6_59 (x1 x2 x3 x4 : Bool) :
    check_3a48a7636af6_59 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3a48a7636af6_59, and_assoc]
example : (check_3a48a7636af6_59 false false false false, check_3a48a7636af6_59 false false false true, check_3a48a7636af6_59 true false false false) =
    (false, true, true) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第十一条　广告不得以虚假或者引人误解的内容欺骗和误导消费者。
广告有下列情形之一的，为虚假广告：
（一）《中华人民共和国广告法》规定的虚假广告情形；
（二）宣传的商品生产经营者或者服务提供者应当取得许可证、其他批准文件或者营业执照，未取得而谎称取得的；
（三）谎称商品或者服务经过审查批准、认证、公证的；
（四）使用虚构、伪造的机构作证明的；
（五）利用广告代言人等其他广告参与者对商品或者服务作虚假证明、认定，或者利用非专业人员冒充专业人员进行宣传的；
（六）虚构断货、抢购、优惠的；
（七）以虚假或者引人误解的内容欺骗、误导消费者的其他情形。
任一情形 · 「广告有下列情形之一的，为虚假广告：」
-/
def check_48cf6f57df5d_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_48cf6f57df5d_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_48cf6f57df5d_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_48cf6f57df5d_11, and_assoc]
example : (check_48cf6f57df5d_11 false false false false false false false, check_48cf6f57df5d_11 false false false false false false true, check_48cf6f57df5d_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第二十九条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志、永久性测量标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志、永久性测量标志使用的；
（三）产生噪声污染、光污染，影响居民正常生活的；
（四）妨碍相邻方通风、采光、通行等权利的；
（五）不符合城市容貌标准的；
（六）在国家机关建设用地范围、文物保护单位保护范围和建设控制地带、风景名胜区核心景区内的；
（七）在县级以上地方人民政府禁止设置户外广告的区域内的；
（八）法律、法规禁止设置户外广告的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_48cf6f57df5d_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_48cf6f57df5d_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_48cf6f57df5d_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_48cf6f57df5d_29, and_assoc]
example : (check_48cf6f57df5d_29 false false false false false false false false, check_48cf6f57df5d_29 false false false false false false false true, check_48cf6f57df5d_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第四十四条　广告审查机关应当及时将审查批准文件抄送同级市场监督管理部门，并通过政府网站公布，方便社会公众查阅。
市场监督管理部门发现经审查批准的广告内容不符合法律、法规规定的，可以要求广告审查机关复审。广告审查机关应当在五个工作日内作出书面复审决定。
工作日数余量 · 「五个工作日内」
-/
def check_48cf6f57df5d_44 := remaining .workday 5
theorem rule_48cf6f57df5d_44 (used : Nat) :
    (∃ r : Int, check_48cf6f57df5d_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_48cf6f57df5d_44 .workday 4, check_48cf6f57df5d_44 .workday 5, check_48cf6f57df5d_44 .workday 6, check_48cf6f57df5d_44 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第四十六条　市场监督管理部门对广告和广告活动进行监督检查时，广告主、广告经营者、广告发布者以及广告代言人等其他广告参与者应当予以协助和配合，不得提供虚假情况，不得伪造、隐匿、毁灭和转移证据。
涉嫌违法广告和广告活动的广告主、广告经营者、广告发布者应当在收到市场监督管理部门通知之日起十个工作日内，提供证明广告内容真实性、合法性的材料。
互联网信息服务提供者和电信业务经营者应当协助市场监督管理部门查处广告违法行为，采取措施停止违法广告的传播，并根据市场监督管理部门的要求，及时采取技术手段保存涉嫌违法广告的证据材料，如实提供相关广告主、广告发布者、广告经营者的身份和联系方式等信息。
工作日数余量 · 「十个工作日内」
-/
def check_48cf6f57df5d_46 := remaining .workday 10
theorem rule_48cf6f57df5d_46 (used : Nat) :
    (∃ r : Int, check_48cf6f57df5d_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_48cf6f57df5d_46 .workday 9, check_48cf6f57df5d_46 .workday 10, check_48cf6f57df5d_46 .workday 11, check_48cf6f57df5d_46 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第五十七条　违反本条例第三十条第一款规定设置户外广告设施的，由有关审批部门责令设置者限期改正或者拆除，并依照有关法律、法规的规定予以处罚；法律、法规没有规定的，有关审批部门可以处以一万元以上五万元以下罚款。设置者拒不拆除的，由有关审批部门依法强制拆除或者申请人民法院强制拆除。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_48cf6f57df5d_57 := inBand 1000000 5000000
theorem rule_48cf6f57df5d_57 (fen : Nat) :
    check_48cf6f57df5d_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_48cf6f57df5d_57 999999, check_48cf6f57df5d_57 1000000, check_48cf6f57df5d_57 5000000, check_48cf6f57df5d_57 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第五十八条　违反本条例第三十一条第二款规定，未及时修复残损的户外广告设施的，由有关审批部门责令限期修复；逾期不修复的，由有关审批部门责令限期拆除，处以一千元以上五千元以下的罚款；逾期不拆除的，依法强制拆除或者申请人民法院强制拆除。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_48cf6f57df5d_58 := inBand 100000 500000
theorem rule_48cf6f57df5d_58 (fen : Nat) :
    check_48cf6f57df5d_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_48cf6f57df5d_58 99999, check_48cf6f57df5d_58 100000, check_48cf6f57df5d_58 500000, check_48cf6f57df5d_58 500001) =
    (false, true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第二十五条　广播电视行政部门对本行政区域内的公共视听载体播放视听节目实施监督管理。
公共视听载体播放视听节目应当符合国家有关规定，在运营开播后十五日内向广播电视行政部门备案。公共视听载体设在公共交通工具内的，向公共交通工具运营单位登记地广播电视行政部门备案；设在其他地方的，向公共视听载体所在地广播电视行政部门备案。
日数余量 · 「十五日内」
-/
def check_5d84512d94fc_25 := remaining .day 15
theorem rule_5d84512d94fc_25 (used : Nat) :
    (∃ r : Int, check_5d84512d94fc_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5d84512d94fc_25 .day 14, check_5d84512d94fc_25 .day 15, check_5d84512d94fc_25 .day 16, check_5d84512d94fc_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第四十四条　违反本条例第十五条第三款规定，未经许可，通过广播电视传输覆盖网或者其他信息网络接收和传送境外卫星电视节目的，由广播电视行政部门责令停止违法活动，给予警告，没收违法所得以及从事违法活动的工具、专用设备，可以并处一万元以上二万元以下罚款；情节严重的，由原批准机关吊销相关许可证。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_5d84512d94fc_44 := inBand 1000000 2000000
theorem rule_5d84512d94fc_44 (fen : Nat) :
    check_5d84512d94fc_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_5d84512d94fc_44 999999, check_5d84512d94fc_44 1000000, check_5d84512d94fc_44 2000000, check_5d84512d94fc_44 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第四十五条　违反本条例第十九条第二款规定，从事广播电视节目播放、传送业务的机构未向广播电视监测机构提供所播放、传送全部节目的完整信号，或者干扰、阻碍监测活动的，由广播电视行政部门责令改正，给予警告，可以并处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_5d84512d94fc_45 := inBand 1000000 2000000
theorem rule_5d84512d94fc_45 (fen : Nat) :
    check_5d84512d94fc_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_5d84512d94fc_45 999999, check_5d84512d94fc_45 1000000, check_5d84512d94fc_45 2000000, check_5d84512d94fc_45 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第四十六条　违反本条例第二十条第一款规定，擅自从事信息网络传播视听节目服务的，由广播电视行政部门责令停止违法活动，给予警告，可以并处一万元以上三万元以下罚款；情节严重的，由广播电视行政部门予以取缔，没收从事违法活动的设备，并处投资总额一倍以上二倍以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5d84512d94fc_46 := inBand 1000000 3000000
theorem rule_5d84512d94fc_46 (fen : Nat) :
    check_5d84512d94fc_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5d84512d94fc_46 999999, check_5d84512d94fc_46 1000000, check_5d84512d94fc_46 3000000, check_5d84512d94fc_46 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第四十七条　违反本条例第二十一条规定，信息网络传播视听节目服务单位未在播出界面显著位置标注经批准的播出标识、名称、许可证或者备案编号的，或者违反本条例第二十三条规定，信息网络传播视听节目服务单位不配合所在地广播电视行政部门管理或者未按照要求保留节目相关信息的，由广播电视行政部门责令改正，给予警告，可以并处五千元以上三万元以下罚款；同时，可以对其主要出资者和经营者给予警告，可以并处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_5d84512d94fc_47 := inBand 500000 3000000
theorem rule_5d84512d94fc_47 (fen : Nat) :
    check_5d84512d94fc_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_5d84512d94fc_47 499999, check_5d84512d94fc_47 500000, check_5d84512d94fc_47 3000000, check_5d84512d94fc_47 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第四十八条　违反本条例第二十二条第一款规定，信息网络传播视听节目服务单位向未持有许可证或者未经备案的单位提供代收费以及信号传输、服务器托管等服务的，由广播电视行政部门责令改正，给予警告，可以并处五千元以上三万元以下罚款；同时，可以对其主要出资者和经营者给予警告，可以并处二千元以上二万元以下罚款。
违反本条例第二十二条第二款规定，信息网络传播视听节目服务单位转播、链接、聚合、集成非法广播电视频道、非法视听节目网站节目的，由广播电视行政部门责令停止违法活动，给予警告，可以并处一万元以上三万元以下罚款；情节严重的，由原批准机关吊销许可证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_5d84512d94fc_48 := inBand 500000 3000000
theorem rule_5d84512d94fc_48 (fen : Nat) :
    check_5d84512d94fc_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_5d84512d94fc_48 499999, check_5d84512d94fc_48 500000, check_5d84512d94fc_48 3000000, check_5d84512d94fc_48 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第四十九条　公共视听载体运营单位有下列行为之一的，由广播电视行政部门责令改正；拒不改正的，处一万元以上三万元以下罚款：
（一）违反本条例第二十六条规定，未提供必要的信号接入条件并保障相关设备设施正常运行的；
（二）违反本条例第二十七条规定，未按照要求对已播放内容予以保存的；
（三）违反本条例第二十八条规定，未按照要求及时调整播放安排的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5d84512d94fc_49 := inBand 1000000 3000000
theorem rule_5d84512d94fc_49 (fen : Nat) :
    check_5d84512d94fc_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5d84512d94fc_49 999999, check_5d84512d94fc_49 1000000, check_5d84512d94fc_49 3000000, check_5d84512d94fc_49 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第五十条　违反本条例第三十条规定，制作、播放含有禁止内容节目的，由广播电视行政部门责令停止制作、播放，收缴其节目载体，并处一万元以上五万元以下罚款；情节严重的，由原批准机关吊销许可证；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5d84512d94fc_50 := inBand 1000000 5000000
theorem rule_5d84512d94fc_50 (fen : Nat) :
    check_5d84512d94fc_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5d84512d94fc_50 999999, check_5d84512d94fc_50 1000000, check_5d84512d94fc_50 5000000, check_5d84512d94fc_50 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文
第十三条　工程项目勘察、设计、施工、监理业务的承包人，必须以自己的名义，在其依法取得的资质证书许可的业务范围内，独立承包或者与其他承包人联合共同承包。
两个以上承包人有下列情形之一的，一方不得使用他方的名义或者资质证书承包工程业务：
（一）相互间无资产产权联系，即没有以股份等方式划转资产的；
（二）无统一的财务管理，各自实行或者变相实行独立核算的；
（三）无符合规定要求的人事任免、调动和聘用手续的；
（四）法律、法规规定的其他情形。
任一情形 · 「两个以上承包人有下列情形之一的，一方不得使用他方的名义或者资质证书承包工程业务：」
-/
def check_1c8035c2d78a_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c8035c2d78a_13 (x1 x2 x3 x4 : Bool) :
    check_1c8035c2d78a_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c8035c2d78a_13, and_assoc]
example : (check_1c8035c2d78a_13 false false false false, check_1c8035c2d78a_13 false false false true, check_1c8035c2d78a_13 true false false false) =
    (false, true, true) := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文
第十四条　禁止任何形式的工程转包和违法分包。
转包，是指承包人承包建设工程后，将其承包的全部建设工程转给他人或者将其承包的全部建设工程肢解以后以分包的名义分别转给他人承包的行为。
有下列情形之一的，属于违法分包：
（一）总承包人将建设工程分包给不具备相应资质条件的承包人的；
（二）建设工程总承包合同中未有约定，又未经发包人认可，承包人将其承包的部分建设工程交由他人完成的；
（三）施工总承包人将建设工程主体结构的施工分包给他人的；
（四）分包人将其承包的建设工程再分包的。
任一情形 · 「有下列情形之一的，属于违法分包：」
-/
def check_1c8035c2d78a_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c8035c2d78a_14 (x1 x2 x3 x4 : Bool) :
    check_1c8035c2d78a_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c8035c2d78a_14, and_assoc]
example : (check_1c8035c2d78a_14 false false false false, check_1c8035c2d78a_14 false false false true, check_1c8035c2d78a_14 true false false false) =
    (false, true, true) := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文
第五十条　工程造价咨询单位、招标代理机构和工程检测单位有违反本条例第二十四条第一款第（二）项规定行为的，由建设行政主管部门责令改正，没收违法所得，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1c8035c2d78a_50 := inBand 1000000 5000000
theorem rule_1c8035c2d78a_50 (fen : Nat) :
    check_1c8035c2d78a_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1c8035c2d78a_50 999999, check_1c8035c2d78a_50 1000000, check_1c8035c2d78a_50 5000000, check_1c8035c2d78a_50 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文
第五十二条　建设工程交易中心有违反本条例第四十一条规定行为的，由建设行政主管部门责令改正，处以警告；拒不改正的，对其主要负责人和直接责任人员处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_1c8035c2d78a_52 := inBand 100000 500000
theorem rule_1c8035c2d78a_52 (fen : Nat) :
    check_1c8035c2d78a_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1c8035c2d78a_52 99999, check_1c8035c2d78a_52 100000, check_1c8035c2d78a_52 500000, check_1c8035c2d78a_52 500001) =
    (false, true, true, false) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文
第二十九条　应征公民拒绝、逃避征集服现役的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其履行兵役义务，并处以五千元以上二万元以下罚款。
应征公民拒绝、逃避征集服现役，拒不改正的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_53d5586fa099_29 := inBand 500000 2000000
theorem rule_53d5586fa099_29 (fen : Nat) :
    check_53d5586fa099_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_53d5586fa099_29 499999, check_53d5586fa099_29 500000, check_53d5586fa099_29 2000000, check_53d5586fa099_29 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文
第三十条　新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队的，依法给予处分。
新兵有前款规定行为被军队除名、开除军籍，或者被依法追究刑事责任的，依照本条例第二十九条第二款的规定处罚；其中，被军队除名的，由县（市、区）人民政府并处以当地当年义务兵家庭优待金标准二倍以上五倍以下罚款。
国有企业、事业单位明知是逃离部队的新兵而招录、聘用的，由县（市、区）人民政府责令改正，并处以二万元以上十万元以下罚款。
新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队，被军队除名、开除军籍或者被依法追究刑事责任的，由县（市、区）人民政府按照规定取消相关待遇。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_53d5586fa099_30 := inBand 2000000 10000000
theorem rule_53d5586fa099_30 (fen : Nat) :
    check_53d5586fa099_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_53d5586fa099_30 1999999, check_53d5586fa099_30 2000000, check_53d5586fa099_30 10000000, check_53d5586fa099_30 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文
第三十一条　机关、团体、企业事业组织有下列行为之一的，由县级以上地方人民政府责令改正，可以处二万元以上十万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，处以警告或者通报批评，并可以处二千元以上一万元以下罚款：
（一）拒绝完成征兵任务；
（二）阻挠公民履行兵役登记、体格检查、政治考核和役前教育等兵役义务；
（三）隐瞒真实情况、弄虚作假或者采用其他手段庇护应征公民拒绝、逃避征集服现役；
（四）违反规定办理出境、升学复学等手续；
（五）法律、法规规定的其他妨害征兵工作的行为。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_53d5586fa099_31 := inBand 2000000 10000000
theorem rule_53d5586fa099_31 (fen : Nat) :
    check_53d5586fa099_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_53d5586fa099_31 1999999, check_53d5586fa099_31 2000000, check_53d5586fa099_31 10000000, check_53d5586fa099_31 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文
第三十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_53d5586fa099_34 := reached 20260101
theorem rule_53d5586fa099_34 (d : Nat) (h : check_53d5586fa099_34 d) (later : Nat) (le : d ≤ later) :
    check_53d5586fa099_34 later := reached_later h le
example : ¬ check_53d5586fa099_34 20251231 ∧ check_53d5586fa099_34 20260101 := by
  unfold check_53d5586fa099_34 reached
  decide

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文
第五十八条　违反本条例第十六条第二款规定，对在拆解或者处置过程中可能造成环境污染的电器电子等产品，设计使用国家禁止使用的有毒有害物质的，由县级以上地方人民政府市场监督管理部门责令限期改正；逾期不改正的，处五万元以上二十万元以下的罚款；情节严重的，由县级以上地方人民政府市场监督管理部门依法吊销营业执照。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_e3de8dab7a2d_58 := inBand 5000000 20000000
theorem rule_e3de8dab7a2d_58 (fen : Nat) :
    check_e3de8dab7a2d_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e3de8dab7a2d_58 4999999, check_e3de8dab7a2d_58 5000000, check_e3de8dab7a2d_58 20000000, check_e3de8dab7a2d_58 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文
第五十九条　违反本条例第二十六条第二款规定，餐饮经营者不按照规定提供可循环使用筷子的，由县级以上地方人民政府市场监督管理部门责令限期改正，并可以处五百元以上五千元以下的罚款。
违反本条例第二十六条第二款规定，超市、商场、集贸市场等商品零售场所销售、无偿或者变相无偿提供不可降解的塑料购物袋的，由县级以上地方人民政府市场监督管理部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_e3de8dab7a2d_59 := inBand 50000 500000
theorem rule_e3de8dab7a2d_59 (fen : Nat) :
    check_e3de8dab7a2d_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e3de8dab7a2d_59 49999, check_e3de8dab7a2d_59 50000, check_e3de8dab7a2d_59 500000, check_e3de8dab7a2d_59 500001) =
    (false, true, true, false) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第六条　有下列情形之一的商品为假冒伪劣商品：
（一）不符合保障人体健康和人身、财产安全的国家标准、行业标准的；
（二）掺杂掺假、以假充真、以旧充新、以次充好或者以不合格商品冒充合格商品的；
（三）失效或者变质的；
（四）国家明令淘汰的；
（五）伪造、冒用他人厂名、厂址或者商品产地的；
（六）伪造、冒用认证标志等质量标志或者质量证明文件的；
（七）冒充注册商标或者侵犯他人注册商标专用权的；
（八）冒充专利或者侵犯他人专利权的；
（九）非法制作、销售出版物或者侵犯他人著作权的；
（十）伪造生产日期、安全使用期、有效期、失效日期或者保质期的；
（十一）知道或者应当知道是假冒伪劣原材料、零部件而进行加工、制作或者组装的。
任一情形 · 「有下列情形之一的商品为假冒伪劣商品：」
-/
def check_afb0a8326d07_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_afb0a8326d07_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_afb0a8326d07_6 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_afb0a8326d07_6, and_assoc]
example : (check_afb0a8326d07_6 false false false false false false false false false false false, check_afb0a8326d07_6 false false false false false false false false false false true, check_afb0a8326d07_6 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第七条　有下列情形之一的商品视为假冒伪劣商品：
（一）依法实行许可证制度、质量安全市场准入、准产制度，而未取得合法证件生产、销售的；
（二）无执行标准的；
（三）无检验合格证明或者未使用中文标明商品名称、厂名和厂址的；
（四）应当标明而未标明商品的主要成分和含量的；
（五）应当标明而未标明警示标志或者中文警示说明的。
任一情形 · 「有下列情形之一的商品视为假冒伪劣商品：」
-/
def check_afb0a8326d07_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_afb0a8326d07_7 (x1 x2 x3 x4 x5 : Bool) :
    check_afb0a8326d07_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_afb0a8326d07_7, and_assoc]
example : (check_afb0a8326d07_7 false false false false false, check_afb0a8326d07_7 false false false false true, check_afb0a8326d07_7 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第八条　知道或者应当知道他人生产、销售假冒伪劣商品而有下列情形之一的，属于为生产、销售假冒伪劣商品提供条件和便利：
（一）提供场地、设备、物资、资金或者提供仓储、保管和运输等服务的；
（二）传授、提供生产假冒伪劣商品的技术和方法的；
（三）以设计、制作、代理、发布或者其他方式提供广告服务的；
（四）提供票据、账号，代签合同，或者提供虚假证明材料的；
（五）展销会的举办者未履行审查等责任，致使假冒伪劣商品进入展销会场的；
（六）制作、销售、提供标识、包装、装潢或者其生产工具的；
（七）为生产、销售假冒伪劣商品提供条件和便利的其他行为。
任一情形 · 「知道或者应当知道他人生产、销售假冒伪劣商品而有下列情形之一的，属于为生产、销售假冒伪劣商品提供条件和便利：」
-/
def check_afb0a8326d07_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_afb0a8326d07_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_afb0a8326d07_8 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_afb0a8326d07_8, and_assoc]
example : (check_afb0a8326d07_8 false false false false false false false, check_afb0a8326d07_8 false false false false false false true, check_afb0a8326d07_8 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第十三条　涉嫌假冒伪劣的商品需要检验的，行政执法部门应当抽样取证，由法定的检验机构在规定的期限内出具书面检验报告；涉嫌冒用他人商品标识的，也可以由被侵权人进行鉴别，被侵权人应当自收到送检样品之日起七日内如实出具鉴别报告。行政执法部门应当自收到检验报告或者鉴别报告之日起七日内作出处理；不属于假冒伪劣商品的，应当在三日内将样品返还经营者。
日数余量 · 「自收到送检样品之日起七日内」
-/
def check_afb0a8326d07_13 := remaining .day 7
theorem rule_afb0a8326d07_13 (used : Nat) :
    (∃ r : Int, check_afb0a8326d07_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_afb0a8326d07_13 .day 6, check_afb0a8326d07_13 .day 7, check_afb0a8326d07_13 .day 8, check_afb0a8326d07_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第十六条　被查获的假冒伪劣商品的经营者下落不明的，行政执法部门可以发布公告，责令其自公告之日起三十日内到行政执法部门接受处理；逾期不到的，行政执法部门可以将假冒伪劣商品连同涉案物品按照无主财产依法处理，但不免除违法经营者的法律责任。
日数余量 · 「自公告之日起三十日内」
-/
def check_afb0a8326d07_16 := remaining .day 30
theorem rule_afb0a8326d07_16 (used : Nat) :
    (∃ r : Int, check_afb0a8326d07_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_afb0a8326d07_16 .day 29, check_afb0a8326d07_16 .day 30, check_afb0a8326d07_16 .day 31, check_afb0a8326d07_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第二十条　生产、销售的商品有本条例第七条第一项、第二项规定情形的，责令限期改正；逾期不改正的，没收违法生产、销售的商品，处以三千元以上三万元以下的罚款；有违法所得的，并处没收违法所得。
生产、销售的商品有本条例第七条第三项至第五项规定情形的，责令改正；有包装的商品应当标明而未标明警示标志或者中文警示说明，情节严重的，责令停止生产、销售，并处违法生产、销售商品货值金额百分之三十以下的罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_afb0a8326d07_20 := inBand 300000 3000000
theorem rule_afb0a8326d07_20 (fen : Nat) :
    check_afb0a8326d07_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_afb0a8326d07_20 299999, check_afb0a8326d07_20 300000, check_afb0a8326d07_20 3000000, check_afb0a8326d07_20 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第二十一条　有本条例第八条第一项、第二项、第四项规定行为的，责令改正，没收违法所得，并处违法所得百分之五十以上三倍以下的罚款。
有本条例第八条第三项规定行为的，依照《中华人民共和国广告法》的规定予以处罚。
有本条例第八条第五项规定行为的，责令改正，处以一千元以上一万元以下的罚款；有违法所得的，并处没收违法所得。
有本条例第八条第六项规定行为的，责令改正，没收假冒商品标识、包装物和专门用于制造假冒商品标识、包装物的生产工具、原辅材料以及半成品，处以假冒商品标识、包装物货值金额等值以上三倍以下的罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_afb0a8326d07_21 := inBand 100000 1000000
theorem rule_afb0a8326d07_21 (fen : Nat) :
    check_afb0a8326d07_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_afb0a8326d07_21 99999, check_afb0a8326d07_21 100000, check_afb0a8326d07_21 1000000, check_afb0a8326d07_21 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第十条　国有资金占控股或者主导地位的依法必须进行招标的项目，应当公开招标；但有下列情形之一的，经依法认定，可以邀请招标：
（一）技术复杂、有特殊要求或者受自然环境限制，只有少量潜在投标人可供选择；
（二）采用公开招标方式的费用占项目投资比例过大；
（三）法律、行政法规或者国家规定的其他情形。
任一情形 · 「但有下列情形之一的，经依法认定，可以邀请招标：」
-/
def check_1f012bf1d8d5_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1f012bf1d8d5_10 (x1 x2 x3 : Bool) :
    check_1f012bf1d8d5_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1f012bf1d8d5_10, and_assoc]
example : (check_1f012bf1d8d5_10 false false false, check_1f012bf1d8d5_10 false false true, check_1f012bf1d8d5_10 true false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第十九条　招标人与招标代理机构应当明确约定代理费用。招标代理机构收取的代理费用应当由招标人支付；约定由中标人代为支付代理费用的，应当在招标文件中明确支付标准和时间。招标代理机构不得收取代理合同约定之外的其他费用。
招标代理机构应当依法依规、诚信自律经营，不得有下列行为：
（一）以可能影响服务质量的异常低价参与市场竞争；
（二）提供同一招标项目的投标咨询服务；
（三）接受招标人违法的委托内容和要求；
（四）组织或者参与弄虚作假；
（五）泄露应当保密的与招标投标活动有关的情况和资料；
（六）其他损害国家利益、公共利益和招标人、投标人合法权益的行为。
禁止行为 · 「招标代理机构应当依法依规、诚信自律经营，不得有下列行为：」
-/
def check_1f012bf1d8d5_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f012bf1d8d5_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f012bf1d8d5_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f012bf1d8d5_19, and_assoc]
example : (check_1f012bf1d8d5_19 false false false false false false, check_1f012bf1d8d5_19 false false false false false true, check_1f012bf1d8d5_19 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第四十条　投标人应当遵守有关法律法规和行业标准规范，依法诚信参加投标，自觉维护公平竞争秩序，不得有下列行为：
（一）以他人名义投标，或者通过受让、租借、挂靠资质投标；
（二）伪造、变造资质、资格证书或者其他许可证件，提供虚假业绩、奖项、项目负责人等材料，或者以其他方式弄虚作假投标；
（三）与招标人、招标代理机构或者其他投标人串通投标；
（四）与评标委员会成员私下接触，或者通过向招标人、招标代理机构、公共资源交易平台运行服务机构、评标委员会成员、行政监督部门人员提供财物或者其他好处等不正当手段，谋取中标；
（五）以可能影响履约的异常低价竞标；
（六）恶意提出异议、投诉或者举报，干扰正常招标投标活动；
（七）法律、法规禁止的其他行为。
禁止行为 · 「投标人应当遵守有关法律法规和行业标准规范，依法诚信参加投标，自觉维护公平竞争秩序，不得有下列行为：」
-/
def check_1f012bf1d8d5_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1f012bf1d8d5_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1f012bf1d8d5_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1f012bf1d8d5_40, and_assoc]
example : (check_1f012bf1d8d5_40 false false false false false false false, check_1f012bf1d8d5_40 false false false false false false true, check_1f012bf1d8d5_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第四十一条　有下列情形之一的，视为投标人相互串通投标：
（一）法律、行政法规规定的视为相互串通投标的情形；
（二）不同投标人的电子投标文件由同一台电子设备编制、打包、加密或者上传；
（三）不同投标人的投标文件由同一投标人的电子设备打印、复印；
（四）不同投标人的投标报价用同一个预算编制软件密码锁制作或者出自同一投标人的电子文档；
（五）不同投标人从同一个投标单位或者同一个自然人的互联网协议地址下载招标文件、上传投标文件；
（六）不同投标人的投标保证金虽然经由投标人自己的基本账户转出，但所需资金来自同一单位或者个人的账户；
（七）参加投标活动的人员为同一标段或者未划分标段的同一招标项目的其他投标人的在职人员。
任一情形 · 「有下列情形之一的，视为投标人相互串通投标：」
-/
def check_1f012bf1d8d5_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1f012bf1d8d5_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1f012bf1d8d5_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1f012bf1d8d5_41, and_assoc]
example : (check_1f012bf1d8d5_41 false false false false false false false, check_1f012bf1d8d5_41 false false false false false false true, check_1f012bf1d8d5_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第四十八条　评标委员会成员应当客观、公正、廉洁、勤勉地履行职责，严格遵守评标纪律，提高评标质量，并对评审行为和结论承担个人责任。
评标委员会成员对投标文件独立提出评审意见，不受任何单位或者个人的干预。
评标委员会成员在评标活动中不得有下列行为：
（一）与任何投标人或者与招标结果有利害关系的人进行私下接触；
（二）收受投标人、中介人、其他利害关系人的财物或者其他好处；
（三）向招标人征询其确定中标人的意向；
（四）接受任何单位或者个人明示或者暗示提出的倾向或者排斥特定投标人的要求；
（五）以明示或者暗示方式发表倾向性、诱导性评审意见，干扰评标委员会其他成员评标；
（六）无正当理由拒绝、拖延参加评标工作或者缺席评标活动；
（七）透露评标委员会成员身份信息和参加的评标项目；
（八）组建或者加入可能影响公正评标的网络通讯群组；
（九）法律、法规禁止的其他行为。
禁止行为 · 「评标委员会成员在评标活动中不得有下列行为：」
-/
def check_1f012bf1d8d5_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1f012bf1d8d5_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1f012bf1d8d5_48 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1f012bf1d8d5_48, and_assoc]
example : (check_1f012bf1d8d5_48 false false false false false false false false false, check_1f012bf1d8d5_48 false false false false false false false false true, check_1f012bf1d8d5_48 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第四十九条　评标委员会成员有下列情形之一的，应当回避：
（一）是投标人或者投标人主要负责人的近亲属；
（二）是项目主管部门或者行政监督部门的工作人员；
（三）与投标人有经济利益关系，可能影响公正评审的人员；
（四）与投标人有利害关系的其他情形。
任一情形 · 「评标委员会成员有下列情形之一的，应当回避：」
-/
def check_1f012bf1d8d5_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1f012bf1d8d5_49 (x1 x2 x3 x4 : Bool) :
    check_1f012bf1d8d5_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1f012bf1d8d5_49, and_assoc]
example : (check_1f012bf1d8d5_49 false false false false, check_1f012bf1d8d5_49 false false false true, check_1f012bf1d8d5_49 true false false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第五十五条　招标人应当在中标候选人公示前审查评标委员会提交的书面评标报告，发现违法行为的，应当及时向有关招标投标行政监督部门报告。
依法必须进行招标的项目，招标人应当在收到评标报告之日起三日内公示中标候选人，十五日内确定中标人。国家对期限另有规定的，从其规定。
投标人或者其他利害关系人对依法必须进行招标的项目的评标结果有异议的，应当在中标候选人公示期间提出。招标人应当自收到异议之日起三日内作出答复。异议处理所需时间不计算在前款规定的期限内。
日数余量 · 「自收到异议之日起三日内」
-/
def check_1f012bf1d8d5_55 := remaining .day 3
theorem rule_1f012bf1d8d5_55 (used : Nat) :
    (∃ r : Int, check_1f012bf1d8d5_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1f012bf1d8d5_55 .day 2, check_1f012bf1d8d5_55 .day 3, check_1f012bf1d8d5_55 .day 4, check_1f012bf1d8d5_55 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第五十七条　设有投标保证金的，招标人最迟应当在合同签订后五日内向中标人和未中标的投标人退还投标保证金以及银行同期存款利息。招标公告或者投标邀请书中承诺给予未中标的投标人经济补偿的，应当在此期限内一并给付。
日数余量 · 「五日内」
-/
def check_1f012bf1d8d5_57 := remaining .day 5
theorem rule_1f012bf1d8d5_57 (used : Nat) :
    (∃ r : Int, check_1f012bf1d8d5_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1f012bf1d8d5_57 .day 4, check_1f012bf1d8d5_57 .day 5, check_1f012bf1d8d5_57 .day 6, check_1f012bf1d8d5_57 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第六十六条　投诉有下列情形之一的，招标投标行政监督部门可以不予受理：
（一）投诉人不是招标投标活动的参与者，或者与投诉项目无任何利害关系；
（二）投诉事项不具体，并且未提供有效线索难以查证；
（三）投诉书未按照规定签名或者加盖公章，未提供有效联系方式；
（四）投诉事项已经作出处理决定，并且投诉人没有提出新的证据；
（五）超过投诉时效；
（六）投诉事项应当先提出异议没有提出异议，投诉事项已经进入行政复议或者行政诉讼程序。
任一情形 · 「投诉有下列情形之一的，招标投标行政监督部门可以不予受理：」
-/
def check_1f012bf1d8d5_66 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f012bf1d8d5_66 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f012bf1d8d5_66 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f012bf1d8d5_66, and_assoc]
example : (check_1f012bf1d8d5_66 false false false false false false, check_1f012bf1d8d5_66 false false false false false true, check_1f012bf1d8d5_66 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第六十七条　在处理投诉过程中，有下列情形之一的，招标投标行政监督部门可以驳回：
（一）受理后发现投诉不符合法定受理条件；
（二）投诉事项缺乏事实根据或者法律依据；
（三）投诉人捏造事实或者伪造证明材料；
（四）投诉人以非法手段取得证明材料，或者证据来源的合法性存在明显疑问，投诉人无法证明其取得方式合法；
（五）法律、法规或者国家规定可以驳回的其他情形。
任一情形 · 「在处理投诉过程中，有下列情形之一的，招标投标行政监督部门可以驳回：」
-/
def check_1f012bf1d8d5_67 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1f012bf1d8d5_67 (x1 x2 x3 x4 x5 : Bool) :
    check_1f012bf1d8d5_67 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1f012bf1d8d5_67, and_assoc]
example : (check_1f012bf1d8d5_67 false false false false false, check_1f012bf1d8d5_67 false false false false true, check_1f012bf1d8d5_67 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第七十条　招标投标行政监督部门及其工作人员不得有下列行为：
（一）随意增设招标投标审批、核准事项；
（二）非法干涉招标人依法选择招标代理机构、编制招标文件、投标资格审查、编制标底、评标、确定中标人以及签订合同等事项的自主权；
（三）违法设置市场准入条件，非法干预市场主体正常生产经营活动；
（四）法律、法规禁止的其他行为。
禁止行为 · 「招标投标行政监督部门及其工作人员不得有下列行为：」
-/
def check_1f012bf1d8d5_70 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1f012bf1d8d5_70 (x1 x2 x3 x4 : Bool) :
    check_1f012bf1d8d5_70 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1f012bf1d8d5_70, and_assoc]
example : (check_1f012bf1d8d5_70 false false false false, check_1f012bf1d8d5_70 false false false true, check_1f012bf1d8d5_70 true false false false) =
    (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第七十三条　招标代理机构违反本条例第十八条第一款规定，向省招标投标公共服务平台提供虚假信息的，由发展改革部门责令改正，可以处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_1f012bf1d8d5_73 := inBand 2000000 10000000
theorem rule_1f012bf1d8d5_73 (fen : Nat) :
    check_1f012bf1d8d5_73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1f012bf1d8d5_73 1999999, check_1f012bf1d8d5_73 2000000, check_1f012bf1d8d5_73 10000000, check_1f012bf1d8d5_73 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第七十四条　招标代理机构违反本条例第十九条第二款第三项、第四项规定，接受招标人违法的委托内容和要求，或者在招标活动中弄虚作假的，由招标投标行政监督部门责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_1f012bf1d8d5_74 := inBand 2000000 10000000
theorem rule_1f012bf1d8d5_74 (fen : Nat) :
    check_1f012bf1d8d5_74 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1f012bf1d8d5_74 1999999, check_1f012bf1d8d5_74 2000000, check_1f012bf1d8d5_74 10000000, check_1f012bf1d8d5_74 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第七十五条　电子招标投标交易系统运营机构违反本条例第三十六条第二款规定，未保存电子档案，电子档案保存时间少于十五年，或者拒绝为招标人查询、获取档案提供便利的，由招标投标行政监督部门责令改正，可以处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1f012bf1d8d5_75 := inBand 1000000 10000000
theorem rule_1f012bf1d8d5_75 (fen : Nat) :
    check_1f012bf1d8d5_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1f012bf1d8d5_75 999999, check_1f012bf1d8d5_75 1000000, check_1f012bf1d8d5_75 10000000, check_1f012bf1d8d5_75 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第七十七条　招标人、投标人、招标代理机构、电子招标投标交易系统的开发建设或者运营机构拒绝依法实施的监督检查，或者在监督检查中提供虚假情况的，由招标投标行政监督部门责令改正，给予警告，可以处十万元以上二十万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_1f012bf1d8d5_77 := inBand 10000000 20000000
theorem rule_1f012bf1d8d5_77 (fen : Nat) :
    check_1f012bf1d8d5_77 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_1f012bf1d8d5_77 9999999, check_1f012bf1d8d5_77 10000000, check_1f012bf1d8d5_77 20000000, check_1f012bf1d8d5_77 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第五十条　违反本条例第八条、第九条、第十条、第十四条规定，未经批准擅自收取车辆通行费或者应当终止收费而不终止的，由省交通运输主管部门责令其停止收费，强制拆除收费设施；有违法所得的，没收违法所得，并处以违法所得二倍以上五倍以下的罚款；没有违法所得的，处以一万元以上五万元以下的罚款；负有责任的主管人员和其他直接责任人员属于国家工作人员的，依法给予处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1fe930c4113d_50 := inBand 1000000 5000000
theorem rule_1fe930c4113d_50 (fen : Nat) :
    check_1fe930c4113d_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1fe930c4113d_50 999999, check_1fe930c4113d_50 1000000, check_1fe930c4113d_50 5000000, check_1fe930c4113d_50 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第五十二条　违反本条例第二十三条第五款规定，借用或者使用伪造、涂改的减免车辆通行费凭证通过收费道口的，除按照规定补交车辆通行费外，由交通运输主管部门没收凭证，并可以处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_1fe930c4113d_52 := inBand 50000 500000
theorem rule_1fe930c4113d_52 (fen : Nat) :
    check_1fe930c4113d_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1fe930c4113d_52 49999, check_1fe930c4113d_52 50000, check_1fe930c4113d_52 500000, check_1fe930c4113d_52 500001) =
    (false, true, true, false) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第五十三条　违反本条例第二十六条第二款规定的，由交通运输主管部门处以二百元以上二千元以下罚款；情节严重的，处以二千元以上一万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成收费公路经营管理者财产损失或者收费公路管理人员人身损害的，依法承担民事赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1fe930c4113d_53 := inBand 20000 200000
theorem rule_1fe930c4113d_53 (fen : Nat) :
    check_1fe930c4113d_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1fe930c4113d_53 19999, check_1fe930c4113d_53 20000, check_1fe930c4113d_53 200000, check_1fe930c4113d_53 200001) =
    (false, true, true, false) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第五十五条　违反本条例第四十一条第二款规定，未及时修复损毁的公路或者清除自然灾害等造成的通行障碍的，由交通运输主管部门责令改正，处以一万元以上五万元以下罚款；拒不改正的，由交通运输主管部门责令停止收费，并指定其他单位予以修复或者清除，费用由收费公路经营管理者承担。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1fe930c4113d_55 := inBand 1000000 5000000
theorem rule_1fe930c4113d_55 (fen : Nat) :
    check_1fe930c4113d_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1fe930c4113d_55 999999, check_1fe930c4113d_55 1000000, check_1fe930c4113d_55 5000000, check_1fe930c4113d_55 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文
第十一条　督学应当符合下列条件：
（一）坚持党的基本路线，热爱社会主义教育事业；
（二）熟悉教育法律、法规、规章和方针政策，具有相应的专业知识和业务能力；
（三）坚持原则，敢于担当，依法办事，公道正派，廉洁自律；
（四）具有大学本科以上学历，从事教育管理、教学或者教育研究工作达到国家规定年限，工作实绩突出；
（五）具有较强的组织协调和表达能力；
（六）身体健康，能够胜任教育督导工作。
全部条件 · 「督学应当符合下列条件：」
-/
def check_762e8b9b192b_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_762e8b9b192b_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_762e8b9b192b_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_762e8b9b192b_11, and_assoc]
example : (check_762e8b9b192b_11 true true true true true true, check_762e8b9b192b_11 true true true true true false, check_762e8b9b192b_11 false true true true true true) =
    (true, false, false) := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文
第三十三条　被督导单位及其工作人员有下列情形之一，情节严重的，教育督导机构应当将有关情况通报其所在地党委、政府及其上级主管部门，并提出处理建议：
（一）教育重大决策部署执行不到位；
（二）履行教育职责评价不合格；
（三）拒绝、阻挠教育督导机构和督学依法行使职权；
（四）弄虚作假、隐瞒实情，欺骗教育督导机构和督学；
（五）阻挠有关人员向教育督导机构和督学反映情况；
（六）对督学、教育督导机构工作人员或者反映情况的有关人员打击报复；
（七）未在规定期限内按照督导意见书进行整改或者整改不力；
（八）其他严重阻碍教育督导工作的情形。
任一情形 · 「被督导单位及其工作人员有下列情形之一，情节严重的，教育督导机构应当将有关情况通报其所在地党委、政府及其上级主管部门，并提出处理建议：」
-/
def check_762e8b9b192b_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_762e8b9b192b_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_762e8b9b192b_33 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_762e8b9b192b_33, and_assoc]
example : (check_762e8b9b192b_33 false false false false false false false false, check_762e8b9b192b_33 false false false false false false false true, check_762e8b9b192b_33 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文
第三十八条　数据交易活动应当依法进行。有下列情形之一的，不得交易：
（一）危害国家安全，损害社会公共利益，或者侵害个人隐私；
（二）未经合法权利人授权同意；
（三）法律、法规规定禁止交易的其他情形。
任一情形 · 「有下列情形之一的，不得交易：」
-/
def check_6b8312be9606_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6b8312be9606_38 (x1 x2 x3 : Bool) :
    check_6b8312be9606_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6b8312be9606_38, and_assoc]
example : (check_6b8312be9606_38 false false false, check_6b8312be9606_38 false false true, check_6b8312be9606_38 true false false) =
    (false, true, true) := by decide

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文
第七十九条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_6b8312be9606_79 := reached 20250401
theorem rule_6b8312be9606_79 (d : Nat) (h : check_6b8312be9606_79 d) (later : Nat) (le : d ≤ later) :
    check_6b8312be9606_79 later := reached_later h le
example : ¬ check_6b8312be9606_79 20250331 ∧ check_6b8312be9606_79 20250401 := by
  unfold check_6b8312be9606_79 reached
  decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文
第十三条　在城镇房屋拆迁过程中，发现不可移动文物及其附属物，拆迁实施人必须立即停止施工，保护现场，并及时报告当地文物行政部门。文物行政部门接到报告后，应当在二十四小时内赶到现场，并在七日内提出处理意见。文物行政部门应当采取措施保护现场，必要时可以通知公安机关协助；发现重要文物的，应当立即上报国务院文物行政部门。
日数余量 · 「七日内」
-/
def check_42e7901bd425_13 := remaining .day 7
theorem rule_42e7901bd425_13 (used : Nat) :
    (∃ r : Int, check_42e7901bd425_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_42e7901bd425_13 .day 6, check_42e7901bd425_13 .day 7, check_42e7901bd425_13 .day 8, check_42e7901bd425_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文
第二十条　在可能存在地下文物的区域，县级以上地方人民政府进行土地出让或者划拨前，应当向省文物行政部门或者其委托的设区的市文物行政部门提出考古调查、勘探申请。省文物行政部门或者其委托的设区的市文物行政部门应当组织从事考古发掘的单位进行考古调查、勘探。可能存在地下文物的区域，由省文物行政部门及时划定并动态调整。
进行占地面积五万平方米以上的建设工程，或者在文物保护单位的保护范围、建设控制地带内进行建设工程，未依照前款规定进行考古调查、勘探的，建设单位应当事先报请省文物行政部门或者其委托的设区的市文物行政部门组织从事考古发掘的单位在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
考古调查、勘探结束，从事考古发掘的单位应当在三十日内出具考古调查、勘探报告。
日数余量 · 「三十日内」
-/
def check_42e7901bd425_20 := remaining .day 30
theorem rule_42e7901bd425_20 (used : Nat) :
    (∃ r : Int, check_42e7901bd425_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_42e7901bd425_20 .day 29, check_42e7901bd425_20 .day 30, check_42e7901bd425_20 .day 31, check_42e7901bd425_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文
第二十一条　任何单位和个人在建设工程或者生产活动中，发现地下文物或者疑似文物，应当立即停止施工，保护现场，并及时向文物行政部门报告。文物行政部门接到报告后，应当在二十四小时内赶到现场，并在七日内提出处理意见。文物行政部门应当采取措施保护现场，必要时可以通知公安机关协助；发现重要文物的，应当立即上报国务院文物行政部门。文物行政部门提出需要进行考古发掘意见的，在考古发掘结束前，任何单位和个人不得擅自在考古发掘区域内继续施工或者进行生产活动。在地下文物发现现场，任何单位和个人不得阻挠文物行政部门和考古发掘单位的工作人员进行调查和考古发掘。
考古发掘工作结束后，组织发掘工作的文物行政部门应当立即将处理意见书面通知建设单位，可以恢复施工的应当立即通知其恢复施工。
日数余量 · 「七日内」
-/
def check_42e7901bd425_21 := remaining .day 7
theorem rule_42e7901bd425_21 (used : Nat) :
    (∃ r : Int, check_42e7901bd425_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_42e7901bd425_21 .day 6, check_42e7901bd425_21 .day 7, check_42e7901bd425_21 .day 8, check_42e7901bd425_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文
第二十四条　考古调查、勘探、发掘工作结束后，考古发掘单位应当在三十日内，将结项报告和出土文物清单，上报批准考古勘探、发掘的文物行政部门。进行考古发掘的，应当在三年内完成考古发掘报告。
考古发掘中的重要发现，未经省文物行政部门同意，不得向外公布。
日数余量 · 「三十日内」
-/
def check_42e7901bd425_24 := remaining .day 30
theorem rule_42e7901bd425_24 (used : Nat) :
    (∃ r : Int, check_42e7901bd425_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_42e7901bd425_24 .day 29, check_42e7901bd425_24 .day 30, check_42e7901bd425_24 .day 31, check_42e7901bd425_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文
第二十六条　博物馆以及具有博物馆性质的纪念馆、陈列馆等文物收藏单位的设立、变更、终止，应当在三十日内向省文物行政部门备案。
日数余量 · 「三十日内」
-/
def check_42e7901bd425_26 := remaining .day 30
theorem rule_42e7901bd425_26 (used : Nat) :
    (∃ r : Int, check_42e7901bd425_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_42e7901bd425_26 .day 29, check_42e7901bd425_26 .day 30, check_42e7901bd425_26 .day 31, check_42e7901bd425_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文
第三十九条　违反本条例第十三条规定发现不可移动文物及其附属物后仍继续施工、不保护现场，或者违反本条例第二十一条规定擅自在考古发掘区域内继续施工或者进行生产活动的，文物行政部门应当予以制止，限期采取补救措施；造成严重后果的，处以五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_42e7901bd425_39 := inBand 5000000 50000000
theorem rule_42e7901bd425_39 (fen : Nat) :
    check_42e7901bd425_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_42e7901bd425_39 4999999, check_42e7901bd425_39 5000000, check_42e7901bd425_39 50000000, check_42e7901bd425_39 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第五十五条　旅游者在旅游活动中应当遵守社会公共秩序和社会公德，尊重当地的风俗习惯、文化传统和宗教信仰，爱护旅游资源，保护生态环境，遵守文明旅游行为规范。
旅游者在旅游活动中不得有下列行为：
（一）扰乱公共汽车、电车、火车、船舶、航空器或者其他公共交通工具上的秩序；
（二）破坏公共环境卫生、公共设施；
（三）违反旅游地社会风俗、民族生活习惯；
（四）刻划、涂污或者以其他方式损坏旅游地文物古迹；
（五）参与赌博、色情等活动；
（六）严重扰乱旅游秩序的其他行为。
禁止行为 · 「旅游者在旅游活动中不得有下列行为：」
-/
def check_744ed1c0d3b9_55 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_744ed1c0d3b9_55 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_744ed1c0d3b9_55 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_744ed1c0d3b9_55, and_assoc]
example : (check_744ed1c0d3b9_55 false false false false false false, check_744ed1c0d3b9_55 false false false false false true, check_744ed1c0d3b9_55 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第六十八条　县级以上地方人民政府应当指定或者设立统一的旅游投诉受理机构，并公布投诉电话、网站等。
县级以上地方人民政府旅游主管部门收到旅游者投诉后，属于本部门处理的，应当在三十个工作日内作出处理决定；属于其他部门处理的，应当在五个工作日内转交有关部门处理，并告知投诉者。
县级以上地方人民政府旅游、质监、公安、交通、工商、卫生计生、食品药品监督、价格等有关部门，可以在旅游旺季旅游者密集的景区、景点现场受理和解决旅游投诉。对于违法事实清楚、证据确凿充分的旅游经营违法行为，应当依法及时作出处理决定。
工作日数余量 · 「三十个工作日内」
-/
def check_744ed1c0d3b9_68 := remaining .workday 30
theorem rule_744ed1c0d3b9_68 (used : Nat) :
    (∃ r : Int, check_744ed1c0d3b9_68 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_744ed1c0d3b9_68 .workday 29, check_744ed1c0d3b9_68 .workday 30, check_744ed1c0d3b9_68 .workday 31, check_744ed1c0d3b9_68 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第七十一条　旅游景区管理机构或者经营者违反本条例第四十五条第二款规定，阻碍随团导游提供讲解服务的，由旅游主管部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_744ed1c0d3b9_71 := inBand 100000 500000
theorem rule_744ed1c0d3b9_71 (fen : Nat) :
    check_744ed1c0d3b9_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_744ed1c0d3b9_71 99999, check_744ed1c0d3b9_71 100000, check_744ed1c0d3b9_71 500000, check_744ed1c0d3b9_71 500001) =
    (false, true, true, false) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第七十二条　旅行社有下列行为之一的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款：
（一）违反本条例第四十八条第一款、第三款规定，选择不具备相应资质的承运人或者使用不符合要求的客运车辆、船舶承担旅游运输的；
（二）违反本条例第四十九条第一项规定，虚假宣传，欺骗、误导旅游者的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_744ed1c0d3b9_72 := inBand 1000000 5000000
theorem rule_744ed1c0d3b9_72 (fen : Nat) :
    check_744ed1c0d3b9_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_744ed1c0d3b9_72 999999, check_744ed1c0d3b9_72 1000000, check_744ed1c0d3b9_72 5000000, check_744ed1c0d3b9_72 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第七十三条　旅行社违反本条例第五十条第一款规定，以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益的，由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处五万元以上三十万元以下罚款；违法所得三十万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，没收违法所得，处五千元以上二万元以下罚款，并暂扣或者吊销导游证、领队证。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_744ed1c0d3b9_73 := inBand 5000000 30000000
theorem rule_744ed1c0d3b9_73 (fen : Nat) :
    check_744ed1c0d3b9_73 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_744ed1c0d3b9_73 4999999, check_744ed1c0d3b9_73 5000000, check_744ed1c0d3b9_73 30000000, check_744ed1c0d3b9_73 30000001) =
    (false, true, true, false) := by decide

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文
第三十九条　违反本条例规定，利用业余无线电台从事营利性活动的，由无线电管理部门责令改正，没收违法所得，可以并处五千元以上三万元以下罚款；造成严重后果的，吊销业余无线电台执照，并处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e2af60b177f9_39 := inBand 500000 3000000
theorem rule_e2af60b177f9_39 (fen : Nat) :
    check_e2af60b177f9_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e2af60b177f9_39 499999, check_e2af60b177f9_39 500000, check_e2af60b177f9_39 3000000, check_e2af60b177f9_39 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文
第四十条　违反本条例规定，通过加装发射天线或者射频功率放大器等方式擅自改变无线传声器、模型无线电遥控设备等微功率短距离无线电发射设备技术指标的，由无线电管理部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e2af60b177f9_40 := inBand 1000000 3000000
theorem rule_e2af60b177f9_40 (fen : Nat) :
    check_e2af60b177f9_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e2af60b177f9_40 999999, check_e2af60b177f9_40 1000000, check_e2af60b177f9_40 3000000, check_e2af60b177f9_40 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文
第四十一条　违反本条例规定，损坏或者擅自拆除无线电管理技术设施的，由无线电管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；造成损失的，应当依法赔偿。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e2af60b177f9_41 := inBand 500000 3000000
theorem rule_e2af60b177f9_41 (fen : Nat) :
    check_e2af60b177f9_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e2af60b177f9_41 499999, check_e2af60b177f9_41 500000, check_e2af60b177f9_41 3000000, check_e2af60b177f9_41 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文
第四十四条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_e2af60b177f9_44 := reached 20260701
theorem rule_e2af60b177f9_44 (d : Nat) (h : check_e2af60b177f9_44 d) (later : Nat) (le : d ≤ later) :
    check_e2af60b177f9_44 later := reached_later h le
example : ¬ check_e2af60b177f9_44 20260630 ∧ check_e2af60b177f9_44 20260701 := by
  unfold check_e2af60b177f9_44 reached
  decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文
第十三条　父母或者其他监护人不得有下列行为：
（一）放任、迫使义务教育阶段的未成年人失学、辍学；
（二）强迫未成年人参加有害其身心健康的活动；
（三）放任、教唆、迫使未成年人吸烟、饮酒、旷课、夜不归宿、离家出走、沉迷网络、进入不适宜场所、携带危险物品、打架斗殴、赌博、吸毒等不良行为；
（四）放任、教唆、引诱未成年人观看、阅读、收听、收集或者传播含有危害国家安全、淫秽、色情、暴力、邪教、迷信等内容的影视节目、音像制品、图书、报刊、电子出版物和网络信息等；
（五）对未成年人实施家庭暴力，歧视、虐待、伤害、遗弃未成年人；
（六）教唆、诱骗、胁迫、纵容或者包庇未成年人违法犯罪；
（七）其他不履行对未成年人的监护职责和抚养义务、侵害未成年人合法权益或者影响其健康成长的行为。
禁止行为 · 「父母或者其他监护人不得有下列行为：」
-/
def check_46d6ebc11c89_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_46d6ebc11c89_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_46d6ebc11c89_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_46d6ebc11c89_13, and_assoc]
example : (check_46d6ebc11c89_13 false false false false false false false, check_46d6ebc11c89_13 false false false false false false true, check_46d6ebc11c89_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文
第二十七条　机动车排放检验机构及其负责人对检验数据的真实性和准确性负责。
禁止下列出具虚假检验报告的行为：
（一）未经检验直接出具检验报告；
（二）为排放不合格机动车出具检验合格报告；
（三）伪造、编造原始数据、记录，或者未按照标准等规定采用原始数据、记录；
（四）故意遗漏或者变更标准等规定应当检验的项目，无正当理由修改设备及配套软件参数，或者改变关键检验条件；
（五）调换检验机动车或者改变其原有状态进行检验；
（六）伪造授权签字人签名或者签发时间；
（七）出具未取得生态环境主管部门统一编码的排放检验报告；
（八）其他出具虚假检验报告的行为。
禁止行为 · 「禁止下列出具虚假检验报告的行为：」
-/
def check_8efdf5b0b9d4_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8efdf5b0b9d4_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8efdf5b0b9d4_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8efdf5b0b9d4_27, and_assoc]
example : (check_8efdf5b0b9d4_27 false false false false false false false false, check_8efdf5b0b9d4_27 false false false false false false false true, check_8efdf5b0b9d4_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文
第五十一条　违反本条例第十六条第三款规定，机动车、非道路移动机械生产、进口企业产品污染控制技术信息与公开的环保信息不一致，或者伪造环保随车清单的，由省生态环境主管部门责令改正，可以处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_8efdf5b0b9d4_51 := inBand 5000000 50000000
theorem rule_8efdf5b0b9d4_51 (fen : Nat) :
    check_8efdf5b0b9d4_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8efdf5b0b9d4_51 4999999, check_8efdf5b0b9d4_51 5000000, check_8efdf5b0b9d4_51 50000000, check_8efdf5b0b9d4_51 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文
第五十二条　违反本条例第十七条第一款规定，在本省生产、销售的重型柴油车、重型燃气车或者国家相关标准要求安装远程排放管理车载终端的非道路移动机械，未按照规定安装远程排放管理车载终端的，由生态环境主管部门责令改正，可以处每辆机动车或者每台非道路移动机械一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_8efdf5b0b9d4_52 := inBand 100000 300000
theorem rule_8efdf5b0b9d4_52 (fen : Nat) :
    check_8efdf5b0b9d4_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_8efdf5b0b9d4_52 99999, check_8efdf5b0b9d4_52 100000, check_8efdf5b0b9d4_52 300000, check_8efdf5b0b9d4_52 300001) =
    (false, true, true, false) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文
第五十六条　违反本条例第二十六条第一款规定，机动车排放检验机构有下列行为之一的，由生态环境主管部门责令停止违法行为，限期改正，按照下列规定处罚：
（一）未按照国家和省规定的排放检验方法、技术规范和排放标准进行排放检验的，处十万元以上二十万元以下罚款；
（二）未向生态环境主管部门实时上传排放检验数据、视频监控数据及其他相关管理数据和资料的，处二万元以上五万元以下罚款；
（三）未建立机动车排放检验档案，或者未按要求保存纸质档案、电子档案和检验视频的，处二万元以上五万元以下罚款；
（四）未如实填写检验信息，或者未按照规定记录机动车及其所有人相关信息的，处二万元以上五万元以下罚款；
（五）在机动车排放测试过程中擅自终止检验活动的，处五万元以上十万元以下罚款。
违反本条例第二十七条规定，机动车排放检验机构出具虚假检验报告的，由生态环境主管部门、市场监督管理部门依法予以处罚，生态环境主管部门可以按照国家规定暂停其网络连接和检验报告打印功能。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_8efdf5b0b9d4_56 := inBand 10000000 20000000
theorem rule_8efdf5b0b9d4_56 (fen : Nat) :
    check_8efdf5b0b9d4_56 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_8efdf5b0b9d4_56 9999999, check_8efdf5b0b9d4_56 10000000, check_8efdf5b0b9d4_56 20000000, check_8efdf5b0b9d4_56 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文
第五十八条　违反本条例第三十一条第一款第二项规定，汽车排放性能维护（维修）站未与交通运输主管部门联网，或者未报送机动车排放维修治理信息的，由交通运输主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8efdf5b0b9d4_58 := inBand 1000000 5000000
theorem rule_8efdf5b0b9d4_58 (fen : Nat) :
    check_8efdf5b0b9d4_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8efdf5b0b9d4_58 999999, check_8efdf5b0b9d4_58 1000000, check_8efdf5b0b9d4_58 5000000, check_8efdf5b0b9d4_58 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文
第三十条　违反本条例规定，从事机动车维修经营业务未按照规定进行备案的，责令改正；拒不改正的，处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_dfc0bd9a91ff_30 := inBand 500000 2000000
theorem rule_dfc0bd9a91ff_30 (fen : Nat) :
    check_dfc0bd9a91ff_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_dfc0bd9a91ff_30 499999, check_dfc0bd9a91ff_30 500000, check_dfc0bd9a91ff_30 2000000, check_dfc0bd9a91ff_30 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文
第三十三条　违反本条例规定，未按照规定制作、出具机动车维修记录的，责令改正，给予警告；情节严重的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_dfc0bd9a91ff_33 := inBand 50000 200000
theorem rule_dfc0bd9a91ff_33 (fen : Nat) :
    check_dfc0bd9a91ff_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_dfc0bd9a91ff_33 49999, check_dfc0bd9a91ff_33 50000, check_dfc0bd9a91ff_33 200000, check_dfc0bd9a91ff_33 200001) =
    (false, true, true, false) := by decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文
第三十五条　违反本条例规定，签发虚假的机动车维修竣工出厂合格证的，责令改正；有违法所得的，没收违法所得，处以违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足三千元的，处以五千元以上二万元以下的罚款；情节严重的，责令停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_dfc0bd9a91ff_35 := inBand 500000 2000000
theorem rule_dfc0bd9a91ff_35 (fen : Nat) :
    check_dfc0bd9a91ff_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_dfc0bd9a91ff_35 499999, check_dfc0bd9a91ff_35 500000, check_dfc0bd9a91ff_35 2000000, check_dfc0bd9a91ff_35 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第十四条　经村民选举委员会审核确认的选民名单，应当在选举日的二十日前公布。登记选民数以村民选举委员会公布的选民名单为准。
对公布名单有异议的，应当自选民名单公布之日起五日内向村民选举委员会提出申诉。村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
日数余量 · 「自选民名单公布之日起五日内」
-/
def check_64d5cea611c1_14 := remaining .day 5
theorem rule_64d5cea611c1_14 (used : Nat) :
    (∃ r : Int, check_64d5cea611c1_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_64d5cea611c1_14 .day 4, check_64d5cea611c1_14 .day 5, check_64d5cea611c1_14 .day 6, check_64d5cea611c1_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第十八条　被同时提名为两项以上职务候选人的，被提名人应当提出书面意见，确认参选其中一项职务。被提名人不接受提名的，应当向村民选举委员会提出书面意见。书面意见应当在提名候选人公示后二日内提出。
日数余量 · 「二日内」
-/
def check_64d5cea611c1_18 := remaining .day 2
theorem rule_64d5cea611c1_18 (used : Nat) :
    (∃ r : Int, check_64d5cea611c1_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_64d5cea611c1_18 .day 1, check_64d5cea611c1_18 .day 2, check_64d5cea611c1_18 .day 3, check_64d5cea611c1_18 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第二十九条　登记参加选举的村民过半数投票，且收回选票数等于或者少于发出选票数的，选举有效。
有下列情形之一的，选举无效：
（一）村民选举委员会未按照法定程序产生；
（二）候选人的产生不符合规定；
（三）参加投票的村民人数未过登记参加选举村民的半数；
（四）违反差额选举原则；
（五）收回的选票多于发出的选票；
（六）未公开唱票、计票；
（七）未当场公布选举结果；
（八）其他违反法律、法规有关选举程序规定的情形。
任一情形 · 「有下列情形之一的，选举无效：」
-/
def check_64d5cea611c1_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_64d5cea611c1_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_64d5cea611c1_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_64d5cea611c1_29, and_assoc]
example : (check_64d5cea611c1_29 false false false false false false false false, check_64d5cea611c1_29 false false false false false false false true, check_64d5cea611c1_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第三十一条　当选人数不足应选名额的，不足的名额另行选举。
另行选举的，按照第一次投票未当选人得票多的为候选人，候选人以得票多的当选，但所得票数不得少于已投选票总数的三分之一。
另行选举应当在选举日后的三十日内举行。
日数余量 · 「三十日内」
-/
def check_64d5cea611c1_31 := remaining .day 30
theorem rule_64d5cea611c1_31 (used : Nat) :
    (∃ r : Int, check_64d5cea611c1_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_64d5cea611c1_31 .day 29, check_64d5cea611c1_31 .day 30, check_64d5cea611c1_31 .day 31, check_64d5cea611c1_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第三十五条　原村民委员会应当自新一届村民委员会产生之日起十日内完成工作移交。工作移交由村民选举委员会主持，由乡镇人民政府监督。
原村民委员会成员应当按照规定及时办理工作移交，不得妨碍新一届村民委员会开展工作。
日数余量 · 「自新一届村民委员会产生之日起十日内」
-/
def check_64d5cea611c1_35 := remaining .day 10
theorem rule_64d5cea611c1_35 (used : Nat) :
    (∃ r : Int, check_64d5cea611c1_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_64d5cea611c1_35 .day 9, check_64d5cea611c1_35 .day 10, check_64d5cea611c1_35 .day 11, check_64d5cea611c1_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第三十六条　村民委员会成员对全体村民负责，接受村民监督。
本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以向乡镇人民政府或者村民委员会提出罢免村民委员会成员的要求。罢免要求应当书面提出，并写明罢免理由。
村民委员会成员有下列情形之一的，乡镇人民政府可以按照规定向村民委员会提出罢免建议：
（一）以权谋私，在村民中造成较坏影响；
（二）玩忽职守、失职渎职，造成村民利益重大损失；
（三）连续两个月无正当理由不参加村民委员会工作；
（四）其他违法违纪不适合再担任村民委员会成员的情形。
任一情形 · 「村民委员会成员有下列情形之一的，乡镇人民政府可以按照规定向村民委员会提出罢免建议：」
-/
def check_64d5cea611c1_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_64d5cea611c1_36 (x1 x2 x3 x4 : Bool) :
    check_64d5cea611c1_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_64d5cea611c1_36, and_assoc]
example : (check_64d5cea611c1_36 false false false false, check_64d5cea611c1_36 false false false true, check_64d5cea611c1_36 true false false false) =
    (false, true, true) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第四十九条　有下列行为之一的，由有权机关责令改正，并视情节轻重对责任人按照有关规定给予处分：
（一）拖延村民委员会选举超过规定期限；
（二）擅自指定、调整、变更村民委员会成员候选人；
（三）指定、委派、撤换村民委员会成员。
任一情形 · 「有下列行为之一的，由有权机关责令改正，并视情节轻重对责任人按照有关规定给予处分：」
-/
def check_64d5cea611c1_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_64d5cea611c1_49 (x1 x2 x3 : Bool) :
    check_64d5cea611c1_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_64d5cea611c1_49, and_assoc]
example : (check_64d5cea611c1_49 false false false, check_64d5cea611c1_49 false false true, check_64d5cea611c1_49 true false false) =
    (false, true, true) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第五十九条　违反本条例第二十三条第一款规定，非因科学研究需要人工繁育检疫性、危险性林业有害生物的，由林业主管部门或者检疫防治机构责令改正，可以处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_e69e766c658f_59 := inBand 200000 2000000
theorem rule_e69e766c658f_59 (fen : Nat) :
    check_e69e766c658f_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e69e766c658f_59 199999, check_e69e766c658f_59 200000, check_e69e766c658f_59 2000000, check_e69e766c658f_59 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第六十条　违反本条例第二十六条、第三十条第一款、第三十一条第三款规定，有下列行为之一的，由林业主管部门或者检疫防治机构责令改正，可以处以一千元以上五千元以下罚款：
（一）未依法办理植物检疫证书的；
（二）未依法履行查验义务的；
（三）未按照国家有关规定隔离试种，或者未经检疫合格分散种植的。
任一情形 · 「违反本条例第二十六条、第三十条第一款、第三十一条第三款规定，有下列行为之一的，由林业主管部门或者检疫防治机构责令改正，可以处以一千元以上五千元以下罚款：」
-/
def check_e69e766c658f_60 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e69e766c658f_60 (x1 x2 x3 : Bool) :
    check_e69e766c658f_60 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e69e766c658f_60, and_assoc]
example : (check_e69e766c658f_60 false false false, check_e69e766c658f_60 false false true, check_e69e766c658f_60 true false false) =
    (false, true, true) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第六十一条　违反本条例第三十七条第三款规定，采取制作纤维板、刨花板等人造板以及制作颗粒燃料、造纸、制炭等方式利用松材线虫病疫木的企业，不符合规定要求的，由林业主管部门或者检疫防治机构责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_e69e766c658f_61 := inBand 200000 2000000
theorem rule_e69e766c658f_61 (fen : Nat) :
    check_e69e766c658f_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e69e766c658f_61 199999, check_e69e766c658f_61 200000, check_e69e766c658f_61 2000000, check_e69e766c658f_61 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第六十三条　违反本条例第三十八条第二款规定，未及时回收、销毁松木及包装材料，随意弃置的，由林业主管部门或者检疫防治机构责令限期改正；逾期不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e69e766c658f_63 := inBand 100000 1000000
theorem rule_e69e766c658f_63 (fen : Nat) :
    check_e69e766c658f_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e69e766c658f_63 99999, check_e69e766c658f_63 100000, check_e69e766c658f_63 1000000, check_e69e766c658f_63 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第六十四条　违反本条例第四十三条第三款规定，未按照松材线虫病防治技术规程对松材线虫病疫木进行清理的，由林业主管部门或者防治检疫机构责令改正，可以处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e69e766c658f_64 := inBand 100000 1000000
theorem rule_e69e766c658f_64 (fen : Nat) :
    check_e69e766c658f_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e69e766c658f_64 99999, check_e69e766c658f_64 100000, check_e69e766c658f_64 1000000, check_e69e766c658f_64 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第六十五条　违反本条例第五十六条第一款规定，占用、移动、破坏或者损毁林业有害生物监测站（点）的设施设备的，由林业主管部门或者检疫防治机构责令停止违法行为，限期恢复原状或者采取其他补救措施；造成损失的，依法承担赔偿责任；情节严重的，对单位处以五千元以上一万元以下的罚款，对个人处以二百元以上一千元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_e69e766c658f_65 := inBand 500000 1000000
theorem rule_e69e766c658f_65 (fen : Nat) :
    check_e69e766c658f_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e69e766c658f_65 499999, check_e69e766c658f_65 500000, check_e69e766c658f_65 1000000, check_e69e766c658f_65 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第六十九条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_e69e766c658f_69 := reached 20241201
theorem rule_e69e766c658f_69 (d : Nat) (h : check_e69e766c658f_69 d) (later : Nat) (le : d ≤ later) :
    check_e69e766c658f_69 later := reached_later h le
example : ¬ check_e69e766c658f_69 20241130 ∧ check_e69e766c658f_69 20241201 := by
  unfold check_e69e766c658f_69 reached
  decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第二十四条　检验检测机构及其检验检测人员应当对检验检测数据、结果的真实性、准确性、完整性负责，不得有下列行为：
（一）未经检验检测出具检验检测数据、结果；
（二）伪造、变造检验检测数据、结果，或者以其他方式出具虚假的检验检测数据、结果；
（三）伪造、变造检验检测机构印章、资质标识，或者伪造、变造检验检测人员签名、签发时间。
禁止行为 · 「检验检测机构及其检验检测人员应当对检验检测数据、结果的真实性、准确性、完整性负责，不得有下列行为：」
-/
def check_b8e7e3acf88d_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b8e7e3acf88d_24 (x1 x2 x3 : Bool) :
    check_b8e7e3acf88d_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b8e7e3acf88d_24, and_assoc]
example : (check_b8e7e3acf88d_24 false false false, check_b8e7e3acf88d_24 false false true, check_b8e7e3acf88d_24 true false false) =
    (false, true, true) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第四十七条　违反本条例规定，依法取得资质许可的检验检测机构超出资质许可范围，从事检验检测活动的，由检验检测监督管理部门责令限期改正，没收违法所得，并处一万元以上十万元以下罚款；情节严重的，由发证机关吊销资质许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b8e7e3acf88d_47 := inBand 1000000 10000000
theorem rule_b8e7e3acf88d_47 (fen : Nat) :
    check_b8e7e3acf88d_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b8e7e3acf88d_47 999999, check_b8e7e3acf88d_47 1000000, check_b8e7e3acf88d_47 10000000, check_b8e7e3acf88d_47 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第四十八条　依法取得资质许可的检验检测机构不再符合资质许可条件的，由检验检测监督管理部门责令限期整改；逾期未整改或者整改不合格的，由发证机关吊销资质许可证。
违反本条例规定，检验检测机构在被责令整改前明知不再符合资质许可条件或者被责令整改期间，仍继续从事相应的检验检测活动的，由检验检测监督管理部门没收违法所得，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_b8e7e3acf88d_48 := inBand 3000000 10000000
theorem rule_b8e7e3acf88d_48 (fen : Nat) :
    check_b8e7e3acf88d_48 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_b8e7e3acf88d_48 2999999, check_b8e7e3acf88d_48 3000000, check_b8e7e3acf88d_48 10000000, check_b8e7e3acf88d_48 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第四十九条　违反本条例规定，检验检测机构聘用被禁止从业的人员、已被其他检验检测机构聘用的人员从事检验检测活动的，由检验检测监督管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款；情节严重的，由发证机关吊销资质许可证。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b8e7e3acf88d_49 := inBand 200000 1000000
theorem rule_b8e7e3acf88d_49 (fen : Nat) :
    check_b8e7e3acf88d_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b8e7e3acf88d_49 199999, check_b8e7e3acf88d_49 200000, check_b8e7e3acf88d_49 1000000, check_b8e7e3acf88d_49 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第五十条　违反本条例规定，检验检测机构有下列情形之一的，由检验检测监督管理部门责令限期改正，没收违法所得，并对检验检测机构处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；情节严重的，由发证机关吊销检验检测机构资质许可证，其直接负责的主管人员和其他直接责任人员有执业资格的，由授予其资格的主管部门吊销执业证书：
（一）未经检验检测出具检验检测数据、结果；
（二）伪造、变造检验检测数据、结果，或者以其他方式出具虚假检验检测数据、结果；
（三）伪造、变造检验检测机构印章、资质标识，或者伪造、变造检验检测人员签名、签发时间。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b8e7e3acf88d_50 := inBand 5000000 10000000
theorem rule_b8e7e3acf88d_50 (fen : Nat) :
    check_b8e7e3acf88d_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b8e7e3acf88d_50 4999999, check_b8e7e3acf88d_50 5000000, check_b8e7e3acf88d_50 10000000, check_b8e7e3acf88d_50 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第五十一条　违反本条例规定，分包检验检测项目未取得委托人对分包的检验检测项目以及拟承担分包项目的检验检测机构的同意，或者将检验检测项目分包给未取得相应资质许可或者具备相应条件和能力的检验检测机构的，由检验检测监督管理部门责令限期改正，没收违法所得，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b8e7e3acf88d_51 := inBand 1000000 3000000
theorem rule_b8e7e3acf88d_51 (fen : Nat) :
    check_b8e7e3acf88d_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b8e7e3acf88d_51 999999, check_b8e7e3acf88d_51 1000000, check_b8e7e3acf88d_51 3000000, check_b8e7e3acf88d_51 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第五十二条　违反本条例规定，检验检测机构有下列情形之一的，由检验检测监督管理部门责令限期改正，处一万元以上五万元以下罚款：
（一）未按照国家强制性规定的标准、技术规范进行检验检测；
（二）出具的检验检测报告不符合要求；
（三）未按照规定保存检验检测活动的原始记录、检验检测报告。
任一情形 · 「违反本条例规定，检验检测机构有下列情形之一的，由检验检测监督管理部门责令限期改正，处一万元以上五万元以下罚款：」
-/
def check_b8e7e3acf88d_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b8e7e3acf88d_52 (x1 x2 x3 : Bool) :
    check_b8e7e3acf88d_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b8e7e3acf88d_52, and_assoc]
example : (check_b8e7e3acf88d_52 false false false, check_b8e7e3acf88d_52 false false true, check_b8e7e3acf88d_52 true false false) =
    (false, true, true) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第五十三条　违反本条例规定，检验检测设备的供应商、代理商或者维护保养单位协助检验检测机构以修改设备及配套软件参数的方式篡改、伪造检验检测数据的，由检验检测监督管理部门责令限期改正，没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_b8e7e3acf88d_53 := inBand 10000000 50000000
theorem rule_b8e7e3acf88d_53 (fen : Nat) :
    check_b8e7e3acf88d_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b8e7e3acf88d_53 9999999, check_b8e7e3acf88d_53 10000000, check_b8e7e3acf88d_53 50000000, check_b8e7e3acf88d_53 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第五十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_b8e7e3acf88d_55 := reached 20260101
theorem rule_b8e7e3acf88d_55 (d : Nat) (h : check_b8e7e3acf88d_55 d) (later : Nat) (le : d ≤ later) :
    check_b8e7e3acf88d_55 later := reached_later h le
example : ¬ check_b8e7e3acf88d_55 20251231 ∧ check_b8e7e3acf88d_55 20260101 := by
  unfold check_b8e7e3acf88d_55 reached
  decide

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文
第六十二条　有下列行为之一的，由县级以上地方人民政府有关部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予处分：
（一）违反本条例第二十四条第二款规定，教育机构对残疾儿童少年学前三年至高中三年的十五年教育未实行免费的；
（二）违反本条例第二十八条第一款规定，普通学校拒绝接收具有接受普通教育能力的残疾学生就读的；
（三）违反本条例第二十九条、第四十八条、第四十九条规定，未对应当享受救助和补贴的残疾人给予救助与补贴的；
（四）违反本条例第三十条第二款规定，未给特殊教育教师和手语翻译发放特殊教育津贴的；
（五）违反本条例第四十一条第一款规定，拒绝残疾人及其陪护人员免费进入的；
（六）违反本条例第五十八条规定，公共场所的无障碍设施管理不规范、维护不到位影响残疾人安全的。
任一情形 · 「有下列行为之一的，由县级以上地方人民政府有关部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_fa87354493a0_62 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fa87354493a0_62 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fa87354493a0_62 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fa87354493a0_62, and_assoc]
example : (check_fa87354493a0_62 false false false false false false, check_fa87354493a0_62 false false false false false true, check_fa87354493a0_62 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文
第十九条　对正常死亡、身份确认的逝者遗体，一般应当在七日内火化。殡仪馆凭死亡证明和丧事承办人的同意火化确认书及时火化遗体，出具遗体火化证明。丧事承办人不签署同意火化确认书，殡仪馆书面告知三十日后丧事承办人仍不办理的，或者无法联系到丧事承办人，殡仪馆在当地主要媒体公告满六十日的，可以在报告当地民政部门后，按照相关程序和礼仪火化遗体，并将相关影像资料存入业务档案。
日数余量 · 「七日内」
-/
def check_13b1277af2ef_19 := remaining .day 7
theorem rule_13b1277af2ef_19 (used : Nat) :
    (∃ r : Int, check_13b1277af2ef_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_13b1277af2ef_19 .day 6, check_13b1277af2ef_19 .day 7, check_13b1277af2ef_19 .day 8, check_13b1277af2ef_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文
第四十八条　违反本条例第十四条第一款规定，对公墓区域以外的已有坟墓进行重建、扩建、硬化处理的，由民政部门责令限期改正，可以处一千元以上二千元以下罚款；逾期不改正的，依法申请人民法院强制执行。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_13b1277af2ef_48 := inBand 100000 200000
theorem rule_13b1277af2ef_48 (fen : Nat) :
    check_13b1277af2ef_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_13b1277af2ef_48 99999, check_13b1277af2ef_48 100000, check_13b1277af2ef_48 200000, check_13b1277af2ef_48 200001) =
    (false, true, true, false) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文
第四十九条　违反本条例第二十四条第一款规定，未经死亡地民政部门批准，将遗体运往非死亡地的，民政部门可以处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_13b1277af2ef_49 := inBand 100000 200000
theorem rule_13b1277af2ef_49 (fen : Nat) :
    check_13b1277af2ef_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_13b1277af2ef_49 99999, check_13b1277af2ef_49 100000, check_13b1277af2ef_49 200000, check_13b1277af2ef_49 200001) =
    (false, true, true, false) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文
第五十二条　违反本条例第三十三条规定，未按照规定提取、管理和使用维护基金的，由民政部门责令限期改正，可以处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_13b1277af2ef_52 := inBand 3000000 5000000
theorem rule_13b1277af2ef_52 (fen : Nat) :
    check_13b1277af2ef_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_13b1277af2ef_52 2999999, check_13b1277af2ef_52 3000000, check_13b1277af2ef_52 5000000, check_13b1277af2ef_52 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文
第三十二条　符合条件的公民拒绝、逃避参加民兵组织、预备役部队或者预备役登记，民兵预备役人员拒绝、逃避参加军事训练和执行战备勤务的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府强制其履行义务，并可以处二百元以上三千元以下罚款。
罚款区间 · 「二百元以上三千元以下罚款」
-/
def check_3c2745aeaba3_32 := inBand 20000 300000
theorem rule_3c2745aeaba3_32 (fen : Nat) :
    check_3c2745aeaba3_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_3c2745aeaba3_32 19999, check_3c2745aeaba3_32 20000, check_3c2745aeaba3_32 300000, check_3c2745aeaba3_32 300001) =
    (false, true, true, false) := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文
第三十七条　本条例自2002年2月1日起施行。
施行日 · 「本条例自2002年2月1日起施行。」
-/
def check_3c2745aeaba3_37 := reached 20020201
theorem rule_3c2745aeaba3_37 (d : Nat) (h : check_3c2745aeaba3_37 d) (later : Nat) (le : d ≤ later) :
    check_3c2745aeaba3_37 later := reached_later h le
example : ¬ check_3c2745aeaba3_37 20020131 ∧ check_3c2745aeaba3_37 20020201 := by
  unfold check_3c2745aeaba3_37 reached
  decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文
第十八条　禁止下列危害或者可能危害民用航空安全的行为：
（一）无有效机场控制区通行证件进入机场控制区；
（二）随意穿越航空器停机位、跑道、滑行道；
（三）非法拦截或者强行登、占航空器；
（四）攀（钻）越、损毁运输机场防护围栏以及其他安全防护设施；
（五）在机场控制区内狩猎、放牧、晾晒谷物；
（六）在机场控制区内驾驶车辆进行教练活动；
（七）冲击或者堵塞安检、登机等通道；
（八）不听劝阻在航空器、机坪或者廊桥内滞留，影响航空器正常运行；
（九）制造混乱以及扰乱运输机场秩序等其他危害或者可能危害民用航空安全的行为。
禁止行为 · 「禁止下列危害或者可能危害民用航空安全的行为：」
-/
def check_7995fee0d640_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7995fee0d640_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7995fee0d640_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7995fee0d640_18, and_assoc]
example : (check_7995fee0d640_18 false false false false false false false false false, check_7995fee0d640_18 false false false false false false false false true, check_7995fee0d640_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文
第三十二条　运输机场电磁环境保护区域内禁止下列影响运输机场电磁环境的行为：
（一）修建架空高压输电线、架空金属线、铁路、公路、电力排灌站；
（二）存放金属堆积物；
（三）从事掘土、采砂、采石等改变地形地貌的活动；
（四）修建阻断无线电信号传输的高大建筑、设施；
（五）国务院民用航空主管部门规定的其他影响运输机场电磁环境保护的行为。
禁止行为 · 「运输机场电磁环境保护区域内禁止下列影响运输机场电磁环境的行为：」
-/
def check_7995fee0d640_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7995fee0d640_32 (x1 x2 x3 x4 x5 : Bool) :
    check_7995fee0d640_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7995fee0d640_32, and_assoc]
example : (check_7995fee0d640_32 false false false false false, check_7995fee0d640_32 false false false false true, check_7995fee0d640_32 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文
第七十五条　本条例自2026年5月20日起施行。
施行日 · 「本条例自2026年5月20日起施行。」
-/
def check_4db926376db4_75 := reached 20260520
theorem rule_4db926376db4_75 (d : Nat) (h : check_4db926376db4_75 d) (later : Nat) (le : d ≤ later) :
    check_4db926376db4_75 later := reached_later h le
example : ¬ check_4db926376db4_75 20260519 ∧ check_4db926376db4_75 20260520 := by
  unfold check_4db926376db4_75 reached
  decide

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文
第三十三条　违反本条例第十六条规定，国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目应当进行气候可行性论证而未进行的，由气象主管机构按照权限责令改正，给予警告；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e79c9ce463b2_33 := inBand 1000000 5000000
theorem rule_e79c9ce463b2_33 (fen : Nat) :
    check_e79c9ce463b2_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e79c9ce463b2_33 999999, check_e79c9ce463b2_33 1000000, check_e79c9ce463b2_33 5000000, check_e79c9ce463b2_33 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
