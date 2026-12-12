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

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第十九条　请求专利管理部门处理专利侵权纠纷，应当符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人；
（三）有明确的请求事项和具体事实、理由；
（四）属于受理专利管理部门的受案范围和管辖范围；
（五）专利侵权纠纷未进入仲裁或者诉讼程序。
当事人请求处理专利侵权纠纷，应当提交请求书和相关证据，并按照被请求人的数量提供请求书副本。专利管理部门应当自收到请求书之日起5日内，作出是否受理的决定。决定受理的，应当出具受理通知书，并自受理之日起5日内，将请求书副本发送被请求人，被请求人应当自收到请求书副本之日起10日内提交答辩书和相关证据，逾期未提交的，不影响专利管理部门处理；决定不予受理的，应当出具不予受理通知书并说明理由。
日数余量 · 「自收到请求书之日起5日内」
-/
def check_51601a62dbff_19 := remaining .day 5
theorem rule_51601a62dbff_19 (used : Nat) :
    (∃ r : Int, check_51601a62dbff_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_51601a62dbff_19 .day 4, check_51601a62dbff_19 .day 5, check_51601a62dbff_19 .day 6, check_51601a62dbff_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第四十四条　假冒专利的，除依法承担民事责任外，尚不构成犯罪的，由县级以上人民政府专利管理部门责令改正并予公告。
有违法所得的，没收违法所得。情节较轻的，可以并处违法所得1倍以下的罚款；情节较重的，可以并处违法所得1倍以上4倍以下的罚款。
没有违法所得，情节较轻的，可以处以2万元以下的罚款；情节较重的，可以处以2万元以上20万元以下的罚款。
销售假冒专利产品的，以产品销售价格乘以销售数量作为其违法所得。订立假冒专利合同的，以收取的费用作为其违法所得。
对假冒的专利标识，由县级以上人民政府专利管理部门予以收缴并销毁；专利标识张贴、刻录或者附带在产品上的，责令当事人清除或者覆盖；专利标识难以清除或者覆盖的，责令当事人销毁假冒专利产品。
罚款区间 · 「2万元以上20万元以下的罚款」
-/
def check_51601a62dbff_44 := inBand 2000000 20000000
theorem rule_51601a62dbff_44 (fen : Nat) :
    check_51601a62dbff_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_51601a62dbff_44 1999999, check_51601a62dbff_44 2000000, check_51601a62dbff_44 20000000, check_51601a62dbff_44 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第四十五条　违反本条例第十六条第二款规定的，由县级以上人民政府专利管理部门没收侵权产品，可以并处违法所得1倍以上4倍以下的罚款；没有违法所得的，可以并处1万元以上10万元以下的罚款。
违反本条例第十六条第三款规定的，由县级以上人民政府专利管理部门给予警告，责令改正，没收违法所得，可以并处违法所得1倍以上3倍以下的罚款；没有违法所得的，可以并处3000元以上3万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_51601a62dbff_45 := inBand 1000000 10000000
theorem rule_51601a62dbff_45 (fen : Nat) :
    check_51601a62dbff_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_51601a62dbff_45 999999, check_51601a62dbff_45 1000000, check_51601a62dbff_45 10000000, check_51601a62dbff_45 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第四十六条　违反本条例第二十七条第二款规定，有关当事人阻碍专利管理部门依法执法的，由公安机关依法给予处罚。
违反本条例第二十七条第二款规定，故意提供虚假证据，尚不构成犯罪的，由查处案件的专利管理部门给予警告，可以并处1000元以上1万元以下的罚款。
违反本条例第二十七条第三款规定的，由作出查封或者扣押决定的专利管理部门处以查封或者扣押物品价值1倍以上3倍以下的罚款；查封或者扣押物品价值难以计算的，处以5000元以上5万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_51601a62dbff_46 := inBand 100000 1000000
theorem rule_51601a62dbff_46 (fen : Nat) :
    check_51601a62dbff_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_51601a62dbff_46 99999, check_51601a62dbff_46 100000, check_51601a62dbff_46 1000000, check_51601a62dbff_46 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第四十七条　违反本条例第三十四条第三款规定，未依法取得专利服务的资质或者资格，以营利为目的从事专利服务的，由县级以上人民政府专利管理部门责令改正，没收违法所得，可以并处违法所得1倍以上5倍以下的罚款；没有违法所得的，可以处以1万元以上5万元以下的罚款；情节严重的，可以处以5万元以上10万元以下的罚款。
违反本条例第三十五条规定，尚不构成犯罪的，由县级以上人民政府专利管理部门给予警告，责令改正，可以并处1000元以上10万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_51601a62dbff_47 := inBand 1000000 5000000
theorem rule_51601a62dbff_47 (fen : Nat) :
    check_51601a62dbff_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_51601a62dbff_47 999999, check_51601a62dbff_47 1000000, check_51601a62dbff_47 5000000, check_51601a62dbff_47 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文
第四十九条　国家机关及其工作人员有下列行为之一，尚未构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行法定职责的；
（二）对举报、投诉的事项拖延、推诿或者不予处理的；
（三）违法对中小企业实施监督检查的；
（四）未落实国家和省有关促进中小企业发展政策的；
（五）在途占压、截留挪用、虚支冒领、贪污侵占支持中小企业发展的各项资金的；
（六）其他侵害中小企业合法权益的行为。
任一情形 · 「国家机关及其工作人员有下列行为之一，尚未构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_65b7053ef4fc_49 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_65b7053ef4fc_49 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_65b7053ef4fc_49 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_65b7053ef4fc_49, and_assoc]
example : (check_65b7053ef4fc_49 false false false false false false, check_65b7053ef4fc_49 false false false false false true, check_65b7053ef4fc_49 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文
第七十条　有下列情形之一的，由有关部门依法进行处理：
（一）父母或者其他法定监护人未按照规定送适龄儿童、少年入学的；
（二）录用应当接受义务教育的适龄儿童、少年就业的；
（三）侵占、破坏学校的校园、校舍、场地、设施的；
（四）违反规定强制教师参加各种非教育教学活动、捐款捐物、订阅书报刊物的；
（五）其他干扰学校正常教育教学秩序的。
任一情形 · 「有下列情形之一的，由有关部门依法进行处理：」
-/
def check_a3325c4dc336_70 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a3325c4dc336_70 (x1 x2 x3 x4 x5 : Bool) :
    check_a3325c4dc336_70 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a3325c4dc336_70, and_assoc]
example : (check_a3325c4dc336_70 false false false false false, check_a3325c4dc336_70 false false false false true, check_a3325c4dc336_70 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文
第三十一条　乌江流域县级以上人民政府应当采取有效措施，加大对乌江流域的水污染防治和监管力度，预防、控制和减少水环境污染。
有下列情形之一的，省人民政府应当制定严于国家水污染物排放标准的地方水污染物排放标准，报国务院生态环境主管部门备案：
（一）产业密集、水环境问题突出的；
（二）现有水污染物排放标准不能满足所辖乌江流域水环境质量要求的；
（三）流域或者区域水环境形势复杂，无法适用统一的水污染物排放标准的。
任一情形 · 「有下列情形之一的，省人民政府应当制定严于国家水污染物排放标准的地方水污染物排放标准，报国务院生态环境主管部门备案：」
-/
def check_560d0390d2af_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_560d0390d2af_31 (x1 x2 x3 : Bool) :
    check_560d0390d2af_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_560d0390d2af_31, and_assoc]
example : (check_560d0390d2af_31 false false false, check_560d0390d2af_31 false false true, check_560d0390d2af_31 true false false) =
    (false, true, true) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文
第七十八条　乌江流域各级人民政府及其有关部门违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不符合行政许可条件准予行政许可的；
（二）依法应当作出责令停业、关闭等决定而未作出的；
（三）发现违法行为或者接到举报不依法查处的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「乌江流域各级人民政府及其有关部门违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_560d0390d2af_78 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_560d0390d2af_78 (x1 x2 x3 x4 : Bool) :
    check_560d0390d2af_78 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_560d0390d2af_78, and_assoc]
example : (check_560d0390d2af_78 false false false false, check_560d0390d2af_78 false false false true, check_560d0390d2af_78 true false false false) =
    (false, true, true) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文
第七十九条　违反本条例第二十条第一款规定，在当地人民政府划定的重点保护河段、河堤、河滩、洲岛、湿地等经营餐饮、烧烤等活动的，由市场监管部门或者林业主管部门按照管理权限，责令停止违法行为，没收违法所得，并处二千元以上一万元以下的罚款。开展野炊、露营等活动的，责令停止违法行为。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_560d0390d2af_79 := inBand 200000 1000000
theorem rule_560d0390d2af_79 (fen : Nat) :
    check_560d0390d2af_79 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_560d0390d2af_79 199999, check_560d0390d2af_79 200000, check_560d0390d2af_79 1000000, check_560d0390d2af_79 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文
第八十条　违反本条例第二十三条第一款第五项规定的，由县级人民政府农业农村主管部门责令改正；使用者为单位的，处五万元以上十万元以下的罚款，使用者为个人的，处一万元以下的罚款。使用国家明令禁止使用的农药的，县级人民政府农业农村主管部门还应当没收国家明令禁止使用的农药；使用国家明令禁止使用的农药，被责令改正，拒不改正的，由农业农村主管部门依照有关法律、法规的规定予以处罚，并将案件移送公安机关依法处理。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_560d0390d2af_80 := inBand 5000000 10000000
theorem rule_560d0390d2af_80 (fen : Nat) :
    check_560d0390d2af_80 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_560d0390d2af_80 4999999, check_560d0390d2af_80 5000000, check_560d0390d2af_80 10000000, check_560d0390d2af_80 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文
第八十一条　违反本条例第三十五条第二款、第三款、第四款规定，需要配套建设的环境保护设施未建成、未经验收或者验收不合格，建设项目即投入生产或者使用的，由生态环境主管部门令改正，处二十万元以上一百万元以下的罚款，拒不改正的，处一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款；造成重大环境污染、生态破坏的，责令其停止生产、使用，或者报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_560d0390d2af_81 := inBand 20000000 100000000
theorem rule_560d0390d2af_81 (fen : Nat) :
    check_560d0390d2af_81 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_560d0390d2af_81 19999999, check_560d0390d2af_81 20000000, check_560d0390d2af_81 100000000, check_560d0390d2af_81 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文
第七十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_3d4c7a530326_72 := reached 20230101
theorem rule_3d4c7a530326_72 (d : Nat) (h : check_3d4c7a530326_72 d) (later : Nat) (le : d ≤ later) :
    check_3d4c7a530326_72 later := reached_later h le
example : ¬ check_3d4c7a530326_72 20221231 ∧ check_3d4c7a530326_72 20230101 := by
  unfold check_3d4c7a530326_72 reached
  decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第二十五条　监理单位应当在签订监理合同后十五日内，将监理合同报相应的质量监督机构备案。
监理单位应当按照监理合同的约定配齐人员和设备，设立相应的现场监理机构，建立监理管理制度，未经建设单位同意不得变更合同中约定的监理人员，并保证监理人员不得同时担任两个以上项目监理工作，确保对工程的有效监理。
日数余量 · 「十五日内」
-/
def check_847767d81c15_25 := remaining .day 15
theorem rule_847767d81c15_25 (used : Nat) :
    (∃ r : Int, check_847767d81c15_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_847767d81c15_25 .day 14, check_847767d81c15_25 .day 15, check_847767d81c15_25 .day 16, check_847767d81c15_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第四十九条　从事交通建设工程试验检测活动的试验检测单位，应当在签订试验检测合同后十五日内，将试验检测合同报相应的质量监督机构备案，并在其试验检测等级许可范围内从事试验检测工作。
试验检测单位设立工地临时试验室的，还应当将其现场工作的人员、设备、工作场所等情况报相应的质量监督机构备案。
日数余量 · 「十五日内」
-/
def check_847767d81c15_49 := remaining .day 15
theorem rule_847767d81c15_49 (used : Nat) :
    (∃ r : Int, check_847767d81c15_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_847767d81c15_49 .day 14, check_847767d81c15_49 .day 15, check_847767d81c15_49 .day 16, check_847767d81c15_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第五十八条　建设单位违反本条例规定，有下列情形之一的，责令限期改正；逾期不改正的，责令停工整顿，并处以一万元以上二万元以下罚款：
（一）未设置质量管理部门或者配备专职质量管理人员的；
（二）未审查施工单位的安全生产条件的；
（三）未定期向交通运输主管部门或者质量监督机构报告工程项目质量安全状况的；
（四）对发现的工程质量问题和安全问题未及时组织整改的。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_847767d81c15_58 := inBand 1000000 2000000
theorem rule_847767d81c15_58 (fen : Nat) :
    check_847767d81c15_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_847767d81c15_58 999999, check_847767d81c15_58 1000000, check_847767d81c15_58 2000000, check_847767d81c15_58 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第五十九条　违反本条例规定，建设单位有下列情形之一的，按照下列规定进行处罚：
（一）未按照规定在交通建设工程的初步设计阶段以及开工前对设计单位的风险评估报告进行评审的，责令限期改正；逾期不改正的，处以十万元以上三十万元以下罚款；
（二）未按照规定办理工程质量安全监督手续的，给予警告，责令限期补办手续；
（三）未按照规定提取、使用和管理安全生产费用，责令限期改正；逾期不改正的，责令停止该项目建设。
任一情形 · 「违反本条例规定，建设单位有下列情形之一的，按照下列规定进行处罚：」
-/
def check_847767d81c15_59 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_847767d81c15_59 (x1 x2 x3 : Bool) :
    check_847767d81c15_59 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_847767d81c15_59, and_assoc]
example : (check_847767d81c15_59 false false false, check_847767d81c15_59 false false true, check_847767d81c15_59 true false false) =
    (false, true, true) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第六十一条　违反本条例规定，勘察、设计单位有下列情形之一的，按照下列规定进行处罚：
（一）承担初步设计的单位未按照有关规定对桥梁、隧道和高边坡防治等工程进行安全风险评估的，责令限期改正；逾期不改正的，处以十万元以上三十万元以下罚款；
（二）擅自修改经审批或者核准的勘察、设计文件的，给予警告，责令限期改正，处以十万元以上三十万元以下罚款；情节严重造成工程质量安全事故的，按照其责任依法进行赔偿，并依法追究直接负责的主管人员和其他直接责任人员的法律责任；
（三）未在交通建设工程施工前进行施工图纸技术交底，或者未在施工现场设立代表处或者派驻代表的，责令限期改正；逾期不改正的，处以十万元以上五十万元以下罚款，并对直接责任人处以一万元以上五万元以下罚款。
任一情形 · 「违反本条例规定，勘察、设计单位有下列情形之一的，按照下列规定进行处罚：」
-/
def check_847767d81c15_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_847767d81c15_61 (x1 x2 x3 : Bool) :
    check_847767d81c15_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_847767d81c15_61, and_assoc]
example : (check_847767d81c15_61 false false false, check_847767d81c15_61 false false true, check_847767d81c15_61 true false false) =
    (false, true, true) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第六十二条　违反本条例规定，监理单位有下列情形之一的，按照下列规定进行处罚：
（一）未经建设单位同意变更合同约定的监理人员的，责令限期改正，并给予警告；逾期不改正的，处以五万元以上十万元以下罚款；
（二）监理单位下属的监理人员同时担任两个以上交通建设工程项目监理工作的，责令限期改正；逾期不改正的，对监理单位按照每人每次处以二万元以上五万元以下罚款；情节严重的，对监理单位按照每人每次处以五万元以上二十万元以下罚款，并降低监理单位年度信用评价等级；
（三）在施工阶段未做好监理记录、未及时验收隐蔽工程或者对不合格施工工序予以验收的，责令改正，处以二万元以上五万元以下罚款；造成损失的，依法承担赔偿责任，并追究相关责任人的责任；
（四）对应当审查的内容未进行审查，或者未及时督促施工单位整改质量安全隐患的，责令限期改正；逾期不改正的，处以五千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款。
任一情形 · 「违反本条例规定，监理单位有下列情形之一的，按照下列规定进行处罚：」
-/
def check_847767d81c15_62 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_847767d81c15_62 (x1 x2 x3 x4 : Bool) :
    check_847767d81c15_62 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_847767d81c15_62, and_assoc]
