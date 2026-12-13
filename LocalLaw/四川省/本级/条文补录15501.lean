import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十二条（节选）　机动车与非机动车、行人之间发生交通事故，造成人身伤亡、财产损失的，由保险公司在机动车交通事故责任强制保险责任限额内予以赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_89eb25c392be_52 : Rule :=
  ⟨"机动车与非机动车、行人之间发生交通事故，造成人身伤亡、财产损失的", "由保险公司在机动车交通事故责任强制保险责任限额内予以赔偿", .compensate⟩
theorem rule_89eb25c392be_52 (e : Evidence) :
    inspectCase check_89eb25c392be_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89eb25c392be_52.situation = .yes ∧ e.responseScope check_89eb25c392be_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89eb25c392be_52.branch e = .yes ∧
    e.record check_89eb25c392be_52.branch check_89eb25c392be_52.response = .yes :=
  documented_iff check_89eb25c392be_52 e
example : tests check_89eb25c392be_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十四条（节选）　机动车受到损害的，当事人自行协商处理损害赔偿事宜，也可以请求公安机关交通管理部门调解或者直接向人民法院提起民事诉讼。
明示条件分句·赔偿和致损归属核对
-/
def check_89eb25c392be_54 : Rule :=
  ⟨"机动车受到损害的", "当事人自行协商处理损害赔偿事宜，也可以请求公安机关交通管理部门调解或者直接向人民法院提起民事诉讼", .compensate⟩
theorem rule_89eb25c392be_54 (e : Evidence) :
    inspectCase check_89eb25c392be_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89eb25c392be_54.situation = .yes ∧ e.responseScope check_89eb25c392be_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89eb25c392be_54.branch e = .yes ∧
    e.record check_89eb25c392be_54.branch check_89eb25c392be_54.response = .yes :=
  documented_iff check_89eb25c392be_54 e
example : tests check_89eb25c392be_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第五十一条（节选）　拒绝、阻碍管理专利工作的部门工作人员依法执行公务，违反《中华人民共和国治安管理处罚法》的，由公安机关给予治安处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f1f6318e690d_51 : Rule :=
  ⟨"拒绝、阻碍管理专利工作的部门工作人员依法执行公务，违反《中华人民共和国治安管理处罚法》的", "由公安机关给予治安处罚", .impose⟩
theorem rule_f1f6318e690d_51 (e : Evidence) :
    inspectCase check_f1f6318e690d_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1f6318e690d_51.situation = .yes ∧ e.responseScope check_f1f6318e690d_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1f6318e690d_51.branch e = .yes ∧
    e.record check_f1f6318e690d_51.branch check_f1f6318e690d_51.response = .yes :=
  documented_iff check_f1f6318e690d_51 e
example : tests check_f1f6318e690d_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第三十五条（节选）　任何单位和个人有权抵制、举报价格违法行为，其合法权益受到侵害的，有权要求赔偿损失。
明示条件分句·赔偿和致损归属核对
-/
def check_b18bf3acba7a_35 : Rule :=
  ⟨"任何单位和个人有权抵制、举报价格违法行为，其合法权益受到侵害的", "有权要求赔偿损失", .compensate⟩
theorem rule_b18bf3acba7a_35 (e : Evidence) :
    inspectCase check_b18bf3acba7a_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b18bf3acba7a_35.situation = .yes ∧ e.responseScope check_b18bf3acba7a_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b18bf3acba7a_35.branch e = .yes ∧
    e.record check_b18bf3acba7a_35.branch check_b18bf3acba7a_35.response = .yes :=
  documented_iff check_b18bf3acba7a_35 e
example : tests check_b18bf3acba7a_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十九条（节选）　弄虚作假骗取见义勇为表彰、奖励的，由负责社会治安综合治理工作的职能部门核实后，报原批准机关取消表彰、奖励，追回所获奖励、补助经费，并依法追究有关单位、人员的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_4596a561c399_29 : Rule :=
  ⟨"弄虚作假骗取见义勇为表彰、奖励的", "由负责社会治安综合治理工作的职能部门核实后，报原批准机关取消表彰、奖励，追回所获奖励、补助经费，并依法追究有关单位、人员的法律责任", .liability⟩
