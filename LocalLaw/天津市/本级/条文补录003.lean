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

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第四十四条　违反本条例第二十一条规定，建设单位提供虚假竣工验收备案文件的，由建设行政主管部门责令限期改正，并处以十万元以上三十万元以下的罚款。
违反本条例第二十二条规定，建设单位将建设行政主管部门决定重新组织竣工验收的工程，在重新组织竣工验收前擅自使用的，由建设行政主管部门处以工程合同价款百分之二以上百分之四以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_300eb0c46c61_44 := inBand 10000000 30000000
theorem rule_300eb0c46c61_44 (fen : Nat) :
    check_300eb0c46c61_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_300eb0c46c61_44 9999999, check_300eb0c46c61_44 10000000, check_300eb0c46c61_44 30000000, check_300eb0c46c61_44 30000001) =
    (false, true, true, false) := by decide

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文
第三十条　应征公民拒绝、逃避征集服现役的，由区人民政府责令限期改正；逾期不改正的，由区人民政府强制其履行兵役义务，并处以一万元以上五万元以下罚款。
拒不改正的，不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_944667664713_30 := inBand 1000000 5000000
theorem rule_944667664713_30 (fen : Nat) :
    check_944667664713_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_944667664713_30 999999, check_944667664713_30 1000000, check_944667664713_30 5000000, check_944667664713_30 5000001) =
    (false, true, true, false) := by decide

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文
第三十一条　机关、团体、企业事业组织拒绝完成本规定征兵工作任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的，由市或者区人民政府责令改正，并可以处以二万元以上十万元以下的罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，依法予以处罚。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_944667664713_31 := inBand 2000000 10000000
theorem rule_944667664713_31 (fen : Nat) :
    check_944667664713_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_944667664713_31 1999999, check_944667664713_31 2000000, check_944667664713_31 10000000, check_944667664713_31 10000001) =
    (false, true, true, false) := by decide

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文
第三十五条　本规定自2025年7月1日起施行。
施行日 · 「本规定自2025年7月1日起施行。」
-/
def check_944667664713_35 := reached 20250701
theorem rule_944667664713_35 (d : Nat) (h : check_944667664713_35 d) (later : Nat) (le : d ≤ later) :
    check_944667664713_35 later := reached_later h le
example : ¬ check_944667664713_35 20250630 ∧ check_944667664713_35 20250701 := by
  unfold check_944667664713_35 reached
  decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第二十三条　房地产价格评估机构及其分支机构的设立，应当符合国家规定的资金、经营服务场所、执业人员等条件，方可从事与其资质等级相应的房地产价格评估业务。
房地产价格评估机构应当在领取营业执照后三十日内，到市房地产交易行政主管部门申请取得房地产估价机构资质证书。其分支机构应当在领取营业执照后三十日内，到市房地产交易行政主管部门备案。
市房地产交易行政主管部门应当在三个工作日内出具备案证明，并将资质和备案情况向社会公布。
工作日数余量 · 「三个工作日内」
-/
def check_fd2c5a07b0f7_23 := remaining .workday 3
theorem rule_fd2c5a07b0f7_23 (used : Nat) :
    (∃ r : Int, check_fd2c5a07b0f7_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_fd2c5a07b0f7_23 .workday 2, check_fd2c5a07b0f7_23 .workday 3, check_fd2c5a07b0f7_23 .workday 4, check_fd2c5a07b0f7_23 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第二十五条　房地产经纪机构及其分支机构应当在领取营业执照后三十日内，到房地产交易行政主管部门备案。
房地产交易行政主管部门应当在三个工作日内出具备案证明，并将备案情况向社会公布。
日数余量 · 「三十日内」
-/
def check_fd2c5a07b0f7_25 := remaining .day 30
theorem rule_fd2c5a07b0f7_25 (used : Nat) :
    (∃ r : Int, check_fd2c5a07b0f7_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fd2c5a07b0f7_25 .day 29, check_fd2c5a07b0f7_25 .day 30, check_fd2c5a07b0f7_25 .day 31, check_fd2c5a07b0f7_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第二十六条　房地产中介服务机构及其分支机构的名称、地址、服务内容和执业人员等事项发生变更的，应当在变更后三十日内到房地产交易行政主管部门办理备案。
房地产经纪机构及其分支机构终止房地产经纪业务的，房地产交易行政主管部门应当注销其备案，并向社会公布。
日数余量 · 「三十日内」
-/
def check_fd2c5a07b0f7_26 := remaining .day 30
theorem rule_fd2c5a07b0f7_26 (used : Nat) :
    (∃ r : Int, check_fd2c5a07b0f7_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fd2c5a07b0f7_26 .day 29, check_fd2c5a07b0f7_26 .day 30, check_fd2c5a07b0f7_26 .day 31, check_fd2c5a07b0f7_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第三十二条　房地产中介服务机构及其从业人员在房地产中介服务活动中不得有下列行为：
(一)伪造、涂改、转让、租借中介服务资质证书、备案证明、注册执业证书、执业专用章；
(二)对当事人隐瞒涉及房屋交易的重要信息；
(三)收取房款或者房屋交易的押金、保证金、定金等，扣留委托人有效证件、房地产权属证书、公有住房租赁合同等；
(四)发布虚假房地产广告和信息；
(五)违反规定收取中介服务费用；
(六)为禁止交易房屋的当事人提供经纪服务；
(七)法律、法规规定不得从事的其他行为。
禁止行为 · 「房地产中介服务机构及其从业人员在房地产中介服务活动中不得有下列行为：」
-/
def check_fd2c5a07b0f7_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fd2c5a07b0f7_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fd2c5a07b0f7_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fd2c5a07b0f7_32, and_assoc]
example : (check_fd2c5a07b0f7_32 false false false false false false false, check_fd2c5a07b0f7_32 false false false false false false true, check_fd2c5a07b0f7_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第三十四条　房地产开发企业违反本条例第十七条第二款规定，未在销售现场公示相关信息的，由房地产交易行政主管部门予以警告，责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fd2c5a07b0f7_34 := inBand 1000000 3000000
theorem rule_fd2c5a07b0f7_34 (fen : Nat) :
    check_fd2c5a07b0f7_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fd2c5a07b0f7_34 999999, check_fd2c5a07b0f7_34 1000000, check_fd2c5a07b0f7_34 3000000, check_fd2c5a07b0f7_34 3000001) =
    (false, true, true, false) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第三十六条　房地产中介服务机构及其分支机构，违反本条例第二十七条规定，未在经营场所公示相关事项的，由房地产交易行政主管部门予以警告，责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fd2c5a07b0f7_36 := inBand 1000000 3000000
theorem rule_fd2c5a07b0f7_36 (fen : Nat) :
    check_fd2c5a07b0f7_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fd2c5a07b0f7_36 999999, check_fd2c5a07b0f7_36 1000000, check_fd2c5a07b0f7_36 3000000, check_fd2c5a07b0f7_36 3000001) =
    (false, true, true, false) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第三十七条　房地产中介服务机构有下列违法行为之一的，由房地产交易行政主管部门按照下列规定给予行政处罚：
(一)违反本条例第二十三条第二款的，处以五千元以上一万元以下罚款；
(二)违反本条例第二十五条第一款的，责令其停止房地产中介服务业务，并处以一万元以上五万元以下罚款；
(三)违反本条例第二十九条第一款的，责令改正，并处以一万元以上三万元以下罚款；
(四)违反本条例第三十二条第一、二、三、六、七项的，处以一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_fd2c5a07b0f7_37 := inBand 500000 1000000
theorem rule_fd2c5a07b0f7_37 (fen : Nat) :
    check_fd2c5a07b0f7_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_fd2c5a07b0f7_37 499999, check_fd2c5a07b0f7_37 500000, check_fd2c5a07b0f7_37 1000000, check_fd2c5a07b0f7_37 1000001) =
    (false, true, true, false) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文
第五条　房屋所有人、使用人应当合法使用房屋，保障房屋的整体性、抗震性和结构安全。
禁止下列使用房屋的行为：
（一）在楼板、阳台、露台、屋顶超荷载铺设材料或者堆放物品，在室内增设超荷载分隔墙体；
（二）在住宅楼房外檐上增设门窗、拆窗改门或者扩大原有门窗尺寸；
（三）将住宅楼房中的部分住宅房屋改为生产、餐饮、娱乐、洗浴等经营性用房；
（四）拆改住宅楼房或者与其结构垂直连体的非住宅房屋的基础、墙体、梁、柱、楼板等承重结构；
（五）其他危害房屋安全的行为。
禁止行为 · 「禁止下列使用房屋的行为：」
-/
def check_e762b438bbcc_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e762b438bbcc_5 (x1 x2 x3 x4 x5 : Bool) :
    check_e762b438bbcc_5 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e762b438bbcc_5, and_assoc]
example : (check_e762b438bbcc_5 false false false false false, check_e762b438bbcc_5 false false false false true, check_e762b438bbcc_5 true false false false false) =
    (false, true, true) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文
第三十条　违反本条例第五条第二款规定使用房屋的，由房屋安全使用行政主管部门责令限期改正；逾期不改正的，由房屋安全使用行政主管部门申请人民法院强制执行，发生的费用由责任者承担，并按照下列规定予以处罚：
（一）违反第（一）项规定的，处一千元以上五千元以下的罚款；
（二）违反第（二）项规定的，处五千元以上二万元以下的罚款；
（三）违反第（三）项规定的，处二万元以上五万元以下的罚款；
（四）违反第（四）项规定的，处五万元以上十万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_e762b438bbcc_30 := inBand 100000 500000
theorem rule_e762b438bbcc_30 (fen : Nat) :
    check_e762b438bbcc_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e762b438bbcc_30 99999, check_e762b438bbcc_30 100000, check_e762b438bbcc_30 500000, check_e762b438bbcc_30 500001) =
    (false, true, true, false) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文
第三十二条　违反本条例第六条、第十条、第二十条规定，未进行房屋安全鉴定的，由房屋安全使用行政主管部门责令限期鉴定；逾期不鉴定的，处一万元以上三万元以下的罚款；对有影响房屋安全使用迹象的，由房屋安全使用行政主管部门组织进行鉴定。经鉴定影响房屋安全而继续施工或者使用的，由房屋安全使用行政主管部门责令限期改正，并处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_e762b438bbcc_32 := inBand 1000000 3000000
theorem rule_e762b438bbcc_32 (fen : Nat) :
    check_e762b438bbcc_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e762b438bbcc_32 999999, check_e762b438bbcc_32 1000000, check_e762b438bbcc_32 3000000, check_e762b438bbcc_32 3000001) =
    (false, true, true, false) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文
第三十四条　房屋安全鉴定机构和鉴定人员未按照本条例规定从事房屋安全鉴定工作的，由房屋安全使用行政主管部门责令限期改正；逾期不改正的，对房屋安全鉴定机构处一万元以上五万元以下的罚款，对责任人员处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e762b438bbcc_34 := inBand 1000000 5000000
theorem rule_e762b438bbcc_34 (fen : Nat) :
    check_e762b438bbcc_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e762b438bbcc_34 999999, check_e762b438bbcc_34 1000000, check_e762b438bbcc_34 5000000, check_e762b438bbcc_34 5000001) =
    (false, true, true, false) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第十七条　建立评标专家库应当符合下列条件：
（一）符合法定条件的评标专家人数不得少于五百人；
（二）专业分类合理并能够满足评标的基本要求；
（三）各专业分库的评标专家人数不得少于二十人；
（四）有满足随机抽取评标专家所需要的必要设施和条件；
（五）有专门负责日常维护和管理的人员。
全部条件 · 「建立评标专家库应当符合下列条件：」
-/
def check_ace1addfd1ec_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ace1addfd1ec_17 (x1 x2 x3 x4 x5 : Bool) :
    check_ace1addfd1ec_17 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ace1addfd1ec_17, and_assoc]
example : (check_ace1addfd1ec_17 true true true true true, check_ace1addfd1ec_17 true true true true false, check_ace1addfd1ec_17 false true true true true) =
    (true, false, false) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第十八条　评标专家库的专家实行聘任制。
受聘评标专家应当符合下列条件：
（一）从事相关专业领域工作八年以上，具有高级职称或者具有同等专业水平；
（二）熟悉评标工作；
（三）熟悉与招标投标有关的法律、法规和政策；
（四）能够认真、公正、诚实、廉洁地履行职责；
（五）身体条件能够胜任评标工作。
全部条件 · 「受聘评标专家应当符合下列条件：」
-/
def check_ace1addfd1ec_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ace1addfd1ec_18 (x1 x2 x3 x4 x5 : Bool) :
    check_ace1addfd1ec_18 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ace1addfd1ec_18, and_assoc]
example : (check_ace1addfd1ec_18 true true true true true, check_ace1addfd1ec_18 true true true true false, check_ace1addfd1ec_18 false true true true true) =
    (true, false, false) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第三十一条　有下列情形之一的，投标文件不得进入评标：
（一）未按照招标文件要求密封投标文件的；
（二）投标人未按照招标文件要求提供担保的；
（三）组成联合体投标未附联合体各方共同投标协议的；
（四）不符合招标文件其他要求的。
任一情形 · 「有下列情形之一的，投标文件不得进入评标：」
-/
def check_ace1addfd1ec_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ace1addfd1ec_31 (x1 x2 x3 x4 : Bool) :
    check_ace1addfd1ec_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ace1addfd1ec_31, and_assoc]
example : (check_ace1addfd1ec_31 false false false false, check_ace1addfd1ec_31 false false false true, check_ace1addfd1ec_31 true false false false) =
    (false, true, true) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第三十四条　必须招标的项目，招标人应当在确定中标人后的三日内，将中标结果和评标委员会成员名单在国家或者本市发展和改革部门指定的媒介上公示，公示期不得少于三日。
