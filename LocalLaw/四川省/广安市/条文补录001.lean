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

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文
第二十三条　提案人、起草责任单位应当根据年度立法计划的要求，作出起草进度安排，及时组织相关负责人、相关领域专家等人员起草，必要时邀请相关领域的市人民代表大会代表参加。
提案人、起草责任单位应当针对地方性法规案拟调整规范的问题，总结实践经验，深入调查研究，广泛听取意见，科学论证听证，并做好有关沟通与协调工作。
地方性法规案有下列情形之一的，在提请审议前，提案人、起草责任单位应当组织立法论证、听证：
（一）对有关事项进行必要性、可行性评价的，应当组织开展立法论证；
（二）拟在法定权限内新设行政许可、行政处罚、行政强制措施的，存在重大意见分歧或者涉及利益关系重大调整的，以及其他涉及行政管理部门与管理相对人之间重大利害关系的，应当组织开展立法听证。
任一情形 · 「地方性法规案有下列情形之一的，在提请审议前，提案人、起草责任单位应当组织立法论证、听证：」
-/
def check_a86f31bf00d7_23 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a86f31bf00d7_23 (x1 x2 : Bool) :
    check_a86f31bf00d7_23 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a86f31bf00d7_23]
example : (check_a86f31bf00d7_23 false false, check_a86f31bf00d7_23 false true, check_a86f31bf00d7_23 true false) =
    (false, true, true) := by decide

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文
第五十一条　市人民政府制定的规章应当在公布后的三十日内报常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，并附有关法律、法规、规章等制定依据。
日数余量 · 「三十日内」
-/
def check_a86f31bf00d7_51 := remaining .day 30
theorem rule_a86f31bf00d7_51 (used : Nat) :
    (∃ r : Int, check_a86f31bf00d7_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a86f31bf00d7_51 .day 29, check_a86f31bf00d7_51 .day 30, check_a86f31bf00d7_51 .day 31, check_a86f31bf00d7_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文
第五十四条　专门委员会、常务委员会办事工作机构在审查中认为市人民政府制定的规章同宪法、法律、行政法规和四川省、本市的地方性法规相抵触，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关专门委员会、常务委员会办事工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。制定机关应当在三十日内研究提出是否修改或者废止的意见，并向法制委员会、有关专门委员会或者常务委员会办事工作机构反馈。
日数余量 · 「三十日内」
-/
def check_a86f31bf00d7_54 := remaining .day 30
theorem rule_a86f31bf00d7_54 (used : Nat) :
    (∃ r : Int, check_a86f31bf00d7_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a86f31bf00d7_54 .day 29, check_a86f31bf00d7_54 .day 30, check_a86f31bf00d7_54 .day 31, check_a86f31bf00d7_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第三十一条　违反本条例集中消毒规定的，由卫生行政部门按照下列规定予以处理：
（一）违反第十条第一项规定的，责令改正，处五万元罚款；情节严重的，责令停产停业。
（二）违反第十条第三项、第四项、第五项规定的，责令改正，给予警告；情节严重的，处二万元以上三万元以下罚款；拒不改正的，责令停产停业。
（三）违反第十条第二项规定，专用场所选址未按规定远离污染源的，责令改正，给予警告；情节严重的，处二万元罚款；拒不改正的，责令停产停业。专用场所内有积水、有杂草、有露天堆放垃圾、有蚊蝇孳生地，未配置污染物处理设施，垃圾未日产日清的，责令改正；拒不改正的，处二千元以上五千元以下罚款。
（四）违反第十一条第一项、第四项、第五项规定的，责令改正，给予警告；情节严重的，处二万元以上五万元以下罚款；拒不改正的，责令停产停业。
（五）违反第十一条第二项、第三项、第六项、第七项规定的，责令改正；拒不改正的，处五千元以上一万元以下罚款。
（六）违反第十二条第一款第一项、第二项、第三项、第四项规定的，责令改正；拒不改正的，处五千元以上一万元以下罚款。
（七）违反第十二条第一款第五项、第六项规定的，责令改正，给予警告；情节严重的，处一万元以上二万元以下罚款；拒不改正的，责令停产停业。
（八）违反第十二条第二款规定的，责令改正；拒不改正的，处五千元以上一万元以下罚款。
（九）违反第十三条第一款规定的，责令改正，给予警告；情节严重的，处三万元以上五万元以下罚款；拒不改正的，责令停产停业。
（十）违反第十三条第二款规定的，责令改正，给予警告；情节严重的，处一万元以上二万元以下罚款；拒不改正的，责令停产停业。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_b074ccfd5f01_31 := inBand 2000000 3000000
theorem rule_b074ccfd5f01_31 (fen : Nat) :
    check_b074ccfd5f01_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_b074ccfd5f01_31 1999999, check_b074ccfd5f01_31 2000000, check_b074ccfd5f01_31 3000000, check_b074ccfd5f01_31 3000001) =
    (false, true, true, false) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第三十二条　违反本条例自行消毒规定的，由食品安全监督管理部门按照下列规定予以处理：
（一）违反第十六条第一款、第二款、第三款规定的，责令改正，给予警告；情节严重的，处二万元以上四万元以下罚款；拒不改正的，责令停产停业。
（二）违反第十六条第四款规定的，责令改正；情节严重的，对食品小经营店、食品摊贩，处一千元以上三千元以下罚款，对其他餐饮服务提供者，处三千元以上五千元以下罚款；拒不改正的，责令停产停业。
（三）违反第十七条第一项、第二项、第四项规定的，责令改正，可处五百元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款。
（四）违反第十七条第三项规定的，责令改正；拒不改正的，处五千元以上一万元以下罚款。
（五）违反第十七条第五项规定的，责令改正，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；拒不改正的，责令停产停业。
（六）违反第十七条第六项规定的，责令改正，可处五百元以上一千元以下罚款；情节严重的，处一千元以上三千元以下罚款。
（七）违反第十九条规定的，责令改正，给予警告，可处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
（八）违反第二十条规定的，责令改正；拒不改正的，处一千元以上三千元以下罚款。
（九）违反第二十一条第一款规定的，责令改正，可处一千元以上三千元以下罚款；情节严重的，处三千元以上一万元以下罚款；拒不改正的，责令停产停业。
（十）违反第二十一条第二款规定的，责令改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「二万元以上四万元以下罚款」
-/
def check_b074ccfd5f01_32 := inBand 2000000 4000000
theorem rule_b074ccfd5f01_32 (fen : Nat) :
    check_b074ccfd5f01_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 2000000 :=
  offset_iff 2000000 4000000 fen (by decide)
example : (check_b074ccfd5f01_32 1999999, check_b074ccfd5f01_32 2000000, check_b074ccfd5f01_32 4000000, check_b074ccfd5f01_32 4000001) =
    (false, true, true, false) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第三十三条　违反本条例第二十六条第三款规定，拒绝、阻挠、干涉有关部门、机构及其工作人员依法开展食品安全监督检查、事故调查处理、风险监测和风险评估的，由行政主管部门责令停产停业，并根据行为的种类性质、情节及其社会危害程度处二千元以上五万元以下罚款；情节严重的，吊销许可证；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_b074ccfd5f01_33 := inBand 200000 5000000
theorem rule_b074ccfd5f01_33 (fen : Nat) :
    check_b074ccfd5f01_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_b074ccfd5f01_33 199999, check_b074ccfd5f01_33 200000, check_b074ccfd5f01_33 5000000, check_b074ccfd5f01_33 5000001) =
    (false, true, true, false) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第三十八条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_b074ccfd5f01_38 := reached 20210101
