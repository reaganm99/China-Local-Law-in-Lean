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

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第五十条　设立餐饮具集中消毒单位，应当具备下列条件：
（一）生产场所（包括清洗、消毒、包装）总面积不得小于三百平方米且不得建于住宅楼内，距离可能污染餐饮具的污染源三十米以上；
（二）生产车间设备布局、工艺流程符合相关卫生要求，不得存放其他有毒有害物质，避免交叉污染；
（三）设置成品检验室，配置能开展微生物检验的技术人员及相应的检验设备和仪器；
（四）具备与经营规模相适应的清洗、消毒、包装、运输设备或者设施，并符合国家有关标准和卫生规范；
（五）法律、法规规定的其他条件。
全部条件 · 「设立餐饮具集中消毒单位，应当具备下列条件：」
-/
def check_fe71c29d6ed8_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_fe71c29d6ed8_50 (x1 x2 x3 x4 x5 : Bool) :
    check_fe71c29d6ed8_50 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_fe71c29d6ed8_50, and_assoc]
example : (check_fe71c29d6ed8_50 true true true true true, check_fe71c29d6ed8_50 true true true true false, check_fe71c29d6ed8_50 false true true true true) =
    (true, false, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第六十三条　入网食品生产经营者应当遵守下列规定：
（一）依法取得许可或者登记。入网食品生产者应当按照许可或者登记的类别范围销售食品，入网食品经营者应当按照许可或者登记的经营项目范围从事食品经营。法律、法规规定不需要取得食品生产经营许可的除外；
（二）通过自建网站交易的食品生产经营者应当在通信主管部门批准后三十个工作日内，向所在地县级人民政府市场监督管理部门备案；
（三）通过第三方平台进行交易的食品生产经营者应当在其经营活动主页面显著位置公示其营业执照、食品生产经营许可证或者食品生产加工小作坊、小餐饮登记证；
（四）通过自建网站交易的食品生产经营者应当在其网站首页显著位置公示营业执照、食品生产经营许可证或者食品生产加工小作坊、小餐饮登记证；
（五）在网上刊载的食品信息内容应当真实准确，并与食品标签或者标识保持一致。对在贮存、运输、食用等方面有特殊要求的食品，应当在显著位置予以说明和提示；
（六）法律、法规规定的其他要求。
工作日数余量 · 「三十个工作日内」
-/
def check_fe71c29d6ed8_63 := remaining .workday 30
theorem rule_fe71c29d6ed8_63 (used : Nat) :
    (∃ r : Int, check_fe71c29d6ed8_63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_fe71c29d6ed8_63 .workday 29, check_fe71c29d6ed8_63 .workday 30, check_fe71c29d6ed8_63 .workday 31, check_fe71c29d6ed8_63 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第七十六条　违反本条例第二十一条第一项规定的，由市场监督管理部门责令改正，拒不改正的，没收违法所得、违法经营的食品。
违反本条例第二十一条第二项规定，餐饮服务提供者贮存亚硝酸钠、亚硝酸钾等亚硝酸盐的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证或者登记证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_fe71c29d6ed8_76 := inBand 500000 5000000
theorem rule_fe71c29d6ed8_76 (fen : Nat) :
    check_fe71c29d6ed8_76 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fe71c29d6ed8_76 499999, check_fe71c29d6ed8_76 500000, check_fe71c29d6ed8_76 5000000, check_fe71c29d6ed8_76 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第七十七条　违反本条例规定，食品生产加工小作坊、小餐饮未经登记从事食品生产经营活动的，由市场监督管理部门责令停产停业，没收违法所得和违法生产的食品，并可以没收用于违法生产的工具、设备、原料等物品；违法生产的食品货值金额不足一万元的，并处以五千元以上五万元以下罚款；货值金额一万元以上的，并处以货值金额五倍以上十倍以下罚款。
食品生产加工小作坊、小餐饮登记证有效期届满未办理延续手续继续从事食品生产经营活动的，由市场监督管理部门责令限期改正；逾期不改正的，按照前款规定给予处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_fe71c29d6ed8_77 := inBand 500000 5000000
theorem rule_fe71c29d6ed8_77 (fen : Nat) :
    check_fe71c29d6ed8_77 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fe71c29d6ed8_77 499999, check_fe71c29d6ed8_77 500000, check_fe71c29d6ed8_77 5000000, check_fe71c29d6ed8_77 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第七十八条　违反本条例第三十四条第一款规定，登记事项发生变化未办理变更手续的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以二千元以上二万元以下罚款。
违反本条例第三十四条第二款规定，未在生产经营场所显著位置悬挂或者摆放登记证、从业人员健康证明的，由市场监督管理部门责令改正，拒不改正的，给予警告；伪造、涂改、倒卖、出租、出借、转让登记证的，由市场监督管理部门责令改正，给予警告，并处一万元以下罚款，情节严重的，处以一万元以上三万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_fe71c29d6ed8_78 := inBand 200000 2000000
theorem rule_fe71c29d6ed8_78 (fen : Nat) :
    check_fe71c29d6ed8_78 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fe71c29d6ed8_78 199999, check_fe71c29d6ed8_78 200000, check_fe71c29d6ed8_78 2000000, check_fe71c29d6ed8_78 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第七十九条　违反本条例第三十五条、第三十六条规定的，由市场监督管理部门责令改正；拒不改正的，处以二千元以上二万元以下罚款；情节严重的，责令停产停业，直至吊销登记证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_fe71c29d6ed8_79 := inBand 200000 2000000
theorem rule_fe71c29d6ed8_79 (fen : Nat) :
    check_fe71c29d6ed8_79 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fe71c29d6ed8_79 199999, check_fe71c29d6ed8_79 200000, check_fe71c29d6ed8_79 2000000, check_fe71c29d6ed8_79 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第八十条　违反本条例规定，食品生产加工小作坊超出登记分类目录生产加工食品的，由市场监督管理部门责令停产停业，没收违法所得和违法生产的食品，并可以没收用于违法生产的工具、设备、原料等物品；违法生产的食品货值金额不足一万元的，并处以五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，吊销登记证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_fe71c29d6ed8_80 := inBand 500000 5000000
theorem rule_fe71c29d6ed8_80 (fen : Nat) :
    check_fe71c29d6ed8_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fe71c29d6ed8_80 499999, check_fe71c29d6ed8_80 500000, check_fe71c29d6ed8_80 5000000, check_fe71c29d6ed8_80 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第八十一条　违反本条例第三十八条、第四十条规定的，由市场监督管理部门责令改正；拒不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_fe71c29d6ed8_81 := inBand 200000 1000000
theorem rule_fe71c29d6ed8_81 (fen : Nat) :
    check_fe71c29d6ed8_81 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fe71c29d6ed8_81 199999, check_fe71c29d6ed8_81 200000, check_fe71c29d6ed8_81 1000000, check_fe71c29d6ed8_81 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第八十二条　违反本条例第四十一条规定的，由市场监督管理部门责令改正；拒不改正的，处以二千元以上一万元以下罚款。
生产经营的食品的标签存在瑕疵但不影响食品安全且不会对消费者造成误导的，由市场监督管理部门责令改正；拒不改正的，处以二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_fe71c29d6ed8_82 := inBand 200000 1000000
theorem rule_fe71c29d6ed8_82 (fen : Nat) :
    check_fe71c29d6ed8_82 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fe71c29d6ed8_82 199999, check_fe71c29d6ed8_82 200000, check_fe71c29d6ed8_82 1000000, check_fe71c29d6ed8_82 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第八十三条　违反本条例第四十二条第二款规定的，由市场监督管理部门没收违法所得、违法生产的食品；违法生产的食品货值金额不足一万元的，并处以二千元以上二万元以下罚款；货值金额一万元以上的，并处以货值金额三倍以上五倍以下罚款；情节严重的，责令停产停业，直至吊销登记证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_fe71c29d6ed8_83 := inBand 200000 2000000
theorem rule_fe71c29d6ed8_83 (fen : Nat) :
    check_fe71c29d6ed8_83 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fe71c29d6ed8_83 199999, check_fe71c29d6ed8_83 200000, check_fe71c29d6ed8_83 2000000, check_fe71c29d6ed8_83 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第八十四条　违反本条例第四十七条第一款规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以五十元以上二百元以下罚款；情节严重的，没收违法所得、违法经营的食品。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_fe71c29d6ed8_84 := inBand 5000 20000
theorem rule_fe71c29d6ed8_84 (fen : Nat) :
    check_fe71c29d6ed8_84 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_fe71c29d6ed8_84 4999, check_fe71c29d6ed8_84 5000, check_fe71c29d6ed8_84 20000, check_fe71c29d6ed8_84 20001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第八十五条　违反本条例第四十八条规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以五百元以上五千元以下罚款；情节严重的，没收违法所得、违法经营的食品、食品添加剂。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_fe71c29d6ed8_85 := inBand 50000 500000
theorem rule_fe71c29d6ed8_85 (fen : Nat) :
    check_fe71c29d6ed8_85 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_fe71c29d6ed8_85 49999, check_fe71c29d6ed8_85 50000, check_fe71c29d6ed8_85 500000, check_fe71c29d6ed8_85 500001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第八十六条　违反本条例第六十二条第一项规定，网络食品交易第三方平台提供者未履行备案义务的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_fe71c29d6ed8_86 := inBand 500000 3000000
theorem rule_fe71c29d6ed8_86 (fen : Nat) :
    check_fe71c29d6ed8_86 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fe71c29d6ed8_86 499999, check_fe71c29d6ed8_86 500000, check_fe71c29d6ed8_86 3000000, check_fe71c29d6ed8_86 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第八十七条　违反本条例第六十五条第二款规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_fe71c29d6ed8_87 := inBand 20000 50000
theorem rule_fe71c29d6ed8_87 (fen : Nat) :
    check_fe71c29d6ed8_87 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_fe71c29d6ed8_87 19999, check_fe71c29d6ed8_87 20000, check_fe71c29d6ed8_87 50000, check_fe71c29d6ed8_87 50001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第九十一条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_fe71c29d6ed8_91 := reached 20240201
theorem rule_fe71c29d6ed8_91 (d : Nat) (h : check_fe71c29d6ed8_91 d) (later : Nat) (le : d ≤ later) :
    check_fe71c29d6ed8_91 later := reached_later h le
example : ¬ check_fe71c29d6ed8_91 20240131 ∧ check_fe71c29d6ed8_91 20240201 := by
  unfold check_fe71c29d6ed8_91 reached
  decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文
第二十七条　违反本条例第八条规定，有下列情形之一的，由县级以上人民政府市场监管部门责令改正，没收违法购进的食盐，并可处以违法购进的食盐货值金额3倍以下罚款：
（一）食盐定点批发企业从食盐定点生产企业、其他食盐定点批发企业以外的单位或者个人购进食盐的；
（二）食盐零售经营者从食盐定点批发企业以外的单位或者个人购进食盐的。
任一情形 · 「违反本条例第八条规定，有下列情形之一的，由县级以上人民政府市场监管部门责令改正，没收违法购进的食盐，并可处以违法购进的食盐货值金额3倍以下罚款：」
-/
def check_573fc46674df_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_573fc46674df_27 (x1 x2 : Bool) :
    check_573fc46674df_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_573fc46674df_27]
example : (check_573fc46674df_27 false false, check_573fc46674df_27 false true, check_573fc46674df_27 true false) =
    (false, true, true) := by decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文
第三十条　食盐生产经营企业、使用食盐制作食品的企业等单位有下列情形之一的，按照法律、法规的规定对单位的法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员处以其上一年度从本单位取得收入的1倍以上10倍以下罚款：
（一）故意实施违法行为的；
（二）违法行为性质恶劣的；
（三）违法行为造成严重后果的。
任一情形 · 「食盐生产经营企业、使用食盐制作食品的企业等单位有下列情形之一的，按照法律、法规的规定对单位的法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员处以其上一年度从本单位取得收入的1倍以上10倍以下罚款：」
-/
def check_573fc46674df_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_573fc46674df_30 (x1 x2 x3 : Bool) :
    check_573fc46674df_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_573fc46674df_30, and_assoc]
