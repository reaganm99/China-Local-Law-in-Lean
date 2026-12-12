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

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文
第二十条　承办单位应当自交办之日起五个工作日内完成代表建议、批评和意见的签收。
承办单位对不属于本单位职责范围的代表建议、批评和意见，应当自交办之日起五个工作日内向交办单位书面说明情况和理由，并及时通过信息化系统申请退回，不得自行转办、滞留和延误。
交办单位对于退回的代表建议、批评和意见，经研究确认后，应当自收到退回申请之日起五个工作日内重新确定承办单位并交办。
重新确定的承办单位，无特殊情况不得退回代表建议、批评和意见。同一承办单位不得以相同的理由再次退回代表建议、批评和意见。
工作日数余量 · 「自收到退回申请之日起五个工作日内」
-/
def check_f8b6c7fc22d6_20 := remaining .workday 5
theorem rule_f8b6c7fc22d6_20 (used : Nat) :
    (∃ r : Int, check_f8b6c7fc22d6_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f8b6c7fc22d6_20 .workday 4, check_f8b6c7fc22d6_20 .workday 5, check_f8b6c7fc22d6_20 .workday 6, check_f8b6c7fc22d6_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文
第二十九条　代表应当自收到承办单位办理代表建议、批评和意见的答复或者答复承诺解决事项落实情况之日起十五个工作日内，通过信息化系统或者纸质件作出客观公正的评价。任何单位或者个人不得干扰、影响代表对办理工作的评价。
代表对承办单位办理工作评价不满意的，应当说明具体情况和理由，由市人大常委会代表工作机构自收到评价之日起五个工作日内督促承办单位重新办理。属市人民政府办公厅交办的，市人大常委会代表工作机构应当通知市人民政府办公厅。承办单位应当自重新交办之日起一个月内办结并作出答复。
承办单位再次答复后，代表评价仍不满意的，承办单位应当向市人大常委会代表工作机构书面说明有关情况。市人大常委会代表工作机构可以会同市人大有关专门委员会、常委会有关工作机构或者代表原选举单位，听取代表意见和承办单位办理情况汇报，研究提出处理意见并向代表反馈。
对承办单位的答复，代表评价满意但仍就同一事项连续多次提出建议、批评和意见的，市人大常委会代表工作机构可以根据代表的要求，会同市人大有关专门委员会、常委会有关工作机构或者代表原选举单位，听取代表意见和承办单位办理情况汇报，研究提出处理意见并向代表反馈。
工作日数余量 · 「自收到承办单位办理代表建议、批评和意见的答复或者答复承诺解决事项落实情况之日起十五个工作日内」
-/
def check_f8b6c7fc22d6_29 := remaining .workday 15
theorem rule_f8b6c7fc22d6_29 (used : Nat) :
    (∃ r : Int, check_f8b6c7fc22d6_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f8b6c7fc22d6_29 .workday 14, check_f8b6c7fc22d6_29 .workday 15, check_f8b6c7fc22d6_29 .workday 16, check_f8b6c7fc22d6_29 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文
第五十条　市人民代表大会及其常务委员会制定的设区的市的地方性法规，应当在法规通过后三十日内，向省人民代表大会常务委员会报请批准。
日数余量 · 「三十日内」
-/
def check_1da5582e4105_50 := remaining .day 30
theorem rule_1da5582e4105_50 (used : Nat) :
    (∃ r : Int, check_1da5582e4105_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1da5582e4105_50 .day 29, check_1da5582e4105_50 .day 30, check_1da5582e4105_50 .day 31, check_1da5582e4105_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文
第五十二条　市人民代表大会及其常务委员会制定的经济特区法规由常务委员会于法规公布后三十日内向全国人民代表大会常务委员会、国务院和省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_1da5582e4105_52 := remaining .day 30
theorem rule_1da5582e4105_52 (used : Nat) :
    (∃ r : Int, check_1da5582e4105_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1da5582e4105_52 .day 29, check_1da5582e4105_52 .day 30, check_1da5582e4105_52 .day 31, check_1da5582e4105_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文
第五十六条　法制委员会会同有关专门委员会拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿，由常务委员会全体组成人员过半数通过。
经济特区法规解释由常务委员会发布公告予以公布；设区的市的地方性法规解释应当在通过后三十日内报送省人民代表大会常务委员会批准，经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
日数余量 · 「三十日内」
-/
def check_1da5582e4105_56 := remaining .day 30
theorem rule_1da5582e4105_56 (used : Nat) :
    (∃ r : Int, check_1da5582e4105_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1da5582e4105_56 .day 29, check_1da5582e4105_56 .day 30, check_1da5582e4105_56 .day 31, check_1da5582e4105_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文
第五十七条　市人民政府根据法规授权对法规具体应用问题作出的解释，应当予以公布，并于公布之日起七日内报常务委员会备案。
日数余量 · 「七日内」
-/
def check_1da5582e4105_57 := remaining .day 7
theorem rule_1da5582e4105_57 (used : Nat) :
    (∃ r : Int, check_1da5582e4105_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1da5582e4105_57 .day 6, check_1da5582e4105_57 .day 7, check_1da5582e4105_57 .day 8, check_1da5582e4105_57 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文
第五十九条　市人民政府制定的规章，应当自公布之日起三十日内，报送常务委员会备案。报送备案的文件包括规章文本、说明和备案报告。
日数余量 · 「自公布之日起三十日内」
-/
def check_1da5582e4105_59 := remaining .day 30
theorem rule_1da5582e4105_59 (used : Nat) :
    (∃ r : Int, check_1da5582e4105_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1da5582e4105_59 .day 29, check_1da5582e4105_59 .day 30, check_1da5582e4105_59 .day 31, check_1da5582e4105_59 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文
第二十五条　用人单位确因生产经营困难、资金周转受到影响，暂时无法支付劳动者工资的，在保障劳动者基本生活的前提下，经与本单位工会及劳动者代表协商一致并形成书面协议，可以延期支付，延期最长不得超过三十日，并应当于协议达成后三日内向劳动和社会保障行政部门备案。
日数余量 · 「三日内」
-/
def check_6a04c9e59538_25 := remaining .day 3
theorem rule_6a04c9e59538_25 (used : Nat) :
    (∃ r : Int, check_6a04c9e59538_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6a04c9e59538_25 .day 2, check_6a04c9e59538_25 .day 3, check_6a04c9e59538_25 .day 4, check_6a04c9e59538_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文
第二十九条　任何单位和个人有权对违反本条例的行为向劳动和社会保障行政部门举报。
劳动和社会保障行政部门应当建立健全工资支付违法行为的举报处理制度，公布举报电话，为举报人提供便利条件并予保密。
劳动和社会保障行政部门接到举报后，应当在三日内作出是否立案的决定；立案后应当及时处理，并在三十日内将处理情况告知举报人。
日数余量 · 「三日内」
-/
def check_6a04c9e59538_29 := remaining .day 3
theorem rule_6a04c9e59538_29 (used : Nat) :
    (∃ r : Int, check_6a04c9e59538_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6a04c9e59538_29 .day 2, check_6a04c9e59538_29 .day 3, check_6a04c9e59538_29 .day 4, check_6a04c9e59538_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文
第三十九条　用人单位有下列情形之一的，由劳动和社会保障行政部门责令限期向劳动者支付所欠工资，逾期不支付的，责令向劳动者加付相当于所欠工资百分之五十以上一倍以下的赔偿金：
（一）克扣或者无故拖欠劳动者工资的；
（二）不按照规定支付劳动者加班工资的；
（三）低于本市当年度最低工资标准支付劳动者工资的。
任一情形 · 「用人单位有下列情形之一的，由劳动和社会保障行政部门责令限期向劳动者支付所欠工资，逾期不支付的，责令向劳动者加付相当于所欠工资百分之五十以上一倍以下的赔偿金：」
-/
def check_6a04c9e59538_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6a04c9e59538_39 (x1 x2 x3 : Bool) :
    check_6a04c9e59538_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6a04c9e59538_39, and_assoc]
example : (check_6a04c9e59538_39 false false false, check_6a04c9e59538_39 false false true, check_6a04c9e59538_39 true false false) =
    (false, true, true) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文
第四十一条　用人单位有下列情形之一的，由劳动和社会保障行政部门责令限期改正，逾期未改正的，处以二百元以上一千元以下罚款；给劳动者造成损失的，应当承担赔偿责任：
（一）劳动合同未约定工资支付事项的；
（二）未向劳动者本人提供工资支付清单的；
（三）未编制工资支付表或者未依法保存工资支付表的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_6a04c9e59538_41 := inBand 20000 100000
theorem rule_6a04c9e59538_41 (fen : Nat) :
    check_6a04c9e59538_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_6a04c9e59538_41 19999, check_6a04c9e59538_41 20000, check_6a04c9e59538_41 100000, check_6a04c9e59538_41 100001) =
    (false, true, true, false) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文
第十四条　审计组实施审计，按照下列规定进行：
（一）编制审计工作底稿，对审计中发现的问题，作出详细、准确的记录，并注明资料来源；
（二）搜集能够证明审计事项的原始资料、有关文件、会议记录和实物等；对不能或者不宜提取的，进行复制、拍照或者制作书面说明；
（三）向有关单位和个人调查取证，所作的记录或者提供的证明材料，由提供者签名或者盖章，不能取得提供者签名或者盖章的，审计人员应当注明原因；
（四）向村民调查了解有关情况，广泛听取村民意见；
（五）在向农村审计机构提交审计报告前，应当征求被审计单位意见，被审计单位应当在收到审计报告之日起十日内提出书面意见，逾期未提出的，视为无异议；
（六）被审计单位对审计报告有异议的，审计组应当进一步核实情况，根据所核实的情况对审计报告作必要的修改，并将审计报告和被审计单位的书面意见一并提交给指派该审计组的农村审计机构审核后，报送同级农业行政主管部门。
审计组应当自实施审计之日起六十日内提交审计报告，遇审计事项复杂或者其他特殊情况，经同级农业行政主管部门批准，可以适当延长，但延长不得超过三十日。农村审计机构应当在收到审计报告之日起七日内完成审核工作。
日数余量 · 「自实施审计之日起六十日内」
-/
def check_3e68379f5f17_14 := remaining .day 60
theorem rule_3e68379f5f17_14 (used : Nat) :
    (∃ r : Int, check_3e68379f5f17_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_3e68379f5f17_14 .day 59, check_3e68379f5f17_14 .day 60, check_3e68379f5f17_14 .day 61, check_3e68379f5f17_14 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文
第十五条　农业行政主管部门应当在接到审计报告后三十日内，对审计事项作出评价，出具审计结论。对违反财务规定，情节轻微的，应当在审计结论中指明并责令被审计单位自行纠正；对需要进行处理的，还应当在法定职权范围内作出处理的审计意见书；对有关责任人员需要由有关部门、单位处理的，还应当做出审计建议书，及时送达有关部门、单位。
农业行政主管部门应当及时将审计结论、审计意见书向被审计单位的村民公布。
日数余量 · 「三十日内」
-/
def check_3e68379f5f17_15 := remaining .day 30
theorem rule_3e68379f5f17_15 (used : Nat) :
    (∃ r : Int, check_3e68379f5f17_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3e68379f5f17_15 .day 29, check_3e68379f5f17_15 .day 30, check_3e68379f5f17_15 .day 31, check_3e68379f5f17_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文
第十八条　被审计单位五分之一以上有选举权的村民对审计结论、审计意见书有异议，可以在审计结论、审计意见书公布之日起三十日内，联名向农业行政主管部门申请复查。农业行政主管部门审查后认为确有必要的，可以进行复查；认为不需要复查的，应当在收到复查申请之日起十五日内书面告知申请复查的村民。
复查期间，原审计结论和审计意见书不停止执行。
日数余量 · 「三十日内」
-/
def check_3e68379f5f17_18 := remaining .day 30
theorem rule_3e68379f5f17_18 (used : Nat) :
    (∃ r : Int, check_3e68379f5f17_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3e68379f5f17_18 .day 29, check_3e68379f5f17_18 .day 30, check_3e68379f5f17_18 .day 31, check_3e68379f5f17_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文
第二十条　违反本条例规定，有下列行为之一的，由农业行政主管部门责令限期改正，给予警告；逾期未改正的，对直接负责的主管人员和其他直接责任人员给予通报批评，并可以处以一千元以上二千元以下的罚款：
（一）拒绝接受法定事项审计的；
（二）在审计工作中拒绝提供或者不如实提供财务收支计划及其执行情况、会计报表、合同以及其他有关资料的；
（三）被审计单位对审计结论、审计意见书无异议又拒不改正的。
拒绝、阻碍农村审计人员依法行使审计职权或者打击、报复农村审计人员，触犯《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_3e68379f5f17_20 := inBand 100000 200000
theorem rule_3e68379f5f17_20 (fen : Nat) :
    check_3e68379f5f17_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_3e68379f5f17_20 99999, check_3e68379f5f17_20 100000, check_3e68379f5f17_20 200000, check_3e68379f5f17_20 200001) =
    (false, true, true, false) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文
第二十一条　被审计单位转移、隐匿、篡改、毁弃会计报表、凭证、账簿以及其他有关的资料的，由农业行政主管部门对直接负责的主管人员和其他直接责任人员给予通报批评，并处以二千元以上五千元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_3e68379f5f17_21 := inBand 200000 500000
theorem rule_3e68379f5f17_21 (fen : Nat) :
    check_3e68379f5f17_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_3e68379f5f17_21 199999, check_3e68379f5f17_21 200000, check_3e68379f5f17_21 500000, check_3e68379f5f17_21 500001) =
    (false, true, true, false) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文
第二十二条　经审计，发现被审计单位有下列行为之一的，由农业行政主管部门责令限期改正，给予警告；逾期未改正的，对直接负责的主管人员和其他直接责任人员给予通报批评，并可以处以一千元以上二千元以下的罚款；给农村集体经济造成损失的，应当赔偿损失；构成犯罪的，依法追究刑事责任：
（一）擅自用集体资产购置交通、通讯工具和其它物品归个人使用的；
（二）擅自用集体资产为他人担保或者将集体资产出借给他人的；
（三）擅自增发工资、奖金、补贴或者用集体资金旅游或者为个人办理保险的；
（四）不按照规定管理、使用借入资金或者代管的集体资金的；
（五）设立账外账、小金库的；
（六）以不符合财务制度规定的会计凭证入账归档的。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_3e68379f5f17_22 := inBand 100000 200000
theorem rule_3e68379f5f17_22 (fen : Nat) :
    check_3e68379f5f17_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_3e68379f5f17_22 99999, check_3e68379f5f17_22 100000, check_3e68379f5f17_22 200000, check_3e68379f5f17_22 200001) =
    (false, true, true, false) := by decide

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文
第十五条　受赠单位接受华侨捐赠的进口物资，应当提交下列文件，报市侨务行政主管部门确认：
（一）捐赠人的捐赠意愿书或者捐赠协议书；
（二）受赠单位申请接受捐赠的报告及受赠单位主管部门意见；
（三）捐赠物资的清单（包括金额、种类、数量、质量等）。
市侨务行政主管部门应当在收到前款所列文件之日起十五日内，将确认结果书面回复受赠单位。
日数余量 · 「十五日内」
-/
def check_0d49b7259674_15 := remaining .day 15
theorem rule_0d49b7259674_15 (used : Nat) :
    (∃ r : Int, check_0d49b7259674_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0d49b7259674_15 .day 14, check_0d49b7259674_15 .day 15, check_0d49b7259674_15 .day 16, check_0d49b7259674_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第二十六条　以划拨方式提供国有土地使用权的建设项目，建设单位在报送有关部门批准或者核准前，应当向市城乡规划主管部门申请核发选址意见书，核定规划条件。市城乡规划主管部门应当自受理申请之日起二十日内作出决定。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_480b70ef33e5_26 := remaining .day 20
theorem rule_480b70ef33e5_26 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_480b70ef33e5_26 .day 19, check_480b70ef33e5_26 .day 20, check_480b70ef33e5_26 .day 21, check_480b70ef33e5_26 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第二十八条　在已取得建设用地红线范围内进行改建、扩建的，建设单位或者个人应当向市城乡规划主管部门申请核定规划条件。市城乡规划主管部门应当自受理申请之日起二十日内作出决定。
建设单位或者个人应当在规划条件核定后一年内申请建设工程规划许可证。确需延期的，可以在期限届满前三十日内向市城乡规划主管部门提出申请，经批准可以延期一次，延长期限不得超过一年。未申请延期的，原核定规划条件的文件自行失效。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_480b70ef33e5_28 := remaining .day 20
theorem rule_480b70ef33e5_28 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_480b70ef33e5_28 .day 19, check_480b70ef33e5_28 .day 20, check_480b70ef33e5_28 .day 21, check_480b70ef33e5_28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第二十九条　以划拨方式提供国有土地使用权的建设项目，经有关主管部门批准、核准或者备案后，建设单位应当向市城乡规划主管部门申请建设用地规划许可证。市城乡规划主管部门应当自受理申请之日起二十日内作出决定。
以出让等有偿使用方式取得国有土地使用权的建设项目，建设单位应当持国有土地使用权有偿使用合同，向市城乡规划主管部门领取建设用地规划许可证。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_480b70ef33e5_29 := remaining .day 20
theorem rule_480b70ef33e5_29 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_480b70ef33e5_29 .day 19, check_480b70ef33e5_29 .day 20, check_480b70ef33e5_29 .day 21, check_480b70ef33e5_29 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第三十三条　建设单位或者个人依法进行临时建设的，应当持使用土地的有关证明文件、建设项目相关批准文件、施工图等材料向市城乡规划主管部门申请临时建设工程规划许可证。市城乡规划主管部门应当自受理申请之日起二十日内作出决定。
临时建设工程规划许可证有效期不得超过二年；确需延期的，可以申请延期一次，延长期限不得超过二年。临时建设工程规划许可证有效期满或者国家建设需要，建设单位或者个人应当负责无偿自行拆除。
临时建筑物不得超过两层，总高度不得超过七米，不得开发地下空间，并设置明显标识。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_480b70ef33e5_33 := remaining .day 20
theorem rule_480b70ef33e5_33 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_480b70ef33e5_33 .day 19, check_480b70ef33e5_33 .day 20, check_480b70ef33e5_33 .day 21, check_480b70ef33e5_33 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第三十四条　村（居）民在村庄规划区内进行住宅建设的，应当向村（居）民委员会提出建房申请。村（居）民委员会受理后，应当在本村（居）公示三十日。村（居）民委员会同意建设的，应当出具书面同意意见。
村（居）民应当将建房申请、村（居）民委员会的书面同意意见、使用土地的有关证明文件、住宅设计图件一并报镇人民政府、街道办事处审查。
使用原有宅基地建设的住宅项目规划许可，按照有关规定办理。其他的住宅建设项目，镇人民政府、街道办事处应当自受理申请之日起二十日内进行审查；符合规定要求的，由镇人民政府、街道办事处报送市城乡规划主管部门。市城乡规划主管部门应当自收到报送材料之日起十日内核发乡村建设规划许可证。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_480b70ef33e5_34 := remaining .day 20
theorem rule_480b70ef33e5_34 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_480b70ef33e5_34 .day 19, check_480b70ef33e5_34 .day 20, check_480b70ef33e5_34 .day 21, check_480b70ef33e5_34 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第三十五条　在村庄规划区内集体土地上进行乡镇企业、乡村公共设施和公益事业建设的，建设单位或者个人应当向村（居）民委员会提出建设申请。村（居）民委员会受理后，应当在本村公示三十日。村（居）民委员会同意建设的，应当出具书面同意意见。
建设单位或者个人应当将建设申请、村（居）民委员会的书面同意意见、使用土地的有关证明文件报市城乡规划主管部门。市城乡规划主管部门应当自受理申请之日起五日内依据村庄规划核定建设用地位置、建设范围、基础标高、建筑高度等规划条件。
建设单位或者个人应当依据规划条件向市城乡规划主管部门提交建设工程设计方案。建设工程设计方案符合村庄规划和规划条件的，市城乡规划主管部门应当自收到建设工程设计方案之日起二十日内核发乡村建设规划许可证。
在村庄规划区内国有土地上进行建设的，应当按照城市规划区内建设项目规划许可的程序，依据村庄规划办理规划许可手续。
日数余量 · 「自受理申请之日起五日内」
-/
def check_480b70ef33e5_35 := remaining .day 5
theorem rule_480b70ef33e5_35 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_480b70ef33e5_35 .day 4, check_480b70ef33e5_35 .day 5, check_480b70ef33e5_35 .day 6, check_480b70ef33e5_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第三十九条　建设单位或者个人在建设项目开工建设前，应当向市城乡规划主管部门申请验线。
建筑工程的基础施工达到设计标高时，建设单位或者个人应当通知原放线单位进行复测，经市规划主管部门验线合格后方可继续建设。
市城乡规划主管部门应当在受理申请之日起七日内向建设单位或者个人出具验线意见。经验线合格，建设单位或者个人方可开工建设。
日数余量 · 「七日内」
-/
def check_480b70ef33e5_39 := remaining .day 7
theorem rule_480b70ef33e5_39 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_480b70ef33e5_39 .day 6, check_480b70ef33e5_39 .day 7, check_480b70ef33e5_39 .day 8, check_480b70ef33e5_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第四十条　建设单位或者个人在组织建设工程竣工验收前，应当向市城乡规划主管部门申请核实规划条件，并提交建设工程规划许可证或者乡村建设规划许可证及附件、附图、竣工测绘报告、竣工图等资料。
市城乡规划主管部门应当自受理之日起十日内核实。经核实，建设项目符合规划条件的，应当出具规划条件核实意见，不符合规划条件的，应当提出书面整改意见。
未取得规划条件核实意见的建设项目，建设单位或者个人不得组织竣工验收，建设、交通主管部门不予办理建设工程竣工验收备案。
日数余量 · 「自受理之日起十日内」
-/
def check_480b70ef33e5_40 := remaining .day 10
theorem rule_480b70ef33e5_40 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_480b70ef33e5_40 .day 9, check_480b70ef33e5_40 .day 10, check_480b70ef33e5_40 .day 11, check_480b70ef33e5_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第五十五条　市城乡规划主管部门应当在规划信息公开平台将以下城乡规划信息，自形成或者批准之日起二十日内向社会公开：
（一）经依法制定和修改的城乡规划；
（二）规划许可的条件、程序和作出的许可决定；
（三）城乡规划实施的监督检查情况以及处理结果；
（四）其他依照法律、法规和国家有关规定应当主动公开的信息。
市城乡规划主管部门应当设立规划展示固定场所，并配备方便查询的设施、设备。
日数余量 · 「自形成或者批准之日起二十日内」
-/
def check_480b70ef33e5_55 := remaining .day 20
theorem rule_480b70ef33e5_55 (used : Nat) :
    (∃ r : Int, check_480b70ef33e5_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_480b70ef33e5_55 .day 19, check_480b70ef33e5_55 .day 20, check_480b70ef33e5_55 .day 21, check_480b70ef33e5_55 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第五十八条　违反本条例规定，未按照建设工程规划许可证或者乡村建设规划许可证的规定进行建设的，由城市管理行政执法部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处以违法部分建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者没收违法收入，可以并处违法部分建设工程造价百分之十以下的罚款。
前款所指尚可采取改正措施消除对规划实施的影响的违法建设工程，应当符合下列条件：
（一）处于城乡规划确定的建设用地范围内，且不影响控制性详细规划实施的；
（二）不危害公共安全、公共卫生，不影响基础设施和公共服务设施正常运行的；
（三）不违反城乡规划确定的生态环境、自然资源、历史文化遗产保护要求的；
（四）法律、法规和市人民政府规定的其他条件。
全部条件 · 「前款所指尚可采取改正措施消除对规划实施的影响的违法建设工程，应当符合下列条件：」
-/
def check_480b70ef33e5_58 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_480b70ef33e5_58 (x1 x2 x3 x4 : Bool) :
    check_480b70ef33e5_58 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_480b70ef33e5_58, and_assoc]
example : (check_480b70ef33e5_58 true true true true, check_480b70ef33e5_58 true true true false, check_480b70ef33e5_58 false true true true) =
    (true, false, false) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第六十条　违反本条例第三十九条第二款规定，未经建设工程复测，擅自继续建设的，由城市管理行政执法部门责令改正，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_480b70ef33e5_60 := inBand 1000000 5000000
theorem rule_480b70ef33e5_60 (fen : Nat) :
    check_480b70ef33e5_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_480b70ef33e5_60 999999, check_480b70ef33e5_60 1000000, check_480b70ef33e5_60 5000000, check_480b70ef33e5_60 5000001) =
    (false, true, true, false) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第六十二条　违反本条例第四十三条规定，建设工程竣工验收后，擅自改变建筑物、构筑物和其他设施使用功能影响城乡规划实施的，由城市管理行政执法部门责令限期改正，处以每平方米五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_480b70ef33e5_62 := inBand 5000 20000
theorem rule_480b70ef33e5_62 (fen : Nat) :
    check_480b70ef33e5_62 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_480b70ef33e5_62 4999, check_480b70ef33e5_62 5000, check_480b70ef33e5_62 20000, check_480b70ef33e5_62 20001) =
    (false, true, true, false) := by decide

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文
第二十三条　禁止下列影响市容环境卫生的行为：
（一）随地吐痰、便溺和乱扔果皮核、纸屑、烟蒂、饮料罐、包装物、口香糖等废弃物；
（二）乱倒垃圾、污水、粪便和随意抛弃动物尸体；
（三）向水域倾倒垃圾、粪便和非法倾倒废弃物；
（四）冲洗码头、趸船和船舶以及沿岸建（构）筑物时，将垃圾等废弃物冲（扫）入水域；
（五）随地填埋、焚烧垃圾和其他废弃物。
禁止行为 · 「禁止下列影响市容环境卫生的行为：」
-/
def check_d60bbb56fa37_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d60bbb56fa37_23 (x1 x2 x3 x4 x5 : Bool) :
    check_d60bbb56fa37_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d60bbb56fa37_23, and_assoc]
example : (check_d60bbb56fa37_23 false false false false false, check_d60bbb56fa37_23 false false false false true, check_d60bbb56fa37_23 true false false false false) =
    (false, true, true) := by decide

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文
第四十九条　违反本条例规定，有下列行为之一的，责令改正，对单位处以五千元以上五万元以下罚款，对个人处以一百元以上一千元以下罚款：
（一）从事车辆清洗、修理以及废品收购和废弃物收集、运输作业，不按照规定操作，致使污水外流或者废弃物向外散落的；
（二）餐饮业、单位食堂的餐厨垃圾排入雨水、污水排水管道或者与其他垃圾混倒的；
（三）生活垃圾处理场站未按照规定对进场垃圾进行登记、统计和消毒工作的。
任一情形 · 「违反本条例规定，有下列行为之一的，责令改正，对单位处以五千元以上五万元以下罚款，对个人处以一百元以上一千元以下罚款：」
-/
def check_d60bbb56fa37_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d60bbb56fa37_49 (x1 x2 x3 : Bool) :
    check_d60bbb56fa37_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d60bbb56fa37_49, and_assoc]
example : (check_d60bbb56fa37_49 false false false, check_d60bbb56fa37_49 false false true, check_d60bbb56fa37_49 true false false) =
    (false, true, true) := by decide

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文
第五十条　违反本条例规定，有以下行为之一的，按照以下规定予以处罚：
（一）市容环境卫生责任单位拒不签订市容环境卫生责任书，或者未落实市容环境卫生责任区的责任要求的，责令改正，拒不改正的，处以五百元以上二千元以下罚款；
（二）在城镇地区道路及其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物或者吊挂物品的，责令改正，拒不改正的，处以一百元以上一千元以下罚款；
（三）建筑工地车辆出入口未按照规定设置车辆冲洗设施的，责令改正，拒不改正的，处以一千元以上五千元以下罚款；
（四）进出建筑工地车辆夹带沙土，污染城市路面的，责令改正、采取补救措施，按照污染面积每平方米一百元处以罚款；
（五）未经批准在城镇地区擅自饲养家畜家禽影响市容环境卫生的，责令其限期改正，拒不改正的，予以没收，处以一百元以上一千元以下罚款；
（六）在城镇地区住宅楼、商住楼的顶部、窗外、阳台外和外墙立面外搭建鸽舍的，责令限期拆除，处以一百元以上一千元以下罚款；饲养鸽类影响市容环境卫生的，责令限期改正，处以一百元以上一千元以下罚款；
（七）未按照规定缴纳生活垃圾处理费的单位和个人，责令限期改正，逾期不改正的，对单位处以应缴生活垃圾处理费一倍以上三倍以下且不超过三万元罚款，对个人处以应缴生活垃圾处理费一倍以上三倍以下且不超过一千元罚款；
（八）未经批准擅自拆除垃圾转运站、公共厕所、道班房的，责令限期重建或者补建，拒不重建或者补建的，赔偿损失，处以一万元以上十万元以下罚款；
（九）未经批准从事城市生活垃圾经营性清扫、收集、运输、处置服务的，责令改正，处以三万元罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_d60bbb56fa37_50 := inBand 50000 200000
theorem rule_d60bbb56fa37_50 (fen : Nat) :
    check_d60bbb56fa37_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d60bbb56fa37_50 49999, check_d60bbb56fa37_50 50000, check_d60bbb56fa37_50 200000, check_d60bbb56fa37_50 200001) =
    (false, true, true, false) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文
第二十三条　在城市道路范围内禁止下列行为：
（一）机动车在桥梁或者非指定的城市道路上试刹车；
（二）擅自拆除、动迁、遮挡、更改城市道路工程设施和设备；
（三）擅自在桥梁、涵洞管理范围内进行各种工程施工作业、堆放物料、挖沙、采石、取土等；
（四）侵占桥面、桥孔，堵塞涵洞、隧道，或者进行其他影响桥涵、隧道安全和正常使用的活动；
（五）其他损害、侵占城市道路及其附属设施的行为。
禁止行为 · 「在城市道路范围内禁止下列行为：」
-/
def check_18b1a9e58074_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_18b1a9e58074_23 (x1 x2 x3 x4 x5 : Bool) :
    check_18b1a9e58074_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_18b1a9e58074_23, and_assoc]
example : (check_18b1a9e58074_23 false false false false false, check_18b1a9e58074_23 false false false false true, check_18b1a9e58074_23 true false false false false) =
    (false, true, true) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文
第三十三条　在城市排水设施管理范围内禁止下列行为：
（一）损坏、堵塞、侵占或者擅自移动城市排水设施；
（二）向城市排水设施倾倒土头、垃圾等固体废弃物；
（三）向城市排水设施排放灰浆、泥水、粪便或者其它杂物；
（四）向城市排水设施排放具有腐蚀性、有毒、易燃、易爆的物质和有害气体；
（五）雨、污水管道混接；
（六）擅自改变排水方向或排水设施结构，填高排水出口，设置障碍物影响出水口的排放流速和流量；
（七）擅自修建建筑物、构筑物或者其它设施；
（八）其它损坏城市排水设施的行为。
禁止行为 · 「在城市排水设施管理范围内禁止下列行为：」
-/
def check_18b1a9e58074_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_18b1a9e58074_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_18b1a9e58074_33 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_18b1a9e58074_33, and_assoc]
example : (check_18b1a9e58074_33 false false false false false false false false, check_18b1a9e58074_33 false false false false false false false true, check_18b1a9e58074_33 true false false false false false false false) =
    (false, true, true) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文
第四十三条　在城市防洪防海潮设施管理范围内禁止下列行为：
（一）开采砂石、取土、堆物作业；
（二）倾倒垃圾、废渣和其它可能造成淤塞、腐蚀及影响行洪、输水的物质；
（三）其它损坏城市防洪防海潮设施的行为。
禁止行为 · 「在城市防洪防海潮设施管理范围内禁止下列行为：」
-/
def check_18b1a9e58074_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_18b1a9e58074_43 (x1 x2 x3 : Bool) :
    check_18b1a9e58074_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_18b1a9e58074_43, and_assoc]
