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

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文
第十八条　立法建议项目有下列情形之一的，不予列入年度立法计划：
（一）超越立法权限或者主要内容与上位法相抵触的；
（二）拟解决的主要问题已经通过其他立法解决的；
（三）拟解决的主要问题可以通过地方政府规章暂时调整的；
（四）立法目的不明确或者拟设定的制度、规范难以实现立法目的的；
（五）主要内容难以操作执行的；
（六）与主要内容相关的上位法正在修改，即将出台的。
任一情形 · 「立法建议项目有下列情形之一的，不予列入年度立法计划：」
-/
def check_e95efa563557_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e95efa563557_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e95efa563557_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e95efa563557_18, and_assoc]
example : (check_e95efa563557_18 false false false false false false, check_e95efa563557_18 false false false false false true, check_e95efa563557_18 true false false false false false) =
    (false, true, true) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第九条　任何单位和个人有权对违法养犬行为进行劝阻，并可以通过公安110报警电话或者12345政务服务便民热线进行举报和投诉。相关部门接到举报、投诉后应当及时处理，并在十个工作日内将处理情况告知举报人、投诉人。对举报人、投诉人的相关信息应当予以保密。
工作日数余量 · 「十个工作日内」
-/
def check_703164445cdc_9 := remaining .workday 10
theorem rule_703164445cdc_9 (used : Nat) :
    (∃ r : Int, check_703164445cdc_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_703164445cdc_9 .workday 9, check_703164445cdc_9 .workday 10, check_703164445cdc_9 .workday 11, check_703164445cdc_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第十二条　本市实行养犬登记制度。犬只免疫后二十日内，养犬人应当携带犬只到公安机关指定地点办理养犬登记。未办理养犬登记，任何单位和个人不得养犬。
公安机关应当向社会公布养犬登记办理指定地点，并会同农业农村部门采取措施逐步实现犬只的狂犬病免疫与养犬登记一站式办理。
公安机关应当利用养犬信息化管理系统平台为办理养犬登记及其延续、变更、注销等手续提供便利。
日数余量 · 「二十日内」
-/
def check_703164445cdc_12 := remaining .day 20
theorem rule_703164445cdc_12 (used : Nat) :
    (∃ r : Int, check_703164445cdc_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_703164445cdc_12 .day 19, check_703164445cdc_12 .day 20, check_703164445cdc_12 .day 21, check_703164445cdc_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第十三条　个人申请办理养犬登记应当符合下列条件：
（一）有完全民事行为能力；
（二）有固定住所；
（三）取得合法有效的犬只免疫证明；
（四）法律、法规规定的其他条件。
全部条件 · 「个人申请办理养犬登记应当符合下列条件：」
-/
def check_703164445cdc_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_703164445cdc_13 (x1 x2 x3 x4 : Bool) :
    check_703164445cdc_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_703164445cdc_13, and_assoc]
example : (check_703164445cdc_13 true true true true, check_703164445cdc_13 true true true false, check_703164445cdc_13 false true true true) =
    (true, false, false) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第十四条　单位申请办理养犬登记应当符合下列条件：
（一）护卫工作需要；
（二）有能够独立承担民事责任的主体资格；
（三）有安全牢固的犬笼、犬舍或者围墙等圈养设施以及养犬标识；
（四）有专门看管犬只的人员；
（五）有健全的养犬安全管理制度；
（六）护卫场所在住宅楼、商住楼、办公楼等场所以外；
（七）取得合法有效的犬只免疫证明；
（八）法律、法规规定的其他条件。
全部条件 · 「单位申请办理养犬登记应当符合下列条件：」
-/
def check_703164445cdc_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_703164445cdc_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_703164445cdc_14 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_703164445cdc_14, and_assoc]
example : (check_703164445cdc_14 true true true true true true true true, check_703164445cdc_14 true true true true true true true false, check_703164445cdc_14 false true true true true true true true) =
    (true, false, false) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第十五条　公安机关自收到办理养犬登记申请之日起三个工作日内完成审核。符合养犬登记条件的，应当予以登记并为犬只安装电子识别标识，核发养犬登记证、犬牌。不符合登记条件的，不予登记并书面说明原因。