theorem rule_4596a561c399_29 (e : Evidence) :
    inspectCase check_4596a561c399_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4596a561c399_29.situation = .yes ∧ e.responseScope check_4596a561c399_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4596a561c399_29.branch e = .yes ∧
    e.record check_4596a561c399_29.branch check_4596a561c399_29.response = .yes :=
  documented_iff check_4596a561c399_29 e
example : tests check_4596a561c399_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第三十条（节选）　医疗机构及其医务人员推诿、拖延或拒绝抢救见义勇为负伤人员造成后果的，依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_4596a561c399_30 : Rule :=
  ⟨"医疗机构及其医务人员推诿、拖延或拒绝抢救见义勇为负伤人员造成后果的", "依法给予处分", .discipline⟩
theorem rule_4596a561c399_30 (e : Evidence) :
    inspectCase check_4596a561c399_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4596a561c399_30.situation = .yes ∧ e.responseScope check_4596a561c399_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4596a561c399_30.branch e = .yes ∧
    e.record check_4596a561c399_30.branch check_4596a561c399_30.response = .yes :=
  documented_iff check_4596a561c399_30 e
example : tests check_4596a561c399_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第三十条（节选）　经营者擅自隐藏、转移、变卖或者损毁监督检查部门查封、扣押的财物的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_4b3d5bda42de_30 : Rule :=
  ⟨"经营者擅自隐藏、转移、变卖或者损毁监督检查部门查封、扣押的财物的", "由公安机关依法处罚", .impose⟩
theorem rule_4b3d5bda42de_30 (e : Evidence) :
    inspectCase check_4b3d5bda42de_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b3d5bda42de_30.situation = .yes ∧ e.responseScope check_4b3d5bda42de_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b3d5bda42de_30.branch e = .yes ∧
    e.record check_4b3d5bda42de_30.branch check_4b3d5bda42de_30.response = .yes :=
  documented_iff check_4b3d5bda42de_30 e
example : tests check_4b3d5bda42de_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第三十一条（节选）　拒绝、阻碍土地监察人员依法执行职务的，依照《中华人民共和国治安管理处罚法》和国家有关规定处理；
明示条件分句·处理依据转引核对
-/
def check_adafe324f6f5_31 : Rule :=
  ⟨"拒绝、阻碍土地监察人员依法执行职务的", "依照《中华人民共和国治安管理处罚法》和国家有关规定处理", .refer⟩
theorem rule_adafe324f6f5_31 (e : Evidence) :
    inspectCase check_adafe324f6f5_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_adafe324f6f5_31.situation = .yes ∧ e.responseScope check_adafe324f6f5_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_adafe324f6f5_31.branch e = .yes ∧
    e.record check_adafe324f6f5_31.branch check_adafe324f6f5_31.response = .yes :=
  documented_iff check_adafe324f6f5_31 e
example : tests check_adafe324f6f5_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第七十一条（节选）　拒绝、阻碍城乡环境综合治理执法人员执行公务，或者侮辱、殴打城乡环境综合治理工作从业人员，违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_3b3cf57934b0_71 : Rule :=
  ⟨"拒绝、阻碍城乡环境综合治理执法人员执行公务，或者侮辱、殴打城乡环境综合治理工作从业人员，违反《中华人民共和国治安管理处罚法》的", "由公安机关予以处罚", .impose⟩
theorem rule_3b3cf57934b0_71 (e : Evidence) :
    inspectCase check_3b3cf57934b0_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b3cf57934b0_71.situation = .yes ∧ e.responseScope check_3b3cf57934b0_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b3cf57934b0_71.branch e = .yes ∧
    e.record check_3b3cf57934b0_71.branch check_3b3cf57934b0_71.response = .yes :=
  documented_iff check_3b3cf57934b0_71 e