example : (check_18b1a9e58074_43 false false false, check_18b1a9e58074_43 false false true, check_18b1a9e58074_43 true false false) =
    (false, true, true) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文
第四十六条　禁止下列破坏城市道路照明设施的行为：
（一）损坏、偷取城市道路照明设施或者私自接用路灯电源；
（二）擅自迁移、拆除、改动城市道路照明设施；
（三）擅自在城市道路照明灯杆上设置广告牌、挂浮物，架设各类缆线；
（四）在城市道路照明设施旁堆放杂物、挖坑取土等有碍城市道路照明设施安全运行和正常维护。
禁止行为 · 「禁止下列破坏城市道路照明设施的行为：」
-/
def check_18b1a9e58074_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_18b1a9e58074_46 (x1 x2 x3 x4 : Bool) :
    check_18b1a9e58074_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_18b1a9e58074_46, and_assoc]
example : (check_18b1a9e58074_46 false false false false, check_18b1a9e58074_46 false false false true, check_18b1a9e58074_46 true false false false) =
    (false, true, true) := by decide

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文
第二十条　因历史原因使用归侨、侨眷私有房屋的使用人，有下列情形之一的，归侨、侨眷要求收回房屋，有关部门应予支持：
（一）已购得统建房的；
（二）已分配到住房或者有其它房源的；
（三）搬迁后又将房屋转给他人使用的；
（四）将房屋闲置六个月不居住的；
（五）其它无正当理由不搬迁的。
任一情形 · 「因历史原因使用归侨、侨眷私有房屋的使用人，有下列情形之一的，归侨、侨眷要求收回房屋，有关部门应予支持：」
-/
def check_7d9ddf058f06_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7d9ddf058f06_20 (x1 x2 x3 x4 x5 : Bool) :
    check_7d9ddf058f06_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7d9ddf058f06_20, and_assoc]
