import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第六十七条（节选）　违反本条例的行为，法律、法规另有规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_aca150766727_67 : Rule :=
  ⟨"违反本条例的行为，法律、法规另有规定的", "从其规定", .refer⟩
theorem rule_aca150766727_67 (e : Evidence) :
    inspectCase check_aca150766727_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aca150766727_67.situation = .yes ∧ e.responseScope check_aca150766727_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aca150766727_67.branch e = .yes ∧
    e.record check_aca150766727_67.branch check_aca150766727_67.response = .yes :=
  documented_iff check_aca150766727_67 e
example : tests check_aca150766727_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第二十条（节选）　违反本条例第九条规定，在芒康盐井古盐田保护范围内从事相关禁止行为的，由文化（文物）、公安、自然资源、生态环境、水利、林业和草原等部门按照职责依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_32a775fc5d39_20 : Rule :=
  ⟨"违反本条例第九条规定，在芒康盐井古盐田保护范围内从事相关禁止行为的", "由文化（文物）、公安、自然资源、生态环境、水利、林业和草原等部门按照职责依法予以处罚", .impose⟩
theorem rule_32a775fc5d39_20 (e : Evidence) :
    inspectCase check_32a775fc5d39_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32a775fc5d39_20.situation = .yes ∧ e.responseScope check_32a775fc5d39_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32a775fc5d39_20.branch e = .yes ∧
    e.record check_32a775fc5d39_20.branch check_32a775fc5d39_20.response = .yes :=
  documented_iff check_32a775fc5d39_20 e
example : tests check_32a775fc5d39_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
