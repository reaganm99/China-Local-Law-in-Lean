import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第二十二条（节选）　违反本条例其他规定的，由有关部门依法给予处罚。
处罚条件及认定核对
-/
def check_e033b96895f6_22 : Rule :=
  ⟨"违反本条例其他规定的", "由有关部门依法给予处罚", .impose⟩
theorem rule_e033b96895f6_22 (e : Evidence) :
    inspectCase check_e033b96895f6_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e033b96895f6_22.situation = .yes ∧ e.responseScope check_e033b96895f6_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e033b96895f6_22.branch e = .yes ∧
    e.record check_e033b96895f6_22.branch check_e033b96895f6_22.response = .yes :=
  documented_iff check_e033b96895f6_22 e
example : tests check_e033b96895f6_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第四十一条（节选）　违反本条例第二十六条第七项规定的，由所在地县（市、区）人民政府相关行政主管部门责令恢复原状或者采取其他补救措施，由城市管理行政主管部门并处50元罚款。
责令事项及前提核对
-/
def check_1fb030bb8a9d_41 : Rule :=
  ⟨"违反本条例第二十六条第七项规定的", "由所在地县（市、区）人民政府相关行政主管部门责令恢复原状或者采取其他补救措施，由城市管理行政主管部门并处50元罚款", .rectify⟩
theorem rule_1fb030bb8a9d_41 (e : Evidence) :
    inspectCase check_1fb030bb8a9d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fb030bb8a9d_41.situation = .yes ∧ e.responseScope check_1fb030bb8a9d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fb030bb8a9d_41.branch e = .yes ∧
    e.record check_1fb030bb8a9d_41.branch check_1fb030bb8a9d_41.response = .yes :=
  documented_iff check_1fb030bb8a9d_41 e
example : tests check_1fb030bb8a9d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第四十四条（节选）　违反本条例其他规定的，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_1fb030bb8a9d_44 : Rule :=
  ⟨"违反本条例其他规定的", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_1fb030bb8a9d_44 (e : Evidence) :
    inspectCase check_1fb030bb8a9d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fb030bb8a9d_44.situation = .yes ∧ e.responseScope check_1fb030bb8a9d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fb030bb8a9d_44.branch e = .yes ∧
    e.record check_1fb030bb8a9d_44.branch check_1fb030bb8a9d_44.response = .yes :=
  documented_iff check_1fb030bb8a9d_44 e
example : tests check_1fb030bb8a9d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三十二条（节选）　市城市管理综合行政执法部门对下级城市管理综合行政执法部门的不当或者违法的具体行政行为，应当责令改正或者撤销。
责令事项及前提核对
-/
def check_e0b7f11ad147_32 : Rule :=
  ⟨"市城市管理综合行政执法部门对下级城市管理综合行政执法部门的不当或者违法的具体行政行为", "应当责令改正或者撤销", .rectify⟩
theorem rule_e0b7f11ad147_32 (e : Evidence) :
    inspectCase check_e0b7f11ad147_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e0b7f11ad147_32.situation = .yes ∧ e.responseScope check_e0b7f11ad147_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e0b7f11ad147_32.branch e = .yes ∧
    e.record check_e0b7f11ad147_32.branch check_e0b7f11ad147_32.response = .yes :=
  documented_iff check_e0b7f11ad147_32 e
example : tests check_e0b7f11ad147_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三十七条（节选）　有关行政管理部门不履行执法协作职责，情节严重的，对直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_e0b7f11ad147_37 : Rule :=
  ⟨"有关行政管理部门不履行执法协作职责，情节严重的", "对直接责任人员依法给予行政处分", .discipline⟩
theorem rule_e0b7f11ad147_37 (e : Evidence) :
    inspectCase check_e0b7f11ad147_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e0b7f11ad147_37.situation = .yes ∧ e.responseScope check_e0b7f11ad147_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e0b7f11ad147_37.branch e = .yes ∧
    e.record check_e0b7f11ad147_37.branch check_e0b7f11ad147_37.response = .yes :=
  documented_iff check_e0b7f11ad147_37 e