example : (check_7d9ddf058f06_20 false false false false false, check_7d9ddf058f06_20 false false false false true, check_7d9ddf058f06_20 true false false false false) =
    (false, true, true) := by decide

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文
第十八条　被督导单位和有关人员有下列情形之一的，由其主管机关对该单位给予通报批评，对直接责任人员和单位负责人，给予相应的行政处分：
（一）弄虚作假，蒙骗督导机构和督学的；
（二）拒不执行督导机构和督学的督导要求的；
（三）阻挠、抗拒督学依法行使职权的；
（四）打击、报复督学的；
（五）其他严重影响、妨碍教育督导工作的。
任一情形 · 「被督导单位和有关人员有下列情形之一的，由其主管机关对该单位给予通报批评，对直接责任人员和单位负责人，给予相应的行政处分：」
-/
def check_1a50c49f72fd_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1a50c49f72fd_18 (x1 x2 x3 x4 x5 : Bool) :
    check_1a50c49f72fd_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1a50c49f72fd_18, and_assoc]
example : (check_1a50c49f72fd_18 false false false false false, check_1a50c49f72fd_18 false false false false true, check_1a50c49f72fd_18 true false false false false) =
    (false, true, true) := by decide

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文
第十九条　督学有下列情形之一的，由其主管部门视情节轻重，给予相应的行政处分、撤销督学职务：
（一）利用职权谋取私利的；
（二）利用职权包庇他人或侵害他人合法权益的；
（三）超出本条例规定的职责权限和程序，干扰被督导单位正常教育工作秩序的；
（四）其他滥用职权的。
任一情形 · 「督学有下列情形之一的，由其主管部门视情节轻重，给予相应的行政处分、撤销督学职务：」
-/
def check_1a50c49f72fd_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1a50c49f72fd_19 (x1 x2 x3 x4 : Bool) :
    check_1a50c49f72fd_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1a50c49f72fd_19, and_assoc]