公示期内没有异议或者异议不成立的，招标人应当向中标人发出中标通知书，并将中标结果通知所有未中标的投标人，同时将投标保证金退还未中标的投标人。
日数余量 · 「三日内」
-/
def check_ace1addfd1ec_34 := remaining .day 3
theorem rule_ace1addfd1ec_34 (used : Nat) :
    (∃ r : Int, check_ace1addfd1ec_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ace1addfd1ec_34 .day 2, check_ace1addfd1ec_34 .day 3, check_ace1addfd1ec_34 .day 4, check_ace1addfd1ec_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第三十五条　必须招标的项目，招标人应当自确定中标人之日起十五日内，向有关行政监督部门报送招标投标书面报告，书面报告应当包括下列内容：
（一）招标文件和中标人投标文件；
（二）招标方式和组织形式等基本情况；
（三）投标人的资格审查情况；
（四）评标委员会的组成情况；
（五）评标报告；
（六）中标结果。
招标人应当将招标投标报告和相关资料进行妥善保管。
日数余量 · 「自确定中标人之日起十五日内」
-/
def check_ace1addfd1ec_35 := remaining .day 15
theorem rule_ace1addfd1ec_35 (used : Nat) :
    (∃ r : Int, check_ace1addfd1ec_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ace1addfd1ec_35 .day 14, check_ace1addfd1ec_35 .day 15, check_ace1addfd1ec_35 .day 16, check_ace1addfd1ec_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第四十一条　行政监督部门应当向社会公开其受理投诉的渠道、范围和条件，并为投诉人保密。
行政监督部门接到投诉后，应当在三个工作日内告知投诉人是否受理；不受理的应当书面告知其不受理理由。超过三个工作日不告知的，视为受理。
工作日数余量 · 「三个工作日内」
-/
def check_ace1addfd1ec_41 := remaining .workday 3
theorem rule_ace1addfd1ec_41 (used : Nat) :
    (∃ r : Int, check_ace1addfd1ec_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ace1addfd1ec_41 .workday 2, check_ace1addfd1ec_41 .workday 3, check_ace1addfd1ec_41 .workday 4, check_ace1addfd1ec_41 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第四十二条　行政监督部门应当自受理之日起三十日内，根据下列情况分别作出处理：
（一）投诉内容属实、确实存在违法行为的，依法对有关责任人作出处理决定并及时通知投诉人；
（二）经调查、核实不存在招标投标违法行为的，书面向投诉人说明调查结果。
在规定时间内不能作出处理的，行政监督部门应当向投诉人书面说明理由。
日数余量 · 「自受理之日起三十日内」
-/
def check_ace1addfd1ec_42 := remaining .day 30
theorem rule_ace1addfd1ec_42 (used : Nat) :
    (∃ r : Int, check_ace1addfd1ec_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ace1addfd1ec_42 .day 29, check_ace1addfd1ec_42 .day 30, check_ace1addfd1ec_42 .day 31, check_ace1addfd1ec_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第四十四条　必须招标的项目有下列情形之一的，由行政监督部门责令招标人重新进行招标或者重新确定中标人；并可处五万元以上二十万元以下罚款，对单位直接负责的主管人员和其他直接责任人员处单位罚款百分之五以上百分之十以下的罚款：
（一）应当公开招标的项目，招标人未经批准擅自邀请招标的；
（二）邀请招标的投标人不符合条件要求的；
（三）投标人数量不符合法定要求的；
（四）应当按照中标候选人排序确定中标人而未按照排序确定的。
因重新进行招标或者重新确定中标人给投标人造成损失的，招标人应当承担赔偿责任。
合同已经部分履行重新进行招标或者重新确定中标人，对公共利益可能造成更大损害的，可以不责令招标人重新进行招标或者重新确定中标人，按照本条第一款规定从重处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_ace1addfd1ec_44 := inBand 5000000 20000000
theorem rule_ace1addfd1ec_44 (fen : Nat) :
    check_ace1addfd1ec_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ace1addfd1ec_44 4999999, check_ace1addfd1ec_44 5000000, check_ace1addfd1ec_44 20000000, check_ace1addfd1ec_44 20000001) =
    (false, true, true, false) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第四十五条　必须招标项目的招标人或者招标代理机构有下列行为之一的，行政监督部门予以警告，责令改正；拒不改正的，处五千元以上五万元以下罚款：
（一）不具备自行招标条件而自行招标的；
（二）不在指定媒介上发布招标公告的；
（三）同一招标项目的招标公告或者投标邀请书内容不一致的；
（四）评标委员会的组建不符合法定条件的；
（五）干预评标委员会评标的；
（六）对开标过程不记录的；
（七）应当报送招标投标报告而不报送的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_ace1addfd1ec_45 := inBand 500000 5000000
theorem rule_ace1addfd1ec_45 (fen : Nat) :
    check_ace1addfd1ec_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ace1addfd1ec_45 499999, check_ace1addfd1ec_45 500000, check_ace1addfd1ec_45 5000000, check_ace1addfd1ec_45 5000001) =
    (false, true, true, false) := by decide

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文
第三十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_aa359b6e4a3e_36 := reached 20260101
theorem rule_aa359b6e4a3e_36 (d : Nat) (h : check_aa359b6e4a3e_36 d) (later : Nat) (le : d ≤ later) :
    check_aa359b6e4a3e_36 later := reached_later h le
example : ¬ check_aa359b6e4a3e_36 20251231 ∧ check_aa359b6e4a3e_36 20260101 := by
  unfold check_aa359b6e4a3e_36 reached
  decide

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文
第二十二条　违反本条例规定，禁止吸烟场所有下列行为之一的，由有关行政管理部门责令限期改正，逾期不改正的，对单位处五千元罚款，并对单位的法定代表人或者非法人单位的主要负责人处五百元罚款：
（一）不建立禁止吸烟管理制度，不设置禁止吸烟检查员，不开展禁止吸烟宣传教育工作；
（二）在禁止吸烟区域不设置醒目禁止吸烟标志；
（三）在禁止吸烟区域内设置烟缸等与吸烟有关的器具；
（四）对在禁止吸烟场所、区域内吸烟者不予以劝阻。
任一情形 · 「违反本条例规定，禁止吸烟场所有下列行为之一的，由有关行政管理部门责令限期改正，逾期不改正的，对单位处五千元罚款，并对单位的法定代表人或者非法人单位的主要负责人处五百元罚款：」
-/
def check_50f9571e3ab5_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_50f9571e3ab5_22 (x1 x2 x3 x4 : Bool) :
    check_50f9571e3ab5_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_50f9571e3ab5_22, and_assoc]
example : (check_50f9571e3ab5_22 false false false false, check_50f9571e3ab5_22 false false false true, check_50f9571e3ab5_22 true false false false) =
    (false, true, true) := by decide

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文
第二十五条　违反本条例规定，有下列行为之一的，由公安机关依法给予治安管理处罚，构成犯罪的，依法追究刑事责任：
（一）阻碍控制吸烟执法人员依法执行职务；
（二）侮辱、诽谤、威胁、殴打控制吸烟执法人员、禁止吸烟检查员、劝阻吸烟的人员；
（三）违反治安管理规定的其他行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关依法给予治安管理处罚，构成犯罪的，依法追究刑事责任：」
-/
def check_50f9571e3ab5_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_50f9571e3ab5_25 (x1 x2 x3 : Bool) :
    check_50f9571e3ab5_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_50f9571e3ab5_25, and_assoc]
example : (check_50f9571e3ab5_25 false false false, check_50f9571e3ab5_25 false false true, check_50f9571e3ab5_25 true false false) =
    (false, true, true) := by decide

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文
第二十七条　列入市级政府投资年度计划草案的项目应当符合下列条件：
（一）采取直接投资方式、资本金注入方式的，可行性研究报告已经完成审批或者投资概算已经核定；
（二）采取投资补助、贷款贴息等方式的，已经按照国家有关规定办理手续；
（三）市人民政府有关部门规定的其他条件。
全部条件 · 「列入市级政府投资年度计划草案的项目应当符合下列条件：」
-/
def check_b1a2fea0e82d_27 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_b1a2fea0e82d_27 (x1 x2 x3 : Bool) :
    check_b1a2fea0e82d_27 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_b1a2fea0e82d_27, and_assoc]
example : (check_b1a2fea0e82d_27 true true true, check_b1a2fea0e82d_27 true true false, check_b1a2fea0e82d_27 false true true) =
    (true, false, false) := by decide

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文
第五十条　有下列情形之一的，责令改正，对负有责任的领导人员和直接责任人员依法给予处分：
（一）超越审批权限审批政府投资项目；
（二）对不符合规定的政府投资项目予以批准；
（三）未按照规定核定或者调整政府投资项目的投资概算；
（四）为不符合规定的项目安排投资补助、贷款贴息等政府投资资金；
（五）履行政府投资管理职责中其他玩忽职守、滥用职权、徇私舞弊的情形。
任一情形 · 「有下列情形之一的，责令改正，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_b1a2fea0e82d_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b1a2fea0e82d_50 (x1 x2 x3 x4 x5 : Bool) :
    check_b1a2fea0e82d_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b1a2fea0e82d_50, and_assoc]
example : (check_b1a2fea0e82d_50 false false false false false, check_b1a2fea0e82d_50 false false false false true, check_b1a2fea0e82d_50 true false false false false) =
    (false, true, true) := by decide

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文
第五十一条　有下列情形之一的，依照有关预算的法律、行政法规和国家有关规定追究法律责任：
（一）政府及其有关部门违法违规举借债务筹措政府投资资金；
（二）未按照规定及时、足额办理政府投资资金拨付；
（三）转移、侵占、挪用政府投资资金。
任一情形 · 「有下列情形之一的，依照有关预算的法律、行政法规和国家有关规定追究法律责任：」
-/
def check_b1a2fea0e82d_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b1a2fea0e82d_51 (x1 x2 x3 : Bool) :
    check_b1a2fea0e82d_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b1a2fea0e82d_51, and_assoc]
example : (check_b1a2fea0e82d_51 false false false, check_b1a2fea0e82d_51 false false true, check_b1a2fea0e82d_51 true false false) =
    (false, true, true) := by decide

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文
第五十二条　项目单位有下列情形之一的，责令改正，根据具体情况，暂停、停止拨付资金或者收回已拨付的资金，暂停或者停止建设活动，对负有责任的领导人员和直接责任人员依法给予处分：
（一）未经批准或者不符合规定的建设条件开工建设政府投资项目；
（二）弄虚作假骗取政府投资项目审批或者投资补助、贷款贴息等政府投资资金；
（三）未经批准变更政府投资项目的建设地点或者对建设规模、建设内容等作较大变更；
（四）擅自增加投资概算；
（五）要求施工单位对政府投资项目垫资建设；
（六）无正当理由不实施或者不按照建设工期实施已批准的政府投资项目。
任一情形 · 「项目单位有下列情形之一的，责令改正，根据具体情况，暂停、停止拨付资金或者收回已拨付的资金，暂停或者停止建设活动，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_b1a2fea0e82d_52 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b1a2fea0e82d_52 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b1a2fea0e82d_52 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b1a2fea0e82d_52, and_assoc]
example : (check_b1a2fea0e82d_52 false false false false false false, check_b1a2fea0e82d_52 false false false false false true, check_b1a2fea0e82d_52 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文
第十六条　教育督导委员会实施综合督导，应当提前六十日向被督导单位发出书面督导通知。实施专项督导，应当提前十日向被督导单位发出书面督导通知。
教育督导委员会要求被督导单位组织自评的，被督导单位应当在通知规定日期内报送自评报告。
督导小组实施专项督导或者综合督导，自督导任务现场考察阶段结束，专项督导应当在五日内形成初步督导意见，综合督导应当在十五日内形成初步督导意见。
被督导单位接到初步督导意见后，如有异议的，可以在五日内提交书面申辩意见。
日数余量 · 「十五日内」
-/
def check_3335d2aa1361_16 := remaining .day 15
theorem rule_3335d2aa1361_16 (used : Nat) :
    (∃ r : Int, check_3335d2aa1361_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3335d2aa1361_16 .day 14, check_3335d2aa1361_16 .day 15, check_3335d2aa1361_16 .day 16, check_3335d2aa1361_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文
第三十一条　违反本条例第十二条规定，文物保护工程方案未经批准或者擅自变更文物保护工程方案，明显改变文物原状尚不构成犯罪的，由市或者区、县文物行政管理部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_1168d93fa383_31 := inBand 5000000 50000000
theorem rule_1168d93fa383_31 (fen : Nat) :
    check_1168d93fa383_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1168d93fa383_31 4999999, check_1168d93fa383_31 5000000, check_1168d93fa383_31 50000000, check_1168d93fa383_31 50000001) =
    (false, true, true, false) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文
第三十三条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由市或者区、县文物行政管理部门责令改正，可以并处二万元以下罚款：
（一）违反本条例第十八条第一款规定，安装、使用自动报警、灭火、避雷等设施对文物建筑造成破坏的；
（二）违反本条例第十八条第二款规定，遇有危及文物安全的重大险情未及时采取措施或者未向文物行政管理部门报告的。
任一情形 · 「违反本条例规定，有下列行为之一，尚不构成犯罪的，由市或者区、县文物行政管理部门责令改正，可以并处二万元以下罚款：」
-/
def check_1168d93fa383_33 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1168d93fa383_33 (x1 x2 : Bool) :
    check_1168d93fa383_33 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1168d93fa383_33]
example : (check_1168d93fa383_33 false false, check_1168d93fa383_33 false true, check_1168d93fa383_33 true false) =
    (false, true, true) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文
第三十四条　违反本条例第二十一条第二款的规定，未经考古调查、勘探或者发掘，建设单位擅自开工建设的，由市文物行政管理部门责令改正，情节严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1168d93fa383_34 := inBand 5000000 50000000
theorem rule_1168d93fa383_34 (fen : Nat) :
    check_1168d93fa383_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1168d93fa383_34 4999999, check_1168d93fa383_34 5000000, check_1168d93fa383_34 50000000, check_1168d93fa383_34 50000001) =
    (false, true, true, false) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文
第三十五条　违反本条例第二十五条第二款规定，国有文物收藏单位与非国有文物收藏单位之间交换文物的，由市或者区、县文物行政管理部门责令改正，没收非法交换的文物，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1168d93fa383_35 := inBand 1000000 5000000
theorem rule_1168d93fa383_35 (fen : Nat) :
    check_1168d93fa383_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1168d93fa383_35 999999, check_1168d93fa383_35 1000000, check_1168d93fa383_35 5000000, check_1168d93fa383_35 5000001) =
    (false, true, true, false) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文
第三十八条　违反本条例第二十九条规定，文物市场的举办者或者管理者未设立管理机构、未制定管理制度、未聘用文物鉴定人员或者未在明显处设置公告牌的，由市或者区、县文物行政管理部门责令改正；情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1168d93fa383_38 := inBand 200000 2000000
theorem rule_1168d93fa383_38 (fen : Nat) :
    check_1168d93fa383_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1168d93fa383_38 199999, check_1168d93fa383_38 200000, check_1168d93fa383_38 2000000, check_1168d93fa383_38 2000001) =
    (false, true, true, false) := by decide

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文
第三十三条　违反本条例规定，损坏、擅自拆除无线电监测设施或者妨碍无线电监测设施正常运行的，由市无线电管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a9f4e770646b_33 := inBand 100000 1000000
theorem rule_a9f4e770646b_33 (fen : Nat) :
    check_a9f4e770646b_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a9f4e770646b_33 99999, check_a9f4e770646b_33 100000, check_a9f4e770646b_33 1000000, check_a9f4e770646b_33 1000001) =
    (false, true, true, false) := by decide

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文
第三十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_a9f4e770646b_36 := reached 20250101
theorem rule_a9f4e770646b_36 (d : Nat) (h : check_a9f4e770646b_36 d) (later : Nat) (le : d ≤ later) :
    check_a9f4e770646b_36 later := reached_later h le
example : ¬ check_a9f4e770646b_36 20241231 ∧ check_a9f4e770646b_36 20250101 := by
  unfold check_a9f4e770646b_36 reached
  decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文
第七十九条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_e3984df81cb9_79 := reached 20221101
theorem rule_e3984df81cb9_79 (d : Nat) (h : check_e3984df81cb9_79 d) (later : Nat) (le : d ≤ later) :
    check_e3984df81cb9_79 later := reached_later h le
example : ¬ check_e3984df81cb9_79 20221031 ∧ check_e3984df81cb9_79 20221101 := by
  unfold check_e3984df81cb9_79 reached
  decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第四十五条　违反本条例规定，重点用车单位有下列情形之一的，由生态环境主管部门责令改正，处一万元以上五万元以下的罚款，并约谈该单位的主要负责人，约谈情况向社会公开：
（一）本单位注册车辆二十辆以上，在一个自然年内经排放检验不合格的车辆数量超过注册车辆数量百分之十的；
（二）同一辆车因不符合排放标准在一个自然年内受到罚款处罚五次以上的。
任一情形 · 「违反本条例规定，重点用车单位有下列情形之一的，由生态环境主管部门责令改正，处一万元以上五万元以下的罚款，并约谈该单位的主要负责人，约谈情况向社会公开：」
-/
def check_2f951d25b636_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2f951d25b636_45 (x1 x2 : Bool) :
    check_2f951d25b636_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2f951d25b636_45]
