import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第三十五条（节选）　违反本条例规定，造成承德避暑山庄及周围寺庙文物灭失、损坏的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_110a8015eabd_35 : Rule :=
  ⟨"违反本条例规定，造成承德避暑山庄及周围寺庙文物灭失、损坏的", "依法承担民事责任", .liability⟩
theorem rule_110a8015eabd_35 (e : Evidence) :
    inspectCase check_110a8015eabd_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_110a8015eabd_35.situation = .yes ∧ e.responseScope check_110a8015eabd_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_110a8015eabd_35.branch e = .yes ∧
    e.record check_110a8015eabd_35.branch check_110a8015eabd_35.response = .yes :=
  documented_iff check_110a8015eabd_35 e
example : tests check_110a8015eabd_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第十条（节选）　建设单位应当将合同信息推送至属地相关行政主管部门，属地相关行政主管部门应当加强对各类建筑工程合同的履约监管，定期进行抽检，对存在违法发包、分包、转包、挂靠等行为的，依法予以处罚并通报。
明示条件分句·处罚条件及认定核对
-/
def check_3689c9359565_10 : Rule :=
  ⟨"建设单位应当将合同信息推送至属地相关行政主管部门，属地相关行政主管部门应当加强对各类建筑工程合同的履约监管，定期进行抽检，对存在违法发包、分包、转包、挂靠等行为的", "依法予以处罚并通报", .impose⟩
theorem rule_3689c9359565_10 (e : Evidence) :
    inspectCase check_3689c9359565_10 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3689c9359565_10.situation = .yes ∧ e.responseScope check_3689c9359565_10.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3689c9359565_10.branch e = .yes ∧
    e.record check_3689c9359565_10.branch check_3689c9359565_10.response = .yes :=
  documented_iff check_3689c9359565_10 e
example : tests check_3689c9359565_10 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第三十四条（节选）　违反本规定，广播、电视、网络音视频信息服务提供者，制作、传输、传播假吃催吐、量大多吃、夸张猎奇、暴饮暴食等铺张浪费的行为的，由广播电视、文化和旅游、网信等有关部门给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_18b160e79133_34 : Rule :=
  ⟨"违反本规定，广播、电视、网络音视频信息服务提供者，制作、传输、传播假吃催吐、量大多吃、夸张猎奇、暴饮暴食等铺张浪费的行为的", "由广播电视、文化和旅游、网信等有关部门给予警告，责令改正", .impose⟩
theorem rule_18b160e79133_34 (e : Evidence) :
    inspectCase check_18b160e79133_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18b160e79133_34.situation = .yes ∧ e.responseScope check_18b160e79133_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18b160e79133_34.branch e = .yes ∧
    e.record check_18b160e79133_34.branch check_18b160e79133_34.response = .yes :=
  documented_iff check_18b160e79133_34 e
example : tests check_18b160e79133_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第四十九条（节选）　协商代表违反本条例规定，泄露企业商业秘密，给企业造成损失的，依法承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_2e375e61cdda_49 : Rule :=
  ⟨"协商代表违反本条例规定，泄露企业商业秘密，给企业造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_2e375e61cdda_49 (e : Evidence) :
    inspectCase check_2e375e61cdda_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e375e61cdda_49.situation = .yes ∧ e.responseScope check_2e375e61cdda_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e375e61cdda_49.branch e = .yes ∧
    e.record check_2e375e61cdda_49.branch check_2e375e61cdda_49.response = .yes :=
  documented_iff check_2e375e61cdda_49 e
example : tests check_2e375e61cdda_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十五条（节选）　在体育设施建设和使用管理中，违反城市规划、建设、土地管理、公安、消防、卫生、产品质量等法律、法规规定的，由有关部门依法进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d0ae82183e88_25 : Rule :=
  ⟨"在体育设施建设和使用管理中，违反城市规划、建设、土地管理、公安、消防、卫生、产品质量等法律、法规规定的", "由有关部门依法进行处罚", .impose⟩
theorem rule_d0ae82183e88_25 (e : Evidence) :
    inspectCase check_d0ae82183e88_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0ae82183e88_25.situation = .yes ∧ e.responseScope check_d0ae82183e88_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0ae82183e88_25.branch e = .yes ∧
    e.record check_d0ae82183e88_25.branch check_d0ae82183e88_25.response = .yes :=
  documented_iff check_d0ae82183e88_25 e
example : tests check_d0ae82183e88_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第五十四条（节选）　未经批准，擅自经营高危险性体育项目的，由县级以上人民政府体育主管部门按照管理权限责令改正；
明示条件分句·责令事项及前提核对
-/
def check_0ddd2fef7141_54 : Rule :=
  ⟨"未经批准，擅自经营高危险性体育项目的", "由县级以上人民政府体育主管部门按照管理权限责令改正", .rectify⟩
theorem rule_0ddd2fef7141_54 (e : Evidence) :
    inspectCase check_0ddd2fef7141_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ddd2fef7141_54.situation = .yes ∧ e.responseScope check_0ddd2fef7141_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ddd2fef7141_54.branch e = .yes ∧
    e.record check_0ddd2fef7141_54.branch check_0ddd2fef7141_54.response = .yes :=
  documented_iff check_0ddd2fef7141_54 e
