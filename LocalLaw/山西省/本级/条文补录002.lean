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

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文
第二十七条　违反本办法第四条规定，以食用为目的交易在野外环境自然生长繁殖的陆生野生动物的，由县级以上人民政府野生动物保护主管部门或者市场监督管理部门按照职责分工责令停止违法行为，将有关违法信息计入社会诚信档案，没收陆生野生动物和违法所得，陆生野生动物价值不足一万元的，并处五万元以上十万元以下的罚款；陆生野生动物价值一万元以上的，并处陆生野生动物价值十倍的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d9f667b498b0_27 := inBand 5000000 10000000
theorem rule_d9f667b498b0_27 (fen : Nat) :
    check_d9f667b498b0_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d9f667b498b0_27 4999999, check_d9f667b498b0_27 5000000, check_d9f667b498b0_27 10000000, check_d9f667b498b0_27 10000001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文
第二十八条　违反本办法第五条规定，为非法陆生野生动物交易提供条件、场所或者其他服务以及违法制作招牌、菜谱等的，由县级以上人民政府市场监督管理等有关部门按照职责分工责令停止违法行为，将有关违法信息计入社会诚信档案，没收陆生野生动物和违法所得，没有违法所得或者违法所得不足一万元的，并处一万元以上五万元以下的罚款；违法所得一万元以上的，并处违法所得五倍的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d9f667b498b0_28 := inBand 1000000 5000000
theorem rule_d9f667b498b0_28 (fen : Nat) :
    check_d9f667b498b0_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d9f667b498b0_28 999999, check_d9f667b498b0_28 1000000, check_d9f667b498b0_28 5000000, check_d9f667b498b0_28 5000001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文
第十二条　申请举行的集会、游行、示威有下列情形之一的，在决定许可时或者决定许可后，公安机关可以变更举行集会、游行、示威的时间、地点、路线：
（一）在交通高峰路段、高峰期内的；
（二）在重大节日或者外事活动期间的；
（三）在大型文化、体育及其他重大活动期间，举行集会、游行、示威将影响其正常进行的；
（四）正在暴发流行传染病的；
（五）其他将对交通秩序和社会秩序造成严重影响的。
任一情形 · 「申请举行的集会、游行、示威有下列情形之一的，在决定许可时或者决定许可后，公安机关可以变更举行集会、游行、示威的时间、地点、路线：」
-/
def check_0e4272cdcfeb_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0e4272cdcfeb_12 (x1 x2 x3 x4 x5 : Bool) :
    check_0e4272cdcfeb_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0e4272cdcfeb_12, and_assoc]
example : (check_0e4272cdcfeb_12 false false false false false, check_0e4272cdcfeb_12 false false false false true, check_0e4272cdcfeb_12 true false false false false) =
    (false, true, true) := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文
第十三条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_0e4272cdcfeb_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0e4272cdcfeb_13 (x1 x2 x3 x4 : Bool) :
    check_0e4272cdcfeb_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0e4272cdcfeb_13, and_assoc]
example : (check_0e4272cdcfeb_13 false false false false, check_0e4272cdcfeb_13 false false false true, check_0e4272cdcfeb_13 true false false false) =
    (false, true, true) := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文
第二十三条　游行、示威队伍在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权临时改变游行、示威队伍的行进路线：
（一）发生重大交通事故或者交通堵塞，一时难以排除的；
（二）发生火灾事故的；
（三）发生其他意外情况的。
任一情形 · 「游行、示威队伍在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权临时改变游行、示威队伍的行进路线：」
-/
def check_0e4272cdcfeb_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0e4272cdcfeb_23 (x1 x2 x3 : Bool) :
    check_0e4272cdcfeb_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0e4272cdcfeb_23, and_assoc]
example : (check_0e4272cdcfeb_23 false false false, check_0e4272cdcfeb_23 false false true, check_0e4272cdcfeb_23 true false false) =
    (false, true, true) := by decide

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文
第四十一条　本办法自2020年9月１日起施行。
施行日 · 「本办法自2020年9月１日起施行。」
-/
def check_ebe976809862_41 := reached 20200901
theorem rule_ebe976809862_41 (d : Nat) (h : check_ebe976809862_41 d) (later : Nat) (le : d ≤ later) :
    check_ebe976809862_41 later := reached_later h le
example : ¬ check_ebe976809862_41 20200831 ∧ check_ebe976809862_41 20200901 := by
  unfold check_ebe976809862_41 reached
  decide

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文
第三十四条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_8ff6659734f8_34 := reached 20221001
theorem rule_8ff6659734f8_34 (d : Nat) (h : check_8ff6659734f8_34 d) (later : Nat) (le : d ≤ later) :
    check_8ff6659734f8_34 later := reached_later h le
example : ¬ check_8ff6659734f8_34 20220930 ∧ check_8ff6659734f8_34 20221001 := by
  unfold check_8ff6659734f8_34 reached
  decide

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文
第二十二条　申请设立职业中介机构的，应当符合《中华人民共和国就业促进法》第四十条第一款规定的条件。
县级以上人民政府人力资源和社会保障行政部门受理设立职业中介机构的申请后，应当在十五日内依法作出许可决定;对不予许可的，应当书面说明理由。
日数余量 · 「十五日内」
-/
def check_6a0607183667_22 := remaining .day 15
theorem rule_6a0607183667_22 (used : Nat) :
    (∃ r : Int, check_6a0607183667_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6a0607183667_22 .day 14, check_6a0607183667_22 .day 15, check_6a0607183667_22 .day 16, check_6a0607183667_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文
第三十二条　用人单位发布虚假招聘信息，或者在招聘过程中有欺诈行为的，由县级以上人民政府人力资源和社会保障行政部门责令改正;有违法所得的，没收违法所得，并处以一万元以上五万元以下罚款;给劳动者造成财产损失或者其他损害的，依法承担民事责任;构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6a0607183667_32 := inBand 1000000 5000000
theorem rule_6a0607183667_32 (fen : Nat) :
    check_6a0607183667_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6a0607183667_32 999999, check_6a0607183667_32 1000000, check_6a0607183667_32 5000000, check_6a0607183667_32 5000001) =
    (false, true, true, false) := by decide

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文
第三十三条　违反本条例规定，用人单位或者个人套取、骗取就业专项资金或者创业资金的，由县级以上人民政府人力资源和社会保障、财政部门依法追回，三年内不得享受同类补贴，并处以所套取、骗取金额百分之十以上百分之五十以下罚款;对用人单位直接负责的主管人员和其他直接责任人员处以三千元以上五万元以下罚款;构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下罚款」
-/
def check_6a0607183667_33 := inBand 300000 5000000
theorem rule_6a0607183667_33 (fen : Nat) :
    check_6a0607183667_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_6a0607183667_33 299999, check_6a0607183667_33 300000, check_6a0607183667_33 5000000, check_6a0607183667_33 5000001) =
    (false, true, true, false) := by decide

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文
第三十四条　违反本条例规定，职业中介、职业培训、职业技能鉴定等机构套取、骗取就业专项资金或者创业资金的，由县级以上人民政府人力资源和社会保障、财政部门依法追回，三年内不得享受同类补贴，并处以所套取、骗取金额百分之十以上百分之五十以下罚款;对直接负责的主管人员和其他直接责任人员处以三千元以上五万元以下罚款;情节严重的，由县级以上人民政府人力资源和社会保障行政部门及其他有关部门吊销其相应的许可证、营业执照、民办非企业单位登记证书等;构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下罚款」
-/
def check_6a0607183667_34 := inBand 300000 5000000
theorem rule_6a0607183667_34 (fen : Nat) :
    check_6a0607183667_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_6a0607183667_34 299999, check_6a0607183667_34 300000, check_6a0607183667_34 5000000, check_6a0607183667_34 5000001) =
    (false, true, true, false) := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文
第二十三条　中标人确定后，招标人应当在3日内向中标人发出中标通知书，并将中标结果通知未中标的候选人。
招标人不得向中标人提出压低报价、增加工作量、缩短工期等要求，作为发出中标通知书和签订合同的条件。
日数余量 · 「3日内」
-/
def check_18b91f7b3923_23 := remaining .day 3
theorem rule_18b91f7b3923_23 (used : Nat) :
    (∃ r : Int, check_18b91f7b3923_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_18b91f7b3923_23 .day 2, check_18b91f7b3923_23 .day 3, check_18b91f7b3923_23 .day 4, check_18b91f7b3923_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文
第二十五条　依法必须进行招标的工程建设项目，招标人应当自发出中标通知书之日起15日内，向有关行政监督部门提交招标投标情况的书面报告。
书面报告应当包括下列内容:
（一）招标范围;
（二）招标方式、招标组织形式和发布招标公告的媒介;
（三）投标人的资格审查情况;
（四）招标文件的主要内容;
（五）评标委员会的组成和评标报告;
（六）中标结果。
日数余量 · 「自发出中标通知书之日起15日内」
-/
def check_18b91f7b3923_25 := remaining .day 15
theorem rule_18b91f7b3923_25 (used : Nat) :
    (∃ r : Int, check_18b91f7b3923_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_18b91f7b3923_25 .day 14, check_18b91f7b3923_25 .day 15, check_18b91f7b3923_25 .day 16, check_18b91f7b3923_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文
第三十三条　违反本条例规定，依法必须进行招标的工程建设项目采取公开招标方式，招标人未在指定的媒介上发布招标公告的，由省人民政府发展和改革行政主管部门责令改正，可并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_18b91f7b3923_33 := inBand 1000000 5000000
theorem rule_18b91f7b3923_33 (fen : Nat) :
    check_18b91f7b3923_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_18b91f7b3923_33 999999, check_18b91f7b3923_33 1000000, check_18b91f7b3923_33 5000000, check_18b91f7b3923_33 5000001) =
    (false, true, true, false) := by decide

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文
第十四条　古城区内禁止下列行为：
（一）拆除、损毁历史建筑；
（二）改变传统院落、传统民居结构；
（三）拓宽、截弯、取直街巷、道路；
（四）在沿街墙体上开门、开窗；
（五）在建筑屋顶上堆放物品、使用反光材料。
禁止行为 · 「古城区内禁止下列行为：」
-/
def check_5b7b12dccc7e_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5b7b12dccc7e_14 (x1 x2 x3 x4 x5 : Bool) :
    check_5b7b12dccc7e_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5b7b12dccc7e_14, and_assoc]
example : (check_5b7b12dccc7e_14 false false false false false, check_5b7b12dccc7e_14 false false false false true, check_5b7b12dccc7e_14 true false false false false) =
    (false, true, true) := by decide

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文
第十七条　古城区内禁止下列具有消防安全隐患的行为：
（一）升放孔明灯、燃放烟花爆竹；
（二）生产、经营、运输、储存非生活所需的易燃易爆物品；
（三）未按照技术标准和规定敷设电气线路，使用超过电路设计负荷、存在消防安全隐患的电器设备；
（四）其他影响消防安全的行为。
禁止行为 · 「古城区内禁止下列具有消防安全隐患的行为：」
-/
def check_5b7b12dccc7e_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5b7b12dccc7e_17 (x1 x2 x3 x4 : Bool) :
    check_5b7b12dccc7e_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5b7b12dccc7e_17, and_assoc]
example : (check_5b7b12dccc7e_17 false false false false, check_5b7b12dccc7e_17 false false false true, check_5b7b12dccc7e_17 true false false false) =
    (false, true, true) := by decide

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文
第四十六条　违反本条例第十四条第一项至第四项、第十五条第二项至第四项规定的，由县人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由当事人承担；造成损失的，依法承担赔偿责任。
违反本条例第十四条第一项规定，造成严重后果的，对单位并处三十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款。
违反本条例第十四条第二项规定，造成严重后果的，对单位并处二十万元以上三十万元以下的罚款，对个人并处十万元罚款。
违反本条例第十四条第三项、第四项和第十五条第二项至第四项规定，造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处二万元以上五万元以下的罚款。
罚款区间 · 「三十万元以上五十万元以下的罚款」
-/
def check_5b7b12dccc7e_46 := inBand 30000000 50000000
theorem rule_5b7b12dccc7e_46 (fen : Nat) :
    check_5b7b12dccc7e_46 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_5b7b12dccc7e_46 29999999, check_5b7b12dccc7e_46 30000000, check_5b7b12dccc7e_46 50000000, check_5b7b12dccc7e_46 50000001) =
    (false, true, true, false) := by decide

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文
第四十七条　违反本条例第十四条第五项、第十五条第五项规定的，由县人民政府市容环境卫生主管部门予以警告，责令限期改正；逾期不改正的，对单位处以一千元以上五千元以下的罚款，对个人处以二百元的罚款，可以代为清理，清理费用由当事人承担。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_5b7b12dccc7e_47 := inBand 100000 500000
theorem rule_5b7b12dccc7e_47 (fen : Nat) :
    check_5b7b12dccc7e_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5b7b12dccc7e_47 99999, check_5b7b12dccc7e_47 100000, check_5b7b12dccc7e_47 500000, check_5b7b12dccc7e_47 500001) =
    (false, true, true, false) := by decide

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文
第五十条　本条例自2018年12月3日起施行。
施行日 · 「本条例自2018年12月3日起施行。」
-/
def check_5b7b12dccc7e_50 := reached 20181203
theorem rule_5b7b12dccc7e_50 (d : Nat) (h : check_5b7b12dccc7e_50 d) (later : Nat) (le : d ≤ later) :
    check_5b7b12dccc7e_50 later := reached_later h le
example : ¬ check_5b7b12dccc7e_50 20181202 ∧ check_5b7b12dccc7e_50 20181203 := by
  unfold check_5b7b12dccc7e_50 reached
  decide

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文
第二十三条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_d7c93ab30446_23 := reached 20211201
theorem rule_d7c93ab30446_23 (d : Nat) (h : check_d7c93ab30446_23 d) (later : Nat) (le : d ≤ later) :
    check_d7c93ab30446_23 later := reached_later h le
example : ¬ check_d7c93ab30446_23 20211130 ∧ check_d7c93ab30446_23 20211201 := by
  unfold check_d7c93ab30446_23 reached
  decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第十四条　建设单位不得有下列行为：
（一）与投标人串通投标；
（二）依法应当招标而未招标或者规避招标；
（三）依法应当公开招标而采用邀请招标；
（四）以不合理的条件限制或者排斥潜在投标人；
（五）将工程发包给不具有相应资质的单位或者个人；
（六）迫使投标单位以低于成本的价格竞标；
（七）任意压缩合理工期；
（八）违反工程基本建设程序；
（九）中标通知书发出后无正当理由改变中标结果；
（十）法律、法规禁止的其他行为。
禁止行为 · 「建设单位不得有下列行为：」
-/
def check_b7b396a2af4b_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_b7b396a2af4b_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_b7b396a2af4b_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_b7b396a2af4b_14, and_assoc]
example : (check_b7b396a2af4b_14 false false false false false false false false false false, check_b7b396a2af4b_14 false false false false false false false false false true, check_b7b396a2af4b_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第十五条　投标单位不得有下列行为：
（一）与建设单位或者其他投标人串通投标；
（二）低于合理成本价竞标；
（三）以他人名义投标或者以其他方式弄虚作假参与投标；
（四）向建设单位、评标委员会成员行贿谋取中标；
（五）法律、法规禁止的其他行为。
禁止行为 · 「投标单位不得有下列行为：」
-/
def check_b7b396a2af4b_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b7b396a2af4b_15 (x1 x2 x3 x4 x5 : Bool) :
    check_b7b396a2af4b_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b7b396a2af4b_15, and_assoc]