工作日数余量 · 「自收到办理养犬登记申请之日起三个工作日内」
-/
def check_703164445cdc_15 := remaining .workday 3
theorem rule_703164445cdc_15 (used : Nat) :
    (∃ r : Int, check_703164445cdc_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_703164445cdc_15 .workday 2, check_703164445cdc_15 .workday 3, check_703164445cdc_15 .workday 4, check_703164445cdc_15 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第十六条　养犬登记有效期为一年。养犬人需继续饲养犬只的，应当在登记有效期满之日前三十日内，凭犬只免疫证明和养犬登记证，办理养犬登记延续手续。登记有效期满未办理延续手续的，公安机关应当注销养犬登记。
养犬人变更住所地、护卫场所和联系方式的，应当在变更之日前三十日内依照本条例规定办理养犬变更登记。
犬只丢失、死亡、转让他人或者送交收容的，养犬人应当在三十日内办理注销养犬登记手续。犬只受让人应当依照本条例规定办理养犬登记，取得养犬登记证。
犬只被没收的，公安机关应当及时注销养犬登记。
养犬登记证、犬牌、电子识别标识遗失或者损毁的，养犬人应当在十五日内申请补发、补录。
日数余量 · 「十五日内」
-/
def check_703164445cdc_16 := remaining .day 15
theorem rule_703164445cdc_16 (used : Nat) :
    (∃ r : Int, check_703164445cdc_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_703164445cdc_16 .day 14, check_703164445cdc_16 .day 15, check_703164445cdc_16 .day 16, check_703164445cdc_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第二十八条　犬只收容留检场所应当对收容留检的犬只采取必要的医疗措施；对感染或者疑似感染狂犬病等疫病死亡或者死因不明的犬只尸体应当依法即时处置。
犬只收容留检场所能够查明走失犬只的养犬人身份信息的，应当及时通知养犬人认领。养犬人应当自收到通知之日起七个工作日内认领，并承担犬只在收容留检期间所发生的相应费用。养犬人逾期不认领的，按照遗弃犬只处理。不能查明养犬人身份信息的犬只，按照无主犬只处理。
鼓励符合养犬登记条件的个人领养无主犬只。
工作日数余量 · 「自收到通知之日起七个工作日内」
-/
def check_703164445cdc_28 := remaining .workday 7
theorem rule_703164445cdc_28 (used : Nat) :
    (∃ r : Int, check_703164445cdc_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_703164445cdc_28 .workday 6, check_703164445cdc_28 .workday 7, check_703164445cdc_28 .workday 8, check_703164445cdc_28 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第二十九条　违反下列规定，由公安机关予以处罚：
（一）违反本条例第十条第二款规定，个人养犬每户饲养犬只超过限养数量的，饲养烈性犬只、禁养的大型犬只的，责令限期改正，拒不改正的，没收犬只；
（二）违反本条例第十二条第一款规定和第十九条规定，未办理养犬登记的，责令限期改正，拒不改正的，没收犬只；
（三）违反本条例第十六条第一款和第二款规定，未办理养犬登记延续、变更手续的，责令限期补办，逾期不补办的，处以二百元罚款；
（四）违反本条例第二十条第二项和第二十三条第六项规定，干扰他人正常生活的，依据有关法律、法规规定予以处罚；
（五）违反本条例第二十条第三项规定，遗弃、虐待犬只的，责令改正，拒不改正或者虐待犬只造成严重社会影响的，没收犬只，处以五百元以上二千元以下罚款，对养犬人三年以内不予办理养犬登记；
（六）违反本条例第二十条第四项规定，放任或者驱使犬只恐吓、伤害他人的，没收犬只；致使犬只伤害他人二次以上或者一次伤害二人以上的，犬只致人重伤或者死亡的，对养犬人五年以内不予办理养犬登记；
（七）违反本条例第二十一条第二项规定，携带犬只出户的，责令改正，拒不改正的，对个人处以二百元罚款，对单位处以一千元罚款；情节严重的，可以并处没收犬只；
（八）违反本条例第二十一条第七项规定，携带烈性犬只、禁养的大型犬只进入重点管理区遛犬的，责令改正，拒不改正的，没收犬只，并对个人处以二百元罚款，对单位处以一千元罚款；
（九）违反本条例第二十二条第一款至第三款规定，携带犬只进入公共场所或者乘坐公共交通工具的，责令改正，拒不改正的，对个人处以二百元罚款，对单位处以一千元罚款；情节严重的，可以并处没收犬只。
养犬人违反本条例规定，受到三次以上行政处罚的；饲养烈性犬只、禁养的大型犬只并伤害他人的；有二次以上遗弃或者虐待犬只记录的，对养犬人终生不予办理养犬登记，相关处罚信息纳入公共信用信息系统。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_703164445cdc_29 := inBand 50000 200000
theorem rule_703164445cdc_29 (fen : Nat) :
    check_703164445cdc_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_703164445cdc_29 49999, check_703164445cdc_29 50000, check_703164445cdc_29 200000, check_703164445cdc_29 200001) =
    (false, true, true, false) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第三十条　违反下列规定，由城市管理综合执法部门予以处罚：
（一）违反本条例第二十条第一项规定，占用楼顶、楼道、架空层、绿地等公共区域饲养犬只的，责令限期改正，拒不改正的，对个人处以五十元以上二百元以下罚款，对单位处以五百元以上一千元以下罚款；
（二）违反本条例第二十一条第六项规定，犬只便溺未即时清除的，依据有关法律、法规规定予以处罚；
（三）违反本条例第二十三条第三项规定，占用道路、桥梁、人行天桥、地下通道等户外公共空间从事经营活动的，责令改正，拒不改正的，处以五十元以上二百元以下罚款；
（四）违反本条例第二十三条第七项规定，经营犬只影响环境卫生的，责令限期改正，拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_703164445cdc_30 := inBand 50000 100000
theorem rule_703164445cdc_30 (fen : Nat) :
    check_703164445cdc_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_703164445cdc_30 49999, check_703164445cdc_30 50000, check_703164445cdc_30 100000, check_703164445cdc_30 100001) =
    (false, true, true, false) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文
第三十二条　违反本条例第二十三条第四项规定，在重点管理区内向个人销售烈性犬只、禁养的大型犬只的，由市场监督管理部门责令改正，拒不改正的，处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_703164445cdc_32 := inBand 200000 500000
theorem rule_703164445cdc_32 (fen : Nat) :
    check_703164445cdc_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_703164445cdc_32 199999, check_703164445cdc_32 200000, check_703164445cdc_32 500000, check_703164445cdc_32 500001) =
    (false, true, true, false) := by decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文