example : tests check_0ddd2fef7141_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第三十九条（节选）　公安机关和有关部门及其工作人员在辅警管理工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_b4cb86695b0f_39 : Rule :=
  ⟨"公安机关和有关部门及其工作人员在辅警管理工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_b4cb86695b0f_39 (e : Evidence) :
    inspectCase check_b4cb86695b0f_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b4cb86695b0f_39.situation = .yes ∧ e.responseScope check_b4cb86695b0f_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b4cb86695b0f_39.branch e = .yes ∧
    e.record check_b4cb86695b0f_39.branch check_b4cb86695b0f_39.response = .yes :=
  documented_iff check_b4cb86695b0f_39 e
example : tests check_b4cb86695b0f_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第四十三条（节选）　违反本条例规定，对辅警及其亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害等行为，构成违反治安管理行为的，由公安机关依法给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_b4cb86695b0f_43 : Rule :=
  ⟨"违反本条例规定，对辅警及其亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害等行为，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_b4cb86695b0f_43 (e : Evidence) :
    inspectCase check_b4cb86695b0f_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b4cb86695b0f_43.situation = .yes ∧ e.responseScope check_b4cb86695b0f_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b4cb86695b0f_43.branch e = .yes ∧
    e.record check_b4cb86695b0f_43.branch check_b4cb86695b0f_43.response = .yes :=
  documented_iff check_b4cb86695b0f_43 e
example : tests check_b4cb86695b0f_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第四十七条（节选）　违反本条例第三十九条规定的，由县级以上人民政府公安机关交通管理部门或者有关职能部门，依照有关法律、行政法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f7dd40b06231_47 : Rule :=
  ⟨"违反本条例第三十九条规定的", "由县级以上人民政府公安机关交通管理部门或者有关职能部门，依照有关法律、行政法规的规定处罚", .impose⟩
theorem rule_f7dd40b06231_47 (e : Evidence) :
    inspectCase check_f7dd40b06231_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7dd40b06231_47.situation = .yes ∧ e.responseScope check_f7dd40b06231_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7dd40b06231_47.branch e = .yes ∧
    e.record check_f7dd40b06231_47.branch check_f7dd40b06231_47.response = .yes :=
  documented_iff check_f7dd40b06231_47 e
example : tests check_f7dd40b06231_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十八条（节选）　劳务派遣单位未依法履行督促义务，用工单位不符合劳务派遣用工条件而使用劳务派遣工，用工期间因同工不同酬等歧视性规定给农民工造成损害的，劳务派遣单位与用工单位承担连带赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_452f45bcf5e9_58 : Rule :=
  ⟨"劳务派遣单位未依法履行督促义务，用工单位不符合劳务派遣用工条件而使用劳务派遣工，用工期间因同工不同酬等歧视性规定给农民工造成损害的", "劳务派遣单位与用工单位承担连带赔偿责任", .compensate⟩
theorem rule_452f45bcf5e9_58 (e : Evidence) :
    inspectCase check_452f45bcf5e9_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_452f45bcf5e9_58.situation = .yes ∧ e.responseScope check_452f45bcf5e9_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_452f45bcf5e9_58.branch e = .yes ∧
    e.record check_452f45bcf5e9_58.branch check_452f45bcf5e9_58.response = .yes :=
  documented_iff check_452f45bcf5e9_58 e
example : tests check_452f45bcf5e9_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第六十条（节选）　公民、法人或者其他组织编造、散布虚假医疗纠纷信息，对他人造成损害的，依照有关法律、法规追究责任。
明示条件分句·追责前提及认定核对
-/
def check_fe38963de0b1_60 : Rule :=
  ⟨"公民、法人或者其他组织编造、散布虚假医疗纠纷信息，对他人造成损害的", "依照有关法律、法规追究责任", .liability⟩
theorem rule_fe38963de0b1_60 (e : Evidence) :
    inspectCase check_fe38963de0b1_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe38963de0b1_60.situation = .yes ∧ e.responseScope check_fe38963de0b1_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe38963de0b1_60.branch e = .yes ∧
    e.record check_fe38963de0b1_60.branch check_fe38963de0b1_60.response = .yes :=
  documented_iff check_fe38963de0b1_60 e
example : tests check_fe38963de0b1_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第四十五条（节选）　违反本条例第二十二条第一款、第二款规定，未履行向公安机关报案义务，造成严重后果的，由其上级主管部门或者本单位依法对直接负责的主管人员和其他直接责任人员给予处分。
明示条件分句·处分对象及认定核对
-/
def check_5afa12e380ba_45 : Rule :=
  ⟨"违反本条例第二十二条第一款、第二款规定，未履行向公安机关报案义务，造成严重后果的", "由其上级主管部门或者本单位依法对直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_5afa12e380ba_45 (e : Evidence) :
    inspectCase check_5afa12e380ba_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5afa12e380ba_45.situation = .yes ∧ e.responseScope check_5afa12e380ba_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5afa12e380ba_45.branch e = .yes ∧
    e.record check_5afa12e380ba_45.branch check_5afa12e380ba_45.response = .yes :=
  documented_iff check_5afa12e380ba_45 e
example : tests check_5afa12e380ba_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第五十三条（节选）　虚报、冒领、截留、挪用国土保护和治理资金的，对直接负责的主管人员和其他责任人员，由其主管部门或者监察机关依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_205d0eab00a0_53 : Rule :=
  ⟨"虚报、冒领、截留、挪用国土保护和治理资金的", "对直接负责的主管人员和其他责任人员，由其主管部门或者监察机关依法给予处分", .discipline⟩
theorem rule_205d0eab00a0_53 (e : Evidence) :
    inspectCase check_205d0eab00a0_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_205d0eab00a0_53.situation = .yes ∧ e.responseScope check_205d0eab00a0_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_205d0eab00a0_53.branch e = .yes ∧
    e.record check_205d0eab00a0_53.branch check_205d0eab00a0_53.response = .yes :=
  documented_iff check_205d0eab00a0_53 e
