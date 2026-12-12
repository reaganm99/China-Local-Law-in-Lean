import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第十一条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_8cc1596624e5_11 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_8cc1596624e5_11 (e : Evidence) (c : Claim) :
    review check_8cc1596624e5_11 e c = .matched ↔ matchesRule check_8cc1596624e5_11 e c :=
  matches_iff check_8cc1596624e5_11 e c
example : tests check_8cc1596624e5_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十三条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_8cc1596624e5_23 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_8cc1596624e5_23 (e : Evidence) (c : Claim) :
    review check_8cc1596624e5_23 e c = .matched ↔ matchesRule check_8cc1596624e5_23 e c :=
  matches_iff check_8cc1596624e5_23 e c
example : tests check_8cc1596624e5_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第十九条（节选）　符合市（县）历史文化名村、传统村落、历史建筑申报条件不申报的，所在地市（县）住房城乡建设主管部门会同同级文物主管部门，可以直接向同级人民政府提出认定建议，
可选程序对象核对
-/
def check_3fcc33cad437_19 : Rule := ⟨"符合市（县）历史文化名村、传统村落、历史建筑申报条件不申报的，所在地市（县）住房城乡建设主管部门会同同级文物主管部门，", .permission, some "直接", "同级人民政府", "提出", "认定建议"⟩
theorem rule_3fcc33cad437_19 (e : Evidence) (c : Claim) :
    review check_3fcc33cad437_19 e c = .matched ↔ matchesRule check_3fcc33cad437_19 e c :=
  matches_iff check_3fcc33cad437_19 e c
example : tests check_3fcc33cad437_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第七条（节选）　从黄河干流取水，以及在金堤河国家指定河段限额以上取水，应当依法向黄河流域管理机构申请取水许可；
义务接收对象核对
-/
def check_6f6df8c23dc0_7 : Rule := ⟨"从黄河干流取水，以及在金堤河国家指定河段限额以上取水，", .obligation, some "依法", "黄河流域管理机构", "申请", "取水许可"⟩
theorem rule_6f6df8c23dc0_7 (e : Evidence) (c : Claim) :
    review check_6f6df8c23dc0_7 e c = .matched ↔ matchesRule check_6f6df8c23dc0_7 e c :=
  matches_iff check_6f6df8c23dc0_7 e c
example : tests check_6f6df8c23dc0_7 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
