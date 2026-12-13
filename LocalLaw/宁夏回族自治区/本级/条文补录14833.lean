import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十九条（节选）　购买、使用直接用于农业、畜牧业、渔业、林业生产的生产资料或者接受相关服务，其合法权益受到损害的，法律、法规有规定的，从其规定；
另有规定援引核对
-/
def check_3bcca7453f14_39 : Rule :=
  ⟨"购买、使用直接用于农业、畜牧业、渔业、林业生产的生产资料或者接受相关服务，其合法权益受到损害的，", "法律、法规有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_3bcca7453f14_39 (e : Evidence) :
    review check_3bcca7453f14_39 e = branch check_3bcca7453f14_39 ↔ matched check_3bcca7453f14_39 e :=
  branch_iff check_3bcca7453f14_39 e
example : tests check_3bcca7453f14_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