example : (check_2f951d25b636_45 false false, check_2f951d25b636_45 false true, check_2f951d25b636_45 true false) =
    (false, true, true) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第四十六条　违反本条例规定，机动车排放检验机构有下列行为之一的，按照以下规定处理：
（一）伪造机动车排放检验结果或者出具虚假排放检验报告的，由生态环境主管部门没收违法所得，处十万元以上五十万元以下的罚款；情节严重的，由市场监管部门取消其检验资格；
（二）未按照规定公开检验程序、检验方法、排放限值等内容的，由生态环境主管部门责令改正，处一千元以上五千元以下的罚款；
（三）未按照国家及本市确定的检验方法、技术规范和排放标准进行排放检验的，由生态环境主管部门责令改正，处十万元以上二十万元以下的罚款；
（四）未与生态环境主管部门联网，或者未向生态环境主管部门实时传输排放检验数据、视频监控数据及其他与排放检验相关的管理数据和资料的，由生态环境主管部门责令改正，处二万元以上五万元以下的罚款；
（五）未建立机动车排放检验档案，或者未按照相关规定期限保存排放检验报告纸质档案、电子档案和历史检验视频的，由生态环境主管部门责令改正，处五千元以上二万元以下的罚款；
（六）排放检验机构及其人员直接或者间接从事机动车排放污染治理维修业务的，由生态环境主管部门责令改正，没收违法所得，并处二万元以上五万元以下的罚款。
任一情形 · 「违反本条例规定，机动车排放检验机构有下列行为之一的，按照以下规定处理：」
-/
def check_2f951d25b636_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2f951d25b636_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2f951d25b636_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2f951d25b636_46, and_assoc]
example : (check_2f951d25b636_46 false false false false false false, check_2f951d25b636_46 false false false false false true, check_2f951d25b636_46 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第四十七条　违反本条例规定，从事机动车发动机、机动车污染控制装置维修的单位未向交通运输部门联网传输机动车排放维修治理信息的，由交通运输部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2f951d25b636_47 := inBand 1000000 10000000
theorem rule_2f951d25b636_47 (fen : Nat) :
    check_2f951d25b636_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2f951d25b636_47 999999, check_2f951d25b636_47 1000000, check_2f951d25b636_47 10000000, check_2f951d25b636_47 10000001) =
    (false, true, true, false) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第四十九条　违反本条例规定，除应急抢险作业外，有下列行为之一的，由生态环境等主管部门按照职责责令改正，对非道路移动机械的所有人或者使用人予以处罚：
（一）使用排放不合格的非道路移动机械的，处每台五千元的罚款；
（二）拆除、停用或者擅自改装污染控制装置的，处每台五千元的罚款。
任一情形 · 「违反本条例规定，除应急抢险作业外，有下列行为之一的，由生态环境等主管部门按照职责责令改正，对非道路移动机械的所有人或者使用人予以处罚：」
-/
def check_2f951d25b636_49 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2f951d25b636_49 (x1 x2 : Bool) :
    check_2f951d25b636_49 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2f951d25b636_49]
example : (check_2f951d25b636_49 false false, check_2f951d25b636_49 false true, check_2f951d25b636_49 true false) =
    (false, true, true) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第五十四条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_2f951d25b636_54 := reached 20200501
theorem rule_2f951d25b636_54 (d : Nat) (h : check_2f951d25b636_54 d) (later : Nat) (le : d ≤ later) :
    check_2f951d25b636_54 later := reached_later h le
example : ¬ check_2f951d25b636_54 20200430 ∧ check_2f951d25b636_54 20200501 := by
  unfold check_2f951d25b636_54 reached
  decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第十七条　村民选举委员会应当在选举日的二十日以前公布选民名单，并发放选民证。
村民对公布的选民名单有异议的，可以在选民名单公布后的五日内向村民选举委员会提出申诉，超过五日的，村民选举委员会不再受理。村民选举委员会应当在接到申诉之日起三日内作出处理决定，并公布处理结果。
日数余量 · 「五日内」
-/
def check_86e101a0c174_17 := remaining .day 5
theorem rule_86e101a0c174_17 (used : Nat) :
    (∃ r : Int, check_86e101a0c174_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_86e101a0c174_17 .day 4, check_86e101a0c174_17 .day 5, check_86e101a0c174_17 .day 6, check_86e101a0c174_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第三十三条　全体选民的过半数参加投票，选举有效，正式候选人、竞选人或者另选人获得参加投票的选民过半数的选票，始得当选。
获得过半数选票的候选人、竞选人或者另选人的人数超过应选名额时，以得票多的当选。如遇票数相等不能确定当选人时，应当在当日或者次日对得票数相等的候选人、竞选人或者另选人再次投票，以得票多的当选。
获得过半数选票的当选人数少于应选名额时，应当在七日内就不足的名额另行选举。另行选举时，根据上次投票时候选人、竞选人得票多少的顺序，按照本办法的差额数确定候选人、竞选人名单。候选人、竞选人以得票多的当选，但是得票数不得少于选票的三分之一。经村民会议或者村民代表会议讨论同意，也可以不另行选举，根据投票结果，以得票多的当选，但是得票数不得少于选票的三分之一。
日数余量 · 「七日内」
-/
def check_86e101a0c174_33 := remaining .day 7
theorem rule_86e101a0c174_33 (used : Nat) :
    (∃ r : Int, check_86e101a0c174_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_86e101a0c174_33 .day 6, check_86e101a0c174_33 .day 7, check_86e101a0c174_33 .day 8, check_86e101a0c174_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第三十七条　村民委员会成员应当接受村民监督。村民会议有权罢免村民委员会成员。
本村五分之一以上有选举权的村民联名或者三分之一以上的村民代表联名，可以提出罢免村民委员会成员的要求。被提出罢免的村民委员会成员有权提出申辩意见。
罢免要求应当以书面形式向村民委员会和乡、民族乡、镇人民政府提出，并说明要求罢免的理由。
乡、民族乡、镇人民政府应当在接到罢免要求之日起十日内派员会同三名以上村民代表或者村民核实联名人数、了解罢免理由和申辩意见，并将核实的联名人数结果和了解的情况向村民公告。
日数余量 · 「十日内」
-/
def check_86e101a0c174_37 := remaining .day 10
theorem rule_86e101a0c174_37 (used : Nat) :
    (∃ r : Int, check_86e101a0c174_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_86e101a0c174_37 .day 9, check_86e101a0c174_37 .day 10, check_86e101a0c174_37 .day 11, check_86e101a0c174_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第三十八条　要求罢免村民委员会个别成员的，村民委员会应当在接到罢免要求之日起三十日内主持召开村民会议，投票表决罢免要求。
村民委员会逾期不主持召开村民会议表决罢免要求的，乡、民族乡、镇人民政府应当在逾期之日起十日内组织召开村民会议，投票表决罢免要求。
要求罢免村民委员会全体成员的，在乡、民族乡、镇人民政府指导下，由村民会议或者村民代表会议推选五至九人组成罢免委员会，由罢免委员会主持召开村民会议，投票表决罢免要求。
日数余量 · 「三十日内」
-/
def check_86e101a0c174_38 := remaining .day 30
theorem rule_86e101a0c174_38 (used : Nat) :
    (∃ r : Int, check_86e101a0c174_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_86e101a0c174_38 .day 29, check_86e101a0c174_38 .day 30, check_86e101a0c174_38 .day 31, check_86e101a0c174_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第四十三条　村民委员会成员在任期内有下列情形之一的，其职务自行终止：
（一）被判处刑罚的；
（二）丧失行为能力的；
（三）连续三个月以上无正当理由不参加村民委员会工作的。
任一情形 · 「村民委员会成员在任期内有下列情形之一的，其职务自行终止：」
-/
def check_86e101a0c174_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_86e101a0c174_43 (x1 x2 x3 : Bool) :
    check_86e101a0c174_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_86e101a0c174_43, and_assoc]
example : (check_86e101a0c174_43 false false false, check_86e101a0c174_43 false false true, check_86e101a0c174_43 true false false) =
    (false, true, true) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第四十七条　有下列行为之一的，由上一级人民政府予以纠正，并视情节轻重给予批评教育或者行政、纪律处分：
（一）无正当理由拖延村民委员会换届选举超过本办法规定的时限三个月的；
（二）擅自调整、变更村民委员会候选人的；
（三）选举过程中有弄虚作假行为的；
（四）未经法定程序通过，罢免村民委员会成员的；
（五）未经依法选举，指定、委派村民委员会成员的。
任一情形 · 「有下列行为之一的，由上一级人民政府予以纠正，并视情节轻重给予批评教育或者行政、纪律处分：」
-/
def check_86e101a0c174_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_86e101a0c174_47 (x1 x2 x3 x4 x5 : Bool) :
    check_86e101a0c174_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_86e101a0c174_47, and_assoc]
example : (check_86e101a0c174_47 false false false false false, check_86e101a0c174_47 false false false false true, check_86e101a0c174_47 true false false false false) =
    (false, true, true) := by decide

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文
第十六条　市标准化行政主管部门应当组织对地方标准进行技术审查。通过技术审查后，起草单位应当按照规定将地方标准相关材料报送市标准化行政主管部门审核。市标准化行政主管部门应当自收到报送材料之日起三十日内完成审核，对报送材料齐全、制定程序规范的地方标准予以批准并统一编号、统一发布，并自发布之日起六十日内报国务院标准化行政主管部门备案；审核未通过的，应当书面说明理由。
国家对地方标准的制定程序另有规定的，从其规定。
日数余量 · 「自收到报送材料之日起三十日内」
-/
def check_59b6e4cc1dc8_16 := remaining .day 30
theorem rule_59b6e4cc1dc8_16 (used : Nat) :
    (∃ r : Int, check_59b6e4cc1dc8_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_59b6e4cc1dc8_16 .day 29, check_59b6e4cc1dc8_16 .day 30, check_59b6e4cc1dc8_16 .day 31, check_59b6e4cc1dc8_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文
第十八条　市标准化行政主管部门应当建立地方标准实施信息反馈和评估机制，市有关行政主管部门应当将本部门、本行业地方标准的实施情况及时汇总分析。
市标准化行政主管部门根据反馈和评估情况组织对地方标准进行复审，复审周期一般不超过三年。对于复审结论为修订或者废止的，应当及时办理。
有下列情形之一的，应当组织即时复审：
（一）法律、法规、规章或者国家有关规定发生重大变化的；
（二）涉及的国家标准、行业标准或者地方标准发生重大变化的；
（三）关键技术、适用条件发生重大变化的；
（四）应当即时复审的其他情形。
任一情形 · 「有下列情形之一的，应当组织即时复审：」
-/
def check_59b6e4cc1dc8_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_59b6e4cc1dc8_18 (x1 x2 x3 x4 : Bool) :
    check_59b6e4cc1dc8_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_59b6e4cc1dc8_18, and_assoc]
example : (check_59b6e4cc1dc8_18 false false false false, check_59b6e4cc1dc8_18 false false false true, check_59b6e4cc1dc8_18 true false false false) =
    (false, true, true) := by decide

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文
第二十八条　违反本条例规定，侵占或者破坏农业、林业有害生物监测预报设施或者监测环境的，由植物保护机构责令改正、恢复原状，并可处二百元以上一千元以下罚款；构成犯罪的，依法追究刑事责任。损坏监测预报设施的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ecb1b01eda90_28 := inBand 20000 100000
theorem rule_ecb1b01eda90_28 (fen : Nat) :
    check_ecb1b01eda90_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ecb1b01eda90_28 19999, check_ecb1b01eda90_28 20000, check_ecb1b01eda90_28 100000, check_ecb1b01eda90_28 100001) =
    (false, true, true, false) := by decide

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文
第三十条　违反本条例规定，对发生农业、林业有害生物危害不除治的，由植物保护机构责令限期除治。逾期不除治，其后果已经或者将破坏自然资源的，可以依法由农业行政主管部门代为除治，除治费用由责任人承担；造成有害生物扩散蔓延的，由植物保护机构对个人处二百元以上二千元以下罚款，对组织处三千元以上三万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_ecb1b01eda90_30 := inBand 20000 200000
theorem rule_ecb1b01eda90_30 (fen : Nat) :
    check_ecb1b01eda90_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ecb1b01eda90_30 19999, check_ecb1b01eda90_30 20000, check_ecb1b01eda90_30 200000, check_ecb1b01eda90_30 200001) =
    (false, true, true, false) := by decide

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文
第三十一条　违反本条例规定，推广、销售、使用国家和本市明令禁止使用的植物保护技术和产品的，由植物保护机构责令其停止违法行为，没收违法产品和违法所得，并按下列规定给予处罚：
（一）推广国家或者本市明令禁止使用的植物保护技术、产品的，处一千元以上一万元以下罚款；
（二）销售国家或者本市明令禁止使用的植物保护产品的，处二千元以上二万元以下罚款；
（三）使用国家或者本市明令禁止使用的植物保护技术、产品的，处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ecb1b01eda90_31 := inBand 100000 1000000
theorem rule_ecb1b01eda90_31 (fen : Nat) :
    check_ecb1b01eda90_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ecb1b01eda90_31 99999, check_ecb1b01eda90_31 100000, check_ecb1b01eda90_31 1000000, check_ecb1b01eda90_31 1000001) =
    (false, true, true, false) := by decide

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文
第三十二条　违反本条例规定，擅自引进本市未曾发生的农业、林业有害生物活体的，由植物保护机构予以封存、没收、责令销毁或者进行无害化处理，并处一千元以上一万元以下罚款。经批准进行试验研究而未采取严密措施的，由植物保护机构责令改正；逾期不改的，责令停止试验；造成有害生物扩散的，处三千元以上三万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ecb1b01eda90_32 := inBand 100000 1000000
theorem rule_ecb1b01eda90_32 (fen : Nat) :
    check_ecb1b01eda90_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ecb1b01eda90_32 99999, check_ecb1b01eda90_32 100000, check_ecb1b01eda90_32 1000000, check_ecb1b01eda90_32 1000001) =
    (false, true, true, false) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文
第三十一条　违反本条例规定，将遗体运往外地的，由市殡葬事业管理机构或者区民政部门处五百元以上五千元以下罚款。
违反本条例规定，将遗体土葬的，由市殡葬事业管理机构或者区民政部门会同当地乡、镇人民政府责令死者家属起葬、安排火化，拒不执行的，按照国家有关规定处理。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_64835e543afa_31 := inBand 50000 500000
theorem rule_64835e543afa_31 (fen : Nat) :
    check_64835e543afa_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_64835e543afa_31 49999, check_64835e543afa_31 50000, check_64835e543afa_31 500000, check_64835e543afa_31 500001) =
    (false, true, true, false) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文
第三十二条　违反本条例规定，从事遗体运送、存放业务的，由市殡葬事业管理机构或者区民政部门责令停止违法活动，并处一万元以上五万元以下罚款，对违法从事遗体运送的车辆依法予以登记保存。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_64835e543afa_32 := inBand 1000000 5000000
theorem rule_64835e543afa_32 (fen : Nat) :
    check_64835e543afa_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_64835e543afa_32 999999, check_64835e543afa_32 1000000, check_64835e543afa_32 5000000, check_64835e543afa_32 5000001) =
    (false, true, true, false) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文