example : (check_b7b396a2af4b_15 false false false false false, check_b7b396a2af4b_15 false false false false true, check_b7b396a2af4b_15 true false false false false) =
    (false, true, true) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第十六条　建设工程实施过程中，承包单位不得有下列行为：
（一）未取得施工许可证擅自施工；
（二）违反工程基本建设程序；
（三）违反工程建设强制性标准；
（四）不按照与建设单位订立的合同履行义务；
（五）将工程分包给不具备相应资质条件的单位或者个人；
（六）拖欠农民工工资；
（七）法律、法规禁止的其他行为。
禁止行为 · 「建设工程实施过程中，承包单位不得有下列行为：」
-/
def check_b7b396a2af4b_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b7b396a2af4b_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b7b396a2af4b_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b7b396a2af4b_16, and_assoc]
example : (check_b7b396a2af4b_16 false false false false false false false, check_b7b396a2af4b_16 false false false false false false true, check_b7b396a2af4b_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第十七条　评标委员会成员应当客观、公正地履行职务，遵守职业道德，对所提出的评审意见承担个人责任。评标委员会成员不得有下列行为：
（一）私下接触投标人；
（二）收受投标人给予的财物或者其他好处；
（三）向招标人征询确定中标人的意向；
（四）接受任何单位或者个人明示或者暗示提出的倾向性意见；
（五）法律、法规禁止的其他行为。
禁止行为 · 「评标委员会成员不得有下列行为：」
-/
def check_b7b396a2af4b_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b7b396a2af4b_17 (x1 x2 x3 x4 x5 : Bool) :
    check_b7b396a2af4b_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b7b396a2af4b_17, and_assoc]
example : (check_b7b396a2af4b_17 false false false false false, check_b7b396a2af4b_17 false false false false true, check_b7b396a2af4b_17 true false false false false) =
    (false, true, true) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第二十五条　建设工程勘察、设计、监理、项目管理、造价咨询、工程担保、招标代理、质量检测等工程服务单位，不得有下列行为：
（一）通过回扣等不正当手段承揽业务；
（二）依法应当具有相应资质，但无资质或者超越资质等级范围承揽业务；
（三）允许其他单位、个人以本单位名义承揽业务；
（四）违反工程基本建设程序；
（五）违反工程建设强制性标准；
（六）出具虚假证明；
（七）违反国家规定、标准和规范，出具或者擅自修改成果文件；
（八）法律、法规禁止的其他行为。
禁止行为 · 「建设工程勘察、设计、监理、项目管理、造价咨询、工程担保、招标代理、质量检测等工程服务单位，不得有下列行为：」
-/
def check_b7b396a2af4b_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b7b396a2af4b_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b7b396a2af4b_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b7b396a2af4b_25, and_assoc]
example : (check_b7b396a2af4b_25 false false false false false false false false, check_b7b396a2af4b_25 false false false false false false false true, check_b7b396a2af4b_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第三十二条　建设工程竣工验收时，建设单位支付的工程款比例不得低于工程结算总价的百分之九十。承包单位采用担保、保险等方式提供工程质量保证的，建设单位应当于竣工结算后十四日内，支付剩余工程款。
日数余量 · 「十四日内」
-/
def check_b7b396a2af4b_32 := remaining .day 14
theorem rule_b7b396a2af4b_32 (used : Nat) :
    (∃ r : Int, check_b7b396a2af4b_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 14 :=
  remaining_iff .day 14 used
example : (check_b7b396a2af4b_32 .day 13, check_b7b396a2af4b_32 .day 14, check_b7b396a2af4b_32 .day 15, check_b7b396a2af4b_32 .workday 14) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第三十三条　承包单位应当在提交竣工验收报告后，按照合同约定向发包单位递交竣工结算报告和完整的结算资料。发包单位应当在二十八日内进行核实，并出具核实意见。情况复杂，经发包单位、承包单位双方协商一致的，可以适当延长核实期限，但最长不超过六十日，合同另有约定的除外。
建设工程施工过程中，各方主体签字确认的变更、签证、索赔等文书，应当作为竣工结算文件的组成部分。
日数余量 · 「二十八日内」
-/
def check_b7b396a2af4b_33 := remaining .day 28
theorem rule_b7b396a2af4b_33 (used : Nat) :
    (∃ r : Int, check_b7b396a2af4b_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 28 :=
  remaining_iff .day 28 used
example : (check_b7b396a2af4b_33 .day 27, check_b7b396a2af4b_33 .day 28, check_b7b396a2af4b_33 .day 29, check_b7b396a2af4b_33 .workday 28) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第三十五条　建设工程实施过程中，建设单位不得有下列行为：
（一）对勘察、设计、施工、监理等单位提出不符合安全生产法律、法规和工程建设强制性标准的要求；
（二）违反合同约定，要求承包单位购入其指定的工程建筑材料、建筑构配件和设备或者指定生产厂、供应商；
（三）要求承包单位将建筑工程转包或者违法分包给指定单位；
（四）未取得施工许可证允许承包单位开工建设；
（五）授意工程造价咨询单位提高或者降低计价标准编制造价成果文件；
（六）法律、法规禁止的其他行为。
禁止行为 · 「建设工程实施过程中，建设单位不得有下列行为：」
-/
def check_b7b396a2af4b_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b7b396a2af4b_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b7b396a2af4b_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b7b396a2af4b_35, and_assoc]
example : (check_b7b396a2af4b_35 false false false false false false, check_b7b396a2af4b_35 false false false false false true, check_b7b396a2af4b_35 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第四十五条　违反本条例规定，建设单位任意压缩合理工期的，由县级以上人民政府住房和城乡建设主管部门责令改正，处二十万元以上五十万元以下的罚款。
违反本条例规定，建设单位未依法提供工程款支付担保，或者未按约定及时足额将人工费用拨付到承包单位农民工工资专用账户的，由县级以上人民政府人力资源和社会保障、住房和城乡建设主管部门按照职责责令限期改正；逾期不改正的，责令项目停工，并处五万元以上十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_b7b396a2af4b_45 := inBand 20000000 50000000
theorem rule_b7b396a2af4b_45 (fen : Nat) :
    check_b7b396a2af4b_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_b7b396a2af4b_45 19999999, check_b7b396a2af4b_45 20000000, check_b7b396a2af4b_45 50000000, check_b7b396a2af4b_45 50000001) =
    (false, true, true, false) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第四十六条　违反本条例规定，施工单位、监理单位有下列行为之一的，由县级以上人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款：
（一）未履行管理职责，导致派驻的项目经理、总监理工程师、专业监理工程师等主要管理人员未按照国家有关规定和合同约定到岗履职的；
（二）擅自更换施工现场配备的施工、监理管理人员，更换的施工、监理管理人员不具备同等或者以上资格，或者更换人数超过三分之一的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_b7b396a2af4b_46 := inBand 1000000 3000000
theorem rule_b7b396a2af4b_46 (fen : Nat) :
    check_b7b396a2af4b_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b7b396a2af4b_46 999999, check_b7b396a2af4b_46 1000000, check_b7b396a2af4b_46 3000000, check_b7b396a2af4b_46 3000001) =
    (false, true, true, false) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第四十九条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_b7b396a2af4b_49 := reached 20241001
theorem rule_b7b396a2af4b_49 (d : Nat) (h : check_b7b396a2af4b_49 d) (later : Nat) (le : d ≤ later) :
    check_b7b396a2af4b_49 later := reached_later h le
example : ¬ check_b7b396a2af4b_49 20240930 ∧ check_b7b396a2af4b_49 20241001 := by
  unfold check_b7b396a2af4b_49 reached
  decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第四条　从事建设工程勘察、设计活动的单位，必须依照国家有关建设工程勘察、设计从业资质的规定，取得省级以上建设行政主管部门颁发的建设工程勘察资质证书、设计资质证书。
建设工程勘察、设计单位合并或者分立的，必须重新申请领取建设工程勘察资质证书、设计资质证书。
建设工程勘察、设计单位变更地址、法定代表人或者技术负责人的，应当自变更之日起三十日内，报颁发资质证书的机关或者其委托的部门备案。
日数余量 · 「自变更之日起三十日内」
-/
def check_b38087747f40_4 := remaining .day 30
theorem rule_b38087747f40_4 (used : Nat) :
    (∃ r : Int, check_b38087747f40_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b38087747f40_4 .day 29, check_b38087747f40_4 .day 30, check_b38087747f40_4 .day 31, check_b38087747f40_4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第十条　建设工程勘察、设计发包依法实行招标发包或者直接发包。建设工程设计发包应当具备下列条件：
（一）建设工程项目可行性研究报告或者项目建议书获得批准；
（二）建设用地规划许可证等手续已经办理；
（三）法律、法规规定的其他条件。
全部条件 · 「建设工程设计发包应当具备下列条件：」
-/
def check_b38087747f40_10 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_b38087747f40_10 (x1 x2 x3 : Bool) :
    check_b38087747f40_10 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_b38087747f40_10, and_assoc]
example : (check_b38087747f40_10 true true true, check_b38087747f40_10 true true false, check_b38087747f40_10 false true true) =
    (true, false, false) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第十二条　依法必须招标的建设工程勘察、设计，招标人自行组织招标的，应当在发布招标公告或者发出招标邀请书十五日前，向县级以上人民政府有关行政监督部门备案。
依法必须招标的建设工程勘察、设计，招标人委托招标代理机构招标的，应当自委托合同签订之日起十五日内，向县级以上人民政府有关行政监督部门备案。
日数余量 · 「自委托合同签订之日起十五日内」
-/
def check_b38087747f40_12 := remaining .day 15
theorem rule_b38087747f40_12 (used : Nat) :
    (∃ r : Int, check_b38087747f40_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b38087747f40_12 .day 14, check_b38087747f40_12 .day 15, check_b38087747f40_12 .day 16, check_b38087747f40_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第三十七条　违反本条例规定，建设单位将建设工程勘察、设计发包给不具有相应资质的建设工程勘察、设计单位的，责令改正，处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_b38087747f40_37 := inBand 50000000 100000000
theorem rule_b38087747f40_37 (fen : Nat) :
    check_b38087747f40_37 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_b38087747f40_37 49999999, check_b38087747f40_37 50000000, check_b38087747f40_37 100000000, check_b38087747f40_37 100000001) =
    (false, true, true, false) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第三十八条　建设单位违反本条例规定，明示或者暗示建设工程勘察、设计单位违反工程建设强制性标准，降低工程质量的，责令改正，并处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_b38087747f40_38 := inBand 20000000 50000000
theorem rule_b38087747f40_38 (fen : Nat) :
    check_b38087747f40_38 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_b38087747f40_38 19999999, check_b38087747f40_38 20000000, check_b38087747f40_38 50000000, check_b38087747f40_38 50000001) =
    (false, true, true, false) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第四十一条　违反本条例规定，建设工程勘察、设计单位有下列行为之一的，责令改正，处十万元以上三十万元以下的罚款：
（一）未按照工程建设强制性标准进行建设工程勘察、设计的；
（二）未根据勘察成果文件进行建设工程设计的；
（三）指定建筑材料、建筑构配件的生产厂、供应商的。
有前款所列行为，造成工程质量事故，责令停业整顿，降低资质等级；情节严重的，吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_b38087747f40_41 := inBand 10000000 30000000
theorem rule_b38087747f40_41 (fen : Nat) :
    check_b38087747f40_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_b38087747f40_41 9999999, check_b38087747f40_41 10000000, check_b38087747f40_41 30000000, check_b38087747f40_41 30000001) =
    (false, true, true, false) := by decide

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文
第三十五条　违反本条例规定，建设单位未依法进行地震安全性评价或者未按照确定的抗震设防要求进行抗震设防的，由地震工作主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_638e27c35494_35 := inBand 10000000 30000000
theorem rule_638e27c35494_35 (fen : Nat) :
    check_638e27c35494_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_638e27c35494_35 9999999, check_638e27c35494_35 10000000, check_638e27c35494_35 30000000, check_638e27c35494_35 30000001) =
    (false, true, true, false) := by decide

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文
第三十六条　违反本条例规定，有下列行为之一的，由住房和城乡建设等部门按照《中华人民共和国建筑法》和《建设工程质量管理条例》等有关法律、行政法规的规定予以处罚：
（一）设计单位未按照工程建设强制性标准进行设计的；
（二）施工图审查机构未将抗震设防作为审查内容的；
（三）施工、监理单位未按照施工图设计文件和工程建设强制性标准进行施工、监理的。
任一情形 · 「违反本条例规定，有下列行为之一的，由住房和城乡建设等部门按照《中华人民共和国建筑法》和《建设工程质量管理条例》等有关法律、行政法规的规定予以处罚：」
-/
def check_638e27c35494_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_638e27c35494_36 (x1 x2 x3 : Bool) :
    check_638e27c35494_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_638e27c35494_36, and_assoc]
example : (check_638e27c35494_36 false false false, check_638e27c35494_36 false false true, check_638e27c35494_36 true false false) =
    (false, true, true) := by decide

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文
第三十七条　违反本条例规定，对建筑物进行装修改造时，擅自拆除或者破坏梁、柱、承重墙，影响建筑物抗震性能的，由住房和城乡建设主管部门责令改正，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_638e27c35494_37 := inBand 5000000 10000000
theorem rule_638e27c35494_37 (fen : Nat) :
    check_638e27c35494_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_638e27c35494_37 4999999, check_638e27c35494_37 5000000, check_638e27c35494_37 10000000, check_638e27c35494_37 10000001) =
    (false, true, true, false) := by decide

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文
第三十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_a825328a09d5_34 := reached 20251001
theorem rule_a825328a09d5_34 (d : Nat) (h : check_a825328a09d5_34 d) (later : Nat) (le : d ≤ later) :
    check_a825328a09d5_34 later := reached_later h le
example : ¬ check_a825328a09d5_34 20250930 ∧ check_a825328a09d5_34 20251001 := by
  unfold check_a825328a09d5_34 reached
  decide

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文
第三十一条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_ff656b7e3f30_31 := reached 20191001
theorem rule_ff656b7e3f30_31 (d : Nat) (h : check_ff656b7e3f30_31 d) (later : Nat) (le : d ≤ later) :
    check_ff656b7e3f30_31 later := reached_later h le