theorem rule_b074ccfd5f01_38 (d : Nat) (h : check_b074ccfd5f01_38 d) (later : Nat) (le : d ≤ later) :
    check_b074ccfd5f01_38 later := reached_later h le
example : ¬ check_b074ccfd5f01_38 20201231 ∧ check_b074ccfd5f01_38 20210101 := by
  unfold check_b074ccfd5f01_38 reached
  decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文
第二十一条　污水集中处理设施建设工程竣工后，建设单位应当依法组织验收。验收合格的，方可交付使用，并自验收合格之日起十五日内，向有关污水处理主管部门备案，并提出竣工移交申请；未移交前，由建设单位负责养护管理。
日数余量 · 「自验收合格之日起十五日内」
-/
def check_7a56283a42de_21 := remaining .day 15
theorem rule_7a56283a42de_21 (used : Nat) :
    (∃ r : Int, check_7a56283a42de_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7a56283a42de_21 .day 14, check_7a56283a42de_21 .day 15, check_7a56283a42de_21 .day 16, check_7a56283a42de_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文
第三十八条　负有监督管理责任的国家机关及其工作人员违反本条例规定，有下列情形之一，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）未按要求编制污水处理专项规划的；
（二）擅自改变污水处理设施规划用地用途的；
（三）对不符合法定条件的单位和个人准予行政许可的；
（四）未履行巡查、检查职责，或者发现违法行为、接到举报后不及时查处的；
（五）发现重大突发环境事件隐患或者重大环境污染事故，不按照规定报告或者不依法采取必要措施处理的；
（六）篡改、伪造或者指使篡改、伪造监测数据的；
（七）无正当理由拖欠污水处理运营费用的；
（八）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「负有监督管理责任的国家机关及其工作人员违反本条例规定，有下列情形之一，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_7a56283a42de_38 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7a56283a42de_38 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7a56283a42de_38 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7a56283a42de_38, and_assoc]
example : (check_7a56283a42de_38 false false false false false false false false, check_7a56283a42de_38 false false false false false false false true, check_7a56283a42de_38 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文
第三十九条　违反本条例第十七条第三款规定，在农村区域从事餐饮、住宿、小作坊加工等生产服务经营实体，未配套建设、使用污水处理设施，且未采取其他有效的污水处理措施，造成污水未达标排放的，由市、县（市、区）人民政府确定的行政执法部门责令改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_7a56283a42de_39 := inBand 100000 1000000
theorem rule_7a56283a42de_39 (fen : Nat) :
    check_7a56283a42de_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7a56283a42de_39 99999, check_7a56283a42de_39 100000, check_7a56283a42de_39 1000000, check_7a56283a42de_39 1000001) =
    (false, true, true, false) := by decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文
