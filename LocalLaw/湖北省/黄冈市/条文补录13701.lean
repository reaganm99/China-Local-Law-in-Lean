import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第三十一条（节选）　在陆域及集雨区范围内违反本条例规定的，由涉库的县人民政府及有关部门依法处罚；在水域及岸线范围内违反本条例规定的，由白莲河库区管理机构依法处罚。
处罚条件及认定核对
-/
def check_4d5783b3d225_31 : Rule :=
  ⟨"在陆域及集雨区范围内违反本条例规定的", "由涉库的县人民政府及有关部门依法处罚", .impose⟩
theorem rule_4d5783b3d225_31 (e : Evidence) :
    inspectCase check_4d5783b3d225_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d5783b3d225_31.situation = .yes ∧ e.responseScope check_4d5783b3d225_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d5783b3d225_31.branch e = .yes ∧
    e.record check_4d5783b3d225_31.branch check_4d5783b3d225_31.response = .yes :=
  documented_iff check_4d5783b3d225_31 e
example : tests check_4d5783b3d225_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第三十条（节选）　村(居)民委员会违反本条例规定，不履行巡查、报告和协助职责的，由乡(镇)人民政府、街道办事处予以通报批评，责令限期改正。
责令事项及前提核对
-/
def check_3d4d48a10e05_30 : Rule :=
  ⟨"村(居)民委员会违反本条例规定，不履行巡查、报告和协助职责的", "由乡(镇)人民政府、街道办事处予以通报批评，责令限期改正", .rectify⟩
theorem rule_3d4d48a10e05_30 (e : Evidence) :
    inspectCase check_3d4d48a10e05_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d4d48a10e05_30.situation = .yes ∧ e.responseScope check_3d4d48a10e05_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d4d48a10e05_30.branch e = .yes ∧
    e.record check_3d4d48a10e05_30.branch check_3d4d48a10e05_30.response = .yes :=
  documented_iff check_3d4d48a10e05_30 e
example : tests check_3d4d48a10e05_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
