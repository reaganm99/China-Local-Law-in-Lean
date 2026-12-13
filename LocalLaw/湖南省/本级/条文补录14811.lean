import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第四十条（节选）　县级以上人民政府及其有关部门、乡镇人民政府及其工作机构的工作人员在乡镇财政管理活动中违反财政法律、法规，玩忽职守、徇私舞弊、滥用职权的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_a3165bd450e6_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门、乡镇人民政府及其工作机构的工作人员在乡镇财政管理活动中违反财政法律、法规，玩忽职守、徇私舞弊、滥用职权的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a3165bd450e6_40 (e : Evidence) :
    inspectCase check_a3165bd450e6_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3165bd450e6_40.situation = .yes ∧ e.responseScope check_a3165bd450e6_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3165bd450e6_40.branch e = .yes ∧
    e.record check_a3165bd450e6_40.branch check_a3165bd450e6_40.response = .yes :=
  documented_iff check_a3165bd450e6_40 e
example : tests check_a3165bd450e6_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十六条（节选）　企业违反本条例规定，扣发、降低职工方协商代表的工资、福利的，由有管辖权的人力资源和社会保障主管部门责令限期支付扣发、降低部分的工资、福利；企业逾期不支付的，责令企业按应付金额的百分之五十以上百分之一百以下的标准加付赔偿金。
责令事项及前提核对
-/
def check_89b834292f78_46 : Rule :=
  ⟨"企业违反本条例规定，扣发、降低职工方协商代表的工资、福利的", "由有管辖权的人力资源和社会保障主管部门责令限期支付扣发、降低部分的工资、福利", .rectify⟩
theorem rule_89b834292f78_46 (e : Evidence) :
    inspectCase check_89b834292f78_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89b834292f78_46.situation = .yes ∧ e.responseScope check_89b834292f78_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89b834292f78_46.branch e = .yes ∧
    e.record check_89b834292f78_46.branch check_89b834292f78_46.response = .yes :=
  documented_iff check_89b834292f78_46 e
example : tests check_89b834292f78_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十七条（节选）　企业方违反本条例第四十条规定的，由有管辖权的人力资源和社会保障主管部门以书面形式责令改正；拒不改正的，予以通报批评；情节严重的，可以将其记入企业劳动保障守法诚信档案，档案纳入政务公开的范围，对其主要负责人和直接责任人员按照有关法律、法规给予处理。
责令事项及前提核对
-/
def check_89b834292f78_47 : Rule :=
  ⟨"企业方违反本条例第四十条规定的", "由有管辖权的人力资源和社会保障主管部门以书面形式责令改正", .rectify⟩
theorem rule_89b834292f78_47 (e : Evidence) :
    inspectCase check_89b834292f78_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89b834292f78_47.situation = .yes ∧ e.responseScope check_89b834292f78_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89b834292f78_47.branch e = .yes ∧
    e.record check_89b834292f78_47.branch check_89b834292f78_47.response = .yes :=
  documented_iff check_89b834292f78_47 e
example : tests check_89b834292f78_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十九条（节选）　工会不履行本条例规定职责的，由上一级工会以书面形式责令改正，对其主要负责人和直接责任人员按照有关法律、法规给予处分。
责令事项及前提核对
-/
def check_89b834292f78_49 : Rule :=
  ⟨"工会不履行本条例规定职责的", "由上一级工会以书面形式责令改正，对其主要负责人和直接责任人员按照有关法律、法规给予处分", .rectify⟩
theorem rule_89b834292f78_49 (e : Evidence) :
    inspectCase check_89b834292f78_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89b834292f78_49.situation = .yes ∧ e.responseScope check_89b834292f78_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89b834292f78_49.branch e = .yes ∧
    e.record check_89b834292f78_49.branch check_89b834292f78_49.response = .yes :=
  documented_iff check_89b834292f78_49 e
example : tests check_89b834292f78_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第五十条（节选）　人力资源和社会保障主管部门工作人员在工资集体协商指导、监督和调解工作中，滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_89b834292f78_50 : Rule :=
  ⟨"人力资源和社会保障主管部门工作人员在工资集体协商指导、监督和调解工作中，滥用职权、玩忽职守、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_89b834292f78_50 (e : Evidence) :
    inspectCase check_89b834292f78_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89b834292f78_50.situation = .yes ∧ e.responseScope check_89b834292f78_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89b834292f78_50.branch e = .yes ∧
    e.record check_89b834292f78_50.branch check_89b834292f78_50.response = .yes :=
  documented_iff check_89b834292f78_50 e
