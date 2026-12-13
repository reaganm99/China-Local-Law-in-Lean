import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第二十四条（节选）　违反本条例第二十二条第一项、第二项规定，由公安机关交通管理部门责令立即改正，拒不执行的，处以一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f8e95ad0b481_24 : Rule :=
  ⟨"违反本条例第二十二条第一项、第二项规定，由公安机关交通管理部门责令立即改正，拒不执行的", "处以一百元罚款", .impose⟩
theorem rule_f8e95ad0b481_24 (e : Evidence) :
    inspectCase check_f8e95ad0b481_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8e95ad0b481_24.situation = .yes ∧ e.responseScope check_f8e95ad0b481_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8e95ad0b481_24.branch e = .yes ∧
    e.record check_f8e95ad0b481_24.branch check_f8e95ad0b481_24.response = .yes :=
  documented_iff check_f8e95ad0b481_24 e
example : tests check_f8e95ad0b481_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第三十二条（节选）　违反本条例规定实施不文明行为，依法应当给予行政处罚的，由相关行政执法部门，依据维护公共秩序、道路交通安全、市容环境卫生等方面相关法律法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_bfd708fa97c9_32 : Rule :=
  ⟨"违反本条例规定实施不文明行为，依法应当给予行政处罚的", "由相关行政执法部门，依据维护公共秩序、道路交通安全、市容环境卫生等方面相关法律法规予以处罚", .impose⟩
theorem rule_bfd708fa97c9_32 (e : Evidence) :
    inspectCase check_bfd708fa97c9_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bfd708fa97c9_32.situation = .yes ∧ e.responseScope check_bfd708fa97c9_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bfd708fa97c9_32.branch e = .yes ∧
    e.record check_bfd708fa97c9_32.branch check_bfd708fa97c9_32.response = .yes :=
  documented_iff check_bfd708fa97c9_32 e
example : tests check_bfd708fa97c9_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
