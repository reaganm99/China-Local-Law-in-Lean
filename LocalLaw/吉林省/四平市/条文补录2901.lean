import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第三十五条（节选）　市人民政府、市中级人民法院、市人民检察院、有关的专门委员会以及各县（市）区人大常务委员会，可以向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_3315e9bdf69c_35 : Rule := ⟨"市人民政府、市中级人民法院、市人民检察院、有关的专门委员会以及各县（市）区人大常务委员会，", .permission, none, "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_3315e9bdf69c_35 (e : Evidence) (c : Claim) :
    review check_3315e9bdf69c_35 e c = .matched ↔ matchesRule check_3315e9bdf69c_35 e c :=
  matches_iff check_3315e9bdf69c_35 e c
example : tests check_3315e9bdf69c_35 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第十三条（节选）　住宅小区专用停车场在满足业主停车需求前提下，可以依法向社会公众提供停车服务。
可选程序对象核对
-/
def check_c5f4d9d4e108_13 : Rule := ⟨"住宅小区专用停车场在满足业主停车需求前提下，", .permission, some "依法", "社会公众", "提供", "停车服务"⟩
theorem rule_c5f4d9d4e108_13 (e : Evidence) (c : Claim) :
    review check_c5f4d9d4e108_13 e c = .matched ↔ matchesRule check_c5f4d9d4e108_13 e c :=
  matches_iff check_c5f4d9d4e108_13 e c
example : tests check_c5f4d9d4e108_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第十四条（节选）　公共停车场应当向社会公众提供二十四小时停车服务。
义务接收对象核对
-/
def check_c5f4d9d4e108_14 : Rule := ⟨"公共停车场", .obligation, none, "社会公众", "提供", "二十四小时停车服务"⟩
theorem rule_c5f4d9d4e108_14 (e : Evidence) (c : Claim) :
    review check_c5f4d9d4e108_14 e c = .matched ↔ matchesRule check_c5f4d9d4e108_14 e c :=
  matches_iff check_c5f4d9d4e108_14 e c
example : tests check_c5f4d9d4e108_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
