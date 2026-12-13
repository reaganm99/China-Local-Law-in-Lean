import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第三十四条（节选）　违反本规定其他规定的，依照有关法律、法规处罚。
处理依据转引核对
-/
def check_03b79c1e8901_34 : Rule :=
  ⟨"违反本规定其他规定的", "依照有关法律、法规处罚", .refer⟩
theorem rule_03b79c1e8901_34 (e : Evidence) :
    inspectCase check_03b79c1e8901_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03b79c1e8901_34.situation = .yes ∧ e.responseScope check_03b79c1e8901_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03b79c1e8901_34.branch e = .yes ∧
    e.record check_03b79c1e8901_34.branch check_03b79c1e8901_34.response = .yes :=
  documented_iff check_03b79c1e8901_34 e
example : tests check_03b79c1e8901_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第二十条（节选）　(三)寺庙擅自焚化非焚化对象的遗体，责令改正，没收违法所得，可以并处违法所得1倍以上3倍以下的罚款。
责令事项及前提核对
-/
def check_76ae26ece708_20 : Rule :=
  ⟨"(三)寺庙擅自焚化非焚化对象的遗体", "责令改正，没收违法所得，可以并处违法所得1倍以上3倍以下的罚款", .rectify⟩
theorem rule_76ae26ece708_20 (e : Evidence) :
    inspectCase check_76ae26ece708_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76ae26ece708_20.situation = .yes ∧ e.responseScope check_76ae26ece708_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76ae26ece708_20.branch e = .yes ∧
    e.record check_76ae26ece708_20.branch check_76ae26ece708_20.response = .yes :=
  documented_iff check_76ae26ece708_20 e
example : tests check_76ae26ece708_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第二十二条（节选）　殡仪服务人员违反本办法第十三条规定的，由市、县(市)民政局责令改正、退赔或给予行政处分。
责令事项及前提核对
-/
def check_76ae26ece708_22 : Rule :=
  ⟨"殡仪服务人员违反本办法第十三条规定的", "由市、县(市)民政局责令改正、退赔或给予行政处分", .rectify⟩
theorem rule_76ae26ece708_22 (e : Evidence) :
    inspectCase check_76ae26ece708_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76ae26ece708_22.situation = .yes ∧ e.responseScope check_76ae26ece708_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76ae26ece708_22.branch e = .yes ∧
    e.record check_76ae26ece708_22.branch check_76ae26ece708_22.response = .yes :=
  documented_iff check_76ae26ece708_22 e
example : tests check_76ae26ece708_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第四十七条（节选）　违反本规定其他规定的，依照国务院《物业管理条例》、《福建省物业管理条例》等规定予以处罚。
处理依据转引核对
-/
def check_e2cc5eec283e_47 : Rule :=
  ⟨"违反本规定其他规定的", "依照国务院《物业管理条例》、《福建省物业管理条例》等规定予以处罚", .refer⟩
theorem rule_e2cc5eec283e_47 (e : Evidence) :
    inspectCase check_e2cc5eec283e_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2cc5eec283e_47.situation = .yes ∧ e.responseScope check_e2cc5eec283e_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2cc5eec283e_47.branch e = .yes ∧
    e.record check_e2cc5eec283e_47.branch check_e2cc5eec283e_47.response = .yes :=
  documented_iff check_e2cc5eec283e_47 e
example : tests check_e2cc5eec283e_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第二十一条（节选）　对违反《中华人民共和国统计法》构成犯罪的人员，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_92a800910462_21 : Rule :=
  ⟨"对违反《中华人民共和国统计法》构成犯罪的人员", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_92a800910462_21 (e : Evidence) :
    inspectCase check_92a800910462_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92a800910462_21.situation = .yes ∧ e.responseScope check_92a800910462_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92a800910462_21.branch e = .yes ∧
    e.record check_92a800910462_21.branch check_92a800910462_21.response = .yes :=
  documented_iff check_92a800910462_21 e
example : tests check_92a800910462_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十四条（节选）　违反本条例第十六条、第十七条的规定，未经市蔬菜行政主管部门同意或未缴纳新菜地开发建设基金而批准征用、占用蔬菜基地的，其批准文件无效，对直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_32a5609c54be_24 : Rule :=
  ⟨"违反本条例第十六条、第十七条的规定，未经市蔬菜行政主管部门同意或未缴纳新菜地开发建设基金而批准征用、占用蔬菜基地的", "其批准文件无效，对直接责任人员给予行政处分", .discipline⟩