example : tests check_e0b7f11ad147_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第三十三条（节选）　违反本条例规定的其他违法行为，由有关部门依照相关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_683f3652a228_33 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "由有关部门依照相关法律、法规予以处罚", .impose⟩
theorem rule_683f3652a228_33 (e : Evidence) :
    inspectCase check_683f3652a228_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_683f3652a228_33.situation = .yes ∧ e.responseScope check_683f3652a228_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_683f3652a228_33.branch e = .yes ∧
    e.record check_683f3652a228_33.branch check_683f3652a228_33.response = .yes :=
  documented_iff check_683f3652a228_33 e
example : tests check_683f3652a228_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第四十条（节选）　违反本条例第二十一条规定，未取得资质证书或者超越资质等级许可的范围从事城镇绿化工程设计的，由县（市、区）绿化行政管理部门按照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_9068056a7dfd_40 : Rule :=
  ⟨"违反本条例第二十一条规定，未取得资质证书或者超越资质等级许可的范围从事城镇绿化工程设计的", "由县（市、区）绿化行政管理部门按照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_9068056a7dfd_40 (e : Evidence) :
    inspectCase check_9068056a7dfd_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9068056a7dfd_40.situation = .yes ∧ e.responseScope check_9068056a7dfd_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9068056a7dfd_40.branch e = .yes ∧
    e.record check_9068056a7dfd_40.branch check_9068056a7dfd_40.response = .yes :=
  documented_iff check_9068056a7dfd_40 e
example : tests check_9068056a7dfd_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第五十七条（节选）　各级人民政府、生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员在大气污染防治工作中，滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依据有关法律、法规追究相应责任。
处理依据转引核对
-/
def check_2de1d706e95b_57 : Rule :=
  ⟨"各级人民政府、生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员在大气污染防治工作中，滥用职权、玩忽职守、徇私舞弊、弄虚作假的", "依据有关法律、法规追究相应责任", .refer⟩
theorem rule_2de1d706e95b_57 (e : Evidence) :
    inspectCase check_2de1d706e95b_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2de1d706e95b_57.situation = .yes ∧ e.responseScope check_2de1d706e95b_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2de1d706e95b_57.branch e = .yes ∧
    e.record check_2de1d706e95b_57.branch check_2de1d706e95b_57.response = .yes :=
  documented_iff check_2de1d706e95b_57 e
example : tests check_2de1d706e95b_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第二十三条（节选）　违反本条例规定的行为，依照有关法律、法规追究法律责任。
处理依据转引核对
-/
def check_805215e0c397_23 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规追究法律责任", .refer⟩
theorem rule_805215e0c397_23 (e : Evidence) :
    inspectCase check_805215e0c397_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_805215e0c397_23.situation = .yes ∧ e.responseScope check_805215e0c397_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_805215e0c397_23.branch e = .yes ∧
    e.record check_805215e0c397_23.branch check_805215e0c397_23.response = .yes :=
  documented_iff check_805215e0c397_23 e
example : tests check_805215e0c397_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第三十三条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_7299504fe63b_33 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_7299504fe63b_33 (e : Evidence) :
    inspectCase check_7299504fe63b_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7299504fe63b_33.situation = .yes ∧ e.responseScope check_7299504fe63b_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7299504fe63b_33.branch e = .yes ∧
    e.record check_7299504fe63b_33.branch check_7299504fe63b_33.response = .yes :=
  documented_iff check_7299504fe63b_33 e
example : tests check_7299504fe63b_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第三十四条（节选）　违反本条例文明行为规定，情节恶劣、社会影响较大的，行政执法部门可以将对当事人的行政处罚决定录入信用信息系统。
处罚条件及认定核对
-/
def check_7299504fe63b_34 : Rule :=
  ⟨"违反本条例文明行为规定，情节恶劣、社会影响较大的", "行政执法部门可以将对当事人的行政处罚决定录入信用信息系统", .impose⟩
theorem rule_7299504fe63b_34 (e : Evidence) :
    inspectCase check_7299504fe63b_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7299504fe63b_34.situation = .yes ∧ e.responseScope check_7299504fe63b_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7299504fe63b_34.branch e = .yes ∧
    e.record check_7299504fe63b_34.branch check_7299504fe63b_34.response = .yes :=
  documented_iff check_7299504fe63b_34 e
