import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十三条（节选）　产品质量检验机构、认证机构伪造检验结果或者出具虚假证明的，依照《中华人民共和国产品质量法》《中华人民共和国认证认可条例》的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_817c99c75cae_23 : Rule :=
  ⟨"产品质量检验机构、认证机构伪造检验结果或者出具虚假证明的", "依照《中华人民共和国产品质量法》《中华人民共和国认证认可条例》的规定处罚", .refer⟩
theorem rule_817c99c75cae_23 (e : Evidence) :
    inspectCase check_817c99c75cae_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_817c99c75cae_23.situation = .yes ∧ e.responseScope check_817c99c75cae_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_817c99c75cae_23.branch e = .yes ∧
    e.record check_817c99c75cae_23.branch check_817c99c75cae_23.response = .yes :=
  documented_iff check_817c99c75cae_23 e
example : tests check_817c99c75cae_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第五十四条（节选）　违反本条例规定的行为，《中华人民共和国种子法》等法律、法规规定给予处罚的，按照其规定处罚。
明示条件分句·处理依据转引核对
-/
def check_d9e6a14006ed_54 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国种子法》等法律、法规规定给予处罚的", "按照其规定处罚", .refer⟩
theorem rule_d9e6a14006ed_54 (e : Evidence) :
    inspectCase check_d9e6a14006ed_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9e6a14006ed_54.situation = .yes ∧ e.responseScope check_d9e6a14006ed_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9e6a14006ed_54.branch e = .yes ∧
    e.record check_d9e6a14006ed_54.branch check_d9e6a14006ed_54.response = .yes :=
  documented_iff check_d9e6a14006ed_54 e
example : tests check_d9e6a14006ed_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第三十二条（节选）　违反本规定第十八条第一款，日常养护责任人无故未及时报告，致使古树名木损伤的，由县级以上古树名木主管部门给予警告，并根据古树名木受损程度追缴其所得的部分或者全部养护补助。
明示条件分句·处罚条件及认定核对
-/
def check_615757c8efba_32 : Rule :=
  ⟨"违反本规定第十八条第一款，日常养护责任人无故未及时报告，致使古树名木损伤的", "由县级以上古树名木主管部门给予警告，并根据古树名木受损程度追缴其所得的部分或者全部养护补助", .impose⟩
theorem rule_615757c8efba_32 (e : Evidence) :
    inspectCase check_615757c8efba_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_615757c8efba_32.situation = .yes ∧ e.responseScope check_615757c8efba_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_615757c8efba_32.branch e = .yes ∧
    e.record check_615757c8efba_32.branch check_615757c8efba_32.response = .yes :=
  documented_iff check_615757c8efba_32 e
example : tests check_615757c8efba_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第四十三条（节选）　违反规定的，由环境保护主管部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_062b51c15ee9_43 : Rule :=
  ⟨"违反规定的", "由环境保护主管部门依法处罚", .impose⟩
theorem rule_062b51c15ee9_43 (e : Evidence) :
    inspectCase check_062b51c15ee9_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_062b51c15ee9_43.situation = .yes ∧ e.responseScope check_062b51c15ee9_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_062b51c15ee9_43.branch e = .yes ∧
    e.record check_062b51c15ee9_43.branch check_062b51c15ee9_43.response = .yes :=
  documented_iff check_062b51c15ee9_43 e
example : tests check_062b51c15ee9_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第二十六条（节选）　用人单位不按规定申报应当缴纳的失业保险费的，由社会保险行政部门依照有关法律法规给予处罚，并依照国家有关规定征缴失业保险费。
明示条件分句·处罚条件及认定核对
-/
def check_5be887f8ce9a_26 : Rule :=
  ⟨"用人单位不按规定申报应当缴纳的失业保险费的", "由社会保险行政部门依照有关法律法规给予处罚，并依照国家有关规定征缴失业保险费", .impose⟩
