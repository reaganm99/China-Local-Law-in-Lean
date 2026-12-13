import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第三十一条（节选）　除法律、法规另有规定外，监督检查结果应当及时向社会公布。
另有规定例外核对
-/
def check_902c95b2f951_31 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，监督检查结果应当及时向社会公布", .law, [.regulation], false⟩
theorem rule_902c95b2f951_31 (e : Evidence) :
    review check_902c95b2f951_31 e = branch check_902c95b2f951_31 ↔ matched check_902c95b2f951_31 e :=
  branch_iff check_902c95b2f951_31 e
example : tests check_902c95b2f951_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
