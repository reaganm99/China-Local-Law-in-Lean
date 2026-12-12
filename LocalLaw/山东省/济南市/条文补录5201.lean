import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第三十九条（节选）　监察机关依照有关法律规定，对热线工作机构、承办单位和参与热线工作的公职人员依法履职、秉公用权、廉洁从政从业以及道德操守情况进行监督检查。
单类引用要求核对
-/
def check_55188a4fd589_39 : Rule :=
  ⟨"监察机关", "依照有关法律规定", .laws, none, "对热线工作机构、承办单位和参与热线工作的公职人员依法履职、秉公用权、廉洁从政从业以及道德操守情况进行监督检查"⟩
theorem rule_55188a4fd589_39 (e : Evidence) :
    review check_55188a4fd589_39 e = .conforms ↔ aligned check_55188a4fd589_39 e :=
  aligned_iff check_55188a4fd589_39 e
example : tests check_55188a4fd589_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第十三条（节选）　市、县(市、区)人民政府按照国家规定设立乡镇企业发展基金。
单类引用要求核对
-/
def check_e36ff1fd41be_13 : Rule :=
  ⟨"市、县(市、区)人民政府", "按照国家规定", .national, none, "设立乡镇企业发展基金"⟩
theorem rule_e36ff1fd41be_13 (e : Evidence) :
    review check_e36ff1fd41be_13 e = .conforms ↔ aligned check_e36ff1fd41be_13 e :=
  aligned_iff check_e36ff1fd41be_13 e
example : tests check_e36ff1fd41be_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十八条（节选）　企业开发新技术、新工艺、新产品发生的研究开发费用，按照国家相关规定享受企业所得税加计扣除优惠政策。
单类引用要求核对
-/
def check_0a7fa5f7b162_18 : Rule :=
  ⟨"企业开发新技术、新工艺、新产品发生的研究开发费用，", "按照国家相关规定", .national, none, "享受企业所得税加计扣除优惠政策"⟩
theorem rule_0a7fa5f7b162_18 (e : Evidence) :
    review check_0a7fa5f7b162_18 e = .conforms ↔ aligned check_0a7fa5f7b162_18 e :=
  aligned_iff check_0a7fa5f7b162_18 e
example : tests check_0a7fa5f7b162_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十九条（节选）　企业实施技术改造，引进国外设备、仪器的，按照国家相关规定享受进口设备税收优惠政策。
单类引用要求核对
-/
def check_0a7fa5f7b162_19 : Rule :=
  ⟨"企业实施技术改造，引进国外设备、仪器的，", "按照国家相关规定", .national, none, "享受进口设备税收优惠政策"⟩
theorem rule_0a7fa5f7b162_19 (e : Evidence) :
    review check_0a7fa5f7b162_19 e = .conforms ↔ aligned check_0a7fa5f7b162_19 e :=
  aligned_iff check_0a7fa5f7b162_19 e
example : tests check_0a7fa5f7b162_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十条（节选）　符合条件的企业技术转让所得，按照国家相关规定享受免征、减征企业所得税的优惠政策。
单类引用要求核对
-/
def check_0a7fa5f7b162_20 : Rule :=
  ⟨"符合条件的企业技术转让所得，", "按照国家相关规定", .national, none, "享受免征、减征企业所得税的优惠政策"⟩
theorem rule_0a7fa5f7b162_20 (e : Evidence) :
    review check_0a7fa5f7b162_20 e = .conforms ↔ aligned check_0a7fa5f7b162_20 e :=
  aligned_iff check_0a7fa5f7b162_20 e
example : tests check_0a7fa5f7b162_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第一条（节选）　为了加强和发展农村成人教育，提高农村劳动者素质，促进农村经济和社会发展，根据有关法律、法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_90ac9de26bfd_1 : Rule :=
  ⟨"为了加强和发展农村成人教育，提高农村劳动者素质，促进农村经济和社会发展，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_90ac9de26bfd_1 (e : Evidence) :
    review check_90ac9de26bfd_1 e = .conforms ↔ aligned check_90ac9de26bfd_1 e :=
  aligned_iff check_90ac9de26bfd_1 e
