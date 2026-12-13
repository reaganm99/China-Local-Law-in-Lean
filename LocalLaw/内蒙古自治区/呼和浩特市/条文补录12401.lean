import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十三条（节选）　列入立法规划和立法计划的项目，按照立法项目的内容，分别由常务委员会主任会议、市人民政府、市人民代表大会有关专门委员会组织落实。
明列经办方与办理记录
-/
def check_6d9f1df4566d_13 : Rule :=
  ⟨"列入立法规划和立法计划的项目，按照立法项目的内容，分别", "常务委员会主任会议、市人民政府、市人民代表大会有关专门委员会", .listed, "组织落实"⟩
theorem rule_6d9f1df4566d_13 (e : Evidence) :
    recorded check_6d9f1df4566d_13 e = true ↔ e.inScope check_6d9f1df4566d_13.context = true ∧
      e.sameMatter = true ∧ required check_6d9f1df4566d_13 e :=
  recorded_iff check_6d9f1df4566d_13 e
example : tests check_6d9f1df4566d_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十四条（节选）　常务委员会办公室室务会议由办公室主任主持，研究处理办公室日常工作。
明列经办方与办理记录
-/
def check_1e6d29cf4ee6_44 : Rule :=
  ⟨"常务委员会办公室室务会议", "办公室主任", .listed, "主持，研究处理办公室日常工作"⟩
theorem rule_1e6d29cf4ee6_44 (e : Evidence) :
    recorded check_1e6d29cf4ee6_44 e = true ↔ e.inScope check_1e6d29cf4ee6_44.context = true ∧
      e.sameMatter = true ∧ required check_1e6d29cf4ee6_44 e :=
  recorded_iff check_1e6d29cf4ee6_44 e
example : tests check_1e6d29cf4ee6_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第十七条（节选）　主席团第一次会议由市人民代表大会常务委员会主任或者副主任召集，推选主席团常务主席若干人召集并主持主席团会议，推选主席团成员若干人分别担任每次大会全体会议的执行主席。
备选经办方的同案记录
-/
def check_c55ad1cb84af_17 : Rule :=
  ⟨"主席团第一次会议", "市人民代表大会常务委员会主任", .either "副主任", "召集，推选主席团常务主席若干人召集并主持主席团会议，推选主席团成员若干人分别担任每次大会全体会议的执行主席"⟩
theorem rule_c55ad1cb84af_17 (e : Evidence) :
    recorded check_c55ad1cb84af_17 e = true ↔ e.inScope check_c55ad1cb84af_17.context = true ∧
      e.sameMatter = true ∧ required check_c55ad1cb84af_17 e :=
  recorded_iff check_c55ad1cb84af_17 e
example : tests check_c55ad1cb84af_17 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第二十六条（节选）　违反本规定第二十条第一款、第二款，违法从事犬类经营活动的，由市场监督管理部门依法处理。
明列经办方与办理记录
-/
def check_56534298c201_26 : Rule :=
  ⟨"违反本规定第二十条第一款、第二款，违法从事犬类经营活动的，", "市场监督管理部门", .listed, "依法处理"⟩
theorem rule_56534298c201_26 (e : Evidence) :
    recorded check_56534298c201_26 e = true ↔ e.inScope check_56534298c201_26.context = true ∧
      e.sameMatter = true ∧ required check_56534298c201_26 e :=
  recorded_iff check_56534298c201_26 e
example : tests check_56534298c201_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第二十六条（节选）　违反本条例规定，将新菜地开发建设基金挪作他用的，或者擅自减免新菜地开发建设基金的，由审计、监察部门予以查处。
明列经办方与办理记录
-/
def check_e87c20c9ba9e_26 : Rule :=
  ⟨"违反本条例规定，将新菜地开发建设基金挪作他用的，或者擅自减免新菜地开发建设基金的，", "审计、监察部门", .listed, "予以查处"⟩
theorem rule_e87c20c9ba9e_26 (e : Evidence) :
    recorded check_e87c20c9ba9e_26 e = true ↔ e.inScope check_e87c20c9ba9e_26.context = true ∧
      e.sameMatter = true ∧ required check_e87c20c9ba9e_26 e :=
  recorded_iff check_e87c20c9ba9e_26 e
example : tests check_e87c20c9ba9e_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第五十四条（节选）　单位或者个人骗取、套取、虚报冒领本条例规定的补贴、补助、奖励、贴息等资金的，由人力资源和社会保障、财政部门依法处理。
明列经办方与办理记录
-/
def check_b867e2a67988_54 : Rule :=
  ⟨"单位或者个人骗取、套取、虚报冒领本条例规定的补贴、补助、奖励、贴息等资金的，", "人力资源和社会保障、财政部门", .listed, "依法处理"⟩
theorem rule_b867e2a67988_54 (e : Evidence) :
    recorded check_b867e2a67988_54 e = true ↔ e.inScope check_b867e2a67988_54.context = true ∧
      e.sameMatter = true ∧ required check_b867e2a67988_54 e :=
  recorded_iff check_b867e2a67988_54 e
example : tests check_b867e2a67988_54 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第二十四条（节选）　“旅游出租汽车服务规范”由市人民政府旅游行政主管部门会同交通行政主管部门制定。
牵头方与会同方的同案记录
-/
def check_664afed4335e_24 : Rule :=
  ⟨"“旅游出租汽车服务规范”", "市人民政府旅游行政主管部门", .joined "交通行政主管部门", "制定"⟩
theorem rule_664afed4335e_24 (e : Evidence) :
    recorded check_664afed4335e_24 e = true ↔ e.inScope check_664afed4335e_24.context = true ∧
      e.sameMatter = true ∧ required check_664afed4335e_24 e :=
  recorded_iff check_664afed4335e_24 e
example : tests check_664afed4335e_24 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