第二十三条　违反本条例第十三条规定的，由住建部门责令限期改正，并处以二万元以上五万元以下罚款；情节严重的，处以五万元以上十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_8bd34c755d81_23 := inBand 2000000 5000000
theorem rule_8bd34c755d81_23 (fen : Nat) :
    check_8bd34c755d81_23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_8bd34c755d81_23 1999999, check_8bd34c755d81_23 2000000, check_8bd34c755d81_23 5000000, check_8bd34c755d81_23 5000001) =
    (false, true, true, false) := by decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文
第二十四条　违反本条例第十八条规定，有下列情形之一的，由卫生健康行政主管部门责令限期改正；逾期未改正的，处以五百元以上五千元以下罚款；情节严重的，处以五千元以上三万元以下罚款：
（一）未配备专（兼）职卫生管理人员的；
（二）未对城市二次供水设施实施封闭式管理的；
（三）未建立突发事件应急处置预案，未定期组织演练的；
（四）未建立或者未按照要求建立城市二次供水设施运行维护管理档案和卫生管理档案的；
（五）安排未经卫生知识培训或者经考核不合格的人员上岗的；
（六）安排未经健康检查或者经检查不合格，安排患有相关疾病或者病原携带人员直接从事城市二次供水相关工作的。
违反本条例第十八条规定，未按规定定期对水池（箱）等各类储水设备进行清洗消毒的，由卫生健康行政主管部门责令限期改正；逾期未改正的，处以五千元以上三万元以下罚款；情节严重的，处以三万元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_8bd34c755d81_24 := inBand 50000 500000
theorem rule_8bd34c755d81_24 (fen : Nat) :
    check_8bd34c755d81_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8bd34c755d81_24 49999, check_8bd34c755d81_24 50000, check_8bd34c755d81_24 500000, check_8bd34c755d81_24 500001) =
    (false, true, true, false) := by decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文