example : (check_1a50c49f72fd_19 false false false false, check_1a50c49f72fd_19 false false false true, check_1a50c49f72fd_19 true false false false) =
    (false, true, true) := by decide

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文
第十一条　有下列情形之一的，禁止利用无居民海岛：
（一）与本市海洋功能区划、无居民海岛保护与利用规划相抵触的；
（二）破坏无居民海岛及周围海域环境、资源、景观和生态平衡的；
（三）导致航道港区淤积及其他不利于港口建设发展的；
（四）法律、法规规定禁止开发利用的其他情形的。
任一情形 · 「有下列情形之一的，禁止利用无居民海岛：」
-/
def check_43da844c8fe7_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_43da844c8fe7_11 (x1 x2 x3 x4 : Bool) :
    check_43da844c8fe7_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_43da844c8fe7_11, and_assoc]
example : (check_43da844c8fe7_11 false false false false, check_43da844c8fe7_11 false false false true, check_43da844c8fe7_11 true false false false) =
    (false, true, true) := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文
第十三条　镇（街道）应当对申请人的家庭收入、家庭财产和家庭人口情况进行调查核实，以居民委员会、村民委员会为单位对申请人家庭经济状况调查结果进行民主评议，并予以公示，公示期不少于七天。
镇(街道)应当在收到申请之日起二十日内提出初审意见，并报区民政部门审批。
日数余量 · 「二十日内」
-/
def check_1ae0a8d58382_13 := remaining .day 20
theorem rule_1ae0a8d58382_13 (used : Nat) :
    (∃ r : Int, check_1ae0a8d58382_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1ae0a8d58382_13 .day 19, check_1ae0a8d58382_13 .day 20, check_1ae0a8d58382_13 .day 21, check_1ae0a8d58382_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文
第十四条　区民政部门应当在收到报送材料后十日内完成审批。
区民政部门决定批准的，应当向享受最低生活保障待遇的申请人（以下称"保障对象"）核发最低生活保障补助金领取证，并确定其最低生活保障补助金数额；决定不予批准的，应当书面通知申请人，并说明理由。
日数余量 · 「十日内」
-/
def check_1ae0a8d58382_14 := remaining .day 10
theorem rule_1ae0a8d58382_14 (used : Nat) :
    (∃ r : Int, check_1ae0a8d58382_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1ae0a8d58382_14 .day 9, check_1ae0a8d58382_14 .day 10, check_1ae0a8d58382_14 .day 11, check_1ae0a8d58382_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文
第十七条　区民政部门应当将审批结果通知镇（街道）以及居民委员会、村民委员会，并就保障对象的家庭收入、家庭财产、家庭人口情况以及保障金额等在其居住地予以公示。
单位或者个人对保障对象有异议的，可以向镇（街道）提出，也可以向区民政部门提出，受理部门应当进行调查，并在十五日内提出处理意见。
日数余量 · 「十五日内」
-/
def check_1ae0a8d58382_17 := remaining .day 15
theorem rule_1ae0a8d58382_17 (used : Nat) :
    (∃ r : Int, check_1ae0a8d58382_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1ae0a8d58382_17 .day 14, check_1ae0a8d58382_17 .day 15, check_1ae0a8d58382_17 .day 16, check_1ae0a8d58382_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文
第五十三条　船舶有下列情形之一的，由海事机构责令改正，并对船舶经营人或者所有人处五千元以上一万元以下罚款；对船长处二千元以上一万元以下罚款，情节严重的，扣留船员适任证书六个月：
（一）违反本条例第八条、第三十三条、第三十四条规定，船舶未服从特殊情况下海事机构指挥的；
（二）违反本条例第九条第二款、第十条第二款、第十条第三款规定，船舶未遵守通航规定航行的；
（三）违反本条例第十三条规定，从事客运的船舶未在显著位置标明乘客定额或者在客舱及人员通道堆放货物的；未经核准载客的船舶载客的；
（四）违反本条例第三十条规定，滚装船舶未按照规定合理配载、绑扎、系固的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_476dde04e2fc_53 := inBand 500000 1000000
theorem rule_476dde04e2fc_53 (fen : Nat) :
    check_476dde04e2fc_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_476dde04e2fc_53 499999, check_476dde04e2fc_53 500000, check_476dde04e2fc_53 1000000, check_476dde04e2fc_53 1000001) =
    (false, true, true, false) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文
第五十四条　违反本条例第二十四条第二款规定，在锚地、掉头区等通航水域和交通管制区、禁锚区、施工作业区内进行捕捞或者养殖的，由海事机构责令限期改正；逾期不改正的，对有关责任人处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_476dde04e2fc_54 := inBand 300000 1000000
theorem rule_476dde04e2fc_54 (fen : Nat) :
    check_476dde04e2fc_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_476dde04e2fc_54 299999, check_476dde04e2fc_54 300000, check_476dde04e2fc_54 1000000, check_476dde04e2fc_54 1000001) =
    (false, true, true, false) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文
第五十五条　违反本条例第二十七条规定，使用遇险和安全频道进行与遇险和安全呼叫无关通话的，由海事机构对有关责任人处三千元以上一万元以下罚款；情节严重的，扣留船员适任证书六个月。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_476dde04e2fc_55 := inBand 300000 1000000
theorem rule_476dde04e2fc_55 (fen : Nat) :
    check_476dde04e2fc_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_476dde04e2fc_55 299999, check_476dde04e2fc_55 300000, check_476dde04e2fc_55 1000000, check_476dde04e2fc_55 1000001) =
    (false, true, true, false) := by decide

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文
第十一条　在海域养殖功能区内从事养殖的，向区渔业行政主管部门申请，经初审和市渔业、海洋行政主管部门复审，报市人民政府批准核发养殖证后，依法申领不动产权属证书，确认海域使用权。
市人民政府在必要时可授权区人民政府核发养殖证。
对使用海域从事养殖的申请，自接到申请的全部资料之日起三十日内作出批准或者不批准的决定。对不批准的，向申请人书面说明理由。
经批准使用海域从事养殖的，由渔业行政主管部门收取海域使用金，海域使用金可依照有关规定减收或者免收。
日数余量 · 「自接到申请的全部资料之日起三十日内」
-/
def check_f2cb1e6fbf80_11 := remaining .day 30
theorem rule_f2cb1e6fbf80_11 (used : Nat) :
    (∃ r : Int, check_f2cb1e6fbf80_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f2cb1e6fbf80_11 .day 29, check_f2cb1e6fbf80_11 .day 30, check_f2cb1e6fbf80_11 .day 31, check_f2cb1e6fbf80_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文
第十六条　已取得海域使用权的单位和个人不得擅自改变经批准的海域用途；确需改变的，应当在符合海洋功能区划的前提下，向原批准用海的人民政府提出申请。属于市人民政府批准的，应当在三十日内给予答复。获准改变海域用途的，应当办理变更登记。未经批准，不得擅自改变海域用途。
日数余量 · 「三十日内」
-/
def check_f2cb1e6fbf80_16 := remaining .day 30
theorem rule_f2cb1e6fbf80_16 (used : Nat) :
    (∃ r : Int, check_f2cb1e6fbf80_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f2cb1e6fbf80_16 .day 29, check_f2cb1e6fbf80_16 .day 30, check_f2cb1e6fbf80_16 .day 31, check_f2cb1e6fbf80_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文
第三十五条　违反本规定第十二条第二款，在厦门海域开采海砂的，由市海洋发展部门、海警机构按照各自职责责令停止开采、限期采取补救措施，处货值金额一倍以上十倍以下的罚款，货值金额不足十万元的，处十万元以上一百万元以下的罚款；在严格保护岸线范围内开采海砂的，处货值金额二倍以上二十倍以下的罚款，货值金额不足十万元的，处二十万元以上二百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_e3ad5a99602b_35 := inBand 10000000 100000000
theorem rule_e3ad5a99602b_35 (fen : Nat) :
    check_e3ad5a99602b_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_e3ad5a99602b_35 9999999, check_e3ad5a99602b_35 10000000, check_e3ad5a99602b_35 100000000, check_e3ad5a99602b_35 100000001) =
    (false, true, true, false) := by decide

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文
第三十六条　违反本规定第十五条第一款，向开放水域投放水生外来种、杂交种等不符合生态要求的水生生物的，由市海洋发展部门责令停止投放、限期采取补救措施，没收用于投放的水生生物，对投放者可以并处一万元以上五万元以下的罚款；逾期未采取补救措施的，由市海洋发展部门依法代为采取补救措施，所需费用由违法者承担。
违反本规定第十五条第三款，开展规模性放流活动未按照规定提前报告增殖放流事项的，由市海洋发展部门责令改正，处一千元以上五千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e3ad5a99602b_36 := inBand 1000000 5000000
theorem rule_e3ad5a99602b_36 (fen : Nat) :
    check_e3ad5a99602b_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e3ad5a99602b_36 999999, check_e3ad5a99602b_36 1000000, check_e3ad5a99602b_36 5000000, check_e3ad5a99602b_36 5000001) =
    (false, true, true, false) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第九条　建设单位在物业管理区域符合召开首次业主大会会议的法定条件后三十日内，应当向物业所在地的街道办事处（镇人民政府）提交成立业主大会的书面报告；建设单位未提交书面报告的，业主可以以书面形式向物业所在地的街道办事处（镇人民政府）提出成立业主大会的请求。