example : tests check_3b3cf57934b0_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第七十八条（节选）　对依法应当编制城乡规划而未组织编制的、未按照法定程序编制、审批、修改城乡规划的或者委托不具有相应资质等级的单位编制城乡规划的，由上级人民政府责令改正，通报批评；
明示条件分句·责令事项及前提核对
-/
def check_8797dac80494_78 : Rule :=
  ⟨"对依法应当编制城乡规划而未组织编制的、未按照法定程序编制、审批、修改城乡规划的或者委托不具有相应资质等级的单位编制城乡规划的", "由上级人民政府责令改正，通报批评", .rectify⟩
theorem rule_8797dac80494_78 (e : Evidence) :
    inspectCase check_8797dac80494_78 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8797dac80494_78.situation = .yes ∧ e.responseScope check_8797dac80494_78.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8797dac80494_78.branch e = .yes ∧
    e.record check_8797dac80494_78.branch check_8797dac80494_78.response = .yes :=
  documented_iff check_8797dac80494_78 e
example : tests check_8797dac80494_78 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第三十五条（节选）　基层法律服务所违反本条例规定，在受到警告或者通报批评、罚款处罚后一年内又发生应当给予前述处罚情形的，除依据本条例第三十三条规定处罚之外，由设区的市（自治州）人民政府司法行政部门给予责令其停业整顿三个月至一年的处罚；
明示条件分句·处罚条件及认定核对
-/
def check_fa60f12b1b44_35 : Rule :=
  ⟨"基层法律服务所违反本条例规定，在受到警告或者通报批评、罚款处罚后一年内又发生应当给予前述处罚情形的", "除依据本条例第三十三条规定处罚之外，由设区的市（自治州）人民政府司法行政部门给予责令其停业整顿三个月至一年的处罚", .impose⟩
theorem rule_fa60f12b1b44_35 (e : Evidence) :
    inspectCase check_fa60f12b1b44_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fa60f12b1b44_35.situation = .yes ∧ e.responseScope check_fa60f12b1b44_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fa60f12b1b44_35.branch e = .yes ∧
    e.record check_fa60f12b1b44_35.branch check_fa60f12b1b44_35.response = .yes :=
  documented_iff check_fa60f12b1b44_35 e
example : tests check_fa60f12b1b44_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第七十四条（节选）　违反本条例第四十二条第一款规定，机动车驾驶人驾驶排放检验不合格或者排放黑烟或者其他明显可视污染物的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_f8489137bad8_74 : Rule :=
  ⟨"违反本条例第四十二条第一款规定，机动车驾驶人驾驶排放检验不合格或者排放黑烟或者其他明显可视污染物的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_f8489137bad8_74 (e : Evidence) :
    inspectCase check_f8489137bad8_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8489137bad8_74.situation = .yes ∧ e.responseScope check_f8489137bad8_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8489137bad8_74.branch e = .yes ∧
    e.record check_f8489137bad8_74.branch check_f8489137bad8_74.response = .yes :=
  documented_iff check_f8489137bad8_74 e
example : tests check_f8489137bad8_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第一百零二条（节选）　学校、幼儿园、婴幼儿照护服务等机构及其教职员工不履行或者不正确履行安全管理和安全教育职责，对重大安全隐患未及时采取措施的，有关主管部门应当责令其限期改正；
明示条件分句·责令事项及前提核对
-/
def check_fc14fff78fca_102 : Rule :=
  ⟨"学校、幼儿园、婴幼儿照护服务等机构及其教职员工不履行或者不正确履行安全管理和安全教育职责，对重大安全隐患未及时采取措施的", "有关主管部门应当责令其限期改正", .rectify⟩
theorem rule_fc14fff78fca_102 (e : Evidence) :
    inspectCase check_fc14fff78fca_102 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc14fff78fca_102.situation = .yes ∧ e.responseScope check_fc14fff78fca_102.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc14fff78fca_102.branch e = .yes ∧
    e.record check_fc14fff78fca_102.branch check_fc14fff78fca_102.response = .yes :=
  documented_iff check_fc14fff78fca_102 e