example : ¬ check_ff656b7e3f30_31 20190930 ∧ check_ff656b7e3f30_31 20191001 := by
  unfold check_ff656b7e3f30_31 reached
  decide

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文
第三十八条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_62dfd32adbe0_38 := reached 20210701
theorem rule_62dfd32adbe0_38 (d : Nat) (h : check_62dfd32adbe0_38 d) (later : Nat) (le : d ≤ later) :
    check_62dfd32adbe0_38 later := reached_later h le
example : ¬ check_62dfd32adbe0_38 20210630 ∧ check_62dfd32adbe0_38 20210701 := by
  unfold check_62dfd32adbe0_38 reached
  decide

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文
第二十六条　技术合同实行一次性登记。技术合同登记机构，应在接到技术合同认定登记申请之日起三十日内，依法审查认定登记。
当事人对不予认定登记的技术合同有异议的，可在接到通知之日起十五日内向当地技术市场主管部门申请复议。
日数余量 · 「三十日内」
-/
def check_6dd7ebcc7278_26 := remaining .day 30
theorem rule_6dd7ebcc7278_26 (used : Nat) :
    (∃ r : Int, check_6dd7ebcc7278_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6dd7ebcc7278_26 .day 29, check_6dd7ebcc7278_26 .day 30, check_6dd7ebcc7278_26 .day 31, check_6dd7ebcc7278_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文
第三十七条　当事人对技术市场主管部门及其他行政管理部门作出的处罚决定不服的，可在接到处罚通知之日起十五日内，向其上级行政机关或者法律、法规规定的行政机关申请复议，也可以依法向人民法院提起诉讼。逾期不申请复议、不起诉、又不履行的，由作出处罚决定的管理机关申请人民法院强制执行。
日数余量 · 「十五日内」
-/
def check_6dd7ebcc7278_37 := remaining .day 15
theorem rule_6dd7ebcc7278_37 (used : Nat) :
    (∃ r : Int, check_6dd7ebcc7278_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6dd7ebcc7278_37 .day 14, check_6dd7ebcc7278_37 .day 15, check_6dd7ebcc7278_37 .day 16, check_6dd7ebcc7278_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文
第三十四条　违反本条例规定，水库、水电站、塘坝、蓄水池、闸坝、湖泊的管理单位以及建有自备水源的企业、集体、个人拒不服从统一调度的，由县级以上人民政府水行政主管部门责令改正，给予警告;拒不改正的，强制执行，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8f1c61244536_34 := inBand 1000000 5000000
theorem rule_8f1c61244536_34 (fen : Nat) :
    check_8f1c61244536_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8f1c61244536_34 999999, check_8f1c61244536_34 1000000, check_8f1c61244536_34 5000000, check_8f1c61244536_34 5000001) =
    (false, true, true, false) := by decide

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文
第三十六条　违反本条例规定，破坏、损毁、侵占旱灾预防和抗旱减灾设施的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，并处一万元以上五万元以下的罚款;造成损坏的，依法承担民事责任;构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处罚;构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8f1c61244536_36 := inBand 1000000 5000000
theorem rule_8f1c61244536_36 (fen : Nat) :
    check_8f1c61244536_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8f1c61244536_36 999999, check_8f1c61244536_36 1000000, check_8f1c61244536_36 5000000, check_8f1c61244536_36 5000001) =
    (false, true, true, false) := by decide

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文
第九条　督学实施教育督导有下列情形之一的，应当回避：
（一）与被督导单位主要负责人存在近亲属关系；
（二）配偶、父母、子女、孙子女、外孙子女在被督导单位就业或者就读；
（三）属于被督导单位工作人员，或者从被督导单位离职不满三年；
（四）可能影响客观公正实施教育督导的其他情形。
任一情形 · 「督学实施教育督导有下列情形之一的，应当回避：」
-/
def check_27bb3d4d71c2_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_27bb3d4d71c2_9 (x1 x2 x3 x4 : Bool) :
    check_27bb3d4d71c2_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_27bb3d4d71c2_9, and_assoc]
example : (check_27bb3d4d71c2_9 false false false false, check_27bb3d4d71c2_9 false false false true, check_27bb3d4d71c2_9 true false false false) =
    (false, true, true) := by decide

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文
第二十三条　教育督导机构应当在综合督导或者专项督导结束后三十日内向本级人民政府提交督导报告，同时报上一级教育督导机构备案。
督导报告应当包括督导基本情况、发现的问题、整改情况等，并依法向社会公开。
日数余量 · 「三十日内」
-/
def check_27bb3d4d71c2_23 := remaining .day 30
theorem rule_27bb3d4d71c2_23 (used : Nat) :
    (∃ r : Int, check_27bb3d4d71c2_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27bb3d4d71c2_23 .day 29, check_27bb3d4d71c2_23 .day 30, check_27bb3d4d71c2_23 .day 31, check_27bb3d4d71c2_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文
第二十五条　督学对责任区学校实施经常性督导结束后十日内，应当向教育督导机构提交工作报告；发现违法违规办学、侵犯师生合法权益、影响正常教育教学秩序或者危及师生人身安全等情况，应当及时督促学校和相关部门处理。
日数余量 · 「十日内」
-/
def check_27bb3d4d71c2_25 := remaining .day 10
theorem rule_27bb3d4d71c2_25 (used : Nat) :
    (∃ r : Int, check_27bb3d4d71c2_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_27bb3d4d71c2_25 .day 9, check_27bb3d4d71c2_25 .day 10, check_27bb3d4d71c2_25 .day 11, check_27bb3d4d71c2_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文
第二十六条　教育督导机构发现被督导单位有下列情形之一的，可以约谈被督导单位相关负责人：
（一）贯彻教育法律、法规、规章和国家教育方针政策不力；
（二）办学行为不规范；
（三）教育教学质量明显下降；
（四）校园安全问题较多；
（五）不接受教育督导；
（六）不履行、不完全履行或者不正确履行教育职责的其他情形。
任一情形 · 「教育督导机构发现被督导单位有下列情形之一的，可以约谈被督导单位相关负责人：」
-/
def check_27bb3d4d71c2_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_27bb3d4d71c2_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_27bb3d4d71c2_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_27bb3d4d71c2_26, and_assoc]
example : (check_27bb3d4d71c2_26 false false false false false false, check_27bb3d4d71c2_26 false false false false false true, check_27bb3d4d71c2_26 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文
第二十九条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_27bb3d4d71c2_29 := reached 20221001
theorem rule_27bb3d4d71c2_29 (d : Nat) (h : check_27bb3d4d71c2_29 d) (later : Nat) (le : d ≤ later) :
    check_27bb3d4d71c2_29 later := reached_later h le
example : ¬ check_27bb3d4d71c2_29 20220930 ∧ check_27bb3d4d71c2_29 20221001 := by
  unfold check_27bb3d4d71c2_29 reached
  decide

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文
第六十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_a5742c337488_64 := reached 20230101
theorem rule_a5742c337488_64 (d : Nat) (h : check_a5742c337488_64 d) (later : Nat) (le : d ≤ later) :
    check_a5742c337488_64 later := reached_later h le
example : ¬ check_a5742c337488_64 20221231 ∧ check_a5742c337488_64 20230101 := by
  unfold check_a5742c337488_64 reached
  decide

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文
第二十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_7fc4d16f0a1f_22 := reached 20230101
theorem rule_7fc4d16f0a1f_22 (d : Nat) (h : check_7fc4d16f0a1f_22 d) (later : Nat) (le : d ≤ later) :
    check_7fc4d16f0a1f_22 later := reached_later h le
example : ¬ check_7fc4d16f0a1f_22 20221231 ∧ check_7fc4d16f0a1f_22 20230101 := by
  unfold check_7fc4d16f0a1f_22 reached
  decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文
第四十条　文物的拍卖经营活动，由依法取得文物拍卖许可证的拍卖企业进行。文物拍卖许可证由省人民政府文物行政部门颁发。
文物拍卖企业不得从事文物销售经营活动，不得设立文物销售单位。
文物拍卖企业拍卖的文物，在拍卖前应当经省人民政府文物行政部门审核。省人民政府文物行政部门应当在二十日内完成审核，并报国务院文物行政部门备案。
日数余量 · 「二十日内」
-/
def check_b8ccdbd0218a_40 := remaining .day 20
theorem rule_b8ccdbd0218a_40 (used : Nat) :
    (∃ r : Int, check_b8ccdbd0218a_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b8ccdbd0218a_40 .day 19, check_b8ccdbd0218a_40 .day 20, check_b8ccdbd0218a_40 .day 21, check_b8ccdbd0218a_40 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文
第四十一条　文物销售单位购买、销售文物和文物拍卖企业拍卖文物的，应当按照国家有关规定记录，并于销售、拍卖文物后三十日内报省人民政府文物行政部门备案。
文物拍卖企业从境外征集文物拍卖标的或者买受人将文物携运出境的，应当依法办理文物进出境审核手续。
日数余量 · 「三十日内」
-/
def check_b8ccdbd0218a_41 := remaining .day 30
theorem rule_b8ccdbd0218a_41 (used : Nat) :
    (∃ r : Int, check_b8ccdbd0218a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b8ccdbd0218a_41 .day 29, check_b8ccdbd0218a_41 .day 30, check_b8ccdbd0218a_41 .day 31, check_b8ccdbd0218a_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文
第五十九条　违反本条例规定，在文物保护单位的保护范围内举办焰火晚会的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下罚款；燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款，构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b8ccdbd0218a_59 := inBand 1000000 5000000
theorem rule_b8ccdbd0218a_59 (fen : Nat) :
    check_b8ccdbd0218a_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b8ccdbd0218a_59 999999, check_b8ccdbd0218a_59 1000000, check_b8ccdbd0218a_59 5000000, check_b8ccdbd0218a_59 5000001) =
    (false, true, true, false) := by decide

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文
第四十七条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_42fac611b41c_47 := reached 20241101
theorem rule_42fac611b41c_47 (d : Nat) (h : check_42fac611b41c_47 d) (later : Nat) (le : d ≤ later) :
    check_42fac611b41c_47 later := reached_later h le
example : ¬ check_42fac611b41c_47 20241031 ∧ check_42fac611b41c_47 20241101 := by
  unfold check_42fac611b41c_47 reached
  decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文
第五十五条　违反本条例第三十三条第二款、第三十六条第三款规定的，由旅游管理部门责令改正，给予警告，可并处三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_d1eefdaebe9d_55 := inBand 300000 1000000
theorem rule_d1eefdaebe9d_55 (fen : Nat) :
    check_d1eefdaebe9d_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_d1eefdaebe9d_55 299999, check_d1eefdaebe9d_55 300000, check_d1eefdaebe9d_55 1000000, check_d1eefdaebe9d_55 1000001) =
    (false, true, true, false) := by decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文
第五十六条　违反本条例第四十条第一款规定的，由旅游管理部门责令限期改正;逾期不改正的，责令停业整顿十五天至三十天，可并处五千元以上二万元以下的罚款;情节严重的，吊销《旅行社业务经营许可证》。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_d1eefdaebe9d_56 := inBand 500000 2000000
theorem rule_d1eefdaebe9d_56 (fen : Nat) :
    check_d1eefdaebe9d_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d1eefdaebe9d_56 499999, check_d1eefdaebe9d_56 500000, check_d1eefdaebe9d_56 2000000, check_d1eefdaebe9d_56 2000001) =
    (false, true, true, false) := by decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文
第五十七条　违反本条例第四十三条第二款规定，未取得本省颁发的导游证的人员从事旅游景区、景点导游活动的，由旅游管理部门责令改正，处以一千元以上三万元以下的罚款;有违法所得的，并处没收违法所得。
有景区、景点导游证的人员未经所在单位委派，从事旅游景区、景点导游活动的，由旅游管理部门责令改正，处以五百元以上一千元以下的罚款;有违法所得的，并处没收违法所得。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_d1eefdaebe9d_57 := inBand 100000 3000000
theorem rule_d1eefdaebe9d_57 (fen : Nat) :
    check_d1eefdaebe9d_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_d1eefdaebe9d_57 99999, check_d1eefdaebe9d_57 100000, check_d1eefdaebe9d_57 3000000, check_d1eefdaebe9d_57 3000001) =
    (false, true, true, false) := by decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文
第五十八条　违反本条例第四十三条第三款规定的，由旅游管理部门责令改正，处以一千元以上三万元以下的罚款;有违法所得的，并处没收违法所得;情节严重的，由省人民政府管理旅游工作的部门吊销导游证并予以公告;对委派该导游人员的旅行社或者所在单位给予警告直至责令其停业整顿。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_d1eefdaebe9d_58 := inBand 100000 3000000
theorem rule_d1eefdaebe9d_58 (fen : Nat) :
    check_d1eefdaebe9d_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_d1eefdaebe9d_58 99999, check_d1eefdaebe9d_58 100000, check_d1eefdaebe9d_58 3000000, check_d1eefdaebe9d_58 3000001) =
    (false, true, true, false) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文
第九条　使用无线电频率应当依法取得许可。
在跨设区的市使用通信和服务的无线电频率，由省无线电管理机构实施许可；在设区的市使用通信和服务的无线电频率，由派出机构实施许可。
无线电管理机构应当自受理申请之日起二十日内作出是否许可的决定。准予许可的，应当自作出决定之日起十日内向申请人颁发无线电频率使用许可证；不予许可的，应当书面通知申请人并说明理由。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_86d81edf253f_9 := remaining .day 20
theorem rule_86d81edf253f_9 (used : Nat) :
    (∃ r : Int, check_86d81edf253f_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_86d81edf253f_9 .day 19, check_86d81edf253f_9 .day 20, check_86d81edf253f_9 .day 21, check_86d81edf253f_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文
第十六条　无线电管理机构应当自受理申请之日起三十日内审查完毕，作出是否许可的决定。准予许可的，颁发无线电台（站）执照，需要使用无线电台识别码的，同时核发无线电台识别码；不予许可的，应当书面通知申请人并说明理由。
无线电台（站）需要变更或者增加无线电台识别码的，由无线电管理机构核发。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_86d81edf253f_16 := remaining .day 30
theorem rule_86d81edf253f_16 (used : Nat) :
    (∃ r : Int, check_86d81edf253f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_86d81edf253f_16 .day 29, check_86d81edf253f_16 .day 30, check_86d81edf253f_16 .day 31, check_86d81edf253f_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文
第三十八条　违反本条例规定，在高山、高楼、高塔上设置、使用无线电台（站）的单位，接纳未经批准的无线电台（站）同址发射的，由无线电管理机构责令改正，没收违法所得；拒不改正的，并处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_86d81edf253f_38 := inBand 3000000 5000000
theorem rule_86d81edf253f_38 (fen : Nat) :
    check_86d81edf253f_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_86d81edf253f_38 2999999, check_86d81edf253f_38 3000000, check_86d81edf253f_38 5000000, check_86d81edf253f_38 5000001) =
    (false, true, true, false) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文
第三十九条　违反本条例规定，销售者擅自为销售的无线电发射设备设置频率的，由无线电管理机构予以警告；情节严重的，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_86d81edf253f_39 := inBand 1000000 3000000
theorem rule_86d81edf253f_39 (fen : Nat) :
    check_86d81edf253f_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_86d81edf253f_39 999999, check_86d81edf253f_39 1000000, check_86d81edf253f_39 3000000, check_86d81edf253f_39 3000001) =
    (false, true, true, false) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文
