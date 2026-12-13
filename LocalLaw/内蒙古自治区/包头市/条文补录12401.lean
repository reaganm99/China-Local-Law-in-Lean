import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十四条（节选）　立法规划和立法计划，按照立法项目的内容，分别由常务委员会主任会议、市人民政府组织实施。
明列经办方与办理记录
-/
def check_3cb1c0258161_14 : Rule :=
  ⟨"立法规划和立法计划，按照立法项目的内容，分别", "常务委员会主任会议、市人民政府", .listed, "组织实施"⟩
theorem rule_3cb1c0258161_14 (e : Evidence) :
    recorded check_3cb1c0258161_14 e = true ↔ e.inScope check_3cb1c0258161_14.context = true ∧
      e.sameMatter = true ∧ required check_3cb1c0258161_14 e :=
  recorded_iff check_3cb1c0258161_14 e
example : tests check_3cb1c0258161_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第十九条（节选）　主席团第一次会议由市人民代表大会常务委员会主任或者副主任召集，推选主席团常务主席若干人召集并主持主席团会议，推选主席团成员若干人分别担任每次大会全体会议的执行主席。
备选经办方的同案记录
-/
def check_d46332588422_19 : Rule :=
  ⟨"主席团第一次会议", "市人民代表大会常务委员会主任", .either "副主任", "召集，推选主席团常务主席若干人召集并主持主席团会议，推选主席团成员若干人分别担任每次大会全体会议的执行主席"⟩
theorem rule_d46332588422_19 (e : Evidence) :
    recorded check_d46332588422_19 e = true ↔ e.inScope check_d46332588422_19.context = true ∧
      e.sameMatter = true ∧ required check_d46332588422_19 e :=
  recorded_iff check_d46332588422_19 e
example : tests check_d46332588422_19 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十条（节选）　各代表团应当将代表在审议各项报告中提出的意见，整理后送交大会秘书处，由大会秘书处汇总向主席团报告。
明列经办方与办理记录
-/
def check_d46332588422_40 : Rule :=
  ⟨"各代表团应当将代表在审议各项报告中提出的意见，整理后送交大会秘书处，", "大会秘书处", .listed, "汇总向主席团报告"⟩
theorem rule_d46332588422_40 (e : Evidence) :
    recorded check_d46332588422_40 e = true ↔ e.inScope check_d46332588422_40.context = true ∧
      e.sameMatter = true ∧ required check_d46332588422_40 e :=
  recorded_iff check_d46332588422_40 e
example : tests check_d46332588422_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第七十九条（节选）　市人民代表大会选举产生的市人民代表大会常务委员会主任、副主任、秘书长、委员，市长、副市长，市监察委员会主任，市中级人民法院院长，通过的市人民代表大会专门委员会成员，由主席团发布公告予以公布。
明列经办方与办理记录
-/
def check_d46332588422_79 : Rule :=
  ⟨"市人民代表大会选举产生的市人民代表大会常务委员会主任、副主任、秘书长、委员，市长、副市长，市监察委员会主任，市中级人民法院院长，通过的市人民代表大会专门委员会成员，", "主席团", .listed, "发布公告予以公布"⟩
theorem rule_d46332588422_79 (e : Evidence) :
    recorded check_d46332588422_79 e = true ↔ e.inScope check_d46332588422_79.context = true ∧
      e.sameMatter = true ∧ required check_d46332588422_79 e :=
  recorded_iff check_d46332588422_79 e
example : tests check_d46332588422_79 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第八十条（节选）　市人民代表大会通过的决议、决定由主席团发布公告予以公布。
明列经办方与办理记录
-/
def check_d46332588422_80 : Rule :=
  ⟨"市人民代表大会通过的决议、决定", "主席团", .listed, "发布公告予以公布"⟩
theorem rule_d46332588422_80 (e : Evidence) :
    recorded check_d46332588422_80 e = true ↔ e.inScope check_d46332588422_80.context = true ∧
      e.sameMatter = true ∧ required check_d46332588422_80 e :=
  recorded_iff check_d46332588422_80 e
example : tests check_d46332588422_80 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十八条（节选）　对未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，能否采取改正措施消除对规划实施影响的，由城乡规划主管部门负责认定。
明列经办方与办理记录
-/
def check_4bcc27febdad_78 : Rule :=
  ⟨"对未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，能否采取改正措施消除对规划实施影响的，", "城乡规划主管部门", .listed, "负责认定"⟩
theorem rule_4bcc27febdad_78 (e : Evidence) :
    recorded check_4bcc27febdad_78 e = true ↔ e.inScope check_4bcc27febdad_78.context = true ∧
      e.sameMatter = true ∧ required check_4bcc27febdad_78 e :=
  recorded_iff check_4bcc27febdad_78 e
example : tests check_4bcc27febdad_78 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