theorem rule_5be887f8ce9a_26 (e : Evidence) :
    inspectCase check_5be887f8ce9a_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5be887f8ce9a_26.situation = .yes ∧ e.responseScope check_5be887f8ce9a_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5be887f8ce9a_26.branch e = .yes ∧
    e.record check_5be887f8ce9a_26.branch check_5be887f8ce9a_26.response = .yes :=
  documented_iff check_5be887f8ce9a_26 e
example : tests check_5be887f8ce9a_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十三条（节选）　父母或者其他法定监护人无正当理由末依照本办法规定送适龄儿童、少年人学接受并完成义务教育的，由县级人民政府教育行政部门、乡镇人民政府或者街道办事处进行教育，责令改正。
明示条件分句·责令事项及前提核对
-/
def check_ad1ec645f7f7_53 : Rule :=
  ⟨"父母或者其他法定监护人无正当理由末依照本办法规定送适龄儿童、少年人学接受并完成义务教育的", "由县级人民政府教育行政部门、乡镇人民政府或者街道办事处进行教育，责令改正", .rectify⟩
theorem rule_ad1ec645f7f7_53 (e : Evidence) :
    inspectCase check_ad1ec645f7f7_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad1ec645f7f7_53.situation = .yes ∧ e.responseScope check_ad1ec645f7f7_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad1ec645f7f7_53.branch e = .yes ∧
    e.record check_ad1ec645f7f7_53.branch check_ad1ec645f7f7_53.response = .yes :=
  documented_iff check_ad1ec645f7f7_53 e
example : tests check_ad1ec645f7f7_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二十八条（节选）　被申请人违反人身安全保护令的，除依法处罚外，可以由人民法院纳入失信被执行人名单，实行失信惩戒。
明示条件分句·处罚条件及认定核对
-/
def check_e7f397a13336_28 : Rule :=
  ⟨"被申请人违反人身安全保护令的", "除依法处罚外，可以由人民法院纳入失信被执行人名单，实行失信惩戒", .impose⟩
theorem rule_e7f397a13336_28 (e : Evidence) :
    inspectCase check_e7f397a13336_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7f397a13336_28.situation = .yes ∧ e.responseScope check_e7f397a13336_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7f397a13336_28.branch e = .yes ∧
    e.record check_e7f397a13336_28.branch check_e7f397a13336_28.response = .yes :=
  documented_iff check_e7f397a13336_28 e
example : tests check_e7f397a13336_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十六条（节选）　用人单位未按规定缴纳残疾人就业保障金的，由残疾人就业保障金征收机关提交财政部门，由财政部门予以警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_557cbf929148_26 : Rule :=
  ⟨"用人单位未按规定缴纳残疾人就业保障金的", "由残疾人就业保障金征收机关提交财政部门，由财政部门予以警告，责令限期缴纳", .impose⟩
theorem rule_557cbf929148_26 (e : Evidence) :
    inspectCase check_557cbf929148_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_557cbf929148_26.situation = .yes ∧ e.responseScope check_557cbf929148_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_557cbf929148_26.branch e = .yes ∧
    e.record check_557cbf929148_26.branch check_557cbf929148_26.response = .yes :=
  documented_iff check_557cbf929148_26 e
example : tests check_557cbf929148_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十五条（节选）　卫生健康主管部门对不符合条件的医疗保健机构和个人颁发母婴保健技术服务执业许可证、技术考核合格证书的，由其主管机关或者监察机关对直接责任人员给予处分。
明示条件分句·处分对象及认定核对
-/
def check_f3c812443516_25 : Rule :=
  ⟨"卫生健康主管部门对不符合条件的医疗保健机构和个人颁发母婴保健技术服务执业许可证、技术考核合格证书的", "由其主管机关或者监察机关对直接责任人员给予处分", .discipline⟩
theorem rule_f3c812443516_25 (e : Evidence) :
    inspectCase check_f3c812443516_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f3c812443516_25.situation = .yes ∧ e.responseScope check_f3c812443516_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f3c812443516_25.branch e = .yes ∧
    e.record check_f3c812443516_25.branch check_f3c812443516_25.response = .yes :=
  documented_iff check_f3c812443516_25 e