example : tests check_fc14fff78fca_102 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第五十四条（节选）　违反本条例第四十五条第二款规定，擅自开启公共消防栓的，由县级以上地方人民政府水行政主管部门对行为人处以五百元以上五千元以下罚款，并依法承担赔偿责任。
明示条件分句·处罚条件及认定核对
-/
def check_1bf635de57c3_54 : Rule :=
  ⟨"违反本条例第四十五条第二款规定，擅自开启公共消防栓的", "由县级以上地方人民政府水行政主管部门对行为人处以五百元以上五千元以下罚款，并依法承担赔偿责任", .impose⟩
theorem rule_1bf635de57c3_54 (e : Evidence) :
    inspectCase check_1bf635de57c3_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bf635de57c3_54.situation = .yes ∧ e.responseScope check_1bf635de57c3_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bf635de57c3_54.branch e = .yes ∧
    e.record check_1bf635de57c3_54.branch check_1bf635de57c3_54.response = .yes :=
  documented_iff check_1bf635de57c3_54 e
example : tests check_1bf635de57c3_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第五十三条（节选）　各级人民政府及其有关部门的主要负责人、分管负责人以及其他直接责任人员，对水上交通事故的防范、发生，有失职、渎职情形或者负有领导、管理责任的，依照国家和省的有关安全事故行政责任追究的规定，给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_034771c40f9d_53 : Rule :=
  ⟨"各级人民政府及其有关部门的主要负责人、分管负责人以及其他直接责任人员，对水上交通事故的防范、发生，有失职、渎职情形或者负有领导、管理责任的", "依照国家和省的有关安全事故行政责任追究的规定，给予行政处分", .discipline⟩
theorem rule_034771c40f9d_53 (e : Evidence) :
    inspectCase check_034771c40f9d_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_034771c40f9d_53.situation = .yes ∧ e.responseScope check_034771c40f9d_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_034771c40f9d_53.branch e = .yes ∧
    e.record check_034771c40f9d_53.branch check_034771c40f9d_53.response = .yes :=
  documented_iff check_034771c40f9d_53 e
example : tests check_034771c40f9d_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四十一条（节选）　医疗机构提供诊疗活动，因使用不合格药品、不合格医疗器械，或者违反医疗管理法律、法规、规章、规范、常规等造成患者人身伤害、财产损失的，应当依法承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_4ba3cd5029e6_41 : Rule :=
  ⟨"医疗机构提供诊疗活动，因使用不合格药品、不合格医疗器械，或者违反医疗管理法律、法规、规章、规范、常规等造成患者人身伤害、财产损失的", "应当依法承担相应的法律责任", .liability⟩
theorem rule_4ba3cd5029e6_41 (e : Evidence) :
    inspectCase check_4ba3cd5029e6_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ba3cd5029e6_41.situation = .yes ∧ e.responseScope check_4ba3cd5029e6_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ba3cd5029e6_41.branch e = .yes ∧
    e.record check_4ba3cd5029e6_41.branch check_4ba3cd5029e6_41.response = .yes :=
  documented_iff check_4ba3cd5029e6_41 e
example : tests check_4ba3cd5029e6_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第三十六条（节选）　未经批准擅自转让探矿权、采矿权的，没收违法所得，并处1万元以上10万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0f49f4e0d995_36 : Rule :=
  ⟨"未经批准擅自转让探矿权、采矿权的", "没收违法所得，并处1万元以上10万元以下罚款", .impose⟩
theorem rule_0f49f4e0d995_36 (e : Evidence) :
    inspectCase check_0f49f4e0d995_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f49f4e0d995_36.situation = .yes ∧ e.responseScope check_0f49f4e0d995_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f49f4e0d995_36.branch e = .yes ∧
    e.record check_0f49f4e0d995_36.branch check_0f49f4e0d995_36.response = .yes :=
  documented_iff check_0f49f4e0d995_36 e
