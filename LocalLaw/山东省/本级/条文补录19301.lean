import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第五十四条（节选）　情节严重的，应追缴已给予该农民专业合作社的部分或者全部财政扶持资金，并依法追究其法律责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_902dd3cdc014_54 : Rule :=
  ⟨"情节严重的", "应追缴已给予该农民专业合作社的部分或者全部财政扶持资金，并依法追究其法律责任", .liability⟩
theorem rule_902dd3cdc014_54 (e : Evidence) :
    inspectCase check_902dd3cdc014_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_902dd3cdc014_54.situation = .yes ∧ e.responseScope check_902dd3cdc014_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_902dd3cdc014_54.branch e = .yes ∧
    e.record check_902dd3cdc014_54.branch check_902dd3cdc014_54.response = .yes :=
  documented_iff check_902dd3cdc014_54 e
example : tests check_902dd3cdc014_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第三十二条（节选）　县级以上人民政府及其土地、农业等行政主管部门工作人员在基本农田保护管理工作中有下列情形之一的，依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_8b9c7bb76098_32 : Rule :=
  ⟨"县级以上人民政府及其土地、农业等行政主管部门工作人员在基本农田保护管理工作中有下列情形之一的", "依法给予行政处分", .discipline⟩
theorem rule_8b9c7bb76098_32 (e : Evidence) :
    inspectCase check_8b9c7bb76098_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b9c7bb76098_32.situation = .yes ∧ e.responseScope check_8b9c7bb76098_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b9c7bb76098_32.branch e = .yes ∧
    e.record check_8b9c7bb76098_32.branch check_8b9c7bb76098_32.response = .yes :=
  documented_iff check_8b9c7bb76098_32 e
example : tests check_8b9c7bb76098_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十七条（节选）　情节严重的，予以通报批评并取消其教育工作评先评优资格或者撤销先进单位称号，对学校直接负责的主管人员和其他直接责任人员依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_a9a199b748f7_57 : Rule :=
  ⟨"情节严重的", "予以通报批评并取消其教育工作评先评优资格或者撤销先进单位称号，对学校直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a9a199b748f7_57 (e : Evidence) :
    inspectCase check_a9a199b748f7_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a9a199b748f7_57.situation = .yes ∧ e.responseScope check_a9a199b748f7_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a9a199b748f7_57.branch e = .yes ∧
    e.record check_a9a199b748f7_57.branch check_a9a199b748f7_57.response = .yes :=
  documented_iff check_a9a199b748f7_57 e
example : tests check_a9a199b748f7_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十七条（节选）　违反本办法规定，招标项目的招标内容应当经项目审批部门核准而未经核准，擅自进行招标的，或者对核准的招标内容作出变更后未按规定重新办理核准手续的，由项目审批部门给予警告，责令限期改正，可以并处一万元以上三万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_6abcebca8cd5_47 : Rule :=
  ⟨"违反本办法规定，招标项目的招标内容应当经项目审批部门核准而未经核准，擅自进行招标的，或者对核准的招标内容作出变更后未按规定重新办理核准手续的", "由项目审批部门给予警告，责令限期改正，可以并处一万元以上三万元以下罚款", .impose⟩
theorem rule_6abcebca8cd5_47 (e : Evidence) :
    inspectCase check_6abcebca8cd5_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6abcebca8cd5_47.situation = .yes ∧ e.responseScope check_6abcebca8cd5_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6abcebca8cd5_47.branch e = .yes ∧
    e.record check_6abcebca8cd5_47.branch check_6abcebca8cd5_47.response = .yes :=
  documented_iff check_6abcebca8cd5_47 e
example : tests check_6abcebca8cd5_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第五十三条（节选）　有关行政监督部门在招标投标监督活动中有下列行为之一的，责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_6abcebca8cd5_53 : Rule :=
  ⟨"有关行政监督部门在招标投标监督活动中有下列行为之一的", "责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_6abcebca8cd5_53 (e : Evidence) :
    inspectCase check_6abcebca8cd5_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6abcebca8cd5_53.situation = .yes ∧ e.responseScope check_6abcebca8cd5_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6abcebca8cd5_53.branch e = .yes ∧
    e.record check_6abcebca8cd5_53.branch check_6abcebca8cd5_53.response = .yes :=
  documented_iff check_6abcebca8cd5_53 e
example : tests check_6abcebca8cd5_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十二条（节选）　拒不执行的，处五百元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_f8d99323e4e3_72 : Rule :=
  ⟨"拒不执行的", "处五百元罚款", .impose⟩