建设单位应当承担首次业主大会成立所需的经费，并协助街道办事处（镇人民政府）组织召开首次业主大会会议。
日数余量 · 「三十日内」
-/
def check_19c266686d9d_9 := remaining .day 30
theorem rule_19c266686d9d_9 (used : Nat) :
    (∃ r : Int, check_19c266686d9d_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_19c266686d9d_9 .day 29, check_19c266686d9d_9 .day 30, check_19c266686d9d_9 .day 31, check_19c266686d9d_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第十条　街道办事处（镇人民政府）应当在收到书面报告或者请求之日起三十日内，负责组织成立首次业主大会筹备组（以下简称筹备组）。
筹备组由街道办事处（镇人民政府）、社区居民委员会、建设单位和业主代表组成。
日数余量 · 「三十日内」
-/
def check_19c266686d9d_10 := remaining .day 30
theorem rule_19c266686d9d_10 (used : Nat) :
    (∃ r : Int, check_19c266686d9d_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_19c266686d9d_10 .day 29, check_19c266686d9d_10 .day 30, check_19c266686d9d_10 .day 31, check_19c266686d9d_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第三十八条　前期物业服务企业依法利用物业共用部位、共用设施设备进行经营的，应当将扣除物业服务企业对物业共用部位、共用设施设备的经营管理费用后的经营收入，自收到之日起三十日内存入专项维修资金专户，经营管理费用支出不得超过经营收入的百分之三十。
业主委员会成立后，可以将物业共用部位、共用设施设备委托给物业服务企业进行经营管理。扣除物业服务企业对物业共用部位、共用设施设备的经营管理费用后的经营收入存入市建设行政主管部门设立的专户，经业主大会决定，可以用于抵扣业主的物业管理费用以及业主大会决定的其他事项的支出。
日数余量 · 「自收到之日起三十日内」
-/
def check_19c266686d9d_38 := remaining .day 30
theorem rule_19c266686d9d_38 (used : Nat) :
    (∃ r : Int, check_19c266686d9d_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_19c266686d9d_38 .day 29, check_19c266686d9d_38 .day 30, check_19c266686d9d_38 .day 31, check_19c266686d9d_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第四十一条　建设单位违反本规定第八条第一款规定的，由区建设行政主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_19c266686d9d_41 := inBand 1000000 3000000
theorem rule_19c266686d9d_41 (fen : Nat) :
    check_19c266686d9d_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_19c266686d9d_41 999999, check_19c266686d9d_41 1000000, check_19c266686d9d_41 3000000, check_19c266686d9d_41 3000001) =
    (false, true, true, false) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第四十三条　违反本规定第二十七条第二款规定的，由城市管理行政执法部门责令其限期改正，可以处以二万元以上五万元以下的罚款；拒不改正的，由城市管理行政执法部门依法申请人民法院强制执行。
对危及建筑物安全、改变建筑设计使用功能或者附有违法建筑并结构相连的房屋，城市管理行政执法部门应当同时通知市土地房产行政主管部门依法处理。对违法建造严重违反规划、影响市容市貌或者利用建筑物共有部分违法建造的，依法予以强制拆除。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_19c266686d9d_43 := inBand 2000000 5000000
theorem rule_19c266686d9d_43 (fen : Nat) :
    check_19c266686d9d_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_19c266686d9d_43 1999999, check_19c266686d9d_43 2000000, check_19c266686d9d_43 5000000, check_19c266686d9d_43 5000001) =
    (false, true, true, false) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第四十四条　物业服务企业违反本规定第二十七条第三款规定的，由城市管理行政执法部门责令其改正；造成严重后果的，可以处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_19c266686d9d_44 := inBand 100000 500000
theorem rule_19c266686d9d_44 (fen : Nat) :
    check_19c266686d9d_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_19c266686d9d_44 99999, check_19c266686d9d_44 100000, check_19c266686d9d_44 500000, check_19c266686d9d_44 500001) =
    (false, true, true, false) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第四十五条　施工单位违反本规定第二十八条规定的，由城市管理行政执法部门责令改正；拒不改正的，可以处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_19c266686d9d_45 := inBand 1000000 3000000