第三十三条　违反本条例规定，办理丧事活动妨害公共秩序、危害公共安全、侵害他人合法权益，影响市容环境或者利用丧事活动勒索财物的，由市殡葬事业管理机构或者区民政部门予以制止；违反治安管理的，由公安机关依法予以治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本条例规定，在街道、楼群等公共场所停放遗体、搭设灵棚，摆放或者焚烧纸牛、纸马等迷信用品，进行吹打念经、抛撒纸钱等迷信活动，或者在干线道路两侧摆放花圈、花篮的，由市殡葬事业管理机构或者区民政部门责令死者家属改正，并可以处二百元以上一千元以下罚款；公安、生态环境、城市管理、市场监管等部门执法时先发现的，也可以按照规定的职责依法处理。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_64835e543afa_33 := inBand 20000 100000
theorem rule_64835e543afa_33 (fen : Nat) :
    check_64835e543afa_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_64835e543afa_33 19999, check_64835e543afa_33 20000, check_64835e543afa_33 100000, check_64835e543afa_33 100001) =
    (false, true, true, false) := by decide

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文
第四十九条　民办学校擅自将用于教育教学的场地、校舍改作他用的，由审批机关责令限期改正，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，由审批机关吊销办学许可证，由登记管理部门撤销登记。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_34d0618c519f_49 := inBand 5000000 10000000
theorem rule_34d0618c519f_49 (fen : Nat) :
    check_34d0618c519f_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_34d0618c519f_49 4999999, check_34d0618c519f_49 5000000, check_34d0618c519f_49 10000000, check_34d0618c519f_49 10000001) =
    (false, true, true, false) := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文
第七十八条　国家机关、事业单位及其工作人员违反本条例规定，有下列行为之一的，由有权机关按照法定职责责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理，构成犯罪的，依法追究刑事责任：
（一）因所有制形式不同设置或者变相设置不平等标准或者条件；
（二）未经公平竞争审查或者未通过公平竞争审查出台政策措施；
（三）违法限制或者排斥民营经济组织参与政府采购、招标投标等活动；
（四）干预依法应当由民营经济组织自主决策的事项；
（五）利用行政或者刑事手段违法干预经济纠纷；
（六）强制或者变相强制民营经济组织赞助捐赠或者向民营经济组织摊派财物；
（七）没有法律、法规依据，强制或者变相强制民营经济组织参加评比、达标、表彰、培训、考核、考试以及类似活动，或者借前述活动向民营经济组织收费或者变相收费；
（八）强制或者变相强制民营经济组织参加行业协会商会等社会组织、接受指定服务、订购报刊、接受有偿新闻、购买指定产品或者购买法律、行政法规规定强制保险以外的保险；
（九）违反法律规定实施征收、征用或者查封、扣押、冻结等措施；
（十）未按照规定及时公布涉及民营经济组织政策信息；
（十一）未按照规定受理、办理民营经济组织诉求或者反馈办理结果。
任一情形 · 「国家机关、事业单位及其工作人员违反本条例规定，有下列行为之一的，由有权机关按照法定职责责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理，构成犯罪的，依法追究刑事责任：」
-/
def check_faf73ea8e947_78 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_faf73ea8e947_78 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_faf73ea8e947_78 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_faf73ea8e947_78, and_assoc]
example : (check_faf73ea8e947_78 false false false false false false false false false false false, check_faf73ea8e947_78 false false false false false false false false false false true, check_faf73ea8e947_78 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文
第八十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_faf73ea8e947_82 := reached 20260101
theorem rule_faf73ea8e947_82 (d : Nat) (h : check_faf73ea8e947_82 d) (later : Nat) (le : d ≤ later) :
    check_faf73ea8e947_82 later := reached_later h le
example : ¬ check_faf73ea8e947_82 20251231 ∧ check_faf73ea8e947_82 20260101 := by
  unfold check_faf73ea8e947_82 reached
  decide

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文
第四十条　违反本条例规定，气候可行性论证机构有下列行为之一的，由市和区气象主管机构按照权限责令改正，给予警告，可以并处三万元以下罚款：
（一）使用不符合国家气象技术标准的气象资料进行气候可行性论证的；
（二）伪造气象资料或者其他原始资料的；
（三）出具虚假论证报告的；
（四）涂改、伪造气候可行性论证报告书面评审意见的。
任一情形 · 「违反本条例规定，气候可行性论证机构有下列行为之一的，由市和区气象主管机构按照权限责令改正，给予警告，可以并处三万元以下罚款：」
-/
def check_b1d0296d60e2_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b1d0296d60e2_40 (x1 x2 x3 x4 : Bool) :
    check_b1d0296d60e2_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b1d0296d60e2_40, and_assoc]
example : (check_b1d0296d60e2_40 false false false false, check_b1d0296d60e2_40 false false false true, check_b1d0296d60e2_40 true false false false) =
    (false, true, true) := by decide

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文
第四十二条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_b1d0296d60e2_42 := reached 20240901
theorem rule_b1d0296d60e2_42 (d : Nat) (h : check_b1d0296d60e2_42 d) (later : Nat) (le : d ≤ later) :
    check_b1d0296d60e2_42 later := reached_later h le
example : ¬ check_b1d0296d60e2_42 20240831 ∧ check_b1d0296d60e2_42 20240901 := by
  unfold check_b1d0296d60e2_42 reached
  decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文
第二十二条　雷电灾害防护装置检测单位必须具备实施检测的相应资质，并接受装置所有人或者使用人的委托进行检测，对其检测结果负责。
雷电灾害防护装置检测单位的资质由市气象主管机构负责认定。
未取得检测资质或者超过资质等级进行检测的，其检测结果无效，气象主管机构应当给予警告，责令改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款；对超过资质等级进行检测的单位，还可以取消其检测资质。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_791c271d9640_22 := inBand 1000000 5000000
theorem rule_791c271d9640_22 (fen : Nat) :
    check_791c271d9640_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_791c271d9640_22 999999, check_791c271d9640_22 1000000, check_791c271d9640_22 5000000, check_791c271d9640_22 5000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第二十九条　禁止下列污染地表水和地下水的行为：
（一）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（二）直接或者间接向水体排放油类、酸液、碱液；
（三）向水体排放、倾倒工业废渣、垃圾或者其他废弃物；
（四）在河流、湖泊、渠道、水库等最高水位线以下的滩地和岸坡堆放、存贮固体废弃物或者其他污染物；
（五）利用无防渗漏措施的沟渠、坑塘等输送或者存贮工业废水、含有毒污染物的废水、含病原体的污水或者其他废弃物；
（六）直接或者间接向水体排放剧毒废液，或者将含有可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（七）通过雨水管道、暗管违法排放水污染物；
（八）通过渗井、渗坑、灌注等方式违法向地下排放水污染物；
（九）向水体排放、倾倒放射性固体废物或者含有放射性物质的废水；
（十）向水体排放可能影响水环境质量标准的含热废水或者含病原体的污水。
禁止行为 · 「禁止下列污染地表水和地下水的行为：」
-/
def check_6796228f520e_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_6796228f520e_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_6796228f520e_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_6796228f520e_29, and_assoc]
example : (check_6796228f520e_29 false false false false false false false false false false, check_6796228f520e_29 false false false false false false false false false true, check_6796228f520e_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第三十九条　饮用水水源准保护区内禁止下列行为：
（一）新建、扩建向水体排放污染物的建设项目，改建建设项目增加排污量的；
（二）乱砍滥伐树木，破坏植被，擅自采砂、取土等。
禁止行为 · 「饮用水水源准保护区内禁止下列行为：」
-/
def check_6796228f520e_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6796228f520e_39 (x1 x2 : Bool) :
    check_6796228f520e_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6796228f520e_39]
example : (check_6796228f520e_39 false false, check_6796228f520e_39 false true, check_6796228f520e_39 true false) =
    (false, true, true) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第七十条　违反本条例第十三条、第五十条第一款规定，企业事业单位和其他生产经营者超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放污染物的，由生态环境主管部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例规定，企业事业单位和其他生产经营者向城镇污水管网排放污水，水质不符合排水管理规定的，由城镇排水主管部门依照排水管理的有关规定予以处罚。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_6796228f520e_70 := inBand 10000000 100000000
theorem rule_6796228f520e_70 (fen : Nat) :
    check_6796228f520e_70 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6796228f520e_70 9999999, check_6796228f520e_70 10000000, check_6796228f520e_70 100000000, check_6796228f520e_70 100000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第七十一条　违反本条例第十六条规定，未依法取得排污许可证排放水污染物的，由生态环境主管部门责令停止排放或者限制生产、停产整治，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_6796228f520e_71 := inBand 10000000 100000000
theorem rule_6796228f520e_71 (fen : Nat) :
    check_6796228f520e_71 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6796228f520e_71 9999999, check_6796228f520e_71 10000000, check_6796228f520e_71 100000000, check_6796228f520e_71 100000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第七十四条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，处一万元以上十万元以下罚款：
（一）水污染防治设施因异常情况影响处理效果或者停止运行，未按照规定报告的；
（二）重点排污单位不依法公开或者不如实公开环境信息的。
任一情形 · 「违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，处一万元以上十万元以下罚款：」
-/
def check_6796228f520e_74 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6796228f520e_74 (x1 x2 : Bool) :
    check_6796228f520e_74 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6796228f520e_74]
example : (check_6796228f520e_74 false false, check_6796228f520e_74 false true, check_6796228f520e_74 true false) =
    (false, true, true) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第七十五条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治：
（一）拒报或者谎报有关水污染物排放申报事项的；
（二）未按照规定对所排放的水污染物进行监测或者未保存原始监测记录的；
（三）重点排污单位未按照要求安装、正常运行水污染物排放自动监测设备或者未与生态环境主管部门的监控设备联网的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_6796228f520e_75 := inBand 2000000 20000000
theorem rule_6796228f520e_75 (fen : Nat) :
    check_6796228f520e_75 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_6796228f520e_75 1999999, check_6796228f520e_75 2000000, check_6796228f520e_75 20000000, check_6796228f520e_75 20000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第七十六条　违反本条例第二十二条第一款规定篡改、伪造监测数据或者不正常运行水污染防治设施的，由生态环境主管部门责令限期改正或者责令限制生产、停产整治，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_6796228f520e_76 := inBand 10000000 100000000
theorem rule_6796228f520e_76 (fen : Nat) :
    check_6796228f520e_76 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6796228f520e_76 9999999, check_6796228f520e_76 10000000, check_6796228f520e_76 100000000, check_6796228f520e_76 100000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第七十七条　违反本条例第二十三条规定，未依法设置排污口的，由生态环境主管部门责令限期拆除，处二万元以上十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下罚款；情节严重的，可以责令停产整治。
违反有关河道管理规定在河道设置排污口的，由水行政主管部门依法给予处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_6796228f520e_77 := inBand 2000000 10000000
theorem rule_6796228f520e_77 (fen : Nat) :
    check_6796228f520e_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_6796228f520e_77 1999999, check_6796228f520e_77 2000000, check_6796228f520e_77 10000000, check_6796228f520e_77 10000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第七十八条　违反本条例第二十九条下列规定的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）违反第一项、第三项、第四项、第十项规定的，处二万元以上二十万元以下罚款；
（二）违反第二项、第五项、第六项、第九项规定的，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十九条第七项、第八项规定的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
在地表水饮用水水源一级保护区和二级保护区内有第二十九条第一项、第三项、第四项行为的，由水行政主管部门依照第一款规定实施处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_6796228f520e_78 := inBand 2000000 20000000
theorem rule_6796228f520e_78 (fen : Nat) :
    check_6796228f520e_78 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_6796228f520e_78 1999999, check_6796228f520e_78 2000000, check_6796228f520e_78 20000000, check_6796228f520e_78 20000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第七十九条　违反本条例第三十条规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）未采取防渗漏等措施，或者未建设地下水水质监测井进行监测的；
（二）加油站等的地下油罐未使用双层罐或者采取建造防渗池等其他有效措施，或者未进行防渗漏监测的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_6796228f520e_79 := inBand 2000000 20000000
theorem rule_6796228f520e_79 (fen : Nat) :
    check_6796228f520e_79 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_6796228f520e_79 1999999, check_6796228f520e_79 2000000, check_6796228f520e_79 20000000, check_6796228f520e_79 20000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第八十条　违反本条例第三十一条规定，船舶违法排放水污染物的，由海事管理机构责令停止违法行为，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_6796228f520e_80 := inBand 500000 5000000
theorem rule_6796228f520e_80 (fen : Nat) :
    check_6796228f520e_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6796228f520e_80 499999, check_6796228f520e_80 500000, check_6796228f520e_80 5000000, check_6796228f520e_80 5000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第八十一条　违反本条例第三十七条第一项、第三十八条第一项、第三十九条第一项规定，进行违法建设的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款；报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_6796228f520e_81 := inBand 10000000 50000000
theorem rule_6796228f520e_81 (fen : Nat) :
    check_6796228f520e_81 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_6796228f520e_81 9999999, check_6796228f520e_81 10000000, check_6796228f520e_81 50000000, check_6796228f520e_81 50000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第八十二条　违反本条例第三十七条第二项、第三十八条第二项规定，排放污水、工业废水的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款。设置排污口的，由所在地的区人民政府责令限期拆除，处十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，并可以责令停产整治。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_6796228f520e_82 := inBand 50000000 100000000
theorem rule_6796228f520e_82 (fen : Nat) :
    check_6796228f520e_82 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_6796228f520e_82 49999999, check_6796228f520e_82 50000000, check_6796228f520e_82 100000000, check_6796228f520e_82 100000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第八十三条　违反本条例规定，有下列行为之一的，由水行政主管部门责令停止违法行为，恢复原状，没收违法物品和工具，对单位处二万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款：
（一）损毁、擅自移动饮用水水源保护区地理界标、护栏围网和警示标志的；
（二）在饮用水水源一级保护区内饲养畜禽、水产养殖和擅自放生水生生物的；
（三）在饮用水水源一级保护区内使用炸鱼、毒鱼、电鱼的方法以及使用机动船只进行水产捕捞的；
（四）在饮用水水源一级保护区内组织游泳、垂钓、水上体育或者其他可能污染饮用水水源的活动的；
（五）在饮用水水源一级保护区内开办旅游观光、游船游览等活动的。
在饮用水水源一级保护区和二级保护区内堆放、存贮工业废渣、固体废弃物和其他污染物的，由水行政主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担。涉及地下水饮用水水源保护区的，由生态环境主管部门实施处罚。
个人在饮用水水源一级保护区内游泳、垂钓、进行水上体育活动的，由水行政主管部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_6796228f520e_83 := inBand 2000000 10000000
theorem rule_6796228f520e_83 (fen : Nat) :
    check_6796228f520e_83 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_6796228f520e_83 1999999, check_6796228f520e_83 2000000, check_6796228f520e_83 10000000, check_6796228f520e_83 10000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第八十四条　违反本条例第四十五条规定，非法倾倒、偷排工业废水的，由生态环境主管部门责令停止违法行为，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6796228f520e_84 := inBand 1000000 10000000
theorem rule_6796228f520e_84 (fen : Nat) :
    check_6796228f520e_84 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6796228f520e_84 999999, check_6796228f520e_84 1000000, check_6796228f520e_84 10000000, check_6796228f520e_84 10000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第八十六条　违反本条例第五十二条规定，未对排放的水污染物进行预处理的，由生态环境主管部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_6796228f520e_86 := inBand 10000000 100000000