example : tests check_90ac9de26bfd_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第二十八条（节选）　历史文化名城、名镇、名村和历史文化街区、传统风貌区的布局、环境、历史风貌等，因保护不力遭到严重破坏的，按照国家和省有关规定采取补救措施进行整改。
两类引用要求核对
-/
def check_bf198918c95b_28 : Rule :=
  ⟨"历史文化名城、名镇、名村和历史文化街区、传统风貌区的布局、环境、历史风貌等，因保护不力遭到严重破坏的，", "按照国家和省有关规定", .national, (some .provincial), "采取补救措施进行整改"⟩
theorem rule_bf198918c95b_28 (e : Evidence) :
    review check_bf198918c95b_28 e = .conforms ↔ aligned check_bf198918c95b_28 e :=
  aligned_iff check_bf198918c95b_28 e
example : tests check_bf198918c95b_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第一条（节选）　为了加强地名管理，适应城市建设、社会发展和人民生活的需要，根据法律、法规的有关规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_d29f06259dff_1 : Rule :=
  ⟨"为了加强地名管理，适应城市建设、社会发展和人民生活的需要，", "根据法律、法规的有关规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_d29f06259dff_1 (e : Evidence) :
    review check_d29f06259dff_1 e = .conforms ↔ aligned check_d29f06259dff_1 e :=
  aligned_iff check_d29f06259dff_1 e
example : tests check_d29f06259dff_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第一条（节选）　为加强城市中小学校校舍、场地的规划、建设和管理，更好地发展教育事业，根据法律、法规的有关规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_321077a1d650_1 : Rule :=
  ⟨"为加强城市中小学校校舍、场地的规划、建设和管理，更好地发展教育事业，", "根据法律、法规的有关规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_321077a1d650_1 (e : Evidence) :
    review check_321077a1d650_1 e = .conforms ↔ aligned check_321077a1d650_1 e :=
  aligned_iff check_321077a1d650_1 e
example : tests check_321077a1d650_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十一条（节选）　鼓励城市更新项目用地优化设计、分层布局，可以依照法律规定对国有建设用地使用权按照地表、地上、地下分别设立、供应、登记。
单类引用要求核对
-/
def check_ee104240cedd_31 : Rule :=
  ⟨"鼓励城市更新项目用地优化设计、分层布局，可以", "依照法律规定", .laws, none, "对国有建设用地使用权按照地表、地上、地下分别设立、供应、登记"⟩
theorem rule_ee104240cedd_31 (e : Evidence) :
    review check_ee104240cedd_31 e = .conforms ↔ aligned check_ee104240cedd_31 e :=
  aligned_iff check_ee104240cedd_31 e
example : tests check_ee104240cedd_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第十二条（节选）　本市红十字会接受用于救助和公益事业的捐赠物资，按照国家有关规定享受优惠待遇。
单类引用要求核对
-/
def check_f609506ae778_12 : Rule :=
  ⟨"本市红十字会接受用于救助和公益事业的捐赠物资，", "按照国家有关规定", .national, none, "享受优惠待遇"⟩
theorem rule_f609506ae778_12 (e : Evidence) :
    review check_f609506ae778_12 e = .conforms ↔ aligned check_f609506ae778_12 e :=
  aligned_iff check_f609506ae778_12 e
example : tests check_f609506ae778_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十八条（节选）　建设单位应当按照国家有关规定及时收集、整理工程项目各环节的文件资料，自文物保护工程竣工验收之日起六个月内，向原批准机关和市文物行政主管部门移交文物保护工程竣工验收资料。
单类引用要求核对
-/
def check_6c4074b13540_18 : Rule :=
  ⟨"建设单位应当", "按照国家有关规定", .national, none, "及时收集、整理工程项目各环节的文件资料，自文物保护工程竣工验收之日起六个月内，向原批准机关和市文物行政主管部门移交文物保护工程竣工验收资料"⟩
theorem rule_6c4074b13540_18 (e : Evidence) :
    review check_6c4074b13540_18 e = .conforms ↔ aligned check_6c4074b13540_18 e :=
  aligned_iff check_6c4074b13540_18 e
example : tests check_6c4074b13540_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第九条（节选）　进行勘查、开采矿藏和各项建设工程占用或者征用林地的，应当按照有关法律、法规的规定报经林业主管部门审核同意后，方可办理建设用地审批手续。
两类引用要求核对
-/
def check_600cb1eb0c98_9 : Rule :=
  ⟨"进行勘查、开采矿藏和各项建设工程占用或者征用林地的，应当", "按照有关法律、法规的规定", .laws, (some .regulations), "报经林业主管部门审核同意后，方可办理建设用地审批手续"⟩