example : tests check_f3c812443516_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十七条（节选）　拒绝按照规定安装雷电防护装置或者安装不符合使用要求的雷电防护装置的，由主管机构责令改正，给予警告。
明示条件分句·处罚条件及认定核对
-/
def check_39ea35ecfdcb_27 : Rule :=
  ⟨"拒绝按照规定安装雷电防护装置或者安装不符合使用要求的雷电防护装置的", "由主管机构责令改正，给予警告", .impose⟩
theorem rule_39ea35ecfdcb_27 (e : Evidence) :
    inspectCase check_39ea35ecfdcb_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39ea35ecfdcb_27.situation = .yes ∧ e.responseScope check_39ea35ecfdcb_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39ea35ecfdcb_27.branch e = .yes ∧
    e.record check_39ea35ecfdcb_27.branch check_39ea35ecfdcb_27.response = .yes :=
  documented_iff check_39ea35ecfdcb_27 e
example : tests check_39ea35ecfdcb_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十八条（节选）　违反本办法第二十一条第二款规定，不具备资质或者超越资质范围从事雷电防护装置检测的，由气象主管机构按照权限责令停止违法行为，处五万元以上十万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_39ea35ecfdcb_28 : Rule :=
  ⟨"违反本办法第二十一条第二款规定，不具备资质或者超越资质范围从事雷电防护装置检测的", "由气象主管机构按照权限责令停止违法行为，处五万元以上十万元以下的罚款", .impose⟩
theorem rule_39ea35ecfdcb_28 (e : Evidence) :
    inspectCase check_39ea35ecfdcb_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39ea35ecfdcb_28.situation = .yes ∧ e.responseScope check_39ea35ecfdcb_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39ea35ecfdcb_28.branch e = .yes ∧
    e.record check_39ea35ecfdcb_28.branch check_39ea35ecfdcb_28.response = .yes :=
  documented_iff check_39ea35ecfdcb_28 e
example : tests check_39ea35ecfdcb_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第四十八条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_e83476478a4d_48 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_e83476478a4d_48 (e : Evidence) :
    inspectCase check_e83476478a4d_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_48.situation = .yes ∧ e.responseScope check_e83476478a4d_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_48.branch e = .yes ∧
    e.record check_e83476478a4d_48.branch check_e83476478a4d_48.response = .yes :=
  documented_iff check_e83476478a4d_48 e
example : tests check_e83476478a4d_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十一条（节选）　违反本办法第四十三条规定的，处200元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_e83476478a4d_71 : Rule :=
  ⟨"违反本办法第四十三条规定的", "处200元罚款", .impose⟩
theorem rule_e83476478a4d_71 (e : Evidence) :
    inspectCase check_e83476478a4d_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_71.situation = .yes ∧ e.responseScope check_e83476478a4d_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_71.branch e = .yes ∧
    e.record check_e83476478a4d_71.branch check_e83476478a4d_71.response = .yes :=
  documented_iff check_e83476478a4d_71 e
example : tests check_e83476478a4d_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第三十条（节选）　违反本条例规定，利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义、志愿服务标识进行非法活动或者营利性活动的，公安、工商等有关部门应当予以制止，并依法追究责任。
明示条件分句·追责前提及认定核对
-/
def check_6f1dcee04ca7_30 : Rule :=
  ⟨"违反本条例规定，利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义、志愿服务标识进行非法活动或者营利性活动的", "公安、工商等有关部门应当予以制止，并依法追究责任", .liability⟩
theorem rule_6f1dcee04ca7_30 (e : Evidence) :
    inspectCase check_6f1dcee04ca7_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f1dcee04ca7_30.situation = .yes ∧ e.responseScope check_6f1dcee04ca7_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f1dcee04ca7_30.branch e = .yes ∧
    e.record check_6f1dcee04ca7_30.branch check_6f1dcee04ca7_30.response = .yes :=
  documented_iff check_6f1dcee04ca7_30 e
example : tests check_6f1dcee04ca7_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第四十八条（节选）　违反本条例第十三条规定，影响道路交通安全行为的，由公安机关交通管理部门依照道路交通安全法律、法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d75aef215379_48 : Rule :=
  ⟨"违反本条例第十三条规定，影响道路交通安全行为的", "由公安机关交通管理部门依照道路交通安全法律、法规予以处罚", .impose⟩