第二十五条　违反本条例第二十条规定，有下列行为之一的，由相关部门责令限期改正，并按照下列规定予以处罚：
（一）城市二次供水水质不符合国家生活饮用水卫生标准和卫生规范，造成或者可能造成传染病传播、暴发、流行的，由县（市、区）疾病预防控制部门依法处罚；
（二）未按照国家相关规定对城市二次供水水质进行定期常规检测或者委托检测的，由卫生健康行政主管部门给予警告，并处以三万元的罚款。
任一情形 · 「违反本条例第二十条规定，有下列行为之一的，由相关部门责令限期改正，并按照下列规定予以处罚：」
-/
def check_8bd34c755d81_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8bd34c755d81_25 (x1 x2 : Bool) :
    check_8bd34c755d81_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8bd34c755d81_25]
example : (check_8bd34c755d81_25 false false, check_8bd34c755d81_25 false true, check_8bd34c755d81_25 true false) =
    (false, true, true) := by decide

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文
第三十四条　违反本条例第二十五条第一项至第四项规定的，公园管理单位应当立即制止；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
违反本条例第二十五条第五项至第十三项规定的，公园管理单位应当立即制止；已造成事实后果或者拒不改正的，由城市管理综合执法部门处以20元以上200元以下罚款。
罚款区间 · 「20元以上200元以下罚款」
-/
def check_88088082a1b0_34 := inBand 2000 20000
theorem rule_88088082a1b0_34 (fen : Nat) :
    check_88088082a1b0_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_88088082a1b0_34 1999, check_88088082a1b0_34 2000, check_88088082a1b0_34 20000, check_88088082a1b0_34 20001) =
    (false, true, true, false) := by decide

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文
第三十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_88088082a1b0_36 := reached 20200101
theorem rule_88088082a1b0_36 (d : Nat) (h : check_88088082a1b0_36 d) (later : Nat) (le : d ≤ later) :
    check_88088082a1b0_36 later := reached_later h le
example : ¬ check_88088082a1b0_36 20191231 ∧ check_88088082a1b0_36 20200101 := by
  unfold check_88088082a1b0_36 reached
  decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文
