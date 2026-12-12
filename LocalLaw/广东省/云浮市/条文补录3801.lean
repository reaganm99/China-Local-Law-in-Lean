import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第九条（节选）　市容和环境卫生责任区的责任人应当按照相关法律法规和本条例的要求，做好责任区内的市容和环境卫生工作。
依规办理核对
-/
def check_00aef399f7f7_9 : Rule := ⟨"市容和环境卫生责任区的责任人", none, .applyRule, "相关法律法规和本条例的要求",
    "相关法律法规和本条例的要求", [], some "做好责任区内的市容和环境卫生工作"⟩
theorem rule_00aef399f7f7_9 (e : Evidence) :
    review check_00aef399f7f7_9 e = .unmet ↔ gap check_00aef399f7f7_9 e :=
  gap_iff check_00aef399f7f7_9 e
example : tests check_00aef399f7f7_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第四十六条（节选）　农村生活污水处理过程中产生的污泥的处理处置方式应当根据农村生活污水处理设施处理规模、污泥产生量以及资源化利用途径等条件进行选择。
办理依据核对
-/
def check_a17d194bf51c_46 : Rule := ⟨"农村生活污水处理过程中产生的污泥的处理处置方式", none, .basedOn, "农村生活污水处理设施处理规模、污泥产生量以及资源化利用途径等条件",
    "农村生活污水处理设施处理规模、污泥产生量以及资源化利用途径等条件", [], some "进行选择"⟩
theorem rule_a17d194bf51c_46 (e : Evidence) :
    review check_a17d194bf51c_46 e = .unmet ↔ gap check_a17d194bf51c_46 e :=
  gap_iff check_a17d194bf51c_46 e
example : tests check_a17d194bf51c_46 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