第二十六条　任何组织或者个人发现不利于未成年人身心健康或者侵犯未成年人合法权益的情形，都有权劝阻、制止或者向公安、民政、教育等部门提出检举、控告。
国家机关、村（居）民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人遭受或者疑似遭受侵害或者面临其他危险，有下列情形之一的，应当立即向公安、民政、教育等有关部门报告：
（一）未成年人的生殖器官或者隐私部位遭受或者疑似遭受非正常损伤的；
（二）不满十四周岁的女性未成年人遭受或者疑似遭受性侵害、怀孕、流产的；
（三）十四周岁以上女性未成年人遭受或者疑似遭受性侵害所致怀孕、流产的；
（四）未成年人身体存在多处损伤、严重营养不良、意识不清，存在或者疑似存在受到家庭暴力、欺凌、虐待、殴打或者被人麻醉等情形的；
（五）未成年人因自杀、自残、工伤、中毒、被人麻醉、殴打等非正常原因导致伤残、死亡的；
（六）未成年人吸食、注射毒品的；
（七）未成年人被遗弃或者长期处于无人照料状态的；
（八）未成年人来源不明、失踪或者被拐卖、收买的；
（九）未成年人被组织乞讨的；
（十）其他严重侵害未成年人身心健康的情形或者未成年人正在面临不法侵害危险的。
任一情形 · 「国家机关、村（居）民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人遭受或者疑似遭受侵害或者面临其他危险，有下列情形之一的，应当立即向公安、民政、教育等有关部门报告：」
-/
def check_cb49d8ffcad8_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_cb49d8ffcad8_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_cb49d8ffcad8_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_cb49d8ffcad8_26, and_assoc]
example : (check_cb49d8ffcad8_26 false false false false false false false false false false, check_cb49d8ffcad8_26 false false false false false false false false false true, check_cb49d8ffcad8_26 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文
第四十七条　县级以上人民政府应当依托12345政务服务热线，及时受理、转介有关未成年人权益保护的投诉、举报和建议，提供未成年人保护方面的咨询、帮助；依托12355青少年服务台，为未成年人提供心理健康、法律维权、安全保护等咨询服务。
县级以上人民政府民政、公安、教育等有关部门和单位接到投诉、控告、举报后，应当在三十日内提出处理意见并答复，法律、行政法规另有规定的除外；情况紧急的，应当先采取救助保护措施，并及时转介处置。
日数余量 · 「三十日内」
-/
def check_cb49d8ffcad8_47 := remaining .day 30
theorem rule_cb49d8ffcad8_47 (used : Nat) :
    (∃ r : Int, check_cb49d8ffcad8_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cb49d8ffcad8_47 .day 29, check_cb49d8ffcad8_47 .day 30, check_cb49d8ffcad8_47 .day 31, check_cb49d8ffcad8_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文
第六十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_cb49d8ffcad8_62 := reached 20240101
theorem rule_cb49d8ffcad8_62 (d : Nat) (h : check_cb49d8ffcad8_62 d) (later : Nat) (le : d ≤ later) :
    check_cb49d8ffcad8_62 later := reached_later h le
example : ¬ check_cb49d8ffcad8_62 20231231 ∧ check_cb49d8ffcad8_62 20240101 := by
  unfold check_cb49d8ffcad8_62 reached
  decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文
第十七条　村民代表的推选，可以在村民选举委员会推选产生后进行，也可以在新一届村民委员会选举产生后十日内进行。具体推选时间由村民会议或者上一届村民代表会议决定。
村民选举委员会或者新一届村民委员会应当组织村民推选村民代表，由推选产生的村民代表组成新一届村民代表会议。
村民代表每届任期三年，任期与本届村民委员会任期相同。村民代表出现缺额时，应当按照本届村民代表推选办法补充推选。
村民代表中应当有适当名额的妇女。多民族村民居住的村，应当有人数较少的民族的村民代表。
日数余量 · 「十日内」
-/
def check_f0dd1ae32a6b_17 := remaining .day 10
theorem rule_f0dd1ae32a6b_17 (used : Nat) :
    (∃ r : Int, check_f0dd1ae32a6b_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f0dd1ae32a6b_17 .day 9, check_f0dd1ae32a6b_17 .day 10, check_f0dd1ae32a6b_17 .day 11, check_f0dd1ae32a6b_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文
第四十一条　村民委员会产生后，村民委员会主任应当在五日内主持召开新一届村民委员会第一次会议。
日数余量 · 「五日内」
-/
def check_f0dd1ae32a6b_41 := remaining .day 5
theorem rule_f0dd1ae32a6b_41 (used : Nat) :
    (∃ r : Int, check_f0dd1ae32a6b_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f0dd1ae32a6b_41 .day 4, check_f0dd1ae32a6b_41 .day 5, check_f0dd1ae32a6b_41 .day 6, check_f0dd1ae32a6b_41 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文
第四十二条　村民委员会产生后，应当在十日内主持召开村民小组会议，推选或者直接投票选举村民小组长。直接投票选举的，参照本办法有关村民委员会选举的规定执行。
村民小组长的任期与村民委员会任期相同。
日数余量 · 「十日内」
-/
def check_f0dd1ae32a6b_42 := remaining .day 10
theorem rule_f0dd1ae32a6b_42 (used : Nat) :
    (∃ r : Int, check_f0dd1ae32a6b_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f0dd1ae32a6b_42 .day 9, check_f0dd1ae32a6b_42 .day 10, check_f0dd1ae32a6b_42 .day 11, check_f0dd1ae32a6b_42 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文
第四十三条　村民委员会产生后，应当在二十日内主持召开村民代表会议，在村民代表中直接投票选举产生村务公开监督小组。
日数余量 · 「二十日内」
-/
def check_f0dd1ae32a6b_43 := remaining .day 20
theorem rule_f0dd1ae32a6b_43 (used : Nat) :
    (∃ r : Int, check_f0dd1ae32a6b_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f0dd1ae32a6b_43 .day 19, check_f0dd1ae32a6b_43 .day 20, check_f0dd1ae32a6b_43 .day 21, check_f0dd1ae32a6b_43 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文
第五十一条　村民委员会成员在任职期间有下列情形之一的，其职务自行终止:
（一）丧失行为能力的;
（二）被判处刑罚的;
（三）被劳动教养的;
（四）村民会议或者村民代表会议对其履行职责情况民主评议，连续两次被评议不称职的;
（五）无正当理由连续三个月不履行职务的。
村民委员会成员职务终止后，村民委员会应当在五日内向全体村民公告。
日数余量 · 「五日内」
-/
def check_f0dd1ae32a6b_51 := remaining .day 5
theorem rule_f0dd1ae32a6b_51 (used : Nat) :
    (∃ r : Int, check_f0dd1ae32a6b_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f0dd1ae32a6b_51 .day 4, check_f0dd1ae32a6b_51 .day 5, check_f0dd1ae32a6b_51 .day 6, check_f0dd1ae32a6b_51 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文
第十五条　县级以上林业和草原主管部门应当在收到林木种子生产经营许可证的申请和有关材料之日起十五个工作日内办理完毕。对符合条件的核发许可证；不符合条件的应当书面说明理由，退还有关材料。
工作日数余量 · 「十五个工作日内」
-/
def check_a376b6d26471_15 := remaining .workday 15
theorem rule_a376b6d26471_15 (used : Nat) :
    (∃ r : Int, check_a376b6d26471_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a376b6d26471_15 .workday 14, check_a376b6d26471_15 .workday 15, check_a376b6d26471_15 .workday 16, check_a376b6d26471_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文
第十三条　地方标准草案经技术审查后，起草单位应当将地方标准草案、编制说明、技术审查意见等材料报省、设区的市人民政府有关行政主管部门审核。审核通过的，由有关行政主管部门报同级标准化行政主管部门。
省、设区的市人民政府标准化行政主管部门应当自收到地方标准报批材料之日起三十日内，对制定程序合法性、材料完整性以及编写规范性进行审核。审核通过的，编号发布；不予通过的，应当书面说明理由。
日数余量 · 「自收到地方标准报批材料之日起三十日内」
-/
def check_53ed42c2849c_13 := remaining .day 30
theorem rule_53ed42c2849c_13 (used : Nat) :
    (∃ r : Int, check_53ed42c2849c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53ed42c2849c_13 .day 29, check_53ed42c2849c_13 .day 30, check_53ed42c2849c_13 .day 31, check_53ed42c2849c_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文
第四十四条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_53ed42c2849c_44 := reached 20201201
theorem rule_53ed42c2849c_44 (d : Nat) (h : check_53ed42c2849c_44 d) (later : Nat) (le : d ≤ later) :
    check_53ed42c2849c_44 later := reached_later h le
example : ¬ check_53ed42c2849c_44 20201130 ∧ check_53ed42c2849c_44 20201201 := by
  unfold check_53ed42c2849c_44 reached
  decide

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文
第三十八条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_41982529919a_38 := reached 20230601
theorem rule_41982529919a_38 (d : Nat) (h : check_41982529919a_38 d) (later : Nat) (le : d ≤ later) :
    check_41982529919a_38 later := reached_later h le
example : ¬ check_41982529919a_38 20230531 ∧ check_41982529919a_38 20230601 := by
  unfold check_41982529919a_38 reached
  decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文
第十一条　森林、林木、林地以及其他土地的所有权人或者使用权人可以申请设立森林公园。申请设立森林公园应当具备下列条件：
（一）符合森林公园发展规划；
（二）森林覆盖率在百分之六十以上，其中城郊森林公园林木绿化率在百分之六十以上；
（三）森林公园面积：省级在二百公顷以上，市级在一百公顷以上，县级在三十公顷以上；
（四）森林风景资源质量等级：省级达到国家标准二级以上，市、县级达到国家标准三级以上，城郊森林公园可适当放宽标准；
（五）法律法规规定的其他条件。
全部条件 · 「申请设立森林公园应当具备下列条件：」
-/
def check_11f5a6be7026_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_11f5a6be7026_11 (x1 x2 x3 x4 x5 : Bool) :
    check_11f5a6be7026_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_11f5a6be7026_11, and_assoc]
example : (check_11f5a6be7026_11 true true true true true, check_11f5a6be7026_11 true true true true false, check_11f5a6be7026_11 false true true true true) =
    (true, false, false) := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文
第十五条　森林公园有下列情形之一的，原批准机关应当予以撤销并向社会公布：
（一）因管理不善或者不可抗力导致森林风景资源受到严重破坏，景观质量明显下降，达不到森林公园设立条件且无法恢复的；
（二）批准设立后三年内未进行建设，保护和管理措施得不到落实的；
（三）林地性质或者主要用途发生重大改变，无法继续保护和利用森林风景资源的；
（四）法律法规规定的应当予以撤销的其他情形。
任一情形 · 「森林公园有下列情形之一的，原批准机关应当予以撤销并向社会公布：」
-/
def check_11f5a6be7026_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_11f5a6be7026_15 (x1 x2 x3 x4 : Bool) :
    check_11f5a6be7026_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_11f5a6be7026_15, and_assoc]
example : (check_11f5a6be7026_15 false false false false, check_11f5a6be7026_15 false false false true, check_11f5a6be7026_15 true false false false) =
    (false, true, true) := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文
第二十八条　森林公园内禁止下列行为：
（一）开矿、采石、挖沙、取土、毁林开垦等；
（二）损毁高山草甸；
（三）在非指定区域使用明火；
（四）伤害或者擅自猎捕野生动物；
（五）采挖树木（苗）或者树根；
（六）擅自移动或者损毁园内设施、设备和游览服务标识；
（七）刻划、污损景物景观或者损毁林木、花草；
（八）随意丢弃垃圾；
（九）法律法规禁止的其他行为。
禁止行为 · 「森林公园内禁止下列行为：」
-/
def check_11f5a6be7026_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_11f5a6be7026_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_11f5a6be7026_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_11f5a6be7026_28, and_assoc]
example : (check_11f5a6be7026_28 false false false false false false false false false, check_11f5a6be7026_28 false false false false false false false false true, check_11f5a6be7026_28 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文
第三十八条　违反本条例第十三条第二款、第十四条第二款、第二十一条、第二十八条第二项规定的，由县级以上林业主管部门责令停止违法行为，有违法所得的没收违法所得；造成森林风景资源破坏的，责令恢复原状、赔偿损失，并处以十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_11f5a6be7026_38 := inBand 10000000 30000000
theorem rule_11f5a6be7026_38 (fen : Nat) :
    check_11f5a6be7026_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_11f5a6be7026_38 9999999, check_11f5a6be7026_38 10000000, check_11f5a6be7026_38 30000000, check_11f5a6be7026_38 30000001) =
    (false, true, true, false) := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文
第三十九条　违反本条例第二十八条第五项、第六项，第三十六条第二款规定的，由县级以上林业主管部门责令停止违法行为，有违法所得的没收违法所得，并处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_11f5a6be7026_39 := inBand 50000 500000
theorem rule_11f5a6be7026_39 (fen : Nat) :
    check_11f5a6be7026_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_11f5a6be7026_39 49999, check_11f5a6be7026_39 50000, check_11f5a6be7026_39 500000, check_11f5a6be7026_39 500001) =
    (false, true, true, false) := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文
第四十条　违反本条例第二十八条第七项、第八项，第三十六条第一款规定的，由森林公园管理单位责令停止违法行为，予以批评教育；拒不改正的，由县级以上林业主管部门处以五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_11f5a6be7026_40 := inBand 5000 20000
theorem rule_11f5a6be7026_40 (fen : Nat) :
    check_11f5a6be7026_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_11f5a6be7026_40 4999, check_11f5a6be7026_40 5000, check_11f5a6be7026_40 20000, check_11f5a6be7026_40 20001) =
    (false, true, true, false) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文
第四十五条　违反本条例规定，建设单位有下列行为之一的，由县级以上人民政府建设主管部门责令改正，处20万元以上50万元以下罚款:
（一）要求设计、施工单位违反民用建筑节能强制性标准进行设计、施工的;
（二）要求施工单位使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备的;
（三）使用列入禁止使用目录的技术、工艺、材料、设备的。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_fe8bf1208709_45 := inBand 20000000 50000000
theorem rule_fe8bf1208709_45 (fen : Nat) :
    check_fe8bf1208709_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_fe8bf1208709_45 19999999, check_fe8bf1208709_45 20000000, check_fe8bf1208709_45 50000000, check_fe8bf1208709_45 50000001) =
    (false, true, true, false) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文
第四十七条　违反本条例规定，设计单位未按照民用建筑节能强制性标准进行设计，或者使用列入禁止使用目录的技术、工艺、材料、设备的，由县级以上人民政府建设或者规划主管部门责令改正，处10万元以上30万元以下罚款;造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_fe8bf1208709_47 := inBand 10000000 30000000
theorem rule_fe8bf1208709_47 (fen : Nat) :
    check_fe8bf1208709_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_fe8bf1208709_47 9999999, check_fe8bf1208709_47 10000000, check_fe8bf1208709_47 30000000, check_fe8bf1208709_47 30000001) =
    (false, true, true, false) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文
第四十八条　违反本条例规定，施工图设计文件审查机构对不符合民用建筑节能强制性标准和可再生能源利用要求的施工图设计文件出具审查合格书的，由县级以上人民政府建设主管部门责令限期改正，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_fe8bf1208709_48 := inBand 1000000 5000000
theorem rule_fe8bf1208709_48 (fen : Nat) :
    check_fe8bf1208709_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fe8bf1208709_48 999999, check_fe8bf1208709_48 1000000, check_fe8bf1208709_48 5000000, check_fe8bf1208709_48 5000001) =
    (false, true, true, false) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文
第五十条　违反本条例规定，施工单位有下列行为之一的，由县级以上人民政府建设主管部门责令限期改正，处10万元以上20万元以下罚款:
（一）使用列入禁止使用目录的技术、工艺、材料、设备的;
（二）使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备的。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_fe8bf1208709_50 := inBand 10000000 20000000
theorem rule_fe8bf1208709_50 (fen : Nat) :
    check_fe8bf1208709_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_fe8bf1208709_50 9999999, check_fe8bf1208709_50 10000000, check_fe8bf1208709_50 20000000, check_fe8bf1208709_50 20000001) =
    (false, true, true, false) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文
