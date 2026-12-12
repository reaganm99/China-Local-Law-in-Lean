import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第十六条（节选）　实行政府指导价的，由发展改革部门会同有关部门，按照不同区域、位置、时段、占用时长等因素，科学制定收费标准，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_93cc26c20709_16 : Rule := ⟨"实行政府指导价的，由发展改革部门会同有关部门，按照不同区域、位置、时段、占用时长等因素，科学制定收费标准，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_93cc26c20709_16 (e : Evidence) : review check_93cc26c20709_16 e = .met ↔ inOrder check_93cc26c20709_16 e :=
  ordered_iff check_93cc26c20709_16 e
example : tests check_93cc26c20709_16 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第六条（节选）　市、县（市）、石龙区城市市容和环境卫生行政主管部门应当会同自然资源和规划部门，根据城市总体规划编制城市市容和环境卫生专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_f98936faa82b_6 : Rule := ⟨"市、县（市）、石龙区城市市容和环境卫生行政主管部门应当会同自然资源和规划部门，根据城市总体规划编制城市市容和环境卫生专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_f98936faa82b_6 (e : Evidence) : review check_f98936faa82b_6 e = .met ↔ inOrder check_f98936faa82b_6 e :=
  ordered_iff check_f98936faa82b_6 e
example : tests check_f98936faa82b_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
