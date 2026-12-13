import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第二十三条（节选）　违反本条例第十条规定，建设单位未建立相应的专利侵权防范机制致使建设工程发生专利纠纷造成恶劣影响的，由同级人民政府管理专利工作的部门予以通报批评，并由有关部门按照规定对相关责任人予以行政处分。
处分对象及认定核对
-/
def check_515045575a24_23 : Rule :=
  ⟨"违反本条例第十条规定，建设单位未建立相应的专利侵权防范机制致使建设工程发生专利纠纷造成恶劣影响的", "由同级人民政府管理专利工作的部门予以通报批评，并由有关部门按照规定对相关责任人予以行政处分", .discipline⟩
theorem rule_515045575a24_23 (e : Evidence) :
    inspectCase check_515045575a24_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_515045575a24_23.situation = .yes ∧ e.responseScope check_515045575a24_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_515045575a24_23.branch e = .yes ∧
    e.record check_515045575a24_23.branch check_515045575a24_23.response = .yes :=
  documented_iff check_515045575a24_23 e
example : tests check_515045575a24_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第四十五条（节选）　企业违反本条例第二十条规定，对依法履行工资集体协商职责的协商代表给予不公正待遇，进行打击报复，未经协商代表本人同意调动其工作岗位、变更或者解除劳动合同的，由人力资源和社会保障主管部门责令其限期改正；造成损失的，给予赔偿。
责令事项及前提核对
-/
def check_e54f0ca5cc62_45 : Rule :=
  ⟨"企业违反本条例第二十条规定，对依法履行工资集体协商职责的协商代表给予不公正待遇，进行打击报复，未经协商代表本人同意调动其工作岗位、变更或者解除劳动合同的", "由人力资源和社会保障主管部门责令其限期改正", .rectify⟩
theorem rule_e54f0ca5cc62_45 (e : Evidence) :
    inspectCase check_e54f0ca5cc62_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e54f0ca5cc62_45.situation = .yes ∧ e.responseScope check_e54f0ca5cc62_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e54f0ca5cc62_45.branch e = .yes ∧
    e.record check_e54f0ca5cc62_45.branch check_e54f0ca5cc62_45.response = .yes :=
  documented_iff check_e54f0ca5cc62_45 e
example : tests check_e54f0ca5cc62_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第四十八条（节选）　保护责任人违反本条例第二十九条第二款的规定，无正当理由拒不履行保护责任，致使历史建筑被列入濒危名单或者对历史建筑造成破坏性影响的，由名城保护主管部门责令履行保护责任、限期恢复原状或者采取其他补救措施。
责令事项及前提核对
-/
def check_f480ea87c881_48 : Rule :=
  ⟨"保护责任人违反本条例第二十九条第二款的规定，无正当理由拒不履行保护责任，致使历史建筑被列入濒危名单或者对历史建筑造成破坏性影响的", "由名城保护主管部门责令履行保护责任、限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_f480ea87c881_48 (e : Evidence) :
    inspectCase check_f480ea87c881_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f480ea87c881_48.situation = .yes ∧ e.responseScope check_f480ea87c881_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f480ea87c881_48.branch e = .yes ∧
    e.record check_f480ea87c881_48.branch check_f480ea87c881_48.response = .yes :=
  documented_iff check_f480ea87c881_48 e
example : tests check_f480ea87c881_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第四十七条（节选）　对违反本条例规定的行为，《中华人民共和国城乡规划法》《浙江省城乡规划条例》等法律、法规已有处罚规定的，按照相关规定处罚。
处理依据转引核对
-/
def check_6e1d1f706004_47 : Rule :=
  ⟨"对违反本条例规定的行为，《中华人民共和国城乡规划法》《浙江省城乡规划条例》等法律、法规已有处罚规定的", "按照相关规定处罚", .refer⟩
theorem rule_6e1d1f706004_47 (e : Evidence) :
    inspectCase check_6e1d1f706004_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e1d1f706004_47.situation = .yes ∧ e.responseScope check_6e1d1f706004_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e1d1f706004_47.branch e = .yes ∧
    e.record check_6e1d1f706004_47.branch check_6e1d1f706004_47.response = .yes :=
  documented_iff check_6e1d1f706004_47 e
example : tests check_6e1d1f706004_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第五十四条（节选）　对违反本条例规定的行为，城市供水行政主管部门可委托符合行政处罚法规定的事业组织进行处罚。
处罚条件及认定核对
-/
def check_0d59ff57251f_54 : Rule :=
  ⟨"对违反本条例规定的行为", "城市供水行政主管部门可委托符合行政处罚法规定的事业组织进行处罚", .impose⟩
theorem rule_0d59ff57251f_54 (e : Evidence) :
    inspectCase check_0d59ff57251f_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d59ff57251f_54.situation = .yes ∧ e.responseScope check_0d59ff57251f_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d59ff57251f_54.branch e = .yes ∧
    e.record check_0d59ff57251f_54.branch check_0d59ff57251f_54.response = .yes :=
  documented_iff check_0d59ff57251f_54 e
example : tests check_0d59ff57251f_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第五十五条（节选）　违反本条例的行为中，涉及其他行政部门的，由有关行政管理部门依照相关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_0d59ff57251f_55 : Rule :=
  ⟨"违反本条例的行为中，涉及其他行政部门的", "由有关行政管理部门依照相关法律、法规予以处罚", .impose⟩
theorem rule_0d59ff57251f_55 (e : Evidence) :
    inspectCase check_0d59ff57251f_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d59ff57251f_55.situation = .yes ∧ e.responseScope check_0d59ff57251f_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d59ff57251f_55.branch e = .yes ∧
    e.record check_0d59ff57251f_55.branch check_0d59ff57251f_55.response = .yes :=
  documented_iff check_0d59ff57251f_55 e
example : tests check_0d59ff57251f_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第四十二条（节选）　违反本条例第二十条第一款规定，建设单位未实施白蚁预防处理的，由市房产主管部门和区、县（市）住房城乡建设主管部门按照规定权限责令限期改正，处一万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_f55caa1537d5_42 : Rule :=
  ⟨"违反本条例第二十条第一款规定，建设单位未实施白蚁预防处理的", "由市房产主管部门和区、县（市）住房城乡建设主管部门按照规定权限责令限期改正，处一万元以上三万元以下罚款", .rectify⟩
theorem rule_f55caa1537d5_42 (e : Evidence) :
    inspectCase check_f55caa1537d5_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f55caa1537d5_42.situation = .yes ∧ e.responseScope check_f55caa1537d5_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f55caa1537d5_42.branch e = .yes ∧
    e.record check_f55caa1537d5_42.branch check_f55caa1537d5_42.response = .yes :=
  documented_iff check_f55caa1537d5_42 e
example : tests check_f55caa1537d5_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第六十三条（节选）　违反本条例规定涉及其他法律、法规的，依照法律、法规的规定进行处罚。
处理依据转引核对
-/
def check_c7039608f55f_63 : Rule :=
  ⟨"违反本条例规定涉及其他法律、法规的", "依照法律、法规的规定进行处罚", .refer⟩
theorem rule_c7039608f55f_63 (e : Evidence) :
    inspectCase check_c7039608f55f_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7039608f55f_63.situation = .yes ∧ e.responseScope check_c7039608f55f_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7039608f55f_63.branch e = .yes ∧
    e.record check_c7039608f55f_63.branch check_c7039608f55f_63.response = .yes :=
  documented_iff check_c7039608f55f_63 e
example : tests check_c7039608f55f_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