第四十条　违反本条例第二十三条第一项规定，污水集中处理设施运营维护单位未规范配备运行操作和维护人员的，由市、县（市、区）人民政府依法确定的行政执法部门责令改正，给予警告；逾期不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_7a56283a42de_40 := inBand 500000 2000000
theorem rule_7a56283a42de_40 (fen : Nat) :
    check_7a56283a42de_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7a56283a42de_40 499999, check_7a56283a42de_40 500000, check_7a56283a42de_40 2000000, check_7a56283a42de_40 2000001) =
    (false, true, true, false) := by decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文
第四十一条　违反本条例第二十三条第七项规定，污水集中处理设施运营维护单位未按照规定建立健全运营维护档案或者运营维护档案不真实的，由市、县（市、区）人民政府依法确定的行政执法部门责令改正，给予警告，处五百元以上五千元以下的罚款；逾期不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_7a56283a42de_41 := inBand 50000 500000
theorem rule_7a56283a42de_41 (fen : Nat) :
    check_7a56283a42de_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7a56283a42de_41 49999, check_7a56283a42de_41 50000, check_7a56283a42de_41 500000, check_7a56283a42de_41 500001) =
    (false, true, true, false) := by decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文
第四十三条　违反本条例第三十五条规定，污水集中处理设施运营维护单位未按照规定进行污水处理信息公开的，由生态环境部门责令限期公开，处一万元以上三万元以下的罚款，并予以公告。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_7a56283a42de_43 := inBand 1000000 3000000
theorem rule_7a56283a42de_43 (fen : Nat) :
    check_7a56283a42de_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7a56283a42de_43 999999, check_7a56283a42de_43 1000000, check_7a56283a42de_43 3000000, check_7a56283a42de_43 3000001) =
    (false, true, true, false) := by decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文
第四十四条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠污水处理主管部门或者其他依照本条例规定行使监督管理权的部门的监督检查，或者在接受监督检查时弄虚作假的，由市、县（市、区）人民政府依法确定的行政执法部门、生态环境部门或者其他依照本条例规定行使监督管理权的部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_7a56283a42de_44 := inBand 2000000 20000000
theorem rule_7a56283a42de_44 (fen : Nat) :
    check_7a56283a42de_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_7a56283a42de_44 1999999, check_7a56283a42de_44 2000000, check_7a56283a42de_44 20000000, check_7a56283a42de_44 20000001) =
    (false, true, true, false) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文
