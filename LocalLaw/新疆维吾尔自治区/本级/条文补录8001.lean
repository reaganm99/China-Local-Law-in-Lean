import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十二条（节选）　开发区内的资源、市场、产业实行开放，企业或个人可以采用合作、合资、独资等形式进行开发利用，但法律法规另有规定的除外。
另有规定例外核对
-/
def check_8dbf4e1cf7ea_32 : Rule :=
  ⟨"开发区内的资源、市场、产业实行开放，企业或个人可以采用合作、合资、独资等形式进行开发利用，但", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_8dbf4e1cf7ea_32 (e : Evidence) :
    review check_8dbf4e1cf7ea_32 e = branch check_8dbf4e1cf7ea_32 ↔ matched check_8dbf4e1cf7ea_32 e :=
  branch_iff check_8dbf4e1cf7ea_32 e
example : tests check_8dbf4e1cf7ea_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
