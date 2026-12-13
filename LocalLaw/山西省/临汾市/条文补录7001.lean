import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第六十二条（节选）　列入会议议程并需要表决的议案和决议、决定草案，在进行表决的全体会议召开前，应当经过充分审议。
事项发生阶段核对
-/
def check_b6a7b4277352_62 : Rule :=
  ⟨"列入会议议程并需要表决的议案和决议、决定草案，在进行表决的全体会议召开", .before, "", .duty, "经过充分审议"⟩
theorem rule_b6a7b4277352_62 (e : Evidence) :
    (review check_b6a7b4277352_62 e = .missing ∨ review check_b6a7b4277352_62 e = .prohibited) ↔
    conflict check_b6a7b4277352_62 e := conflict_iff check_b6a7b4277352_62 e
example : tests check_b6a7b4277352_62 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第十六条（节选）　规章实施满两年需要继续实施规章所规定的行政措施，并且需要上升为法规的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件与规范方向核对
-/
def check_832ca0ef4d41_16 : Rule :=
  ⟨"规章实施满两年需要继续实施规章所规定的行政措施，并且需要上升为法规", .condition, "", .duty, "提请市人民代表大会或者其常务委员会制定地方性法规"⟩
theorem rule_832ca0ef4d41_16 (e : Evidence) :
    (review check_832ca0ef4d41_16 e = .missing ∨ review check_832ca0ef4d41_16 e = .prohibited) ↔
    conflict check_832ca0ef4d41_16 e := conflict_iff check_832ca0ef4d41_16 e
example : tests check_832ca0ef4d41_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第三十条（节选）　回填工程基坑、荒沟、洼地及以其他方式进行资源化利用的场所需要受纳建筑垃圾的，受纳单位应当到市人民政府城市管理主管部门申报登记，核实后方可受纳建筑垃圾。
条件与规范方向核对
-/
def check_c74753939a5b_30 : Rule :=
  ⟨"回填工程基坑、荒沟、洼地及以其他方式进行资源化利用的场所需要受纳建筑垃圾", .condition, "受纳单位", .duty, "到市人民政府城市管理主管部门申报登记，核实后方可受纳建筑垃圾"⟩
theorem rule_c74753939a5b_30 (e : Evidence) :
    (review check_c74753939a5b_30 e = .missing ∨ review check_c74753939a5b_30 e = .prohibited) ↔
    conflict check_c74753939a5b_30 e := conflict_iff check_c74753939a5b_30 e
example : tests check_c74753939a5b_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