theorem rule_d75aef215379_48 (e : Evidence) :
    inspectCase check_d75aef215379_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d75aef215379_48.situation = .yes ∧ e.responseScope check_d75aef215379_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d75aef215379_48.branch e = .yes ∧
    e.record check_d75aef215379_48.branch check_d75aef215379_48.response = .yes :=
  documented_iff check_d75aef215379_48 e
example : tests check_d75aef215379_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第五十三条（节选）　对于违反本条例规定的不文明行为，《中华人民共和国治安管理处罚法》等相关法律、法规已经有行政处罚规定的，由有关执法机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d75aef215379_53 : Rule :=
  ⟨"对于违反本条例规定的不文明行为，《中华人民共和国治安管理处罚法》等相关法律、法规已经有行政处罚规定的", "由有关执法机关依法处罚", .impose⟩
theorem rule_d75aef215379_53 (e : Evidence) :
    inspectCase check_d75aef215379_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d75aef215379_53.situation = .yes ∧ e.responseScope check_d75aef215379_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d75aef215379_53.branch e = .yes ∧
    e.record check_d75aef215379_53.branch check_d75aef215379_53.response = .yes :=
  documented_iff check_d75aef215379_53 e
example : tests check_d75aef215379_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第二十九条（节选）　本条例规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_3a76c6a7c110_29 : Rule :=
  ⟨"本条例规定的违法行为，根据国家和本省规定已实施综合行政执法管理的", "从其规定", .refer⟩
theorem rule_3a76c6a7c110_29 (e : Evidence) :
    inspectCase check_3a76c6a7c110_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a76c6a7c110_29.situation = .yes ∧ e.responseScope check_3a76c6a7c110_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a76c6a7c110_29.branch e = .yes ∧
    e.record check_3a76c6a7c110_29.branch check_3a76c6a7c110_29.response = .yes :=
  documented_iff check_3a76c6a7c110_29 e
example : tests check_3a76c6a7c110_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第三十三条（节选）　本条例规定的违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由市、县、自治县综合执法部门处理的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_a5a87b670d7f_33 : Rule :=
  ⟨"本条例规定的违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由市、县、自治县综合执法部门处理的", "从其规定", .refer⟩
theorem rule_a5a87b670d7f_33 (e : Evidence) :
    inspectCase check_a5a87b670d7f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5a87b670d7f_33.situation = .yes ∧ e.responseScope check_a5a87b670d7f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5a87b670d7f_33.branch e = .yes ∧
    e.record check_a5a87b670d7f_33.branch check_a5a87b670d7f_33.response = .yes :=
  documented_iff check_a5a87b670d7f_33 e
example : tests check_a5a87b670d7f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第十九条（节选）　违反本规定第十条第一款规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶，或者驾驶排放明显可视污染物的机动车上道路行驶的，由县级以上人民政府公安机关交通管理部门责令改正，处五百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_020c32d3a2f5_19 : Rule :=
  ⟨"违反本规定第十条第一款规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶，或者驾驶排放明显可视污染物的机动车上道路行驶的", "由县级以上人民政府公安机关交通管理部门责令改正，处五百元的罚款", .impose⟩
theorem rule_020c32d3a2f5_19 (e : Evidence) :
    inspectCase check_020c32d3a2f5_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_020c32d3a2f5_19.situation = .yes ∧ e.responseScope check_020c32d3a2f5_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_020c32d3a2f5_19.branch e = .yes ∧
    e.record check_020c32d3a2f5_19.branch check_020c32d3a2f5_19.response = .yes :=
  documented_iff check_020c32d3a2f5_19 e
example : tests check_020c32d3a2f5_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第三十三条（节选）　违反本规定第九条第一款第四项的，由县级以上人民政府农业主管部门依照《海南经济特区农药管理若干规定》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_112288aac7f6_33 : Rule :=
  ⟨"违反本规定第九条第一款第四项的", "由县级以上人民政府农业主管部门依照《海南经济特区农药管理若干规定》予以处罚", .impose⟩
