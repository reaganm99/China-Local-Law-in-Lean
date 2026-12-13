import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第十八条（节选）　在继续教育工作中做出显著成绩的单位和个人，由县级以上人民政府或者人事行政部门给予表彰和奖励。
备选经办方的同案记录
-/
def check_580fd4d878e2_18 : Rule :=
  ⟨"在继续教育工作中做出显著成绩的单位和个人，", "县级以上人民政府", .either "人事行政部门", "给予表彰和奖励"⟩
theorem rule_580fd4d878e2_18 (e : Evidence) :
    recorded check_580fd4d878e2_18 e = true ↔ e.inScope check_580fd4d878e2_18.context = true ∧
      e.sameMatter = true ∧ required check_580fd4d878e2_18 e :=
  recorded_iff check_580fd4d878e2_18 e
example : tests check_580fd4d878e2_18 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第五条（节选）　公示地方性法规草案，由自治区人大常委会办公厅发布公示公告。
明列经办方与办理记录
-/
def check_400a51e4ba9e_5 : Rule :=
  ⟨"公示地方性法规草案，", "自治区人大常委会办公厅", .listed, "发布公示公告"⟩
theorem rule_400a51e4ba9e_5 (e : Evidence) :
    recorded check_400a51e4ba9e_5 e = true ↔ e.inScope check_400a51e4ba9e_5.context = true ∧
      e.sameMatter = true ∧ required check_400a51e4ba9e_5 e :=
  recorded_iff check_400a51e4ba9e_5 e
example : tests check_400a51e4ba9e_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十七条（节选）　扣押劳动者其他合法证件的，由劳动保障行政部门责令改正并退还劳动者本人。
明列经办方与办理记录
-/
def check_99e644f36e45_47 : Rule :=
  ⟨"扣押劳动者其他合法证件的，", "劳动保障行政部门", .listed, "责令改正并退还劳动者本人"⟩
theorem rule_99e644f36e45_47 (e : Evidence) :
    recorded check_99e644f36e45_47 e = true ↔ e.inScope check_99e644f36e45_47.context = true ∧
      e.sameMatter = true ∧ required check_99e644f36e45_47 e :=
  recorded_iff check_99e644f36e45_47 e
example : tests check_99e644f36e45_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第五条（节选）　各级人民政府应当将基本农田保护工作纳入国民经济和社会发展计划，并作为政府领导任期目标责任制的一项内容，由上一级人民政府监督实施。
明列经办方与办理记录
-/
def check_8cc958491582_5 : Rule :=
  ⟨"各级人民政府应当将基本农田保护工作纳入国民经济和社会发展计划，并作为政府领导任期目标责任制的一项内容，", "上一级人民政府", .listed, "监督实施"⟩
theorem rule_8cc958491582_5 (e : Evidence) :
    recorded check_8cc958491582_5 e = true ↔ e.inScope check_8cc958491582_5.context = true ∧
      e.sameMatter = true ∧ required check_8cc958491582_5 e :=
  recorded_iff check_8cc958491582_5 e
example : tests check_8cc958491582_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第七条（节选）　具体奖励办法由县级以上人民政府制定。
明列经办方与办理记录
-/
def check_788d88d6087e_7 : Rule :=
  ⟨"具体奖励办法", "县级以上人民政府", .listed, "制定"⟩
theorem rule_788d88d6087e_7 (e : Evidence) :
    recorded check_788d88d6087e_7 e = true ↔ e.inScope check_788d88d6087e_7.context = true ∧
      e.sameMatter = true ∧ required check_788d88d6087e_7 e :=
  recorded_iff check_788d88d6087e_7 e
example : tests check_788d88d6087e_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第六条（节选）　在水工程管理与保护工作中做出显著成绩的单位或者个人，由县级以上人民政府或者水行政主管部门依法给予表彰奖励。
备选经办方的同案记录
-/
def check_1c7120a31bcb_6 : Rule :=
  ⟨"在水工程管理与保护工作中做出显著成绩的单位或者个人，", "县级以上人民政府", .either "水行政主管部门", "依法给予表彰奖励"⟩
theorem rule_1c7120a31bcb_6 (e : Evidence) :
    recorded check_1c7120a31bcb_6 e = true ↔ e.inScope check_1c7120a31bcb_6.context = true ∧
      e.sameMatter = true ∧ required check_1c7120a31bcb_6 e :=
  recorded_iff check_1c7120a31bcb_6 e
example : tests check_1c7120a31bcb_6 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十一条（节选）　退水沟道、蓄水塘洼，由县级以上人民政府水行政主管部门划定。
明列经办方与办理记录
-/
def check_1c7120a31bcb_21 : Rule :=
  ⟨"退水沟道、蓄水塘洼，", "县级以上人民政府水行政主管部门", .listed, "划定"⟩
theorem rule_1c7120a31bcb_21 (e : Evidence) :
    recorded check_1c7120a31bcb_21 e = true ↔ e.inScope check_1c7120a31bcb_21.context = true ∧
      e.sameMatter = true ∧ required check_1c7120a31bcb_21 e :=
  recorded_iff check_1c7120a31bcb_21 e
example : tests check_1c7120a31bcb_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十五条（节选）　干渠、干沟、支干渠、支干沟、支渠、支沟，由自治区水行政主管部门划定。
明列经办方与办理记录
-/
def check_1c7120a31bcb_25 : Rule :=
  ⟨"干渠、干沟、支干渠、支干沟、支渠、支沟，", "自治区水行政主管部门", .listed, "划定"⟩
theorem rule_1c7120a31bcb_25 (e : Evidence) :
    recorded check_1c7120a31bcb_25 e = true ↔ e.inScope check_1c7120a31bcb_25.context = true ∧
      e.sameMatter = true ∧ required check_1c7120a31bcb_25 e :=
  recorded_iff check_1c7120a31bcb_25 e
example : tests check_1c7120a31bcb_25 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
