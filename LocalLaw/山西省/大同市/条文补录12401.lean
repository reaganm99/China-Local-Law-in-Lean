import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十条（节选）　经市人大常委会任命的专门委员会副主任委员、委员，市人大常委会副秘书长，办公室、研究室主任、副主任，信访办主任、各工作委员会主任、副主任，决定任命的市人民政府个别副市长和市人民政府秘书长、局长、委员会主任，任命的市监察委员会副主任、委员，任命的市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员、市人民检察院副检察长、检察委员会委员、检察员，批准任命的县（区）人民检察院检察长，由市人大常委会颁发任命书。
明列经办方与办理记录
-/
def check_9fe493ce44e8_20 : Rule :=
  ⟨"经市人大常委会任命的专门委员会副主任委员、委员，市人大常委会副秘书长，办公室、研究室主任、副主任，信访办主任、各工作委员会主任、副主任，决定任命的市人民政府个别副市长和市人民政府秘书长、局长、委员会主任，任命的市监察委员会副主任、委员，任命的市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员、市人民检察院副检察长、检察委员会委员、检察员，批准任命的县（区）人民检察院检察长，", "市人大常委会", .listed, "颁发任命书"⟩
theorem rule_9fe493ce44e8_20 (e : Evidence) :
    recorded check_9fe493ce44e8_20 e = true ↔ e.inScope check_9fe493ce44e8_20.context = true ∧
      e.sameMatter = true ∧ required check_9fe493ce44e8_20 e :=
  recorded_iff check_9fe493ce44e8_20 e
example : tests check_9fe493ce44e8_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第十四条（节选）　列入市人民代表大会会议议程的地方性法规案由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
明列经办方与办理记录
-/
def check_96651660d287_14 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案", "有关的专门委员会", .listed, "进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_96651660d287_14 (e : Evidence) :
    recorded check_96651660d287_14 e = true ↔ e.inScope check_96651660d287_14.context = true ∧
      e.sameMatter = true ∧ required check_96651660d287_14 e :=
  recorded_iff check_96651660d287_14 e
example : tests check_96651660d287_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第六十条（节选）　市中级人民法院、市人民检察院和县、区人民代表大会常务委员会认为市人民政府规章同法律、行政法规和本省、市地方性法规相抵触的，可以向市人民代表大会常务委员会书面提出进行审查的要求，由市人民代表大会法制委员会进行审查、提出意见。
明列经办方与办理记录
-/
def check_96651660d287_60 : Rule :=
  ⟨"市中级人民法院、市人民检察院和县、区人民代表大会常务委员会认为市人民政府规章同法律、行政法规和本省、市地方性法规相抵触的，可以向市人民代表大会常务委员会书面提出进行审查的要求，", "市人民代表大会法制委员会", .listed, "进行审查、提出意见"⟩
theorem rule_96651660d287_60 (e : Evidence) :
    recorded check_96651660d287_60 e = true ↔ e.inScope check_96651660d287_60.context = true ∧
      e.sameMatter = true ∧ required check_96651660d287_60 e :=
  recorded_iff check_96651660d287_60 e
example : tests check_96651660d287_60 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第五条（节选）　城市市容和环境卫生管理所需经费由市、县（区）人民政府予以保障。
明列经办方与办理记录
-/
def check_c4f271ab3711_5 : Rule :=
  ⟨"城市市容和环境卫生管理所需经费", "市、县（区）人民政府", .listed, "予以保障"⟩
theorem rule_c4f271ab3711_5 (e : Evidence) :
    recorded check_c4f271ab3711_5 e = true ↔ e.inScope check_c4f271ab3711_5.context = true ∧
      e.sameMatter = true ∧ required check_c4f271ab3711_5 e :=
  recorded_iff check_c4f271ab3711_5 e
example : tests check_c4f271ab3711_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第三十八条（节选）　违反本条例规定，工程建设项目的附属绿化工程设计方案未经批准或者未按照批准的设计方案进行施工的，由城市绿化主管部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_5b060620975d_38 : Rule :=
  ⟨"违反本条例规定，工程建设项目的附属绿化工程设计方案未经批准或者未按照批准的设计方案进行施工的，", "城市绿化主管部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_5b060620975d_38 (e : Evidence) :
    recorded check_5b060620975d_38 e = true ↔ e.inScope check_5b060620975d_38.context = true ∧
      e.sameMatter = true ∧ required check_5b060620975d_38 e :=
  recorded_iff check_5b060620975d_38 e
example : tests check_5b060620975d_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四十七条（节选）　违反本办法规定，未经批准擅自开工建设压覆煤炭资源的，由市、县（区）规划和自然资源主管部门责令拆除建筑物、构筑物。
明列经办方与办理记录
-/
def check_a58592d3c24a_47 : Rule :=
  ⟨"违反本办法规定，未经批准擅自开工建设压覆煤炭资源的，", "市、县（区）规划和自然资源主管部门", .listed, "责令拆除建筑物、构筑物"⟩
theorem rule_a58592d3c24a_47 (e : Evidence) :
    recorded check_a58592d3c24a_47 e = true ↔ e.inScope check_a58592d3c24a_47.context = true ∧
      e.sameMatter = true ∧ required check_a58592d3c24a_47 e :=
  recorded_iff check_a58592d3c24a_47 e
example : tests check_a58592d3c24a_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
