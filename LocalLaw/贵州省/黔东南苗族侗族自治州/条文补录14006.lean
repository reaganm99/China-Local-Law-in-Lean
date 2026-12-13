import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十三条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目，已建成的，由流域内县级以上人民政府责令拆除或者关闭。
责令事项及前提核对
-/
def check_5a1b3fc336a1_33 : Rule :=
  ⟨"禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目，已建成的", "由流域内县级以上人民政府责令拆除或者关闭", .rectify⟩
theorem rule_5a1b3fc336a1_33 (e : Evidence) :
    inspectCase check_5a1b3fc336a1_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a1b3fc336a1_33.situation = .yes ∧ e.responseScope check_5a1b3fc336a1_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a1b3fc336a1_33.branch e = .yes ∧
    e.record check_5a1b3fc336a1_33.branch check_5a1b3fc336a1_33.response = .yes :=
  documented_iff check_5a1b3fc336a1_33 e
example : tests check_5a1b3fc336a1_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十二条（节选）　违反本条例第十九条规定，擅自调整㵲阳河水系或者擅自填堵、缩窄、硬化㵲阳河河道的，由县级以上地方人民政府水行政主管部门责令停止违法行为、限期改正，恢复原状；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_5a1b3fc336a1_52 : Rule :=
  ⟨"违反本条例第十九条规定，擅自调整㵲阳河水系或者擅自填堵、缩窄、硬化㵲阳河河道的", "由县级以上地方人民政府水行政主管部门责令停止违法行为、限期改正，恢复原状", .rectify⟩
theorem rule_5a1b3fc336a1_52 (e : Evidence) :
    inspectCase check_5a1b3fc336a1_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a1b3fc336a1_52.situation = .yes ∧ e.responseScope check_5a1b3fc336a1_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a1b3fc336a1_52.branch e = .yes ∧
    e.record check_5a1b3fc336a1_52.branch check_5a1b3fc336a1_52.response = .yes :=
  documented_iff check_5a1b3fc336a1_52 e
example : tests check_5a1b3fc336a1_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十四条（节选）　违反本条例第三十三条第三款规定，在饮用水水源一级保护区内从事网箱养殖或者组织旅游、垂钓或者其他可能污染饮用水水体的活动的，由县级以上地方人民政府生态环境主管部门责令停止违法行为，处以二万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_5a1b3fc336a1_54 : Rule :=
  ⟨"违反本条例第三十三条第三款规定，在饮用水水源一级保护区内从事网箱养殖或者组织旅游、垂钓或者其他可能污染饮用水水体的活动的", "由县级以上地方人民政府生态环境主管部门责令停止违法行为，处以二万元以上十万元以下的罚款", .rectify⟩
theorem rule_5a1b3fc336a1_54 (e : Evidence) :
    inspectCase check_5a1b3fc336a1_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a1b3fc336a1_54.situation = .yes ∧ e.responseScope check_5a1b3fc336a1_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a1b3fc336a1_54.branch e = .yes ∧
    e.record check_5a1b3fc336a1_54.branch check_5a1b3fc336a1_54.response = .yes :=
  documented_iff check_5a1b3fc336a1_54 e
example : tests check_5a1b3fc336a1_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_5a1b3fc336a1_56 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规有处罚规定的", "从其规定", .refer⟩
theorem rule_5a1b3fc336a1_56 (e : Evidence) :
    inspectCase check_5a1b3fc336a1_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a1b3fc336a1_56.situation = .yes ∧ e.responseScope check_5a1b3fc336a1_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a1b3fc336a1_56.branch e = .yes ∧
    e.record check_5a1b3fc336a1_56.branch check_5a1b3fc336a1_56.response = .yes :=
  documented_iff check_5a1b3fc336a1_56 e
example : tests check_5a1b3fc336a1_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十四条（节选）　违反本条例规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物的，由生态环境主管部门、城镇排水主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
责令事项及前提核对
-/
def check_1b92b0c33d88_34 : Rule :=
  ⟨"违反本条例规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物的", "由生态环境主管部门、城镇排水主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款", .rectify⟩