theorem rule_112288aac7f6_33 (e : Evidence) :
    inspectCase check_112288aac7f6_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_112288aac7f6_33.situation = .yes ∧ e.responseScope check_112288aac7f6_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_112288aac7f6_33.branch e = .yes ∧
    e.record check_112288aac7f6_33.branch check_112288aac7f6_33.response = .yes :=
  documented_iff check_112288aac7f6_33 e
example : tests check_112288aac7f6_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第四十四条（节选）　违反本条例规定的行为，《中华人民共和国种子法》等法律、行政法规已设定处罚的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_b74b4ce88ee8_44 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国种子法》等法律、行政法规已设定处罚的", "从其规定", .refer⟩
theorem rule_b74b4ce88ee8_44 (e : Evidence) :
    inspectCase check_b74b4ce88ee8_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b74b4ce88ee8_44.situation = .yes ∧ e.responseScope check_b74b4ce88ee8_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b74b4ce88ee8_44.branch e = .yes ∧
    e.record check_b74b4ce88ee8_44.branch check_b74b4ce88ee8_44.response = .yes :=
  documented_iff check_b74b4ce88ee8_44 e
example : tests check_b74b4ce88ee8_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第二十八条（节选）　违反本规定第七条，应当将耕地划入永久基本农田保护区而不划入的，由上一级人民政府责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_64607af8c7d6_28 : Rule :=
  ⟨"违反本规定第七条，应当将耕地划入永久基本农田保护区而不划入的", "由上一级人民政府责令限期改正", .rectify⟩
theorem rule_64607af8c7d6_28 (e : Evidence) :
    inspectCase check_64607af8c7d6_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64607af8c7d6_28.situation = .yes ∧ e.responseScope check_64607af8c7d6_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64607af8c7d6_28.branch e = .yes ∧
    e.record check_64607af8c7d6_28.branch check_64607af8c7d6_28.response = .yes :=
  documented_iff check_64607af8c7d6_28 e
example : tests check_64607af8c7d6_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第三十六条（节选）　违反本条例规定，造成他人财产损失或者其他损害的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_9cae984094d0_36 : Rule :=
  ⟨"违反本条例规定，造成他人财产损失或者其他损害的", "依法承担民事责任", .liability⟩
theorem rule_9cae984094d0_36 (e : Evidence) :
    inspectCase check_9cae984094d0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9cae984094d0_36.situation = .yes ∧ e.responseScope check_9cae984094d0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9cae984094d0_36.branch e = .yes ∧
    e.record check_9cae984094d0_36.branch check_9cae984094d0_36.response = .yes :=
  documented_iff check_9cae984094d0_36 e
example : tests check_9cae984094d0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第七十八条（节选）　无采矿许可证采矿、采矿许可证期限届满继续采矿或者无法确认违法行为人的，自然资源主管部门除按照法律、行政法规给予行政处罚外，可以没收用于违法活动的机具、设备和运输工具。
明示条件分句·处罚条件及认定核对
-/
def check_06c0be1e6aae_78 : Rule :=
  ⟨"无采矿许可证采矿、采矿许可证期限届满继续采矿或者无法确认违法行为人的", "自然资源主管部门除按照法律、行政法规给予行政处罚外，可以没收用于违法活动的机具、设备和运输工具", .impose⟩
theorem rule_06c0be1e6aae_78 (e : Evidence) :
    inspectCase check_06c0be1e6aae_78 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06c0be1e6aae_78.situation = .yes ∧ e.responseScope check_06c0be1e6aae_78.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06c0be1e6aae_78.branch e = .yes ∧
    e.record check_06c0be1e6aae_78.branch check_06c0be1e6aae_78.response = .yes :=
  documented_iff check_06c0be1e6aae_78 e
example : tests check_06c0be1e6aae_78 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第四十五条（节选）　违反本条例第三十五条规定造成严重后果的，有关部门应当追究医疗单位负责人和直接责任人的责任，并做好各项善后工作。
明示条件分句·追责前提及认定核对
-/
def check_87004d71769d_45 : Rule :=
  ⟨"违反本条例第三十五条规定造成严重后果的", "有关部门应当追究医疗单位负责人和直接责任人的责任，并做好各项善后工作", .liability⟩
