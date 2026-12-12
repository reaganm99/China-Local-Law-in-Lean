import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第四十一条（节选）　县级以上人民政府旅游、市场监管、卫生健康、应急管理、交通运输等部门应当建立和完善旅游市场联合执法机制，
建立与健全事项
-/
def check_285f6b16bec4_41 : Rule := ⟨.both, "县级以上人民政府旅游、市场监管、卫生健康、应急管理、交通运输等部门", "旅游市场联合执法机制"⟩
theorem rule_285f6b16bec4_41 (e : Evidence) :
    review check_285f6b16bec4_41 e = .missing ↔ gap check_285f6b16bec4_41 e :=
  gap_iff check_285f6b16bec4_41 e
example : tests check_285f6b16bec4_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第十八条（节选）　农村公路管理机构以及负责农村公路养护的单位和个人，应当建立完善农村公路安全隐患动态排查整治机制，
建立与健全事项
-/
def check_561d2a8daa56_18 : Rule := ⟨.both, "农村公路管理机构以及负责农村公路养护的单位和个人，", "农村公路安全隐患动态排查整治机制"⟩
theorem rule_561d2a8daa56_18 (e : Evidence) :
    review check_561d2a8daa56_18 e = .missing ↔ gap check_561d2a8daa56_18 e :=
  gap_iff check_561d2a8daa56_18 e
example : tests check_561d2a8daa56_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第二十条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处对可能发生地震、山体滑坡、泥石流、软基、凝冻等损毁农村公路的突发事件，应当制定应急预案。
制定文件
-/
def check_561d2a8daa56_20 : Rule := ⟨.formulate, "县级以上人民政府及其有关部门、乡镇人民政府、街道办事处对可能发生地震、山体滑坡、泥石流、软基、凝冻等损毁农村公路的突发事件，", "应急预案"⟩
theorem rule_561d2a8daa56_20 (e : Evidence) :
    review check_561d2a8daa56_20 e = .missing ↔ gap check_561d2a8daa56_20 e :=
  gap_iff check_561d2a8daa56_20 e
example : tests check_561d2a8daa56_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第十一条（节选）　法规草案起草单位应当制定立法工作方案，
制定文件
-/
def check_f014f29b09b3_11 : Rule := ⟨.formulate, "法规草案起草单位", "立法工作方案"⟩
theorem rule_f014f29b09b3_11 (e : Evidence) :
    review check_f014f29b09b3_11 e = .missing ↔ gap check_f014f29b09b3_11 e :=
  gap_iff check_f014f29b09b3_11 e
example : tests check_f014f29b09b3_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第二十九条（节选）　城市建设改造应当将雨污分流纳入建设改造内容。
纳入或列入事项
-/
def check_6a007f76af87_29 : Rule := ⟨.includeIn "建设改造内容", "城市建设改造", "雨污分流"⟩
theorem rule_6a007f76af87_29 (e : Evidence) :
    review check_6a007f76af87_29 e = .missing ↔ gap check_6a007f76af87_29 e :=
  gap_iff check_6a007f76af87_29 e
example : tests check_6a007f76af87_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第二十三条（节选）　绿化主管部门对本区域内已毁损的绿地，应当制定绿化修复实施计划，
制定文件
-/
def check_f5f96acfdd47_23 : Rule := ⟨.formulate, "绿化主管部门对本区域内已毁损的绿地，", "绿化修复实施计划"⟩
theorem rule_f5f96acfdd47_23 (e : Evidence) :
    review check_f5f96acfdd47_23 e = .missing ↔ gap check_f5f96acfdd47_23 e :=
  gap_iff check_f5f96acfdd47_23 e
example : tests check_f5f96acfdd47_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
