import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十六条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_bfd4409ecff7_26 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_bfd4409ecff7_26 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_26 e c = .matched ↔ matchesRule check_bfd4409ecff7_26 e c :=
  matches_iff check_bfd4409ecff7_26 e c
example : tests check_bfd4409ecff7_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_bfd4409ecff7_30 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_bfd4409ecff7_30 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_30 e c = .matched ↔ matchesRule check_bfd4409ecff7_30 e c :=
  matches_iff check_bfd4409ecff7_30 e c
example : tests check_bfd4409ecff7_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十七条（节选）　新制定的地方性法规实施一年后，市人民政府等实施主体应当向常务委员会报告地方性法规执行情况。
义务接收对象核对
-/
def check_bfd4409ecff7_77 : Rule := ⟨"新制定的地方性法规实施一年后，市人民政府等实施主体", .obligation, none, "常务委员会", "报告", "地方性法规执行情况"⟩
theorem rule_bfd4409ecff7_77 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_77 e c = .matched ↔ matchesRule check_bfd4409ecff7_77 e c :=
  matches_iff check_bfd4409ecff7_77 e c
example : tests check_bfd4409ecff7_77 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第二十三条（节选）　综合档案馆的现行文件阅览中心，应当向社会提供公开查询服务。
义务接收对象核对
-/
def check_0dff670eab84_23 : Rule := ⟨"综合档案馆的现行文件阅览中心，", .obligation, none, "社会", "提供", "公开查询服务"⟩
theorem rule_0dff670eab84_23 (e : Evidence) (c : Claim) :
    review check_0dff670eab84_23 e c = .matched ↔ matchesRule check_0dff670eab84_23 e c :=
  matches_iff check_0dff670eab84_23 e c
example : tests check_0dff670eab84_23 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二十一条（节选）　经催告，当事人拒不承担相应费用的，防控查处机关应当依法向人民法院申请强制执行。
义务接收对象核对
-/
def check_348b32b5451e_21 : Rule := ⟨"经催告，当事人拒不承担相应费用的，防控查处机关", .obligation, some "依法", "人民法院", "申请", "强制执行"⟩
theorem rule_348b32b5451e_21 (e : Evidence) (c : Claim) :
    review check_348b32b5451e_21 e c = .matched ↔ matchesRule check_348b32b5451e_21 e c :=
  matches_iff check_348b32b5451e_21 e c
example : tests check_348b32b5451e_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