example : (check_847767d81c15_62 false false false false, check_847767d81c15_62 false false false true, check_847767d81c15_62 true false false false) =
    (false, true, true) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第六十三条　监理单位违反本条例规定，未有效进行监理抽检工作和施工试验检测管理，且有试验检测数据作假行为的，处以五万元以上十万元以下罚款，并提请相关部门吊销其资质证书；对具有执业资格的直接责任人提请相关部门吊销其执业资格证书。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_847767d81c15_63 := inBand 5000000 10000000
theorem rule_847767d81c15_63 (fen : Nat) :
    check_847767d81c15_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_847767d81c15_63 4999999, check_847767d81c15_63 5000000, check_847767d81c15_63 10000000, check_847767d81c15_63 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第六十四条　施工单位违反本条例规定，有下列情形之一的，责令限期改正；逾期不改正的，对单位主要负责人和直接责任人，处以五千元以上三万元以下罚款：
（一）施工单位项目负责人未取得相应的执业资格证书、超出执业资格许可范围从事执业活动，或者同时在两个以上的交通建设工程项目上担任项目负责人的；
（二）施工单位主要负责人、项目负责人和专职安全生产管理人员未取得安全生产考核合格证书的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_847767d81c15_64 := inBand 500000 3000000
theorem rule_847767d81c15_64 (fen : Nat) :
    check_847767d81c15_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_847767d81c15_64 499999, check_847767d81c15_64 500000, check_847767d81c15_64 3000000, check_847767d81c15_64 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第六十五条　施工单位违反本条例规定，有下列情形之一的，责令限期改正；逾期不改正的，责令停工整顿，处以二万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员，处以五千元以上一万元以下罚款：
（一）未对施工现场危险性较大工程进行监控和安全隐患排查，未建立相应应急预案的；
（二）未按照规定建立健全应急救援体系或者演练的；
（三）未对施工现场进行分区设置和未采取封闭管理、未对重大危险源和危险部位进行公示、未设置明显的安全警示标志或者未派专人值守的；
（四）未按照规定对桥梁、隧道、高边坡等具有施工安全风险的工程进行施工风险评估的；
（五）对危险性较大工程未按照规定编制专项施工方案，并进行相关论证的；
（六）施工现场所使用的非标设备未按照规定自检及办理相关验收手续的；
（七）上道工序未经验收或者验收不合格，即进入下一道工序施工的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_847767d81c15_65 := inBand 2000000 10000000
theorem rule_847767d81c15_65 (fen : Nat) :
    check_847767d81c15_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_847767d81c15_65 1999999, check_847767d81c15_65 2000000, check_847767d81c15_65 10000000, check_847767d81c15_65 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第六十六条　违反本条例规定，施工单位有下列情形之一的，按照下列规定进行处罚：
（一）未按照国家有关规定保证必要的安全生产投入与有效使用的，责令限期改正；逾期不改正的，责令停工整顿，并对其主要负责人和项目负责人处以二万元以上五万元以下罚款；
（二）未按照施工图设计文件和施工技术规范施工，擅自修改设计，偷工减料的，给予警告，责令改正；情节严重的，处以十万元以上二十万元以下罚款。
任一情形 · 「违反本条例规定，施工单位有下列情形之一的，按照下列规定进行处罚：」
-/
def check_847767d81c15_66 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_847767d81c15_66 (x1 x2 : Bool) :
    check_847767d81c15_66 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_847767d81c15_66]
example : (check_847767d81c15_66 false false, check_847767d81c15_66 false true, check_847767d81c15_66 true false) =
    (false, true, true) := by decide

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文
第十二条　有下列情形之一，在作出行政执法决定之前，应当进行法制审核，未经审核或者审核未通过的，不得作出决定：
（一）涉及重大公共利益的；
（二）直接关系当事人或者第三人重大权益，经过听证程序的；
（三）案件情况疑难复杂、涉及多个法律关系的；
（四）法律、法规规定应当进行法制审核的其他情形。
任一情形 · 「有下列情形之一，在作出行政执法决定之前，应当进行法制审核，未经审核或者审核未通过的，不得作出决定：」
-/
def check_b9bc408a4d77_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b9bc408a4d77_12 (x1 x2 x3 x4 : Bool) :
    check_b9bc408a4d77_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b9bc408a4d77_12, and_assoc]
example : (check_b9bc408a4d77_12 false false false false, check_b9bc408a4d77_12 false false false true, check_b9bc408a4d77_12 true false false false) =
    (false, true, true) := by decide

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文
第十五条　交通运输主管部门及其综合行政执法机构依法实施查封、扣押等行政强制措施，不得有下列行为：
（一）使用、毁损已查封、扣押的场所、设施或者财物；
（二）收取或者变相收取车船停放费、场所管理费、财物保管费等；
（三）法律、法规禁止的其他行为。
禁止行为 · 「交通运输主管部门及其综合行政执法机构依法实施查封、扣押等行政强制措施，不得有下列行为：」
-/
def check_b9bc408a4d77_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b9bc408a4d77_15 (x1 x2 x3 : Bool) :
    check_b9bc408a4d77_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b9bc408a4d77_15, and_assoc]
example : (check_b9bc408a4d77_15 false false false, check_b9bc408a4d77_15 false false true, check_b9bc408a4d77_15 true false false) =
    (false, true, true) := by decide

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文
第二十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_b9bc408a4d77_27 := reached 20250301
theorem rule_b9bc408a4d77_27 (d : Nat) (h : check_b9bc408a4d77_27 d) (later : Nat) (le : d ≤ later) :
    check_b9bc408a4d77_27 later := reached_later h le
example : ¬ check_b9bc408a4d77_27 20250228 ∧ check_b9bc408a4d77_27 20250301 := by
  unfold check_b9bc408a4d77_27 reached
  decide

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文
第三条　产品质量应符合有关标准，经检验合格。
禁止下列行为：
（一）伪造或者冒用认证、名优标志及生产许可证标记、条形码等；
（二）隐匿、伪造或者冒用产品的产地、厂名、厂址；
（三）伪造产品质量证明材料、生产日期；
（四）在生产、销售的产品中掺杂、掺假，以假充真、以次充好，以不足含量冒充明示含量，以不合格产品冒充合格产品。
禁止行为 · 「禁止下列行为：」
-/
def check_aa7ebbb6ff91_3 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_aa7ebbb6ff91_3 (x1 x2 x3 x4 : Bool) :
    check_aa7ebbb6ff91_3 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_aa7ebbb6ff91_3, and_assoc]
example : (check_aa7ebbb6ff91_3 false false false false, check_aa7ebbb6ff91_3 false false false true, check_aa7ebbb6ff91_3 true false false false) =
    (false, true, true) := by decide

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文
第十八条　法定产品质量监督检验机构必须依据法定的方法、程序和期限进行检验，并将检验报告送达交办的市场监督管理部门、委托单位和受检单位。
受检单位对检验报告有异议的，应在收到检验报告之日起十五日内（特殊产品在规定的时间内，下同），向交办的或其上一级市场监督管理部门书面申请复验。收到复验申请书的部门应在十日内，指定有关法定产品质量监督检验机构进行复验。复验结论为终局检验结论，应书面通知复验申请人。
日数余量 · 「十五日内」
-/
def check_aa7ebbb6ff91_18 := remaining .day 15
theorem rule_aa7ebbb6ff91_18 (used : Nat) :
    (∃ r : Int, check_aa7ebbb6ff91_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aa7ebbb6ff91_18 .day 14, check_aa7ebbb6ff91_18 .day 15, check_aa7ebbb6ff91_18 .day 16, check_aa7ebbb6ff91_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文
第十二条　经营性人力资源服务机构从事职业中介活动的，应当依法向所在地县级以上人民政府人力资源社会保障行政部门申请行政许可，提交下列材料：
（一）从事职业中介活动的申请；
（二）章程和管理制度草案；
（三）场所使用权证明；
（四）有3名以上具备国家承认的大专以上学历，通过人力资源服务从业培训的专职工作人员的证明。
县级以上人民政府人力资源社会保障行政部门应当自经营性人力资源服务机构从事职业中介活动申请之日起20日内作出决定。对符合条件的，颁发人力资源服务许可证；对不符合条件的，作出不予批准的书面决定并说明理由。
日数余量 · 「自经营性人力资源服务机构从事职业中介活动申请之日起20日内」
-/
def check_2b19ec6605ac_12 := remaining .day 20
theorem rule_2b19ec6605ac_12 (used : Nat) :
    (∃ r : Int, check_2b19ec6605ac_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_2b19ec6605ac_12 .day 19, check_2b19ec6605ac_12 .day 20, check_2b19ec6605ac_12 .day 21, check_2b19ec6605ac_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文
第十九条　人力资源服务机构在业务活动中，不得有下列行为：
（一）介绍未满16周岁的未成年人就业；
（二）介绍求职者从事法律、法规禁止从事的职业；
（三）提供虚假供求信息、作出虚假承诺或者采用威胁、引诱等方式进行非法中介活动；
（四）超越许可证核准的业务范围从事人力资源服务经营；
（五）伪造、涂改、出租、出借、转让人力资源服务许可证；
（六）从事侵犯用人单位或者求职者合法权益，妨碍社会秩序的职业介绍活动；
（七）发布的就业信息中包含歧视性内容；
（八）为无合法证照的用人单位和无合法身份证件的求职者提供职业中介服务；
（九）扣押求职者的居民身份证、学历学位证和其他证件，或者向求职者收取押金；
（十）其他违反法律、法规的行为。
禁止行为 · 「人力资源服务机构在业务活动中，不得有下列行为：」
-/
def check_2b19ec6605ac_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_2b19ec6605ac_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_2b19ec6605ac_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_2b19ec6605ac_19, and_assoc]
example : (check_2b19ec6605ac_19 false false false false false false false false false false, check_2b19ec6605ac_19 false false false false false false false false false true, check_2b19ec6605ac_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文
第三十三条　经营性人力资源服务机构未经许可擅自从事职业中介活动的，由县级以上人民政府人力资源社会保障行政部门予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2b19ec6605ac_33 := inBand 1000000 5000000
theorem rule_2b19ec6605ac_33 (fen : Nat) :
    check_2b19ec6605ac_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2b19ec6605ac_33 999999, check_2b19ec6605ac_33 1000000, check_2b19ec6605ac_33 5000000, check_2b19ec6605ac_33 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文
第三十四条　违反本条例第十九条第一项至第八项的，由县级以上人民政府人力资源社会保障行政部门或者其他主管部门责令改正；有违法所得的，没收违法所得，并处以1万元以上5万元以下罚款；情节严重的，吊销其人力资源服务许可证。
违反本条例第十九条第九项，人力资源服务机构扣押求职者的居民身份证等证件的，由县级以上人民政府人力资源社会保障行政部门责令限期退还求职者，并依照有关法律规定给予处罚；向求职者收取押金的，责令限期退还求职者，并处以每人500元以上2000元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2b19ec6605ac_34 := inBand 1000000 5000000
theorem rule_2b19ec6605ac_34 (fen : Nat) :
    check_2b19ec6605ac_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2b19ec6605ac_34 999999, check_2b19ec6605ac_34 1000000, check_2b19ec6605ac_34 5000000, check_2b19ec6605ac_34 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文
第三十五条　违反本条例第二十二条第一款、第二十三条规定的，由县级以上人民政府人力资源社会保障行政部门予以警告；情节严重的，可处以3000元以上3万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_2b19ec6605ac_35 := inBand 300000 3000000
theorem rule_2b19ec6605ac_35 (fen : Nat) :
    check_2b19ec6605ac_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_2b19ec6605ac_35 299999, check_2b19ec6605ac_35 300000, check_2b19ec6605ac_35 3000000, check_2b19ec6605ac_35 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文
第二十三条　禁止下列行为：
（一）将人工影响天气装备转让给非人工影响天气作业的单位或者个人；
（二）将人工影响天气装备用于与人工影响天气无关的活动；
（三）使用未经年检、年检不合格或者报废的人工影响天气作业专用装备和超过有效期的炮弹、火箭弹。
禁止行为 · 「禁止下列行为：」
-/
def check_ee558237ce8d_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ee558237ce8d_23 (x1 x2 x3 : Bool) :
    check_ee558237ce8d_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ee558237ce8d_23, and_assoc]
example : (check_ee558237ce8d_23 false false false, check_ee558237ce8d_23 false false true, check_ee558237ce8d_23 true false false) =
    (false, true, true) := by decide

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文
第三十条　气象主管机构、有关部门及其工作人员在人工影响天气工作中有下列行为之一的，依法给予行政处分：
（一）对不符合法定条件的事项予以批准的；
（二）对违法行为不查处或者查处不力，造成严重后果的；
（三）擅离职守，发生安全事故的；
（四）不依法履行本条例规定的其他职责行为的。
任一情形 · 「气象主管机构、有关部门及其工作人员在人工影响天气工作中有下列行为之一的，依法给予行政处分：」
-/
def check_ee558237ce8d_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ee558237ce8d_30 (x1 x2 x3 x4 : Bool) :
    check_ee558237ce8d_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ee558237ce8d_30, and_assoc]
example : (check_ee558237ce8d_30 false false false false, check_ee558237ce8d_30 false false false true, check_ee558237ce8d_30 true false false false) =
    (false, true, true) := by decide

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文
第三十一条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_ee558237ce8d_31 := reached 20180101
theorem rule_ee558237ce8d_31 (d : Nat) (h : check_ee558237ce8d_31 d) (later : Nat) (le : d ≤ later) :
    check_ee558237ce8d_31 later := reached_later h le
example : ¬ check_ee558237ce8d_31 20171231 ∧ check_ee558237ce8d_31 20180101 := by
  unfold check_ee558237ce8d_31 reached
  decide

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文
第二十条　本规定自2022年6月1日起施行。
施行日 · 「本规定自2022年6月1日起施行。」
-/
def check_a4ac14d3c07d_20 := reached 20220601
theorem rule_a4ac14d3c07d_20 (d : Nat) (h : check_a4ac14d3c07d_20 d) (later : Nat) (le : d ≤ later) :
    check_a4ac14d3c07d_20 later := reached_later h le
example : ¬ check_a4ac14d3c07d_20 20220531 ∧ check_a4ac14d3c07d_20 20220601 := by
  unfold check_a4ac14d3c07d_20 reached
  decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第十五条　人民调解委员会、人民调解委员会的设立单位或者设立组织有下列情形之一的，应当在30日内，向所在地县级人民政府司法行政部门报送相关信息和材料：
（一）设立、变更、撤销人民调解组织的；
（二）选任、聘任、罢免、解聘人民调解员的。
县级人民政府司法行政部门应当及时将前款情形通报所在地基层人民法院，并向社会公开。
日数余量 · 「30日内」
-/
def check_b073536c1d8f_15 := remaining .day 30
theorem rule_b073536c1d8f_15 (used : Nat) :
    (∃ r : Int, check_b073536c1d8f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b073536c1d8f_15 .day 29, check_b073536c1d8f_15 .day 30, check_b073536c1d8f_15 .day 31, check_b073536c1d8f_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第二十五条　人民调解员从事人民调解工作，不得有下列行为：
（一）偏袒一方当事人；
（二）压制、侮辱、欺骗、威胁当事人；
（三）索取、收受财物或者牟取其他不正当利益；
（四）泄露当事人的个人隐私、商业秘密；
（五）隐匿、毁灭当事人的证据材料；
（六）阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利；
（七）收费或者变相收费；
（八）其他违反人民调解相关规定的行为。
禁止行为 · 「人民调解员从事人民调解工作，不得有下列行为：」
-/
def check_b073536c1d8f_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b073536c1d8f_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b073536c1d8f_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b073536c1d8f_25, and_assoc]
example : (check_b073536c1d8f_25 false false false false false false false false, check_b073536c1d8f_25 false false false false false false false true, check_b073536c1d8f_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第三十二条　民间纠纷可由1名或者数名人民调解员调解。调解纠纷的人民调解员由当事人在人民调解员名册中共同选定。
有下列情形之一的，人民调解员由人民调解委员会指定：
（一）由人民调解委员会主动调解的；
（二）当事人未选定人民调解员的；
（三）当事人对人民调解员的选定未达成共识的。
任一情形 · 「有下列情形之一的，人民调解员由人民调解委员会指定：」
-/
def check_b073536c1d8f_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b073536c1d8f_32 (x1 x2 x3 : Bool) :
    check_b073536c1d8f_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b073536c1d8f_32, and_assoc]