theorem rule_6796228f520e_86 (fen : Nat) :
    check_6796228f520e_86 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6796228f520e_86 9999999, check_6796228f520e_86 10000000, check_6796228f520e_86 100000000, check_6796228f520e_86 100000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第八十七条　违反本条例第五十三条规定，未将有毒有害废液单独收集并交由专业处理单位处理的，由生态环境主管部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6796228f520e_87 := inBand 1000000 10000000
theorem rule_6796228f520e_87 (fen : Nat) :
    check_6796228f520e_87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6796228f520e_87 999999, check_6796228f520e_87 1000000, check_6796228f520e_87 10000000, check_6796228f520e_87 10000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第八十九条　违反本条例第五十九条规定，在农业种植中利用工业废水和城镇污水灌溉、利用有毒有害污泥做肥料的，由农业农村主管部门责令停止违法行为，对单位处一万元以上五万元以下罚款，对个人处一千元以上五千元以下罚款。
在农业种植中违反规定使用剧毒、高残留农药的，由农业农村主管部门责令停止违法行为、采取措施消除危害；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6796228f520e_89 := inBand 1000000 5000000
theorem rule_6796228f520e_89 (fen : Nat) :
    check_6796228f520e_89 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6796228f520e_89 999999, check_6796228f520e_89 1000000, check_6796228f520e_89 5000000, check_6796228f520e_89 5000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第九十一条　企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）未依法取得排污许可证排放水污染物的；
（二）超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放水污染物的；
（三）通过雨水管道、暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的；
（四）排放法律、法规规定禁止排放的水污染物的。
任一情形 · 「企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_6796228f520e_91 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6796228f520e_91 (x1 x2 x3 x4 : Bool) :
    check_6796228f520e_91 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6796228f520e_91, and_assoc]
example : (check_6796228f520e_91 false false false false, check_6796228f520e_91 false false false true, check_6796228f520e_91 true false false false) =
    (false, true, true) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第九十五条　生态环境主管部门和其他负有水环境保护监督管理职责的部门在水污染防治工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分，构成犯罪的，依法追究刑事责任：
（一）违法作出行政许可决定的；
（二）接到对污染水环境行为的举报或者其他部门移送违法案件，不依法查处或者泄露举报人信息的；
（三）违反规定不公开水环境相关信息的；
（四）有滥用职权、玩忽职守、徇私舞弊的其他行为的。
任一情形 · 「生态环境主管部门和其他负有水环境保护监督管理职责的部门在水污染防治工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_6796228f520e_95 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6796228f520e_95 (x1 x2 x3 x4 : Bool) :
    check_6796228f520e_95 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6796228f520e_95, and_assoc]
example : (check_6796228f520e_95 false false false false, check_6796228f520e_95 false false false true, check_6796228f520e_95 true false false false) =
    (false, true, true) := by decide

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文
第六十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_1565e1b7abde_63 := reached 20260101
theorem rule_1565e1b7abde_63 (d : Nat) (h : check_1565e1b7abde_63 d) (later : Nat) (le : d ≤ later) :
    check_1565e1b7abde_63 later := reached_later h le
example : ¬ check_1565e1b7abde_63 20251231 ∧ check_1565e1b7abde_63 20260101 := by
  unfold check_1565e1b7abde_63 reached
  decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第十七条　在河道管理范围内禁止下列行为：
（一）损毁堤防、护岸、闸坝、截渗沟等水工程建筑物和防汛设施，损毁测量设施、警示标志、安全监控等附属设施；
（二）占用、封堵防汛抢险通道；
（三）在堤防和护堤地内采砂、采石、取土、挖筑池塘；
（四）设置阻水渔具或者其他障碍物；
（五）倾倒、弃置矿渣、石渣、煤灰、泥土、垃圾等废弃物；
（六）载重量三吨以上的非防汛抢险车辆在未铺设路面的堤顶通行；
（七）非水库管理船只在水库大坝坝前五百米范围内滞留；
（八）水闸、橡胶坝引排水期间，船只和人员在其管理范围内滞留；
（九）在河道内直接利用水体进行实验；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在河道管理范围内禁止下列行为：」
-/
def check_f3f9cd133403_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f3f9cd133403_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f3f9cd133403_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f3f9cd133403_17, and_assoc]
example : (check_f3f9cd133403_17 false false false false false false false false false false, check_f3f9cd133403_17 false false false false false false false false false true, check_f3f9cd133403_17 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第三十七条　有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，可以处一万元以上三万元以下罚款，有违法所得的，没收违法所得；情节严重的，处三万元以上五万元以下罚款：
（一）占用、封堵防汛抢险通道；
（二）载重量三吨以上的非防汛抢险车辆在未铺设路面的堤顶通行；
（三）在河道内直接利用水体进行实验。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f3f9cd133403_37 := inBand 1000000 3000000
theorem rule_f3f9cd133403_37 (fen : Nat) :
    check_f3f9cd133403_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f3f9cd133403_37 999999, check_f3f9cd133403_37 1000000, check_f3f9cd133403_37 3000000, check_f3f9cd133403_37 3000001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第三十八条　有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，可以处五千元以上五万元以下罚款；造成损坏的，依法承担民事责任；应当给予治安管理处罚的，依照治安管理处罚法的规定处罚；构成犯罪的，依法追究刑事责任。
（一）损毁堤防、护岸、闸坝、截渗沟等水工程建筑物、水工程设施；
（二）在堤防和护堤地内采砂、采石、取土、挖筑池塘；
（三）损毁防汛设施、测量设施、警示标志、安全监控等附属设施；
（四）在河道保护范围内从事打井、钻探、爆破、挖筑池塘、采石、取土等危害堤防安全的活动。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f3f9cd133403_38 := inBand 500000 5000000
theorem rule_f3f9cd133403_38 (fen : Nat) :
    check_f3f9cd133403_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f3f9cd133403_38 499999, check_f3f9cd133403_38 500000, check_f3f9cd133403_38 5000000, check_f3f9cd133403_38 5000001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第三十九条　在易于发生山体滑坡、崩岸、泥石流等灾害的山区河道从事开山、采石、采矿、开荒等危及山体稳定活动的，由水行政主管部门责令停止违法行为，没收违法所得，对个人处一千元以上一万元以下罚款，对单位处二万元以上二十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f3f9cd133403_39 := inBand 100000 1000000
theorem rule_f3f9cd133403_39 (fen : Nat) :
    check_f3f9cd133403_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f3f9cd133403_39 99999, check_f3f9cd133403_39 100000, check_f3f9cd133403_39 1000000, check_f3f9cd133403_39 1000001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十条　在河道管理范围内有下列行为之一的，由水行政主管部门责令改正，给予警告，并对个人处二百元以上五百元以下罚款，对单位处一万元以上三万元以下罚款：
（一）设置阻水渔具或者其他障碍物；
（二）非水库管理船只在水库大坝坝前五百米范围内滞留；
（三）水闸、橡胶坝引排水期间，船只和有关人员在其管理范围内滞留。
任一情形 · 「在河道管理范围内有下列行为之一的，由水行政主管部门责令改正，给予警告，并对个人处二百元以上五百元以下罚款，对单位处一万元以上三万元以下罚款：」
-/
def check_f3f9cd133403_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f3f9cd133403_40 (x1 x2 x3 : Bool) :
    check_f3f9cd133403_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f3f9cd133403_40, and_assoc]
example : (check_f3f9cd133403_40 false false false, check_f3f9cd133403_40 false false true, check_f3f9cd133403_40 true false false) =
    (false, true, true) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十一条　有下列行为之一的，由水行政主管部门责令限期改正、采取补救措施外，可以并处警告、一万元以上五万元以下罚款、没收违法所得；对有关责任人员，由其所在单位或者上级主管机关给予行政处分；构成犯罪的，依法追究刑事责任：
（一）涉河建设工程、河道整治、提升改造河道景观等建设项目擅自降低堤防高度或者防洪标准；
（二）河道管理范围内已建的涵闸、泵站、码头和埋设的管道、缆线等设施不符合堤防安全要求，拒不改建或者拒不采取补救措施；
（三）未经批准填堵、占用、拆毁河流故道、旧堤、原有工程设施；
（四）未经批准在河道内固定船只、修建水上设施；
（五）未经批准或者未按照水行政主管部门的规定在滩地内钻探、开采地下资源、进行考古发掘。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f3f9cd133403_41 := inBand 1000000 5000000
theorem rule_f3f9cd133403_41 (fen : Nat) :
    check_f3f9cd133403_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f3f9cd133403_41 999999, check_f3f9cd133403_41 1000000, check_f3f9cd133403_41 5000000, check_f3f9cd133403_41 5000001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十二条　壅水、阻水严重的桥梁、引道、码头和其他跨河工程设施的产权单位或者管理单位未在规定期限内改建或拆除的，由水行政主管部门责令限期改建或者拆除，逾期不拆除的强行拆除，所需费用由违法单位或者个人承担，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f3f9cd133403_42 := inBand 1000000 10000000
theorem rule_f3f9cd133403_42 (fen : Nat) :
    check_f3f9cd133403_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f3f9cd133403_42 999999, check_f3f9cd133403_42 1000000, check_f3f9cd133403_42 10000000, check_f3f9cd133403_42 10000001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十三条　擅自营造、砍伐或者破坏护堤护岸林木的，由水行政主管部门责令停止违法行为、采取补救措施，可以并处警告、没收违法所得；处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；对有关责任人员，由其所在单位或者上级主管机关给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f3f9cd133403_43 := inBand 100000 500000
theorem rule_f3f9cd133403_43 (fen : Nat) :
    check_f3f9cd133403_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f3f9cd133403_43 99999, check_f3f9cd133403_43 100000, check_f3f9cd133403_43 500000, check_f3f9cd133403_43 500001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十四条　建设项目性质、规模、地点变更，建设单位未重新办理手续的，由水行政主管部门责令停止违法行为，限期补办有关手续，处一万元以上十万元以下罚款。
建设项目经批准后，建设单位拒绝与水行政主管部门签订安全保障责任书或者未按照责任书要求清理施工现场的，或者工程竣工后，建设单位未将工程竣工报告、质检报告、竣工图报送水行政主管部门的，由水行政主管部门责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f3f9cd133403_44 := inBand 1000000 10000000
theorem rule_f3f9cd133403_44 (fen : Nat) :
    check_f3f9cd133403_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f3f9cd133403_44 999999, check_f3f9cd133403_44 1000000, check_f3f9cd133403_44 10000000, check_f3f9cd133403_44 10000001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十五条　未经批准在河道管理范围内修建围堤、阻水渠道、阻水道路的，由水行政主管部门责令停止违法行为、采取补救措施外，可以并处警告、没收非法所得；并处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；对有关责任人员，由其所在单位或者上级主管机关给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f3f9cd133403_45 := inBand 1000000 3000000
theorem rule_f3f9cd133403_45 (fen : Nat) :
    check_f3f9cd133403_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f3f9cd133403_45 999999, check_f3f9cd133403_45 1000000, check_f3f9cd133403_45 3000000, check_f3f9cd133403_45 3000001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十六条　在防汛抢险期间，除防汛抢险车辆以外的其他车辆在堤顶通行的，由水行政主管部门责令限期改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f3f9cd133403_46 := inBand 100000 1000000
theorem rule_f3f9cd133403_46 (fen : Nat) :
    check_f3f9cd133403_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f3f9cd133403_46 99999, check_f3f9cd133403_46 100000, check_f3f9cd133403_46 1000000, check_f3f9cd133403_46 1000001) =
    (false, true, true, false) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十八条　有下列行为之一的，水行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、没收非法所得；并处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；对有关责任人员，由其所在单位或者上级主管机关给予行政处分；构成犯罪的，依法追究刑事责任：
（一）在堤防、护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动的；
（二）汛期违反防汛指挥部防汛抢险指令的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f3f9cd133403_48 := inBand 100000 1000000
theorem rule_f3f9cd133403_48 (fen : Nat) :
    check_f3f9cd133403_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f3f9cd133403_48 99999, check_f3f9cd133403_48 100000, check_f3f9cd133403_48 1000000, check_f3f9cd133403_48 1000001) =
    (false, true, true, false) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第十条　未持有中华人民共和国海员证或者船员服务簿的出海作业人员，应当向船籍港或者船舶所在地公安边防部门申领出海船民证。
有下列情形之一的，公安边防部门不予办理出海船民证：
(一)刑事案件的被告人和犯罪嫌疑人；
(二)被判处管制、宣告缓刑和假释的罪犯在刑罚执行期间；
(三)司法机关通知限制离境的人员；
(四)其他不宜从事出海生产作业的人员。
任一情形 · 「有下列情形之一的，公安边防部门不予办理出海船民证：」
-/
def check_93b9635b56c0_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_93b9635b56c0_10 (x1 x2 x3 x4 : Bool) :
    check_93b9635b56c0_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_93b9635b56c0_10, and_assoc]
example : (check_93b9635b56c0_10 false false false false, check_93b9635b56c0_10 false false false true, check_93b9635b56c0_10 true false false false) =
    (false, true, true) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第十一条　公安边防部门应当将办理出海船舶户口簿、出海船民证的依据、条件、程序、期限，以及需要提交材料的目录、申请书示范文本等，在办证场所和互联网上公示。
公安边防部门能够现场办理出海船舶户口簿、出海船民证的，应当现场办理；不能够现场办理的，应当自受理之日起十日内作出决定。对申请材料不齐全的，应当一次告知申请人需要补正的全部内容。
日数余量 · 「自受理之日起十日内」
-/
def check_93b9635b56c0_11 := remaining .day 10
theorem rule_93b9635b56c0_11 (used : Nat) :
    (∃ r : Int, check_93b9635b56c0_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_93b9635b56c0_11 .day 9, check_93b9635b56c0_11 .day 10, check_93b9635b56c0_11 .day 11, check_93b9635b56c0_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第二十二条　违反本条例规定，有下列情形之一的，由公安边防部门对船舶所有人或者船长处二百元以上一千元以下罚款；情节严重的，由公安边防部门吊销出海船舶户口簿：
(一)无出海船舶户口簿出海的；
(二)船舶出港前和入港后，未及时向公安边防部门备案的；
(三)未办理出海船舶户口簿变更、注销手续的；
(四)伪造、冒用、出借、涂改出海船舶户口簿的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_93b9635b56c0_22 := inBand 20000 100000
theorem rule_93b9635b56c0_22 (fen : Nat) :
    check_93b9635b56c0_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_93b9635b56c0_22 19999, check_93b9635b56c0_22 20000, check_93b9635b56c0_22 100000, check_93b9635b56c0_22 100001) =
    (false, true, true, false) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第二十三条　违反本条例规定，未保持船名、船号、船籍港字迹清晰或者遮盖、涂改、伪造、冒用船名、船号、船籍港的，由公安边防部门对船舶所有人或者船长处五百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_93b9635b56c0_23 := inBand 50000 200000
theorem rule_93b9635b56c0_23 (fen : Nat) :
    check_93b9635b56c0_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_93b9635b56c0_23 49999, check_93b9635b56c0_23 50000, check_93b9635b56c0_23 200000, check_93b9635b56c0_23 200001) =
    (false, true, true, false) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第二十四条　违反本条例规定，无出海船民证件出海作业或者伪造、冒用、出借、涂改出海船民证件的，由公安边防部门对船长或者直接责任人员处一千元以上一万元以下罚款；情节严重的，由公安边防部门吊销出海船民证。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_93b9635b56c0_24 := inBand 100000 1000000
