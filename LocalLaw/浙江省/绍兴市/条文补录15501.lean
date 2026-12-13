import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第三十一条（节选）　违反本条例规定，污损、侵占、破坏或者歪曲、丑化、亵渎名人文化资源的，由有关部门按照职责责令改正；
明示条件分句·责令事项及前提核对
-/
def check_2a953d9968cd_31 : Rule :=
  ⟨"违反本条例规定，污损、侵占、破坏或者歪曲、丑化、亵渎名人文化资源的", "由有关部门按照职责责令改正", .rectify⟩
theorem rule_2a953d9968cd_31 (e : Evidence) :
    inspectCase check_2a953d9968cd_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a953d9968cd_31.situation = .yes ∧ e.responseScope check_2a953d9968cd_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a953d9968cd_31.branch e = .yes ∧
    e.record check_2a953d9968cd_31.branch check_2a953d9968cd_31.response = .yes :=
  documented_iff check_2a953d9968cd_31 e
example : tests check_2a953d9968cd_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第四十条（节选）　违反本条例第十二条第三项规定，在风景名胜区和其它旅游景区乱扔垃圾或者在景物、设施上刻画、涂污的，由风景名胜区管理机构或者综合行政执法部门按照职责责令恢复原状或者采取其他补救措施，处五十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_77715e9478cf_40 : Rule :=
  ⟨"违反本条例第十二条第三项规定，在风景名胜区和其它旅游景区乱扔垃圾或者在景物、设施上刻画、涂污的", "由风景名胜区管理机构或者综合行政执法部门按照职责责令恢复原状或者采取其他补救措施，处五十元罚款", .impose⟩
theorem rule_77715e9478cf_40 (e : Evidence) :
    inspectCase check_77715e9478cf_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77715e9478cf_40.situation = .yes ∧ e.responseScope check_77715e9478cf_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77715e9478cf_40.branch e = .yes ∧
    e.record check_77715e9478cf_40.branch check_77715e9478cf_40.response = .yes :=
  documented_iff check_77715e9478cf_40 e
example : tests check_77715e9478cf_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