第四十条　禁止下列损害名木古树大树的行为：
（一）砍伐；
（二）擅自移植；
（三）擅自修剪；
（四）刻划、钉钉、攀树、折枝、截干、挖根、剥树皮，在名木古树大树上缠绕、悬挂物体；
（五）以名木古树大树为建（构）筑物的支撑物；
（六）在名木古树大树保护范围内新建、扩建建筑物或构筑物、非通透性硬化名木古树大树树干周围地面、敷设管线、架设电线、挖坑取土、非保护性填土、动用明火、排烟、采石取沙、倾倒污水垃圾和堆放或者倾倒物料；
（七）其他损害名木古树大树生长的行为。
禁止行为 · 「禁止下列损害名木古树大树的行为：」
-/
def check_95a3f9332520_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_95a3f9332520_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_95a3f9332520_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_95a3f9332520_40, and_assoc]
example : (check_95a3f9332520_40 false false false false false false false, check_95a3f9332520_40 false false false false false false true, check_95a3f9332520_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文
第十五条　任何单位和个人都应当维护公共场所秩序，不得有下列行为：
（一）擅自挖掘城市道路；
（二）擅自在城市道路、桥梁、广场以及其他公共场所从事摆摊设点等经营活动；
（三）擅自在城市道路、桥梁、广场以及其他公共场所随意堆放物料、搭建建（构）筑物或者其他设施；
（四）擅自在城市道路及两侧、桥梁、广场等公共场所以及公共设施、树木上晾晒、吊挂、缠绕物品；
（五）擅自在城市道路设置路缘接坡、减速带，在人行道和公共场地上设置地锁、地桩、水泥墩、停车泊位等；
（六）擅自在城市主、次道路上以敲锣打鼓、人力抬举广告牌、移动式广告手推车、车载广告等形式进行商业巡游宣传活动。
禁止行为 · 「任何单位和个人都应当维护公共场所秩序，不得有下列行为：」
-/
def check_74345f4028a3_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_74345f4028a3_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_74345f4028a3_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_74345f4028a3_15, and_assoc]
example : (check_74345f4028a3_15 false false false false false false, check_74345f4028a3_15 false false false false false true, check_74345f4028a3_15 true false false false false false) =
    (false, true, true) := by decide

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文
第二十六条　任何单位和个人都应当爱护市容环境卫生。禁止下列行为：
（一）随地吐痰、吐口香糖、便溺；
（二）乱扔瓜果皮核、烟头、纸屑、塑料袋等废弃物；
（三）乱倒污水、垃圾、渣土等废弃物；
（四）在居住区从事产生废气废水废渣的经营活动，影响居民正常生活；
（五）在城市道路、广场、居住区等非公共祭扫场所抛撒、焚烧祭祀用品；
（六）焚烧秸秆、树叶等产生烟尘污染的物质，在非指定地点熏制腊肉、香肠等腌腊制品；
（七）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（八）将餐厨垃圾倒入雨水、污水管道或者沟渠、河道以及其他水体；
（九）从建（构）筑物内向外抛掷物品；
（十）在居住区饲养家禽家畜或者食用鸽；
（十一）其他影响市容环境卫生的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_74345f4028a3_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_74345f4028a3_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_74345f4028a3_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_74345f4028a3_26, and_assoc]
example : (check_74345f4028a3_26 false false false false false false false false false false false, check_74345f4028a3_26 false false false false false false false false false false true, check_74345f4028a3_26 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文
第三十五条　违反本条例市容市貌规定的，由城市管理行政执法部门按照下列规定予以处理：
（一）违反第十一条第三项规定的，责令限期改正；逾期未改正的，处五十元以上二百元以下罚款。
（二）违反第十二条规定，在城市主干道建（构）筑物临街外立面、顶部违章安装外置式防护栏（网）、遮阳（雨）蓬等设施的，或者在城市建（构）筑物正立面设置油烟排放管道的，责令停止违法行为，限期改造或者拆除；逾期未改造或者拆除的，依法强制拆除，并处五百元以上二千元以下罚款。
（三）违反第十三条规定，未及时整修、清洁的，责令限期改正；逾期未改正的，代为整修、清洁，费用由所有权人承担。
（四）违反第十五条第一项规定的，责令限期改正；逾期未改正的，处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
（五）违反第十五条第二项、第三项规定的，责令限期改正或者拆除；逾期未改正或者拆除的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
（六）违反第十五条第四项规定的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
（七）违反十五条第五项规定的，责令限期改正；逾期未改正的，处一千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
（八）违反十五条第六项规定的，责令改正；拒不改正的，对宣传内容发布者处五十元以上二百元以下罚款。
（九）违反第十六条规定的，给予警告，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
（十）违反第二十一条第一款规定，户外广告、招牌以及标牌、交通标识等设施的设置违反城市容貌标准和技术规范的，责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
（十一）违反第二十一条第二款规定的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
（十二）违反第二十二条第二款规定的，责令限期清除，并处五十元以上五百元以下罚款；情节严重的，处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_74345f4028a3_35 := inBand 200000 2000000
theorem rule_74345f4028a3_35 (fen : Nat) :
    check_74345f4028a3_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_74345f4028a3_35 199999, check_74345f4028a3_35 200000, check_74345f4028a3_35 2000000, check_74345f4028a3_35 2000001) =
    (false, true, true, false) := by decide

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文
第三十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_5e4999fb96d6_32 := reached 20240101
theorem rule_5e4999fb96d6_32 (d : Nat) (h : check_5e4999fb96d6_32 d) (later : Nat) (le : d ≤ later) :
    check_5e4999fb96d6_32 later := reached_later h le
