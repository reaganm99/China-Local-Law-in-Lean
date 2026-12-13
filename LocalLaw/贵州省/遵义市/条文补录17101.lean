import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第五十三条（节选）　县级人民政府和市新区管理机构未完成湘江年度水环境保护目标责任，以及县级人民政府和市新区管理机构主要负责人在任期内不依法履职或者怠于履行法定职责，致使本辖区湘江水环境保护目标绩效考核不能通过、辖区内湘江水环境保护目标不能实现的，依法给予处分。
明列前提下的处分对象及认定核对
-/
def check_1c72648fcff6_53 : Rule :=
  ⟨"县级人民政府和市新区管理机构未完成湘江年度水环境保护目标责任，以及县级人民政府和市新区管理机构主要负责人在任期内不依法履职或者怠于履行法定职责，致使本辖区湘江水环境保护目标绩效考核不能通过、辖区内湘江水环境保护目标不能实现的", "依法给予处分", .discipline⟩
theorem rule_1c72648fcff6_53 (e : Evidence) :
    inspectCase check_1c72648fcff6_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c72648fcff6_53.situation = .yes ∧ e.responseScope check_1c72648fcff6_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c72648fcff6_53.branch e = .yes ∧
    e.record check_1c72648fcff6_53.branch check_1c72648fcff6_53.response = .yes :=
  documented_iff check_1c72648fcff6_53 e
example : tests check_1c72648fcff6_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