theorem rule_19c266686d9d_45 (fen : Nat) :
    check_19c266686d9d_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_19c266686d9d_45 999999, check_19c266686d9d_45 1000000, check_19c266686d9d_45 3000000, check_19c266686d9d_45 3000001) =
    (false, true, true, false) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第四十七条　物业服务企业违反本规定第三十条规定的，由城市管理行政执法部门责令改正，可以处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_19c266686d9d_47 := inBand 500000 2000000
theorem rule_19c266686d9d_47 (fen : Nat) :
    check_19c266686d9d_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_19c266686d9d_47 499999, check_19c266686d9d_47 500000, check_19c266686d9d_47 2000000, check_19c266686d9d_47 2000001) =
    (false, true, true, false) := by decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文
第十二条　生态环境主管部门、城市管理行政执法部门和其他负有生态环境保护监督管理职能的部门应当加强监督管理，发现违反生态环境法律、法规的，应当予以制止，并依法予以处理；不属于本部门职责范围的，应当在三日内移送有关部门处理。有关部门应当在法定期限内处理，并将处理情况反馈相关行政管理部门。
城市管理行政执法部门需要对生态环境保护和污染防治行政执法中的专门性问题进行认定、解释或者作技术鉴定且第三方机构无法提供的，可以依法请求有关部门提供行政协助，被请求部门应当按照规定提供行政协助。
日数余量 · 「三日内」
-/
def check_993539fdd7ec_12 := remaining .day 3
theorem rule_993539fdd7ec_12 (used : Nat) :
    (∃ r : Int, check_993539fdd7ec_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_993539fdd7ec_12 .day 2, check_993539fdd7ec_12 .day 3, check_993539fdd7ec_12 .day 4, check_993539fdd7ec_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文
第五十九条　有下列行为之一的，由市生态环境主管部门分别按照下列规定予以处罚：
（一）违反本条例第四十二条规定，产生含挥发性有机物废气的生产和服务活动，未在密闭空间或者设备中进行的，未按照规定安装、使用污染防治设施的，或者未采取废气逸散控制措施以及其他有效措施减少废气排放的，责令改正，处二万元以上二十万元以下的罚款，拒不改正的，责令停产整治；
（二）违反本条例第四十三条规定，从事服装干洗、机动车维修等服务活动，未设置异味和废气处理装置等污染防治设施并保持正常使用的，责令改正，处二千元以上二万元以下的罚款，拒不改正的，责令停业整治；
（三）违反本条例第五十三条第二款规定，实行排污许可重点管理和其他法定的应当披露生态环境信息的企业事业单位和其他生产经营者不依法公开或者不如实公开污染物排放信息、温室气体排放信息等生态环境信息的，责令改正，处二万元以上二十万元以下的罚款，拒不改正的，责令限制生产、停产整治，并公告上述生态环境信息。
违反本条例第二十八条第三款、第三十一条第一款和第三十二条第二款规定的，由市生态环境主管部门依法予以处罚。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_993539fdd7ec_59 := inBand 200000 2000000
theorem rule_993539fdd7ec_59 (fen : Nat) :
    check_993539fdd7ec_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_993539fdd7ec_59 199999, check_993539fdd7ec_59 200000, check_993539fdd7ec_59 2000000, check_993539fdd7ec_59 2000001) =
    (false, true, true, false) := by decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文
