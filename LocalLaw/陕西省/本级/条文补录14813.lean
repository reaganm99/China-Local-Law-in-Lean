import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第四十条（节选）　〔国家工作人员责任〕有关行政主管部门和国家工作人员违反本条例规定，不履行企业民主管理监督检查职责，妨碍企业民主管理活动的，由上级行政主管部门或者行政监察部门对负有直接责任的主管人员和直接责任人给予行政处分。
处分对象及认定核对
-/
def check_e69b71c6de7d_40 : Rule :=
  ⟨"〔国家工作人员责任〕有关行政主管部门和国家工作人员违反本条例规定，不履行企业民主管理监督检查职责，妨碍企业民主管理活动的", "由上级行政主管部门或者行政监察部门对负有直接责任的主管人员和直接责任人给予行政处分", .discipline⟩
theorem rule_e69b71c6de7d_40 (e : Evidence) :
    inspectCase check_e69b71c6de7d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e69b71c6de7d_40.situation = .yes ∧ e.responseScope check_e69b71c6de7d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e69b71c6de7d_40.branch e = .yes ∧
    e.record check_e69b71c6de7d_40.branch check_e69b71c6de7d_40.response = .yes :=
  documented_iff check_e69b71c6de7d_40 e
example : tests check_e69b71c6de7d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第八十一条（节选）　各级人民政府有关部门及其工作人员未履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，由上级主管部门或者其所在单位责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_a2b3d4085241_81 : Rule :=
  ⟨"各级人民政府有关部门及其工作人员未履行法定职责或者滥用职权、玩忽职守、徇私舞弊的", "由上级主管部门或者其所在单位责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_a2b3d4085241_81 (e : Evidence) :
    inspectCase check_a2b3d4085241_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2b3d4085241_81.situation = .yes ∧ e.responseScope check_a2b3d4085241_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2b3d4085241_81.branch e = .yes ∧
    e.record check_a2b3d4085241_81.branch check_a2b3d4085241_81.response = .yes :=
  documented_iff check_a2b3d4085241_81 e
example : tests check_a2b3d4085241_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_b507347d699a_51 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_b507347d699a_51 (e : Evidence) :
    inspectCase check_b507347d699a_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b507347d699a_51.situation = .yes ∧ e.responseScope check_b507347d699a_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b507347d699a_51.branch e = .yes ∧
    e.record check_b507347d699a_51.branch check_b507347d699a_51.response = .yes :=
  documented_iff check_b507347d699a_51 e
example : tests check_b507347d699a_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第四十八条（节选）　供水行政主管部门或者其他有关部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者监察机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d676c5667999_48 : Rule :=
  ⟨"供水行政主管部门或者其他有关部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者监察机关给予行政处分", .discipline⟩
theorem rule_d676c5667999_48 (e : Evidence) :
    inspectCase check_d676c5667999_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d676c5667999_48.situation = .yes ∧ e.responseScope check_d676c5667999_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d676c5667999_48.branch e = .yes ∧
    e.record check_d676c5667999_48.branch check_d676c5667999_48.response = .yes :=
  documented_iff check_d676c5667999_48 e
example : tests check_d676c5667999_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第三十二条（节选）　违反本条例第二十一条规定，擅自迁移重点保护建筑的，由设区的市、县（市）负责建筑保护的部门责令恢复原状，可以处该重点保护建筑重置价一倍到三倍的罚款。
责令事项及前提核对
-/
def check_08393770acca_32 : Rule :=
  ⟨"违反本条例第二十一条规定，擅自迁移重点保护建筑的", "由设区的市、县（市）负责建筑保护的部门责令恢复原状，可以处该重点保护建筑重置价一倍到三倍的罚款", .rectify⟩
theorem rule_08393770acca_32 (e : Evidence) :
    inspectCase check_08393770acca_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08393770acca_32.situation = .yes ∧ e.responseScope check_08393770acca_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08393770acca_32.branch e = .yes ∧
    e.record check_08393770acca_32.branch check_08393770acca_32.response = .yes :=
  documented_iff check_08393770acca_32 e
example : tests check_08393770acca_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_39788490fa08_39 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规有处罚规定的", "从其规定", .refer⟩
theorem rule_39788490fa08_39 (e : Evidence) :
    inspectCase check_39788490fa08_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39788490fa08_39.situation = .yes ∧ e.responseScope check_39788490fa08_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39788490fa08_39.branch e = .yes ∧
    e.record check_39788490fa08_39.branch check_39788490fa08_39.response = .yes :=
  documented_iff check_39788490fa08_39 e
example : tests check_39788490fa08_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第四十八条（节选）　有关行政主管部门和森林公园管理机构、管理组织及其工作人员在森林公园管理过程中徇私舞弊、滥用职权、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_47c4715ba7f8_48 : Rule :=
  ⟨"有关行政主管部门和森林公园管理机构、管理组织及其工作人员在森林公园管理过程中徇私舞弊、滥用职权、玩忽职守的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_47c4715ba7f8_48 (e : Evidence) :
    inspectCase check_47c4715ba7f8_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47c4715ba7f8_48.situation = .yes ∧ e.responseScope check_47c4715ba7f8_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47c4715ba7f8_48.branch e = .yes ∧
    e.record check_47c4715ba7f8_48.branch check_47c4715ba7f8_48.response = .yes :=
  documented_iff check_47c4715ba7f8_48 e
example : tests check_47c4715ba7f8_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十三条（节选）　违反本条例第二十四条规定，未使用统一印制、监制的收费票据收费的，由县级以上财政部门或者价格主管部门责令改正，限期退还违法收取的费用，无法退还的收缴财政部门。
责令事项及前提核对
-/
def check_3a6329e2eed0_33 : Rule :=
  ⟨"违反本条例第二十四条规定，未使用统一印制、监制的收费票据收费的", "由县级以上财政部门或者价格主管部门责令改正，限期退还违法收取的费用，无法退还的收缴财政部门", .rectify⟩
theorem rule_3a6329e2eed0_33 (e : Evidence) :
    inspectCase check_3a6329e2eed0_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a6329e2eed0_33.situation = .yes ∧ e.responseScope check_3a6329e2eed0_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a6329e2eed0_33.branch e = .yes ∧
    e.record check_3a6329e2eed0_33.branch check_3a6329e2eed0_33.response = .yes :=
  documented_iff check_3a6329e2eed0_33 e
example : tests check_3a6329e2eed0_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第四十三条（节选）　文化主管部门和其他有关部门的工作人员在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_cd97ca87bbe7_43 : Rule :=
  ⟨"文化主管部门和其他有关部门的工作人员在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_cd97ca87bbe7_43 (e : Evidence) :
    inspectCase check_cd97ca87bbe7_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd97ca87bbe7_43.situation = .yes ∧ e.responseScope check_cd97ca87bbe7_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd97ca87bbe7_43.branch e = .yes ∧
    e.record check_cd97ca87bbe7_43.branch check_cd97ca87bbe7_43.response = .yes :=
  documented_iff check_cd97ca87bbe7_43 e
example : tests check_cd97ca87bbe7_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