example : tests check_205d0eab00a0_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第二十一条（节选）　已经或者正在排放不符合国家有关标准的地热尾水的，由所在地县级以上人民政府环境保护行政主管部门责令限期改正，并由采矿权人采取措施进行治理。
明示条件分句·责令事项及前提核对
-/
def check_a3371e1abf57_21 : Rule :=
  ⟨"已经或者正在排放不符合国家有关标准的地热尾水的", "由所在地县级以上人民政府环境保护行政主管部门责令限期改正，并由采矿权人采取措施进行治理", .rectify⟩
theorem rule_a3371e1abf57_21 (e : Evidence) :
    inspectCase check_a3371e1abf57_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3371e1abf57_21.situation = .yes ∧ e.responseScope check_a3371e1abf57_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3371e1abf57_21.branch e = .yes ∧
    e.record check_a3371e1abf57_21.branch check_a3371e1abf57_21.response = .yes :=
  documented_iff check_a3371e1abf57_21 e
example : tests check_a3371e1abf57_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十九条（节选）　违反本条例规定，医疗机构、村民委员会、居民委员会、社会工作服务机构、救助管理机构及其工作人员未及时报案的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_efb3addc320f_49 : Rule :=
  ⟨"违反本条例规定，医疗机构、村民委员会、居民委员会、社会工作服务机构、救助管理机构及其工作人员未及时报案的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_efb3addc320f_49 (e : Evidence) :
    inspectCase check_efb3addc320f_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_efb3addc320f_49.situation = .yes ∧ e.responseScope check_efb3addc320f_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_efb3addc320f_49.branch e = .yes ∧
    e.record check_efb3addc320f_49.branch check_efb3addc320f_49.response = .yes :=
  documented_iff check_efb3addc320f_49 e
example : tests check_efb3addc320f_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十六条（节选）　违反本条例规定，县级以上人民政府发展和改革、公安、自然资源和规划、住房和城乡建设、交通运输、文化旅游、卫生健康、应急管理、市场监督管理等有关部门及其工作人员未履行学校安全管理职责的，由本级人民政府或者上级主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_e731cc5329d4_66 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府发展和改革、公安、自然资源和规划、住房和城乡建设、交通运输、文化旅游、卫生健康、应急管理、市场监督管理等有关部门及其工作人员未履行学校安全管理职责的", "由本级人民政府或者上级主管部门责令限期改正", .rectify⟩
theorem rule_e731cc5329d4_66 (e : Evidence) :
    inspectCase check_e731cc5329d4_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e731cc5329d4_66.situation = .yes ∧ e.responseScope check_e731cc5329d4_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e731cc5329d4_66.branch e = .yes ∧
    e.record check_e731cc5329d4_66.branch check_e731cc5329d4_66.response = .yes :=
  documented_iff check_e731cc5329d4_66 e
example : tests check_e731cc5329d4_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第五十七条（节选）　违反本办法规定，在学校周围设置营业性娱乐场所、互联网上网服务营业场所等不适宜未成年人活动的场所的，由公安、工商、文化等部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f9114d1f9da8_57 : Rule :=
  ⟨"违反本办法规定，在学校周围设置营业性娱乐场所、互联网上网服务营业场所等不适宜未成年人活动的场所的", "由公安、工商、文化等部门依法予以处罚", .impose⟩
theorem rule_f9114d1f9da8_57 (e : Evidence) :
    inspectCase check_f9114d1f9da8_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9114d1f9da8_57.situation = .yes ∧ e.responseScope check_f9114d1f9da8_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9114d1f9da8_57.branch e = .yes ∧
    e.record check_f9114d1f9da8_57.branch check_f9114d1f9da8_57.response = .yes :=
  documented_iff check_f9114d1f9da8_57 e
example : tests check_f9114d1f9da8_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第五十八条（节选）　违反本办法规定，组织、介绍、招用应当接受义务教育的适龄儿童、少年务工的，由人力资源和社会保障行政部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f9114d1f9da8_58 : Rule :=
  ⟨"违反本办法规定，组织、介绍、招用应当接受义务教育的适龄儿童、少年务工的", "由人力资源和社会保障行政部门依法予以处罚", .impose⟩
theorem rule_f9114d1f9da8_58 (e : Evidence) :
    inspectCase check_f9114d1f9da8_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9114d1f9da8_58.situation = .yes ∧ e.responseScope check_f9114d1f9da8_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9114d1f9da8_58.branch e = .yes ∧
    e.record check_f9114d1f9da8_58.branch check_f9114d1f9da8_58.response = .yes :=
  documented_iff check_f9114d1f9da8_58 e
example : tests check_f9114d1f9da8_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第四十九条（节选）　公共就业服务机构不依法履行促进就业职责的，由县级以上人民政府人力资源和社会保障行政部门或者其他有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_72cbf271705b_49 : Rule :=
  ⟨"公共就业服务机构不依法履行促进就业职责的", "由县级以上人民政府人力资源和社会保障行政部门或者其他有关部门责令改正", .rectify⟩
theorem rule_72cbf271705b_49 (e : Evidence) :
    inspectCase check_72cbf271705b_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72cbf271705b_49.situation = .yes ∧ e.responseScope check_72cbf271705b_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72cbf271705b_49.branch e = .yes ∧
    e.record check_72cbf271705b_49.branch check_72cbf271705b_49.response = .yes :=
  documented_iff check_72cbf271705b_49 e