第五十一条　违反本条例规定，监理单位发现施工单位未按照民用建筑节能强制性标准和施工图设计文件要求进行施工，不予制止或者制止无效未报告建设单位和有关主管部门的，由县级以上人民政府建设主管部门责令限期改正;逾期未改正的，处10万元以上30万元以下罚款;造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_fe8bf1208709_51 := inBand 10000000 30000000
theorem rule_fe8bf1208709_51 (fen : Nat) :
    check_fe8bf1208709_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_fe8bf1208709_51 9999999, check_fe8bf1208709_51 10000000, check_fe8bf1208709_51 30000000, check_fe8bf1208709_51 30000001) =
    (false, true, true, false) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文
第五十二条　违反本条例规定，建筑节能测评单位在测评过程中，不执行技术标准、技术规范或者出具虚假测评报告的，由县级以上人民政府建设主管部门处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_fe8bf1208709_52 := inBand 5000000 10000000
theorem rule_fe8bf1208709_52 (fen : Nat) :
    check_fe8bf1208709_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fe8bf1208709_52 4999999, check_fe8bf1208709_52 5000000, check_fe8bf1208709_52 10000000, check_fe8bf1208709_52 10000001) =
    (false, true, true, false) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文
第五十三条　违反本条例规定，房地产开发企业销售商品房，未向购买人明示所售商品房的能耗指标、节能措施和保护要求、保温工程保修期等信息的，由县级以上人民政府建设或者房地产主管部门责令限期改正;逾期未改正的，处3万元以上5万元以下罚款;对以上信息作虚假宣传的，由县级以上人民政府建设或者房地产主管部门处5万元以上20万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_fe8bf1208709_53 := inBand 3000000 5000000
theorem rule_fe8bf1208709_53 (fen : Nat) :
    check_fe8bf1208709_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_fe8bf1208709_53 2999999, check_fe8bf1208709_53 3000000, check_fe8bf1208709_53 5000000, check_fe8bf1208709_53 5000001) =
    (false, true, true, false) := by decide

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文
第四十条　民营企业有下列情形之一的，县级以上人民政府按照国家和省有关规定给予奖励：
（一）获批建设国家级或者省级创新平台的；
（二）自主创新研发，与高等学校、职业学校、科研机构等联合研发，取得重大科技成果或者促进重大科技成果转化的；
（三）参与国家重大科技项目攻关或者重点领域产业关键共性技术研发的；
（四）主导或者参与制定国际标准、国家标准、行业标准的；
（五）实施新技术、新产业、新业态、新模式成效显著的。
任一情形 · 「民营企业有下列情形之一的，县级以上人民政府按照国家和省有关规定给予奖励：」
-/
def check_f5bc3fadea96_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f5bc3fadea96_40 (x1 x2 x3 x4 x5 : Bool) :
    check_f5bc3fadea96_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f5bc3fadea96_40, and_assoc]
example : (check_f5bc3fadea96_40 false false false false false, check_f5bc3fadea96_40 false false false false true, check_f5bc3fadea96_40 true false false false false) =
    (false, true, true) := by decide

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文
第四十八条　县级以上人民政府和有关部门及其工作人员有下列行为之一的，依法依规追究责任：
（一）制定或者实施政策措施不依法平等对待民营企业和个体工商户的；
（二）制定涉及民营企业和个体工商户生产经营活动政策措施，不按照规定听取民营企业和个体工商户、协会商会意见的；
（三）违法收取目录清单以外行政事业性收费或者政府性基金收费的；
（四）不履行向市场主体依法作出的政策承诺以及依法订立的各类合同的；
（五）违约迟延支付民营企业和个体工商户的货物、工程、服务等账款的。
任一情形 · 「县级以上人民政府和有关部门及其工作人员有下列行为之一的，依法依规追究责任：」
-/
def check_f5bc3fadea96_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f5bc3fadea96_48 (x1 x2 x3 x4 x5 : Bool) :
    check_f5bc3fadea96_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f5bc3fadea96_48, and_assoc]
example : (check_f5bc3fadea96_48 false false false false false, check_f5bc3fadea96_48 false false false false true, check_f5bc3fadea96_48 true false false false false) =
    (false, true, true) := by decide

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文
第五十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_f5bc3fadea96_51 := reached 20240101
theorem rule_f5bc3fadea96_51 (d : Nat) (h : check_f5bc3fadea96_51 d) (later : Nat) (le : d ≤ later) :
    check_f5bc3fadea96_51 later := reached_later h le
example : ¬ check_f5bc3fadea96_51 20231231 ∧ check_f5bc3fadea96_51 20240101 := by
  unfold check_f5bc3fadea96_51 reached
  decide

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文
第二十三条　从事大气环境影响评价的单位进行工程建设项目大气环境影响评价时，使用的气象资料不符合国家气象技术标准的，由有关气象主管机构按照权限责令改正，给予警告，可以并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_8722c52b9c5c_23 := inBand 500000 5000000
theorem rule_8722c52b9c5c_23 (fen : Nat) :
    check_8722c52b9c5c_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8722c52b9c5c_23 499999, check_8722c52b9c5c_23 500000, check_8722c52b9c5c_23 5000000, check_8722c52b9c5c_23 5000001) =
    (false, true, true, false) := by decide

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文
第三十条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处1万元以上5万元以下的罚款;造成损失的，依法承担赔偿责任;构成犯罪的，依法追究刑事责任:
（一）在气象探测环境保护范围内从事危害气象探测环境活动的;
（二）侵占、损毁或者擅自移动气象灾害监测设施的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_19e7972f0834_30 := inBand 1000000 5000000
theorem rule_19e7972f0834_30 (fen : Nat) :
    check_19e7972f0834_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_19e7972f0834_30 999999, check_19e7972f0834_30 1000000, check_19e7972f0834_30 5000000, check_19e7972f0834_30 5000001) =
    (false, true, true, false) := by decide

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文
第三十一条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构或者其他有关部门责令停止违法行为，处3万元以上5万元以下的罚款;有违法所得的，没收违法所得;对单位或者个人造成损失的，依法承担赔偿责任:
（一）无资质证书或者超越资质许可范围从事防雷装置检测、防雷工程专业设计和施工的;
（二）在防雷装置检测、防雷工程专业设计和施工中弄虚作假的。
罚款区间 · 「3万元以上5万元以下的罚款」
-/
def check_19e7972f0834_31 := inBand 3000000 5000000
theorem rule_19e7972f0834_31 (fen : Nat) :
    check_19e7972f0834_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_19e7972f0834_31 2999999, check_19e7972f0834_31 3000000, check_19e7972f0834_31 5000000, check_19e7972f0834_31 5000001) =
    (false, true, true, false) := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文
第四十六条　在饮用水水源准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）建设易溶性、有毒有害废弃物暂存和转运站；
（四）从事采砂、毁林开荒等活动。
禁止行为 · 「在饮用水水源准保护区内禁止下列行为：」
-/
def check_13905b1b4cad_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_13905b1b4cad_46 (x1 x2 x3 x4 : Bool) :
    check_13905b1b4cad_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_13905b1b4cad_46, and_assoc]
example : (check_13905b1b4cad_46 false false false false, check_13905b1b4cad_46 false false false true, check_13905b1b4cad_46 true false false false) =
    (false, true, true) := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文
第五十七条　违反本条例规定，在饮用水水源准保护区建设易溶性、有毒有害废弃物暂存和转运站，或者在饮用水水源二级保护区内有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款：
（一）处置城镇生活垃圾；
（二）建设未采取防渗漏措施的城镇生活垃圾转运站；
（三）建设易溶性、有毒有害废弃物暂存和转运站，或者化工原料、危险化学品、矿物油类及有毒有害矿产品的堆放场所。
有前款第二、三项情形之一的，还应当报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_13905b1b4cad_57 := inBand 10000000 50000000
theorem rule_13905b1b4cad_57 (fen : Nat) :
    check_13905b1b4cad_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_13905b1b4cad_57 9999999, check_13905b1b4cad_57 10000000, check_13905b1b4cad_57 50000000, check_13905b1b4cad_57 50000001) =
    (false, true, true, false) := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文
第五十九条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_13905b1b4cad_59 := reached 20191001
theorem rule_13905b1b4cad_59 (d : Nat) (h : check_13905b1b4cad_59 d) (later : Nat) (le : d ≤ later) :
    check_13905b1b4cad_59 later := reached_later h le
example : ¬ check_13905b1b4cad_59 20190930 ∧ check_13905b1b4cad_59 20191001 := by
  unfold check_13905b1b4cad_59 reached
  decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文
第十七条　在地下水超采区以外的地区，除临时应急取水外，有下列情形之一的，水行政主管部门不得批准新增地下水取水指标或者开凿新井：
（一）公共供水管网覆盖范围内，并且供水能力和水质能够满足需要的；
（二）可以利用地表水或者非常规水供水的；
（三）无防止地下水资源污染措施和设备的。
任一情形 · 「在地下水超采区以外的地区，除临时应急取水外，有下列情形之一的，水行政主管部门不得批准新增地下水取水指标或者开凿新井：」
-/
def check_1afa8a0a96d5_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1afa8a0a96d5_17 (x1 x2 x3 : Bool) :
    check_1afa8a0a96d5_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1afa8a0a96d5_17, and_assoc]
example : (check_1afa8a0a96d5_17 false false false, check_1afa8a0a96d5_17 false false true, check_1afa8a0a96d5_17 true false false) =
    (false, true, true) := by decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文
第三十条　有下列情形之一的，县级以上人民政府水行政主管部门按照国家有关规定，可以对取水许可证持有人的取水量予以核减或者限制：
（一）由于自然原因使水源不能满足本地区正常供水的；
（二）社会总取水量增加又无法获得新水源的；
（三）地下水严重超采的；
（四）拒不执行非常规水配置方案的；
（五）其他需要核减或者限制取水量的。
任一情形 · 「有下列情形之一的，县级以上人民政府水行政主管部门按照国家有关规定，可以对取水许可证持有人的取水量予以核减或者限制：」
-/
def check_1afa8a0a96d5_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1afa8a0a96d5_30 (x1 x2 x3 x4 x5 : Bool) :
    check_1afa8a0a96d5_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1afa8a0a96d5_30, and_assoc]
example : (check_1afa8a0a96d5_30 false false false false false, check_1afa8a0a96d5_30 false false false false true, check_1afa8a0a96d5_30 true false false false false) =
    (false, true, true) := by decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文
第五十一条　违反本条例规定，有下列行为之一的，依法给予处罚：
（一）未经批准擅自取水的；
（二）拒不缴纳、拖延缴纳或者拖欠水资源税的。
任一情形 · 「违反本条例规定，有下列行为之一的，依法给予处罚：」
-/
def check_1afa8a0a96d5_51 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1afa8a0a96d5_51 (x1 x2 : Bool) :
    check_1afa8a0a96d5_51 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1afa8a0a96d5_51]
example : (check_1afa8a0a96d5_51 false false, check_1afa8a0a96d5_51 false true, check_1afa8a0a96d5_51 true false) =
    (false, true, true) := by decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文
第五十三条　违反本条例规定，擅自为未办理取水许可的单位或者个人凿井的，由县级以上人民政府水行政主管部门责令停止违法行为，可以并处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_1afa8a0a96d5_53 := inBand 300000 3000000
theorem rule_1afa8a0a96d5_53 (fen : Nat) :
    check_1afa8a0a96d5_53 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_1afa8a0a96d5_53 299999, check_1afa8a0a96d5_53 300000, check_1afa8a0a96d5_53 3000000, check_1afa8a0a96d5_53 3000001) =
    (false, true, true, false) := by decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文
第五十四条　违反本条例规定，擅自改变取水许可证载明事项的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，可并处二万元以上十万元以下罚款；逾期拒不改正或者情节严重的，吊销取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_1afa8a0a96d5_54 := inBand 2000000 10000000
theorem rule_1afa8a0a96d5_54 (fen : Nat) :
    check_1afa8a0a96d5_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1afa8a0a96d5_54 1999999, check_1afa8a0a96d5_54 2000000, check_1afa8a0a96d5_54 10000000, check_1afa8a0a96d5_54 10000001) =
    (false, true, true, false) := by decide

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文
第十九条　在永久性生态公益林范围内禁止下列行为：
（一）商业性采伐；
（二）采脂、割漆、剥树皮、掘根；
（三）开垦、采土、采石、采砂；
（四）新建公共墓地、露天采矿；
（五）破坏或者擅自移动永久性生态公益林保护设施和界桩、标牌；
（六）其他破坏永久性生态公益林的行为。
禁止行为 · 「在永久性生态公益林范围内禁止下列行为：」
-/
def check_52ff6c746df4_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_52ff6c746df4_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_52ff6c746df4_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_52ff6c746df4_19, and_assoc]
example : (check_52ff6c746df4_19 false false false false false false, check_52ff6c746df4_19 false false false false false true, check_52ff6c746df4_19 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文
第三十八条　违反本条例规定，有下列行为之一的，由上一级人民政府林业主管部门责令纠正，依法对直接负责的主管人员和其他责任人员给予处分：
（一）弄虚作假改变永久性生态公益林范围的；
（二）擅自变更永久性生态公益林保护实施方案的；
（三）商业性采伐永久性生态公益林的；
（四）过度开展非木质资源开发利用的；
（五）永久性生态公益林保护管理工作中的其他失职渎职行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由上一级人民政府林业主管部门责令纠正，依法对直接负责的主管人员和其他责任人员给予处分：」
-/
def check_52ff6c746df4_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52ff6c746df4_38 (x1 x2 x3 x4 x5 : Bool) :
    check_52ff6c746df4_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52ff6c746df4_38, and_assoc]