example : tests check_0f49f4e0d995_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第六十二条（节选）　违反本条例规定的行为，数据安全、个人信息保护、治安管理处罚等有关法律、法规已有处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_cce8bf4aba01_62 : Rule :=
  ⟨"违反本条例规定的行为，数据安全、个人信息保护、治安管理处罚等有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_cce8bf4aba01_62 (e : Evidence) :
    inspectCase check_cce8bf4aba01_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cce8bf4aba01_62.situation = .yes ∧ e.responseScope check_cce8bf4aba01_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cce8bf4aba01_62.branch e = .yes ∧
    e.record check_cce8bf4aba01_62.branch check_cce8bf4aba01_62.response = .yes :=
  documented_iff check_cce8bf4aba01_62 e
example : tests check_cce8bf4aba01_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十九条（节选）　对违反本条例规定，经公安消防机构通知采取整改措施而拒绝执行，情节严重的单位和直接负责的主管人员和其他直接责任人员，依法予以行政处罚，情节较轻的，由其主管部门给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_98b3c83a6de2_19 : Rule :=
  ⟨"对违反本条例规定，经公安消防机构通知采取整改措施而拒绝执行，情节严重的单位和直接负责的主管人员和其他直接责任人员，依法予以行政处罚，情节较轻的", "由其主管部门给予行政处分", .discipline⟩
theorem rule_98b3c83a6de2_19 (e : Evidence) :
    inspectCase check_98b3c83a6de2_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98b3c83a6de2_19.situation = .yes ∧ e.responseScope check_98b3c83a6de2_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98b3c83a6de2_19.branch e = .yes ∧
    e.record check_98b3c83a6de2_19.branch check_98b3c83a6de2_19.response = .yes :=
  documented_iff check_98b3c83a6de2_19 e
example : tests check_98b3c83a6de2_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第三十四条（节选）　阻碍自然保护区管理人员依法执行公务，违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予治安处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b90efb018fd0_34 : Rule :=
  ⟨"阻碍自然保护区管理人员依法执行公务，违反《中华人民共和国治安管理处罚法》的", "由公安机关依法给予治安处罚", .impose⟩
theorem rule_b90efb018fd0_34 (e : Evidence) :
    inspectCase check_b90efb018fd0_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b90efb018fd0_34.situation = .yes ∧ e.responseScope check_b90efb018fd0_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b90efb018fd0_34.branch e = .yes ∧
    e.record check_b90efb018fd0_34.branch check_b90efb018fd0_34.response = .yes :=
  documented_iff check_b90efb018fd0_34 e
example : tests check_b90efb018fd0_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十三条（节选）　本条例规定的行政处罚，由县级以上地方人民政府计量行政部门依据法定的权限决定，罚款金额在个人五十元以下，法人或其它组织一千元以下，违法事实确凿并有法定依据，被处罚当事人对违法事实无异议的，可当场作出处罚决定。
明示条件分句·处罚条件及认定核对
-/
def check_1cb93e0d50bb_33 : Rule :=
  ⟨"本条例规定的行政处罚，由县级以上地方人民政府计量行政部门依据法定的权限决定，罚款金额在个人五十元以下，法人或其它组织一千元以下，违法事实确凿并有法定依据，被处罚当事人对违法事实无异议的", "可当场作出处罚决定", .impose⟩
theorem rule_1cb93e0d50bb_33 (e : Evidence) :
    inspectCase check_1cb93e0d50bb_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1cb93e0d50bb_33.situation = .yes ∧ e.responseScope check_1cb93e0d50bb_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1cb93e0d50bb_33.branch e = .yes ∧
    e.record check_1cb93e0d50bb_33.branch check_1cb93e0d50bb_33.response = .yes :=
  documented_iff check_1cb93e0d50bb_33 e