example : tests check_72cbf271705b_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十七条（节选）　机动车之间发生交通事故造成人身伤亡、财产损失的，超过机动车第三者责任强制保险责任限额的部分，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_50416c5d08e1_57 : Rule :=
  ⟨"机动车之间发生交通事故造成人身伤亡、财产损失的", "超过机动车第三者责任强制保险责任限额的部分，由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_50416c5d08e1_57 (e : Evidence) :
    inspectCase check_50416c5d08e1_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50416c5d08e1_57.situation = .yes ∧ e.responseScope check_50416c5d08e1_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50416c5d08e1_57.branch e = .yes ∧
    e.record check_50416c5d08e1_57.branch check_50416c5d08e1_57.response = .yes :=
  documented_iff check_50416c5d08e1_57 e
example : tests check_50416c5d08e1_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十八条（节选）　机动车与非机动车或者行人之间发生交通事故造成人身伤亡、财产损失的，超过机动车第三者责任强制保险责任限额的部分，由机动车方承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_50416c5d08e1_58 : Rule :=
  ⟨"机动车与非机动车或者行人之间发生交通事故造成人身伤亡、财产损失的", "超过机动车第三者责任强制保险责任限额的部分，由机动车方承担赔偿责任", .compensate⟩
theorem rule_50416c5d08e1_58 (e : Evidence) :
    inspectCase check_50416c5d08e1_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50416c5d08e1_58.situation = .yes ∧ e.responseScope check_50416c5d08e1_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50416c5d08e1_58.branch e = .yes ∧
    e.record check_50416c5d08e1_58.branch check_50416c5d08e1_58.response = .yes :=
  documented_iff check_50416c5d08e1_58 e
example : tests check_50416c5d08e1_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十九条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_50416c5d08e1_59 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_50416c5d08e1_59 (e : Evidence) :
    inspectCase check_50416c5d08e1_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50416c5d08e1_59.situation = .yes ∧ e.responseScope check_50416c5d08e1_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50416c5d08e1_59.branch e = .yes ∧
    e.record check_50416c5d08e1_59.branch check_50416c5d08e1_59.response = .yes :=
  documented_iff check_50416c5d08e1_59 e
example : tests check_50416c5d08e1_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第八十条（节选）　使用伪造、变造机动车号牌的，除依法处罚外，有关部门应当追缴逃漏的税费；
明示条件分句·处罚条件及认定核对
-/
def check_50416c5d08e1_80 : Rule :=
  ⟨"使用伪造、变造机动车号牌的", "除依法处罚外，有关部门应当追缴逃漏的税费", .impose⟩
theorem rule_50416c5d08e1_80 (e : Evidence) :
    inspectCase check_50416c5d08e1_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50416c5d08e1_80.situation = .yes ∧ e.responseScope check_50416c5d08e1_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50416c5d08e1_80.branch e = .yes ∧
    e.record check_50416c5d08e1_80.branch check_50416c5d08e1_80.response = .yes :=
  documented_iff check_50416c5d08e1_80 e
example : tests check_50416c5d08e1_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第十九条（节选）　违反本办法应当追究法律责任的，依照《中华人民共和国集会游行示威法》第四章有关规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_899137d7a792_19 : Rule :=
  ⟨"违反本办法应当追究法律责任的", "依照《中华人民共和国集会游行示威法》第四章有关规定予以处理", .refer⟩
theorem rule_899137d7a792_19 (e : Evidence) :
    inspectCase check_899137d7a792_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_899137d7a792_19.situation = .yes ∧ e.responseScope check_899137d7a792_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_899137d7a792_19.branch e = .yes ∧
    e.record check_899137d7a792_19.branch check_899137d7a792_19.response = .yes :=
  documented_iff check_899137d7a792_19 e
example : tests check_899137d7a792_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第五十二条（节选）　违反本条例规定，石油销售企业未按照相关规定将符合国家标准的生物液体燃料纳入其燃料销售体系，造成生物液体燃料生产企业经济损失的，依照《中华人民共和国可再生能源法》有关规定进行处罚。
明示条件分句·处理依据转引核对
-/
def check_d5f07b27a876_52 : Rule :=
  ⟨"违反本条例规定，石油销售企业未按照相关规定将符合国家标准的生物液体燃料纳入其燃料销售体系，造成生物液体燃料生产企业经济损失的", "依照《中华人民共和国可再生能源法》有关规定进行处罚", .refer⟩
theorem rule_d5f07b27a876_52 (e : Evidence) :
    inspectCase check_d5f07b27a876_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5f07b27a876_52.situation = .yes ∧ e.responseScope check_d5f07b27a876_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5f07b27a876_52.branch e = .yes ∧
    e.record check_d5f07b27a876_52.branch check_d5f07b27a876_52.response = .yes :=
  documented_iff check_d5f07b27a876_52 e
example : tests check_d5f07b27a876_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十六条（节选）　违反本条例第二十六条第二款规定的，由县级以上新闻出版行政管理部门给予警告，并处一千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_8a75f6250797_36 : Rule :=
  ⟨"违反本条例第二十六条第二款规定的", "由县级以上新闻出版行政管理部门给予警告，并处一千元罚款", .impose⟩
theorem rule_8a75f6250797_36 (e : Evidence) :
    inspectCase check_8a75f6250797_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a75f6250797_36.situation = .yes ∧ e.responseScope check_8a75f6250797_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a75f6250797_36.branch e = .yes ∧
    e.record check_8a75f6250797_36.branch check_8a75f6250797_36.response = .yes :=
  documented_iff check_8a75f6250797_36 e