example : (check_52ff6c746df4_38 false false false false false, check_52ff6c746df4_38 false false false false true, check_52ff6c746df4_38 true false false false false) =
    (false, true, true) := by decide

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文
第二十条　违反本条例规定，在重点保护区范围内随意倾倒建筑垃圾的，由县级以上人民政府环境保护行政主管部门责令改正，并处500元以上5000元以下的罚款;在重点保护区范围内随意倾倒各种工业废弃物的，由县级以上人民政府环境保护行政主管部门责令改正，并处5000元以上5万元以下的罚款。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_e47aae4d68ce_20 := inBand 50000 500000
theorem rule_e47aae4d68ce_20 (fen : Nat) :
    check_e47aae4d68ce_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e47aae4d68ce_20 49999, check_e47aae4d68ce_20 50000, check_e47aae4d68ce_20 500000, check_e47aae4d68ce_20 500001) =
    (false, true, true, false) := by decide

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文
第二十一条　违反本条例规定，在重点保护区范围内从事影响水工程运行和危害水工程安全的采矿、取土等活动的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，并处1万元以上5万元以下的罚款;违反治安管理行为的，由公安机关依法给予治安管理处罚;构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_e47aae4d68ce_21 := inBand 1000000 5000000
theorem rule_e47aae4d68ce_21 (fen : Nat) :
    check_e47aae4d68ce_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e47aae4d68ce_21 999999, check_e47aae4d68ce_21 1000000, check_e47aae4d68ce_21 5000000, check_e47aae4d68ce_21 5000001) =
    (false, true, true, false) := by decide

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文
第三十条　违反本条例规定，未依法取得排污许可证排放水污染物的，由县级以上人民政府环境保护主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_65a5093646bd_30 := inBand 10000000 100000000
theorem rule_65a5093646bd_30 (fen : Nat) :
    check_65a5093646bd_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_65a5093646bd_30 9999999, check_65a5093646bd_30 10000000, check_65a5093646bd_30 100000000, check_65a5093646bd_30 100000001) =
    (false, true, true, false) := by decide

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文
第三十一条　违反本条例规定，设置排污口的排污单位，未按照规定安装自动在线监测装置，或者擅自拆除、改造、停止运行自动在线监测装置的，由县级以上人民政府环境保护主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_65a5093646bd_31 := inBand 2000000 20000000
theorem rule_65a5093646bd_31 (fen : Nat) :
    check_65a5093646bd_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_65a5093646bd_31 1999999, check_65a5093646bd_31 2000000, check_65a5093646bd_31 20000000, check_65a5093646bd_31 20000001) =
    (false, true, true, false) := by decide

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款；逾期不采取治理措施的，环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）倾倒垃圾、废渣等固体废物的；
（二）浸泡、清洗、丢弃装贮过油类、有毒污染物的车辆与器具的；
（三）排放油类的；
（四）排放焦油渣、剧毒废液的。
有前款第一项、第二项行为之一的，处二万元以上二十万元以下的罚款；有前款第三项、第四项行为之一的，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_65a5093646bd_33 := inBand 2000000 20000000
theorem rule_65a5093646bd_33 (fen : Nat) :
    check_65a5093646bd_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_65a5093646bd_33 1999999, check_65a5093646bd_33 2000000, check_65a5093646bd_33 20000000, check_65a5093646bd_33 20000001) =
    (false, true, true, false) := by decide

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文
第四十七条　违反本条例规定，擅自在河道保护范围内建设拦河、跨河建筑物、构筑物，铺设跨河管道、电缆的，由县级以上人民政府水行政主管部门责令停止违法行为，限期拆除；逾期不拆除的，依法强行拆除，所需费用由违法行为人承担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_900383ee45fc_47 := inBand 1000000 10000000
theorem rule_900383ee45fc_47 (fen : Nat) :
    check_900383ee45fc_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_900383ee45fc_47 999999, check_900383ee45fc_47 1000000, check_900383ee45fc_47 10000000, check_900383ee45fc_47 10000001) =
    (false, true, true, false) := by decide

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文
第三十二条　违反本条例规定，未经水行政主管部门对其工程建设方案审查同意或者未按照有关水行政主管部门审查批准的位置、界限，在河道管理范围内从事工程设施建设活动的，由县级以上人民政府水行政主管部门责令停止违法行为，补办审查同意或者审查批准手续；工程设施建设严重影响防洪的，责令限期拆除，逾期不拆除的，依法强行拆除，所需费用由建设单位承担；影响行洪但尚可采取补救措施的，责令限期采取补救措施，可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5fd285067b00_32 := inBand 2000000 10000000
theorem rule_5fd285067b00_32 (fen : Nat) :
    check_5fd285067b00_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5fd285067b00_32 1999999, check_5fd285067b00_32 2000000, check_5fd285067b00_32 10000000, check_5fd285067b00_32 10000001) =
    (false, true, true, false) := by decide

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文
第三十四条　违反本条例规定，在河道管理范围内种植阻碍行洪的高杆农作物、芦苇、杞柳、荻柴和树木，设置拦河渔具的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5fd285067b00_34 := inBand 1000000 5000000
theorem rule_5fd285067b00_34 (fen : Nat) :
    check_5fd285067b00_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5fd285067b00_34 999999, check_5fd285067b00_34 1000000, check_5fd285067b00_34 5000000, check_5fd285067b00_34 5000001) =
    (false, true, true, false) := by decide

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文
第三十五条　违反本条例规定，在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，可以处五千元以上五万元以下罚款。
违反本条例规定，在堤防和护堤地开采地下资源、进行考古发掘以及开展集市贸易活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，可以处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5fd285067b00_35 := inBand 500000 5000000
theorem rule_5fd285067b00_35 (fen : Nat) :
    check_5fd285067b00_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5fd285067b00_35 499999, check_5fd285067b00_35 500000, check_5fd285067b00_35 5000000, check_5fd285067b00_35 5000001) =
    (false, true, true, false) := by decide

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文
第三十七条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_5fd285067b00_37 := reached 20231201
theorem rule_5fd285067b00_37 (d : Nat) (h : check_5fd285067b00_37 d) (later : Nat) (le : d ≤ later) :
    check_5fd285067b00_37 later := reached_later h le
example : ¬ check_5fd285067b00_37 20231130 ∧ check_5fd285067b00_37 20231201 := by
  unfold check_5fd285067b00_37 reached
  decide

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文
第三十一条　违反本条例规定，在泉域重点保护区内擅自打井、挖泉、截流、引水的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_24e5e4512db4_31 := inBand 2000000 10000000
theorem rule_24e5e4512db4_31 (fen : Nat) :
    check_24e5e4512db4_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_24e5e4512db4_31 1999999, check_24e5e4512db4_31 2000000, check_24e5e4512db4_31 10000000, check_24e5e4512db4_31 10000001) =
    (false, true, true, false) := by decide

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文
第三十二条　违反本条例规定，取水单位和个人拒绝提供监测数据或者提供虚假监测数据的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，处一万元以上二万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_24e5e4512db4_32 := inBand 1000000 2000000
theorem rule_24e5e4512db4_32 (fen : Nat) :
    check_24e5e4512db4_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_24e5e4512db4_32 999999, check_24e5e4512db4_32 1000000, check_24e5e4512db4_32 2000000, check_24e5e4512db4_32 2000001) =
    (false, true, true, false) := by decide

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文
第三十五条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_24e5e4512db4_35 := reached 20221201
theorem rule_24e5e4512db4_35 (d : Nat) (h : check_24e5e4512db4_35 d) (later : Nat) (le : d ≤ later) :
    check_24e5e4512db4_35 later := reached_later h le
example : ¬ check_24e5e4512db4_35 20221130 ∧ check_24e5e4512db4_35 20221201 := by
  unfold check_24e5e4512db4_35 reached
  decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第十二条　有下列情形之一的，当事人申请法律援助不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（五）刑事案件的未成年被害人主张相关权益；
