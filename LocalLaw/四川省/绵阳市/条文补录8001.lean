import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二条（节选）　法律、法规对历史文化遗址中涉及的文物、红色资源、历史建筑、古树名木的保护等有规定的，从其规定。
另有规定援引核对
-/
def check_c2bddb678f07_2 : Rule :=
  ⟨"", "法律、法规对历史文化遗址中涉及的文物、红色资源、历史建筑、古树名木的保护等有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_c2bddb678f07_2 (e : Evidence) :
    review check_c2bddb678f07_2 e = branch check_c2bddb678f07_2 ↔ matched check_c2bddb678f07_2 e :=
  branch_iff check_c2bddb678f07_2 e
example : tests check_c2bddb678f07_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第六十七条（节选）　除法律法规另有规定外，应当将行政许可、行政处罚等信息在七个工作日内通过政府网站公开。
另有规定例外核对
-/
def check_76429ab315e3_67 : Rule :=
  ⟨"除", "法律法规另有规定", "外，应当将行政许可、行政处罚等信息在七个工作日内通过政府网站公开", .law, [.regulation], false⟩
theorem rule_76429ab315e3_67 (e : Evidence) :
    review check_76429ab315e3_67 e = branch check_76429ab315e3_67 ↔ matched check_76429ab315e3_67 e :=
  branch_iff check_76429ab315e3_67 e
example : tests check_76429ab315e3_67 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