example : tests check_8a75f6250797_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第四十条（节选）　新闻记者因触犯法律被判处有期徒刑以上刑罚的，由省新闻出版行政管理部门吊销其记者证。
明示条件分句·处罚条件及认定核对
-/
def check_8a75f6250797_40 : Rule :=
  ⟨"新闻记者因触犯法律被判处有期徒刑以上刑罚的", "由省新闻出版行政管理部门吊销其记者证", .impose⟩
theorem rule_8a75f6250797_40 (e : Evidence) :
    inspectCase check_8a75f6250797_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a75f6250797_40.situation = .yes ∧ e.responseScope check_8a75f6250797_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a75f6250797_40.branch e = .yes ∧
    e.record check_8a75f6250797_40.branch check_8a75f6250797_40.response = .yes :=
  documented_iff check_8a75f6250797_40 e
example : tests check_8a75f6250797_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第四十二条（节选）　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a72f1bb9e6b2_42 : Rule :=
  ⟨"违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_a72f1bb9e6b2_42 (e : Evidence) :
    inspectCase check_a72f1bb9e6b2_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a72f1bb9e6b2_42.situation = .yes ∧ e.responseScope check_a72f1bb9e6b2_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a72f1bb9e6b2_42.branch e = .yes ∧
    e.record check_a72f1bb9e6b2_42.branch check_a72f1bb9e6b2_42.response = .yes :=
  documented_iff check_a72f1bb9e6b2_42 e
example : tests check_a72f1bb9e6b2_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第三十一条（节选）　违反本规定，《中华人民共和国建筑法》《中华人民共和国消防法》《中华人民共和国安全生产法》《建设工程质量管理条例》《物业管理条例》及其他有关法律、法规已有处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_a922e41480ae_31 : Rule :=
  ⟨"违反本规定，《中华人民共和国建筑法》《中华人民共和国消防法》《中华人民共和国安全生产法》《建设工程质量管理条例》《物业管理条例》及其他有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_a922e41480ae_31 (e : Evidence) :
    inspectCase check_a922e41480ae_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a922e41480ae_31.situation = .yes ∧ e.responseScope check_a922e41480ae_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a922e41480ae_31.branch e = .yes ∧
    e.record check_a922e41480ae_31.branch check_a922e41480ae_31.response = .yes :=
  documented_iff check_a922e41480ae_31 e
example : tests check_a922e41480ae_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十九条（节选）　没有明确说明给投保人造成损失的，保险人承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_e832468b6ebf_39 : Rule :=
  ⟨"没有明确说明给投保人造成损失的", "保险人承担赔偿责任", .compensate⟩
theorem rule_e832468b6ebf_39 (e : Evidence) :
    inspectCase check_e832468b6ebf_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e832468b6ebf_39.situation = .yes ∧ e.responseScope check_e832468b6ebf_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e832468b6ebf_39.branch e = .yes ∧
    e.record check_e832468b6ebf_39.branch check_e832468b6ebf_39.response = .yes :=
  documented_iff check_e832468b6ebf_39 e
example : tests check_e832468b6ebf_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十九条（节选）　各级人民政府及有关部门违反本条例规定，未履行消防工作职责严重影响消防工作或者未及时组织整改消除重大火灾隐患的，由上级或者所属人民政府按照管理权限予以通报，并责令限期改正。
明示条件分句·责令事项及前提核对
-/
def check_7f6d626aee9b_69 : Rule :=
  ⟨"各级人民政府及有关部门违反本条例规定，未履行消防工作职责严重影响消防工作或者未及时组织整改消除重大火灾隐患的", "由上级或者所属人民政府按照管理权限予以通报，并责令限期改正", .rectify⟩
theorem rule_7f6d626aee9b_69 (e : Evidence) :
    inspectCase check_7f6d626aee9b_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f6d626aee9b_69.situation = .yes ∧ e.responseScope check_7f6d626aee9b_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f6d626aee9b_69.branch e = .yes ∧
    e.record check_7f6d626aee9b_69.branch check_7f6d626aee9b_69.response = .yes :=
  documented_iff check_7f6d626aee9b_69 e
example : tests check_7f6d626aee9b_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第六十二条（节选）　违反本条例规定，损坏渔业港口设施、侵占渔业港口水域或者改变渔业港口使用性质的，由县级以上人民政府渔业行政主管部门给予警告，责令停止违法行为；
明示条件分句·处罚条件及认定核对
-/
def check_aadfa7586b43_62 : Rule :=
  ⟨"违反本条例规定，损坏渔业港口设施、侵占渔业港口水域或者改变渔业港口使用性质的", "由县级以上人民政府渔业行政主管部门给予警告，责令停止违法行为", .impose⟩
theorem rule_aadfa7586b43_62 (e : Evidence) :
    inspectCase check_aadfa7586b43_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aadfa7586b43_62.situation = .yes ∧ e.responseScope check_aadfa7586b43_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aadfa7586b43_62.branch e = .yes ∧
    e.record check_aadfa7586b43_62.branch check_aadfa7586b43_62.response = .yes :=
  documented_iff check_aadfa7586b43_62 e
example : tests check_aadfa7586b43_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第四十一条（节选）　过渡期满后，仍驾驶不符合强制性国家标准的电动自行车上路行驶的，由公安机关交通管理部门给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_5929cc01053f_41 : Rule :=
  ⟨"过渡期满后，仍驾驶不符合强制性国家标准的电动自行车上路行驶的", "由公安机关交通管理部门给予警告，责令改正", .impose⟩