example : ¬ check_5e4999fb96d6_32 20231231 ∧ check_5e4999fb96d6_32 20240101 := by
  unfold check_5e4999fb96d6_32 reached
  decide

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文
第三十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_f9e301db3516_34 := reached 20250101
theorem rule_f9e301db3516_34 (d : Nat) (h : check_f9e301db3516_34 d) (later : Nat) (le : d ≤ later) :
    check_f9e301db3516_34 later := reached_later h le
example : ¬ check_f9e301db3516_34 20241231 ∧ check_f9e301db3516_34 20250101 := by
  unfold check_f9e301db3516_34 reached
  decide

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文
第十四条　西溪河岸线保护范围内，禁止下列行为：
（一）住宅、商业建设开发，修建其他违反保护规划的建（构）筑物；
（二）擅自围（开）垦、烧荒，违规采伐林木，破坏岸线绿地、湿地；
（三）擅自采砂、采石、采矿、挖塘；
（四）破坏动物洄游通道或者野生动物栖息地，擅自引入外来物种、放生野生动物，猎捕野生动物、捡拾鸟卵；
（五）规模养殖，在城区岸线放牧；
（六）非法排放污水，倾倒建筑垃圾、生活垃圾等固体废物；
（七）破坏防洪设施，影响岸线稳定、妨碍行洪、危害河岸堤防安全的行为；
（八）毁损步行道、骑游道，毁损或者擅自移动、拆除市政设施；
（九）毁损或者擅自拆除、迁移古建筑、古桥梁、古窟寺等文物古迹；
（十）法律法规规定的其他禁止行为。
禁止行为 · 「西溪河岸线保护范围内，禁止下列行为：」
-/
def check_35c5acb87b53_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_35c5acb87b53_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_35c5acb87b53_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_35c5acb87b53_14, and_assoc]
example : (check_35c5acb87b53_14 false false false false false false false false false false, check_35c5acb87b53_14 false false false false false false false false false true, check_35c5acb87b53_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文
第二十一条　需临时使用西溪河岸线的，应当经主管部门批准，但不得修建永久性设施。临时使用期满后，使用者应当在三十日内自行拆除有关设施并恢复原状。需延长使用期限的，应当报原批准机关批准。
日数余量 · 「三十日内」
-/
def check_35c5acb87b53_21 := remaining .day 30
theorem rule_35c5acb87b53_21 (used : Nat) :
    (∃ r : Int, check_35c5acb87b53_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35c5acb87b53_21 .day 29, check_35c5acb87b53_21 .day 30, check_35c5acb87b53_21 .day 31, check_35c5acb87b53_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文
第三十条　违反本条例第十四条第二项规定，擅自围（开）垦、烧荒，破坏岸线绿地、湿地的，由主管机关责令停止违法行为，限期恢复原状，给予警告，并处每平方米二十元以上五十元以下罚款；有违法所得的，没收违法所得；造成生态环境损害的，依法承担修复责任、赔偿损失和有关费用。
违反本条例第十四条第五项规定，在城区岸线放牧的，由主管机关责令停止违法行为，给予警告，并处五十元以上五百元以下罚款；造成严重后果的，并处五百元以上五千元以下罚款；造成生态环境损害的，依法承担修复责任、赔偿损失和有关费用。
违反本条例第十四条第八项规定，毁损步行道、骑游道，毁损或者擅自移动、拆除市政设施的，由主管机关责令停止违法行为，限期恢复原状，给予警告，并处三百元以上三千元以下罚款；造成严重后果的，并处三千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_35c5acb87b53_30 := inBand 2000 5000
theorem rule_35c5acb87b53_30 (fen : Nat) :
    check_35c5acb87b53_30 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_35c5acb87b53_30 1999, check_35c5acb87b53_30 2000, check_35c5acb87b53_30 5000, check_35c5acb87b53_30 5001) =
    (false, true, true, false) := by decide

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文
第二十九条　任何组织和个人不得改变、侵占邓小平故里历史文化遗存保护范围，不得改变保护名录所列"萃屏公园""邓小平同志故居"等特定名称、字体。
邓小平故里历史文化遗存保护范围内，禁止下列行为：
（一）非法从事开山、采石、开矿、开荒、取土、新建坟墓等破坏地表、地貌的活动；
（二）建设污染环境、破坏生态和造成水土流失的设施，随意倾倒生活垃圾、建筑垃圾等固体废物；
（三）擅自修建储存易燃、易爆、有毒、有害等物品的设施；
（四）毁损建（构）筑物、保护标志及其他设施；
（五）擅自占用或者改变保护规划确定的园林绿地、河湖水系、道路等；
（六）刻划、涂污或者以其他方式故意改变、损坏邓小平故里历史文化遗存；
（七）在禁止水域从事游泳、垂钓、捕鱼或者其他污染损害水环境的行为，放养牲畜、违法放牧，建设畜禽养殖场、养殖区；
（八）焚烧垃圾、秸秆，在禁火区域吸烟、烧烤、野炊、生火取暖、燃放烟花爆竹或者孔明灯；
（九）非法猎捕野生动物，破坏野生动物栖息地，擅自引进外来物种；
（十）设置、张贴损坏或者影响风貌的横幅、标牌、广告等；
（十一）法律法规禁止的其他行为。
禁止行为 · 「邓小平故里历史文化遗存保护范围内，禁止下列行为：」
-/
def check_23d23624f703_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_23d23624f703_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_23d23624f703_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_23d23624f703_29, and_assoc]
example : (check_23d23624f703_29 false false false false false false false false false false false, check_23d23624f703_29 false false false false false false false false false false true, check_23d23624f703_29 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文
第四十八条　违反本条例第十九条第一款第一项、第二十一条第一项规定，擅自迁移或者拆除遗址、纪念地的，由市、县级人民政府有权机关给予警告或者通报批评，责令停止违法行为，限期恢复原状；对逾期未恢复的，可以指定有资质的单位代为恢复原状或者采取其他补救措施，所需费用由违法行为人承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十九条第一款第三项规定，擅自改变其内部主要结构、布局和装饰，以及外部主要造型、饰面材料和色彩等特有风貌的，由市、县级人民政府有权机关给予警告或者通报批评，责令停止违法行为，限期恢复原状；逾期未恢复原状的，可以指定有资质的单位代为恢复原状或者采取其他补救措施，所需费用由违法行为人承担；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十条第二项规定，保护管理责任单位未依法组织专业机构进行定期安全检测并将检测结果向邓小平故里管理局报告的，由市、县级人民政府有权机关给予警告，责令停止违法行为，可以并处一万元以上五万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_23d23624f703_48 := inBand 20000000 50000000
theorem rule_23d23624f703_48 (fen : Nat) :
    check_23d23624f703_48 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_23d23624f703_48 19999999, check_23d23624f703_48 20000000, check_23d23624f703_48 50000000, check_23d23624f703_48 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
