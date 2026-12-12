import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二十六条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_5d22049e413e_26 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_5d22049e413e_26 (e : Evidence) (c : Claim) :
    review check_5d22049e413e_26 e c = .matched ↔ matchesRule check_5d22049e413e_26 e c :=
  matches_iff check_5d22049e413e_26 e c
example : tests check_5d22049e413e_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第六十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及本市县（市）区人民代表大会常务委员会，可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_5d22049e413e_65 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及本市县（市）区人民代表大会常务委员会，", .permission, some "书面", "市人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_5d22049e413e_65 (e : Evidence) (c : Claim) :
    review check_5d22049e413e_65 e c = .matched ↔ matchesRule check_5d22049e413e_65 e c :=
  matches_iff check_5d22049e413e_65 e c
example : tests check_5d22049e413e_65 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第二十八条（节选）　用户有用热需求的，应当向供热单位提出申请，
义务接收对象核对
-/
def check_f36863c622a0_28 : Rule := ⟨"用户有用热需求的，", .obligation, none, "供热单位", "提出", "申请"⟩
theorem rule_f36863c622a0_28 (e : Evidence) (c : Claim) :
    review check_f36863c622a0_28 e c = .matched ↔ matchesRule check_f36863c622a0_28 e c :=
  matches_iff check_f36863c622a0_28 e c
example : tests check_f36863c622a0_28 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第七条（节选）　任何单位和个人有享受良好市容和环境卫生的权利，发现有损害市容和环境卫生的行为的，有权向环境卫生等主管部门举报。
权利行使对象核对
-/
def check_91534527b6ac_7 : Rule := ⟨"任何单位和个人有享受良好市容和环境卫生的权利，发现有损害市容和环境卫生的行为的，", .right, none, "环境卫生等主管部门", "举报", ""⟩
theorem rule_91534527b6ac_7 (e : Evidence) (c : Claim) :
    review check_91534527b6ac_7 e c = .matched ↔ matchesRule check_91534527b6ac_7 e c :=
  matches_iff check_91534527b6ac_7 e c
example : tests check_91534527b6ac_7 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