theorem rule_5929cc01053f_41 (e : Evidence) :
    inspectCase check_5929cc01053f_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5929cc01053f_41.situation = .yes ∧ e.responseScope check_5929cc01053f_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5929cc01053f_41.branch e = .yes ∧
    e.record check_5929cc01053f_41.branch check_5929cc01053f_41.response = .yes :=
  documented_iff check_5929cc01053f_41 e
example : tests check_5929cc01053f_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第四十八条（节选）　违反本条例第三十九条规定，收购、销售或交换统一收购的矿产品的，没收矿产品和违法所得，并处以一万元至十万元的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_b5e7776a47e1_48 : Rule :=
  ⟨"违反本条例第三十九条规定，收购、销售或交换统一收购的矿产品的", "没收矿产品和违法所得，并处以一万元至十万元的罚款", .impose⟩
theorem rule_b5e7776a47e1_48 (e : Evidence) :
    inspectCase check_b5e7776a47e1_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5e7776a47e1_48.situation = .yes ∧ e.responseScope check_b5e7776a47e1_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5e7776a47e1_48.branch e = .yes ∧
    e.record check_b5e7776a47e1_48.branch check_b5e7776a47e1_48.response = .yes :=
  documented_iff check_b5e7776a47e1_48 e
example : tests check_b5e7776a47e1_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第四十九条（节选）　矿山企业和个体采矿户不按照国家和本省规定缴纳资源补偿费的，责令限期缴纳，从应缴纳之日起，每日加收千分之五的滞纳金；
明示条件分句·责令事项及前提核对
-/
def check_b5e7776a47e1_49 : Rule :=
  ⟨"矿山企业和个体采矿户不按照国家和本省规定缴纳资源补偿费的", "责令限期缴纳，从应缴纳之日起，每日加收千分之五的滞纳金", .rectify⟩
theorem rule_b5e7776a47e1_49 (e : Evidence) :
    inspectCase check_b5e7776a47e1_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5e7776a47e1_49.situation = .yes ∧ e.responseScope check_b5e7776a47e1_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5e7776a47e1_49.branch e = .yes ∧
    e.record check_b5e7776a47e1_49.branch check_b5e7776a47e1_49.response = .yes :=
  documented_iff check_b5e7776a47e1_49 e
example : tests check_b5e7776a47e1_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第五十条（节选）　违反本条例规定在信用信息归集、披露、使用等过程中损害信用主体合法权益的，依法承担相应的民事责任。
明示条件分句·追责前提及认定核对
-/
def check_c80fa973b298_50 : Rule :=
  ⟨"违反本条例规定在信用信息归集、披露、使用等过程中损害信用主体合法权益的", "依法承担相应的民事责任", .liability⟩
theorem rule_c80fa973b298_50 (e : Evidence) :
    inspectCase check_c80fa973b298_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c80fa973b298_50.situation = .yes ∧ e.responseScope check_c80fa973b298_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c80fa973b298_50.branch e = .yes ∧
    e.record check_c80fa973b298_50.branch check_c80fa973b298_50.response = .yes :=
  documented_iff check_c80fa973b298_50 e
example : tests check_c80fa973b298_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第十四条（节选）　国家工作人员违反本条例的，除按照本条例有关条款处罚外，由其所在单位或者行政监察部门按照有关规定给予行政处分。
明示条件分句·处罚条件及认定核对
-/
def check_993d59fb52a0_14 : Rule :=
  ⟨"国家工作人员违反本条例的", "除按照本条例有关条款处罚外，由其所在单位或者行政监察部门按照有关规定给予行政处分", .impose⟩
theorem rule_993d59fb52a0_14 (e : Evidence) :
    inspectCase check_993d59fb52a0_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_993d59fb52a0_14.situation = .yes ∧ e.responseScope check_993d59fb52a0_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_993d59fb52a0_14.branch e = .yes ∧
    e.record check_993d59fb52a0_14.branch check_993d59fb52a0_14.response = .yes :=
  documented_iff check_993d59fb52a0_14 e
example : tests check_993d59fb52a0_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二十一条（节选）　对截留、挪用或者贪污没收、追缴的赌博财物和罚款金额的，依法追究责任。
明示条件分句·追责前提及认定核对
-/
def check_993d59fb52a0_21 : Rule :=
  ⟨"对截留、挪用或者贪污没收、追缴的赌博财物和罚款金额的", "依法追究责任", .liability⟩
theorem rule_993d59fb52a0_21 (e : Evidence) :
    inspectCase check_993d59fb52a0_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_993d59fb52a0_21.situation = .yes ∧ e.responseScope check_993d59fb52a0_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_993d59fb52a0_21.branch e = .yes ∧
    e.record check_993d59fb52a0_21.branch check_993d59fb52a0_21.response = .yes :=
  documented_iff check_993d59fb52a0_21 e
example : tests check_993d59fb52a0_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第四十六条（节选）　对违反本条例的行为，《中华人民共和国突发事件应对法》等有关法律、行政法规已经规定法律责任的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_1479882e7e1d_46 : Rule :=
  ⟨"对违反本条例的行为，《中华人民共和国突发事件应对法》等有关法律、行政法规已经规定法律责任的", "从其规定", .refer⟩
theorem rule_1479882e7e1d_46 (e : Evidence) :
    inspectCase check_1479882e7e1d_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1479882e7e1d_46.situation = .yes ∧ e.responseScope check_1479882e7e1d_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1479882e7e1d_46.branch e = .yes ∧
    e.record check_1479882e7e1d_46.branch check_1479882e7e1d_46.response = .yes :=
  documented_iff check_1479882e7e1d_46 e
