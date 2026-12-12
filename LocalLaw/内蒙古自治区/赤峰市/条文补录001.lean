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

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文
第四十四条　市人民代表大会及其常务委员会制定的地方性法规解释权属于市人民代表大会常务委员会。
地方性法规有下列情形之一的，由市人民代表大会常务委员会解释：
（一）地方性法规的规定需要进一步明确具体含义的；
（二）地方性法规制定后出现新情况，需要明确适用地方性法规依据的。
任一情形 · 「地方性法规有下列情形之一的，由市人民代表大会常务委员会解释：」
-/
def check_68191288a642_44 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_68191288a642_44 (x1 x2 : Bool) :
    check_68191288a642_44 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_68191288a642_44]
example : (check_68191288a642_44 false false, check_68191288a642_44 false true, check_68191288a642_44 true false) =
    (false, true, true) := by decide

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文
第四十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_f5e52353b555_44 := reached 20250901
theorem rule_f5e52353b555_44 (d : Nat) (h : check_f5e52353b555_44 d) (later : Nat) (le : d ≤ later) :
    check_f5e52353b555_44 later := reached_later h le
example : ¬ check_f5e52353b555_44 20250831 ∧ check_f5e52353b555_44 20250901 := by
  unfold check_f5e52353b555_44 reached
  decide

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文
第四十一条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_d2e50ce4c58f_41 := reached 20240901
theorem rule_d2e50ce4c58f_41 (d : Nat) (h : check_d2e50ce4c58f_41 d) (later : Nat) (le : d ≤ later) :
    check_d2e50ce4c58f_41 later := reached_later h le
example : ¬ check_d2e50ce4c58f_41 20240831 ∧ check_d2e50ce4c58f_41 20240901 := by
  unfold check_d2e50ce4c58f_41 reached
  decide

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文
第四十二条　违反本条例第二十五条第三项规定，损毁生活污水管网、处理设施或者向其倾倒垃圾、渣土、施工泥浆等废弃物的，由苏木乡镇人民政府或者街道办事处责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处10万元以上30万元以下罚款；对个人处2万元以上10万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_8447f03c27c9_42 := inBand 10000000 30000000
theorem rule_8447f03c27c9_42 (fen : Nat) :
    check_8447f03c27c9_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_8447f03c27c9_42 9999999, check_8447f03c27c9_42 10000000, check_8447f03c27c9_42 30000000, check_8447f03c27c9_42 30000001) =
    (false, true, true, false) := by decide

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文
第十条　有下列情形之一的，市、旗县区人民政府水行政主管部门不予批准新增取用地下水，并书面告知申请人不予批准的理由和依据：
（一）不符合地下水取水总量控制、地下水水位控制要求；
（二）不符合限制开采区取用水规定；
（三）不符合行业用水定额和节水规定；
（四）不符合强制性国家标准；
（五）水资源紧缺或者生态脆弱地区新建、改建、扩建高耗水项目；
（六）违反法律、法规的规定开垦种植而取用地下水；
（七）因地下水开采可能引起严重地质灾害、地下水污染或者对生态系统产生重大负面影响；
（八）公共供水可以满足需要或者利用地表水、再生水等其他水源可以满足用水需要；
（九）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，市、旗县区人民政府水行政主管部门不予批准新增取用地下水，并书面告知申请人不予批准的理由和依据：」
-/
def check_793c0398bb33_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_793c0398bb33_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_793c0398bb33_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_793c0398bb33_10, and_assoc]
example : (check_793c0398bb33_10 false false false false false false false false false, check_793c0398bb33_10 false false false false false false false false true, check_793c0398bb33_10 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文
第三十条　违反本条例第二十一条规定，除用作人畜饮水、战略储备及应急水源地外的机电井打井深度超过一百米的，由市或者旗县区人民政府水行政主管部门依据职权责令取水单位或者个人停止违法行为，限期恢复原状；逾期不恢复原状的，可以申请人民法院强制执行，并处1万元以上10万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_793c0398bb33_30 := inBand 1000000 10000000
theorem rule_793c0398bb33_30 (fen : Nat) :
    check_793c0398bb33_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_793c0398bb33_30 999999, check_793c0398bb33_30 1000000, check_793c0398bb33_30 10000000, check_793c0398bb33_30 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第二十六条　热用户有下列情形之一的，不得办理停止用热：
（一）新接入供热管网的建筑通热未满一个供热期的；
（二）影响相邻热用户正常用热的；
（三）危害供热设施安全运行的。
任一情形 · 「热用户有下列情形之一的，不得办理停止用热：」
-/
def check_8cfeb20a30c7_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8cfeb20a30c7_26 (x1 x2 x3 : Bool) :
    check_8cfeb20a30c7_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8cfeb20a30c7_26, and_assoc]
