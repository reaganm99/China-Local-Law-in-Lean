import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文节选
第六条（节选）　市、县（市、区）人民政府应当统筹推进候鸟保护与经济发展，
统筹推进职责核对
-/
def check_916ea3522b27_6 : Rule := ⟨"市、县（市、区）人民政府", .combined, "统筹推进", "候鸟保护与经济发展"⟩
theorem rule_916ea3522b27_6 (e : Evidence) :
    review check_916ea3522b27_6 e = .met ↔ fulfilled check_916ea3522b27_6 e :=
  met_iff check_916ea3522b27_6 e
example : tests check_916ea3522b27_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第五条（节选）　乡镇人民政府和街道办事处负责本辖区内历史文化名城、名镇、名村的保护和监督管理工作，基层群众性自治组织应当协助做好有关工作。
协助职责核对
-/
def check_a45f5beba1f6_5 : Rule := ⟨"乡镇人民政府和街道办事处负责本辖区内历史文化名城、名镇、名村的保护和监督管理工作，基层群众性自治组织", .assistance, "协助", "做好有关工作"⟩
theorem rule_a45f5beba1f6_5 (e : Evidence) :
    review check_a45f5beba1f6_5 e = .met ↔ fulfilled check_a45f5beba1f6_5 e :=
  met_iff check_a45f5beba1f6_5 e
example : tests check_a45f5beba1f6_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第八条（节选）　城市人民政府及其市容和环境卫生工作相关部门，应当加强城市市容和环境卫生管理法律、法规和环境卫生知识的宣传教育，
加强工作力度核对
-/
def check_4d364b380e72_8 : Rule := ⟨"城市人民政府及其市容和环境卫生工作相关部门，", .strengthen, "加强", "城市市容和环境卫生管理法律、法规和环境卫生知识的宣传教育"⟩
theorem rule_4d364b380e72_8 (e : Evidence) :
    review check_4d364b380e72_8 e = .met ↔ fulfilled check_4d364b380e72_8 e :=
  met_iff check_4d364b380e72_8 e
example : tests check_4d364b380e72_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