theorem rule_93b9635b56c0_24 (fen : Nat) :
    check_93b9635b56c0_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_93b9635b56c0_24 99999, check_93b9635b56c0_24 100000, check_93b9635b56c0_24 1000000, check_93b9635b56c0_24 1000001) =
    (false, true, true, false) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第二十五条　违反本条例规定，未随船携带出海船舶户口簿或者出海船民证件出海的，由公安边防部门对船长处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_93b9635b56c0_25 := inBand 20000 100000
theorem rule_93b9635b56c0_25 (fen : Nat) :
    check_93b9635b56c0_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_93b9635b56c0_25 19999, check_93b9635b56c0_25 20000, check_93b9635b56c0_25 100000, check_93b9635b56c0_25 100001) =
    (false, true, true, false) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第二十六条　违反本条例规定，客船、游船的经营者未如实登记出海旅客、游客身份信息的，由公安边防部门处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_93b9635b56c0_26 := inBand 20000 100000
theorem rule_93b9635b56c0_26 (fen : Nat) :
    check_93b9635b56c0_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_93b9635b56c0_26 19999, check_93b9635b56c0_26 20000, check_93b9635b56c0_26 100000, check_93b9635b56c0_26 100001) =
    (false, true, true, false) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第二十七条　违反本条例规定，有下列情形之一的，由公安边防部门对违法人员处二千元以上二万元以下罚款，可以并处吊销出海船舶户口簿、出海船民证：
(一)非法拦截、冲撞或者偷开他人船舶的；
(二)非法限制他人人身自由，扣押他人的船舶、船上物品或者其他财物的；
(三)强行收购、兜售、索要渔获物或者其他物品的；
(四)私藏、留用或者擅自处理海上拾得违禁物品的。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安边防部门对违法人员处二千元以上二万元以下罚款，可以并处吊销出海船舶户口簿、出海船民证：」
-/
def check_93b9635b56c0_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_93b9635b56c0_27 (x1 x2 x3 x4 : Bool) :
    check_93b9635b56c0_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_93b9635b56c0_27, and_assoc]
example : (check_93b9635b56c0_27 false false false false, check_93b9635b56c0_27 false false false true, check_93b9635b56c0_27 true false false false) =
    (false, true, true) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第二十八条　违反本条例规定，暴力争抢作业区域的，由公安边防部门对违法人员处五百元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款，可以并处吊销出海船舶户口簿、出海船民证。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_93b9635b56c0_28 := inBand 50000 500000
theorem rule_93b9635b56c0_28 (fen : Nat) :
    check_93b9635b56c0_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_93b9635b56c0_28 49999, check_93b9635b56c0_28 50000, check_93b9635b56c0_28 500000, check_93b9635b56c0_28 500001) =
    (false, true, true, false) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文
第十九条　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（五）遭受性侵害或者暴力伤害的刑事案件的未成年被害人主张相关权益；
（六）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：」
-/
def check_8a4910fa2c92_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8a4910fa2c92_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8a4910fa2c92_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8a4910fa2c92_19, and_assoc]
example : (check_8a4910fa2c92_19 false false false false false false, check_8a4910fa2c92_19 false false false false false true, check_8a4910fa2c92_19 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文
第二十三条　法律援助机构应当自收到法律援助申请之日起七日内进行审查，作出是否给予法律援助的决定。决定给予法律援助的，应当自作出决定之日起三日内指派法律援助人员为受援人提供法律援助；决定不给予法律援助的，应当书面告知申请人，并说明理由。
申请人提交的申请材料不齐全的，法律援助机构应当一次性告知申请人需要补充的材料或者要求申请人作出说明。申请人未按要求补充材料或者作出说明的，视为撤回申请。
申请人补充材料、作出说明所需的时间，法律援助机构请求异地法律援助机构协作核查的时间，不计入审查期限。
日数余量 · 「自收到法律援助申请之日起七日内」
-/
def check_8a4910fa2c92_23 := remaining .day 7
theorem rule_8a4910fa2c92_23 (used : Nat) :
    (∃ r : Int, check_8a4910fa2c92_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8a4910fa2c92_23 .day 6, check_8a4910fa2c92_23 .day 7, check_8a4910fa2c92_23 .day 8, check_8a4910fa2c92_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文
第四十二条　本规定自2024年11月1日起施行。
施行日 · 「本规定自2024年11月1日起施行。」
-/
def check_8a4910fa2c92_42 := reached 20241101
theorem rule_8a4910fa2c92_42 (d : Nat) (h : check_8a4910fa2c92_42 d) (later : Nat) (le : d ≤ later) :
    check_8a4910fa2c92_42 later := reached_later h le
example : ¬ check_8a4910fa2c92_42 20241031 ∧ check_8a4910fa2c92_42 20241101 := by
  unfold check_8a4910fa2c92_42 reached
  decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文
第十五条　申请海域使用有下列情形之一的，不予批准：
（一）不符合国土空间总体规划、海岸带及海洋空间规划的；
（二）严重破坏海洋资源或者损害海洋生态环境的；
（三）造成航道、港区、入海河口的淤积、堵塞，严重影响海上交通安全和港口作业的；
（四）导致岸滩侵蚀或者危害海岸工程安全和行洪排涝的；
（五）影响军事管理区、国防设施安全的；
（六）法律、法规禁止的其他情形。
任一情形 · 「申请海域使用有下列情形之一的，不予批准：」
-/
def check_8d1b01266d62_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8d1b01266d62_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8d1b01266d62_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8d1b01266d62_15, and_assoc]
example : (check_8d1b01266d62_15 false false false false false false, check_8d1b01266d62_15 false false false false false true, check_8d1b01266d62_15 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文
第十七条　海域使用申请依法批准后，海洋行政主管部门应当在十日内书面通知申请人。申请人在收到书面通知后，应当按照规定缴纳海域使用金，办理不动产登记，领取不动产权属证书。
海域使用权以招标、拍卖或者挂牌方式确定中标人、买受人后，中标人或者买受人应当按照规定缴纳合同价款，办理不动产登记，领取不动产权属证书。
海域使用权取得后，发生变更或者转移的法定情形的，应当依法办理不动产变更登记或者转移登记。
日数余量 · 「十日内」
-/
def check_8d1b01266d62_17 := remaining .day 10
theorem rule_8d1b01266d62_17 (used : Nat) :
    (∃ r : Int, check_8d1b01266d62_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8d1b01266d62_17 .day 9, check_8d1b01266d62_17 .day 10, check_8d1b01266d62_17 .day 11, check_8d1b01266d62_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文
第二十一条　有下列情形之一的，原批准用海的人民政府依法无偿收回海域使用权，并由不动产登记机构依法办理注销登记：
（一）海域使用权期限届满，未申请续期或者申请续期未获批准的；
（二）无正当理由闲置海域满一年的；
（三）法律、法规规定应当依法无偿收回海域使用权的其他情形。
任一情形 · 「有下列情形之一的，原批准用海的人民政府依法无偿收回海域使用权，并由不动产登记机构依法办理注销登记：」
-/
def check_8d1b01266d62_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8d1b01266d62_21 (x1 x2 x3 : Bool) :
    check_8d1b01266d62_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8d1b01266d62_21, and_assoc]
example : (check_8d1b01266d62_21 false false false, check_8d1b01266d62_21 false false true, check_8d1b01266d62_21 true false false) =
    (false, true, true) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文
第二十七条　申请临时使用海域的，应当按照国家有关规定提交相关材料。海洋行政主管部门应当自接到申请之日起十日内完成审核。同意临时使用海域的，作出临时海域使用许可决定；不同意临时使用海域的，书面通知申请人并说明理由。
日数余量 · 「自接到申请之日起十日内」
-/
def check_8d1b01266d62_27 := remaining .day 10
theorem rule_8d1b01266d62_27 (used : Nat) :
    (∃ r : Int, check_8d1b01266d62_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8d1b01266d62_27 .day 9, check_8d1b01266d62_27 .day 10, check_8d1b01266d62_27 .day 11, check_8d1b01266d62_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文
第三十四条　违反本条例第十二条规定，海域使用论证单位弄虚作假造成论证材料失实的，由市海洋行政主管部门没收违法所得，并可处以十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_8d1b01266d62_34 := inBand 10000000 30000000
theorem rule_8d1b01266d62_34 (fen : Nat) :
    check_8d1b01266d62_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_8d1b01266d62_34 9999999, check_8d1b01266d62_34 10000000, check_8d1b01266d62_34 30000000, check_8d1b01266d62_34 30000001) =
    (false, true, true, false) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文
第三十七条　违反本条例第二十八条第二款规定，不拆除临时使用海域的设施和构筑物的，由海洋行政主管部门责令限期拆除；逾期拒不拆除的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8d1b01266d62_37 := inBand 1000000 5000000
theorem rule_8d1b01266d62_37 (fen : Nat) :
    check_8d1b01266d62_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8d1b01266d62_37 999999, check_8d1b01266d62_37 1000000, check_8d1b01266d62_37 5000000, check_8d1b01266d62_37 5000001) =
    (false, true, true, false) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第二十条　经营者因提供商品或者服务不符合质量要求而承担修理、重作义务的，应当在约定的修理、重作期限内完成；未约定期限的，应当在三十日内完成。修理或者重作时，经营者不得向消费者收取费用。
日数余量 · 「三十日内」
-/
def check_25aa9dd86caf_20 := remaining .day 30
theorem rule_25aa9dd86caf_20 (used : Nat) :
    (∃ r : Int, check_25aa9dd86caf_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_25aa9dd86caf_20 .day 29, check_25aa9dd86caf_20 .day 30, check_25aa9dd86caf_20 .day 31, check_25aa9dd86caf_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第二十三条　经营者以电视直销、互联网销售、邮购销售等方式提供的商品，应当与其广告宣传的外观、性能、质量和用途相一致，并按照承诺的时限提供商品。
采用前款方式销售的商品与广告宣传不一致的，消费者在收到商品之日起7日内有权要求经营者退款或者更换，邮寄费用由经营者承担。
日数余量 · 「7日内」
-/
def check_25aa9dd86caf_23 := remaining .day 7
theorem rule_25aa9dd86caf_23 (used : Nat) :
    (∃ r : Int, check_25aa9dd86caf_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_25aa9dd86caf_23 .day 6, check_25aa9dd86caf_23 .day 7, check_25aa9dd86caf_23 .day 8, check_25aa9dd86caf_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第四十一条　消费者协会履行公益性职责，向有关行政管理部门和行业组织查询、反映情况、提出建议，有关行政管理部门和行业组织应当在三十日内给予书面答复。
日数余量 · 「三十日内」
-/
def check_25aa9dd86caf_41 := remaining .day 30
theorem rule_25aa9dd86caf_41 (used : Nat) :
    (∃ r : Int, check_25aa9dd86caf_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_25aa9dd86caf_41 .day 29, check_25aa9dd86caf_41 .day 30, check_25aa9dd86caf_41 .day 31, check_25aa9dd86caf_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第四十二条　消费者协会对消费者提供证据、事实基本清楚的投诉，应当即时受理；对没有提供证据或者事实不清的，应当在五个工作日内作出是否受理的决定，并书面通知消费者。
消费者协会受理消费者投诉后，应当在六十日内结束调解；逾期消费者要求继续调解的，调解期限可以延长三十日。
经调解达成协议的，根据双方要求可以制作调解协议书；调解达不成协议的，消费者协会应当告知当事人通过其他途径解决。
消费者协会受理消费者投诉、进行调解，不得收取费用。
工作日数余量 · 「五个工作日内」
-/
def check_25aa9dd86caf_42 := remaining .workday 5
theorem rule_25aa9dd86caf_42 (used : Nat) :
    (∃ r : Int, check_25aa9dd86caf_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_25aa9dd86caf_42 .workday 4, check_25aa9dd86caf_42 .workday 5, check_25aa9dd86caf_42 .workday 6, check_25aa9dd86caf_42 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第五十一条　经营者违反本条例第九条规定，发现其提供的商品或者服务存在缺陷而未采取有效措施防止危害发生，或者未向有关行政管理部门及时报告的，由市场监督管理部门或者有关行政管理部门责令改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_25aa9dd86caf_51 := inBand 1000000 10000000
theorem rule_25aa9dd86caf_51 (fen : Nat) :
    check_25aa9dd86caf_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_25aa9dd86caf_51 999999, check_25aa9dd86caf_51 1000000, check_25aa9dd86caf_51 10000000, check_25aa9dd86caf_51 10000001) =
    (false, true, true, false) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第五十二条　经营者违反本条例第十条规定，不尊重少数民族的风俗习惯造成严重社会影响的，由市场监督管理部门或者有关行政管理部门责令改正，并可处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_25aa9dd86caf_52 := inBand 1000000 5000000
theorem rule_25aa9dd86caf_52 (fen : Nat) :
    check_25aa9dd86caf_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_25aa9dd86caf_52 999999, check_25aa9dd86caf_52 1000000, check_25aa9dd86caf_52 5000000, check_25aa9dd86caf_52 5000001) =
    (false, true, true, false) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第五十三条　经营者违反本条例第十一条规定，向未成年人提供不适宜的商品或者服务，给未成年人造成损害的，由市场监督管理部门或者有关行政管理部门责令改正，并可处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_25aa9dd86caf_53 := inBand 1000000 5000000
theorem rule_25aa9dd86caf_53 (fen : Nat) :
    check_25aa9dd86caf_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_25aa9dd86caf_53 999999, check_25aa9dd86caf_53 1000000, check_25aa9dd86caf_53 5000000, check_25aa9dd86caf_53 5000001) =
    (false, true, true, false) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第五十六条　经营者违反本条例第二十九条第（六）项至第（十）项规定，欺诈消费者的，由市场监督管理部门或者有关行政管理部门责令改正，并处一千元以上一万元以下罚款；情节严重的，处以一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_25aa9dd86caf_56 := inBand 100000 1000000
theorem rule_25aa9dd86caf_56 (fen : Nat) :
    check_25aa9dd86caf_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_25aa9dd86caf_56 99999, check_25aa9dd86caf_56 100000, check_25aa9dd86caf_56 1000000, check_25aa9dd86caf_56 1000001) =
    (false, true, true, false) := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文
第五十五条　违反本条例规定，在人员密集场所营业、使用期间进行电焊、气焊、气割、油漆、砂轮切割等具有火灾危险的施工、维修作业的，由消防救援机构责令改正，对相关单位处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_cc42897975d9_55 := inBand 500000 5000000
theorem rule_cc42897975d9_55 (fen : Nat) :
    check_cc42897975d9_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cc42897975d9_55 499999, check_cc42897975d9_55 500000, check_cc42897975d9_55 5000000, check_cc42897975d9_55 5000001) =
    (false, true, true, false) := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文
第五十六条　违反本条例规定，用于居住的出租房屋不符合消防安全要求的，由乡镇人民政府、街道办事处责令限期改正；逾期不改正的，出租人是单位的，对单位处二千元以上五万元以下罚款，出租人是个人的，对个人处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_cc42897975d9_56 := inBand 200000 5000000
theorem rule_cc42897975d9_56 (fen : Nat) :
    check_cc42897975d9_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_cc42897975d9_56 199999, check_cc42897975d9_56 200000, check_cc42897975d9_56 5000000, check_cc42897975d9_56 5000001) =
    (false, true, true, false) := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文