example : (check_8cfeb20a30c7_26 false false false, check_8cfeb20a30c7_26 false false true, check_8cfeb20a30c7_26 true false false) =
    (false, true, true) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第三十四条　违反本条例第十六条规定，供热企业擅自为供热区域外的热用户供热的，由市、旗县区人民政府供热主管部门责令停止违法行为，限期改正，处5万元以上10万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_8cfeb20a30c7_34 := inBand 5000000 10000000
theorem rule_8cfeb20a30c7_34 (fen : Nat) :
    check_8cfeb20a30c7_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8cfeb20a30c7_34 4999999, check_8cfeb20a30c7_34 5000000, check_8cfeb20a30c7_34 10000000, check_8cfeb20a30c7_34 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第三十五条　违反本条例第二十条规定，供热企业在供热设施发生故障时未及时抢修的，由市、旗县区人民政府供热主管部门责令改正，处5000元以上2万元以下罚款；给热用户造成损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_8cfeb20a30c7_35 := inBand 500000 2000000
theorem rule_8cfeb20a30c7_35 (fen : Nat) :
    check_8cfeb20a30c7_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8cfeb20a30c7_35 499999, check_8cfeb20a30c7_35 500000, check_8cfeb20a30c7_35 2000000, check_8cfeb20a30c7_35 2000001) =
    (false, true, true, false) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第三十八条　违反本条例第三十一条第一款、第三十二条规定，供热企业未按照规定时间采取措施保证热用户室温达标或者未按照规定向热用户退费的，由市、旗县区人民政府供热主管部门责令停止违法行为，限期改正，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_8cfeb20a30c7_38 := inBand 5000000 10000000
theorem rule_8cfeb20a30c7_38 (fen : Nat) :
    check_8cfeb20a30c7_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8cfeb20a30c7_38 4999999, check_8cfeb20a30c7_38 5000000, check_8cfeb20a30c7_38 10000000, check_8cfeb20a30c7_38 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文
第三十二条　任何单位和个人都有权对扬尘污染违法行为和扬尘污染防治监督管理部门及其工作人员不依法履行职责的行为进行举报。
监督管理部门接到举报，属于本部门职责的，应当在二十四小时以内进行调查处理；不属于本部门职责的，应当立即向有关部门转交或者转告。实名举报的，应当在处理完毕后五个工作日内向举报人反馈处理结果。
工作日数余量 · 「五个工作日内」
-/
def check_ae57c8ed8677_32 := remaining .workday 5
theorem rule_ae57c8ed8677_32 (used : Nat) :
    (∃ r : Int, check_ae57c8ed8677_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ae57c8ed8677_32 .workday 4, check_ae57c8ed8677_32 .workday 5, check_ae57c8ed8677_32 .workday 6, check_ae57c8ed8677_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文
第三十五条　违反本条例第十七条、第二十一条规定，生活垃圾填埋场、建筑垃圾消纳场、建筑垃圾资源综合利用处理场，园林绿化作业未采取相应扬尘污染防治措施的，由市、旗县区人民政府住房城乡建设或者城市管理等部门按照职责分工责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_ae57c8ed8677_35 := inBand 1000000 10000000
theorem rule_ae57c8ed8677_35 (fen : Nat) :
    check_ae57c8ed8677_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ae57c8ed8677_35 999999, check_ae57c8ed8677_35 1000000, check_ae57c8ed8677_35 10000000, check_ae57c8ed8677_35 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文
第四十三条　违反本条例第二十条第五项规定，快递、外卖配送等服务企业从业人员不遵守交通法律法规，造成严重影响的，由市、旗县区公安机关交通管理部门约谈企业负责人，责令限期改正；逾期未改正的，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_ca1911cce052_43 := inBand 200000 1000000
theorem rule_ca1911cce052_43 (fen : Nat) :
    check_ca1911cce052_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ca1911cce052_43 199999, check_ca1911cce052_43 200000, check_ca1911cce052_43 1000000, check_ca1911cce052_43 1000001) =
    (false, true, true, false) := by decide

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文
第十条　旅游客运车辆、驾驶人员应当具备合法资质，按照约定的线路规范行驶，不得违反规定擅自拉客、揽客，不得擅自变更、终止客运服务。旅游客运车辆应当设置导游专座。
旅行社租用客运车辆应当落实防范重大事故隐患要求，不得租用有下列情形之一的客运车辆：
（一）经营者未取得相应经营许可证；
（二）未持有有效的道路运输证；
（三）未安装卫星定位装置；
（四）未投保承运人责任险；
（五）未签订规范的包车合同；
（六）其他安全隐患。
任一情形 · 「旅行社租用客运车辆应当落实防范重大事故隐患要求，不得租用有下列情形之一的客运车辆：」
-/
def check_d778c271d5ab_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d778c271d5ab_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d778c271d5ab_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d778c271d5ab_10, and_assoc]
example : (check_d778c271d5ab_10 false false false false false false, check_d778c271d5ab_10 false false false false false true, check_d778c271d5ab_10 true false false false false false) =
    (false, true, true) := by decide

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文
第三十四条　违反本条例第十一条规定，擅自设立旅游景点从事旅游经营活动的，由市、旗县区人民政府市场监督管理部门责令改正，没收违法所得；拒不改正的，处1万元以上10万元以下罚款；情节严重的，依法责令关闭停业，并处10万元以上50万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_d778c271d5ab_34 := inBand 1000000 10000000
theorem rule_d778c271d5ab_34 (fen : Nat) :
    check_d778c271d5ab_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d778c271d5ab_34 999999, check_d778c271d5ab_34 1000000, check_d778c271d5ab_34 10000000, check_d778c271d5ab_34 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文