theorem rule_600cb1eb0c98_9 (e : Evidence) :
    review check_600cb1eb0c98_9 e = .conforms ↔ aligned check_600cb1eb0c98_9 e :=
  aligned_iff check_600cb1eb0c98_9 e
example : tests check_600cb1eb0c98_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十四条（节选）　公用工程、城市绿化工程和其他工程在建设中与电力设施相遇的，或者电力设施在建设中与公用工程、城市绿化工程和其他工程相遇的，双方应当按照国家有关规定协商，就迁移、跨越、安全防护措施和补偿等达成协议后施工。
单类引用要求核对
-/
def check_65a54c721f6f_14 : Rule :=
  ⟨"公用工程、城市绿化工程和其他工程在建设中与电力设施相遇的，或者电力设施在建设中与公用工程、城市绿化工程和其他工程相遇的，双方应当", "按照国家有关规定", .national, none, "协商，就迁移、跨越、安全防护措施和补偿等达成协议后施工"⟩
theorem rule_65a54c721f6f_14 (e : Evidence) :
    review check_65a54c721f6f_14 e = .conforms ↔ aligned check_65a54c721f6f_14 e :=
  aligned_iff check_65a54c721f6f_14 e
example : tests check_65a54c721f6f_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第三十八条（节选）　电力设施保护范围和保护区按照国家和省有关规定进行保护。
两类引用要求核对
-/
def check_65a54c721f6f_38 : Rule :=
  ⟨"电力设施保护范围和保护区", "按照国家和省有关规定", .national, (some .provincial), "进行保护"⟩
theorem rule_65a54c721f6f_38 (e : Evidence) :
    review check_65a54c721f6f_38 e = .conforms ↔ aligned check_65a54c721f6f_38 e :=
  aligned_iff check_65a54c721f6f_38 e
example : tests check_65a54c721f6f_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第四十六条（节选）　电网调度管理按照国家有关规定执行。
单类引用要求核对
-/
def check_65a54c721f6f_46 : Rule :=
  ⟨"电网调度管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_65a54c721f6f_46 (e : Evidence) :
    review check_65a54c721f6f_46 e = .conforms ↔ aligned check_65a54c721f6f_46 e :=
  aligned_iff check_65a54c721f6f_46 e
example : tests check_65a54c721f6f_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第七条（节选）　高新技术企业的认定按照国家有关规定办理。
单类引用要求核对
-/
def check_a73b39daba73_7 : Rule :=
  ⟨"高新技术企业的认定", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_a73b39daba73_7 (e : Evidence) :
    review check_a73b39daba73_7 e = .conforms ↔ aligned check_a73b39daba73_7 e :=
  aligned_iff check_a73b39daba73_7 e
example : tests check_a73b39daba73_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十五条（节选）　剽窃、篡改、假冒或者以其它方式侵害他人著作权、专利权、发现权、发明权和其它科学技术成果权的，非法窃取技术秘密的，依照有关法律的规定处理。
单类引用要求核对
-/
def check_a73b39daba73_35 : Rule :=
  ⟨"剽窃、篡改、假冒或者以其它方式侵害他人著作权、专利权、发现权、发明权和其它科学技术成果权的，非法窃取技术秘密的，", "依照有关法律的规定", .laws, none, "处理"⟩
theorem rule_a73b39daba73_35 (e : Evidence) :
    review check_a73b39daba73_35 e = .conforms ↔ aligned check_a73b39daba73_35 e :=
  aligned_iff check_a73b39daba73_35 e
example : tests check_a73b39daba73_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第二十三条（节选）　职业技能鉴定试题，必须从国家题库中提取，题库中没有的行业和工种的试题，由市劳动行政部门按照国家和省的有关规定提供。
两类引用要求核对
-/
def check_55e8a2cee520_23 : Rule :=
  ⟨"职业技能鉴定试题，必须从国家题库中提取，题库中没有的行业和工种的试题，由市劳动行政部门", "按照国家和省的有关规定", .national, (some .provincial), "提供"⟩
theorem rule_55e8a2cee520_23 (e : Evidence) :
    review check_55e8a2cee520_23 e = .conforms ↔ aligned check_55e8a2cee520_23 e :=
  aligned_iff check_55e8a2cee520_23 e
example : tests check_55e8a2cee520_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