第六十条　本条例自2021年11月9日起施行。
施行日 · 「本条例自2021年11月9日起施行。」
-/
def check_cc42897975d9_60 := reached 20211109
theorem rule_cc42897975d9_60 (d : Nat) (h : check_cc42897975d9_60 d) (later : Nat) (le : d ≤ later) :
    check_cc42897975d9_60 later := reached_later h le
example : ¬ check_cc42897975d9_60 20211108 ∧ check_cc42897975d9_60 20211109 := by
  unfold check_cc42897975d9_60 reached
  decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第六条　单位和个人使用规划确定用于养殖业的全民所有的水域、滩涂的，使用者应当向所在区人民政府渔业主管部门提出申请，由区人民政府核发养殖证，许可其使用该水域、滩涂从事养殖生产。
集体所有或者全民所有由农业集体经济组织使用的水域、滩涂，可以由个人或者集体承包，从事养殖生产。承包人依据承包合同向所在区人民政府领取养殖证。
利用跨区行政区域的水域、滩涂从事养殖生产的，须向市渔业主管部门提出申请，经市渔业主管部门审核，对符合规定的，市渔业主管部门报请市人民政府核发养殖证。
养殖证应当自收到申请之日起二十个工作日内核发。对不予核发的，应当书面答复申请人并说明理由。
工作日数余量 · 「自收到申请之日起二十个工作日内」
-/
def check_d30e0f7c973c_6 := remaining .workday 20
theorem rule_d30e0f7c973c_6 (used : Nat) :
    (∃ r : Int, check_d30e0f7c973c_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_d30e0f7c973c_6 .workday 19, check_d30e0f7c973c_6 .workday 20, check_d30e0f7c973c_6 .workday 21, check_d30e0f7c973c_6 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第三十八条　擅自占用列入保护范围内的重要渔业水域，责令限期恢复原状；逾期不恢复原状的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d30e0f7c973c_38 := inBand 500000 5000000
theorem rule_d30e0f7c973c_38 (fen : Nat) :
    check_d30e0f7c973c_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d30e0f7c973c_38 499999, check_d30e0f7c973c_38 500000, check_d30e0f7c973c_38 5000000, check_d30e0f7c973c_38 5000001) =
    (false, true, true, false) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第四十四条　违反本条例规定，不办理渔业船舶登记的，责令渔业船舶所有人限期办理；逾期不办理的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d30e0f7c973c_44 := inBand 20000 100000
theorem rule_d30e0f7c973c_44 (fen : Nat) :
    check_d30e0f7c973c_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d30e0f7c973c_44 19999, check_d30e0f7c973c_44 20000, check_d30e0f7c973c_44 100000, check_d30e0f7c973c_44 100001) =
    (false, true, true, false) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第四十五条　未随船携带船舶证书、船员证书的，予以警告，责令改正。拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d30e0f7c973c_45 := inBand 20000 100000
theorem rule_d30e0f7c973c_45 (fen : Nat) :
    check_d30e0f7c973c_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d30e0f7c973c_45 19999, check_d30e0f7c973c_45 20000, check_d30e0f7c973c_45 100000, check_d30e0f7c973c_45 100001) =
    (false, true, true, false) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第四十六条　未经批准，在渔港内新建、改建、扩建各种设施或者进行其他水上、水下施工作业的，责令停止作业、对直接责任人员予以警告，并可处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d30e0f7c973c_46 := inBand 50000 100000
theorem rule_d30e0f7c973c_46 (fen : Nat) :
    check_d30e0f7c973c_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d30e0f7c973c_46 49999, check_d30e0f7c973c_46 50000, check_d30e0f7c973c_46 100000, check_d30e0f7c973c_46 100001) =
    (false, true, true, false) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第四十七条　依法采取暂时扣押渔业船舶措施时，在处罚决定执行前，违规渔船船长应履行船长职责，配合渔业行政执法机构采取强制措施。拒不履行船长职责的，处五百元以上一万元以下罚款。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def check_d30e0f7c973c_47 := inBand 50000 1000000
theorem rule_d30e0f7c973c_47 (fen : Nat) :
    check_d30e0f7c973c_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_d30e0f7c973c_47 49999, check_d30e0f7c973c_47 50000, check_d30e0f7c973c_47 1000000, check_d30e0f7c973c_47 1000001) =
    (false, true, true, false) := by decide

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文
第二十八条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土、烧荒；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_39ebd596ca3b_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_39ebd596ca3b_28 (x1 x2 x3 x4 x5 : Bool) :
    check_39ebd596ca3b_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_39ebd596ca3b_28, and_assoc]
example : (check_39ebd596ca3b_28 false false false false false, check_39ebd596ca3b_28 false false false false true, check_39ebd596ca3b_28 true false false false false) =
    (false, true, true) := by decide

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文
第四十七条　违反本条例第十七条规定，建设项目擅自占用市级重要湿地的，由市规划资源主管部门或者区湿地保护管理部门等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上五千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_39ebd596ca3b_47 := inBand 50000 500000
theorem rule_39ebd596ca3b_47 (fen : Nat) :
    check_39ebd596ca3b_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_39ebd596ca3b_47 49999, check_39ebd596ca3b_47 50000, check_39ebd596ca3b_47 500000, check_39ebd596ca3b_47 500001) =
    (false, true, true, false) := by decide

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文
第五十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_39ebd596ca3b_50 := reached 20240101
theorem rule_39ebd596ca3b_50 (d : Nat) (h : check_39ebd596ca3b_50 d) (later : Nat) (le : d ≤ later) :
    check_39ebd596ca3b_50 later := reached_later h le
example : ¬ check_39ebd596ca3b_50 20231231 ∧ check_39ebd596ca3b_50 20240101 := by
  unfold check_39ebd596ca3b_50 reached
  decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第十九条　本市对燃气经营实行许可证制度。在本市从事燃气经营活动的企业应当向市公用事业管理部门提出申请，取得燃气经营许可证后方可营业。
申请燃气经营许可，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施，其中从事瓶装燃气经营活动的企业有运输、接卸、储存、罐装等完整生产设施，并设有残液回收装置；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
符合前款规定条件的，市公用事业管理部门应当自受理申请之日起十二个工作日内作出准予许可的决定。
需要变更、注销燃气经营许可的，应当向市公用事业管理部门提出申请。
工作日数余量 · 「自受理申请之日起十二个工作日内」
-/
def check_df29656f29ec_19 := remaining .workday 12
theorem rule_df29656f29ec_19 (used : Nat) :
    (∃ r : Int, check_df29656f29ec_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 12 :=
  remaining_iff .workday 12 used
example : (check_df29656f29ec_19 .workday 11, check_df29656f29ec_19 .workday 12, check_df29656f29ec_19 .workday 13, check_df29656f29ec_19 .day 12) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第二十八条　燃气经营企业不得有下列行为：
（一）拒绝向供气区域内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）冒用其他企业名称或者标识从事燃气经营、服务活动。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_df29656f29ec_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_df29656f29ec_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_df29656f29ec_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_df29656f29ec_28, and_assoc]
example : (check_df29656f29ec_28 false false false false false false false, check_df29656f29ec_28 false false false false false false true, check_df29656f29ec_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第三十三条　燃气用户应当按照约定期限支付燃气费用。
燃气用户有权就燃气收费、服务等事项向燃气经营企业进行查询，燃气经营企业应当自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向市场监管部门、城市管理部门以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十五个工作日内予以处理。
工作日数余量 · 「自收到查询申请之日起五个工作日内」
-/
def check_df29656f29ec_33 := remaining .workday 5
theorem rule_df29656f29ec_33 (used : Nat) :
    (∃ r : Int, check_df29656f29ec_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_df29656f29ec_33 .workday 4, check_df29656f29ec_33 .workday 5, check_df29656f29ec_33 .workday 6, check_df29656f29ec_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第三十四条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、迁移、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气或者毁损燃气设施；
（七）改变燃气用途或者转供燃气；
（八）无正当理由拒绝燃气经营企业入户安全检查；
（九）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_df29656f29ec_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_df29656f29ec_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_df29656f29ec_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_df29656f29ec_34, and_assoc]
example : (check_df29656f29ec_34 false false false false false false false false false, check_df29656f29ec_34 false false false false false false false false true, check_df29656f29ec_34 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第三十五条　燃气用户及相关单位和个人使用燃气气瓶，不得有下列行为：
（一）加热、曝晒、摔砸、滚动或者倒置燃气气瓶；
（二）用气瓶倒灌燃气或者倾倒气瓶内残液；
（三）用槽车直接向气瓶充装燃气。
禁止行为 · 「燃气用户及相关单位和个人使用燃气气瓶，不得有下列行为：」
-/
def check_df29656f29ec_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_df29656f29ec_35 (x1 x2 x3 : Bool) :
    check_df29656f29ec_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_df29656f29ec_35, and_assoc]
example : (check_df29656f29ec_35 false false false, check_df29656f29ec_35 false false true, check_df29656f29ec_35 true false false) =
    (false, true, true) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第五十九条　建设单位违反本条例规定，未将燃气设施建设工程竣工验收情况报市公用事业管理部门或者区城市管理部门备案的，由城市管理部门责令限期改正，逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_df29656f29ec_59 := inBand 1000000 10000000
theorem rule_df29656f29ec_59 (fen : Nat) :
    check_df29656f29ec_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_df29656f29ec_59 999999, check_df29656f29ec_59 1000000, check_df29656f29ec_59 10000000, check_df29656f29ec_59 10000001) =
    (false, true, true, false) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第六十条　燃气经营企业违反本条例规定，在经营过程中丧失或者部分丧失经营许可条件的，由城市管理部门责令限期改正，逾期未改正的，处二万元以上十万元以下罚款；情节严重的，吊销燃气经营许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_df29656f29ec_60 := inBand 2000000 10000000
theorem rule_df29656f29ec_60 (fen : Nat) :
    check_df29656f29ec_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_df29656f29ec_60 1999999, check_df29656f29ec_60 2000000, check_df29656f29ec_60 10000000, check_df29656f29ec_60 10000001) =
    (false, true, true, false) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第六十一条　燃气经营企业违反本条例规定，有下列行为之一的，由城市管理部门责令限期改正，处一万元以上十万元以下罚款：
（一）未制定保障方案，明确长期、稳定的气源和供气保障措施的；
（二）未对承担管理责任的燃气设施进行巡查、维护、检修和检验的；
（三）未公示业务流程、服务承诺、收费标准和服务热线的；
（四）未建立健全燃气用户服务管理信息系统，或者未完善燃气用户服务档案的；
（五）未二十四小时受理燃气用户燃气故障报修，并按照其承诺的时限或者与燃气用户约定的时间到现场维修的。
任一情形 · 「燃气经营企业违反本条例规定，有下列行为之一的，由城市管理部门责令限期改正，处一万元以上十万元以下罚款：」
-/
def check_df29656f29ec_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_df29656f29ec_61 (x1 x2 x3 x4 x5 : Bool) :
    check_df29656f29ec_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_df29656f29ec_61, and_assoc]
example : (check_df29656f29ec_61 false false false false false, check_df29656f29ec_61 false false false false true, check_df29656f29ec_61 true false false false false) =
    (false, true, true) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第六十二条　燃气经营企业违反本条例规定，未定期进行入户安全检查或者发现存在安全隐患未书面告知燃气用户进行整改的，由城市管理部门责令限期改正，处一万元以上十万元以下罚款；情节严重的，吊销燃气经营许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_df29656f29ec_62 := inBand 1000000 10000000
theorem rule_df29656f29ec_62 (fen : Nat) :
    check_df29656f29ec_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_df29656f29ec_62 999999, check_df29656f29ec_62 1000000, check_df29656f29ec_62 10000000, check_df29656f29ec_62 10000001) =
    (false, true, true, false) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第六十三条　燃气经营企业违反本条例规定，有下列行为之一的，由市场监管部门按照以下规定予以处罚：
（一）使用非法制造、报废、改装或者未经检验、检验不合格的气瓶充装燃气的，责令停止使用，处三万元以上三十万元以下罚款；
（二）充装没有设置信息标识的气瓶的，责令限期改正，处一万元以上五万元以下罚款；
（三）擅自充装非自有产权气瓶的，责令改正，处二万元以上二十万元以下罚款；情节严重的，吊销充装许可证；
（四）未按照规定对气瓶进行维护、保养或者将气瓶送检验机构进行检验的，责令限期改正；逾期未改正的，责令停止使用，处一万元以上十万元以下罚款。
任一情形 · 「燃气经营企业违反本条例规定，有下列行为之一的，由市场监管部门按照以下规定予以处罚：」
-/
def check_df29656f29ec_63 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_df29656f29ec_63 (x1 x2 x3 x4 : Bool) :
    check_df29656f29ec_63 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_df29656f29ec_63, and_assoc]
example : (check_df29656f29ec_63 false false false false, check_df29656f29ec_63 false false false true, check_df29656f29ec_63 true false false false) =
    (false, true, true) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第六十四条　燃气经营企业违反本条例规定，未在气瓶上设置符合规定的企业专有标记，未标明充装单位和服务电话，或者未实行实名制销售的，由城市管理部门责令限期改正，处一万元以上十万元以下罚款。
燃气经营企业违反本条例规定，销售充装单位擅自为非自有气瓶充装的瓶装燃气的，由城市管理部门责令改正，可以处一万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_df29656f29ec_64 := inBand 1000000 10000000
theorem rule_df29656f29ec_64 (fen : Nat) :
    check_df29656f29ec_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_df29656f29ec_64 999999, check_df29656f29ec_64 1000000, check_df29656f29ec_64 10000000, check_df29656f29ec_64 10000001) =
    (false, true, true, false) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第六十五条　燃气用户及相关单位和个人违反本条例规定，加热、曝晒、摔砸、滚动或者倒置燃气气瓶，用气瓶倒灌燃气或者倾倒气瓶内残液，或者用槽车直接向气瓶充装燃气的，由城市管理部门责令改正，对个人处五百元以上五千元以下罚款，对单位处五千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_df29656f29ec_65 := inBand 50000 500000
theorem rule_df29656f29ec_65 (fen : Nat) :
    check_df29656f29ec_65 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_df29656f29ec_65 49999, check_df29656f29ec_65 50000, check_df29656f29ec_65 500000, check_df29656f29ec_65 500001) =
    (false, true, true, false) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第六十六条　违反本条例规定，建设工程施工范围内有地下燃气管线等燃气设施，建设单位未会同施工单位与管道燃气经营企业共同制定燃气设施保护方案，建设单位、施工单位未采取相应的安全保护措施，或者施工单位未将燃气设施保护方案确定的安全保护措施纳入施工组织设计文件和工程安全措施的，由城市管理部门责令改正，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_df29656f29ec_66 := inBand 1000000 10000000
theorem rule_df29656f29ec_66 (fen : Nat) :
    check_df29656f29ec_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_df29656f29ec_66 999999, check_df29656f29ec_66 1000000, check_df29656f29ec_66 10000000, check_df29656f29ec_66 10000001) =
    (false, true, true, false) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第六十七条　管道燃气经营企业违反本条例规定，未派专业人员对建设工程施工进行现场指导的，由城市管理部门责令限期改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_df29656f29ec_67 := inBand 2000000 10000000