第三十六条　违反本条例第十九条规定，未经登记经营骑马、乘驼体验游的，由市、旗县区人民政府市场监督管理部门责令改正，没收违法所得；拒不改正的，处1万元以上10万元以下罚款；情节严重的，依法责令关闭停业，并处10万元以上50万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_d778c271d5ab_36 := inBand 1000000 10000000
theorem rule_d778c271d5ab_36 (fen : Nat) :
    check_d778c271d5ab_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d778c271d5ab_36 999999, check_d778c271d5ab_36 1000000, check_d778c271d5ab_36 10000000, check_d778c271d5ab_36 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第十五条　电动车有下列情形之一的，应当办理相应登记：
（一）已经登记的电动车更换车身、车架或者因质量原因更换整车的，应当办理变更登记；
（二）已经登记的电动车所有权发生转移的，应当办理转让登记；
（三）已经登记的电动车灭失或者因质量原因退货的，应当办理注销登记。
任一情形 · 「电动车有下列情形之一的，应当办理相应登记：」
-/
def check_0519e3739ad1_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0519e3739ad1_15 (x1 x2 x3 : Bool) :
    check_0519e3739ad1_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0519e3739ad1_15, and_assoc]
example : (check_0519e3739ad1_15 false false false, check_0519e3739ad1_15 false false true, check_0519e3739ad1_15 true false false) =
    (false, true, true) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第二十五条　违反本条例第八条规定，擅自投放共享电动自行车的，由市、旗县区人民政府城市管理部门责令限期收回车辆，对共享电动自行车经营者处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0519e3739ad1_25 := inBand 1000000 10000000
theorem rule_0519e3739ad1_25 (fen : Nat) :
    check_0519e3739ad1_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0519e3739ad1_25 999999, check_0519e3739ad1_25 1000000, check_0519e3739ad1_25 10000000, check_0519e3739ad1_25 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第二十六条　违反本条例第九条第一款规定，销售不符合强制性国家标准的电动车的，由市、旗县区人民政府市场监督管理部门责令停止销售，没收违法销售的电动车，并处违法销售电动车货值金额等值以上三倍以下的罚款，有违法所得的，并处没收违法所得。
销售未经强制性产品认证的电动车的，由市、旗县区人民政府市场监督管理部门责令改正，处5万元以上20万元以下罚款，有违法所得的，没收违法所得。
销售的电动车及其销售包装上标注的认证证书所含内容与强制性产品认证证书内容不一致的，由市、旗县区人民政府市场监督管理部门责令限期改正，逾期未改正的，可以处2万元以下罚款。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_0519e3739ad1_26 := inBand 5000000 20000000
theorem rule_0519e3739ad1_26 (fen : Nat) :
    check_0519e3739ad1_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0519e3739ad1_26 4999999, check_0519e3739ad1_26 5000000, check_0519e3739ad1_26 20000000, check_0519e3739ad1_26 20000001) =
    (false, true, true, false) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第二十七条　违反本条例第十一条规定，从事拼装、加装、改装电动车经营性活动的，由市、旗县区人民政府市场监督管理、道路交通运输等部门依职权责令限期改正，没收违法所得，并处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0519e3739ad1_27 := inBand 500000 5000000