example : tests check_1479882e7e1d_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第七十四条（节选）　凡造成水污染和水安全隐患的，依法依规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_353a25516855_74 : Rule :=
  ⟨"凡造成水污染和水安全隐患的", "依法依规予以处罚", .impose⟩
theorem rule_353a25516855_74 (e : Evidence) :
    inspectCase check_353a25516855_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_353a25516855_74.situation = .yes ∧ e.responseScope check_353a25516855_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_353a25516855_74.branch e = .yes ∧
    e.record check_353a25516855_74.branch check_353a25516855_74.response = .yes :=
  documented_iff check_353a25516855_74 e
example : tests check_353a25516855_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第七十条（节选）　其他负责退役军人有关工作的部门及其工作人员违反退役军人保障法律法规的，由其上级主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_9542cafb405c_70 : Rule :=
  ⟨"其他负责退役军人有关工作的部门及其工作人员违反退役军人保障法律法规的", "由其上级主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_9542cafb405c_70 (e : Evidence) :
    inspectCase check_9542cafb405c_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9542cafb405c_70.situation = .yes ∧ e.responseScope check_9542cafb405c_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9542cafb405c_70.branch e = .yes ∧
    e.record check_9542cafb405c_70.branch check_9542cafb405c_70.response = .yes :=
  documented_iff check_9542cafb405c_70 e
example : tests check_9542cafb405c_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第七十二条（节选）　退役军人弄虚作假骗取退役相关待遇的，由县级以上人民政府退役军人工作主管部门取消相关待遇，追缴非法所得，并由其所在单位或者有关部门依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_9542cafb405c_72 : Rule :=
  ⟨"退役军人弄虚作假骗取退役相关待遇的", "由县级以上人民政府退役军人工作主管部门取消相关待遇，追缴非法所得，并由其所在单位或者有关部门依法给予处分", .discipline⟩
theorem rule_9542cafb405c_72 (e : Evidence) :
    inspectCase check_9542cafb405c_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9542cafb405c_72.situation = .yes ∧ e.responseScope check_9542cafb405c_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9542cafb405c_72.branch e = .yes ∧
    e.record check_9542cafb405c_72.branch check_9542cafb405c_72.response = .yes :=
  documented_iff check_9542cafb405c_72 e
example : tests check_9542cafb405c_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第五十七条（节选）　违反本条例规定，擅自移除道路运输经营车辆的电子标识的，由车辆所有人住所地县级以上人民政府公安机关交通管理部门责令限期改正，处二千元以上五千元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_58bf283e4050_57 : Rule :=
  ⟨"违反本条例规定，擅自移除道路运输经营车辆的电子标识的", "由车辆所有人住所地县级以上人民政府公安机关交通管理部门责令限期改正，处二千元以上五千元以下的罚款", .impose⟩
theorem rule_58bf283e4050_57 (e : Evidence) :
    inspectCase check_58bf283e4050_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_58bf283e4050_57.situation = .yes ∧ e.responseScope check_58bf283e4050_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_58bf283e4050_57.branch e = .yes ∧
    e.record check_58bf283e4050_57.branch check_58bf283e4050_57.response = .yes :=
  documented_iff check_58bf283e4050_57 e
example : tests check_58bf283e4050_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第五十九条（节选）　违反本条例规定，客运、货运驾驶员连续驾驶四小时未停车休息二十分钟或者班车客运、包车客运和旅游客运驾驶员二十四小时内累计驾驶时间超过八小时的，由县级以上人民政府公安机关交通管理部门责令改正，并依法予以相应处罚。
明示条件分句·处罚条件及认定核对
-/
def check_58bf283e4050_59 : Rule :=
  ⟨"违反本条例规定，客运、货运驾驶员连续驾驶四小时未停车休息二十分钟或者班车客运、包车客运和旅游客运驾驶员二十四小时内累计驾驶时间超过八小时的", "由县级以上人民政府公安机关交通管理部门责令改正，并依法予以相应处罚", .impose⟩
theorem rule_58bf283e4050_59 (e : Evidence) :
    inspectCase check_58bf283e4050_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_58bf283e4050_59.situation = .yes ∧ e.responseScope check_58bf283e4050_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_58bf283e4050_59.branch e = .yes ∧
    e.record check_58bf283e4050_59.branch check_58bf283e4050_59.response = .yes :=
  documented_iff check_58bf283e4050_59 e
example : tests check_58bf283e4050_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十条（节选）　承办人故意或者过失造成错案和执法过错的，由承办人承担责任。
明示条件分句·追责前提及认定核对
-/
def check_cf68aa3299a4_10 : Rule :=
  ⟨"承办人故意或者过失造成错案和执法过错的", "由承办人承担责任", .liability⟩
theorem rule_cf68aa3299a4_10 (e : Evidence) :
    inspectCase check_cf68aa3299a4_10 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf68aa3299a4_10.situation = .yes ∧ e.responseScope check_cf68aa3299a4_10.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf68aa3299a4_10.branch e = .yes ∧
    e.record check_cf68aa3299a4_10.branch check_cf68aa3299a4_10.response = .yes :=
  documented_iff check_cf68aa3299a4_10 e
example : tests check_cf68aa3299a4_10 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十一条（节选）　鉴定人、勘验人、记录人故意或者过失导致错案和执法过错的，由鉴定人、勘验人、记录人承担责任。
明示条件分句·追责前提及认定核对
-/
def check_cf68aa3299a4_11 : Rule :=
  ⟨"鉴定人、勘验人、记录人故意或者过失导致错案和执法过错的", "由鉴定人、勘验人、记录人承担责任", .liability⟩
