import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第二十二条（节选）　本市行政区域内发生的专利纠纷，当事人可以向人民法院提起诉讼，
可选程序对象核对
-/
def check_fdfd0380d46d_22 : Rule := ⟨"本市行政区域内发生的专利纠纷，当事人", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_fdfd0380d46d_22 (e : Evidence) (c : Claim) :
    review check_fdfd0380d46d_22 e c = .matched ↔ matchesRule check_fdfd0380d46d_22 e c :=
  matches_iff check_fdfd0380d46d_22 e c
example : tests check_fdfd0380d46d_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十三条（节选）　市人民代表大会闭会期间，常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，可以向市人民代表大会常务委员会提出属于常务委员会职权驻范围内的地方性法规案。
可选程序对象核对
-/
def check_e5f148387d01_13 : Rule := ⟨"市人民代表大会闭会期间，常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，", .permission, none, "市人民代表大会常务委员会", "提出", "属于常务委员会职权驻范围内的地方性法规案"⟩
theorem rule_e5f148387d01_13 (e : Evidence) (c : Claim) :
    review check_e5f148387d01_13 e c = .matched ↔ matchesRule check_e5f148387d01_13 e c :=
  matches_iff check_e5f148387d01_13 e c
example : tests check_e5f148387d01_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第二十四条（节选）　公众有权向水行政主管部门、卫生健康主管部门查询饮用水水质情况，
权利行使对象核对
-/
def check_91bbf04d9f30_24 : Rule := ⟨"公众", .right, none, "水行政主管部门、卫生健康主管部门", "查询", "饮用水水质情况"⟩
theorem rule_91bbf04d9f30_24 (e : Evidence) (c : Claim) :
    review check_91bbf04d9f30_24 e c = .matched ↔ matchesRule check_91bbf04d9f30_24 e c :=
  matches_iff check_91bbf04d9f30_24 e c
example : tests check_91bbf04d9f30_24 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