theorem rule_f8d99323e4e3_72 (e : Evidence) :
    inspectCase check_f8d99323e4e3_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8d99323e4e3_72.situation = .yes ∧ e.responseScope check_f8d99323e4e3_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8d99323e4e3_72.branch e = .yes ∧
    e.record check_f8d99323e4e3_72.branch check_f8d99323e4e3_72.response = .yes :=
  documented_iff check_f8d99323e4e3_72 e
example : tests check_f8d99323e4e3_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十五条（节选）　违反本办法第四十五条规定的，在规定时速以上不足百分之十的，给予警告；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_f8d99323e4e3_75 : Rule :=
  ⟨"违反本办法第四十五条规定的，在规定时速以上不足百分之十的", "给予警告", .impose⟩
theorem rule_f8d99323e4e3_75 (e : Evidence) :
    inspectCase check_f8d99323e4e3_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8d99323e4e3_75.situation = .yes ∧ e.responseScope check_f8d99323e4e3_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8d99323e4e3_75.branch e = .yes ∧
    e.record check_f8d99323e4e3_75.branch check_f8d99323e4e3_75.response = .yes :=
  documented_iff check_f8d99323e4e3_75 e
example : tests check_f8d99323e4e3_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第三十一条（节选）　对依法应当追究有关人员责任的，向有关主管机关、单位提出给予处分的建议；
本项后果与明列前提下的处分对象及认定核对
-/
def check_a35c85e95ada_31 : Rule :=
  ⟨"对依法应当追究有关人员责任的", "向有关主管机关、单位提出给予处分的建议", .discipline⟩
theorem rule_a35c85e95ada_31 (e : Evidence) :
    inspectCase check_a35c85e95ada_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a35c85e95ada_31.situation = .yes ∧ e.responseScope check_a35c85e95ada_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a35c85e95ada_31.branch e = .yes ∧
    e.record check_a35c85e95ada_31.branch check_a35c85e95ada_31.response = .yes :=
  documented_iff check_a35c85e95ada_31 e
example : tests check_a35c85e95ada_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第五十四条（节选）　住房城乡建设主管部门和其他有关部门，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_a1f0a083c243_54 : Rule :=
  ⟨"住房城乡建设主管部门和其他有关部门，违反本条例规定，有下列行为之一的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a1f0a083c243_54 (e : Evidence) :
    inspectCase check_a1f0a083c243_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1f0a083c243_54.situation = .yes ∧ e.responseScope check_a1f0a083c243_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1f0a083c243_54.branch e = .yes ∧
    e.record check_a1f0a083c243_54.branch check_a1f0a083c243_54.response = .yes :=
  documented_iff check_a1f0a083c243_54 e
example : tests check_a1f0a083c243_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第五十三条（节选）　县级以上人民政府及其有关部门在发展循环经济工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_9a5819594652_53 : Rule :=
  ⟨"县级以上人民政府及其有关部门在发展循环经济工作中，有下列行为之一的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_9a5819594652_53 (e : Evidence) :
    inspectCase check_9a5819594652_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a5819594652_53.situation = .yes ∧ e.responseScope check_9a5819594652_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a5819594652_53.branch e = .yes ∧
    e.record check_9a5819594652_53.branch check_9a5819594652_53.response = .yes :=
  documented_iff check_9a5819594652_53 e
example : tests check_9a5819594652_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第六十四条（节选）　县级以上人民政府、有关部门及其工作人员在港口管理工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_4d5da570eeed_64 : Rule :=
  ⟨"县级以上人民政府、有关部门及其工作人员在港口管理工作中有下列行为之一的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4d5da570eeed_64 (e : Evidence) :
    inspectCase check_4d5da570eeed_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d5da570eeed_64.situation = .yes ∧ e.responseScope check_4d5da570eeed_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d5da570eeed_64.branch e = .yes ∧
    e.record check_4d5da570eeed_64.branch check_4d5da570eeed_64.response = .yes :=
  documented_iff check_4d5da570eeed_64 e
example : tests check_4d5da570eeed_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第五十条（节选）　造成消费者人身、财产或者其他损害的，依法承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_9ca261700e48_50 : Rule :=
  ⟨"造成消费者人身、财产或者其他损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_9ca261700e48_50 (e : Evidence) :
    inspectCase check_9ca261700e48_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ca261700e48_50.situation = .yes ∧ e.responseScope check_9ca261700e48_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ca261700e48_50.branch e = .yes ∧
    e.record check_9ca261700e48_50.branch check_9ca261700e48_50.response = .yes :=
  documented_iff check_9ca261700e48_50 e
example : tests check_9ca261700e48_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
