import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第四十三条（节选）　街道办事处所辖区域内村民建设住宅的管理，由街道办事处参照本条例对乡镇人民政府的规定，履行相关职责，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_3b7e8ad42dc8_43 : Rule :=
  ⟨"街道办事处所辖区域内村民建设住宅的管理，由街道办事处参照本条例对乡镇人民政府的规定，履行相关职责，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_3b7e8ad42dc8_43 (e : Evidence) :
    review check_3b7e8ad42dc8_43 e = branch check_3b7e8ad42dc8_43 ↔ matched check_3b7e8ad42dc8_43 e :=
  branch_iff check_3b7e8ad42dc8_43 e
example : tests check_3b7e8ad42dc8_43 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
