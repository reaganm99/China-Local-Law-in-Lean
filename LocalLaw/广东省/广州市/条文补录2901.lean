import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第三条（节选）　市人民代表大会代表十人以上联名，依照法定程序可以向市人民代表大会提出议案。
可选程序对象核对
-/
def check_9fcdfb0695fa_3 : Rule := ⟨"市人民代表大会代表十人以上联名，依照法定程序", .permission, none, "市人民代表大会", "提出", "议案"⟩
theorem rule_9fcdfb0695fa_3 (e : Evidence) (c : Claim) :
    review check_9fcdfb0695fa_3 e c = .matched ↔ matchesRule check_9fcdfb0695fa_3 e c :=
  matches_iff check_9fcdfb0695fa_3 e c
example : tests check_9fcdfb0695fa_3 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第十四条（节选）　非国有博物馆缴纳土地使用税、房产税等确有困难的，可以依法向税务机关申请税收减免，
可选程序对象核对
-/
def check_a7d4bffbd845_14 : Rule := ⟨"非国有博物馆缴纳土地使用税、房产税等确有困难的，", .permission, some "依法", "税务机关", "申请", "税收减免"⟩
theorem rule_a7d4bffbd845_14 (e : Evidence) (c : Claim) :
    review check_a7d4bffbd845_14 e c = .matched ↔ matchesRule check_a7d4bffbd845_14 e c :=
  matches_iff check_a7d4bffbd845_14 e c
example : tests check_a7d4bffbd845_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十七条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_c864b564e634_17 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_c864b564e634_17 (e : Evidence) (c : Claim) :
    review check_c864b564e634_17 e c = .matched ↔ matchesRule check_c864b564e634_17 e c :=
  matches_iff check_c864b564e634_17 e c
example : tests check_c864b564e634_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第二十九条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_c864b564e634_29 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_c864b564e634_29 (e : Evidence) (c : Claim) :
    review check_c864b564e634_29 e c = .matched ↔ matchesRule check_c864b564e634_29 e c :=
  matches_iff check_c864b564e634_29 e c
example : tests check_c864b564e634_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二十三条（节选）　离婚诉讼期间，夫妻一方因客观原因不能自行收集夫妻共有财产证据的，可以向人民法院申请调查收集。
可选程序对象核对
-/
def check_9b8b8c0ce158_23 : Rule := ⟨"离婚诉讼期间，夫妻一方因客观原因不能自行收集夫妻共有财产证据的，", .permission, none, "人民法院", "申请", "调查收集"⟩
theorem rule_9b8b8c0ce158_23 (e : Evidence) (c : Claim) :
    review check_9b8b8c0ce158_23 e c = .matched ↔ matchesRule check_9b8b8c0ce158_23 e c :=
  matches_iff check_9b8b8c0ce158_23 e c
example : tests check_9b8b8c0ce158_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第二十一条（节选）　达到公开招标要求的公共水域卫生保洁作业应当依法向社会公开招标，
义务接收对象核对
-/
def check_d3b001ac09d2_21 : Rule := ⟨"达到公开招标要求的公共水域卫生保洁作业", .obligation, some "依法", "社会", "公开", "招标"⟩
theorem rule_d3b001ac09d2_21 (e : Evidence) (c : Claim) :
    review check_d3b001ac09d2_21 e c = .matched ↔ matchesRule check_d3b001ac09d2_21 e c :=
  matches_iff check_d3b001ac09d2_21 e c
example : tests check_d3b001ac09d2_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第三十三条（节选）　经依法设立的调解组织调解达成的协议，当事人可以依法向人民法院申请司法确认。
可选程序对象核对
-/
def check_ebb6bed89426_33 : Rule := ⟨"经依法设立的调解组织调解达成的协议，当事人", .permission, some "依法", "人民法院", "申请", "司法确认"⟩
theorem rule_ebb6bed89426_33 (e : Evidence) (c : Claim) :
    review check_ebb6bed89426_33 e c = .matched ↔ matchesRule check_ebb6bed89426_33 e c :=
  matches_iff check_ebb6bed89426_33 e c
example : tests check_ebb6bed89426_33 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
