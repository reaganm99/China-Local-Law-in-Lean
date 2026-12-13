import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第四十一条（节选）　本条例施行之前已经存在的学前教育机构，符合本条例规定办学条件的，举办者应当补办手续；
条件与规范方向核对
-/
def check_ce006ee71984_41 : Rule :=
  ⟨"本条例施行之前已经存在的学前教育机构，符合本条例规定办学条件", .condition, "举办者", .duty, "补办手续"⟩
theorem rule_ce006ee71984_41 (e : Evidence) :
    (review check_ce006ee71984_41 e = .missing ∨ review check_ce006ee71984_41 e = .prohibited) ↔
    conflict check_ce006ee71984_41 e := conflict_iff check_ce006ee71984_41 e
example : tests check_ce006ee71984_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第十九条（节选）　电梯维护保养单位接受调度指令，对非本单位维护保养的电梯进行救援的，市市场监督管理部门应当给予适当补贴。
条件与规范方向核对
-/
def check_36bb9d6bc32e_19 : Rule :=
  ⟨"电梯维护保养单位接受调度指令，对非本单位维护保养的电梯进行救援", .condition, "市市场监督管理部门", .duty, "给予适当补贴"⟩
theorem rule_36bb9d6bc32e_19 (e : Evidence) :
    (review check_36bb9d6bc32e_19 e = .missing ∨ review check_36bb9d6bc32e_19 e = .prohibited) ↔
    conflict check_36bb9d6bc32e_19 e := conflict_iff check_36bb9d6bc32e_19 e
example : tests check_36bb9d6bc32e_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第二十三条（节选）　公路、城市道路与其他通道交接处，未设置交通信号灯的，道路经营管理者应当规范设置警示或者让行交通标志、标线。
条件与规范方向核对
-/
def check_1310f342a142_23 : Rule :=
  ⟨"公路、城市道路与其他通道交接处，未设置交通信号灯", .condition, "道路经营管理者", .duty, "规范设置警示或者让行交通标志、标线"⟩
theorem rule_1310f342a142_23 (e : Evidence) :
    (review check_1310f342a142_23 e = .missing ∨ review check_1310f342a142_23 e = .prohibited) ↔
    conflict check_1310f342a142_23 e := conflict_iff check_1310f342a142_23 e
example : tests check_1310f342a142_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
