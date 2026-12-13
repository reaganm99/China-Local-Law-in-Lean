import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第二十条（节选）　阻碍秸秆露天焚烧监督管理工作人员依法执行职务，构成违反治安管理行为的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c3614a2155ae_20 : Rule :=
  ⟨"阻碍秸秆露天焚烧监督管理工作人员依法执行职务，构成违反治安管理行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_c3614a2155ae_20 (e : Evidence) :
    inspectCase check_c3614a2155ae_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3614a2155ae_20.situation = .yes ∧ e.responseScope check_c3614a2155ae_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3614a2155ae_20.branch e = .yes ∧
    e.record check_c3614a2155ae_20.branch check_c3614a2155ae_20.response = .yes :=
  documented_iff check_c3614a2155ae_20 e
example : tests check_c3614a2155ae_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