example : tests check_1cb93e0d50bb_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第六十七条（节选）　违反本条例规定，在记分周期内累计扣满记分的，由道路运输管理机构依法吊销客货驾驶员的从业资格证件。
明示条件分句·处罚条件及认定核对
-/
def check_64d4165d6897_67 : Rule :=
  ⟨"违反本条例规定，在记分周期内累计扣满记分的", "由道路运输管理机构依法吊销客货驾驶员的从业资格证件", .impose⟩
theorem rule_64d4165d6897_67 (e : Evidence) :
    inspectCase check_64d4165d6897_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64d4165d6897_67.situation = .yes ∧ e.responseScope check_64d4165d6897_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64d4165d6897_67.branch e = .yes ∧
    e.record check_64d4165d6897_67.branch check_64d4165d6897_67.response = .yes :=
  documented_iff check_64d4165d6897_67 e
example : tests check_64d4165d6897_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第四十四条（节选）　违反本条例第十条、第十一条、第十二条规定的，当地人民政府应当责令有关单位限期改正。
明示条件分句·责令事项及前提核对
-/
def check_128215ca4c03_44 : Rule :=
  ⟨"违反本条例第十条、第十一条、第十二条规定的", "当地人民政府应当责令有关单位限期改正", .rectify⟩
theorem rule_128215ca4c03_44 (e : Evidence) :
    inspectCase check_128215ca4c03_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_128215ca4c03_44.situation = .yes ∧ e.responseScope check_128215ca4c03_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_128215ca4c03_44.branch e = .yes ∧
    e.record check_128215ca4c03_44.branch check_128215ca4c03_44.response = .yes :=
  documented_iff check_128215ca4c03_44 e
example : tests check_128215ca4c03_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十六条（节选）　违反第七条规定，突破森林采伐控制指标的，扣减下年采伐控制指标，并对其主要负责人和直接责任人给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_7a3dcbde77b3_26 : Rule :=
  ⟨"违反第七条规定，突破森林采伐控制指标的", "扣减下年采伐控制指标，并对其主要负责人和直接责任人给予行政处分", .discipline⟩
theorem rule_7a3dcbde77b3_26 (e : Evidence) :
    inspectCase check_7a3dcbde77b3_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a3dcbde77b3_26.situation = .yes ∧ e.responseScope check_7a3dcbde77b3_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a3dcbde77b3_26.branch e = .yes ∧
    e.record check_7a3dcbde77b3_26.branch check_7a3dcbde77b3_26.response = .yes :=
  documented_iff check_7a3dcbde77b3_26 e
example : tests check_7a3dcbde77b3_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四十三条（节选）　违反本条例第三十五条规定，未经批准在防护林内开荒、采石、采砂、取土的，责令立即停止，恢复植被；
明示条件分句·责令事项及前提核对
-/
def check_e5ac3e7d973e_43 : Rule :=
  ⟨"违反本条例第三十五条规定，未经批准在防护林内开荒、采石、采砂、取土的", "责令立即停止，恢复植被", .rectify⟩
theorem rule_e5ac3e7d973e_43 (e : Evidence) :
    inspectCase check_e5ac3e7d973e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5ac3e7d973e_43.situation = .yes ∧ e.responseScope check_e5ac3e7d973e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5ac3e7d973e_43.branch e = .yes ∧
    e.record check_e5ac3e7d973e_43.branch check_e5ac3e7d973e_43.response = .yes :=
  documented_iff check_e5ac3e7d973e_43 e
example : tests check_e5ac3e7d973e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第十七条（节选）　违反本规定的行为，《中华人民共和国治安管理处罚法》等法律法规已有法律责任规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_56826fc4c561_17 : Rule :=
  ⟨"违反本规定的行为，《中华人民共和国治安管理处罚法》等法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_56826fc4c561_17 (e : Evidence) :
    inspectCase check_56826fc4c561_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56826fc4c561_17.situation = .yes ∧ e.responseScope check_56826fc4c561_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56826fc4c561_17.branch e = .yes ∧
    e.record check_56826fc4c561_17.branch check_56826fc4c561_17.response = .yes :=
  documented_iff check_56826fc4c561_17 e
example : tests check_56826fc4c561_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