theorem rule_87004d71769d_45 (e : Evidence) :
    inspectCase check_87004d71769d_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87004d71769d_45.situation = .yes ∧ e.responseScope check_87004d71769d_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87004d71769d_45.branch e = .yes ∧
    e.record check_87004d71769d_45.branch check_87004d71769d_45.response = .yes :=
  documented_iff check_87004d71769d_45 e
example : tests check_87004d71769d_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第四十七条（节选）　弄虚作假骗取荣誉的，由同级社会治安综合治理委员会建议批准机关撤销其记功、晋级或者荣誉称号，并由有关部门对直接责任人、单位负责人给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_87004d71769d_47 : Rule :=
  ⟨"弄虚作假骗取荣誉的", "由同级社会治安综合治理委员会建议批准机关撤销其记功、晋级或者荣誉称号，并由有关部门对直接责任人、单位负责人给予行政处分", .discipline⟩
theorem rule_87004d71769d_47 (e : Evidence) :
    inspectCase check_87004d71769d_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87004d71769d_47.situation = .yes ∧ e.responseScope check_87004d71769d_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87004d71769d_47.branch e = .yes ∧
    e.record check_87004d71769d_47.branch check_87004d71769d_47.response = .yes :=
  documented_iff check_87004d71769d_47 e
example : tests check_87004d71769d_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第三十四条（节选）　公共机构违反本条例第二十二条第三款规定，未优先采购列入节能产品、设备政府采购目录中的产品、设备，或者采购国家明令淘汰的用能产品、设备的，由政府采购监督管理部门给予警告，可以并处采购金额百分之一的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_2eb23fab9946_34 : Rule :=
  ⟨"公共机构违反本条例第二十二条第三款规定，未优先采购列入节能产品、设备政府采购目录中的产品、设备，或者采购国家明令淘汰的用能产品、设备的", "由政府采购监督管理部门给予警告，可以并处采购金额百分之一的罚款", .impose⟩
theorem rule_2eb23fab9946_34 (e : Evidence) :
    inspectCase check_2eb23fab9946_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2eb23fab9946_34.situation = .yes ∧ e.responseScope check_2eb23fab9946_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2eb23fab9946_34.branch e = .yes ∧
    e.record check_2eb23fab9946_34.branch check_2eb23fab9946_34.response = .yes :=
  documented_iff check_2eb23fab9946_34 e
example : tests check_2eb23fab9946_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第四十条（节选）　检定、测试机构出具虚假检定数据或检定结论的，责令其改正，没收所收检定费，可并处所收检定费十倍的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_80853f44d315_40 : Rule :=
  ⟨"检定、测试机构出具虚假检定数据或检定结论的", "责令其改正，没收所收检定费，可并处所收检定费十倍的罚款", .impose⟩
theorem rule_80853f44d315_40 (e : Evidence) :
    inspectCase check_80853f44d315_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80853f44d315_40.situation = .yes ∧ e.responseScope check_80853f44d315_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80853f44d315_40.branch e = .yes ∧
    e.record check_80853f44d315_40.branch check_80853f44d315_40.response = .yes :=
  documented_iff check_80853f44d315_40 e
example : tests check_80853f44d315_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第二十七条（节选）　违反本规定第十九条规定的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_bdadb3aadfc6_27 : Rule :=
  ⟨"违反本规定第十九条规定的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_bdadb3aadfc6_27 (e : Evidence) :
    inspectCase check_bdadb3aadfc6_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bdadb3aadfc6_27.situation = .yes ∧ e.responseScope check_bdadb3aadfc6_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bdadb3aadfc6_27.branch e = .yes ∧
    e.record check_bdadb3aadfc6_27.branch check_bdadb3aadfc6_27.response = .yes :=
  documented_iff check_bdadb3aadfc6_27 e
example : tests check_bdadb3aadfc6_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