第二十七条　任何单位和个人应当维护城市环境卫生，禁止下列行为：
（一）随地吐痰、便溺；
（二）乱丢果皮、纸屑、烟蒂、饮料瓶（罐、盒）、口香糖、塑料袋等废弃物；
（三）未按照城市管理行政主管部门规定的时间、地点和方式倾倒生活垃圾、污水、粪便；
（四）在露天场所或者垃圾收集容器内焚烧树叶、垃圾以及其他物品；
（五）从建筑物、车辆内向外抛掷垃圾等废弃物；
（六）在树木、地面、电杆、建（构）筑物或者其他设施上涂写、刻画；
（七）其他有损城市环境卫生的行为。
禁止行为 · 「任何单位和个人应当维护城市环境卫生，禁止下列行为：」
-/
def check_d944cdefc289_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d944cdefc289_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d944cdefc289_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d944cdefc289_27, and_assoc]
example : (check_d944cdefc289_27 false false false false false false false, check_d944cdefc289_27 false false false false false false true, check_d944cdefc289_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文
第四十一条　违反本条例市容管理规定，有下列行为之一的，由县（市、区）城市管理行政主管部门按照以下规定处理：
（一）违反本条例第十四条第二款规定，建（构）筑物的外立面破损、污损，市容环境卫生责任人未及时修复、清洗、粉刷的，责令限期改正；逾期未改正的，处以二百元以上一千元以下罚款；
（二）违反本条例第十五条第二款规定，对现有不符合城市容貌标准或者技术规范的架空管线，产权人或者经营管理单位未按照要求改造或者未采取集中捆扎、贴墙等隐蔽措施的，责令限期改正；逾期未改正的，处以五千元以上二万元以下罚款。杆体、管线、箱体等废弃设施，产权人未及时拆除的，责令限期拆除；逾期未拆除的，处以三千元以上一万元以下罚款；
（三）违反本条例第十八条规定，摊点经营者未按照有关规定从事经营活动或者未按照规定时间出、撤市的，责令停止违法行为，限期改正；逾期未改正或者继续违法行为的，处以五十元以上二百元以下罚款；
（四）违反本条例第二十一条规定，擅自在人行道、桥梁、人行天桥、地下通道、广场以及其他城市户外公共空间散发广告传单的，责令停止违法行为；拒不改正的，没收广告传单，并处以五十元以上二百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d944cdefc289_41 := inBand 20000 100000
theorem rule_d944cdefc289_41 (fen : Nat) :
    check_d944cdefc289_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d944cdefc289_41 19999, check_d944cdefc289_41 20000, check_d944cdefc289_41 100000, check_d944cdefc289_41 100001) =
    (false, true, true, false) := by decide

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文
第十七条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_f006f1565eb7_17 := reached 20230801
theorem rule_f006f1565eb7_17 (d : Nat) (h : check_f006f1565eb7_17 d) (later : Nat) (le : d ≤ later) :
    check_f006f1565eb7_17 later := reached_later h le
example : ¬ check_f006f1565eb7_17 20230731 ∧ check_f006f1565eb7_17 20230801 := by
  unfold check_f006f1565eb7_17 reached
  decide

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文
第二十五条　违反本条例规定，有下列情形之一的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款：
（一）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧煤矸石的；
（二）未采取防范措施，造成煤矸石扬散、流失、渗漏或者其他环境污染的；
（三）贮存煤矸石未采取符合国家生态环境保护标准的防护措施，或者临时堆放场（库）堆放超过其储存量造成环境污染的；
（四）产生煤矸石的单位，违反本条例第十五条第一款规定委托他人运输、利用、处置煤矸石的。
有第一项情形的，还应当采取治理措施消除污染，没收违法所得；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
有第二项、第三项、第四项情形之一，情节严重的，报经有批准权的人民政府批准，责令停业、关闭；有第三项、第四项情形之一的，应当同时没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4ebd1e790f6a_25 := inBand 10000000 100000000
theorem rule_4ebd1e790f6a_25 (fen : Nat) :
    check_4ebd1e790f6a_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4ebd1e790f6a_25 9999999, check_4ebd1e790f6a_25 10000000, check_4ebd1e790f6a_25 100000000, check_4ebd1e790f6a_25 100000001) =
    (false, true, true, false) := by decide

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文
第十八条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_b8e60fc5a8aa_18 := reached 20220101
theorem rule_b8e60fc5a8aa_18 (d : Nat) (h : check_b8e60fc5a8aa_18 d) (later : Nat) (le : d ≤ later) :
    check_b8e60fc5a8aa_18 later := reached_later h le
example : ¬ check_b8e60fc5a8aa_18 20211231 ∧ check_b8e60fc5a8aa_18 20220101 := by
  unfold check_b8e60fc5a8aa_18 reached
  decide

end LocalLaw.Supplement
