import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十九条（节选）　任免省监察委员会副主任、委员，由省监察委员会主任提请。
明列经办方与办理记录
-/
def check_68dd06430c95_19 : Rule :=
  ⟨"任免省监察委员会副主任、委员，", "省监察委员会主任", .listed, "提请"⟩
theorem rule_68dd06430c95_19 (e : Evidence) :
    recorded check_68dd06430c95_19 e = true ↔ e.inScope check_68dd06430c95_19.context = true ∧
      e.sameMatter = true ∧ required check_68dd06430c95_19 e :=
  recorded_iff check_68dd06430c95_19 e
example : tests check_68dd06430c95_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三十七条（节选）　省人大常委会通过的任免案，由常委会公告，并书面通知提请机关。
明列经办方与办理记录
-/
def check_68dd06430c95_37 : Rule :=
  ⟨"省人大常委会通过的任免案，", "常委会", .listed, "公告，并书面通知提请机关"⟩
theorem rule_68dd06430c95_37 (e : Evidence) :
    recorded check_68dd06430c95_37 e = true ↔ e.inScope check_68dd06430c95_37.context = true ∧
      e.sameMatter = true ∧ required check_68dd06430c95_37 e :=
  recorded_iff check_68dd06430c95_37 e
example : tests check_68dd06430c95_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第四十二条（节选）　本办法应用中的具体问题由省人大常委会办公厅负责解释。
明列经办方与办理记录
-/
def check_68dd06430c95_42 : Rule :=
  ⟨"本办法应用中的具体问题", "省人大常委会办公厅", .listed, "负责解释"⟩
theorem rule_68dd06430c95_42 (e : Evidence) :
    recorded check_68dd06430c95_42 e = true ↔ e.inScope check_68dd06430c95_42.context = true ∧
      e.sameMatter = true ∧ required check_68dd06430c95_42 e :=
  recorded_iff check_68dd06430c95_42 e
example : tests check_68dd06430c95_42 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第八条（节选）　本省行政区域内依法确定给全民所有制单位和集体经济组织使用的国家所有的草原，由县级以上人民政府登记，核发使用权证，确认草原使用权。
明列经办方与办理记录
-/
def check_d4ff5d87c899_8 : Rule :=
  ⟨"本省行政区域内依法确定给全民所有制单位和集体经济组织使用的国家所有的草原，", "县级以上人民政府", .listed, "登记，核发使用权证，确认草原使用权"⟩
theorem rule_d4ff5d87c899_8 (e : Evidence) :
    recorded check_d4ff5d87c899_8 e = true ↔ e.inScope check_d4ff5d87c899_8.context = true ∧
      e.sameMatter = true ∧ required check_d4ff5d87c899_8 e :=
  recorded_iff check_d4ff5d87c899_8 e
example : tests check_d4ff5d87c899_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五十八条（节选）　运管机构工作人员在实施道路运输监督检查时，发现客运车辆超员和货运车辆载客的，应当立即责令暂停运输，对超员的旅客和乘货运车辆的旅客应当及时调用车辆改乘，改乘费用由责任人承担。
明列经办方与办理记录
-/
def check_2b44766a6920_58 : Rule :=
  ⟨"运管机构工作人员在实施道路运输监督检查时，发现客运车辆超员和货运车辆载客的，应当立即责令暂停运输，对超员的旅客和乘货运车辆的旅客应当及时调用车辆改乘，改乘费用", "责任人", .listed, "承担"⟩
theorem rule_2b44766a6920_58 (e : Evidence) :
    recorded check_2b44766a6920_58 e = true ↔ e.inScope check_2b44766a6920_58.context = true ∧
      e.sameMatter = true ∧ required check_2b44766a6920_58 e :=
  recorded_iff check_2b44766a6920_58 e
example : tests check_2b44766a6920_58 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