theorem rule_cf68aa3299a4_11 (e : Evidence) :
    inspectCase check_cf68aa3299a4_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf68aa3299a4_11.situation = .yes ∧ e.responseScope check_cf68aa3299a4_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf68aa3299a4_11.branch e = .yes ∧
    e.record check_cf68aa3299a4_11.branch check_cf68aa3299a4_11.response = .yes :=
  documented_iff check_cf68aa3299a4_11 e
example : tests check_cf68aa3299a4_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十五条（节选）　法官、检察官、人民警察和行政执法人员不履行法定职责或者对本职工作敷衍塞责，造成恶劣影响和不良后果的，由直接责任人承担责任。
明示条件分句·追责前提及认定核对
-/
def check_cf68aa3299a4_15 : Rule :=
  ⟨"法官、检察官、人民警察和行政执法人员不履行法定职责或者对本职工作敷衍塞责，造成恶劣影响和不良后果的", "由直接责任人承担责任", .liability⟩
theorem rule_cf68aa3299a4_15 (e : Evidence) :
    inspectCase check_cf68aa3299a4_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf68aa3299a4_15.situation = .yes ∧ e.responseScope check_cf68aa3299a4_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf68aa3299a4_15.branch e = .yes ∧
    e.record check_cf68aa3299a4_15.branch check_cf68aa3299a4_15.response = .yes :=
  documented_iff check_cf68aa3299a4_15 e
example : tests check_cf68aa3299a4_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第六十一条（节选）　违反本条例规定，刻划、涂污长城或者挪动、损毁、刻划、涂污长城保护标志及其保护设施的，按照《中华人民共和国文物保护法》《中华人民共和国治安管理处罚法》的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_ef59704e481b_61 : Rule :=
  ⟨"违反本条例规定，刻划、涂污长城或者挪动、损毁、刻划、涂污长城保护标志及其保护设施的", "按照《中华人民共和国文物保护法》《中华人民共和国治安管理处罚法》的规定予以处罚", .refer⟩
theorem rule_ef59704e481b_61 (e : Evidence) :
    inspectCase check_ef59704e481b_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef59704e481b_61.situation = .yes ∧ e.responseScope check_ef59704e481b_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef59704e481b_61.branch e = .yes ∧
    e.record check_ef59704e481b_61.branch check_ef59704e481b_61.response = .yes :=
  documented_iff check_ef59704e481b_61 e
example : tests check_ef59704e481b_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第五十二条（节选）　违反本条例规定，制造、传播地震谣言，扰乱社会正常秩序的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_61f683a2d737_52 : Rule :=
  ⟨"违反本条例规定，制造、传播地震谣言，扰乱社会正常秩序的", "由公安机关依法给予处罚", .impose⟩
theorem rule_61f683a2d737_52 (e : Evidence) :
    inspectCase check_61f683a2d737_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61f683a2d737_52.situation = .yes ∧ e.responseScope check_61f683a2d737_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61f683a2d737_52.branch e = .yes ∧
    e.record check_61f683a2d737_52.branch check_61f683a2d737_52.response = .yes :=
  documented_iff check_61f683a2d737_52 e
example : tests check_61f683a2d737_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第五十九条（节选）　公安机关、人民检察院、人民法院在办理案件过程中发现实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，应当予以训诫，并可以通过训诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，督促其履行监护职责。
明示条件分句·责令事项及前提核对
-/
def check_b7359f663cf3_59 : Rule :=
  ⟨"公安机关、人民检察院、人民法院在办理案件过程中发现实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的", "应当予以训诫，并可以通过训诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，督促其履行监护职责", .rectify⟩
theorem rule_b7359f663cf3_59 (e : Evidence) :
    inspectCase check_b7359f663cf3_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7359f663cf3_59.situation = .yes ∧ e.responseScope check_b7359f663cf3_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7359f663cf3_59.branch e = .yes ∧
    e.record check_b7359f663cf3_59.branch check_b7359f663cf3_59.response = .yes :=
  documented_iff check_b7359f663cf3_59 e
example : tests check_b7359f663cf3_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第六十二条（节选）　教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，构成违反治安管理行为的，由公安机关依法予以治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b7359f663cf3_62 : Rule :=
  ⟨"教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，构成违反治安管理行为的", "由公安机关依法予以治安管理处罚", .impose⟩
theorem rule_b7359f663cf3_62 (e : Evidence) :
    inspectCase check_b7359f663cf3_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7359f663cf3_62.situation = .yes ∧ e.responseScope check_b7359f663cf3_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7359f663cf3_62.branch e = .yes ∧
    e.record check_b7359f663cf3_62.branch check_b7359f663cf3_62.response = .yes :=
  documented_iff check_b7359f663cf3_62 e
example : tests check_b7359f663cf3_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第六十五条（节选）　违反本条例规定，拒绝、阻挠、干涉有关部门、机构及其工作人员依法开展食品安全监督检查、事故调查处理，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_aa22771d1c87_65 : Rule :=
  ⟨"违反本条例规定，拒绝、阻挠、干涉有关部门、机构及其工作人员依法开展食品安全监督检查、事故调查处理，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_aa22771d1c87_65 (e : Evidence) :
    inspectCase check_aa22771d1c87_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa22771d1c87_65.situation = .yes ∧ e.responseScope check_aa22771d1c87_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa22771d1c87_65.branch e = .yes ∧
    e.record check_aa22771d1c87_65.branch check_aa22771d1c87_65.response = .yes :=
  documented_iff check_aa22771d1c87_65 e
example : tests check_aa22771d1c87_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
