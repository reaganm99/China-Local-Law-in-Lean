import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第五十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会，可以向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_84393de6381b_52 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会，", .permission, none, "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_84393de6381b_52 (e : Evidence) (c : Claim) :
    review check_84393de6381b_52 e c = .matched ↔ matchesRule check_84393de6381b_52 e c :=
  matches_iff check_84393de6381b_52 e c
example : tests check_84393de6381b_52 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第九条（节选）　公民、法人和其他组织可以向所在地旗（市、区）级以上人民政府文化主管部门推荐非物质文化遗产代表性传承人，
可选程序对象核对
-/
def check_091e3df74af0_9 : Rule := ⟨"公民、法人和其他组织", .permission, none, "所在地旗（市、区）级以上人民政府文化主管部门", "推荐", "非物质文化遗产代表性传承人"⟩
theorem rule_091e3df74af0_9 (e : Evidence) (c : Claim) :
    review check_091e3df74af0_9 e c = .matched ↔ matchesRule check_091e3df74af0_9 e c :=
  matches_iff check_091e3df74af0_9 e c
example : tests check_091e3df74af0_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