第六十条　有下列行为之一的，由城市管理行政执法部门分别按照下列规定予以处罚：
（一）违反本条例第三十六条第一款、第二款、第三款、第四款规定，未采取有效防护措施的，责令改正，处一万元以上十万元以下的罚款，拒不改正的，责令停工整治；
（二）违反本条例第三十八条第一款规定，在畜禽禁养区内从事规模化畜禽养殖的，责令停止违法行为，拒不停止违法行为的，处三万元以上十万元以下的罚款，并报经区人民政府批准，责令拆除或者关闭；
（三）违反本条例第三十九条第一款规定，露天烧烤食品或者为露天烧烤食品提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款，拒不改正的，处五千元以上二万元以下的罚款；
（四）违反本条例第四十条第二款规定，在禁设场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，责令改正，拒不改正的，予以关闭，并对餐饮业经营者处一万元以上十万元以下的罚款，对提供场所的处一万元以上五万元以下罚款；
（五）违反本条例第四十四条第一款规定，禁止时段在噪声敏感建筑物集中区域从事噪声、振动超标的经营、作业的，责令停止违法行为，限期改正，处二万元以上十万元以下的罚款，拒不改正的，可以责令暂停作业；
（六）违反本条例第四十四条第二款规定，未按照规定取得连续进行建设施工作业证明的，责令停止违法行为，限期改正，处二万元以上十万元以下的罚款，拒不改正的，可以责令暂停作业；
（七）违反本条例第四十四条第三款规定，中、高考前十五日内和考试期间在居住区、文教区以及居住、商业、工业混杂区从事产生噪声、振动超标活动的，责令停止违法行为，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款；
（八）违反本条例第四十五条第二款规定，在城市建成区的居民住宅楼（包括商住综合楼的住宅部分）从事产生噪声、振动的生产经营活动或者在商住综合楼新设可能产生噪声、振动超标的项目的，责令停止违法行为，限期改正，处二万元以上十万元以下的罚款，拒不改正的，可以责令暂停作业。
违反本条例第四十一条、第四十五条第三款、第四十六条第二款规定的，由城市管理行政执法部门依法予以处罚。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_993539fdd7ec_60 := inBand 3000000 10000000
theorem rule_993539fdd7ec_60 (fen : Nat) :
    check_993539fdd7ec_60 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_993539fdd7ec_60 2999999, check_993539fdd7ec_60 3000000, check_993539fdd7ec_60 10000000, check_993539fdd7ec_60 10000001) =
    (false, true, true, false) := by decide

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文
第九条　砂、石、土采矿权出让，由市资源规划管理部门与采矿权人签订采矿权出让合同，采矿权人必须按照出让合同约定，支付采矿权出让收益。市资源规划管理部门在采矿权人支付采矿权出让收益后十日内，为采矿权人发放采矿许可证。
日数余量 · 「十日内」
-/
def check_ec0c86a69adf_9 := remaining .day 10
theorem rule_ec0c86a69adf_9 (used : Nat) :
    (∃ r : Int, check_ec0c86a69adf_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ec0c86a69adf_9 .day 9, check_ec0c86a69adf_9 .day 10, check_ec0c86a69adf_9 .day 11, check_ec0c86a69adf_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第十五条　具有下列情形之一的，不得申请社会保障性住房：
（一）申请之日前五年内有房产转让行为的；
（二）通过购买商品房取得本市户籍未满十五年的；
（三）作为商品房委托代理人或者通过投靠子女取得本市户籍未满十年的；
（四）已领取拆迁公有住房安置补偿金未退还的；
（五）市人民政府规定的其他情形。
任一情形 · 「具有下列情形之一的，不得申请社会保障性住房：」
-/
def check_8714938a5e45_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8714938a5e45_15 (x1 x2 x3 x4 x5 : Bool) :
    check_8714938a5e45_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8714938a5e45_15, and_assoc]