example : (check_b073536c1d8f_32 false false false, check_b073536c1d8f_32 false false true, check_b073536c1d8f_32 true false false) =
    (false, true, true) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第四十一条　调解活动中有下列情形之一的，人民调解员应当终止本次调解，并依据有关法律、法规的规定，告知当事人可以依法通过仲裁、行政、司法等途径维护自己的权利：
（一）查明纠纷不属于人民调解范围的；
（二）一方当事人拒绝或者退出调解的；
（三）超过调解期限未能达成调解协议的；
（四）发生特定事由使调解不能进行的；
（五）双方当事人对协议内容无法达成一致意见的；
（六）法律、法规规定应当终止调解的其他情形。
任一情形 · 「调解活动中有下列情形之一的，人民调解员应当终止本次调解，并依据有关法律、法规的规定，告知当事人可以依法通过仲裁、行政、司法等途径维护自己的权利：」
-/
def check_b073536c1d8f_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b073536c1d8f_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b073536c1d8f_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b073536c1d8f_41, and_assoc]
example : (check_b073536c1d8f_41 false false false false false false, check_b073536c1d8f_41 false false false false false true, check_b073536c1d8f_41 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第四十七条　经调解达成调解协议后，人民调解委员会应当告知当事人可以自调解协议生效之日起30日内共同向人民法院申请司法确认。人民法院应当对当事人申请司法确认提供便利。
人民法院依法作出确认裁定后，一方当事人拒绝履行或者未全部履行的，对方当事人可以向作出确认裁定的人民法院申请强制执行。
人民法院依法确认调解协议无效的，当事人可以通过人民调解方式变更原调解协议或者达成新的调解协议，也可以向人民法院提起诉讼。
日数余量 · 「自调解协议生效之日起30日内」
-/
def check_b073536c1d8f_47 := remaining .day 30
theorem rule_b073536c1d8f_47 (used : Nat) :
    (∃ r : Int, check_b073536c1d8f_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b073536c1d8f_47 .day 29, check_b073536c1d8f_47 .day 30, check_b073536c1d8f_47 .day 31, check_b073536c1d8f_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第五十八条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_b073536c1d8f_58 := reached 20201101
theorem rule_b073536c1d8f_58 (d : Nat) (h : check_b073536c1d8f_58 d) (later : Nat) (le : d ≤ later) :
    check_b073536c1d8f_58 later := reached_later h le
example : ¬ check_b073536c1d8f_58 20201031 ∧ check_b073536c1d8f_58 20201101 := by
  unfold check_b073536c1d8f_58 reached
  decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文
第十条　城市新建民用建筑，应当按照国家和省人民政府的有关规定修建战时可以用于防空的地下室。因地质、地形等客观条件限制不宜修建的，建设单位应当按照国家和省人民政府的有关规定提出申请，报经工程所在地的县或者市、州人民防空主管部门批准，可以不修建防空地下室，但应当向批准的人民防空主管部门缴纳易地建设费，由人民防空主管部门统一规划修建公用的人民防空工程。
建设单位向工程所在地的县或者市、州人民防空主管部门提出的易地建设申请，人民防空行政主管部门应当自收到申请之日起20日内作出是否批准的决定。决定批准的，向申请人出具批准文件；决定不予批准的，应当书面通知申请人，并说明理由。
易地建设的许可条件和收费标准，按照国家有关规定从严控制。
日数余量 · 「自收到申请之日起20日内」
-/
def check_73200ebca73d_10 := remaining .day 20
theorem rule_73200ebca73d_10 (used : Nat) :
    (∃ r : Int, check_73200ebca73d_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_73200ebca73d_10 .day 19, check_73200ebca73d_10 .day 20, check_73200ebca73d_10 .day 21, check_73200ebca73d_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文
第十五条　因城市规划建设确需拆除人民防空工程及设备、设施的，应当向原审批项目的人民防空主管部门提出申请，并提供下列相关文件、资料：
（一）规划部门审定的平面方案图；
（二）拟建工程建筑施工图；
（三）拆除人民防空工程申报卡；
（四）补建或者补偿人民防空工程建设合同书。
人民防空主管部门应当自收到申请之日起20日内作出是否批准的决定。决定批准的，向申请人出具批准文件；决定不予批准的，应当书面通知申请人，并说明理由。
拆除单位应当按照原工程面积及时补建或者补偿。
日数余量 · 「自收到申请之日起20日内」
-/
def check_73200ebca73d_15 := remaining .day 20
theorem rule_73200ebca73d_15 (used : Nat) :
    (∃ r : Int, check_73200ebca73d_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_73200ebca73d_15 .day 19, check_73200ebca73d_15 .day 20, check_73200ebca73d_15 .day 21, check_73200ebca73d_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文
第二十七条　违反本条例第十四条第一款和第二款、第十五条、第十八条规定的，由县级以上人民政府人民防空主管部门对当事人给予警告，责令其限期改正；逾期不改正的，对个人可处以1000元以上5000元以下罚款，对单位可处以1万元以上5万元以下罚款；造成损失的，应当依法赔偿。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_73200ebca73d_27 := inBand 100000 500000
theorem rule_73200ebca73d_27 (fen : Nat) :
    check_73200ebca73d_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_73200ebca73d_27 99999, check_73200ebca73d_27 100000, check_73200ebca73d_27 500000, check_73200ebca73d_27 500001) =
    (false, true, true, false) := by decide

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文
第二十八条　价格主管部门及其工作人员有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）违反价格管理权限、范围和程序制定或者调整价格；
（二）未在规定的时间内对制定或者调整价格的申请作出答复；
（三）制定或者调整列入听证项目的价格未举行听证会；
（四）泄露国家秘密或者商业秘密；
（五）滥用职权、徇私舞弊、玩忽职守、索贿受贿；
（六）法律、法规禁止的其他行为。
任一情形 · 「价格主管部门及其工作人员有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_8eee5ecba6a4_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8eee5ecba6a4_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8eee5ecba6a4_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8eee5ecba6a4_28, and_assoc]
example : (check_8eee5ecba6a4_28 false false false false false false, check_8eee5ecba6a4_28 false false false false false true, check_8eee5ecba6a4_28 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第二十条　企业方与职工方均有权提出工资集体协商要求。提出方应当向对方发出协商要约书，明确协商的时间、地点、内容等。对方应当在收到要约书之日起20日内予以书面答复，并在答复后10日内进行协商。
企业1/3以上的职工提出工资集体协商要求的，企业工会应当向企业方发出协商要约书。企业工会未向企业方发出协商要约书的，上级工会有权代为向企业方发出协商要约书。
企业尚未建立工会的，职工方可以在上一级工会指导帮助下提出工资集体协商要约。
日数余量 · 「20日内」
-/
def check_4b1ba96c0783_20 := remaining .day 20
theorem rule_4b1ba96c0783_20 (used : Nat) :
    (∃ r : Int, check_4b1ba96c0783_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4b1ba96c0783_20 .day 19, check_4b1ba96c0783_20 .day 20, check_4b1ba96c0783_20 .day 21, check_4b1ba96c0783_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第二十四条　工资集体协商自首次会议之日起30日内未达成一致意见的，协商双方均可申请人力资源和社会保障行政部门协调处理。人力资源和社会保障行政部门应当自接到申请之日起5日内，协调处理或者组织同级工会、企业代表组织共同协调处理。
日数余量 · 「自首次会议之日起30日内」
-/
def check_4b1ba96c0783_24 := remaining .day 30
theorem rule_4b1ba96c0783_24 (used : Nat) :
    (∃ r : Int, check_4b1ba96c0783_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4b1ba96c0783_24 .day 29, check_4b1ba96c0783_24 .day 30, check_4b1ba96c0783_24 .day 31, check_4b1ba96c0783_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第三十三条　企业应当在工资集体合同签订后10日内，将工资集体合同文本报送县级以上人民政府人力资源和社会保障行政部门；县级以上人民政府人力资源和社会保障行政部门自收到工资集体合同文本之日起15日内未提出异议的，该工资集体合同即行生效。
日数余量 · 「10日内」
-/
def check_4b1ba96c0783_33 := remaining .day 10
theorem rule_4b1ba96c0783_33 (used : Nat) :
    (∃ r : Int, check_4b1ba96c0783_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4b1ba96c0783_33 .day 9, check_4b1ba96c0783_33 .day 10, check_4b1ba96c0783_33 .day 11, check_4b1ba96c0783_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第三十四条　企业应当在工资集体合同生效后5日内向全体职工公布。
日数余量 · 「5日内」
-/
def check_4b1ba96c0783_34 := remaining .day 5
theorem rule_4b1ba96c0783_34 (used : Nat) :
    (∃ r : Int, check_4b1ba96c0783_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4b1ba96c0783_34 .day 4, check_4b1ba96c0783_34 .day 5, check_4b1ba96c0783_34 .day 6, check_4b1ba96c0783_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第三十八条　企业违反本条例规定，无正当理由降低协商代表工资、福利待遇的，由县级以上人民政府人力资源和社会保障行政部门责令改正；拒不改正的，处以2000元以上1万元以下罚款，由企业补发协商代表应得的工资、福利。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_4b1ba96c0783_38 := inBand 200000 1000000
theorem rule_4b1ba96c0783_38 (fen : Nat) :
    check_4b1ba96c0783_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4b1ba96c0783_38 199999, check_4b1ba96c0783_38 200000, check_4b1ba96c0783_38 1000000, check_4b1ba96c0783_38 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第四十条　企业违反本条例规定的，县级以上总工会或者产业工会可以发出工会劳动法律监督意见书，要求企业予以改正，企业应当在15日内改正并书面回复。逾期不改正的，县级以上总工会或者产业工会可以向人力资源和社会保障行政部门提出工会劳动法律监督建议书，人力资源和社会保障行政部门应当依法处理。
日数余量 · 「15日内」
-/
def check_4b1ba96c0783_40 := remaining .day 15
theorem rule_4b1ba96c0783_40 (used : Nat) :
    (∃ r : Int, check_4b1ba96c0783_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4b1ba96c0783_40 .day 14, check_4b1ba96c0783_40 .day 15, check_4b1ba96c0783_40 .day 16, check_4b1ba96c0783_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第九条　职工或者企业一方书面提出签订集体合同要求的，另一方应当在15日内就签订集体合同的有关事项做出书面答复并安排协商。
日数余量 · 「15日内」
-/
def check_6b718a41a3f5_9 := remaining .day 15
theorem rule_6b718a41a3f5_9 (used : Nat) :
    (∃ r : Int, check_6b718a41a3f5_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6b718a41a3f5_9 .day 14, check_6b718a41a3f5_9 .day 15, check_6b718a41a3f5_9 .day 16, check_6b718a41a3f5_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第十七条　集体合同草案通过后，由双方首席代表签字。企业应当自签字之日起7日内将集体合同文本及相关材料一式3份报有管辖权的劳动和社会保障行政部门审查。职工一方同时将集体合同文本及相关材料报送上一级工会。
日数余量 · 「自签字之日起7日内」
-/
def check_6b718a41a3f5_17 := remaining .day 7
theorem rule_6b718a41a3f5_17 (used : Nat) :
    (∃ r : Int, check_6b718a41a3f5_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6b718a41a3f5_17 .day 6, check_6b718a41a3f5_17 .day 7, check_6b718a41a3f5_17 .day 8, check_6b718a41a3f5_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第十八条　劳动和社会保障行政部门自收到集体合同文本之日起15日内审查完毕，并下达《集体合同审查意见书》。期满未提出书面异议的，集体合同即行生效；提出异议的，应当以书面形式送达签订集体合同的双方。双方应当对异议部分进行修改或者进一步说明，并重新报送劳动和社会保障行政部门审查。
日数余量 · 「自收到集体合同文本之日起15日内」
-/
def check_6b718a41a3f5_18 := remaining .day 15
theorem rule_6b718a41a3f5_18 (used : Nat) :
    (∃ r : Int, check_6b718a41a3f5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6b718a41a3f5_18 .day 14, check_6b718a41a3f5_18 .day 15, check_6b718a41a3f5_18 .day 16, check_6b718a41a3f5_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第十九条　集体合同生效后，企业应当在10日内向全体职工公布。
日数余量 · 「10日内」
-/
def check_6b718a41a3f5_19 := remaining .day 10
theorem rule_6b718a41a3f5_19 (used : Nat) :
    (∃ r : Int, check_6b718a41a3f5_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6b718a41a3f5_19 .day 9, check_6b718a41a3f5_19 .day 10, check_6b718a41a3f5_19 .day 11, check_6b718a41a3f5_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第二十一条　在集体合同有效期内，有下列情况之一的，任何一方有权要求变更或者解除集体合同：
（一）订立集体合同所依据的法律、法规被修改或者废止的；
（二）因不可抗力的原因致使集体合同部分或者全部不能履行的；
（三）企业合并、分立、破产、关闭、解散等，致使集体合同无法履行的；
（四）其他确需变更或者解除的。
提出变更或者解除集体合同要求的一方，应当提供相关证据，双方应当在30日内进行协商，并按照本条例规定的集体合同的签订、审查程序办理。
日数余量 · 「30日内」
-/
def check_6b718a41a3f5_21 := remaining .day 30
theorem rule_6b718a41a3f5_21 (used : Nat) :
    (∃ r : Int, check_6b718a41a3f5_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6b718a41a3f5_21 .day 29, check_6b718a41a3f5_21 .day 30, check_6b718a41a3f5_21 .day 31, check_6b718a41a3f5_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第二十二条　集体合同期满即行终止。
集体合同期限届满前30日，一方可以提出续订或者重订的要求，另一方应当在15日内安排协商。
续订或者重订集体合同按照本条例规定的集体合同的签订程序办理。
日数余量 · 「15日内」
-/
def check_6b718a41a3f5_22 := remaining .day 15
theorem rule_6b718a41a3f5_22 (used : Nat) :
    (∃ r : Int, check_6b718a41a3f5_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6b718a41a3f5_22 .day 14, check_6b718a41a3f5_22 .day 15, check_6b718a41a3f5_22 .day 16, check_6b718a41a3f5_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第二十九条　违反本条例，有下列情形之一的，由劳动和社会保障行政部门责令改正，并给予通报批评或者处以1000元以上1万元以下罚款；对企业法定代表人可处以500元以上2000元以下罚款：
（一）无正当理由拒绝或者故意拖延签订集体合同的；
（二）不提供或者不如实提供签订、履行集体合同所需资料、情况的；
（三）劳动合同中的劳动条件和劳动报酬等标准低于集体合同规定的；
（四）集体合同文本不按时报送劳动和社会保障行政部门审查的。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_6b718a41a3f5_29 := inBand 100000 1000000
theorem rule_6b718a41a3f5_29 (fen : Nat) :
    check_6b718a41a3f5_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6b718a41a3f5_29 99999, check_6b718a41a3f5_29 100000, check_6b718a41a3f5_29 1000000, check_6b718a41a3f5_29 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文
第二十条　按照国家有关规定推进证照分离和多证合一，将涉企经营许可事项纳入证照分离改革范围，依法通过直接取消审批、审批改为备案、实行告知承诺、优化审批服务等方式分类推进改革。除法律、行政法规规定的特定领域外，涉企经营许可事项不得作为企业登记的前置条件。
市场监管、公安、税务、人力资源社会保障、住房城乡建设、医保、人民银行等有关部门和单位应当实行营业执照、刻制印章、申领发票和税控设备、员工参保登记、住房公积金企业缴存登记、医保登记、银行开户等服务事项一网通办。申请材料齐全、符合法定形式的，有关部门和单位应当即时办结；不能即时办结的，应当在一日内办结。
企业申请办理住所等相关变更登记的，市场主体登记部门应当依法及时办理，不得限制。除法律、法规、规章另有规定外，企业迁移后其持有的有效许可证件不再重复办理。
日数余量 · 「一日内」
-/
def check_dfdc5c01499e_20 := remaining .day 1
theorem rule_dfdc5c01499e_20 (used : Nat) :
    (∃ r : Int, check_dfdc5c01499e_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (check_dfdc5c01499e_20 .day 0, check_dfdc5c01499e_20 .day 1, check_dfdc5c01499e_20 .day 2, check_dfdc5c01499e_20 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文
第五十条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_e4d9db9a20ae_50 := reached 20220901
theorem rule_e4d9db9a20ae_50 (d : Nat) (h : check_e4d9db9a20ae_50 d) (later : Nat) (le : d ≤ later) :
    check_e4d9db9a20ae_50 later := reached_later h le
example : ¬ check_e4d9db9a20ae_50 20220831 ∧ check_e4d9db9a20ae_50 20220901 := by
  unfold check_e4d9db9a20ae_50 reached
  decide

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文
第十二条　县级人民政府应当自村民会议或者村民代表会议讨论同意传统村落保护和发展规划之日起十五日内，报市、州人民政府审批。
传统村落保护和发展规划审批前，应当进行技术审查。中国传统村落保护和发展规划按照国家有关规定进行技术审查。贵州传统村落保护和发展规划技术审查办法由省人民政府住房和城乡建设行政主管部门会同有关部门制定。
日数余量 · 「自村民会议或者村民代表会议讨论同意传统村落保护和发展规划之日起十五日内」
-/
def check_bc7c48a1e45f_12 := remaining .day 15
theorem rule_bc7c48a1e45f_12 (used : Nat) :
    (∃ r : Int, check_bc7c48a1e45f_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bc7c48a1e45f_12 .day 14, check_bc7c48a1e45f_12 .day 15, check_bc7c48a1e45f_12 .day 16, check_bc7c48a1e45f_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文
第四十七条　违反本条例第二十四条第一款规定的，由县级人民政府住房和城乡建设行政主管部门责令停止违法行为、恢复原状；造成严重后果的，对单位处五万元以上十万元以下的罚款，对个人处二千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_bc7c48a1e45f_47 := inBand 5000000 10000000
theorem rule_bc7c48a1e45f_47 (fen : Nat) :
    check_bc7c48a1e45f_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bc7c48a1e45f_47 4999999, check_bc7c48a1e45f_47 5000000, check_bc7c48a1e45f_47 10000000, check_bc7c48a1e45f_47 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文
第四十八条　违反本条例第二十九条第二款规定的，由县级人民政府有关行政主管部门责令停止违法行为、恢复原状；造成严重后果的，对单位处二十万元以上五十万元以下的罚款，对个人处一万元以上五万元以下的罚款。法律、法规另有处罚规定的，从其规定。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_bc7c48a1e45f_48 := inBand 20000000 50000000
theorem rule_bc7c48a1e45f_48 (fen : Nat) :
    check_bc7c48a1e45f_48 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_bc7c48a1e45f_48 19999999, check_bc7c48a1e45f_48 20000000, check_bc7c48a1e45f_48 50000000, check_bc7c48a1e45f_48 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文
第六十二条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_c455b91e5b79_62 := reached 20250901
theorem rule_c455b91e5b79_62 (d : Nat) (h : check_c455b91e5b79_62 d) (later : Nat) (le : d ≤ later) :
    check_c455b91e5b79_62 later := reached_later h le
example : ¬ check_c455b91e5b79_62 20250831 ∧ check_c455b91e5b79_62 20250901 := by
  unfold check_c455b91e5b79_62 reached
  decide

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文
第三十四条　违反本条例，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
(一)擅自改变供销合作社及所属单位的隶属关系，或者侵占、平调、挪用供销合作社资产的；
(二)侵犯供销合作社经营自主权，对供销合作社进行摊派以及对拒绝摊派的单位及其人员打击报复的；
(三)玩忽职守、滥用职权，使供销合作社合法权益遭受损害或者蒙受经济损失的；
(四)其他侵犯供销合作社合法权益的行为。
任一情形 · 「违反本条例，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_8cb4a4378733_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8cb4a4378733_34 (x1 x2 x3 x4 : Bool) :
    check_8cb4a4378733_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8cb4a4378733_34, and_assoc]
example : (check_8cb4a4378733_34 false false false false, check_8cb4a4378733_34 false false false true, check_8cb4a4378733_34 true false false false) =
    (false, true, true) := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第七条　保健用品生产企业申请保健用品卫生许可证，应当具备下列条件，并向所在地市、州人民政府卫生行政部门申请生产现场审查：
（一）生产厂房建在清洁区域内，与有毒、有害场所保持符合卫生要求的间距；
（二）生产车间内天花板、墙壁、地面采用光洁建筑材料，采光或者照明良好，具有防止和消除鼠害以及其他有害昆虫孳生条件的设施和措施；
（三）生产车间内待加工的保健产品、原料、成品不得交叉污染，避免成品接触不洁物、有毒物；
（四）设有与产品品种、数量相适应的保健用品原料处理、加工、包装、储存等场所；
（五）具有适合产品生产特点的生产设备或者设施；
（六）具有合理的设备布局和工艺流程；
（七）具有健全的卫生管理制度。
市、州人民政府卫生行政部门接到申请后，应当在十五日内到保健用品生产企业生产现场进行审查，对符合条件的，出具审查合格意见；对不符合条件的，出具审查不合格意见并书面说明理由。
日数余量 · 「十五日内」
-/
def check_a61d605622df_7 := remaining .day 15
theorem rule_a61d605622df_7 (used : Nat) :
    (∃ r : Int, check_a61d605622df_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a61d605622df_7 .day 14, check_a61d605622df_7 .day 15, check_a61d605622df_7 .day 16, check_a61d605622df_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第九条　省人民政府卫生行政部门应当在收到保健用品卫生许可证申请后，在五日内对申请资料的完整性进行审查，并出具受理或者不受理通知书。
省人民政府卫生行政部门受理申请后，应当在二十日内作出决定。对符合许可条件的，颁发保健用品卫生许可证；不符合许可条件的，作出不予许可的决定并书面说明理由。
日数余量 · 「二十日内」
-/
def check_a61d605622df_9 := remaining .day 20
theorem rule_a61d605622df_9 (used : Nat) :
    (∃ r : Int, check_a61d605622df_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a61d605622df_9 .day 19, check_a61d605622df_9 .day 20, check_a61d605622df_9 .day 21, check_a61d605622df_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第二十八条　未取得保健用品卫生许可证生产保健用品的，由县级以上人民政府卫生行政部门责令停止生产，没收违法生产的产品，处一万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a61d605622df_28 := inBand 1000000 5000000
theorem rule_a61d605622df_28 (fen : Nat) :
    check_a61d605622df_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a61d605622df_28 999999, check_a61d605622df_28 1000000, check_a61d605622df_28 5000000, check_a61d605622df_28 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第二十九条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由县级以上人民政府卫生行政部门责令停止生产，没收违法生产的产品，处一万元以上三万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销保健用品卫生许可证：
（一）转让、涂改、倒卖、出租、出借保健用品卫生许可证；
（二）擅自变更保健产品名称、原料、生产工艺、使用方法、质量标准、生产场地、包装、标签和使用说明书以及卫生许可证记载的其他内容的；
（三）保健用品生产企业将未经检验的保健用品原料或者检验不合格的原料投入生产的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a61d605622df_29 := inBand 1000000 3000000
theorem rule_a61d605622df_29 (fen : Nat) :
    check_a61d605622df_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a61d605622df_29 999999, check_a61d605622df_29 1000000, check_a61d605622df_29 3000000, check_a61d605622df_29 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第三十一条　违反本条例第二十条第一款、第二十一条规定的，由省人民政府卫生行政部门给予警告，责令限期改正；逾期不改的，责令停止销售，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a61d605622df_31 := inBand 500000 1000000
theorem rule_a61d605622df_31 (fen : Nat) :
    check_a61d605622df_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a61d605622df_31 499999, check_a61d605622df_31 500000, check_a61d605622df_31 1000000, check_a61d605622df_31 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第三十三条　县级以上人民政府卫生行政部门和其他国家机关的工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）未履行保健用品卫生监督、检查等职责的；
（二）未依法受理、颁发保健用品卫生许可证的；
（三）对不符合法定许可条件的事项予以许可的；
（四）接到咨询、投诉、举报或者发现违法行为不依法予以答复、核实、处理、查处的；
（五）泄露申报企业商业秘密的；
（六）未履行其他法定职责的。
任一情形 · 「县级以上人民政府卫生行政部门和其他国家机关的工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_a61d605622df_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a61d605622df_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a61d605622df_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a61d605622df_33, and_assoc]
example : (check_a61d605622df_33 false false false false false false, check_a61d605622df_33 false false false false false true, check_a61d605622df_33 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文
第十五条　下列信息，除国家另有规定的外，有关国家机关应当在该信息形成或者变更后7日内，在政府公众信息网上发布，供单位和个人无偿查询：
（一）法规、规章和其他规范性文件；
（二）国家机关的机构设置、职能和职责；
（三）行政许可的事项、依据、条件、需要申请人注意的事项、数量、程序、期限、实施主体和结果；
（四）收费项目、标准和依据；
（五）依法应当公开的其他政务信息。
日数余量 · 「7日内」
-/
def check_ad01ba2e01b0_15 := remaining .day 7
theorem rule_ad01ba2e01b0_15 (used : Nat) :
    (∃ r : Int, check_ad01ba2e01b0_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ad01ba2e01b0_15 .day 6, check_ad01ba2e01b0_15 .day 7, check_ad01ba2e01b0_15 .day 8, check_ad01ba2e01b0_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文
第四十三条　违反本条例第三十七条规定，没有同时进行安全系统的方案设计和建设，或者建设信息安全工程和政府投资的信息化工程未经信息系统安全测评或者测评不合格即投入使用的，责令限期改正；情节严重的，处以3000元以上3万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_ad01ba2e01b0_43 := inBand 300000 3000000
theorem rule_ad01ba2e01b0_43 (fen : Nat) :
    check_ad01ba2e01b0_43 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_ad01ba2e01b0_43 299999, check_ad01ba2e01b0_43 300000, check_ad01ba2e01b0_43 3000000, check_ad01ba2e01b0_43 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文
第四十四条　违反本条例第三十八条规定，未制定信息网络与信息系统安全事件应急预案，或者对信息网络与信息系统安全事故情况隐瞒不报、谎报或者拖延不报的，责令限期改正；情节严重的，处以2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_ad01ba2e01b0_44 := inBand 200000 2000000
theorem rule_ad01ba2e01b0_44 (fen : Nat) :
    check_ad01ba2e01b0_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ad01ba2e01b0_44 199999, check_ad01ba2e01b0_44 200000, check_ad01ba2e01b0_44 2000000, check_ad01ba2e01b0_44 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文
第三十八条　禁止实施下列行为：
（一）侵占、哄抢、破坏、盗窃信息基础设施；
（二）侵入、非法控制信息基础设施，非法获取信息基础设施数据；
（三）接入信息基础设施盗取用电；
（四）擅自拆除、迁移信息基础设施；
（五）出售、收购无合法来源证明的天线、光（电）缆、变压器等信息基础设施的设备；
（六）在信息基础设施安全保护范围内烧荒、爆破等；
（七）在信息基础设施安全保护范围内挖沙、取土、堆土、钻探、挖沟，设置化粪池、牲畜圈、沼气池，种植植物、放置易燃易爆物品、倾倒废弃物等；
（八）在信息基础设施上擅自搭挂电力管线以及其他附着物；
（九）挪动、损坏或者涂改警示标识；
（十）其他危害信息基础设施安全的行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_ab2b47c563df_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ab2b47c563df_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ab2b47c563df_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ab2b47c563df_38, and_assoc]
example : (check_ab2b47c563df_38 false false false false false false false false false false, check_ab2b47c563df_38 false false false false false false false false false true, check_ab2b47c563df_38 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文
第四十三条　违反本条例第十七条第三款、第十八条第二款规定的，由通信主管部门责令限期改正；逾期不改正的，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_ab2b47c563df_43 := inBand 1000000 5000000
theorem rule_ab2b47c563df_43 (fen : Nat) :
    check_ab2b47c563df_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ab2b47c563df_43 999999, check_ab2b47c563df_43 1000000, check_ab2b47c563df_43 5000000, check_ab2b47c563df_43 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文
第四十五条　违反本条例第三十八条第四项规定的，由信息基础设施主管部门依据职权责令改正，处以1万元以上10万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十八条第六项规定的，由信息基础设施主管部门依据职权责令改正，对个人处以1000元以上1万元以下罚款，对单位处以2万元以上10万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十八条第七项、第八项、第九项规定的，由信息基础设施主管部门依据职权责令改正，给予警告，并对个人可处以200元以上2000元以下罚款，对单位可处以2000元以上2万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_ab2b47c563df_45 := inBand 1000000 10000000
theorem rule_ab2b47c563df_45 (fen : Nat) :
    check_ab2b47c563df_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ab2b47c563df_45 999999, check_ab2b47c563df_45 1000000, check_ab2b47c563df_45 10000000, check_ab2b47c563df_45 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文
第四十八条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_ab2b47c563df_48 := reached 20230301
theorem rule_ab2b47c563df_48 (d : Nat) (h : check_ab2b47c563df_48 d) (later : Nat) (le : d ≤ later) :
    check_ab2b47c563df_48 later := reached_later h le
example : ¬ check_ab2b47c563df_48 20230228 ∧ check_ab2b47c563df_48 20230301 := by
  unfold check_ab2b47c563df_48 reached
  decide

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文
第四十条　违反本条例规定，有下列行为之一的，由县级新闻出版主管部门或者全民阅读设施主管部门责令限期改正，造成经济损失的，依法予以赔偿：
（一）擅自拆除全民阅读设施的；
（二）改变全民阅读设施功能、用途的；
（三）侵占、损毁全民阅读设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级新闻出版主管部门或者全民阅读设施主管部门责令限期改正，造成经济损失的，依法予以赔偿：」
-/
def check_7fc973665ef2_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7fc973665ef2_40 (x1 x2 x3 : Bool) :
    check_7fc973665ef2_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7fc973665ef2_40, and_assoc]
example : (check_7fc973665ef2_40 false false false, check_7fc973665ef2_40 false false true, check_7fc973665ef2_40 true false false) =
    (false, true, true) := by decide

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文
第四十一条　县级以上新闻出版主管部门或者其他有关部门工作人员有下列行为之一，尚不构成犯罪的，依法给予处分：
（一）侵占、挪用全民阅读促进工作经费或者全民阅读资产的；
（二）开展全民阅读促进工作时滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「县级以上新闻出版主管部门或者其他有关部门工作人员有下列行为之一，尚不构成犯罪的，依法给予处分：」
-/
def check_7fc973665ef2_41 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7fc973665ef2_41 (x1 x2 : Bool) :
    check_7fc973665ef2_41 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7fc973665ef2_41]
example : (check_7fc973665ef2_41 false false, check_7fc973665ef2_41 false true, check_7fc973665ef2_41 true false) =
    (false, true, true) := by decide

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文
第四十四条　本条例自2019年8月1日起施行。
施行日 · 「本条例自2019年8月1日起施行。」
-/
def check_7fc973665ef2_44 := reached 20190801
theorem rule_7fc973665ef2_44 (d : Nat) (h : check_7fc973665ef2_44 d) (later : Nat) (le : d ≤ later) :
    check_7fc973665ef2_44 later := reached_later h le
example : ¬ check_7fc973665ef2_44 20190731 ∧ check_7fc973665ef2_44 20190801 := by
  unfold check_7fc973665ef2_44 reached
  decide

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文
第十六条　设立公共图书馆应当具备下列条件：
（一）章程；
（二）固定的馆址；
（三）符合国家标准的馆舍面积，与其功能相适应的阅览座席、文献信息和设施设备；
（四）与其功能、馆藏规模、服务对象等相适应的工作人员；
（五）必要的办馆资金和稳定的运行经费来源；
（六）安全保障设施、制度及应急预案。
全部条件 · 「设立公共图书馆应当具备下列条件：」
-/
def check_3b1abaed1961_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_3b1abaed1961_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3b1abaed1961_16 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_3b1abaed1961_16, and_assoc]
example : (check_3b1abaed1961_16 true true true true true true, check_3b1abaed1961_16 true true true true true false, check_3b1abaed1961_16 false true true true true true) =
    (true, false, false) := by decide

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文
第五十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_3b1abaed1961_53 := reached 20210101
theorem rule_3b1abaed1961_53 (d : Nat) (h : check_3b1abaed1961_53 d) (later : Nat) (le : d ≤ later) :
    check_3b1abaed1961_53 later := reached_later h le
example : ¬ check_3b1abaed1961_53 20201231 ∧ check_3b1abaed1961_53 20210101 := by
  unfold check_3b1abaed1961_53 reached
  decide

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文
第五十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_9e8339ab0789_58 := reached 20200901
theorem rule_9e8339ab0789_58 (d : Nat) (h : check_9e8339ab0789_58 d) (later : Nat) (le : d ≤ later) :
    check_9e8339ab0789_58 later := reached_later h le
example : ¬ check_9e8339ab0789_58 20200831 ∧ check_9e8339ab0789_58 20200901 := by
  unfold check_9e8339ab0789_58 reached
  decide

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文
第二十二条　有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚或者涉嫌犯罪尚未结案的；
（二）受过司法拘留、行政拘留的；
（三）因卖淫、嫖娼、赌博、吸毒等受过治安管理处罚的；
（四）被开除公职、开除军籍，因严重违纪违规被辞退或者解聘的；
（五）被依法列为失信联合惩戒对象的；
（六）法律、法规和国家有关规定不得从事警务辅助工作的其他情形。
任一情形 · 「有下列情形之一的，不得招聘为辅警：」
-/
def check_0eed7c43ff5b_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0eed7c43ff5b_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0eed7c43ff5b_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0eed7c43ff5b_22, and_assoc]
example : (check_0eed7c43ff5b_22 false false false false false false, check_0eed7c43ff5b_22 false false false false false true, check_0eed7c43ff5b_22 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文
第三十七条　辅警有下列情形之一的，公安机关应当依法解除劳动合同：
（一）在试用期间被证明不符合聘用条件的；
（二）故意隐瞒禁止聘用情形或者提供虚假资格审查材料的；
（三）不能胜任工作，经培训或者调整岗位后仍不能胜任工作的，或者拒不服从其他安排的；
（四）严重违反公安机关纪律要求或者管理规章制度的；
（五）严重失职，徇私舞弊，造成重大损害或者不良影响的；
（六）被依法追究刑事责任的；
（七）法律、法规、国家有关规定和劳动合同约定解除合同的其他情形。
任一情形 · 「辅警有下列情形之一的，公安机关应当依法解除劳动合同：」
-/
def check_0eed7c43ff5b_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0eed7c43ff5b_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0eed7c43ff5b_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0eed7c43ff5b_37, and_assoc]
example : (check_0eed7c43ff5b_37 false false false false false false false, check_0eed7c43ff5b_37 false false false false false false true, check_0eed7c43ff5b_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文
第五十一条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_0eed7c43ff5b_51 := reached 20230101
theorem rule_0eed7c43ff5b_51 (d : Nat) (h : check_0eed7c43ff5b_51 d) (later : Nat) (le : d ≤ later) :
    check_0eed7c43ff5b_51 later := reached_later h le
example : ¬ check_0eed7c43ff5b_51 20221231 ∧ check_0eed7c43ff5b_51 20230101 := by
  unfold check_0eed7c43ff5b_51 reached
  decide

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文
第二十四条　公证机构对事实清楚、证据充分、符合法律规定的事项，应当在受理后10日内作成公证书发给申请人；需要调查核实的，办理期限可以延长到30日；复杂疑难的公证事项或者需要委托调查的公证事项，经公证机构负责人批准，可以适当延长，但最长不得超过6个月。因不可抗力事件致使公证机构无法工作的期间，不计入上述期限。
对不真实、不合法的事项，公证机构应当作出拒绝公证的决定，并通知当事人。
日数余量 · 「10日内」
-/
def check_a9b8c7ab3dbf_24 := remaining .day 10
theorem rule_a9b8c7ab3dbf_24 (used : Nat) :
    (∃ r : Int, check_a9b8c7ab3dbf_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a9b8c7ab3dbf_24 .day 9, check_a9b8c7ab3dbf_24 .day 10, check_a9b8c7ab3dbf_24 .day 11, check_a9b8c7ab3dbf_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文
第二十六条　公证机构在出具公证书之前，遇有下列情形之一的，应当终止办理：
（一）因当事人原因致使在6个月内不能办结的；
（二）公证书生效前当事人撤回申请的；
（三）因当事人死亡，法人和其他组织终止不能继续办理或者继续办理已无意义的。
任一情形 · 「公证机构在出具公证书之前，遇有下列情形之一的，应当终止办理：」
-/
def check_a9b8c7ab3dbf_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a9b8c7ab3dbf_26 (x1 x2 x3 : Bool) :
    check_a9b8c7ab3dbf_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a9b8c7ab3dbf_26, and_assoc]
example : (check_a9b8c7ab3dbf_26 false false false, check_a9b8c7ab3dbf_26 false false true, check_a9b8c7ab3dbf_26 true false false) =
    (false, true, true) := by decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文
第二十八条　在公路、公路用地范围内以及对公路附属设施，禁止实施下列行为：
（一）在公路、公路用地范围内摆摊设点、堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采空作业、焚烧物品、利用公路边沟排放污物或者进行其他损坏、污染公路和影响公路畅通的行为；
（二）将公路作为检验车辆制动性能的试车场地；
（三）利用公路桥梁进行牵拉、吊装等危及公路桥梁安全的施工作业；
（四）利用公路桥梁（含桥下空间）、公路隧道、涵洞堆放物品，搭建设施以及铺设高压电线和输送易燃易爆或者其他有毒有害气体、液体的管道；
（五）损坏、擅自移动、涂改、遮挡公路附属设施或者利用公路附属设施架设管道、悬挂物品；
（六）在公路路肩边缘之外填土影响公路排水；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在公路、公路用地范围内以及对公路附属设施，禁止实施下列行为：」
-/
def check_fe13ece2359a_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fe13ece2359a_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fe13ece2359a_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fe13ece2359a_28, and_assoc]
example : (check_fe13ece2359a_28 false false false false false false false, check_fe13ece2359a_28 false false false false false false true, check_fe13ece2359a_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文
第七十九条　县级人民政府民政部门对已经备案的养老机构，应当自备案之日起20个工作日内进行现场检查，并核实备案信息；对未备案的养老机构，服务场所所在地的县级人民政府民政部门应当自发现其收住老年人之日起20个工作日内进行现场检查，并督促及时备案。
县级人民政府民政部门应当每年对养老机构服务安全和质量进行不少于1次的现场检查。
工作日数余量 · 「自备案之日起20个工作日内」
-/
def check_452161a4cf5b_79 := remaining .workday 20
theorem rule_452161a4cf5b_79 (used : Nat) :
    (∃ r : Int, check_452161a4cf5b_79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_452161a4cf5b_79 .workday 19, check_452161a4cf5b_79 .workday 20, check_452161a4cf5b_79 .workday 21, check_452161a4cf5b_79 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文
第八十五条　违反本条例规定，居家社区养老服务组织未按照规定标准提供居家社区养老服务的，由县级以上人民政府民政部门责令限期改正；逾期不改正的，处以1000元以上5000元以下罚款；情节严重的，处以5000元以上1万元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_452161a4cf5b_85 := inBand 100000 500000
theorem rule_452161a4cf5b_85 (fen : Nat) :
    check_452161a4cf5b_85 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_452161a4cf5b_85 99999, check_452161a4cf5b_85 100000, check_452161a4cf5b_85 500000, check_452161a4cf5b_85 500001) =
    (false, true, true, false) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文
第八十六条　违反本条例规定，养老机构有下列行为之一的，由县级以上人民政府民政部门责令限期改正，给予警告；情节严重的，处以1万元以上3万元以下罚款；可能危及人身健康和生命财产安全的，责令停业整顿，并处以3万元以上10万元以下罚款：
（一）未与老年人或者其代理人签订养老服务合同的；
（二）未按照国家和省规定的技术标准和规范开展服务的；
（三）暂停、终止养老服务时未妥善安置入住老年人的；
（四）有歧视、侮辱、虐待、遗弃老年人或者其他侵犯老年人合法权益行为的。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_452161a4cf5b_86 := inBand 1000000 3000000
theorem rule_452161a4cf5b_86 (fen : Nat) :
    check_452161a4cf5b_86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_452161a4cf5b_86 999999, check_452161a4cf5b_86 1000000, check_452161a4cf5b_86 3000000, check_452161a4cf5b_86 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文
第九十条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_452161a4cf5b_90 := reached 20211001
theorem rule_452161a4cf5b_90 (d : Nat) (h : check_452161a4cf5b_90 d) (later : Nat) (le : d ≤ later) :
    check_452161a4cf5b_90 later := reached_later h le
example : ¬ check_452161a4cf5b_90 20210930 ∧ check_452161a4cf5b_90 20211001 := by
  unfold check_452161a4cf5b_90 reached
  decide

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文
第二十九条　违反本条例第十九条规定的，由县级以上人民政府农业机械化主管部门处以二百元以上一千元以下罚款，并将农业机械依法报废。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ab3ae86e2ad9_29 := inBand 20000 100000
theorem rule_ab3ae86e2ad9_29 (fen : Nat) :
    check_ab3ae86e2ad9_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ab3ae86e2ad9_29 19999, check_ab3ae86e2ad9_29 20000, check_ab3ae86e2ad9_29 100000, check_ab3ae86e2ad9_29 100001) =
    (false, true, true, false) := by decide

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文
第三十条　违反本条例第二十一条规定的，由县级以上人民政府农业机械化主管部门责令改正；拒不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_ab3ae86e2ad9_30 := inBand 500000 1000000
theorem rule_ab3ae86e2ad9_30 (fen : Nat) :
    check_ab3ae86e2ad9_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ab3ae86e2ad9_30 499999, check_ab3ae86e2ad9_30 500000, check_ab3ae86e2ad9_30 1000000, check_ab3ae86e2ad9_30 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文
第二十二条　农产品生产中禁止下列行为：
（一）使用国家禁止使用的农业投入品；
（二）超范围使用国家限制使用的农业投入品；
（三）将人用药品用于动物；
（四）使用农药捕捞、捕猎；
（五）收获、捕捞、屠宰未达到安全间隔期、休药期的农产品；
（六）在禁止生产区生产禁止生产种类的农产品；
（七）法律、法规禁止的其他行为。
禁止行为 · 「农产品生产中禁止下列行为：」
-/
def check_3e277fbdb6ae_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3e277fbdb6ae_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3e277fbdb6ae_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3e277fbdb6ae_22, and_assoc]
example : (check_3e277fbdb6ae_22 false false false false false false false, check_3e277fbdb6ae_22 false false false false false false true, check_3e277fbdb6ae_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文
第二十五条　有下列情形之一的农产品，不得销售：
（一）含有国家禁止使用的农药、兽药或者其他化学物质的；
（二）农药、兽药等化学物质残留或者含有的重金属等有毒有害物质不符合农产品质量安全标准的；
（三）含有的致病性寄生虫、微生物或者生物毒素不符合农产品质量安全标准的；
（四）使用的保鲜剂、防腐剂、添加剂等材料不符合国家有关强制性技术规范的；
（五）其他不符合农产品质量安全标准的。
任一情形 · 「有下列情形之一的农产品，不得销售：」
-/
def check_3e277fbdb6ae_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3e277fbdb6ae_25 (x1 x2 x3 x4 x5 : Bool) :
    check_3e277fbdb6ae_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3e277fbdb6ae_25, and_assoc]
example : (check_3e277fbdb6ae_25 false false false false false, check_3e277fbdb6ae_25 false false false false true, check_3e277fbdb6ae_25 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文
第三十三条　违反本条例第十八条规定，农业投入品经营者未建立或者伪造农业投入品经营档案的，由县级以上人民政府农业行政主管部门责令限期改正；逾期不改的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3e277fbdb6ae_33 := inBand 50000 200000
theorem rule_3e277fbdb6ae_33 (fen : Nat) :
    check_3e277fbdb6ae_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3e277fbdb6ae_33 49999, check_3e277fbdb6ae_33 50000, check_3e277fbdb6ae_33 200000, check_3e277fbdb6ae_33 200001) =
    (false, true, true, false) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第十一条　农作物种质资源圃、种质资源保护区、种质资源保护地内禁止下列行为：
（一）未经批准采集、采伐天然种质资源；
（二）倾倒、堆置垃圾或者其他有毒有害废弃物，排放废气污水；
（三）擅自露天采矿、挖砂、取土；
（四）开垦、放牧、烧荒；
（五）其他破坏农作物种质资源及其环境的行为。
禁止行为 · 「农作物种质资源圃、种质资源保护区、种质资源保护地内禁止下列行为：」
-/
def check_b2202d0dd9e2_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b2202d0dd9e2_11 (x1 x2 x3 x4 x5 : Bool) :
    check_b2202d0dd9e2_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b2202d0dd9e2_11, and_assoc]
example : (check_b2202d0dd9e2_11 false false false false false, check_b2202d0dd9e2_11 false false false false true, check_b2202d0dd9e2_11 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第十六条　在本省审定通过的主要农作物品种有下列情形之一的，经省农作物品种审定委员会审核同意撤销审定，由省人民政府农业农村主管部门发布公告，停止推广、销售：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）未按照要求提供品种标准样品或者标准样品不真实的；
（四）以欺骗、伪造试验数据等不正当方式通过审定的；
（五）其他依法应当撤销审定的情形。
任一情形 · 「在本省审定通过的主要农作物品种有下列情形之一的，经省农作物品种审定委员会审核同意撤销审定，由省人民政府农业农村主管部门发布公告，停止推广、销售：」
-/
def check_b2202d0dd9e2_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b2202d0dd9e2_16 (x1 x2 x3 x4 x5 : Bool) :
    check_b2202d0dd9e2_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b2202d0dd9e2_16, and_assoc]
example : (check_b2202d0dd9e2_16 false false false false false, check_b2202d0dd9e2_16 false false false false true, check_b2202d0dd9e2_16 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第十八条　在本省引种备案的主要农作物品种有下列情形之一，经省农作物品种审定委员会审核不宜推广种植的，由省人民政府农业农村主管部门发布公告并禁止销售：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）与标准样品不符的；
（四）以欺骗、伪造试验数据等不正当方式备案的；
（五）被原品种审定机构撤销审定的；
（六）其他依法不宜推广种植的情形。
任一情形 · 「在本省引种备案的主要农作物品种有下列情形之一，经省农作物品种审定委员会审核不宜推广种植的，由省人民政府农业农村主管部门发布公告并禁止销售：」
-/
def check_b2202d0dd9e2_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b2202d0dd9e2_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b2202d0dd9e2_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b2202d0dd9e2_18, and_assoc]
example : (check_b2202d0dd9e2_18 false false false false false false, check_b2202d0dd9e2_18 false false false false false true, check_b2202d0dd9e2_18 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第二十二条　任何单位和个人不得有下列行为：
（一）未取得农作物种子生产经营许可证生产经营种子；
（二）以欺骗、贿赂等不正当手段取得农作物种子生产经营许可证；
（三）未按照农作物种子生产经营许可证的规定生产经营种子；
（四）伪造、变造、买卖、租借农作物种子生产经营许可证。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_b2202d0dd9e2_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b2202d0dd9e2_22 (x1 x2 x3 x4 : Bool) :
    check_b2202d0dd9e2_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b2202d0dd9e2_22, and_assoc]
example : (check_b2202d0dd9e2_22 false false false false, check_b2202d0dd9e2_22 false false false true, check_b2202d0dd9e2_22 true false false false) =
    (false, true, true) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第二十八条　任何单位和个人进入种子生产基地从事农业生产，应当服从基地规划布局，不得有下列行为：
（一）侵占、破坏基地或者随意改变基地用途；
（二）种植影响基地制种的其他同类农作物；
（三）从事检疫性有害生物接种试验；
（四）开展其他对基地生产有害的活动。
禁止行为 · 「任何单位和个人进入种子生产基地从事农业生产，应当服从基地规划布局，不得有下列行为：」
-/
def check_b2202d0dd9e2_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b2202d0dd9e2_28 (x1 x2 x3 x4 : Bool) :
    check_b2202d0dd9e2_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b2202d0dd9e2_28, and_assoc]
example : (check_b2202d0dd9e2_28 false false false false, check_b2202d0dd9e2_28 false false false true, check_b2202d0dd9e2_28 true false false false) =
    (false, true, true) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第三十条　有下列情形之一的主要农作物品种，不得推广、销售：
（一）应当审定的农作物品种未经审定的；
（二）通过审定或者引种备案的主要农作物品种不在适宜种植区域内的；
（三）经省级以上人民政府农业农村主管部门公告撤销审定的；
（四）其他依法不得推广、销售的。
任一情形 · 「有下列情形之一的主要农作物品种，不得推广、销售：」
-/
def check_b2202d0dd9e2_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b2202d0dd9e2_30 (x1 x2 x3 x4 : Bool) :
    check_b2202d0dd9e2_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b2202d0dd9e2_30, and_assoc]
example : (check_b2202d0dd9e2_30 false false false false, check_b2202d0dd9e2_30 false false false true, check_b2202d0dd9e2_30 true false false false) =
    (false, true, true) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第五十五条　违反本条例第八条第一款、第二款规定，侵占、破坏农作物种质资源，擅自采集或者采伐国家和省重点保护的天然种质资源的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收种质资源和违法所得，并处以五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b2202d0dd9e2_55 := inBand 500000 5000000
theorem rule_b2202d0dd9e2_55 (fen : Nat) :
    check_b2202d0dd9e2_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b2202d0dd9e2_55 499999, check_b2202d0dd9e2_55 500000, check_b2202d0dd9e2_55 5000000, check_b2202d0dd9e2_55 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第五十七条　违反本条例第十一条第一项、第四项规定，在农作物种质资源保护圃、种质资源保护区、种质资源保护地内未经批准采集、采伐农作物天然种质资源，或者进行开垦、放牧、烧荒等活动的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收种质资源和违法所得，并处以五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十一条第二项规定，在农作物种质资源保护圃、种质资源保护区、种质资源保护地内倾倒、堆置垃圾或者其他有毒有害废弃物、排放废气污水的，由县级以上生态环境主管部门依照有关环境保护法律、法规的规定处罚；造成损害的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b2202d0dd9e2_57 := inBand 500000 5000000
theorem rule_b2202d0dd9e2_57 (fen : Nat) :
    check_b2202d0dd9e2_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b2202d0dd9e2_57 499999, check_b2202d0dd9e2_57 500000, check_b2202d0dd9e2_57 5000000, check_b2202d0dd9e2_57 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第五十八条　违反本条例第十八条规定，销售经省人民政府农业农村主管部门公告不宜推广种植的农作物品种，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得和种子，并处以二万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_b2202d0dd9e2_58 := inBand 2000000 20000000
theorem rule_b2202d0dd9e2_58 (fen : Nat) :
    check_b2202d0dd9e2_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b2202d0dd9e2_58 1999999, check_b2202d0dd9e2_58 2000000, check_b2202d0dd9e2_58 20000000, check_b2202d0dd9e2_58 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第六十条　违反本条例第二十二条规定，未依法办理或者违法取得、使用种子生产经营许可证的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得和种子；违法生产经营的货值金额不足一万元的，并处以三千元以上三万元以下罚款；货值金额一万元以上的，并处以货值金额三倍以上五倍以下罚款；情节严重的，吊销种子生产经营许可证。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_b2202d0dd9e2_60 := inBand 300000 3000000
theorem rule_b2202d0dd9e2_60 (fen : Nat) :
    check_b2202d0dd9e2_60 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_b2202d0dd9e2_60 299999, check_b2202d0dd9e2_60 300000, check_b2202d0dd9e2_60 3000000, check_b2202d0dd9e2_60 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第六十一条　违反本条例第二十三条、第二十四条、第二十六条规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正，处以二千元以上二万元以下罚款：
（一）种子生产经营者在异地设立分支机构、专门经营不再分装的包装种子或者受委托生产、代销种子，未按照规定备案的；
（二）未按照规定建立、保存种子生产经营档案的；
（三）销售的种子没有使用说明或者标签内容不符合规定的。
任一情形 · 「违反本条例第二十三条、第二十四条、第二十六条规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正，处以二千元以上二万元以下罚款：」
-/
def check_b2202d0dd9e2_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b2202d0dd9e2_61 (x1 x2 x3 : Bool) :
    check_b2202d0dd9e2_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b2202d0dd9e2_61, and_assoc]
example : (check_b2202d0dd9e2_61 false false false, check_b2202d0dd9e2_61 false false true, check_b2202d0dd9e2_61 true false false) =
    (false, true, true) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第六十二条　违反本条例第二十五条规定，有下列情形之一的，由县级人民政府农业农村主管部门责令改正，没收违法所得，并可处以五百元以上二千元以下罚款：
（一）未向购种者出示备案证明销售种子的；
（二）未向购种者出具有效凭证的；
（三）未建立种子经营台账的；
（四）再委托其他单位和个人代销种子的；
（五）对不再分装的种子拆包销售的。
任一情形 · 「违反本条例第二十五条规定，有下列情形之一的，由县级人民政府农业农村主管部门责令改正，没收违法所得，并可处以五百元以上二千元以下罚款：」
-/
def check_b2202d0dd9e2_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b2202d0dd9e2_62 (x1 x2 x3 x4 x5 : Bool) :
    check_b2202d0dd9e2_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b2202d0dd9e2_62, and_assoc]
example : (check_b2202d0dd9e2_62 false false false false false, check_b2202d0dd9e2_62 false false false false true, check_b2202d0dd9e2_62 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第六十四条　违反本条例第三十条第二项规定，对通过审定但不在适宜种植区域内的农作物品种进行推广、销售的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得和种子，并处以二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_b2202d0dd9e2_64 := inBand 2000000 20000000
theorem rule_b2202d0dd9e2_64 (fen : Nat) :
    check_b2202d0dd9e2_64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b2202d0dd9e2_64 1999999, check_b2202d0dd9e2_64 2000000, check_b2202d0dd9e2_64 20000000, check_b2202d0dd9e2_64 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第十七条　集中式供水工程的供水设施实行分段负责建设和管护。结算水表应当按照一户一表安装，并根据需要采取防寒抗冻措施。
供水单位负责取水口至用水户结算水表含结算水表的供水设施建设和管护。用水户负责结算水表至水龙头的供水设施建设和管护。
结算水表因自然因素损坏的，用水户应当及时通知供水单位，供水单位应当自收到通知之日起三日内免费维修或者更换。
日数余量 · 「自收到通知之日起三日内」
-/
def check_3d1bfafba0a0_17 := remaining .day 3
theorem rule_3d1bfafba0a0_17 (used : Nat) :
    (∃ r : Int, check_3d1bfafba0a0_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3d1bfafba0a0_17 .day 2, check_3d1bfafba0a0_17 .day 3, check_3d1bfafba0a0_17 .day 4, check_3d1bfafba0a0_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第三十二条　任何单位和个人不得有下列行为：
（一）故意损坏结算水表；
（二）擅自改变用水用途或者擅自向其他单位和个人转供用水；
（三）盗取供用水；
（四）擅自改装、拆除或者迁移供水设施，擅自在公共供水管道或者设施上安装取用水设备；
（五）破坏供水设施；
（六）阻挠或者干扰供水设施抢修工作；
（七）擅自将自建设施供水管网系统与农村供水管网系统连接；
（八）将产生有毒有害物质的设施与农村供水管网系统连接；
（九）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_3d1bfafba0a0_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_3d1bfafba0a0_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_3d1bfafba0a0_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_3d1bfafba0a0_32, and_assoc]
example : (check_3d1bfafba0a0_32 false false false false false false false false false, check_3d1bfafba0a0_32 false false false false false false false false true, check_3d1bfafba0a0_32 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第三十九条　供水单位违反本条例第三十一条第四项、第六项规定的，由县级以上人民政府水行政主管部门责令限期改正，逾期未改正的，可处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3d1bfafba0a0_39 := inBand 100000 500000
theorem rule_3d1bfafba0a0_39 (fen : Nat) :
    check_3d1bfafba0a0_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3d1bfafba0a0_39 99999, check_3d1bfafba0a0_39 100000, check_3d1bfafba0a0_39 500000, check_3d1bfafba0a0_39 500001) =
    (false, true, true, false) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第四十条　违反本条例第三十二条规定的，由县级人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取补交水费等补救措施，并按照以下规定处罚：
（一）违反第二项规定的，处以五百元以上五千元以下罚款；
（二）违反第四项、第六项、第七项规定的，处以二千元以上二万元以下罚款；
（三）违反第八项规定的，处以一万元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3d1bfafba0a0_40 := inBand 50000 500000
theorem rule_3d1bfafba0a0_40 (fen : Nat) :
    check_3d1bfafba0a0_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3d1bfafba0a0_40 49999, check_3d1bfafba0a0_40 50000, check_3d1bfafba0a0_40 500000, check_3d1bfafba0a0_40 500001) =
    (false, true, true, false) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第四十四条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_3d1bfafba0a0_44 := reached 20240701
theorem rule_3d1bfafba0a0_44 (d : Nat) (h : check_3d1bfafba0a0_44 d) (later : Nat) (le : d ≤ later) :
    check_3d1bfafba0a0_44 later := reached_later h le
example : ¬ check_3d1bfafba0a0_44 20240630 ∧ check_3d1bfafba0a0_44 20240701 := by
  unfold check_3d1bfafba0a0_44 reached
  decide

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文
第七条　集体资产应当依法进行登记，登记前应当明晰产权。
集体经济组织的资产所有权的取得、变更、消除，应当在取得、变更、消除之日起30日内进行登记。属于村、组的集体资产，应当向乡、镇人民政府申请登记并报县级人民政府农业行政部门备案；属于乡、镇的集体资产，应当向县级人民政府农业行政部门申请登记。
日数余量 · 「30日内」
-/
def check_32375b969118_7 := remaining .day 30
theorem rule_32375b969118_7 (used : Nat) :
    (∃ r : Int, check_32375b969118_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_32375b969118_7 .day 29, check_32375b969118_7 .day 30, check_32375b969118_7 .day 31, check_32375b969118_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第三十三条　违反本条例第十五条第一款规定，未对场地、设施设备以及交通工具进行清洗、消毒的，由县级以上人民政府农业农村主管部门、市场监督管理部门依据各自职责责令限期改正，可处以200元以上1000元以下罚款；逾期不改正的，处以1000元以上5000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_77cfc6987009_33 := inBand 20000 100000
theorem rule_77cfc6987009_33 (fen : Nat) :
    check_77cfc6987009_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_77cfc6987009_33 19999, check_77cfc6987009_33 20000, check_77cfc6987009_33 100000, check_77cfc6987009_33 100001) =
    (false, true, true, false) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第三十四条　违反本条例第十五条第二款、第三款规定，有下列行为之一的，由县级以上人民政府农业农村主管部门、市场监督管理部门依据各自职责责令改正，处以3000元以上3万元以下罚款；情节严重的，责令停业整顿，并处以3万元以上10万元以下罚款：
（一）未按照规定对市场进行清洗、消毒的；
（二）未建立清洗、消毒档案或者建立虚假清洗、消毒档案的。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_77cfc6987009_34 := inBand 300000 3000000
theorem rule_77cfc6987009_34 (fen : Nat) :
    check_77cfc6987009_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_77cfc6987009_34 299999, check_77cfc6987009_34 300000, check_77cfc6987009_34 3000000, check_77cfc6987009_34 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第三十五条　违反本条例第二十三条规定的，由县级以上人民政府农业农村主管部门责令改正，可处以200元以上2000元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_77cfc6987009_35 := inBand 20000 200000
theorem rule_77cfc6987009_35 (fen : Nat) :
    check_77cfc6987009_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_77cfc6987009_35 19999, check_77cfc6987009_35 20000, check_77cfc6987009_35 200000, check_77cfc6987009_35 200001) =
    (false, true, true, false) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第三十六条　违反本条例第二十四条第一款规定，未经省人民政府设立的指定通道入省境或者过省境的，由县级以上人民政府农业农村主管部门对运输人处以5000元以上1万元以下罚款，情节严重的，处以1万元以上5万元以下罚款；未向指定通道所在地依法设立的检查站申报检查的，由县级以上人民政府农业农村主管部门责令改正，处以3000元以上3万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_77cfc6987009_36 := inBand 500000 1000000
theorem rule_77cfc6987009_36 (fen : Nat) :
    check_77cfc6987009_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_77cfc6987009_36 499999, check_77cfc6987009_36 500000, check_77cfc6987009_36 1000000, check_77cfc6987009_36 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第三十七条　违反本条例第二十四条第二款规定的，由县级以上人民政府农业农村主管部门责令改正，处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_77cfc6987009_37 := inBand 500000 3000000
theorem rule_77cfc6987009_37 (fen : Nat) :
    check_77cfc6987009_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_77cfc6987009_37 499999, check_77cfc6987009_37 500000, check_77cfc6987009_37 3000000, check_77cfc6987009_37 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第三十八条　违反本条例第二十五条规定，跨省引进的种用、乳用动物到达输入地后，未按照规定对跨省引进的种用、乳用动物进行隔离观察的，由县级以上人民政府农业农村主管部门责令改正，处以3000元以上3万元以下罚款；情节严重的，责令停业整顿，并处以3万元以上10万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_77cfc6987009_38 := inBand 300000 3000000
theorem rule_77cfc6987009_38 (fen : Nat) :
    check_77cfc6987009_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_77cfc6987009_38 299999, check_77cfc6987009_38 300000, check_77cfc6987009_38 3000000, check_77cfc6987009_38 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第三十九条　违反本条例第二十六条第三款规定，擅自将屠宰厂（场、点）内的动物外运出场的，由县级以上人民政府农业农村主管部门责令改正，处以2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_77cfc6987009_39 := inBand 200000 2000000
theorem rule_77cfc6987009_39 (fen : Nat) :
    check_77cfc6987009_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_77cfc6987009_39 199999, check_77cfc6987009_39 200000, check_77cfc6987009_39 2000000, check_77cfc6987009_39 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第四十条　违反本条例第二十七条规定的，由县级以上人民政府农业农村主管部门、市场监督管理部门依据各自职责，责令改正；拒不改正的，处以5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_77cfc6987009_40 := inBand 500000 2000000
theorem rule_77cfc6987009_40 (fen : Nat) :
    check_77cfc6987009_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_77cfc6987009_40 499999, check_77cfc6987009_40 500000, check_77cfc6987009_40 2000000, check_77cfc6987009_40 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第四十五条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_77cfc6987009_45 := reached 20220901
theorem rule_77cfc6987009_45 (d : Nat) (h : check_77cfc6987009_45 d) (later : Nat) (le : d ≤ later) :
    check_77cfc6987009_45 later := reached_later h le
example : ¬ check_77cfc6987009_45 20220831 ∧ check_77cfc6987009_45 20220901 := by
  unfold check_77cfc6987009_45 reached
  decide

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文
第九条　捐赠完成后，受赠人应当于30日内将受赠情况报同级人民政府侨务行政主管部门。
日数余量 · 「30日内」
-/
def check_003ff34e21d9_9 := remaining .day 30
theorem rule_003ff34e21d9_9 (used : Nat) :
    (∃ r : Int, check_003ff34e21d9_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_003ff34e21d9_9 .day 29, check_003ff34e21d9_9 .day 30, check_003ff34e21d9_9 .day 31, check_003ff34e21d9_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文
第三十一条　国家机关及其工作人员违反本条例，有下列情形之一，致使华侨合法权益受到损害的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照法律、法规规定保护华侨权益的；
（二）非法侵占、拆除华侨房屋，或者未按照规定对征收、征用的华侨房屋、华侨投资企业、华侨投资开发用地进行补偿安置的；
（三）截留、挪用、私分华侨捐赠款物的；
（四）擅自查封、扣押华侨投资企业的财产或者限制其开展生产经营活动、责令其停产停业、责令其关闭、限制从业的；
（五）擅自增设华侨投资企业行政事业性收费项目、提高收费标准或者重复收费的；
（六）对具备有关法律法规规定条件、依法参加政府采购的华侨投资企业实行差别待遇或者歧视待遇的；
（七）其他滥用职权、玩忽职守、徇私舞弊等侵犯华侨合法权益的行为。
任一情形 · 「国家机关及其工作人员违反本条例，有下列情形之一，致使华侨合法权益受到损害的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4e438a91b81e_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4e438a91b81e_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4e438a91b81e_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4e438a91b81e_31, and_assoc]
example : (check_4e438a91b81e_31 false false false false false false false, check_4e438a91b81e_31 false false false false false false true, check_4e438a91b81e_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文
第三十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_4e438a91b81e_34 := reached 20220101
theorem rule_4e438a91b81e_34 (d : Nat) (h : check_4e438a91b81e_34 d) (later : Nat) (le : d ≤ later) :
    check_4e438a91b81e_34 later := reached_later h le
example : ¬ check_4e438a91b81e_34 20211231 ∧ check_4e438a91b81e_34 20220101 := by
  unfold check_4e438a91b81e_34 reached
  decide

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文
第二十二条　有关单位违反本条例第十条规定贿赂他人或者收受贿赂的，由监督检查部门没收违法所得，处十万元以上一百万元以下的罚款；情节严重的，处一百万元以上五百万元以下的罚款，可以并处吊销营业执照。
经营者的法定代表人、主要负责人和直接责任人员对实施贿赂负有个人责任，以及有关个人收受贿赂的，由监督检查部门没收违法所得，处一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_023d3308a771_22 := inBand 10000000 100000000
theorem rule_023d3308a771_22 (fen : Nat) :
    check_023d3308a771_22 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_023d3308a771_22 9999999, check_023d3308a771_22 10000000, check_023d3308a771_22 100000000, check_023d3308a771_22 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文
第十七条　电力行政管理部门发现窃电或者受理窃电案件后，应当及时进行调查，并在七日之内决定是否立案；对已立案的，应当在三十日内作出下列处理：
（一）窃电行为事实不清、证据不足的，予以撤案；
（二）窃电行为事实清楚、证据确凿的，作出行政处罚决定。
电力行政管理部门对不予立案和作出撤案处理的，应当说明理由并书面告知当事人；对供电企业错误中止用户供电的，应当责成供电企业立即向用户恢复供电，最迟不得超过二十四小时。
日数余量 · 「三十日内」
-/
def check_2774958a63df_17 := remaining .day 30
theorem rule_2774958a63df_17 (used : Nat) :
    (∃ r : Int, check_2774958a63df_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2774958a63df_17 .day 29, check_2774958a63df_17 .day 30, check_2774958a63df_17 .day 31, check_2774958a63df_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文
第二十条　生产窃电装置的，由市场监管部门责令停止违法行为，没收窃电装置和生产窃电装置的设备及违法所得，并处一千元以上五万元以下的罚款；情节严重的，并处五万元以上十万元以下的罚款。
销售窃电装置的，由市场监管部门责令停止违法行为，没收窃电装置及违法所得，并处一百元以上二万元以下的罚款；情节严重的，并处二万元以上五万元以下的罚款。
提供窃电装置的，由电力行政管理部门责令停止违法行为，没收窃电装置，有违法所得的没收违法所得，并处一百元以上一万元以下的罚款；情节严重的，并处一万元以上三万元以下的罚款。
罚款区间 · 「一千元以上五万元以下的罚款」
-/
def check_2774958a63df_20 := inBand 100000 5000000
theorem rule_2774958a63df_20 (fen : Nat) :
    check_2774958a63df_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_2774958a63df_20 99999, check_2774958a63df_20 100000, check_2774958a63df_20 5000000, check_2774958a63df_20 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第二十二条　古树名木大树出现下列情况时，养护责任主体应当及时报告所在地县级人民政府古树名木大树主管部门：
（一）受到有害生物危害或者人为损害的；
（二）出现明显生长衰弱、濒危等异常情况的；
（三）生存环境受到破坏的；
（四）遭受自然灾害损毁的；
（五）其他对古树名木大树不利的情况。
接到报告的部门应当在7日内组织专业人员开展现场调查，采取措施抢救或者复壮古树名木大树。具备公共事务管理职能的养护责任单位应当在古树名木大树主管部门的技术指导下组织实施抢救措施。
日数余量 · 「7日内」
-/
def check_e79eae5b1b8a_22 := remaining .day 7
theorem rule_e79eae5b1b8a_22 (used : Nat) :
    (∃ r : Int, check_e79eae5b1b8a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e79eae5b1b8a_22 .day 6, check_e79eae5b1b8a_22 .day 7, check_e79eae5b1b8a_22 .day 8, check_e79eae5b1b8a_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第二十六条　禁止下列损害大树的行为：
（一）砍伐；
（二）擅自移植；
（三）剥皮，掘根，向大树灌注有毒有害物质；
（四）刻划、钉钉；
（五）其他损害大树生长的行为。
禁止行为 · 「禁止下列损害大树的行为：」
-/
def check_e79eae5b1b8a_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e79eae5b1b8a_26 (x1 x2 x3 x4 x5 : Bool) :
    check_e79eae5b1b8a_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e79eae5b1b8a_26, and_assoc]
example : (check_e79eae5b1b8a_26 false false false false false, check_e79eae5b1b8a_26 false false false false true, check_e79eae5b1b8a_26 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第二十七条　古树名木保护除禁止第二十六条规定的行为外，还禁止下列行为：
（一）擅自修剪树枝；
（二）蟠扎、台刈，攀树折枝，缠绕、悬挂物体或者使用树干作支撑物，紧挨树干堆压物品等；
（三）损害古树名木生长的其他行为。
禁止行为 · 「古树名木保护除禁止第二十六条规定的行为外，还禁止下列行为：」
-/
def check_e79eae5b1b8a_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e79eae5b1b8a_27 (x1 x2 x3 : Bool) :
    check_e79eae5b1b8a_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e79eae5b1b8a_27, and_assoc]
example : (check_e79eae5b1b8a_27 false false false, check_e79eae5b1b8a_27 false false true, check_e79eae5b1b8a_27 true false false) =
    (false, true, true) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第三十七条　任何单位和个人不得擅自处置死亡的古树名木大树及其树根、枯枝。
古树名木大树死亡的，养护责任主体应当及时报告县级人民政府古树名木大树主管部门。接到报告的部门应当在5日内组织专业技术人员进行核实，查明原因和责任。
死亡的古树名木由县级人民政府古树名木大树主管部门采取措施消除安全隐患后保留原貌予以保护；确需处置的，由省人民政府古树名木大树主管部门组织有关专家和专业人员论证确认处置方案后，按照处置方案进行处置。死亡的大树由县级人民政府古树名木大树主管部门采取处置措施。
处置完毕后及时更新古树名木大树电子信息数据。
日数余量 · 「5日内」
-/
def check_e79eae5b1b8a_37 := remaining .day 5
theorem rule_e79eae5b1b8a_37 (used : Nat) :
    (∃ r : Int, check_e79eae5b1b8a_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e79eae5b1b8a_37 .day 4, check_e79eae5b1b8a_37 .day 5, check_e79eae5b1b8a_37 .day 6, check_e79eae5b1b8a_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第四十三条　违反本条例第二十五条第三款规定的，由县级以上人民政府古树名木大树主管部门责令停止违法行为，限期恢复原状，并处以每个保护牌或者保护设施100元以上500元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_e79eae5b1b8a_43 := inBand 10000 50000
theorem rule_e79eae5b1b8a_43 (fen : Nat) :
    check_e79eae5b1b8a_43 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e79eae5b1b8a_43 9999, check_e79eae5b1b8a_43 10000, check_e79eae5b1b8a_43 50000, check_e79eae5b1b8a_43 50001) =
    (false, true, true, false) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第四十四条　违反本条例第二十六条规定的，由县级以上人民政府古树名木大树主管部门责令停止侵害，并按照下列规定给予处罚：
（一）违反第一项规定的，没收砍伐的大树，并处以每株10万元以上20万元以下罚款；有违法所得的，没收违法所得，并处以违法所得3倍以上5倍以下罚款；
（二）违反第二项规定的，没收移植的大树，并处以每株5万元以上10万元以下罚款；有违法所得的，没收违法所得，并处以违法所得3倍以上5倍以下罚款；
（三）违反第三项规定的，限期恢复原状或者采取补救措施，处以5万元以上10万元以下罚款；
（四）违反第四项规定的，处以100元以上500元以下罚款。
违反前款第二项、第三项、第四项规定，造成大树死亡的，按照第一项的规定进行处罚。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_e79eae5b1b8a_44 := inBand 10000000 20000000
theorem rule_e79eae5b1b8a_44 (fen : Nat) :
    check_e79eae5b1b8a_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e79eae5b1b8a_44 9999999, check_e79eae5b1b8a_44 10000000, check_e79eae5b1b8a_44 20000000, check_e79eae5b1b8a_44 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第四十五条　违反本条例第二十七条规定的，由县级以上人民政府古树名木大树主管部门责令停止侵害，并按照下列规定给予处罚：
（一）违反第一项、第二项规定的，处以200元以上2000元以下罚款；情节严重的，处以2000元以上1万元以下罚款；
（二）砍伐古树名木的，没收砍伐的古树名木，并处以每株30万元以上50万元以下罚款；有违法所得的，没收违法所得，并处以违法所得3倍以上5倍以下罚款；
（三）擅自移植古树名木的，没收移植的古树名木，并处以每株10万元以上20万元以下罚款；有违法所得的，没收违法所得，并处以违法所得3倍以上5倍以下罚款；
（四）对古树名木剥皮、掘根或者灌注有毒有害物质的，限期恢复原状或者采取补救措施，并处以10万元以上20万元以下罚款；
（五）对古树名木刻划、钉钉的，处以500元以上2000元以下罚款，情节严重的，处以2000元以上1万元以下罚款。
违反前款规定，造成古树名木死亡的，按照第二项的规定进行处罚。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_e79eae5b1b8a_45 := inBand 20000 200000
theorem rule_e79eae5b1b8a_45 (fen : Nat) :
    check_e79eae5b1b8a_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e79eae5b1b8a_45 19999, check_e79eae5b1b8a_45 20000, check_e79eae5b1b8a_45 200000, check_e79eae5b1b8a_45 200001) =
    (false, true, true, false) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第四十六条　违反本条例第二十八条第一款规定的，按照下列规定给予处罚：
（一）违反第一项、第二项规定的，由县级以上人民政府城乡建设主管部门责令停止违法行为，处以2000元以上2万元以下罚款；
（二）违反第三项规定，在古树名木大树保护范围内挖坑取土，采石取砂的，由县级以上人民政府古树名木大树主管部门责令停止违法行为，恢复原状或者采取补救措施，处以200元以上1000元以下罚款，致使古树名木大树受到毁坏的，可处以毁坏古树名木大树价值1倍以上5倍以下的罚款；使用明火的，由县级以上人民政府古树名木大树主管部门责令停止违法行为，处以200元以上1000元以下罚款；
（三）违反第四项规定的，由生态环境保护主管部门责令停止违法行为，恢复原状或者采取补救措施，对个人处以200元以下罚款，对单位处以5000元以上5万元以下罚款。
违反前款规定的行为造成古树名木大树死亡的，按照砍伐古树名木大树的规定进行处罚。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_e79eae5b1b8a_46 := inBand 200000 2000000
theorem rule_e79eae5b1b8a_46 (fen : Nat) :
    check_e79eae5b1b8a_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e79eae5b1b8a_46 199999, check_e79eae5b1b8a_46 200000, check_e79eae5b1b8a_46 2000000, check_e79eae5b1b8a_46 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第四十七条　违反本条例第三十七条第一款规定，非法处置死亡树木及其树根、枯枝的，由县级以上人民政府古树名木大树主管部门责令停止违法行为，没收非法处置的死亡树木及其树根、枯枝，有违法所得的，没收违法所得，并处以违法所得5倍以上至10倍以下罚款；没有违法所得的，处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_e79eae5b1b8a_47 := inBand 500000 5000000
theorem rule_e79eae5b1b8a_47 (fen : Nat) :
    check_e79eae5b1b8a_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e79eae5b1b8a_47 499999, check_e79eae5b1b8a_47 500000, check_e79eae5b1b8a_47 5000000, check_e79eae5b1b8a_47 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第四十八条　违反本条例第四十条规定的，由县级以上人民政府古树名木大树主管部门责令停止违法行为，没收古树名木及其树干、树根、树枝，有违法所得的，没收违法所得，并处以违法所得5倍以上至10倍以下罚款；没有违法所得的，处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_e79eae5b1b8a_48 := inBand 500000 5000000
theorem rule_e79eae5b1b8a_48 (fen : Nat) :
    check_e79eae5b1b8a_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e79eae5b1b8a_48 499999, check_e79eae5b1b8a_48 500000, check_e79eae5b1b8a_48 5000000, check_e79eae5b1b8a_48 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第四十九条　古树名木大树主管部门及其工作人员违反本条例有关规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）瞒报、谎报古树名木大树的；
（二）违反规定认定古树名木大树的；
（三）未依法履行古树名木大树保护和监督管理职责的；
（四）违反规定批准移植古树名木大树的；
（五）其他滥用职权、徇私舞弊、玩忽职守行为的。
任一情形 · 「古树名木大树主管部门及其工作人员违反本条例有关规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_e79eae5b1b8a_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e79eae5b1b8a_49 (x1 x2 x3 x4 x5 : Bool) :
    check_e79eae5b1b8a_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e79eae5b1b8a_49, and_assoc]
example : (check_e79eae5b1b8a_49 false false false false false, check_e79eae5b1b8a_49 false false false false true, check_e79eae5b1b8a_49 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第五十二条　本条例自2020年2月1日起施行。
施行日 · 「本条例自2020年2月1日起施行。」
-/
def check_e79eae5b1b8a_52 := reached 20200201
theorem rule_e79eae5b1b8a_52 (d : Nat) (h : check_e79eae5b1b8a_52 d) (later : Nat) (le : d ≤ later) :
    check_e79eae5b1b8a_52 later := reached_later h le
example : ¬ check_e79eae5b1b8a_52 20200131 ∧ check_e79eae5b1b8a_52 20200201 := by
  unfold check_e79eae5b1b8a_52 reached
  decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第十三条　有下列情形之一的人员申请从事司法鉴定业务，不予登记：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被司法行政机关撤销司法鉴定人登记的；
（四）所申请执业的司法鉴定机构受到停业处罚，处罚期未满的；
（五）无民事行为能力或者限制民事行为能力的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的人员申请从事司法鉴定业务，不予登记：」
-/
def check_7c4598d5db53_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7c4598d5db53_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7c4598d5db53_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7c4598d5db53_13, and_assoc]
example : (check_7c4598d5db53_13 false false false false false false, check_7c4598d5db53_13 false false false false false true, check_7c4598d5db53_13 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第十四条　市州人民政府司法行政部门根据省人民政府司法行政部门的委托，依法协助办理公民、法人或者其他组织从事司法鉴定业务的书面申请，应当自收到申请材料之日起五个工作日内，报省人民政府司法行政部门审核。省人民政府司法行政部门受理申请后，应当按照规定在受理之日起十五个工作日内组织符合条件的专家对申请人工作场所和环境、检测实验室、仪器、设备等进行评审，对申请从事司法鉴定业务人员掌握的相关法律、法规知识和专业技术能力等进行考核；必要时，可以与其他相关主管部门进行联合评审。评审、考核结束后五个工作日内，对符合法定条件的，颁发司法鉴定人执业证或者司法鉴定许可证；对不符合法定条件的，作出不予行政许可的书面决定并说明理由。
评审、考核所需时间不计入审核时限。
工作日数余量 · 「自收到申请材料之日起五个工作日内」
-/
def check_7c4598d5db53_14 := remaining .workday 5
theorem rule_7c4598d5db53_14 (used : Nat) :
    (∃ r : Int, check_7c4598d5db53_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7c4598d5db53_14 .workday 4, check_7c4598d5db53_14 .workday 5, check_7c4598d5db53_14 .workday 6, check_7c4598d5db53_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第十七条　司法鉴定机构有下列情形之一的，由省人民政府司法行政部门依法办理注销登记手续：
（一）依法申请终止司法鉴定活动的；
（二）自愿解散或者停业的；
（三）登记事项发生变化，不符合设立条件的；
（四）司法鉴定许可证有效期届满未申请延续或者未通过延续审核的；
（五）被依法撤销登记的；
（六）设立司法鉴定机构的法人或者其他组织依法终止的；
（七）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，由省人民政府司法行政部门依法办理注销登记手续：」
-/
def check_7c4598d5db53_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7c4598d5db53_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7c4598d5db53_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7c4598d5db53_17, and_assoc]
example : (check_7c4598d5db53_17 false false false false false false false, check_7c4598d5db53_17 false false false false false false true, check_7c4598d5db53_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第十八条　司法鉴定人有下列情形之一的，由省人民政府司法行政部门依法办理注销登记手续：
（一）依法申请终止司法鉴定活动的；
（二）所在司法鉴定机构注销或者被撤销的；
（三）司法鉴定人执业证有效期届满未申请延续或者未通过延续审核的；
（四）申请执业必备的专业执业资格终止或者被撤销的；
（五）受到开除公职处分的；
（六）因故意犯罪或者职务过失犯罪受到刑事处罚的；
（七）司法鉴定人因丧失民事行为能力或者死亡等原因无法继续从事司法鉴定业务的；
（八）法律、法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，由省人民政府司法行政部门依法办理注销登记手续：」
-/
def check_7c4598d5db53_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7c4598d5db53_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7c4598d5db53_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7c4598d5db53_18, and_assoc]
example : (check_7c4598d5db53_18 false false false false false false false false, check_7c4598d5db53_18 false false false false false false false true, check_7c4598d5db53_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第二十七条　有下列情形之一的，司法鉴定机构不得接受委托：
（一）委托鉴定事项超出本机构司法鉴定业务范围的；
（二）发现鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定用途不合法或者违背社会公德的；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定行业技术规范的；
（五）鉴定要求超出本机构技术条件或者鉴定能力的；
（六）委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的；
（七）其他不符合法律、法规规定的情形。
任一情形 · 「有下列情形之一的，司法鉴定机构不得接受委托：」
-/
def check_7c4598d5db53_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7c4598d5db53_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7c4598d5db53_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7c4598d5db53_27, and_assoc]
example : (check_7c4598d5db53_27 false false false false false false false, check_7c4598d5db53_27 false false false false false false true, check_7c4598d5db53_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第三十五条　委托人与司法鉴定机构约定鉴定时限的，司法鉴定机构应当在约定的时限内完成鉴定；未约定时限的应当在受理鉴定委托之日起三十个工作日内作出鉴定意见；复杂疑难的应当在六十个工作日内作出鉴定意见。
工作日数余量 · 「三十个工作日内」
-/
def check_7c4598d5db53_35 := remaining .workday 30
theorem rule_7c4598d5db53_35 (used : Nat) :
    (∃ r : Int, check_7c4598d5db53_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_7c4598d5db53_35 .workday 29, check_7c4598d5db53_35 .workday 30, check_7c4598d5db53_35 .workday 31, check_7c4598d5db53_35 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第五十八条　本条例自2024年7月10日起施行。
施行日 · 「本条例自2024年7月10日起施行。」
-/
def check_7c4598d5db53_58 := reached 20240710
theorem rule_7c4598d5db53_58 (d : Nat) (h : check_7c4598d5db53_58 d) (later : Nat) (le : d ≤ later) :
    check_7c4598d5db53_58 later := reached_later h le
example : ¬ check_7c4598d5db53_58 20240709 ∧ check_7c4598d5db53_58 20240710 := by
  unfold check_7c4598d5db53_58 reached
  decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文
第二十六条　选民名单应当在选举日的20日以前，由选举委员会在选区或者选民小组公布。选民对于公布的选民名单有不同意见的，可以在选民名单公布之日起5日内向选举委员会提出申诉，选举委员会应当在3日内作出处理决定；申诉人如果对处理决定不服，可以在选举日的5日以前向选区所在地基层人民法院起诉，人民法院应当在选举日前作出判决。人民法院的判决为最后决定。
日数余量 · 「5日内」
-/
def check_e5d95655f0a8_26 := remaining .day 5
theorem rule_e5d95655f0a8_26 (used : Nat) :
    (∃ r : Int, check_e5d95655f0a8_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e5d95655f0a8_26 .day 4, check_e5d95655f0a8_26 .day 5, check_e5d95655f0a8_26 .day 6, check_e5d95655f0a8_26 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文
第五十六条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_dd21c7ed0347_56 := reached 20250901
theorem rule_dd21c7ed0347_56 (d : Nat) (h : check_dd21c7ed0347_56 d) (later : Nat) (le : d ≤ later) :
    check_dd21c7ed0347_56 later := reached_later h le
example : ¬ check_dd21c7ed0347_56 20250831 ∧ check_dd21c7ed0347_56 20250901 := by
  unfold check_dd21c7ed0347_56 reached
  decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第十二条　规范性文件应当自公布之日起三十日内报送备案，报送备案时应当一并报送纸质文本和电子文本。
报送备案的规范性文件，应当包括备案报告、规范性文件正式文本、有关修改或者废止的决定、起草或者修改情况的说明等文件。有公布该规范性文件公告的，还应当报送公告。
报送备案的文件应当按照规定的格式标准和要求装订成册，一式五份；电子文本应当符合规定格式标准和要求，通过备案审查信息平台同时报送。
修改或者废止规范性文件应当按照前款规定报送备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_934a29169caa_12 := remaining .day 30
theorem rule_934a29169caa_12 (used : Nat) :
    (∃ r : Int, check_934a29169caa_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_934a29169caa_12 .day 29, check_934a29169caa_12 .day 30, check_934a29169caa_12 .day 31, check_934a29169caa_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第十三条　备案审查工作机构应当自收到备案文件之日起五个工作日内进行形式审查，对符合法定范围和程序、备案文件齐全、符合格式标准和要求的，予以接收并备案登记；对不符合法定范围和程序、备案文件不齐全或者不符合格式标准和要求的，退回并说明理由。
因备案文件不齐全或者不符合格式标准和要求被退回的，制定机关应当自收到退回通知之日起五个工作日内按照要求重新报送备案。
工作日数余量 · 「自收到备案文件之日起五个工作日内」
-/
def check_934a29169caa_13 := remaining .workday 5
theorem rule_934a29169caa_13 (used : Nat) :
    (∃ r : Int, check_934a29169caa_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_934a29169caa_13 .workday 4, check_934a29169caa_13 .workday 5, check_934a29169caa_13 .workday 6, check_934a29169caa_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第十六条　对规范性文件进行审查，发现规范性文件违反法律、法规规定，有下列情形之一的，应当提出意见：
（一）对只能制定法律的事项作出规定；
（二）未经授权，对只能制定行政法规、地方性法规的事项作出规定；
（三）超越法定权限，违法设定公民、法人和其他组织的权利与义务，或者违法设定国家机关的权力与责任；
（四）违法设定行政许可、行政处罚、行政强制、行政收费，或者对法律、法规设定的行政许可、行政处罚、行政强制、行政收费违法作出调整或者改变；
（五）与法律、法规的规定明显不一致，或者与法律、法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律、法规的规定；
（六）与上级或者本级人民代表大会及其常务委员会的决议、决定等规范性文件相抵触；
（七）违反授权决定，超出授权范围；
（八）未按照规定开展征求意见、评估论证、听证、公平竞争审查或者违反其他法定程序；
（九）其他违反法律、法规规定的情形。
任一情形 · 「对规范性文件进行审查，发现规范性文件违反法律、法规规定，有下列情形之一的，应当提出意见：」
-/
def check_934a29169caa_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_934a29169caa_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_934a29169caa_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_934a29169caa_16, and_assoc]
example : (check_934a29169caa_16 false false false false false false false false false, check_934a29169caa_16 false false false false false false false false true, check_934a29169caa_16 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第十七条　对规范性文件进行审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出意见：
（一）明显违背社会主义核心价值观和公序良俗；
（二）对公民、法人或者其他组织的权利和义务的规定明显不合理，采取的措施与其目的不符合比例原则；
（三）因现实情况发生重大变化而不宜继续施行；
（四）同一层级的规范性文件之间对同一事项的规定不一致，严重影响规范性文件适用的；
（五）其他明显不适当的情形。
任一情形 · 「对规范性文件进行审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出意见：」
-/
def check_934a29169caa_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_934a29169caa_17 (x1 x2 x3 x4 x5 : Bool) :
    check_934a29169caa_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_934a29169caa_17, and_assoc]
example : (check_934a29169caa_17 false false false false false, check_934a29169caa_17 false false false false true, check_934a29169caa_17 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第二十条　对备案登记的规范性文件，备案审查工作机构应当主动审查，自备案登记之日起五个工作日内分送有关专门委员会或者常委会其他工作机构进行审查。有关专门委员会或者常委会其他工作机构应当在十五个工作日内向备案审查工作机构反馈审查意见。
备案审查工作机构应当围绕贯彻落实国家和本地重大决策部署，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率。结合主动审查情况及反馈的审查意见，定期汇总、分析备案审查工作情况，必要时，向常委会主任会议（以下简称主任会议）报告。
工作日数余量 · 「自备案登记之日起五个工作日内」
-/
def check_934a29169caa_20 := remaining .workday 5
theorem rule_934a29169caa_20 (used : Nat) :
    (∃ r : Int, check_934a29169caa_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_934a29169caa_20 .workday 4, check_934a29169caa_20 .workday 5, check_934a29169caa_20 .workday 6, check_934a29169caa_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第二十三条　审查要求、审查建议应当写明要求或者建议审查的规范性文件名称、审查的事项和理由。审查建议提起人还应当写明真实准确的联系信息。
审查要求或者审查建议内容不完整的，备案审查工作机构应当自收到相关材料之日起三个工作日内告知审查要求、审查建议提起人补充完整。对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到相关材料之日起三个工作日内」
-/
def check_934a29169caa_23 := remaining .workday 3
theorem rule_934a29169caa_23 (used : Nat) :
    (∃ r : Int, check_934a29169caa_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_934a29169caa_23 .workday 2, check_934a29169caa_23 .workday 3, check_934a29169caa_23 .workday 4, check_934a29169caa_23 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第四十二条　县级以上人民代表大会常务委员会会议审议认为规范性文件应当撤销的，应当作出撤销的决定并向社会公布；人民代表大会常务委员会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_934a29169caa_42 := remaining .day 30
theorem rule_934a29169caa_42 (used : Nat) :
    (∃ r : Int, check_934a29169caa_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_934a29169caa_42 .day 29, check_934a29169caa_42 .day 30, check_934a29169caa_42 .day 31, check_934a29169caa_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第六十条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_934a29169caa_60 := reached 20241201
theorem rule_934a29169caa_60 (d : Nat) (h : check_934a29169caa_60 d) (later : Nat) (le : d ≤ later) :
    check_934a29169caa_60 later := reached_later h le
example : ¬ check_934a29169caa_60 20241130 ∧ check_934a29169caa_60 20241201 := by
  unfold check_934a29169caa_60 reached
  decide

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文
第二十二条　违反本条例第九条、第十一条，法律、法规已有行政处罚规定的，从其规定；法律、法规未作规定的，由市场监管部门或者其他有关行政主管部门予以警告，没收违法所得，责令改正；拒不改正的，处以一千元以上三万元以下罚款。
违反本条例第十条，法律、法规已有行政处罚规定的，从其规定；法律、法规未作规定的，由市场监管部门或者其他有关行政主管部门予以警告，没收违法所得，责令改正；拒不改正的，处以五百元以上一万元以下罚款。
对于买卖的国家禁止流通物品、非法买卖的国家限制流通物品，市场监管部门或者其他有关行政主管部门应当依法予以没收。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_a9fce0a19e17_22 := inBand 100000 3000000
theorem rule_a9fce0a19e17_22 (fen : Nat) :
    check_a9fce0a19e17_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_a9fce0a19e17_22 99999, check_a9fce0a19e17_22 100000, check_a9fce0a19e17_22 3000000, check_a9fce0a19e17_22 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第四十四条　国家机关及其工作人员在噪声污染防治工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未依法对有关规划、项目进行生态环境影响评价的；
（二）应当暂停审批新增噪声污染建设项目的生态环境影响报告书、生态环境影响报告表而不暂停审批的；
（三）对符合规定条件的申请应当受理而不受理，或者受理不符合规定条件的申请的；
（四）违法审批、处罚的；
（五）发现违法行为或者接到对违法行为的举报后不予查处的；
（六）声环境质量严重下降的；
（七）未依法履行信息公开义务的；
（八）其他不依法履行职责的行为。
任一情形 · 「国家机关及其工作人员在噪声污染防治工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_b581e6e7ef0b_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b581e6e7ef0b_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b581e6e7ef0b_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b581e6e7ef0b_44, and_assoc]
example : (check_b581e6e7ef0b_44 false false false false false false false false, check_b581e6e7ef0b_44 false false false false false false false true, check_b581e6e7ef0b_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第四十六条　违反本条例第十九条第一款规定，未保持正常使用或者擅自闲置噪声污染防治设施的，由生态环境主管部门责令改正，处二万元以上五万元以下的罚款；致使污染防治设施不能正常发挥作用，但不属于以逃避监管方式排放污染物的，由生态环境主管部门责令改正，处五万元以上二十万元以下的罚款；情节严重的，责令限制生产、停产整治。
违反本条例第十九条第一款规定，擅自拆除污染防治设施的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款；拒不改正的，责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_b581e6e7ef0b_46 := inBand 2000000 5000000
theorem rule_b581e6e7ef0b_46 (fen : Nat) :
    check_b581e6e7ef0b_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_b581e6e7ef0b_46 1999999, check_b581e6e7ef0b_46 2000000, check_b581e6e7ef0b_46 5000000, check_b581e6e7ef0b_46 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第四十七条　违反本条例第二十三条规定，未按照规定配置有效的噪声污染防治设施的，由城市管理行政执法部门责令改正；拒不改正的，处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_b581e6e7ef0b_47 := inBand 3000000 5000000
theorem rule_b581e6e7ef0b_47 (fen : Nat) :
    check_b581e6e7ef0b_47 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_b581e6e7ef0b_47 2999999, check_b581e6e7ef0b_47 3000000, check_b581e6e7ef0b_47 5000000, check_b581e6e7ef0b_47 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第四十八条　违反本条例第二十五条第一款规定的，由人民政府指定的部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b581e6e7ef0b_48 := inBand 20000 100000
theorem rule_b581e6e7ef0b_48 (fen : Nat) :
    check_b581e6e7ef0b_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b581e6e7ef0b_48 19999, check_b581e6e7ef0b_48 20000, check_b581e6e7ef0b_48 100000, check_b581e6e7ef0b_48 100001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第四十九条　违反本条例第二十六条第一款规定的，由城市管理行政执法部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b581e6e7ef0b_49 := inBand 20000 100000
theorem rule_b581e6e7ef0b_49 (fen : Nat) :
    check_b581e6e7ef0b_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b581e6e7ef0b_49 19999, check_b581e6e7ef0b_49 20000, check_b581e6e7ef0b_49 100000, check_b581e6e7ef0b_49 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
