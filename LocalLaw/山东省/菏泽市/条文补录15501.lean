import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第五十三条（节选）　违反本条例规定，供热企业对具备分户用热计量条件且计量器具经法定检测机构检验合格的申请用户不按照用热量收费的，由供热主管部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_bc7809cddabc_53 : Rule :=
  ⟨"违反本条例规定，供热企业对具备分户用热计量条件且计量器具经法定检测机构检验合格的申请用户不按照用热量收费的", "由供热主管部门给予警告，责令限期改正", .impose⟩
theorem rule_bc7809cddabc_53 (e : Evidence) :
    inspectCase check_bc7809cddabc_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc7809cddabc_53.situation = .yes ∧ e.responseScope check_bc7809cddabc_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc7809cddabc_53.branch e = .yes ∧
    e.record check_bc7809cddabc_53.branch check_bc7809cddabc_53.response = .yes :=
  documented_iff check_bc7809cddabc_53 e
example : tests check_bc7809cddabc_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第五十四条（节选）　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_27cc98f88101_54 : Rule :=
  ⟨"违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法给予处罚", .impose⟩
theorem rule_27cc98f88101_54 (e : Evidence) :
    inspectCase check_27cc98f88101_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27cc98f88101_54.situation = .yes ∧ e.responseScope check_27cc98f88101_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27cc98f88101_54.branch e = .yes ∧
    e.record check_27cc98f88101_54.branch check_27cc98f88101_54.response = .yes :=
  documented_iff check_27cc98f88101_54 e
example : tests check_27cc98f88101_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
