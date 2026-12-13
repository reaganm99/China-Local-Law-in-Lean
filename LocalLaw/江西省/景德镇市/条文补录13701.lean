import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第二十六条（节选）　各级人民政府和有关部门在“景德镇制”陶瓷保护工作中未依照本条例规定履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
责令事项及前提核对
-/
def check_efecfacbb795_26 : Rule :=
  ⟨"各级人民政府和有关部门在“景德镇制”陶瓷保护工作中未依照本条例规定履行职责的", "由其上级主管部门、监察机关或者所在单位责令改正", .rectify⟩
theorem rule_efecfacbb795_26 (e : Evidence) :
    inspectCase check_efecfacbb795_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_efecfacbb795_26.situation = .yes ∧ e.responseScope check_efecfacbb795_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_efecfacbb795_26.branch e = .yes ∧
    e.record check_efecfacbb795_26.branch check_efecfacbb795_26.response = .yes :=
  documented_iff check_efecfacbb795_26 e
example : tests check_efecfacbb795_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第二十一条（节选）　各级人民政府和有关部门在瓷业文化遗产保护工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他责任人员依法给予处分。
处理依据转引核对
-/
def check_aead137d30ba_21 : Rule :=
  ⟨"各级人民政府和有关部门在瓷业文化遗产保护工作中不履行或者不正确履行职责的", "依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他责任人员依法给予处分", .refer⟩
theorem rule_aead137d30ba_21 (e : Evidence) :
    inspectCase check_aead137d30ba_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aead137d30ba_21.situation = .yes ∧ e.responseScope check_aead137d30ba_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aead137d30ba_21.branch e = .yes ∧
    e.record check_aead137d30ba_21.branch check_aead137d30ba_21.response = .yes :=
  documented_iff check_aead137d30ba_21 e
example : tests check_aead137d30ba_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
