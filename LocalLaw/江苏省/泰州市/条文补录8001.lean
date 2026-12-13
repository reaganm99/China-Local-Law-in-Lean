import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第十八条（节选）　列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等方式在公共资源交易平台进行交易，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_b18b82cdcd80_18 : Rule :=
  ⟨"列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等方式在公共资源交易平台进行交易，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_b18b82cdcd80_18 (e : Evidence) :
    review check_b18b82cdcd80_18 e = branch check_b18b82cdcd80_18 ↔ matched check_b18b82cdcd80_18 e :=
  branch_iff check_b18b82cdcd80_18 e
example : tests check_b18b82cdcd80_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第三十一条（节选）　已经实施区域评估的，评估结果应当向社会公开，由区域内市场主体免费共享，不再对市场主体提出单独评估要求，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_b18b82cdcd80_31 : Rule :=
  ⟨"已经实施区域评估的，评估结果应当向社会公开，由区域内市场主体免费共享，不再对市场主体提出单独评估要求，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_b18b82cdcd80_31 (e : Evidence) :
    review check_b18b82cdcd80_31 e = branch check_b18b82cdcd80_31 ↔ matched check_b18b82cdcd80_31 e :=
  branch_iff check_b18b82cdcd80_31 e
example : tests check_b18b82cdcd80_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
