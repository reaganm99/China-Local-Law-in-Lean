import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第二条（节选）　海岸带、海防林带、江河两岸、红树林保护区、地质公园、古树名木保护范围、林地、水库周围、饮用水源保护区、铁路、公路沿线两侧等的绿地控制线的管理，法律、法规另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_478a8727bc8a_2 : Rule :=
  ⟨"海岸带、海防林带、江河两岸、红树林保护区、地质公园、古树名木保护范围、林地、水库周围、饮用水源保护区、铁路、公路沿线两侧等的绿地控制线的管理，", "法律、法规另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_478a8727bc8a_2 (e : Evidence) :
    review check_478a8727bc8a_2 e = branch check_478a8727bc8a_2 ↔ matched check_478a8727bc8a_2 e :=
  branch_iff check_478a8727bc8a_2 e
example : tests check_478a8727bc8a_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第四条（节选）　但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_bae2b395882f_4 : Rule :=
  ⟨"但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_bae2b395882f_4 (e : Evidence) :
    review check_bae2b395882f_4 e = branch check_bae2b395882f_4 ↔ matched check_bae2b395882f_4 e :=
  branch_iff check_bae2b395882f_4 e
example : tests check_bae2b395882f_4 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
