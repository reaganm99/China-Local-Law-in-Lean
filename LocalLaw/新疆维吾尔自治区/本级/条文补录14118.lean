import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十五条（节选）　遇有突发危及安全的情况，城市轨道交通等公共运输工具驾驶员、车站行车人员、地下空间管理等人员应当及时向主管部门报告，
义务接收对象核对
-/
def check_be94c747ad50_35 : Rule := ⟨"遇有突发危及安全的情况，城市轨道交通等公共运输工具驾驶员、车站行车人员、地下空间管理等人员", .obligation, some "及时", "主管部门", "报告", ""⟩
theorem rule_be94c747ad50_35 (e : Evidence) (c : Claim) :
    review check_be94c747ad50_35 e c = .matched ↔ matchesRule check_be94c747ad50_35 e c :=
  matches_iff check_be94c747ad50_35 e c
example : tests check_be94c747ad50_35 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