theorem rule_1b92b0c33d88_34 (e : Evidence) :
    inspectCase check_1b92b0c33d88_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b92b0c33d88_34.situation = .yes ∧ e.responseScope check_1b92b0c33d88_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b92b0c33d88_34.branch e = .yes ∧
    e.record check_1b92b0c33d88_34.branch check_1b92b0c33d88_34.response = .yes :=
  documented_iff check_1b92b0c33d88_34 e
example : tests check_1b92b0c33d88_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十六条（节选）　公职人员和有关人员在乡村清洁工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，由其所在单位、上级主管部门或者监察机关依法依规给予处分；给他人造成损失的，依法承担赔偿责任。
处分对象及认定核对
-/
def check_1b92b0c33d88_36 : Rule :=
  ⟨"公职人员和有关人员在乡村清洁工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "由其所在单位、上级主管部门或者监察机关依法依规给予处分", .discipline⟩
theorem rule_1b92b0c33d88_36 (e : Evidence) :
    inspectCase check_1b92b0c33d88_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b92b0c33d88_36.situation = .yes ∧ e.responseScope check_1b92b0c33d88_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b92b0c33d88_36.branch e = .yes ∧
    e.record check_1b92b0c33d88_36.branch check_1b92b0c33d88_36.response = .yes :=
  documented_iff check_1b92b0c33d88_36 e
example : tests check_1b92b0c33d88_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第三十条（节选）　承包方、梯田经营权人违法将承包梯田用于非农建设的，由县级以上人民政府有关主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_97375c274624_30 : Rule :=
  ⟨"承包方、梯田经营权人违法将承包梯田用于非农建设的", "由县级以上人民政府有关主管部门依法予以处罚", .impose⟩
theorem rule_97375c274624_30 (e : Evidence) :
    inspectCase check_97375c274624_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97375c274624_30.situation = .yes ∧ e.responseScope check_97375c274624_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97375c274624_30.branch e = .yes ∧
    e.record check_97375c274624_30.branch check_97375c274624_30.response = .yes :=
  documented_iff check_97375c274624_30 e
example : tests check_97375c274624_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第三十一条（节选）　有关行政主管部门及其工作人员，在梯田保护管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_97375c274624_31 : Rule :=
  ⟨"有关行政主管部门及其工作人员，在梯田保护管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_97375c274624_31 (e : Evidence) :
    inspectCase check_97375c274624_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97375c274624_31.situation = .yes ∧ e.responseScope check_97375c274624_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97375c274624_31.branch e = .yes ∧
    e.record check_97375c274624_31.branch check_97375c274624_31.response = .yes :=
  documented_iff check_97375c274624_31 e
example : tests check_97375c274624_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_97375c274624_32 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_97375c274624_32 (e : Evidence) :
    inspectCase check_97375c274624_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97375c274624_32.situation = .yes ∧ e.responseScope check_97375c274624_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97375c274624_32.branch e = .yes ∧
    e.record check_97375c274624_32.branch check_97375c274624_32.response = .yes :=
  documented_iff check_97375c274624_32 e
example : tests check_97375c274624_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第三十二条（节选）　相关行政主管部门、隆里古城保护管理机构及其工作人员违反本条例规定，不依法履行监督管理职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_7f70057ee054_32 : Rule :=
  ⟨"相关行政主管部门、隆里古城保护管理机构及其工作人员违反本条例规定，不依法履行监督管理职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_7f70057ee054_32 (e : Evidence) :
    inspectCase check_7f70057ee054_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f70057ee054_32.situation = .yes ∧ e.responseScope check_7f70057ee054_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f70057ee054_32.branch e = .yes ∧
    e.record check_7f70057ee054_32.branch check_7f70057ee054_32.response = .yes :=
  documented_iff check_7f70057ee054_32 e
example : tests check_7f70057ee054_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_7f70057ee054_34 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规有处罚规定的", "从其规定", .refer⟩
theorem rule_7f70057ee054_34 (e : Evidence) :
    inspectCase check_7f70057ee054_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f70057ee054_34.situation = .yes ∧ e.responseScope check_7f70057ee054_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f70057ee054_34.branch e = .yes ∧
    e.record check_7f70057ee054_34.branch check_7f70057ee054_34.response = .yes :=
  documented_iff check_7f70057ee054_34 e
example : tests check_7f70057ee054_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