theorem rule_0519e3739ad1_27 (fen : Nat) :
    check_0519e3739ad1_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0519e3739ad1_27 499999, check_0519e3739ad1_27 500000, check_0519e3739ad1_27 5000000, check_0519e3739ad1_27 5000001) =
    (false, true, true, false) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第二十九条　违反本条例第十八条规定载人载物的，由市、旗县区人民政府公安机关交通管理部门责令改正，处警告或者10元以上50元以下罚款。
罚款区间 · 「10元以上50元以下罚款」
-/
def check_0519e3739ad1_29 := inBand 1000 5000
theorem rule_0519e3739ad1_29 (fen : Nat) :
    check_0519e3739ad1_29 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_0519e3739ad1_29 999, check_0519e3739ad1_29 1000, check_0519e3739ad1_29 5000, check_0519e3739ad1_29 5001) =
    (false, true, true, false) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第三十条　电动车驾驶人、乘坐人违反本条例第十九条第二款规定，有第一项至第十一项情形之一的，由市、旗县区人民政府公安机关交通管理部门责令改正，处警告或者10元以上50元以下罚款；有第十二项情形的，根据相关法律、法规规定承担相应法律责任。
违反本条例第十九条第三款规定，驾驶拼装的电动车上道路行驶的，由市、旗县区人民政府公安机关交通管理部门强制报废；驾驶影响安全驾驶的加装、改装电动车上道路行驶的，由市、旗县区人民政府公安机关交通管理部门责令改正，处100元罚款。
罚款区间 · 「10元以上50元以下罚款」
-/
def check_0519e3739ad1_30 := inBand 1000 5000
theorem rule_0519e3739ad1_30 (fen : Nat) :
    check_0519e3739ad1_30 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_0519e3739ad1_30 999, check_0519e3739ad1_30 1000, check_0519e3739ad1_30 5000, check_0519e3739ad1_30 5001) =
    (false, true, true, false) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第三十二条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_0519e3739ad1_32 := reached 20230801
theorem rule_0519e3739ad1_32 (d : Nat) (h : check_0519e3739ad1_32 d) (later : Nat) (le : d ≤ later) :
    check_0519e3739ad1_32 later := reached_later h le
example : ¬ check_0519e3739ad1_32 20230731 ∧ check_0519e3739ad1_32 20230801 := by
  unfold check_0519e3739ad1_32 reached
  decide

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文
第十二条　在禁牧区、草原休牧期和草畜平衡区域内禁止下列行为：
（一）在禁牧区和草原休牧期放养牛、羊等草食性牲畜；
（二）在草畜平衡区域内超载放牧；
（三）破坏、盗窃、擅自移动禁牧休牧标志及损坏围封设施；
（四）其他违反禁牧休牧和草畜平衡制度的行为。
禁止行为 · 「在禁牧区、草原休牧期和草畜平衡区域内禁止下列行为：」
-/
def check_eb9d6bd10dd5_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb9d6bd10dd5_12 (x1 x2 x3 x4 : Bool) :
    check_eb9d6bd10dd5_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb9d6bd10dd5_12, and_assoc]