example : (check_8714938a5e45_15 false false false false false, check_8714938a5e45_15 false false false false true, check_8714938a5e45_15 true false false false false) =
    (false, true, true) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第十九条　申请社会保障性住房，按照下列程序办理：
（一）申请社会保障性住房的家庭，由申请人向户籍所在地街道办事处（镇人民政府）提出申请。申报材料符合规定的，街道办事处（镇人民政府）应当予以受理。街道办事处（镇人民政府）对申请家庭的人口、户籍、收入（资产）、住房等情况进行调查核实并在社区内公示，公示期不少于七日；
（二）街道办事处（镇人民政府）对申请材料及申请家庭收入（资产）、家庭住房状况是否符合规定条件进行审查，并将申请材料及初审意见报送区住房保障行政管理部门。区住房保障行政管理部门按照规定程序进行复审后报送市住房保障行政管理部门；
（三）市住房保障行政管理部门对申请家庭进行审核，公安、民政、国土房产、税务等有关部门应当予以协助。市住房保障行政管理部门将审核结果通过指定的报纸、网站公示七日，经公示无异议或者异议不成立的，确认社会保障性住房轮候资格。对不符合条件的，书面通知申请人并说明理由。申请人对审核结果有异议的，可以向市住房保障行政管理部门申请复核，市住房保障行政管理部门应当在十五日内将复核结果书面通知申请人。
日数余量 · 「十五日内」
-/
def check_8714938a5e45_19 := remaining .day 15
theorem rule_8714938a5e45_19 (used : Nat) :
    (∃ r : Int, check_8714938a5e45_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8714938a5e45_19 .day 14, check_8714938a5e45_19 .day 15, check_8714938a5e45_19 .day 16, check_8714938a5e45_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第二十一条　属于住房困难的最低生活保障家庭、分散供养的特困人员应当优先分配。
有下列情形之一的住房困难家庭，在轮候时予以适当优先分配：
（一）孤寡老人；
（二）申请家庭成员中有属于残疾、重点优抚对象、获得市级以上见义勇为表彰、特殊贡献奖励、劳动模范称号的；
（三）申请家庭成员中有在服兵役期间荣立二等功、战时荣立三等功以上的；
（四）国家规定其他应予优先情形的。
任一情形 · 「有下列情形之一的住房困难家庭，在轮候时予以适当优先分配：」
-/
def check_8714938a5e45_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8714938a5e45_21 (x1 x2 x3 x4 : Bool) :
    check_8714938a5e45_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8714938a5e45_21, and_assoc]
example : (check_8714938a5e45_21 false false false false, check_8714938a5e45_21 false false false true, check_8714938a5e45_21 true false false false) =
    (false, true, true) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第二十二条　有下列情形之一的申请家庭，可以予以单列分配：
（一）居住在危房的；
（二）居住在已退的侨房、信托代管房等落实政策住房的；
（三）居住在已确定拆迁范围内的住房且不符合安置条件的。
任一情形 · 「有下列情形之一的申请家庭，可以予以单列分配：」
-/
def check_8714938a5e45_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8714938a5e45_22 (x1 x2 x3 : Bool) :
    check_8714938a5e45_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8714938a5e45_22, and_assoc]
example : (check_8714938a5e45_22 false false false, check_8714938a5e45_22 false false true, check_8714938a5e45_22 true false false) =
    (false, true, true) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第三十八条　申请家庭现有住房属于政府优惠政策住房的，应当在社会保障性住房交房后六十日内退出其原有的政府优惠政策住房，由市住房保障行政管理部门收回。
日数余量 · 「六十日内」
-/
def check_8714938a5e45_38 := remaining .day 60
theorem rule_8714938a5e45_38 (used : Nat) :
    (∃ r : Int, check_8714938a5e45_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8714938a5e45_38 .day 59, check_8714938a5e45_38 .day 60, check_8714938a5e45_38 .day 61, check_8714938a5e45_38 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第四十二条　违反本条例规定，对弄虚作假、隐瞒家庭收入（资产）和住房条件骗取社会保障性住房的，收回房屋、没收违法所得，并处一万元以上三万元以下罚款。对出具虚假证明的，依法追究相关责任人的责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8714938a5e45_42 := inBand 1000000 3000000
theorem rule_8714938a5e45_42 (fen : Nat) :
    check_8714938a5e45_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8714938a5e45_42 999999, check_8714938a5e45_42 1000000, check_8714938a5e45_42 3000000, check_8714938a5e45_42 3000001) =
    (false, true, true, false) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第四十三条　违反本条例规定，出租、转租、转借、调换、经营、转让社会保障性住房的，改变房屋用途，擅自装修，损毁、破坏、改变房屋结构和配套设施的，责令限期改正，没收违法所得，并对相关责任人处二千元以上一万元以下罚款，对其中损毁、破坏房屋承重结构的，处五万元罚款；拒不改正的，收回房屋。
违反本条例规定，社会保障性住房承租户在接到办理入住手续通知后二个月内未办理手续并入住的，取消其承租资格；承租的社会保障性住房无故连续空置超过六个月的，收回房屋。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8714938a5e45_43 := inBand 200000 1000000
theorem rule_8714938a5e45_43 (fen : Nat) :
    check_8714938a5e45_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8714938a5e45_43 199999, check_8714938a5e45_43 200000, check_8714938a5e45_43 1000000, check_8714938a5e45_43 1000001) =
    (false, true, true, false) := by decide

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文
第三十七条　违反本条例第十七条规定，市级重点用能单位未按时报送能源利用状况报告或者报告内容不实的，由市节能行政主管部门责令限期改正；逾期不改正的，处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_ea9fad361c4a_37 := inBand 2000000 5000000
theorem rule_ea9fad361c4a_37 (fen : Nat) :
    check_ea9fad361c4a_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_ea9fad361c4a_37 1999999, check_ea9fad361c4a_37 2000000, check_ea9fad361c4a_37 5000000, check_ea9fad361c4a_37 5000001) =
    (false, true, true, false) := by decide

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文
第三十九条　违反本条例第十九条规定，市级重点用能单位未设立能源管理岗位、聘任能源管理负责人，或者未向市节能行政主管部门备案的，由市节能行政主管部门责令改正；拒不改正的，处以二万元以上三万元以下罚款。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_ea9fad361c4a_39 := inBand 2000000 3000000
theorem rule_ea9fad361c4a_39 (fen : Nat) :
    check_ea9fad361c4a_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_ea9fad361c4a_39 1999999, check_ea9fad361c4a_39 2000000, check_ea9fad361c4a_39 3000000, check_ea9fad361c4a_39 3000001) =
    (false, true, true, false) := by decide

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文
第十一条　在风景名胜资源保护范围内，禁止下列行为：
（一）侵占风景名胜资源；
（二）擅自建造各种建（构）筑物；
（三）擅自在山石、摩崖、构筑物上题刻、拓印；
（四）擅自采集标本、野生药材和林副产品；
（五）伤害、捕猎野生动物；
（六）放牧、饲养家禽家畜；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在风景名胜资源保护范围内，禁止下列行为：」
-/
def check_7f80dd1bf002_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7f80dd1bf002_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7f80dd1bf002_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7f80dd1bf002_11, and_assoc]
example : (check_7f80dd1bf002_11 false false false false false false false, check_7f80dd1bf002_11 false false false false false false true, check_7f80dd1bf002_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文
第九条　申报厦门老字号的商事主体应当具备下列条件：
（一）在本市登记设立、经营状况良好且具有可持续发展能力；
（二）字号或者商标传承不少于三十年；
（三）具有注册商标的所有权；
（四）具有传承独特的产品、技艺或者服务；
（五）具有传统文化背景、地域特色、历史积淀和文化底蕴；
（六）具有良好的商业信誉，得到社会广泛认同和赞誉。
全部条件 · 「申报厦门老字号的商事主体应当具备下列条件：」
-/
def check_43d34c56fa59_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_43d34c56fa59_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_43d34c56fa59_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_43d34c56fa59_9, and_assoc]
example : (check_43d34c56fa59_9 true true true true true true, check_43d34c56fa59_9 true true true true true false, check_43d34c56fa59_9 false true true true true true) =
    (true, false, false) := by decide

end LocalLaw.Supplement