example : (check_573fc46674df_30 false false false, check_573fc46674df_30 false false true, check_573fc46674df_30 true false false) =
    (false, true, true) := by decide

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文
第三十三条　从事高新技术产业发展活动的单位和个人的合法权益受到行政机关侵害，可以依法向同级人民政府或者上一级行政主管部门投诉。同级人民政府或者上一级行政主管部门应当依法处理，并在30日内书面答复投诉人。
日数余量 · 「30日内」
-/
def check_bb0aaecca007_33 := remaining .day 30
theorem rule_bb0aaecca007_33 (used : Nat) :
    (∃ r : Int, check_bb0aaecca007_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bb0aaecca007_33 .day 29, check_bb0aaecca007_33 .day 30, check_bb0aaecca007_33 .day 31, check_bb0aaecca007_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文
第三十四条　本条例规定的优惠政策，有关部门拒绝执行或者借故不执行的，单位和个人有权向对其有管辖权的人民政府及其监督机构投诉，人民政府及其监督机构应当在30日内依法处理，并书面答复投诉人。
日数余量 · 「30日内」
-/
def check_bb0aaecca007_34 := remaining .day 30
theorem rule_bb0aaecca007_34 (used : Nat) :
    (∃ r : Int, check_bb0aaecca007_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bb0aaecca007_34 .day 29, check_bb0aaecca007_34 .day 30, check_bb0aaecca007_34 .day 31, check_bb0aaecca007_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文
第三十五条　骗取高新技术产业发展项目和高新技术企业资格，享受相关优惠政策的，由认定的行政主管部门取消其资格，有违法所得的，没收其违法所得，并处违法所得1倍以上5倍以下罚款；没有违法所得的，处2万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_bb0aaecca007_35 := inBand 2000000 5000000
theorem rule_bb0aaecca007_35 (fen : Nat) :
    check_bb0aaecca007_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_bb0aaecca007_35 1999999, check_bb0aaecca007_35 2000000, check_bb0aaecca007_35 5000000, check_bb0aaecca007_35 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第二十七条　在高速公路、高速公路用地范围内，禁止下列行为：
（一）擅自占用、挖掘高速公路；
（二）非法设置棚屋、摊点、维修场及其他临时设施或者非法加水、洗车；
（三）抛洒、堆放、焚烧物品，倾倒垃圾，利用高速公路边沟排放污物；
（四）设置障碍，挖沟引水，打场晒粮，种植作物，放养牲畜；
（五）进行采石、取土、采空作业；
（六）车辆装载物触地拖行或者掉落、遗洒、飘散；
（七）其他侵占、损坏、污染高速公路和影响高速公路畅通的行为。
禁止行为 · 「在高速公路、高速公路用地范围内，禁止下列行为：」
-/
def check_286b61528f3a_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_286b61528f3a_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_286b61528f3a_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_286b61528f3a_27, and_assoc]
example : (check_286b61528f3a_27 false false false false false false false, check_286b61528f3a_27 false false false false false false true, check_286b61528f3a_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第五十六条　违反本条例规定，高速公路经营者有下列行为之一的，责令限期改正，并根据情节轻重，处以五万元以上二十万元以下罚款：
（一）未按照国务院交通运输主管部门规定的技术规范和操作规程进行高速公路养护的；
（二）未按照规定合理设置和维护交通标志、标线的；
（三）收费道口设置不符合车辆行驶安全要求或者收费道口数量不符合车辆快速通过需要的；
（四）遇有高速公路损坏、养护施工或者发生交通事故等影响车辆正常安全行驶的情形，未按照规定设置安全防护设施或者未进行提示、公告，或者遇有交通堵塞不及时协助疏导交通的；
（五）未及时公布有关限速通行或者关闭高速公路等交通管制信息的。
有前款第一项情形的，高速公路管理机构可以依法组织其他符合资质条件的单位进行养护，所需费用由高速公路经营者承担。
高速公路经营者未履行高速公路绿化和水土保持义务的，由高速公路管理机构责令限期改正，并可处以履行绿化、水土保持义务所需费用一倍以上二倍以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_286b61528f3a_56 := inBand 5000000 20000000
theorem rule_286b61528f3a_56 (fen : Nat) :
    check_286b61528f3a_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_286b61528f3a_56 4999999, check_286b61528f3a_56 5000000, check_286b61528f3a_56 20000000, check_286b61528f3a_56 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第六十条　违反本条例第二十七条第二项至第六项规定之一的，责令停止违法行为，处以五百元以上一千以下罚款；情节严重的，处以一千元以上五千元以下罚款；对违法设置的设施可以清除，有关费用由违法行为人承担。
擅自在高速公路防护栏开口和开启中央分隔带活动护栏的，责令改正，处以一千元以上五千元以下罚款；情节严重的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_286b61528f3a_60 := inBand 500000 3000000
theorem rule_286b61528f3a_60 (fen : Nat) :
    check_286b61528f3a_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_286b61528f3a_60 499999, check_286b61528f3a_60 500000, check_286b61528f3a_60 3000000, check_286b61528f3a_60 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第六十一条　未经许可在高速公路及其连接线上增设或者改造道口的，责令改正，可以处以一万元以上五万元以下罚款。
未经许可在高速公路建筑控制区范围内或者利用跨越高速公路的设施设置非公路标志的，责令改正，可以处以三千元以上三万元以下罚款；拒不改正的，由高速公路管理机构拆除，有关费用由违法行为人承担。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_286b61528f3a_61 := inBand 1000000 5000000
theorem rule_286b61528f3a_61 (fen : Nat) :
    check_286b61528f3a_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_286b61528f3a_61 999999, check_286b61528f3a_61 1000000, check_286b61528f3a_61 5000000, check_286b61528f3a_61 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文
第十三条　在黔中水利枢纽工程保护范围内，禁止下列影响工程运行和危害工程安全的行为：
（一）开荒、挖洞、挖塘、建窑、弃渣、水产养殖；
（二）爆破、打井、采矿、钻探；
（三）建造、设立生产、加工、储存或者销售易燃、易爆、剧毒、放射性等危险物品的场所、仓库；
（四）在地下输水管道、暗渠管理范围边界外延五米之间区域内种植深根植物；
（五）移动、覆盖、涂改、损毁保护标志或者破坏防护设施；
（六）在黔中水利枢纽工程专用输电、通信线路上架线或者接线；
（七）其他影响工程运行和危害工程安全的行为。
禁止行为 · 「在黔中水利枢纽工程保护范围内，禁止下列影响工程运行和危害工程安全的行为：」
-/
def check_707974229dac_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_707974229dac_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_707974229dac_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_707974229dac_13, and_assoc]
example : (check_707974229dac_13 false false false false false false false, check_707974229dac_13 false false false false false false true, check_707974229dac_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文
第十四条　在黔中水利枢纽工程管理范围内，除执行本条例第十三条规定外，禁止下列行为：
（一）新建、改建、扩建影响工程安全与正常运行的建筑物、构筑物及设施；
（二）侵占、拆除、损毁工程设施及其附属设施、设备。
禁止行为 · 「在黔中水利枢纽工程管理范围内，除执行本条例第十三条规定外，禁止下列行为：」
-/
def check_707974229dac_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_707974229dac_14 (x1 x2 : Bool) :
    check_707974229dac_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_707974229dac_14]
example : (check_707974229dac_14 false false, check_707974229dac_14 false true, check_707974229dac_14 true false) =
    (false, true, true) := by decide

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文
第三十二条　违反本条例第十三条规定的，由有关水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并处以罚款：
（一）违反第一项规定的，处一万元以上二万元以下的罚款；
（二）违反第二项规定的，处一万元以上三万元以下的罚款；
（三）违反第三项规定的，处三万元以上五万元以下的罚款；
（四）违反第四项规定的，处一千元以上二千元以下的罚款；
（五）违反第五项规定的，处一千元以上二万元以下的罚款；
（六）违反第六项规定的，处五千元以上二万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_707974229dac_32 := inBand 1000000 2000000
theorem rule_707974229dac_32 (fen : Nat) :
    check_707974229dac_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_707974229dac_32 999999, check_707974229dac_32 1000000, check_707974229dac_32 2000000, check_707974229dac_32 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文
第三十三条　违反本条例第十四条规定的，由有关水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并处以罚款：
（一）违反第一项规定的，处一万元以上八万元以下的罚款；
（二）违反第二项规定的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上八万元以下的罚款」
-/
def check_707974229dac_33 := inBand 1000000 8000000
theorem rule_707974229dac_33 (fen : Nat) :
    check_707974229dac_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 7000000 :=
  offset_iff 1000000 8000000 fen (by decide)
example : (check_707974229dac_33 999999, check_707974229dac_33 1000000, check_707974229dac_33 8000000, check_707974229dac_33 8000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