（六）进城务工人员请求支付劳动报酬或者工伤事故人身损害赔偿；
（七）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一的，当事人申请法律援助不受经济困难条件的限制：」
-/
def check_5b0efa5aada2_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5b0efa5aada2_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5b0efa5aada2_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5b0efa5aada2_12, and_assoc]
example : (check_5b0efa5aada2_12 false false false false false false false, check_5b0efa5aada2_12 false false false false false false true, check_5b0efa5aada2_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第十三条　刑事案件的犯罪嫌疑人、被告人符合法定情形且没有委托辩护人的，人民法院、人民检察院、公安机关应当自发现之日起三日内，书面通知所在地法律援助机构指派律师为其提供辩护。
其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院可以通知法律援助机构指派律师担任辩护人。
日数余量 · 「自发现之日起三日内」
-/
def check_5b0efa5aada2_13 := remaining .day 3
theorem rule_5b0efa5aada2_13 (used : Nat) :
    (∃ r : Int, check_5b0efa5aada2_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5b0efa5aada2_13 .day 2, check_5b0efa5aada2_13 .day 3, check_5b0efa5aada2_13 .day 4, check_5b0efa5aada2_13 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第二十二条　人民法院、人民检察院、公安机关办理刑事案件，发现有通知辩护或者通知代理情形的，应当将法律援助通知文书、采取强制措施决定书或者立案决定书、起诉意见书、起诉书副本、判决书、裁定书等相关法律文书送达法律援助机构。法律援助机构收到通知后，应当在三日内指派律师并通知相关机关。
人民法院决定开庭审理的，除适用简易程序或者速裁程序审理的以外，应当在开庭十日前将前款相关材料送达法律援助机构。
日数余量 · 「三日内」
-/
def check_5b0efa5aada2_22 := remaining .day 3
theorem rule_5b0efa5aada2_22 (used : Nat) :
    (∃ r : Int, check_5b0efa5aada2_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5b0efa5aada2_22 .day 2, check_5b0efa5aada2_22 .day 3, check_5b0efa5aada2_22 .day 4, check_5b0efa5aada2_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第二十四条　法律援助机构应当自作出给予法律援助决定之日起三日内指派或者安排法律援助人员，并将法律援助人员姓名、联系方式告知相关机关和受援人。
对于未成年受援人，法律援助机构应当指派熟悉未成年人身心特点的律师担任辩护人或者代理人。
日数余量 · 「自作出给予法律援助决定之日起三日内」
-/
def check_5b0efa5aada2_24 := remaining .day 3
theorem rule_5b0efa5aada2_24 (used : Nat) :
    (∃ r : Int, check_5b0efa5aada2_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5b0efa5aada2_24 .day 2, check_5b0efa5aada2_24 .day 3, check_5b0efa5aada2_24 .day 4, check_5b0efa5aada2_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第二十五条　申请事项属于下列情形之一的，法律援助机构可以决定先行提供法律服务：
（一）距法定时效或者期限届满不足七日，需要及时提起诉讼或者申请仲裁、行政复议；
（二）需要立即申请财产保全、证据保全或者先予执行；
（三）法律、法规、规章规定的其他情形。
受援人应当在法律援助机构作出给予法律援助决定之日起七日内，补交规定的申请材料。受援人未在规定的期限内补交申请材料，或者经审查不符合法律援助条件的，法律援助机构应当终止法律援助。
日数余量 · 「七日内」
-/
def check_5b0efa5aada2_25 := remaining .day 7
theorem rule_5b0efa5aada2_25 (used : Nat) :
    (∃ r : Int, check_5b0efa5aada2_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5b0efa5aada2_25 .day 6, check_5b0efa5aada2_25 .day 7, check_5b0efa5aada2_25 .day 8, check_5b0efa5aada2_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第二十八条　有下列情形之一的，法律援助机构应当作出终止法律援助的决定：
（一）受援人以欺骗或者其他不正当手段获得法律援助；
（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据、材料；
（三）受援人利用法律援助从事违法活动；
（四）受援人的经济状况发生变化，不再符合法律援助条件；
（五）案件终止审理或者已经被撤销；
（六）受援人自行委托律师或者其他代理人；
（七）受援人有正当理由要求终止法律援助；
（八）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，法律援助机构应当作出终止法律援助的决定：」
-/
def check_5b0efa5aada2_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5b0efa5aada2_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5b0efa5aada2_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5b0efa5aada2_28, and_assoc]
example : (check_5b0efa5aada2_28 false false false false false false false false, check_5b0efa5aada2_28 false false false false false false false true, check_5b0efa5aada2_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第二十九条　申请人、受援人对法律援助机构不予法律援助、终止法律援助的决定有异议的，自收到决定之日起十五日内，可以向设立该法律援助机构的司法行政部门提出。
司法行政部门应当自收到异议之日起五日内作出维持法律援助机构决定或者责令法律援助机构改正的决定，并书面告知申请人、受援人。
日数余量 · 「自收到决定之日起十五日内」
-/
def check_5b0efa5aada2_29 := remaining .day 15
theorem rule_5b0efa5aada2_29 (used : Nat) :
    (∃ r : Int, check_5b0efa5aada2_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5b0efa5aada2_29 .day 14, check_5b0efa5aada2_29 .day 15, check_5b0efa5aada2_29 .day 16, check_5b0efa5aada2_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第三十条　法律援助案件办理结束后，法律援助人员应当及时向法律援助机构报告，并自结案之日起三十日内向法律援助机构提交有关法律文书副本或者复印件、结案报告等归档材料。
法律援助机构应当自收到归档材料之日起十五日内进行审查，对不符合规定的，要求及时补正。
日数余量 · 「自结案之日起三十日内」
-/
def check_5b0efa5aada2_30 := remaining .day 30
theorem rule_5b0efa5aada2_30 (used : Nat) :
    (∃ r : Int, check_5b0efa5aada2_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5b0efa5aada2_30 .day 29, check_5b0efa5aada2_30 .day 30, check_5b0efa5aada2_30 .day 31, check_5b0efa5aada2_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第三十四条　法律援助人员应当依法履行职责，及时为受援人提供符合标准的法律援助服务，维护受援人的合法权益。
法律援助人员有下列情形之一的，受援人可以申请更换法律援助人员：
（一）怠于履行法律援助义务；
（二）擅自终止或者转交他人办理法律援助事项；
（三）泄露在办理法律援助过程中知悉的国家秘密、商业秘密和个人隐私；
（四）收取受援人财物或者谋取不正当利益；
（五）指使、煽动、教唆、诱导受援人采取非法手段解决争议和纠纷；
（六）与他人恶意串通侵害受援人合法权益；
（七）法律、法规、规章规定的其他情形。
法律援助机构应当自受理申请之日起五日内决定是否更换法律援助人员，并告知受援人。
日数余量 · 「自受理申请之日起五日内」
-/
def check_5b0efa5aada2_34 := remaining .day 5
theorem rule_5b0efa5aada2_34 (used : Nat) :
    (∃ r : Int, check_5b0efa5aada2_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5b0efa5aada2_34 .day 4, check_5b0efa5aada2_34 .day 5, check_5b0efa5aada2_34 .day 6, check_5b0efa5aada2_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第四十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_5b0efa5aada2_42 := reached 20250101
theorem rule_5b0efa5aada2_42 (d : Nat) (h : check_5b0efa5aada2_42 d) (later : Nat) (le : d ≤ later) :
    check_5b0efa5aada2_42 later := reached_later h le
example : ¬ check_5b0efa5aada2_42 20241231 ∧ check_5b0efa5aada2_42 20250101 := by
  unfold check_5b0efa5aada2_42 reached
  decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文
第二十二条　经营者采用网络、电视、电话、邮购等方式提供商品或者服务的，应当保证商品或者服务的质量、性能等与宣传相一致，并按照承诺的时限提供商品或者服务。
消费者收到商品之日起七日内有权无理由退货，法律、行政法规另有规定的除外。
依法不适用无理由退货的商品，经营者应当明确标注，并在商品销售过程中设置显著的提示环节。
日数余量 · 「七日内」
-/
def check_1e40c6ff9d63_22 := remaining .day 7
theorem rule_1e40c6ff9d63_22 (used : Nat) :
    (∃ r : Int, check_1e40c6ff9d63_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1e40c6ff9d63_22 .day 6, check_1e40c6ff9d63_22 .day 7, check_1e40c6ff9d63_22 .day 8, check_1e40c6ff9d63_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文
第三十七条　有关行政部门收到消费者投诉后，应当在七个工作日内予以处理并告知消费者。决定受理的，应当依法组织调解、指导和解；不予受理的，应当向消费者说明理由；对不属于本部门主管或者管辖的，应当及时告知消费者向其他有关行政部门投诉。
有关行政部门组织调解的，应当自受理之日起四十五个工作日内终结；在处理投诉过程中发现经营者涉嫌违法经营的，应当依法查处。
工作日数余量 · 「七个工作日内」
-/
def check_1e40c6ff9d63_37 := remaining .workday 7
theorem rule_1e40c6ff9d63_37 (used : Nat) :
    (∃ r : Int, check_1e40c6ff9d63_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1e40c6ff9d63_37 .workday 6, check_1e40c6ff9d63_37 .workday 7, check_1e40c6ff9d63_37 .workday 8, check_1e40c6ff9d63_37 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文
第四十三条　违反本条例第十七条第二款规定，未在市场主要出入口等显著位置设置经检定合格的公用计量器具的，由市场监督管理部门责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_1e40c6ff9d63_43 := inBand 50000 500000
theorem rule_1e40c6ff9d63_43 (fen : Nat) :
    check_1e40c6ff9d63_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1e40c6ff9d63_43 49999, check_1e40c6ff9d63_43 50000, check_1e40c6ff9d63_43 500000, check_1e40c6ff9d63_43 500001) =
    (false, true, true, false) := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文
第四十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_1e40c6ff9d63_47 := reached 20240101
theorem rule_1e40c6ff9d63_47 (d : Nat) (h : check_1e40c6ff9d63_47 d) (later : Nat) (le : d ≤ later) :
    check_1e40c6ff9d63_47 later := reached_later h le
example : ¬ check_1e40c6ff9d63_47 20231231 ∧ check_1e40c6ff9d63_47 20240101 := by
  unfold check_1e40c6ff9d63_47 reached
  decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文
第五十九条　违反本条例第二十二条第一款规定，消防技术服务机构冒用、借用、租用消防设施操作员职业资格证书从事消防技术服务活动的，由消防救援机构责令改正，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_926a84e4ae54_59 := inBand 1000000 2000000
theorem rule_926a84e4ae54_59 (fen : Nat) :
    check_926a84e4ae54_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_926a84e4ae54_59 999999, check_926a84e4ae54_59 1000000, check_926a84e4ae54_59 2000000, check_926a84e4ae54_59 2000001) =
    (false, true, true, false) := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文
第六十条　违反本条例第二十二条第二款规定，未取得消防职业资格证书的人员擅自从事消防技术服务活动的，由消防救援机构责令改正，有违法所得的，没收违法所得；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_926a84e4ae54_60 := inBand 100000 500000
theorem rule_926a84e4ae54_60 (fen : Nat) :
    check_926a84e4ae54_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_926a84e4ae54_60 99999, check_926a84e4ae54_60 100000, check_926a84e4ae54_60 500000, check_926a84e4ae54_60 500001) =
    (false, true, true, false) := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文
第六十一条　违反本条例第二十八条第三款规定，在民用建筑的公共门厅、疏散走道、楼梯间、安全出口以及其他不符合消防安全要求的室内场所停放电动自行车和电动摩托车或者为其充电，携带电动自行车、电动摩托车及其电池进入电梯轿厢，由消防救援机构或者乡镇人民政府、街道办事处责令改正；拒不改正的，对经营性单位和个人处一千元以上五千元以下罚款，对非经营性单位和个人处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_926a84e4ae54_61 := inBand 100000 500000
theorem rule_926a84e4ae54_61 (fen : Nat) :
    check_926a84e4ae54_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_926a84e4ae54_61 99999, check_926a84e4ae54_61 100000, check_926a84e4ae54_61 500000, check_926a84e4ae54_61 500001) =
    (false, true, true, false) := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文
第六十四条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_926a84e4ae54_64 := reached 20250701
theorem rule_926a84e4ae54_64 (d : Nat) (h : check_926a84e4ae54_64 d) (later : Nat) (le : d ≤ later) :
    check_926a84e4ae54_64 later := reached_later h le
example : ¬ check_926a84e4ae54_64 20250630 ∧ check_926a84e4ae54_64 20250701 := by
  unfold check_926a84e4ae54_64 reached
  decide

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文
第十五条　设区的市国家安全机关发现申请事项直接关系重要国家机关、国防军工单位、其他重要涉密单位、重要军事设施所属单位以及他人重大利益的，应当听取申请人、利害关系人的意见，并告知申请人、利害关系人享有申请听证的权利。
申请人、利害关系人在被告知听证权利之日起五日内提出听证申请的，在安全保密前提下，国家安全机关应当在二十日内组织听证。
日数余量 · 「五日内」
-/
def check_7d93b769f2d4_15 := remaining .day 5
theorem rule_7d93b769f2d4_15 (used : Nat) :
    (∃ r : Int, check_7d93b769f2d4_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7d93b769f2d4_15 .day 4, check_7d93b769f2d4_15 .day 5, check_7d93b769f2d4_15 .day 6, check_7d93b769f2d4_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文
第三十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_7d93b769f2d4_32 := reached 20260101
theorem rule_7d93b769f2d4_32 (d : Nat) (h : check_7d93b769f2d4_32 d) (later : Nat) (le : d ≤ later) :
    check_7d93b769f2d4_32 later := reached_later h le
example : ¬ check_7d93b769f2d4_32 20251231 ∧ check_7d93b769f2d4_32 20260101 := by
  unfold check_7d93b769f2d4_32 reached
  decide

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文
第二十条　领取清真食品生产经营许可证的企业和个体工商户，违反本条例第十条第一款、第三款规定的，由县级以上人民政府民族事务行政主管部门给予警告，责令限期改正，可以并处300元以上3000元以下的罚款;情节严重的，吊销清真食品生产经营许可证，收缴清真标志牌。
罚款区间 · 「300元以上3000元以下的罚款」
-/
def check_81b35950058a_20 := inBand 30000 300000
theorem rule_81b35950058a_20 (fen : Nat) :
    check_81b35950058a_20 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_81b35950058a_20 29999, check_81b35950058a_20 30000, check_81b35950058a_20 300000, check_81b35950058a_20 300001) =
    (false, true, true, false) := by decide

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文
第二十一条　违反本条例第十四条第一款规定的，由县级以上人民政府民族事务行政主管部门责令停止生产经营清真食品，并处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_81b35950058a_21 := inBand 100000 1000000
theorem rule_81b35950058a_21 (fen : Nat) :
    check_81b35950058a_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_81b35950058a_21 99999, check_81b35950058a_21 100000, check_81b35950058a_21 1000000, check_81b35950058a_21 1000001) =
    (false, true, true, false) := by decide

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文
第二十三条　违反本条例第十九条规定的，由县级以上人民政府民族事务行政主管部门责令改正，并处以300元以上3000元以下的罚款。
罚款区间 · 「300元以上3000元以下的罚款」
-/
def check_81b35950058a_23 := inBand 30000 300000
theorem rule_81b35950058a_23 (fen : Nat) :
    check_81b35950058a_23 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_81b35950058a_23 29999, check_81b35950058a_23 30000, check_81b35950058a_23 300000, check_81b35950058a_23 300001) =
    (false, true, true, false) := by decide

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文
第二十四条　违反本条例第十七条第一款和第三款、第十八条规定的，由县级以上人民政府民族事务行政主管部门责令改正，并处以1000元以上1万元以下的罚款;情节严重的，吊销清真食品生产经营许可证，收缴清真标志牌。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_81b35950058a_24 := inBand 100000 1000000
theorem rule_81b35950058a_24 (fen : Nat) :
    check_81b35950058a_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_81b35950058a_24 99999, check_81b35950058a_24 100000, check_81b35950058a_24 1000000, check_81b35950058a_24 1000001) =
    (false, true, true, false) := by decide

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文
第二十六条　省级湿地公园内禁止下列行为：
（一）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等不符合湿地资源保护的建设项目和开发活动；
（二）破坏野生动物栖息地和迁徙通道、鱼类洄游通道；
（三）法律、法规禁止的破坏湿地及其生态功能的其他行为。
禁止行为 · 「省级湿地公园内禁止下列行为：」
-/
def check_fc7b5e9e58a3_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fc7b5e9e58a3_26 (x1 x2 x3 : Bool) :
    check_fc7b5e9e58a3_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fc7b5e9e58a3_26, and_assoc]
example : (check_fc7b5e9e58a3_26 false false false, check_fc7b5e9e58a3_26 false false true, check_fc7b5e9e58a3_26 true false false) =
    (false, true, true) := by decide

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文
第三十七条　违反本条例规定，擅自改变、移动省级重要湿地保护标志的，由县级人民政府林业草原主管部门责令改正，处五百元以上一千元以下罚款；擅自破坏省级重要湿地保护标志的，由县级人民政府林业草原主管部门责令改正，处一千元以上两千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_fc7b5e9e58a3_37 := inBand 50000 100000
theorem rule_fc7b5e9e58a3_37 (fen : Nat) :
    check_fc7b5e9e58a3_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_fc7b5e9e58a3_37 49999, check_fc7b5e9e58a3_37 50000, check_fc7b5e9e58a3_37 100000, check_fc7b5e9e58a3_37 100001) =
    (false, true, true, false) := by decide

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文
第三十九条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_fc7b5e9e58a3_39 := reached 20230601
theorem rule_fc7b5e9e58a3_39 (d : Nat) (h : check_fc7b5e9e58a3_39 d) (later : Nat) (le : d ≤ later) :
    check_fc7b5e9e58a3_39 later := reached_later h le
example : ¬ check_fc7b5e9e58a3_39 20230531 ∧ check_fc7b5e9e58a3_39 20230601 := by
  unfold check_fc7b5e9e58a3_39 reached
  decide

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文
第二十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_0606e41092f9_29 := reached 20230101
theorem rule_0606e41092f9_29 (d : Nat) (h : check_0606e41092f9_29 d) (later : Nat) (le : d ≤ later) :
    check_0606e41092f9_29 later := reached_later h le
example : ¬ check_0606e41092f9_29 20221231 ∧ check_0606e41092f9_29 20230101 := by
  unfold check_0606e41092f9_29 reached
  decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第三十三条　管道燃气用户以及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用燃气；
（六）在安装燃气管道、计量表、阀门等燃气设施的专用室内场所堆放易燃易爆物品、居住、办公或者使用明火；
（七）安装电线与燃气用具距离不符合安全标准规范；
（八）改变燃气用途、转供燃气；
（九）盗用燃气；
（十）其他危害燃气安全的行为。
禁止行为 · 「管道燃气用户以及相关单位和个人不得有下列行为：」
-/
def check_4af4c06e380b_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4af4c06e380b_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4af4c06e380b_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4af4c06e380b_33, and_assoc]
example : (check_4af4c06e380b_33 false false false false false false false false false false, check_4af4c06e380b_33 false false false false false false false false false true, check_4af4c06e380b_33 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第三十四条　瓶装液化石油气用户不得有下列行为：
（一）在地下或者半地下建筑物内储存、使用瓶装液化石油气；
（二）使用淘汰、超期限未检验或者检验不合格、未办理使用登记的气瓶；
（三）倾倒瓶内液化石油气残液或者用气瓶相互倒灌；
（四）加热气瓶、拆修瓶阀等附件；
（五）在餐饮场所的用餐区域直接使用瓶装液化石油气。
禁止行为 · 「瓶装液化石油气用户不得有下列行为：」
-/
def check_4af4c06e380b_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4af4c06e380b_34 (x1 x2 x3 x4 x5 : Bool) :
    check_4af4c06e380b_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4af4c06e380b_34, and_assoc]
example : (check_4af4c06e380b_34 false false false false false, check_4af4c06e380b_34 false false false false true, check_4af4c06e380b_34 true false false false false) =
    (false, true, true) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第三十六条　建设工程开工前，建设单位应当向城建档案管理机构或者燃气经营企业查询地下燃气设施的相关情况。城建档案管理机构或者燃气经营企业应当在接到查询申请之日起三个工作日内给予书面答复。
工作日数余量 · 「三个工作日内」
-/
def check_4af4c06e380b_36 := remaining .workday 3
theorem rule_4af4c06e380b_36 (used : Nat) :
    (∃ r : Int, check_4af4c06e380b_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4af4c06e380b_36 .workday 2, check_4af4c06e380b_36 .workday 3, check_4af4c06e380b_36 .workday 4, check_4af4c06e380b_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第五十条　燃气经营企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员未经专业培训取得考核合格证书的，由燃气管理部门责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对企业主要负责人处二万元以上五万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_4af4c06e380b_50 := inBand 10000000 20000000
theorem rule_4af4c06e380b_50 (fen : Nat) :
    check_4af4c06e380b_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4af4c06e380b_50 9999999, check_4af4c06e380b_50 10000000, check_4af4c06e380b_50 20000000, check_4af4c06e380b_50 20000001) =
    (false, true, true, false) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第五十一条　违反本条例第十四条第二款规定，未取得燃气经营许可证从事燃气经营活动的，由燃气管理部门责令停止违法行为，处十万元以上五十万元以下的罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
