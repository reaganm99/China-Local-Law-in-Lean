import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第二十二条（节选）　各级人民政府及其有关部门在病媒生物预防控制工作中不履行或者不正确履行职责的，依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_060b251a21fb_22 : Rule :=
  ⟨"各级人民政府及其有关部门在病媒生物预防控制工作中不履行或者不正确履行职责的", "依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_060b251a21fb_22 (e : Evidence) :
    inspectCase check_060b251a21fb_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_060b251a21fb_22.situation = .yes ∧ e.responseScope check_060b251a21fb_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_060b251a21fb_22.branch e = .yes ∧
    e.record check_060b251a21fb_22.branch check_060b251a21fb_22.response = .yes :=
  documented_iff check_060b251a21fb_22 e
example : tests check_060b251a21fb_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