theorem rule_32a5609c54be_24 (e : Evidence) :
    inspectCase check_32a5609c54be_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32a5609c54be_24.situation = .yes ∧ e.responseScope check_32a5609c54be_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32a5609c54be_24.branch e = .yes ∧
    e.record check_32a5609c54be_24.branch check_32a5609c54be_24.response = .yes :=
  documented_iff check_32a5609c54be_24 e
example : tests check_32a5609c54be_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第二十七条（节选）　违反本条例其他规定的，依照有关法律、法规予以处罚。
处理依据转引核对
-/
def check_d4bce5fd1a53_27 : Rule :=
  ⟨"违反本条例其他规定的", "依照有关法律、法规予以处罚", .refer⟩
theorem rule_d4bce5fd1a53_27 (e : Evidence) :
    inspectCase check_d4bce5fd1a53_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4bce5fd1a53_27.situation = .yes ∧ e.responseScope check_d4bce5fd1a53_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4bce5fd1a53_27.branch e = .yes ∧
    e.record check_d4bce5fd1a53_27.branch check_d4bce5fd1a53_27.response = .yes :=
  documented_iff check_d4bce5fd1a53_27 e
example : tests check_d4bce5fd1a53_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第三十五条（节选）　违反本条例其他规定的，由规划、国土资源、林业、水利、环境保护、文物、宗教等相关行政管理部门依据有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_f0449ff03fe0_35 : Rule :=
  ⟨"违反本条例其他规定的", "由规划、国土资源、林业、水利、环境保护、文物、宗教等相关行政管理部门依据有关法律法规予以处罚", .impose⟩
theorem rule_f0449ff03fe0_35 (e : Evidence) :
    inspectCase check_f0449ff03fe0_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0449ff03fe0_35.situation = .yes ∧ e.responseScope check_f0449ff03fe0_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0449ff03fe0_35.branch e = .yes ∧
    e.record check_f0449ff03fe0_35.branch check_f0449ff03fe0_35.response = .yes :=
  documented_iff check_f0449ff03fe0_35 e
example : tests check_f0449ff03fe0_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第二十五条（节选）　违反本办法第十一条至第十五条、第十七条的规定，由农业、渔业、林业、环境保护、卫生、质量技术监督、工商等行政主管部门依据职责分工，按照相关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_f6bc89bb9f93_25 : Rule :=
  ⟨"违反本办法第十一条至第十五条、第十七条的规定", "由农业、渔业、林业、环境保护、卫生、质量技术监督、工商等行政主管部门依据职责分工，按照相关法律、法规予以处罚", .impose⟩
theorem rule_f6bc89bb9f93_25 (e : Evidence) :
    inspectCase check_f6bc89bb9f93_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f6bc89bb9f93_25.situation = .yes ∧ e.responseScope check_f6bc89bb9f93_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f6bc89bb9f93_25.branch e = .yes ∧
    e.record check_f6bc89bb9f93_25.branch check_f6bc89bb9f93_25.response = .yes :=
  documented_iff check_f6bc89bb9f93_25 e
example : tests check_f6bc89bb9f93_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第三十二条（节选）　城乡规划行政主管部门违反本条例第五条、第十三条、第十四条的规定，其批准的建设项目文件无效，由同级人民政府予以撤销，并追究直接责任人的责任。
追责前提及认定核对
-/
def check_e74110da441e_32 : Rule :=
  ⟨"城乡规划行政主管部门违反本条例第五条、第十三条、第十四条的规定", "其批准的建设项目文件无效，由同级人民政府予以撤销，并追究直接责任人的责任", .liability⟩
theorem rule_e74110da441e_32 (e : Evidence) :
    inspectCase check_e74110da441e_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e74110da441e_32.situation = .yes ∧ e.responseScope check_e74110da441e_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e74110da441e_32.branch e = .yes ∧
    e.record check_e74110da441e_32.branch check_e74110da441e_32.response = .yes :=
  documented_iff check_e74110da441e_32 e
example : tests check_e74110da441e_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