违反本条例第十四条第五款规定，燃气经营企业不按照燃气经营许可证的规定从事燃气经营活动的，由燃气管理部门责令改正，处五万元以上二十万元以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_4af4c06e380b_51 := inBand 10000000 50000000
theorem rule_4af4c06e380b_51 (fen : Nat) :
    check_4af4c06e380b_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4af4c06e380b_51 9999999, check_4af4c06e380b_51 10000000, check_4af4c06e380b_51 50000000, check_4af4c06e380b_51 50000001) =
    (false, true, true, false) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第五十二条　瓶装液化石油气经营企业违反本条例第二十二条规定的，由燃气管理部门或者其他相关部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4af4c06e380b_52 := inBand 1000000 10000000
theorem rule_4af4c06e380b_52 (fen : Nat) :
    check_4af4c06e380b_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4af4c06e380b_52 999999, check_4af4c06e380b_52 1000000, check_4af4c06e380b_52 10000000, check_4af4c06e380b_52 10000001) =
    (false, true, true, false) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第五十三条　瓶装液化石油气经营企业违反本条例第二十三条第一款规定的，由燃气管理部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4af4c06e380b_53 := inBand 1000000 10000000
theorem rule_4af4c06e380b_53 (fen : Nat) :
    check_4af4c06e380b_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4af4c06e380b_53 999999, check_4af4c06e380b_53 1000000, check_4af4c06e380b_53 10000000, check_4af4c06e380b_53 10000001) =
    (false, true, true, false) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第五十四条　燃气汽车加气经营企业违反本条例第二十五条规定的，由燃气管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4af4c06e380b_54 := inBand 1000000 10000000
theorem rule_4af4c06e380b_54 (fen : Nat) :
    check_4af4c06e380b_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4af4c06e380b_54 999999, check_4af4c06e380b_54 1000000, check_4af4c06e380b_54 10000000, check_4af4c06e380b_54 10000001) =
    (false, true, true, false) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第五十五条　违反本条例第三十三条规定的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处五万元以上十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4af4c06e380b_55 := inBand 5000000 10000000
theorem rule_4af4c06e380b_55 (fen : Nat) :
    check_4af4c06e380b_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4af4c06e380b_55 4999999, check_4af4c06e380b_55 5000000, check_4af4c06e380b_55 10000000, check_4af4c06e380b_55 10000001) =
    (false, true, true, false) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第十三条　一个物业服务区域内，有下列情形之一，专有部分面积占比百分之五以上的业主或者人数占比百分之五以上的业主，可以向物业所在地的街道办事处或者乡镇人民政府提出召开首次业主大会会议的申请：
（一）已交付业主的专有部分面积达到建筑总面积百分之五十以上的；
（二）已交付业主的专有部分面积不足建筑总面积百分之五十，但首套物业交付满两年的。
街道办事处或者乡镇人民政府应当自收到申请之日起六十日内，指导成立首次业主大会会议筹备组。
日数余量 · 「自收到申请之日起六十日内」
-/
def check_17b1f4937134_13 := remaining .day 60
theorem rule_17b1f4937134_13 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_17b1f4937134_13 .day 59, check_17b1f4937134_13 .day 60, check_17b1f4937134_13 .day 61, check_17b1f4937134_13 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第十五条　业主大会会议分为定期会议和临时会议。定期会议应当按照业主大会议事规则的规定，由业主委员会组织召开。经百分之二十以上的业主提议，业主委员会应当组织召开业主大会临时会议。
业主大会会议可以采用现场或者互联网等方式召开，通过集体讨论、书面征求意见等形式收集意见，表决应当采用记名投票的方式。
业主大会会议应当由业主委员会书面记录并存档，会议的决定应当自作出之日起三日内以书面形式在物业服务区域内显著位置公告。
日数余量 · 「自作出之日起三日内」
-/
def check_17b1f4937134_15 := remaining .day 3
theorem rule_17b1f4937134_15 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_17b1f4937134_15 .day 2, check_17b1f4937134_15 .day 3, check_17b1f4937134_15 .day 4, check_17b1f4937134_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第十七条　业主委员会应当自选举产生之日起三十日内，向物业所在地的县级人民政府物业管理主管部门和街道办事处或者乡镇人民政府办理备案手续，并提交以下材料：
（一）管理规约、业主大会议事规则；
（二）业主大会的会议记录和会议决定；
（三）业主委员会成员基本信息。
业主委员会办理备案手续后，可以持备案证明向公安机关申请刻制业主大会印章和业主委员会印章，向银行业金融机构申请开立账户。
业主委员会任期内备案内容发生变更的，业主委员会应当自变更之日起三十日内，将变更内容书面报告备案的县级人民政府物业管理主管部门和街道办事处或者乡镇人民政府。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_17b1f4937134_17 := remaining .day 30
theorem rule_17b1f4937134_17 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_17b1f4937134_17 .day 29, check_17b1f4937134_17 .day 30, check_17b1f4937134_17 .day 31, check_17b1f4937134_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第十八条　业主委员会应当在物业服务区域内显著位置公示下列事项，并将相关资料存档：
（一）管理规约、业主大会议事规则；
（二）业主大会和业主委员会的决定；
（三）物业服务合同；
（四）物业共有部分的使用和经营收益的收支情况；
（五）业主大会和业主委员会工作经费的收支情况；
（六）住宅专项维修资金的筹集、使用情况；
（七）业主委员会履职情况、成员支付物业费等情况；
（八）法律、法规规定和管理规约约定的其他应当向业主公开的情况和资料。
前款第一项、第三项的事项应当持续公示；第二项的事项应当在作出决定之日起三日内公示，公示期不得少于三十日；第四项至第八项的事项，应当每半年至少公示一次，公示期不得少于三十日。
日数余量 · 「三日内」
-/
def check_17b1f4937134_18 := remaining .day 3
theorem rule_17b1f4937134_18 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_17b1f4937134_18 .day 2, check_17b1f4937134_18 .day 3, check_17b1f4937134_18 .day 4, check_17b1f4937134_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第二十条　有下列情形之一，物业所在地的街道办事处或者乡镇人民政府应当组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，但是因各种原因未能成立的；
（三）已召开首次业主大会会议，但未能选举产生业主委员会的。
符合前款规定情形的，街道办事处或者乡镇人民政府应当就拟组建事项在物业服务区域内显著位置公告，自公告之日起三十日内，成立物业管理委员会。
物业管理委员会参照业主委员会运行，代行业主委员会职责，组织业主共同决定物业管理事项，并推动符合条件的物业服务区域召开业主大会会议，选举产生业主委员会。
日数余量 · 「自公告之日起三十日内」
-/
def check_17b1f4937134_20 := remaining .day 30
theorem rule_17b1f4937134_20 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_17b1f4937134_20 .day 29, check_17b1f4937134_20 .day 30, check_17b1f4937134_20 .day 31, check_17b1f4937134_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第二十六条　建设单位和中标人应当自中标通知书发出之日起三十日内，按照招标文件和中标人的投标文件签订书面前期物业服务合同。建设单位和中标人不得再行订立背离合同实质性内容的其他协议。
建设单位应当在合同签订之日起三十日内，将前期物业服务合同、项目负责人信息向物业所在地的县级人民政府物业管理主管部门备案。物业管理主管部门应当及时将备案信息告知物业所在地的街道办事处或者乡镇人民政府。
日数余量 · 「自中标通知书发出之日起三十日内」
-/
def check_17b1f4937134_26 := remaining .day 30
theorem rule_17b1f4937134_26 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_17b1f4937134_26 .day 29, check_17b1f4937134_26 .day 30, check_17b1f4937134_26 .day 31, check_17b1f4937134_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第三十一条　现场查验二十日前，建设单位应当按照国家和本省有关规定向物业服务企业移交承接查验所必需的资料。
物业服务企业应当自物业交接完成后三十日内，向物业所在地的县级人民政府物业管理主管部门办理承接查验备案手续。
日数余量 · 「三十日内」
-/
def check_17b1f4937134_31 := remaining .day 30
theorem rule_17b1f4937134_31 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_17b1f4937134_31 .day 29, check_17b1f4937134_31 .day 30, check_17b1f4937134_31 .day 31, check_17b1f4937134_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第三十三条　业主选聘物业服务企业提供物业服务的，应当签订书面物业服务合同。物业服务企业应当指派物业服务项目负责人。
物业服务合同的内容一般包括物业服务项目负责人、服务事项、服务频次、服务质量、服务费用的标准和收取办法、维修资金的使用、物业服务用房的管理和使用、服务期限、服务交接、违约责任等条款。物业服务企业公开作出的有利于业主的服务承诺，为物业服务合同的组成部分。
物业服务企业应当自合同订立之日起三十日内，将物业服务合同、项目负责人信息向物业所在地的县级人民政府物业管理主管部门备案。物业管理主管部门应当及时将备案信息告知物业所在地的街道办事处或者乡镇人民政府。
日数余量 · 「自合同订立之日起三十日内」
-/
def check_17b1f4937134_33 := remaining .day 30
theorem rule_17b1f4937134_33 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_17b1f4937134_33 .day 29, check_17b1f4937134_33 .day 30, check_17b1f4937134_33 .day 31, check_17b1f4937134_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第四十三条　物业服务合同终止的，原物业服务企业应当在约定期限或者自合同终止之日起三十日内退出物业服务区域，将下列财物、资料等交还给业主委员会或者物业管理委员会、决定自行管理的业主或者其指定的人，配合新物业服务企业做好交接工作，并如实告知物业的使用和管理状况：
（一）占用的共用部位、共用设施设备等共有部分；
（二）代为保管的公共收益结余；
（三）预收、代收的有关费用；
（四）保管的物业承接查验资料；
（五）物业服务档案和资料；
（六）住宅专项维修资金使用情况资料；
（七）法律、法规规定和物业服务合同约定的其他财物、资料。
原物业服务企业不得以业主欠交物业费、对业主共同决定有异议等为由拒绝交还和退出。
日数余量 · 「自合同终止之日起三十日内」
-/
def check_17b1f4937134_43 := remaining .day 30
theorem rule_17b1f4937134_43 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_17b1f4937134_43 .day 29, check_17b1f4937134_43 .day 30, check_17b1f4937134_43 .day 31, check_17b1f4937134_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第四十七条　物业服务企业向业主提供服务，应当实行明码标价。物业费应当区分不同物业性质、服务类别，遵循合理公开、质价相符的原则，实行政府指导价和市场调节价。业主与物业服务企业可以采取包干制或者酬金制等形式约定物业费。
住宅小区前期物业和保障性住房的物业费实行政府指导价，由设区的市人民政府制定等级基准价和浮动幅度。县级以上人民政府物业管理主管部门认定物业服务企业提供的服务未达到合同约定的服务等级的，应当在五日内重新核定其服务等级，并督促物业服务企业执行与服务等级对应的收费标准。
业主选聘物业服务企业的，物业费实行市场调节价。业主与物业服务企业可以参考政府指导价，在物业服务合同中约定收费标准。
日数余量 · 「五日内」
-/
def check_17b1f4937134_47 := remaining .day 5
theorem rule_17b1f4937134_47 (used : Nat) :
    (∃ r : Int, check_17b1f4937134_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_17b1f4937134_47 .day 4, check_17b1f4937134_47 .day 5, check_17b1f4937134_47 .day 6, check_17b1f4937134_47 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第六十七条　违反本条例规定，建设单位有下列情形之一，由县级以上人民政府物业管理主管部门予以处罚：
（一）未在商品房买卖合同中明示经备案的物业服务区域，或者未备案前期物业服务合同、项目负责人信息的，责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款；
（二）未履行承接查验义务或者对承接查验发现的问题，未按照约定时限完成整改的，责令限期改正，处五万元以上二十万元以下的罚款；
（三）未优先将未出售或者未附赠的车位、车库出租给本区域内业主，或者将多余车位、车库出租给本区域外使用人的租赁期限超过十二个月的，责令限期改正，没收违法所得；逾期未改正的，处五千元以上五万元以下的罚款；
（四）业主要求承租车位、车库，只售不租的，责令限期改正；逾期未改正的，处五万元以上二十万元以下的罚款；
（五）保修期内不履行保修义务或者拖延履行保修义务的，责令限期改正；逾期未改正的，处十万元以上二十万元以下的罚款。
任一情形 · 「违反本条例规定，建设单位有下列情形之一，由县级以上人民政府物业管理主管部门予以处罚：」
-/
def check_17b1f4937134_67 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_17b1f4937134_67 (x1 x2 x3 x4 x5 : Bool) :
    check_17b1f4937134_67 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_17b1f4937134_67, and_assoc]
example : (check_17b1f4937134_67 false false false false false, check_17b1f4937134_67 false false false false true, check_17b1f4937134_67 true false false false false) =
    (false, true, true) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第六十八条　违反本条例规定，物业服务企业有下列情形之一，由县级以上人民政府物业管理主管部门予以处罚：
（一）承接未经查验或者查验不合格的物业的，责令限期改正，处五万元以上二十万元以下的罚款；
（二）未备案物业服务合同的，责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款；
（三）提供的物业服务低于合同约定的服务等级或者质量标准的，责令限期改正；逾期未改正的，处五万元以上二十万元以下的罚款；
（四）未按照要求公示有关信息的，责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款；
（五）退出物业服务区域不交还有关财物、资料等的，责令限期改正；逾期未改正的，予以通报，处一万元以上十万元以下的罚款；
（六）未按照规定期限退出物业服务区域的，责令限期改正；逾期未改正的，自责令改正期限届满次日起处每日三千元的罚款；
（七）采取停止供电、供水、供热、供气等方式催交物业费的，责令改正，处五千元以上五万元以下的罚款。
任一情形 · 「违反本条例规定，物业服务企业有下列情形之一，由县级以上人民政府物业管理主管部门予以处罚：」
-/
def check_17b1f4937134_68 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_17b1f4937134_68 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_17b1f4937134_68 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_17b1f4937134_68, and_assoc]
example : (check_17b1f4937134_68 false false false false false false false, check_17b1f4937134_68 false false false false false false true, check_17b1f4937134_68 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第七十条　违反本条例规定，专业经营单位拒绝接收物业服务区域内符合国家和本省有关标准和技术规范的专业经营设施设备以及相关管线的，由县级以上人民政府有关部门责令限期改正；逾期未改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_17b1f4937134_70 := inBand 10000000 30000000
theorem rule_17b1f4937134_70 (fen : Nat) :
    check_17b1f4937134_70 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_17b1f4937134_70 9999999, check_17b1f4937134_70 10000000, check_17b1f4937134_70 30000000, check_17b1f4937134_70 30000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