example : tests check_89b834292f78_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第四十四条（节选）　违反本办法规定，骗取社会保险补贴、岗位补贴、职业培训补贴、职业技能鉴定补贴、职业介绍补贴的，由县级以上人民政府人力资源和社会保障行政部门责令退回；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_af64e3cfc67c_44 : Rule :=
  ⟨"违反本办法规定，骗取社会保险补贴、岗位补贴、职业培训补贴、职业技能鉴定补贴、职业介绍补贴的", "由县级以上人民政府人力资源和社会保障行政部门责令退回", .rectify⟩
theorem rule_af64e3cfc67c_44 (e : Evidence) :
    inspectCase check_af64e3cfc67c_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af64e3cfc67c_44.situation = .yes ∧ e.responseScope check_af64e3cfc67c_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af64e3cfc67c_44.branch e = .yes ∧
    e.record check_af64e3cfc67c_44.branch check_af64e3cfc67c_44.response = .yes :=
  documented_iff check_af64e3cfc67c_44 e
example : tests check_af64e3cfc67c_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第三十五条（节选）　违反本办法第十七条第三款规定，伪造、变造导游证的，由旅游主管部门责令改正，没收违法所得，并处一千元以下罚款。
责令事项及前提核对
-/
def check_bfc04408d493_35 : Rule :=
  ⟨"违反本办法第十七条第三款规定，伪造、变造导游证的", "由旅游主管部门责令改正，没收违法所得，并处一千元以下罚款", .rectify⟩
theorem rule_bfc04408d493_35 (e : Evidence) :
    inspectCase check_bfc04408d493_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bfc04408d493_35.situation = .yes ∧ e.responseScope check_bfc04408d493_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bfc04408d493_35.branch e = .yes ∧
    e.record check_bfc04408d493_35.branch check_bfc04408d493_35.response = .yes :=
  documented_iff check_bfc04408d493_35 e
example : tests check_bfc04408d493_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第三十条（节选）　公民申请办理经济困难证明，乡镇人民政府、街道办事处不按照规定出具经济状况证明或者出具虚假证明的，由其上级主管部门或者监察部门对直接负责的主管人员和直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_750fb3fb3356_30 : Rule :=
  ⟨"公民申请办理经济困难证明，乡镇人民政府、街道办事处不按照规定出具经济状况证明或者出具虚假证明的", "由其上级主管部门或者监察部门对直接负责的主管人员和直接责任人员依法给予行政处分", .discipline⟩
theorem rule_750fb3fb3356_30 (e : Evidence) :
    inspectCase check_750fb3fb3356_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_750fb3fb3356_30.situation = .yes ∧ e.responseScope check_750fb3fb3356_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_750fb3fb3356_30.branch e = .yes ∧
    e.record check_750fb3fb3356_30.branch check_750fb3fb3356_30.response = .yes :=
  documented_iff check_750fb3fb3356_30 e
example : tests check_750fb3fb3356_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第二十七条（节选）　价格主管部门工作人员在涉案物价格鉴证监督管理中玩忽职守、徇私舞弊、滥用职权的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_1e5077812212_27 : Rule :=
  ⟨"价格主管部门工作人员在涉案物价格鉴证监督管理中玩忽职守、徇私舞弊、滥用职权的", "依法给予行政处分", .discipline⟩
theorem rule_1e5077812212_27 (e : Evidence) :
    inspectCase check_1e5077812212_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e5077812212_27.situation = .yes ∧ e.responseScope check_1e5077812212_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e5077812212_27.branch e = .yes ∧
    e.record check_1e5077812212_27.branch check_1e5077812212_27.response = .yes :=
  documented_iff check_1e5077812212_27 e
example : tests check_1e5077812212_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第五十二条（节选）　邮政管理部门工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_02f218506635_52 : Rule :=
  ⟨"邮政管理部门工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_02f218506635_52 (e : Evidence) :
    inspectCase check_02f218506635_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02f218506635_52.situation = .yes ∧ e.responseScope check_02f218506635_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02f218506635_52.branch e = .yes ∧
    e.record check_02f218506635_52.branch check_02f218506635_52.response = .yes :=
  documented_iff check_02f218506635_52 e
example : tests check_02f218506635_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十八条（节选）　科学技术等行政部门及其工作人员在高新技术发展工作中，徇私舞弊、滥用职权、玩忽职守的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_416b856e0530_38 : Rule :=
  ⟨"科学技术等行政部门及其工作人员在高新技术发展工作中，徇私舞弊、滥用职权、玩忽职守的", "依法给予处分", .discipline⟩
theorem rule_416b856e0530_38 (e : Evidence) :
    inspectCase check_416b856e0530_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_416b856e0530_38.situation = .yes ∧ e.responseScope check_416b856e0530_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_416b856e0530_38.branch e = .yes ∧
    e.record check_416b856e0530_38.branch check_416b856e0530_38.response = .yes :=
  documented_iff check_416b856e0530_38 e
example : tests check_416b856e0530_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