theorem rule_df29656f29ec_67 (fen : Nat) :
    check_df29656f29ec_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_df29656f29ec_67 1999999, check_df29656f29ec_67 2000000, check_df29656f29ec_67 10000000, check_df29656f29ec_67 10000001) =
    (false, true, true, false) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第十四条　已交付使用的新建物业有下列情形之一的，应当成立业主大会：
（一）业主入住率达百分之五十以上；
（二）首位业主实际入住达到二年以上。
任一情形 · 「已交付使用的新建物业有下列情形之一的，应当成立业主大会：」
-/
def check_d020bc3e5b24_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d020bc3e5b24_14 (x1 x2 : Bool) :
    check_d020bc3e5b24_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d020bc3e5b24_14]
example : (check_d020bc3e5b24_14 false false, check_d020bc3e5b24_14 false true, check_d020bc3e5b24_14 true false) =
    (false, true, true) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第二十六条　业主委员会作为业主大会的日常工作机构，执行业主大会的决定事项，履行下列职责：
（一）召集业主大会会议；
（二）定期报告有关决定执行情况，提出物业管理建议；
（三）在业主大会作出决定后三十日内，代表业主大会与物业服务企业签订、续签、变更或者解除物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（五）督促不交纳物业管理服务费的业主限期交纳；
（六）组织业主对物业共用部位、共用设施设备的维修、更新、改造方案进行书面确认，并监督实施；
（七）监督管理规约的实施；
（八）组织筹集专项维修资金；
（九）组织业主委员会换届和补选工作；
（十）完成业主大会交办的其他事项。
业主委员会不履行上述第三项、第九项职责的，在区物业管理行政主管部门的指导下，由街道办事处、乡镇人民政府可以按照有关规定组织选举新的业主委员会。
日数余量 · 「三十日内」
-/
def check_d020bc3e5b24_26 := remaining .day 30
theorem rule_d020bc3e5b24_26 (used : Nat) :
    (∃ r : Int, check_d020bc3e5b24_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d020bc3e5b24_26 .day 29, check_d020bc3e5b24_26 .day 30, check_d020bc3e5b24_26 .day 31, check_d020bc3e5b24_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第二十七条　业主委员会应当自选举产生之日起三十日内，持下列文件向物业所在地的街道办事处、乡镇人民政府办理备案手续：
（一）业主委员会选举情况和业主委员会成员的基本情况；
（二）业主大会议事规则；
（三）管理规约。
街道办事处、乡镇人民政府应当将备案情况，及时书面告知区物业管理行政主管部门。
备案内容发生变更的，业主委员会应当自变更之日起三十日内，将变更内容书面告知原备案部门。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_d020bc3e5b24_27 := remaining .day 30
theorem rule_d020bc3e5b24_27 (used : Nat) :
    (∃ r : Int, check_d020bc3e5b24_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d020bc3e5b24_27 .day 29, check_d020bc3e5b24_27 .day 30, check_d020bc3e5b24_27 .day 31, check_d020bc3e5b24_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第三十条　业主委员会换届的，原业主委员会应当在二十日内将保管的档案资料、印章和其他属于全体业主共同所有的财物，移交给新一届业主委员会。
业主委员会成员职务终止的，应当在五日内将其保管的有关资料、印章和财物移交业主委员会。
日数余量 · 「二十日内」
-/
def check_d020bc3e5b24_30 := remaining .day 20
theorem rule_d020bc3e5b24_30 (used : Nat) :
    (∃ r : Int, check_d020bc3e5b24_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d020bc3e5b24_30 .day 19, check_d020bc3e5b24_30 .day 20, check_d020bc3e5b24_30 .day 21, check_d020bc3e5b24_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第四十二条　规划、设计新建物业项目时，应当统筹规划、合理布局物业管理服务的各项设施，并按照开发建设项目规划出售部分总建筑面积的千分之三至千分之四确定物业管理用房，用于物业管理服务和业主活动。
开发建设单位应当按照规定在物业管理区域内配置必要的物业管理用房，并向业主进行公示。
开发建设单位应当自物业竣工验收合格之日起三十日内，将物业管理用房无偿移交给物业服务企业使用，并接受所在地的街道办事处、乡镇人民政府的监督。
日数余量 · 「自物业竣工验收合格之日起三十日内」
-/
def check_d020bc3e5b24_42 := remaining .day 30
theorem rule_d020bc3e5b24_42 (used : Nat) :
    (∃ r : Int, check_d020bc3e5b24_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d020bc3e5b24_42 .day 29, check_d020bc3e5b24_42 .day 30, check_d020bc3e5b24_42 .day 31, check_d020bc3e5b24_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第五十五条　物业服务企业接受委托从事物业管理服务活动，应当与业主大会签订物业服务合同。物业服务合同，对物业服务企业和全体业主具有约束力。
物业服务合同主要包括下列内容：
（一）业主大会和物业服务企业的名称；
（二）物业管理区域的范围；
（三）服务的内容；
（四）服务的标准；
（五）服务的费用；
（六）合同的期限；
（七）违约责任；
（八）合同的解除条件；
（九）双方需要约定的其他事项。
物业服务企业应当自物业服务合同签订之日起三十日内，将物业服务合同报物业所在地的区物业管理行政主管部门备案。
日数余量 · 「自物业服务合同签订之日起三十日内」
-/
def check_d020bc3e5b24_55 := remaining .day 30
theorem rule_d020bc3e5b24_55 (used : Nat) :
    (∃ r : Int, check_d020bc3e5b24_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d020bc3e5b24_55 .day 29, check_d020bc3e5b24_55 .day 30, check_d020bc3e5b24_55 .day 31, check_d020bc3e5b24_55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第五十九条　物业服务企业依照有关规定履行退出程序，并在合同终止之日起十日内，除向业主委员会移交本条例第四十四条规定的资料外，还应当同时移交下列资金、物品和资料：
（一）预收的物业管理服务费、场地占用费和收取的利用物业共用部位、设施和场地经营所得的收益余额；
（二）物业管理用房和属于业主共有的场地、设施设备；
（三）物业管理项目的档案资料；
（四）实行酬金制的，应当移交管理期间的财务资料。
未成立业主委员会的，在区物业管理行政主管部门监督下，向街道办事处或者乡镇人民政府移交。
新物业服务企业确定后，业主委员会或者街道办事处、乡镇人民政府应当将本条第一款所列资金、物品和资料，移交给新的物业服务企业。
日数余量 · 「十日内」
-/
def check_d020bc3e5b24_59 := remaining .day 10
theorem rule_d020bc3e5b24_59 (used : Nat) :
    (∃ r : Int, check_d020bc3e5b24_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d020bc3e5b24_59 .day 9, check_d020bc3e5b24_59 .day 10, check_d020bc3e5b24_59 .day 11, check_d020bc3e5b24_59 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第六十八条　开发建设单位违反本条例规定，有下列行为之一的，由相关行政主管部门予以处罚：
（一）在物业管理区域内不按照规定配置必要的物业管理用房的，由物业管理行政主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
（二）未在规定时间内向物业服务企业移交物业管理用房的，由区物业管理行政主管部门责令限期移交；逾期不移交的，处以物业管理用房总价款一倍以上二倍以下罚款。
（三）出售新建房屋时，未向购房人明示并组织购房人书面确认前期物业服务合同的，由区物业管理行政主管部门责令限期改正；逾期不改正的，处以五千元以上三万元以下罚款。
（四）未向前期物业服务企业提供资料的，由区物业管理行政主管部门责令限期提供；逾期不提供的，予以通报，处以五万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_d020bc3e5b24_68 := inBand 10000000 50000000
theorem rule_d020bc3e5b24_68 (fen : Nat) :
    check_d020bc3e5b24_68 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d020bc3e5b24_68 9999999, check_d020bc3e5b24_68 10000000, check_d020bc3e5b24_68 50000000, check_d020bc3e5b24_68 50000001) =
    (false, true, true, false) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第十七条　特种设备安装、改造、修理竣工后，安装、改造、修理的施工单位应当在验收后三十日内及时将相关技术资料和文件移交特种设备使用单位。特种设备使用单位应当将其存入该特种设备的安全技术档案。
特种设备经监督检验合格并竣工验收后，施工单位将技术资料移交给特种设备使用单位的即为交付使用。在交付使用前，施工单位应当采取措施防止该特种设备投入使用。
日数余量 · 「三十日内」
-/
def check_d171608ee244_17 := remaining .day 30
theorem rule_d171608ee244_17 (used : Nat) :
    (∃ r : Int, check_d171608ee244_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d171608ee244_17 .day 29, check_d171608ee244_17 .day 30, check_d171608ee244_17 .day 31, check_d171608ee244_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第二十五条　特种设备使用单位在特种设备投入使用前，应当依法向特种设备安全监督管理部门提交相关资料，办理使用登记，取得使用登记证书；属于需要调试的成套设备或者机组的，使用单位可以自投入使用之日起三十日内办理使用登记手续。登记标志应当置于该特种设备的显著位置。
按照安全技术规范规定需要变更使用登记的，使用单位应当到原登记部门办理变更登记手续。未办理变更登记手续的，不得继续使用。
日数余量 · 「自投入使用之日起三十日内」
-/
def check_d171608ee244_25 := remaining .day 30
theorem rule_d171608ee244_25 (used : Nat) :
    (∃ r : Int, check_d171608ee244_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d171608ee244_25 .day 29, check_d171608ee244_25 .day 30, check_d171608ee244_25 .day 31, check_d171608ee244_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第三十三条　特种设备有下列情形之一的应当报废：
（一）存在严重事故隐患，无修理、改造价值的；
（二）达到安全技术规范规定的报废条件的；
（三）法律、法规、规章规定应当报废的其他情形。
特种设备使用单位应当依法履行报废义务，采取必要措施消除该特种设备的使用功能，自报废之日起三十日内向原登记部门办理注销手续。特种设备的报废、销毁和回收等按照安全技术规范执行。
日数余量 · 「自报废之日起三十日内」
-/
def check_d171608ee244_33 := remaining .day 30
theorem rule_d171608ee244_33 (used : Nat) :
    (∃ r : Int, check_d171608ee244_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d171608ee244_33 .day 29, check_d171608ee244_33 .day 30, check_d171608ee244_33 .day 31, check_d171608ee244_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第四十五条　受检单位对检验、检测结果有异议的，可以自收到检验、检测报告之日起十五个工作日内，以书面形式向检验、检测机构提出。检验、检测机构应当自收到书面异议之日起十五个工作日内对受检单位提出的异议予以书面答复。
受检单位对检验、检测机构的答复仍有异议的，可以自收到答复之日起十五个工作日内，以书面形式向特种设备安全监督管理部门申诉。特种设备安全监督管理部门应当自收到申诉之日起十五个工作日内，另行组织检验、检测机构重新检验、检测或者组织专家对原检验、检测结果进行鉴定。
上述检验、检测、鉴定费用，由提出异议的单位先行支付。重新检验、检测或者鉴定结论证明原检验、检测结果有误的，该费用由出具原检验、检测结果的检验、检测机构承担。
在检验、检测结果异议和申诉期间，检验、检测结果仍然有效。
工作日数余量 · 「自收到检验、检测报告之日起十五个工作日内」
-/
def check_d171608ee244_45 := remaining .workday 15
theorem rule_d171608ee244_45 (used : Nat) :
    (∃ r : Int, check_d171608ee244_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_d171608ee244_45 .workday 14, check_d171608ee244_45 .workday 15, check_d171608ee244_45 .workday 16, check_d171608ee244_45 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第五十九条　违反本条例规定，从事特种设备生产的单位法定代表人或者主要负责人变更未按规定备案，或者单位名称、单位地址变更未按规定申请办理变更手续的，责令限期改正，处五千元罚款。
违反本条例规定，特种设备安装、改造、修理的施工单位在交付使用前，未采取措施防止特种设备投入使用的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d171608ee244_59 := inBand 1000000 10000000
theorem rule_d171608ee244_59 (fen : Nat) :
    check_d171608ee244_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d171608ee244_59 999999, check_d171608ee244_59 1000000, check_d171608ee244_59 10000000, check_d171608ee244_59 10000001) =
    (false, true, true, false) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第六十条　违反本条例规定，移动式压力容器、气瓶充装单位未保持充装许可条件的，责令限期改正；逾期未改正的，责令停止充装，处五万元以上五十万元以下罚款；情节严重的，依法吊销许可证。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_d171608ee244_60 := inBand 5000000 50000000
theorem rule_d171608ee244_60 (fen : Nat) :
    check_d171608ee244_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d171608ee244_60 4999999, check_d171608ee244_60 5000000, check_d171608ee244_60 50000000, check_d171608ee244_60 50000001) =
    (false, true, true, false) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第六十一条　违反本条例规定，有下列行为之一的，责令停止经营，没收违法经营的特种设备，处三万元以上三十万元以下罚款；有违法所得的，没收违法所得：
（一）销售、出租、出借未经许可生产或者未经检验、检验不合格的特种设备的；
（二）销售、出租、出借国家或者本市明令淘汰、已经报废的特种设备，或者未按照安全技术规范的要求进行维护保养的特种设备的。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_d171608ee244_61 := inBand 3000000 30000000
theorem rule_d171608ee244_61 (fen : Nat) :
    check_d171608ee244_61 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_d171608ee244_61 2999999, check_d171608ee244_61 3000000, check_d171608ee244_61 30000000, check_d171608ee244_61 30000001) =
    (false, true, true, false) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第六十二条　违反本条例规定，特种设备使用单位超过允许工作参数、范围使用特种设备的，责令停止使用有关特种设备，处三万元以上十五万元以下罚款；情节严重的，处十五万元以上三十万元以下罚款。
罚款区间 · 「三万元以上十五万元以下罚款」
-/
def check_d171608ee244_62 := inBand 3000000 15000000
theorem rule_d171608ee244_62 (fen : Nat) :
    check_d171608ee244_62 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_d171608ee244_62 2999999, check_d171608ee244_62 3000000, check_d171608ee244_62 15000000, check_d171608ee244_62 15000001) =
    (false, true, true, false) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第六十三条　违反本条例规定，取得特种设备许可证的单位涂改、倒卖、出租、出借特种设备许可证书的，责令停止违法行为，处五万元以上二十万元以下罚款；情节严重的，处二十万元以上五十万元以下罚款，并依法吊销相应许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_d171608ee244_63 := inBand 5000000 20000000
theorem rule_d171608ee244_63 (fen : Nat) :
    check_d171608ee244_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d171608ee244_63 4999999, check_d171608ee244_63 5000000, check_d171608ee244_63 20000000, check_d171608ee244_63 20000001) =
    (false, true, true, false) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第六十五条　违反本条例规定，学校、幼儿园以及医院、车站、机场、客运码头、商场、体育场馆、展览馆、公园、游乐场所等公众聚集场所的电梯未配备视频监控设施的，责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_d171608ee244_65 := inBand 200000 1000000
theorem rule_d171608ee244_65 (fen : Nat) :
    check_d171608ee244_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d171608ee244_65 199999, check_d171608ee244_65 200000, check_d171608ee244_65 1000000, check_d171608ee244_65 1000001) =
    (false, true, true, false) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第六十六条　违反本条例规定，电梯使用单位未在电梯的显著位置公示规定信息的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_d171608ee244_66 := inBand 100000 500000
theorem rule_d171608ee244_66 (fen : Nat) :
    check_d171608ee244_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d171608ee244_66 99999, check_d171608ee244_66 100000, check_d171608ee244_66 500000, check_d171608ee244_66 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