example : (check_eb9d6bd10dd5_12 false false false false, check_eb9d6bd10dd5_12 false false false true, check_eb9d6bd10dd5_12 true false false false) =
    (false, true, true) := by decide

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文
第十八条　红山遗址群和魏家窝铺遗址的保护范围和建设控制地带内，禁止下列行为：
（一）擅自进行爆破、钻探、挖掘等作业；
（二）擅自移动、拆除或者污损、破坏标志说明、界桩等保护设施；
（三）擅自进行采矿、采石、采土、采砂等活动；
（四）垦荒、放牧、焚烧、燃放烟花爆竹等；
（五）从事产生废气、废渣、废水、噪声、放射性物质等造成环境破坏或者污染的建设和生产经营活动；
（六）未经许可砍伐或者损坏树木、挖掘药材以及采集动植物标本、种植危害文物本体的植物等；
（七）擅自修建陵园、坟墓；
（八）擅自进行基本建设和有碍遗址环境风貌的工程建设；
（九）擅自设立高压线塔、大型广告物或者其他影响红山文化遗址群环境风貌的设施；
（十）违规倾倒、堆放垃圾；
（十一）其他破坏文物和危害遗址的行为。
禁止行为 · 「红山遗址群和魏家窝铺遗址的保护范围和建设控制地带内，禁止下列行为：」
-/
def check_5bf3dd6a2f04_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_5bf3dd6a2f04_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_5bf3dd6a2f04_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_5bf3dd6a2f04_18, and_assoc]
example : (check_5bf3dd6a2f04_18 false false false false false false false false false false false, check_5bf3dd6a2f04_18 false false false false false false false false false false true, check_5bf3dd6a2f04_18 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文
第十三条　辽代都城州城帝陵遗址的保护范围和建设控制地带内，禁止下列行为：
（一）在遗址地表建筑上喷涂、张贴、刻划等；
（二）擅自移动、拆除或者污损、破坏标志说明、界桩等保护设施；
（三）攀登城墙、在城墙上堆放柴草；
（四）违规倾倒、堆放垃圾等废弃物；
（五）垦荒、放牧、规模化养殖、修渠、打井、深耕等；
（六）擅自采矿、采石、采土、采砂、挖窑、烧砖等；
（七）擅自修建陵园、坟墓；
（八）擅自设立高压线塔、通讯铁塔、大型广告物或者其他影响辽代都城州城帝陵遗址历史风貌的设施；
（九）其他破坏或者危害遗址的行为。
禁止行为 · 「辽代都城州城帝陵遗址的保护范围和建设控制地带内，禁止下列行为：」
-/
def check_f4b4f5e90d3d_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f4b4f5e90d3d_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f4b4f5e90d3d_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f4b4f5e90d3d_13, and_assoc]
example : (check_f4b4f5e90d3d_13 false false false false false false false false false, check_f4b4f5e90d3d_13 false false false false false false false false true, check_f4b4f5e90d3d_13 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文
第三十条　违反本条例第十三条第六项至第八项规定，在遗址保护范围和建设控制地带内擅自采矿、采石、采土、采砂、挖窑、烧砖，擅自修建陵园、坟墓，擅自设立高压线塔、通讯铁塔、大型广告物或者其他影响辽代都城州城帝陵遗址历史风貌设施的，由市或者旗县区人民政府文物主管部门责令改正，对个人处1000元以上1万元以下的罚款，对单位处2万元以上20万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_f4b4f5e90d3d_30 := inBand 100000 1000000
theorem rule_f4b4f5e90d3d_30 (fen : Nat) :
    check_f4b4f5e90d3d_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f4b4f5e90d3d_30 99999, check_f4b4f5e90d3d_30 100000, check_f4b4f5e90d3d_30 1000000, check_f4b4f5e90d3d_30 1000001) =
    (false, true, true, false) := by decide

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文
第九条　在防火期内，森林草原防火区内禁止下列野外用火行为：
（一）烧香、点蜡，焚烧纸钱、纸扎祭祀用品；
（二）烧荒、燎地边、焚烧农田残留物；
（三）焚烧枯枝、落叶、垃圾；
（四）乱丢火源、火种，吸烟；
（五）烤火、野炊、火把照明；
（六）点燃篝火、燃放烟花爆竹、点放孔明灯；
（七）法律、法规禁止的其他野外用火行为。
禁止行为 · 「在防火期内，森林草原防火区内禁止下列野外用火行为：」
-/
def check_467676a4929c_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_467676a4929c_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_467676a4929c_9 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_467676a4929c_9, and_assoc]
example : (check_467676a4929c_9 false false false false false false false, check_467676a4929c_9 false false false false false false true, check_467676a4929c_9 true false false false false false false) =
    (false, true, true) := by decide

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文
第三十四条　违反本条例规定，在长城保护范围或者建设控制地带内进行工程建设未依法报批的，由市、长城所在地旗县区人民政府文物主管部门责令改正，给予警告；造成长城损坏或者其他严重后果的，对单位处50万元以上500万元以下的罚款，对个人处5万元以上50万元以下的罚款，责令承担相关长城修缮和复原费用，由原发证机关降低资质等级；情节严重的，对单位可以处500万元以上1000万元以下的罚款，由原发证机关吊销资质证书。
罚款区间 · 「50万元以上500万元以下的罚款」
-/
def check_f87695877851_34 := inBand 50000000 500000000
theorem rule_f87695877851_34 (fen : Nat) :
    check_f87695877851_34 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 450000000 :=
  offset_iff 50000000 500000000 fen (by decide)
example : (check_f87695877851_34 49999999, check_f87695877851_34 50000000, check_f87695877851_34 500000000, check_f87695877851_34 500000001) =
    (false, true, true, false) := by decide

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文
第三十七条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_f87695877851_37 := reached 20250601
theorem rule_f87695877851_37 (d : Nat) (h : check_f87695877851_37 d) (later : Nat) (le : d ≤ later) :
    check_f87695877851_37 later := reached_later h le
example : ¬ check_f87695877851_37 20250531 ∧ check_f87695877851_37 20250601 := by
  unfold check_f87695877851_37 reached
  decide

end LocalLaw.Supplement