example : tests check_7299504fe63b_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第二十七条（节选）　旅游经营者或者旅游从业人员不按照本条例第九条规定的通知书要求办理的，由旅游监察机构对旅游经营者处以2000元罚款，对旅游从业人员处以1000元罚款。
处罚条件及认定核对
-/
def check_16951e37d460_27 : Rule :=
  ⟨"旅游经营者或者旅游从业人员不按照本条例第九条规定的通知书要求办理的", "由旅游监察机构对旅游经营者处以2000元罚款，对旅游从业人员处以1000元罚款", .impose⟩
theorem rule_16951e37d460_27 (e : Evidence) :
    inspectCase check_16951e37d460_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16951e37d460_27.situation = .yes ∧ e.responseScope check_16951e37d460_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16951e37d460_27.branch e = .yes ∧
    e.record check_16951e37d460_27.branch check_16951e37d460_27.response = .yes :=
  documented_iff check_16951e37d460_27 e
example : tests check_16951e37d460_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第三十七条（节选）　旅游行政主管部门及其旅游监察机构、旅游业监察人员违法行使职权，给行政相对人的合法权益造成损害的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_16951e37d460_37 : Rule :=
  ⟨"旅游行政主管部门及其旅游监察机构、旅游业监察人员违法行使职权，给行政相对人的合法权益造成损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_16951e37d460_37 (e : Evidence) :
    inspectCase check_16951e37d460_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16951e37d460_37.situation = .yes ∧ e.responseScope check_16951e37d460_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16951e37d460_37.branch e = .yes ∧
    e.record check_16951e37d460_37.branch check_16951e37d460_37.response = .yes :=
  documented_iff check_16951e37d460_37 e
example : tests check_16951e37d460_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第二十二条（节选）　违反本条例规定侵犯残疾人合法权益的行为，其他法律、法规已经规定法律责任的，从其规定。
处理依据转引核对
-/
def check_dce70bc5af7f_22 : Rule :=
  ⟨"违反本条例规定侵犯残疾人合法权益的行为，其他法律、法规已经规定法律责任的", "从其规定", .refer⟩
theorem rule_dce70bc5af7f_22 (e : Evidence) :
    inspectCase check_dce70bc5af7f_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dce70bc5af7f_22.situation = .yes ∧ e.responseScope check_dce70bc5af7f_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dce70bc5af7f_22.branch e = .yes ∧
    e.record check_dce70bc5af7f_22.branch check_dce70bc5af7f_22.response = .yes :=
  documented_iff check_dce70bc5af7f_22 e
example : tests check_dce70bc5af7f_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十七条（节选）　管委会工作人员在工作中徇私舞弊、滥用职权、玩忽职守的，依法追究责任。
追责前提及认定核对
-/
def check_757eb7f43d28_27 : Rule :=
  ⟨"管委会工作人员在工作中徇私舞弊、滥用职权、玩忽职守的", "依法追究责任", .liability⟩
theorem rule_757eb7f43d28_27 (e : Evidence) :
    inspectCase check_757eb7f43d28_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_757eb7f43d28_27.situation = .yes ∧ e.responseScope check_757eb7f43d28_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_757eb7f43d28_27.branch e = .yes ∧
    e.record check_757eb7f43d28_27.branch check_757eb7f43d28_27.response = .yes :=
  documented_iff check_757eb7f43d28_27 e
example : tests check_757eb7f43d28_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第三十一条（节选）　管委会工作人员在工作中徇私舞弊、滥用职权、玩忽职守的，依法追究责任。
追责前提及认定核对
-/
def check_6603e1f86389_31 : Rule :=
  ⟨"管委会工作人员在工作中徇私舞弊、滥用职权、玩忽职守的", "依法追究责任", .liability⟩
theorem rule_6603e1f86389_31 (e : Evidence) :
    inspectCase check_6603e1f86389_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6603e1f86389_31.situation = .yes ∧ e.responseScope check_6603e1f86389_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6603e1f86389_31.branch e = .yes ∧
    e.record check_6603e1f86389_31.branch check_6603e1f86389_31.response = .yes :=
  documented_iff check_6603e1f86389_31 e
example : tests check_6603e1f86389_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
