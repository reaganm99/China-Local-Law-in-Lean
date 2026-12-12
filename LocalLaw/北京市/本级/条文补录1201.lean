import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第十一条（节选）　对北京中轴线保护工作作出突出贡献的单位和个人，市人民政府和保护对象所在地的区人民政府应当按照国家和本市规定予以表彰或者奖励。
依指定依据办理
-/
def check_b7cac74d8305_11 : Rule := ⟨.basis, "对北京中轴线保护工作作出突出贡献的单位和个人，市人民政府和保护对象所在地的区人民政府", "按照国家和本市规定", "予以表彰或者奖励"⟩
theorem rule_b7cac74d8305_11 (e : Evidence) :
    review check_b7cac74d8305_11 e = .complete ↔ fulfilled check_b7cac74d8305_11 e :=
  complete_iff check_b7cac74d8305_11 e
example : tests check_b7cac74d8305_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十八条（节选）　不动产登记机构应当及时将历史建筑产权登记信息通报历史建筑所在地的区人民政府。
及时办理
-/
def check_dfbd274d6aa0_38 : Rule := ⟨.time, "不动产登记机构", "及时", "将历史建筑产权登记信息通报历史建筑所在地的区人民政府"⟩
theorem rule_dfbd274d6aa0_38 (e : Evidence) :
    review check_dfbd274d6aa0_38 e = .complete ↔ fulfilled check_dfbd274d6aa0_38 e :=
  complete_iff check_dfbd274d6aa0_38 e
example : tests check_dfbd274d6aa0_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五十六条（节选）　市住房和城乡建设主管部门应当会同市人力资源和社会保障、农业农村等主管部门组织开展传统工匠专业培训和职业技能认定，
会同办理
-/
def check_dfbd274d6aa0_56 : Rule := ⟨.joint, "市住房和城乡建设主管部门", "会同市人力资源和社会保障、农业农村等主管部门", "组织开展传统工匠专业培训和职业技能认定"⟩
theorem rule_dfbd274d6aa0_56 (e : Evidence) :
    review check_dfbd274d6aa0_56 e = .complete ↔ fulfilled check_dfbd274d6aa0_56 e :=
  complete_iff check_dfbd274d6aa0_56 e
example : tests check_dfbd274d6aa0_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十三条（节选）　市统计、科学技术部门应当会同有关部门加强国际科技创新中心建设的统计监测，
会同办理
-/
def check_a06ed38236a5_63 : Rule := ⟨.joint, "市统计、科学技术部门", "会同有关部门", "加强国际科技创新中心建设的统计监测"⟩
theorem rule_a06ed38236a5_63 (e : Evidence) :
    review check_a06ed38236a5_63 e = .complete ↔ fulfilled check_a06ed38236a5_63 e :=
  complete_iff check_a06ed38236a5_63 e
example : tests check_a06ed38236a5_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第十六条（节选）　事故发生后，学校应当立即救护受伤害学生，
立即办理
-/
def check_d83eea7a6cd1_16 : Rule := ⟨.time, "事故发生后，学校", "立即", "救护受伤害学生"⟩
theorem rule_d83eea7a6cd1_16 (e : Evidence) :
    review check_d83eea7a6cd1_16 e = .complete ↔ fulfilled check_d83eea7a6cd1_16 e :=
  complete_iff check_d83eea7a6cd1_16 e
example : tests check_d83eea7a6cd1_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二十八条（节选）　提名人应当如实介绍所提名的候选人的情况。
如实提供
-/
def check_e99c62bae113_28 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_e99c62bae113_28 (e : Evidence) :
    review check_e99c62bae113_28 e = .complete ↔ fulfilled check_e99c62bae113_28 e :=
  complete_iff check_e99c62bae113_28 e
example : tests check_e99c62bae113_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十六条（节选）　乡、民族乡、镇人民代表大会代表，如果被逮捕、受刑事审判、或者被采取法律规定的其他限制人身自由的措施，执行机关应当立即报告乡、民族乡、镇的人民代表大会。
立即办理
-/
def check_e99c62bae113_46 : Rule := ⟨.time, "乡、民族乡、镇人民代表大会代表，如果被逮捕、受刑事审判、或者被采取法律规定的其他限制人身自由的措施，执行机关", "立即", "报告乡、民族乡、镇的人民代表大会"⟩
theorem rule_e99c62bae113_46 (e : Evidence) :
    review check_e99c62bae113_46 e = .complete ↔ fulfilled check_e99c62bae113_46 e :=
  complete_iff check_e99c62bae113_46 e
example : tests check_e99c62bae113_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十七条（节选）　乡、民族乡、镇人民代表大会代表应当按时出席本级人民代表大会会议。
按时办理
-/
def check_e99c62bae113_47 : Rule := ⟨.time, "乡、民族乡、镇人民代表大会代表", "按时", "出席本级人民代表大会会议"⟩
theorem rule_e99c62bae113_47 (e : Evidence) :
    review check_e99c62bae113_47 e = .complete ↔ fulfilled check_e99c62bae113_47 e :=
  complete_iff check_e99c62bae113_47 e
example : tests check_e99c62bae113_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第五十条（节选）　乡、民族乡、镇人民政府应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_e99c62bae113_50 : Rule := ⟨.time, "乡、民族乡、镇人民政府", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_e99c62bae113_50 (e : Evidence) :
    review check_e99c62bae113_50 e = .complete ↔ fulfilled check_e99c62bae113_50 e :=
  complete_iff check_e99c62bae113_50 e
example : tests check_e99c62bae113_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十条（节选）　市农业农村、园林绿化部门应当会同有关部门完善粮食、生猪、鸡蛋、牛奶、蔬菜、果品等生产政策措施，
会同办理
-/
def check_9233738b5baf_20 : Rule := ⟨.joint, "市农业农村、园林绿化部门", "会同有关部门", "完善粮食、生猪、鸡蛋、牛奶、蔬菜、果品等生产政策措施"⟩
theorem rule_9233738b5baf_20 (e : Evidence) :
    review check_9233738b5baf_20 e = .complete ↔ fulfilled check_9233738b5baf_20 e :=
  complete_iff check_9233738b5baf_20 e
example : tests check_9233738b5baf_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第十五条（节选）　市人民代表大会及其常务委员会、市人民政府及其所属部门、市监察委员会、市高级人民法院、市人民检察院和本市其他机关、组织，应当及时向市人民代表大会代表通报工作情况，
及时办理
-/
def check_c744bcdb48a6_15 : Rule := ⟨.time, "市人民代表大会及其常务委员会、市人民政府及其所属部门、市监察委员会、市高级人民法院、市人民检察院和本市其他机关、组织，", "及时", "向市人民代表大会代表通报工作情况"⟩
theorem rule_c744bcdb48a6_15 (e : Evidence) :
    review check_c744bcdb48a6_15 e = .complete ↔ fulfilled check_c744bcdb48a6_15 e :=
  complete_iff check_c744bcdb48a6_15 e
example : tests check_c744bcdb48a6_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第十二条（节选）　视察结束后，市人大常委会有关工作机构应当及时汇总代表提出的意见和建议，
及时办理
-/
def check_18a44c7ae0a5_12 : Rule := ⟨.time, "视察结束后，市人大常委会有关工作机构", "及时", "汇总代表提出的意见和建议"⟩
theorem rule_18a44c7ae0a5_12 (e : Evidence) :
    review check_18a44c7ae0a5_12 e = .complete ↔ fulfilled check_18a44c7ae0a5_12 e :=
  complete_iff check_18a44c7ae0a5_12 e
example : tests check_18a44c7ae0a5_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第十七条（节选）　市人大常委会讨论、决定重大事项作出的决议、决定或者提出的审议意见，应当及时在市人大常委会公报、市人大常委会网站和《北京日报》等媒体上予以公布。
及时办理
-/
def check_e3ac9ceea7c0_17 : Rule := ⟨.time, "市人大常委会讨论、决定重大事项作出的决议、决定或者提出的审议意见，", "及时", "在市人大常委会公报、市人大常委会网站和《北京日报》等媒体上予以公布"⟩
theorem rule_e3ac9ceea7c0_17 (e : Evidence) :
    review check_e3ac9ceea7c0_17 e = .complete ↔ fulfilled check_e3ac9ceea7c0_17 e :=
  complete_iff check_e3ac9ceea7c0_17 e
example : tests check_e3ac9ceea7c0_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十一条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_69b9fa6a7fff_11 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_69b9fa6a7fff_11 (e : Evidence) :
    review check_69b9fa6a7fff_11 e = .complete ↔ fulfilled check_69b9fa6a7fff_11 e :=
  complete_iff check_69b9fa6a7fff_11 e
example : tests check_69b9fa6a7fff_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十六条（节选）　专题询问中提出的意见送有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_69b9fa6a7fff_36 : Rule := ⟨.time, "专题询问中提出的意见送有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_69b9fa6a7fff_36 (e : Evidence) :
    review check_69b9fa6a7fff_36 e = .complete ↔ fulfilled check_69b9fa6a7fff_36 e :=
  complete_iff check_69b9fa6a7fff_36 e
example : tests check_69b9fa6a7fff_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五十六条（节选）　常务委员会通过的其他属于备案范围的文件，应当按照有关规定报送备案。
依指定依据办理
-/
def check_69b9fa6a7fff_56 : Rule := ⟨.basis, "常务委员会通过的其他属于备案范围的文件，", "按照有关规定", "报送备案"⟩
theorem rule_69b9fa6a7fff_56 (e : Evidence) :
    review check_69b9fa6a7fff_56 e = .complete ↔ fulfilled check_69b9fa6a7fff_56 e :=
  complete_iff check_69b9fa6a7fff_56 e
example : tests check_69b9fa6a7fff_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三条（节选）　常务委员会在开展财政经济工作监督中发现的重大问题、重要情况，应当及时向中共北京市委请示或者报告。
及时办理
-/
def check_c1a93b6a9d2c_3 : Rule := ⟨.time, "常务委员会在开展财政经济工作监督中发现的重大问题、重要情况，", "及时", "向中共北京市委请示或者报告"⟩
theorem rule_c1a93b6a9d2c_3 (e : Evidence) :
    review check_c1a93b6a9d2c_3 e = .complete ↔ fulfilled check_c1a93b6a9d2c_3 e :=
  complete_iff check_c1a93b6a9d2c_3 e
example : tests check_c1a93b6a9d2c_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第五十条（节选）　市人民政府编制的市级决算草案应当如实反映预算执行的结果，
如实提供
-/
def check_c1a93b6a9d2c_50 : Rule := ⟨.truthful, "市人民政府编制的市级决算草案", "如实", "反映预算执行的结果"⟩
theorem rule_c1a93b6a9d2c_50 (e : Evidence) :
    review check_c1a93b6a9d2c_50 e = .complete ↔ fulfilled check_c1a93b6a9d2c_50 e :=
  complete_iff check_c1a93b6a9d2c_50 e
example : tests check_c1a93b6a9d2c_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十五条（节选）　市人民代表大会公告以及市人民代表大会通过的决议、决定和批准的报告，应当及时在市人民代表大会常务委员会公报和市人民代表大会常务委员会网站上刊载。
及时办理
-/
def check_0c0e9e376f6f_25 : Rule := ⟨.time, "市人民代表大会公告以及市人民代表大会通过的决议、决定和批准的报告，", "及时", "在市人民代表大会常务委员会公报和市人民代表大会常务委员会网站上刊载"⟩
theorem rule_0c0e9e376f6f_25 (e : Evidence) :
    review check_0c0e9e376f6f_25 e = .complete ↔ fulfilled check_0c0e9e376f6f_25 e :=
  complete_iff check_0c0e9e376f6f_25 e
example : tests check_0c0e9e376f6f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第七条（节选）　市、区人民政府应当每年向同级人民代表大会常务委员会报告优化营商环境工作，
逐年办理
-/
def check_00d0640f5c72_7 : Rule := ⟨.period, "市、区人民政府", "每年", "向同级人民代表大会常务委员会报告优化营商环境工作"⟩
theorem rule_00d0640f5c72_7 (e : Evidence) :
    review check_00d0640f5c72_7 e = .complete ↔ fulfilled check_00d0640f5c72_7 e :=
  complete_iff check_00d0640f5c72_7 e
example : tests check_00d0640f5c72_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二十七条（节选）　经营主体以应收账款申请担保融资，向国家机关、事业单位和企业等应付款方提出确权请求的，应付款方应当及时确认债权债务关系。
及时办理
-/
def check_00d0640f5c72_27 : Rule := ⟨.time, "经营主体以应收账款申请担保融资，向国家机关、事业单位和企业等应付款方提出确权请求的，应付款方", "及时", "确认债权债务关系"⟩
theorem rule_00d0640f5c72_27 (e : Evidence) :
    review check_00d0640f5c72_27 e = .complete ↔ fulfilled check_00d0640f5c72_27 e :=
  complete_iff check_00d0640f5c72_27 e
example : tests check_00d0640f5c72_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第八十三条（节选）　人民法院应当向社会公开破产管理人、破产程序进展、破产裁判文书等信息。
社会公开
-/
def check_00d0640f5c72_83 : Rule := ⟨.publicNotice, "人民法院", "向社会", "公开破产管理人、破产程序进展、破产裁判文书等信息"⟩
theorem rule_00d0640f5c72_83 (e : Evidence) :
    review check_00d0640f5c72_83 e = .complete ↔ fulfilled check_00d0640f5c72_83 e :=
  complete_iff check_00d0640f5c72_83 e
example : tests check_00d0640f5c72_83 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第十八条（节选）　临时占用公共体育设施的活动场地开展非体育性活动，占用期满后，占用单位应当及时恢复活动场地的原有功能。
及时办理
-/
def check_4ef847ad2add_18 : Rule := ⟨.time, "临时占用公共体育设施的活动场地开展非体育性活动，占用期满后，占用单位", "及时", "恢复活动场地的原有功能"⟩
theorem rule_4ef847ad2add_18 (e : Evidence) :
    review check_4ef847ad2add_18 e = .complete ↔ fulfilled check_4ef847ad2add_18 e :=
  complete_iff check_4ef847ad2add_18 e
example : tests check_4ef847ad2add_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十七条（节选）　发生自然灾害、公共卫生等突发事件或者其他重大事件，造成中小企业损失影响生存时，市、区人民政府及其有关部门应当及时采取税费减免、研发补助、房租减免补贴、就业保障、融资支持或者政府采购等措施并实施。
及时办理
-/
def check_6c2c6488da41_47 : Rule := ⟨.time, "发生自然灾害、公共卫生等突发事件或者其他重大事件，造成中小企业损失影响生存时，市、区人民政府及其有关部门", "及时", "采取税费减免、研发补助、房租减免补贴、就业保障、融资支持或者政府采购等措施并实施"⟩
theorem rule_6c2c6488da41_47 (e : Evidence) :
    review check_6c2c6488da41_47 e = .complete ↔ fulfilled check_6c2c6488da41_47 e :=
  complete_iff check_6c2c6488da41_47 e
example : tests check_6c2c6488da41_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十九条（节选）　市、区人民政府应当每年将中小企业发展情况、扶持中小企业发展政策实施情况、支持中小企业发展的资金使用情况等向同级人大常委会书面报告。
逐年办理
-/
def check_6c2c6488da41_49 : Rule := ⟨.period, "市、区人民政府", "每年", "将中小企业发展情况、扶持中小企业发展政策实施情况、支持中小企业发展的资金使用情况等向同级人大常委会书面报告"⟩
theorem rule_6c2c6488da41_49 (e : Evidence) :
    review check_6c2c6488da41_49 e = .complete ↔ fulfilled check_6c2c6488da41_49 e :=
  complete_iff check_6c2c6488da41_49 e
example : tests check_6c2c6488da41_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第二十五条（节选）　私营企业和个体工商户用于生产经营活动的房屋，因公共利益的需要被征收、征用的，征收、征用人应当按照国家和本市的有关规定给予公平、合理的补偿。
依指定依据办理
-/
def check_30c186e41709_25 : Rule := ⟨.basis, "私营企业和个体工商户用于生产经营活动的房屋，因公共利益的需要被征收、征用的，征收、征用人", "按照国家和本市的有关规定", "给予公平、合理的补偿"⟩
theorem rule_30c186e41709_25 (e : Evidence) :
    review check_30c186e41709_25 e = .complete ↔ fulfilled check_30c186e41709_25 e :=
  complete_iff check_30c186e41709_25 e
example : tests check_30c186e41709_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第三十一条（节选）　对从事特种作业的职工，必须按照国家规定进行培训，
依指定依据办理
-/
def check_30c186e41709_31 : Rule := ⟨.basis, "对从事特种作业的职工，", "按照国家规定", "进行培训"⟩
theorem rule_30c186e41709_31 (e : Evidence) :
    review check_30c186e41709_31 e = .complete ↔ fulfilled check_30c186e41709_31 e :=
  complete_iff check_30c186e41709_31 e
example : tests check_30c186e41709_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十九条（节选）　本市设立的研发机构、高等院校应当按照国家和本市规定向其主管部门提交科技成果转化情况年度报告，
依指定依据办理
-/
def check_832c2986d018_29 : Rule := ⟨.basis, "本市设立的研发机构、高等院校", "按照国家和本市规定", "向其主管部门提交科技成果转化情况年度报告"⟩
theorem rule_832c2986d018_29 (e : Evidence) :
    review check_832c2986d018_29 e = .complete ↔ fulfilled check_832c2986d018_29 e :=
  complete_iff check_832c2986d018_29 e
example : tests check_832c2986d018_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三十四条（节选）　市人力资源社会保障部门应当会同市科学技术、教育等部门建立有利于促进科技成果转化的专业技术职称评审体系，
会同办理
-/
def check_832c2986d018_34 : Rule := ⟨.joint, "市人力资源社会保障部门", "会同市科学技术、教育等部门", "建立有利于促进科技成果转化的专业技术职称评审体系"⟩
theorem rule_832c2986d018_34 (e : Evidence) :
    review check_832c2986d018_34 e = .complete ↔ fulfilled check_832c2986d018_34 e :=
  complete_iff check_832c2986d018_34 e
example : tests check_832c2986d018_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第十一条（节选）　上级机关、单位或者业务主管部门发现下级机关、单位定密不当的，应当及时通知其纠正，
及时办理
-/
def check_b82d056c48b1_11 : Rule := ⟨.time, "上级机关、单位或者业务主管部门发现下级机关、单位定密不当的，", "及时", "通知其纠正"⟩
theorem rule_b82d056c48b1_11 (e : Evidence) :
    review check_b82d056c48b1_11 e = .complete ↔ fulfilled check_b82d056c48b1_11 e :=
  complete_iff check_b82d056c48b1_11 e
example : tests check_b82d056c48b1_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十二条（节选）　涉密人员发现针对本人的利诱、胁迫、渗透、策反以及其他可能危害国家秘密安全的情形，应当及时报告有关机关、单位；
及时办理
-/
def check_b82d056c48b1_22 : Rule := ⟨.time, "涉密人员发现针对本人的利诱、胁迫、渗透、策反以及其他可能危害国家秘密安全的情形，", "及时", "报告有关机关、单位"⟩
theorem rule_b82d056c48b1_22 (e : Evidence) :
    review check_b82d056c48b1_22 e = .complete ↔ fulfilled check_b82d056c48b1_22 e :=
  complete_iff check_b82d056c48b1_22 e
example : tests check_b82d056c48b1_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十八条（节选）　机关、单位应当及时将上一财政年度实施的涉密政府采购项目、供应商、保密管理等相关情况，
及时办理
-/
def check_b82d056c48b1_28 : Rule := ⟨.time, "机关、单位", "及时", "将上一财政年度实施的涉密政府采购项目、供应商、保密管理等相关情况"⟩
theorem rule_b82d056c48b1_28 (e : Evidence) :
    review check_b82d056c48b1_28 e = .complete ↔ fulfilled check_b82d056c48b1_28 e :=
  complete_iff check_b82d056c48b1_28 e
example : tests check_b82d056c48b1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第四十条（节选）　保密行政管理部门应当会同有关主管部门对机关、单位工作秘密管理工作进行指导、监督和检查。
会同办理
-/
def check_b82d056c48b1_40 : Rule := ⟨.joint, "保密行政管理部门", "会同有关主管部门", "对机关、单位工作秘密管理工作进行指导、监督和检查"⟩
theorem rule_b82d056c48b1_40 (e : Evidence) :
    review check_b82d056c48b1_40 e = .complete ↔ fulfilled check_b82d056c48b1_40 e :=
  complete_iff check_b82d056c48b1_40 e
example : tests check_b82d056c48b1_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三十四条（节选）　情况重大、紧急的，应当及时提出建议，
及时办理
-/
def check_dc11849470fc_34 : Rule := ⟨.time, "情况重大、紧急的，", "及时", "提出建议"⟩
theorem rule_dc11849470fc_34 (e : Evidence) :
    review check_dc11849470fc_34 e = .complete ↔ fulfilled check_dc11849470fc_34 e :=
  complete_iff check_dc11849470fc_34 e
example : tests check_dc11849470fc_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第二十七条（节选）　文化和旅游、广播电视、新闻出版、电影、文物、体育、科技等部门应当及时向公共数字文化服务平台提供相关数据资料。
及时办理
-/
def check_70b7445c1a91_27 : Rule := ⟨.time, "文化和旅游、广播电视、新闻出版、电影、文物、体育、科技等部门", "及时", "向公共数字文化服务平台提供相关数据资料"⟩
theorem rule_70b7445c1a91_27 (e : Evidence) :
    review check_70b7445c1a91_27 e = .complete ↔ fulfilled check_70b7445c1a91_27 e :=
  complete_iff check_70b7445c1a91_27 e
example : tests check_70b7445c1a91_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第四十一条（节选）　公园内的各类设备、设施应当定期维护检查，
周期办理
-/
def check_ddf273c16e37_41 : Rule := ⟨.period, "公园内的各类设备、设施", "定期", "维护检查"⟩
theorem rule_ddf273c16e37_41 (e : Evidence) :
    review check_ddf273c16e37_41 e = .complete ↔ fulfilled check_ddf273c16e37_41 e :=
  complete_iff check_ddf273c16e37_41 e
example : tests check_ddf273c16e37_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第十八条（节选）　犬伤害他人的，养犬人应当立即将被伤者送至医疗机构诊治，
立即办理
-/
def check_c6ae6edc5ea8_18 : Rule := ⟨.time, "犬伤害他人的，养犬人", "立即", "将被伤者送至医疗机构诊治"⟩
theorem rule_c6ae6edc5ea8_18 (e : Evidence) :
    review check_c6ae6edc5ea8_18 e = .complete ↔ fulfilled check_c6ae6edc5ea8_18 e :=
  complete_iff check_c6ae6edc5ea8_18 e
example : tests check_c6ae6edc5ea8_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第三十五条（节选）　市民政部门应当会同市发展改革等部门建立养老机构养老服务收费监测机制，
会同办理
-/
def check_a5d1e412c3da_35 : Rule := ⟨.joint, "市民政部门", "会同市发展改革等部门", "建立养老机构养老服务收费监测机制"⟩
theorem rule_a5d1e412c3da_35 (e : Evidence) :
    review check_a5d1e412c3da_35 e = .complete ↔ fulfilled check_a5d1e412c3da_35 e :=
  complete_iff check_a5d1e412c3da_35 e
example : tests check_a5d1e412c3da_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第三十七条（节选）　市和区农业机械化主管部门应当定期对危及人身财产安全的农业机械进行免费实地安全检验。
周期办理
-/
def check_7a1870422274_37 : Rule := ⟨.period, "市和区农业机械化主管部门", "定期", "对危及人身财产安全的农业机械进行免费实地安全检验"⟩
theorem rule_7a1870422274_37 (e : Evidence) :
    review check_7a1870422274_37 e = .complete ↔ fulfilled check_7a1870422274_37 e :=
  complete_iff check_7a1870422274_37 e
example : tests check_7a1870422274_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十五条（节选）　会计人员必须及时准确地核算收入、支出和结存，
及时办理
-/
def check_e89f1cef2b5d_25 : Rule := ⟨.time, "会计人员", "及时", "准确地核算收入、支出和结存"⟩
theorem rule_e89f1cef2b5d_25 (e : Evidence) :
    review check_e89f1cef2b5d_25 e = .complete ↔ fulfilled check_e89f1cef2b5d_25 e :=
  complete_iff check_e89f1cef2b5d_25 e
example : tests check_e89f1cef2b5d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六十四条（节选）　法规通过后，法规文本以及发布的公告、草案说明、审议结果的报告等，应当及时在市人民代表大会常务委员会公报、市人民代表大会常务委员会网站和《北京日报》等媒体上刊登。
及时办理
-/
def check_8d2ac0144783_64 : Rule := ⟨.time, "法规通过后，法规文本以及发布的公告、草案说明、审议结果的报告等，", "及时", "在市人民代表大会常务委员会公报、市人民代表大会常务委员会网站和《北京日报》等媒体上刊登"⟩
theorem rule_8d2ac0144783_64 (e : Evidence) :
    review check_8d2ac0144783_64 e = .complete ↔ fulfilled check_8d2ac0144783_64 e :=
  complete_iff check_8d2ac0144783_64 e
example : tests check_8d2ac0144783_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十二条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_ca5e1d356da0_12 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_ca5e1d356da0_12 (e : Evidence) :
    review check_ca5e1d356da0_12 e = .complete ↔ fulfilled check_ca5e1d356da0_12 e :=
  complete_iff check_ca5e1d356da0_12 e
example : tests check_ca5e1d356da0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第六十七条（节选）　选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_ca5e1d356da0_67 : Rule := ⟨.time, "选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_ca5e1d356da0_67 (e : Evidence) :
    review check_ca5e1d356da0_67 e = .complete ↔ fulfilled check_ca5e1d356da0_67 e :=
  complete_iff check_ca5e1d356da0_67 e
example : tests check_ca5e1d356da0_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第二十二条（节选）　医务人员所在科室应当立即启动应急处置预案，
立即办理
-/
def check_407049c81aa3_22 : Rule := ⟨.time, "医务人员所在科室", "立即", "启动应急处置预案"⟩
theorem rule_407049c81aa3_22 (e : Evidence) :
    review check_407049c81aa3_22 e = .complete ↔ fulfilled check_407049c81aa3_22 e :=
  complete_iff check_407049c81aa3_22 e
example : tests check_407049c81aa3_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第十八条（节选）　经营者出现停业、注销等情形导致预付卡无法兑付或者经营场所变更的，应当及时通过电话、短信或者微信等方式告知消费者，
及时办理
-/
def check_490acade2619_18 : Rule := ⟨.time, "经营者出现停业、注销等情形导致预付卡无法兑付或者经营场所变更的，", "及时", "通过电话、短信或者微信等方式告知消费者"⟩
theorem rule_490acade2619_18 (e : Evidence) :
    review check_490acade2619_18 e = .complete ↔ fulfilled check_490acade2619_18 e :=
  complete_iff check_490acade2619_18 e
example : tests check_490acade2619_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第八条（节选）　乡镇人民政府、街道办事处发现有危险废物污染环境情形的，应当及时报告所在地的区生态环境主管部门，
及时办理
-/
def check_e7a45bffd17e_8 : Rule := ⟨.time, "乡镇人民政府、街道办事处发现有危险废物污染环境情形的，", "及时", "报告所在地的区生态环境主管部门"⟩
theorem rule_e7a45bffd17e_8 (e : Evidence) :
    review check_e7a45bffd17e_8 e = .complete ↔ fulfilled check_e7a45bffd17e_8 e :=
  complete_iff check_e7a45bffd17e_8 e
example : tests check_e7a45bffd17e_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第十一条（节选）　古树名木受害或者长势衰弱，管护责任单位或者个人应当及时报告园林绿化部门，
及时办理
-/
def check_f821c3e47422_11 : Rule := ⟨.time, "古树名木受害或者长势衰弱，管护责任单位或者个人", "及时", "报告园林绿化部门"⟩
theorem rule_f821c3e47422_11 (e : Evidence) :
    review check_f821c3e47422_11 e = .complete ↔ fulfilled check_f821c3e47422_11 e :=
  complete_iff check_f821c3e47422_11 e
example : tests check_f821c3e47422_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第二十三条（节选）　发展改革部门应当会同规划和自然资源、生态环境、住房城乡建设、城市管理、气象等部门建立健全可再生能源应用指导机制，
会同办理
-/
def check_b70f2588d1a3_23 : Rule := ⟨.joint, "发展改革部门", "会同规划和自然资源、生态环境、住房城乡建设、城市管理、气象等部门", "建立健全可再生能源应用指导机制"⟩
theorem rule_b70f2588d1a3_23 (e : Evidence) :
    review check_b70f2588d1a3_23 e = .complete ↔ fulfilled check_b70f2588d1a3_23 e :=
  complete_iff check_b70f2588d1a3_23 e
example : tests check_b70f2588d1a3_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十条（节选）　执法检查组在执法检查结束后，应当及时提出执法检查报告并附发现问题清单，
及时办理
-/
def check_40a96db71e92_40 : Rule := ⟨.time, "执法检查组在执法检查结束后，", "及时", "提出执法检查报告并附发现问题清单"⟩
theorem rule_40a96db71e92_40 (e : Evidence) :
    review check_40a96db71e92_40 e = .complete ↔ fulfilled check_40a96db71e92_40 e :=
  complete_iff check_40a96db71e92_40 e
example : tests check_40a96db71e92_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十六条（节选）　常务委员会办事机构应当及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员。
及时办理
-/
def check_40a96db71e92_76 : Rule := ⟨.time, "常务委员会办事机构", "及时", "将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员"⟩
theorem rule_40a96db71e92_76 (e : Evidence) :
    review check_40a96db71e92_76 e = .complete ↔ fulfilled check_40a96db71e92_76 e :=
  complete_iff check_40a96db71e92_76 e
example : tests check_40a96db71e92_76 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十八条（节选）　专题询问后，有关专门委员会或者常务委员会有关工作机构应当及时整理询问中提出的意见，
及时办理
-/
def check_40a96db71e92_78 : Rule := ⟨.time, "专题询问后，有关专门委员会或者常务委员会有关工作机构", "及时", "整理询问中提出的意见"⟩
theorem rule_40a96db71e92_78 (e : Evidence) :
    review check_40a96db71e92_78 e = .complete ↔ fulfilled check_40a96db71e92_78 e :=
  complete_iff check_40a96db71e92_78 e
example : tests check_40a96db71e92_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第三十九条（节选）　人民政府、监察委员会、人民法院、人民检察院应当每年以适当方式向本级人民代表大会或者人民代表大会常务委员会报告备案审查工作。
逐年办理
-/
def check_7b82e8237dfb_39 : Rule := ⟨.period, "人民政府、监察委员会、人民法院、人民检察院", "每年", "以适当方式向本级人民代表大会或者人民代表大会常务委员会报告备案审查工作"⟩
theorem rule_7b82e8237dfb_39 (e : Evidence) :
    review check_7b82e8237dfb_39 e = .complete ↔ fulfilled check_7b82e8237dfb_39 e :=
  complete_iff check_7b82e8237dfb_39 e
example : tests check_7b82e8237dfb_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十九条（节选）　图书馆应当定期做好馆藏文献信息资料的清理、剔旧工作。
周期办理
-/
def check_f4d13b260f20_39 : Rule := ⟨.period, "图书馆", "定期", "做好馆藏文献信息资料的清理、剔旧工作"⟩
theorem rule_f4d13b260f20_39 (e : Evidence) :
    review check_f4d13b260f20_39 e = .complete ↔ fulfilled check_f4d13b260f20_39 e :=
  complete_iff check_f4d13b260f20_39 e
example : tests check_f4d13b260f20_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第十九条（节选）　区生态环境部门应当会同区农业农村、水务部门加强对农田灌溉用水水质的管理，
会同办理
-/
def check_d51425112e1d_19 : Rule := ⟨.joint, "区生态环境部门", "会同区农业农村、水务部门", "加强对农田灌溉用水水质的管理"⟩
theorem rule_d51425112e1d_19 (e : Evidence) :
    review check_d51425112e1d_19 e = .complete ↔ fulfilled check_d51425112e1d_19 e :=
  complete_iff check_d51425112e1d_19 e
example : tests check_d51425112e1d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十三条（节选）　市和区农业行政主管部门，应当会同同级环境保护部门对基本农田环境质量进行监测与评价，
会同办理
-/
def check_afff081e271e_23 : Rule := ⟨.joint, "市和区农业行政主管部门，", "会同同级环境保护部门", "对基本农田环境质量进行监测与评价"⟩
theorem rule_afff081e271e_23 (e : Evidence) :
    review check_afff081e271e_23 e = .complete ↔ fulfilled check_afff081e271e_23 e :=
  complete_iff check_afff081e271e_23 e
example : tests check_afff081e271e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十三条（节选）　市商务部门、投资促进服务机构应当会同市发展改革等部门编制、发布并及时更新外商投资指引。
会同办理
-/
def check_2139762f0f55_13 : Rule := ⟨.joint, "市商务部门、投资促进服务机构", "会同市发展改革等部门", "编制、发布并及时更新外商投资指引"⟩
theorem rule_2139762f0f55_13 (e : Evidence) :
    review check_2139762f0f55_13 e = .complete ↔ fulfilled check_2139762f0f55_13 e :=
  complete_iff check_2139762f0f55_13 e
example : tests check_2139762f0f55_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三十一条（节选）　市政务服务部门应当会同有关部门编制全市统一的政务服务事项目录和实施清单，
会同办理
-/
def check_2139762f0f55_31 : Rule := ⟨.joint, "市政务服务部门", "会同有关部门", "编制全市统一的政务服务事项目录和实施清单"⟩
theorem rule_2139762f0f55_31 (e : Evidence) :
    review check_2139762f0f55_31 e = .complete ↔ fulfilled check_2139762f0f55_31 e :=
  complete_iff check_2139762f0f55_31 e
example : tests check_2139762f0f55_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第三十三条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照国家和本市有关规定设置大气污染物排放口。
依指定依据办理
-/
def check_070b03337fb1_33 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位和其他生产经营者，", "按照国家和本市有关规定", "设置大气污染物排放口"⟩
theorem rule_070b03337fb1_33 (e : Evidence) :
    review check_070b03337fb1_33 e = .complete ↔ fulfilled check_070b03337fb1_33 e :=
  complete_iff check_070b03337fb1_33 e
example : tests check_070b03337fb1_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十九条（节选）　市发展改革行政主管部门应当会同有关部门制定清洁能源利用发展规划，
会同办理
-/
def check_070b03337fb1_49 : Rule := ⟨.joint, "市发展改革行政主管部门", "会同有关部门", "制定清洁能源利用发展规划"⟩
theorem rule_070b03337fb1_49 (e : Evidence) :
    review check_070b03337fb1_49 e = .complete ↔ fulfilled check_070b03337fb1_49 e :=
  complete_iff check_070b03337fb1_49 e
example : tests check_070b03337fb1_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十九条（节选）　机动车所有者或者使用者在车载排放诊断系统报警后，应当及时对机动车进行维修，
及时办理
-/
def check_070b03337fb1_69 : Rule := ⟨.time, "机动车所有者或者使用者在车载排放诊断系统报警后，", "及时", "对机动车进行维修"⟩
theorem rule_070b03337fb1_69 (e : Evidence) :
    review check_070b03337fb1_69 e = .complete ↔ fulfilled check_070b03337fb1_69 e :=
  complete_iff check_070b03337fb1_69 e
example : tests check_070b03337fb1_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第八十一条（节选）　道路挖掘施工完成后应当及时修复路面；
及时办理
-/
def check_070b03337fb1_81 : Rule := ⟨.time, "道路挖掘施工完成后", "及时", "修复路面"⟩
theorem rule_070b03337fb1_81 (e : Evidence) :
    review check_070b03337fb1_81 e = .complete ↔ fulfilled check_070b03337fb1_81 e :=
  complete_iff check_070b03337fb1_81 e
example : tests check_070b03337fb1_81 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十五条（节选）　网络运营者、互联网宗教信息服务提供者对发现的违法和不良信息，应当立即停止传输，
立即办理
-/
def check_30bb351ee42a_35 : Rule := ⟨.time, "网络运营者、互联网宗教信息服务提供者对发现的违法和不良信息，", "立即", "停止传输"⟩
theorem rule_30bb351ee42a_35 (e : Evidence) :
    review check_30bb351ee42a_35 e = .complete ↔ fulfilled check_30bb351ee42a_35 e :=
  complete_iff check_30bb351ee42a_35 e
example : tests check_30bb351ee42a_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十九条（节选）　在本市举行大型国际活动期间，活动主办方应当会同宗教事务部门按照国家有关规定做好外国人在本市参加宗教活动的服务保障工作。
会同办理
-/
def check_30bb351ee42a_39 : Rule := ⟨.joint, "在本市举行大型国际活动期间，活动主办方", "会同宗教事务部门", "按照国家有关规定做好外国人在本市参加宗教活动的服务保障工作"⟩
theorem rule_30bb351ee42a_39 (e : Evidence) :
    review check_30bb351ee42a_39 e = .complete ↔ fulfilled check_30bb351ee42a_39 e :=
  complete_iff check_30bb351ee42a_39 e
example : tests check_30bb351ee42a_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第十八条（节选）　区、县人民政府应当定期组织对学校校舍的安全检查；
周期办理
-/
def check_92bcc0147d61_18 : Rule := ⟨.period, "区、县人民政府", "定期", "组织对学校校舍的安全检查"⟩
theorem rule_92bcc0147d61_18 (e : Evidence) :
    review check_92bcc0147d61_18 e = .complete ↔ fulfilled check_92bcc0147d61_18 e :=
  complete_iff check_92bcc0147d61_18 e
example : tests check_92bcc0147d61_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第三十六条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_c2c574d595ee_36 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_c2c574d595ee_36 (e : Evidence) :
    review check_c2c574d595ee_36 e = .complete ↔ fulfilled check_c2c574d595ee_36 e :=
  complete_iff check_c2c574d595ee_36 e
example : tests check_c2c574d595ee_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第三十七条（节选）　代表所在单位接到履职活动通知的，应当及时告知代表，
及时办理
-/
def check_c2c574d595ee_37 : Rule := ⟨.time, "代表所在单位接到履职活动通知的，", "及时", "告知代表"⟩
theorem rule_c2c574d595ee_37 (e : Evidence) :
    review check_c2c574d595ee_37 e = .complete ↔ fulfilled check_c2c574d595ee_37 e :=
  complete_iff check_c2c574d595ee_37 e
example : tests check_c2c574d595ee_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第二十三条（节选）　农民专业合作社应当按照国家和本市有关规定报送统计、财务报表。
依指定依据办理
-/
def check_964a54902e2e_23 : Rule := ⟨.basis, "农民专业合作社", "按照国家和本市有关规定", "报送统计、财务报表"⟩
theorem rule_964a54902e2e_23 (e : Evidence) :
    review check_964a54902e2e_23 e = .complete ↔ fulfilled check_964a54902e2e_23 e :=
  complete_iff check_964a54902e2e_23 e
example : tests check_964a54902e2e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第十八条（节选）　发现涉嫌违法犯罪人员，应当立即向公安机关报告。
立即办理
-/
def check_51829f9577e9_18 : Rule := ⟨.time, "发现涉嫌违法犯罪人员，", "立即", "向公安机关报告"⟩
theorem rule_51829f9577e9_18 (e : Evidence) :
    review check_51829f9577e9_18 e = .complete ↔ fulfilled check_51829f9577e9_18 e :=
  complete_iff check_51829f9577e9_18 e
example : tests check_51829f9577e9_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第十二条（节选）　居民委员会每届任期五年，届满应当及时举行换届选举，
及时办理
-/
def check_d951e40849cc_12 : Rule := ⟨.time, "居民委员会每届任期五年，届满", "及时", "举行换届选举"⟩
theorem rule_d951e40849cc_12 (e : Evidence) :
    review check_d951e40849cc_12 e = .complete ↔ fulfilled check_d951e40849cc_12 e :=
  complete_iff check_d951e40849cc_12 e
example : tests check_d951e40849cc_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十条（节选）　不予解决的，工会应当立即向上级工会报告。
立即办理
-/
def check_b6dee3f2f244_30 : Rule := ⟨.time, "不予解决的，工会", "立即", "向上级工会报告"⟩
theorem rule_b6dee3f2f244_30 (e : Evidence) :
    review check_b6dee3f2f244_30 e = .complete ↔ fulfilled check_b6dee3f2f244_30 e :=
  complete_iff check_b6dee3f2f244_30 e
example : tests check_b6dee3f2f244_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十八条（节选）　三方应当定期召开协调会议，
周期办理
-/
def check_b6dee3f2f244_38 : Rule := ⟨.period, "三方", "定期", "召开协调会议"⟩
theorem rule_b6dee3f2f244_38 (e : Evidence) :
    review check_b6dee3f2f244_38 e = .complete ↔ fulfilled check_b6dee3f2f244_38 e :=
  complete_iff check_b6dee3f2f244_38 e
example : tests check_b6dee3f2f244_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第十四条（节选）　遇有危及文物安全的重大险情，文物建筑的管理人、使用人应当及时采取措施，
及时办理
-/
def check_d7fd767c9e16_14 : Rule := ⟨.time, "遇有危及文物安全的重大险情，文物建筑的管理人、使用人", "及时", "采取措施"⟩
theorem rule_d7fd767c9e16_14 (e : Evidence) :
    review check_d7fd767c9e16_14 e = .complete ↔ fulfilled check_d7fd767c9e16_14 e :=
  complete_iff check_d7fd767c9e16_14 e
example : tests check_d7fd767c9e16_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十条（节选）　综合档案馆、专门档案馆和单位档案机构应当定期对档案进行鉴定，
周期办理
-/
def check_0a6927abf77a_20 : Rule := ⟨.period, "综合档案馆、专门档案馆和单位档案机构", "定期", "对档案进行鉴定"⟩
theorem rule_0a6927abf77a_20 (e : Evidence) :
    review check_0a6927abf77a_20 e = .complete ↔ fulfilled check_0a6927abf77a_20 e :=
  complete_iff check_0a6927abf77a_20 e
example : tests check_0a6927abf77a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十五条（节选）　综合档案馆和专门档案馆应当按照国家有关规定向社会开放档案，
依指定依据办理
-/
def check_0a6927abf77a_25 : Rule := ⟨.basis, "综合档案馆和专门档案馆", "按照国家有关规定", "向社会开放档案"⟩
theorem rule_0a6927abf77a_25 (e : Evidence) :
    review check_0a6927abf77a_25 e = .complete ↔ fulfilled check_0a6927abf77a_25 e :=
  complete_iff check_0a6927abf77a_25 e
example : tests check_0a6927abf77a_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第二十三条（节选）　林木管护责任单位应当按照国家和本市有关规定对林木进行管护，
依指定依据办理
-/
def check_663cc1b16af1_23 : Rule := ⟨.basis, "林木管护责任单位", "按照国家和本市有关规定", "对林木进行管护"⟩
theorem rule_663cc1b16af1_23 (e : Evidence) :
    review check_663cc1b16af1_23 e = .complete ↔ fulfilled check_663cc1b16af1_23 e :=
  complete_iff check_663cc1b16af1_23 e
example : tests check_663cc1b16af1_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第二十三条（节选）　市和区教育、规划自然资源部门和残疾人联合会应当会同发展改革、民政、财政、人力资源社会保障、卫生健康等部门制定残疾人教育规划并组织实施。
会同办理
-/
def check_d4c0b22ca88a_23 : Rule := ⟨.joint, "市和区教育、规划自然资源部门和残疾人联合会", "会同发展改革、民政、财政、人力资源社会保障、卫生健康等部门", "制定残疾人教育规划并组织实施"⟩
theorem rule_d4c0b22ca88a_23 (e : Evidence) :
    review check_d4c0b22ca88a_23 e = .complete ↔ fulfilled check_d4c0b22ca88a_23 e :=
  complete_iff check_d4c0b22ca88a_23 e
example : tests check_d4c0b22ca88a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三十一条（节选）　用人单位应当按照有关规定定期向所在区残疾人就业服务机构申报安排残疾人就业情况。
依指定依据办理
-/
def check_d4c0b22ca88a_31 : Rule := ⟨.basis, "用人单位", "按照有关规定", "定期向所在区残疾人就业服务机构申报安排残疾人就业情况"⟩
theorem rule_d4c0b22ca88a_31 (e : Evidence) :
    review check_d4c0b22ca88a_31 e = .complete ↔ fulfilled check_d4c0b22ca88a_31 e :=
  complete_iff check_d4c0b22ca88a_31 e
example : tests check_d4c0b22ca88a_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第十四条（节选）　接触致畸物质的已婚未孕或者怀孕的女职工，其所在单位应当按照有关规定安排定期检查身体。
依指定依据办理
-/
def check_2d953da17fac_14 : Rule := ⟨.basis, "接触致畸物质的已婚未孕或者怀孕的女职工，其所在单位", "按照有关规定", "安排定期检查身体"⟩
theorem rule_2d953da17fac_14 (e : Evidence) :
    review check_2d953da17fac_14 e = .complete ↔ fulfilled check_2d953da17fac_14 e :=
  complete_iff check_2d953da17fac_14 e
example : tests check_2d953da17fac_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第二十一条（节选）　从事看护婴儿职业的人员，必须每年到区级以上医疗保健机构检查身体，
逐年办理
-/
def check_2d953da17fac_21 : Rule := ⟨.period, "从事看护婴儿职业的人员，", "每年", "到区级以上医疗保健机构检查身体"⟩
theorem rule_2d953da17fac_21 (e : Evidence) :
    review check_2d953da17fac_21 e = .complete ↔ fulfilled check_2d953da17fac_21 e :=
  complete_iff check_2d953da17fac_21 e
example : tests check_2d953da17fac_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十三条（节选）　新建、扩建民办学校，政府有关部门应当按照公益事业用地及建设的有关规定给予优惠。
依指定依据办理
-/
def check_637859406bb9_33 : Rule := ⟨.basis, "新建、扩建民办学校，政府有关部门", "按照公益事业用地及建设的有关规定", "给予优惠"⟩
theorem rule_637859406bb9_33 (e : Evidence) :
    review check_637859406bb9_33 e = .complete ↔ fulfilled check_637859406bb9_33 e :=
  complete_iff check_637859406bb9_33 e
example : tests check_637859406bb9_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第十八条（节选）　对国计民生可能产生重大影响的灾害性天气警报和补充、订正的气象预报，应当及时增播或者插播。
及时办理
-/
def check_de0bb4aa3ade_18 : Rule := ⟨.time, "对国计民生可能产生重大影响的灾害性天气警报和补充、订正的气象预报，", "及时", "增播或者插播"⟩
theorem rule_de0bb4aa3ade_18 (e : Evidence) :
    review check_de0bb4aa3ade_18 e = .complete ↔ fulfilled check_de0bb4aa3ade_18 e :=
  complete_iff check_de0bb4aa3ade_18 e
example : tests check_de0bb4aa3ade_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第二十六条（节选）　当地人民政府或者气象主管机构接到报告后，应当立即组织人员对气象灾害发生地区进行现场调查，
立即办理
-/
def check_de0bb4aa3ade_26 : Rule := ⟨.time, "当地人民政府或者气象主管机构接到报告后，", "立即", "组织人员对气象灾害发生地区进行现场调查"⟩
theorem rule_de0bb4aa3ade_26 (e : Evidence) :
    review check_de0bb4aa3ade_26 e = .complete ↔ fulfilled check_de0bb4aa3ade_26 e :=
  complete_iff check_de0bb4aa3ade_26 e
example : tests check_de0bb4aa3ade_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十一条（节选）　开采矿泉水、地热水应当依照法律、法规规定办理审批手续，
依指定依据办理
-/
def check_2799126a165f_21 : Rule := ⟨.basis, "开采矿泉水、地热水", "依照法律、法规规定", "办理审批手续"⟩
theorem rule_2799126a165f_21 (e : Evidence) :
    review check_2799126a165f_21 e = .complete ↔ fulfilled check_2799126a165f_21 e :=
  complete_iff check_2799126a165f_21 e
example : tests check_2799126a165f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第三十三条（节选）　水量水质监测结果应当按照有关规定向社会公开。
依指定依据办理
-/
def check_2799126a165f_33 : Rule := ⟨.basis, "水量水质监测结果", "按照有关规定", "向社会公开"⟩
theorem rule_2799126a165f_33 (e : Evidence) :
    review check_2799126a165f_33 e = .complete ↔ fulfilled check_2799126a165f_33 e :=
  complete_iff check_2799126a165f_33 e
example : tests check_2799126a165f_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第七条（节选）　市和区、县人民政府应当按照有关规定建立突发事件信息公开制度，
依指定依据办理
-/
def check_c747a087ce4a_7 : Rule := ⟨.basis, "市和区、县人民政府", "按照有关规定", "建立突发事件信息公开制度"⟩
theorem rule_c747a087ce4a_7 (e : Evidence) :
    review check_c747a087ce4a_7 e = .complete ↔ fulfilled check_c747a087ce4a_7 e :=
  complete_iff check_c747a087ce4a_7 e
example : tests check_c747a087ce4a_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十八条（节选）　登记的危险源、危险区域应当按照有关规定向社会公布。
依指定依据办理
-/
def check_c747a087ce4a_18 : Rule := ⟨.basis, "登记的危险源、危险区域", "按照有关规定", "向社会公布"⟩
theorem rule_c747a087ce4a_18 (e : Evidence) :
    review check_c747a087ce4a_18 e = .complete ↔ fulfilled check_c747a087ce4a_18 e :=
  complete_iff check_c747a087ce4a_18 e
example : tests check_c747a087ce4a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二十六条（节选）　新闻媒体应当无偿开展突发事件应对工作和应急知识的公益宣传。
无偿办理
-/
def check_c747a087ce4a_26 : Rule := ⟨.free, "新闻媒体", "无偿", "开展突发事件应对工作和应急知识的公益宣传"⟩
theorem rule_c747a087ce4a_26 (e : Evidence) :
    review check_c747a087ce4a_26 e = .complete ↔ fulfilled check_c747a087ce4a_26 e :=
  complete_iff check_c747a087ce4a_26 e
example : tests check_c747a087ce4a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二十九条（节选）　政府投资建设的防灾减灾教育基地应当免费向公众开放。
免费办理
-/
def check_c747a087ce4a_29 : Rule := ⟨.free, "政府投资建设的防灾减灾教育基地", "免费", "向公众开放"⟩
theorem rule_c747a087ce4a_29 (e : Evidence) :
    review check_c747a087ce4a_29 e = .complete ↔ fulfilled check_c747a087ce4a_29 e :=
  complete_iff check_c747a087ce4a_29 e
example : tests check_c747a087ce4a_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十一条（节选）　市和区县人民政府有关部门、乡镇人民政府、街道办事处应当按照有关规定组织开展应急演练。
依指定依据办理
-/
def check_c747a087ce4a_31 : Rule := ⟨.basis, "市和区县人民政府有关部门、乡镇人民政府、街道办事处", "按照有关规定", "组织开展应急演练"⟩
theorem rule_c747a087ce4a_31 (e : Evidence) :
    review check_c747a087ce4a_31 e = .complete ↔ fulfilled check_c747a087ce4a_31 e :=
  complete_iff check_c747a087ce4a_31 e
example : tests check_c747a087ce4a_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十三条（节选）　市发展改革、市商务行政部门应当定期组织征集应急物资储备需求，
周期办理
-/
def check_c747a087ce4a_33 : Rule := ⟨.period, "市发展改革、市商务行政部门", "定期", "组织征集应急物资储备需求"⟩
theorem rule_c747a087ce4a_33 (e : Evidence) :
    review check_c747a087ce4a_33 e = .complete ↔ fulfilled check_c747a087ce4a_33 e :=
  complete_iff check_c747a087ce4a_33 e
example : tests check_c747a087ce4a_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十六条（节选）　获悉突发事件信息的公民、法人或者其他组织，应当立即向所在地人民政府、有关主管部门或者其指定的专业机构报告。
立即办理
-/
def check_c747a087ce4a_36 : Rule := ⟨.time, "获悉突发事件信息的公民、法人或者其他组织，", "立即", "向所在地人民政府、有关主管部门或者其指定的专业机构报告"⟩
theorem rule_c747a087ce4a_36 (e : Evidence) :
    review check_c747a087ce4a_36 e = .complete ↔ fulfilled check_c747a087ce4a_36 e :=
  complete_iff check_c747a087ce4a_36 e
example : tests check_c747a087ce4a_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十五条（节选）　有事实证明不可能发生突发事件或者危险已经解除的，发布警报的市或者区县人民政府、市人民政府授权的有关部门应当立即宣布解除警报，
立即办理
-/
def check_c747a087ce4a_45 : Rule := ⟨.time, "有事实证明不可能发生突发事件或者危险已经解除的，发布警报的市或者区县人民政府、市人民政府授权的有关部门", "立即", "宣布解除警报"⟩
theorem rule_c747a087ce4a_45 (e : Evidence) :
    review check_c747a087ce4a_45 e = .complete ↔ fulfilled check_c747a087ce4a_45 e :=
  complete_iff check_c747a087ce4a_45 e
example : tests check_c747a087ce4a_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十六条（节选）　突发事件发生后，需要市或者区县突发事件应急委员会、市专项应急指挥部负责人到现场指挥协调的，有关负责人应当及时赶赴现场，
及时办理
-/
def check_c747a087ce4a_46 : Rule := ⟨.time, "突发事件发生后，需要市或者区县突发事件应急委员会、市专项应急指挥部负责人到现场指挥协调的，有关负责人", "及时", "赶赴现场"⟩
theorem rule_c747a087ce4a_46 (e : Evidence) :
    review check_c747a087ce4a_46 e = .complete ↔ fulfilled check_c747a087ce4a_46 e :=
  complete_iff check_c747a087ce4a_46 e
example : tests check_c747a087ce4a_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十四条（节选）　突发事件的威胁和危害得到控制或者消除后，市或者区、县人民政府应当及时宣布应急处置结束，
及时办理
-/
def check_c747a087ce4a_54 : Rule := ⟨.time, "突发事件的威胁和危害得到控制或者消除后，市或者区、县人民政府", "及时", "宣布应急处置结束"⟩
theorem rule_c747a087ce4a_54 (e : Evidence) :
    review check_c747a087ce4a_54 e = .complete ↔ fulfilled check_c747a087ce4a_54 e :=
  complete_iff check_c747a087ce4a_54 e
example : tests check_c747a087ce4a_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十五条（节选）　突发事件应急处置工作结束后，市和区、县人民政府应当及时组织相关部门和专业技术力量，
及时办理
-/
def check_c747a087ce4a_55 : Rule := ⟨.time, "突发事件应急处置工作结束后，市和区、县人民政府", "及时", "组织相关部门和专业技术力量"⟩
theorem rule_c747a087ce4a_55 (e : Evidence) :
    review check_c747a087ce4a_55 e = .complete ↔ fulfilled check_c747a087ce4a_55 e :=
  complete_iff check_c747a087ce4a_55 e
example : tests check_c747a087ce4a_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第三十六条（节选）　超越前方车辆时，只准借用相邻的一条机动车道，超越前方车辆后应当立即驶回原车道。
立即办理
-/
def check_b63be49b9f98_36 : Rule := ⟨.time, "超越前方车辆时，只准借用相邻的一条机动车道，超越前方车辆后", "立即", "驶回原车道"⟩
theorem rule_b63be49b9f98_36 (e : Evidence) :
    review check_b63be49b9f98_36 e = .complete ↔ fulfilled check_b63be49b9f98_36 e :=
  complete_iff check_b63be49b9f98_36 e
example : tests check_b63be49b9f98_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十三条（节选）　清理时应当按照道路施工作业的规定实行安全控制。
依指定依据办理
-/
def check_b63be49b9f98_63 : Rule := ⟨.basis, "清理时", "按照道路施工作业的规定", "实行安全控制"⟩
theorem rule_b63be49b9f98_63 (e : Evidence) :
    review check_b63be49b9f98_63 e = .complete ↔ fulfilled check_b63be49b9f98_63 e :=
  complete_iff check_b63be49b9f98_63 e
example : tests check_b63be49b9f98_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第八十一条（节选）　公安机关交通管理部门及其交通警察对道路交通安全违法行为，应当及时纠正并依法予以处罚。
及时办理
-/
def check_b63be49b9f98_81 : Rule := ⟨.time, "公安机关交通管理部门及其交通警察对道路交通安全违法行为，", "及时", "纠正并依法予以处罚"⟩
theorem rule_b63be49b9f98_81 (e : Evidence) :
    review check_b63be49b9f98_81 e = .complete ↔ fulfilled check_b63be49b9f98_81 e :=
  complete_iff check_b63be49b9f98_81 e
example : tests check_b63be49b9f98_81 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二十六条（节选）　发现隐患，有关责任单位应当及时采取措施予以排除。
及时办理
-/
def check_48a8b1488034_26 : Rule := ⟨.time, "发现隐患，有关责任单位", "及时", "采取措施予以排除"⟩
theorem rule_48a8b1488034_26 (e : Evidence) :
    review check_48a8b1488034_26 e = .complete ↔ fulfilled check_48a8b1488034_26 e :=
  complete_iff check_48a8b1488034_26 e
example : tests check_48a8b1488034_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第二十五条（节选）　防震减灾科普教育基地应当免费对公众开放。
免费办理
-/
def check_a031177a6e8e_25 : Rule := ⟨.free, "防震减灾科普教育基地", "免费", "对公众开放"⟩
theorem rule_a031177a6e8e_25 (e : Evidence) :
    review check_a031177a6e8e_25 e = .complete ↔ fulfilled check_a031177a6e8e_25 e :=
  complete_iff check_a031177a6e8e_25 e
example : tests check_a031177a6e8e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第三十三条（节选）　现有设施不符合规划的，城市管理部门应当会同有关部门制定改造方案，
会同办理
-/
def check_eece1816ecf7_33 : Rule := ⟨.joint, "现有设施不符合规划的，城市管理部门", "会同有关部门", "制定改造方案"⟩
theorem rule_eece1816ecf7_33 (e : Evidence) :
    review check_eece1816ecf7_33 e = .complete ↔ fulfilled check_eece1816ecf7_33 e :=
  complete_iff check_eece1816ecf7_33 e
example : tests check_eece1816ecf7_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十八条（节选）　负责体格检查工作的医务人员，应当按照征兵体格检查标准和有关规定对应征公民进行体格检查。
依指定依据办理
-/
def check_c8e0383d6045_18 : Rule := ⟨.basis, "负责体格检查工作的医务人员，", "按照征兵体格检查标准和有关规定", "对应征公民进行体格检查"⟩
theorem rule_c8e0383d6045_18 (e : Evidence) :
    review check_c8e0383d6045_18 e = .complete ↔ fulfilled check_c8e0383d6045_18 e :=
  complete_iff check_c8e0383d6045_18 e
example : tests check_c8e0383d6045_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二十五条（节选）　应急管理、卫生健康等部门应当会同有关部门加强对应急志愿服务组织的指导和规范，
会同办理
-/
def check_1c2eccfbe339_25 : Rule := ⟨.joint, "应急管理、卫生健康等部门", "会同有关部门", "加强对应急志愿服务组织的指导和规范"⟩
theorem rule_1c2eccfbe339_25 (e : Evidence) :
    review check_1c2eccfbe339_25 e = .complete ↔ fulfilled check_1c2eccfbe339_25 e :=
  complete_iff check_1c2eccfbe339_25 e
example : tests check_1c2eccfbe339_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第四十六条（节选）　市民政部门应当定期向社会发布本市志愿者和志愿服务组织的发展状况、志愿服务活动的开展情况等信息。
周期办理
-/
def check_1c2eccfbe339_46 : Rule := ⟨.period, "市民政部门", "定期", "向社会发布本市志愿者和志愿服务组织的发展状况、志愿服务活动的开展情况等信息"⟩
theorem rule_1c2eccfbe339_46 (e : Evidence) :
    review check_1c2eccfbe339_46 e = .complete ↔ fulfilled check_1c2eccfbe339_46 e :=
  complete_iff check_1c2eccfbe339_46 e
example : tests check_1c2eccfbe339_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十二条（节选）　房屋建筑使用安全责任人应当按照国家和本市有关规定加强对建筑幕墙的日常检查、安全评估、安全鉴定和维修养护，
依指定依据办理
-/
def check_0358d2cfdd3e_22 : Rule := ⟨.basis, "房屋建筑使用安全责任人", "按照国家和本市有关规定", "加强对建筑幕墙的日常检查、安全评估、安全鉴定和维修养护"⟩
theorem rule_0358d2cfdd3e_22 (e : Evidence) :
    review check_0358d2cfdd3e_22 e = .complete ↔ fulfilled check_0358d2cfdd3e_22 e :=
  complete_iff check_0358d2cfdd3e_22 e
example : tests check_0358d2cfdd3e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第三十三条（节选）　委托人与房屋建筑使用安全责任人不一致的，委托人应当及时告知房屋建筑使用安全责任人。
及时办理
-/
def check_0358d2cfdd3e_33 : Rule := ⟨.time, "委托人与房屋建筑使用安全责任人不一致的，委托人", "及时", "告知房屋建筑使用安全责任人"⟩
theorem rule_0358d2cfdd3e_33 (e : Evidence) :
    review check_0358d2cfdd3e_33 e = .complete ↔ fulfilled check_0358d2cfdd3e_33 e :=
  complete_iff check_0358d2cfdd3e_33 e
example : tests check_0358d2cfdd3e_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第十七条（节选）　从事技术经纪业务的机构应当按照国家规定办理相关手续。
依指定依据办理
-/
def check_c045ca4c6261_17 : Rule := ⟨.basis, "从事技术经纪业务的机构", "按照国家规定", "办理相关手续"⟩
theorem rule_c045ca4c6261_17 (e : Evidence) :
    review check_c045ca4c6261_17 e = .complete ↔ fulfilled check_c045ca4c6261_17 e :=
  complete_iff check_c045ca4c6261_17 e
example : tests check_c045ca4c6261_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第九条（节选）　诉求人应当如实表达诉求，
如实提供
-/
def check_d0b8878945dc_9 : Rule := ⟨.truthful, "诉求人", "如实", "表达诉求"⟩
theorem rule_d0b8878945dc_9 (e : Evidence) :
    review check_d0b8878945dc_9 e = .complete ↔ fulfilled check_d0b8878945dc_9 e :=
  complete_iff check_d0b8878945dc_9 e
example : tests check_d0b8878945dc_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第十六条（节选）　区政府部门及有关单位应当及时响应、履职，
及时办理
-/
def check_d0b8878945dc_16 : Rule := ⟨.time, "区政府部门及有关单位", "及时", "响应、履职"⟩
theorem rule_d0b8878945dc_16 (e : Evidence) :
    review check_d0b8878945dc_16 e = .complete ↔ fulfilled check_d0b8878945dc_16 e :=
  complete_iff check_d0b8878945dc_16 e
example : tests check_d0b8878945dc_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十条（节选）　市、区人民政府或者行业主管部门应当及时对诉求进行分析研判，
及时办理
-/
def check_d0b8878945dc_20 : Rule := ⟨.time, "市、区人民政府或者行业主管部门", "及时", "对诉求进行分析研判"⟩
theorem rule_d0b8878945dc_20 (e : Evidence) :
    review check_d0b8878945dc_20 e = .complete ↔ fulfilled check_d0b8878945dc_20 e :=
  complete_iff check_d0b8878945dc_20 e
example : tests check_d0b8878945dc_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四十条（节选）　市场监管部门应当会同有关部门推进一体化综合监管工作，
会同办理
-/
def check_38d40b066a52_40 : Rule := ⟨.joint, "市场监管部门", "会同有关部门", "推进一体化综合监管工作"⟩
theorem rule_38d40b066a52_40 (e : Evidence) :
    review check_38d40b066a52_40 e = .complete ↔ fulfilled check_38d40b066a52_40 e :=
  complete_iff check_38d40b066a52_40 e
example : tests check_38d40b066a52_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四十八条（节选）　发生数据安全事件时，应当立即采取处置措施，
立即办理
-/
def check_38d40b066a52_48 : Rule := ⟨.time, "发生数据安全事件时，", "立即", "采取处置措施"⟩
theorem rule_38d40b066a52_48 (e : Evidence) :
    review check_38d40b066a52_48 e = .complete ↔ fulfilled check_38d40b066a52_48 e :=
  complete_iff check_38d40b066a52_48 e
example : tests check_38d40b066a52_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十四条（节选）　属于违法行为，不听劝阻或者制止无效的，应当及时报告有关行政执法部门。
及时办理
-/
def check_f169fc7964b5_34 : Rule := ⟨.time, "属于违法行为，不听劝阻或者制止无效的，", "及时", "报告有关行政执法部门"⟩
theorem rule_f169fc7964b5_34 (e : Evidence) :
    review check_f169fc7964b5_34 e = .complete ↔ fulfilled check_f169fc7964b5_34 e :=
  complete_iff check_f169fc7964b5_34 e
example : tests check_f169fc7964b5_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第五十二条（节选）　公共场所经营管理单位应当按照有关规定配备爱心座椅、轮椅、母婴室、自动体外除颤仪等便民设施，
依指定依据办理
-/
def check_f169fc7964b5_52 : Rule := ⟨.basis, "公共场所经营管理单位", "按照有关规定", "配备爱心座椅、轮椅、母婴室、自动体外除颤仪等便民设施"⟩
theorem rule_f169fc7964b5_52 (e : Evidence) :
    review check_f169fc7964b5_52 e = .complete ↔ fulfilled check_f169fc7964b5_52 e :=
  complete_iff check_f169fc7964b5_52 e
example : tests check_f169fc7964b5_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第十四条（节选）　旅游行政部门应当会同有关部门组织发掘本市旅游资源的文化内涵；
会同办理
-/
def check_4c578a87a59e_14 : Rule := ⟨.joint, "旅游行政部门", "会同有关部门", "组织发掘本市旅游资源的文化内涵"⟩
theorem rule_4c578a87a59e_14 (e : Evidence) :
    review check_4c578a87a59e_14 e = .complete ↔ fulfilled check_4c578a87a59e_14 e :=
  complete_iff check_4c578a87a59e_14 e
example : tests check_4c578a87a59e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第二十四条（节选）　旅游行政部门应当会同有关部门制定旅游志愿服务规范，
会同办理
-/
def check_4c578a87a59e_24 : Rule := ⟨.joint, "旅游行政部门", "会同有关部门", "制定旅游志愿服务规范"⟩
theorem rule_4c578a87a59e_24 (e : Evidence) :
    review check_4c578a87a59e_24 e = .complete ↔ fulfilled check_4c578a87a59e_24 e :=
  complete_iff check_4c578a87a59e_24 e
example : tests check_4c578a87a59e_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第八条（节选）　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育、卫生健康、网信等有关部门报告。
立即办理
-/
def check_1885527c062b_8 : Rule := ⟨.time, "国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育、卫生健康、网信等有关部门报告"⟩
theorem rule_1885527c062b_8 (e : Evidence) :
    review check_1885527c062b_8 e = .complete ↔ fulfilled check_1885527c062b_8 e :=
  complete_iff check_1885527c062b_8 e
example : tests check_1885527c062b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第六十二条（节选）　情节严重的，应当及时向公安机关报告，
及时办理
-/
def check_1885527c062b_62 : Rule := ⟨.time, "情节严重的，", "及时", "向公安机关报告"⟩
theorem rule_1885527c062b_62 (e : Evidence) :
    review check_1885527c062b_62 e = .complete ↔ fulfilled check_1885527c062b_62 e :=
  complete_iff check_1885527c062b_62 e
example : tests check_1885527c062b_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第二十八条（节选）　本市各类停车设施应当按照相关规定对军车停车免收停车费。
依指定依据办理
-/
def check_68a446d89fc1_28 : Rule := ⟨.basis, "本市各类停车设施", "按照相关规定", "对军车停车免收停车费"⟩
theorem rule_68a446d89fc1_28 (e : Evidence) :
    review check_68a446d89fc1_28 e = .complete ↔ fulfilled check_68a446d89fc1_28 e :=
  complete_iff check_68a446d89fc1_28 e
example : tests check_68a446d89fc1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十五条（节选）　生态环境部门通过遥感监测、远程排放管理系统、摄影摄像取证等发现上道路行驶的机动车不符合相关排放标准，应当及时将相关证据移送公安机关交通管理部门，
及时办理
-/
def check_bb673a918136_15 : Rule := ⟨.time, "生态环境部门通过遥感监测、远程排放管理系统、摄影摄像取证等发现上道路行驶的机动车不符合相关排放标准，", "及时", "将相关证据移送公安机关交通管理部门"⟩
theorem rule_bb673a918136_15 (e : Evidence) :
    review check_bb673a918136_15 e = .complete ↔ fulfilled check_bb673a918136_15 e :=
  complete_iff check_bb673a918136_15 e
example : tests check_bb673a918136_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第二十八条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_bb673a918136_28 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_bb673a918136_28 (e : Evidence) :
    review check_bb673a918136_28 e = .complete ↔ fulfilled check_bb673a918136_28 e :=
  complete_iff check_bb673a918136_28 e
example : tests check_bb673a918136_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第七条（节选）　气象主管机构应当会同市场监督管理等部门建立健全气象灾害防御技术标准体系，
会同办理
-/
def check_3672cad15814_7 : Rule := ⟨.joint, "气象主管机构", "会同市场监督管理等部门", "建立健全气象灾害防御技术标准体系"⟩
theorem rule_3672cad15814_7 (e : Evidence) :
    review check_3672cad15814_7 e = .complete ↔ fulfilled check_3672cad15814_7 e :=
  complete_iff check_3672cad15814_7 e
example : tests check_3672cad15814_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第二十六条（节选）　生产建设单位应当如实报送相关信息。
如实提供
-/
def check_59c897e1fced_26 : Rule := ⟨.truthful, "生产建设单位", "如实", "报送相关信息"⟩
theorem rule_59c897e1fced_26 (e : Evidence) :
    review check_59c897e1fced_26 e = .complete ↔ fulfilled check_59c897e1fced_26 e :=
  complete_iff check_59c897e1fced_26 e
example : tests check_59c897e1fced_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第三十条（节选）　新建、改建和扩建生产建设项目，生产建设单位应当按照本市有关规定建设集雨式绿地、透水铺装、雨水集蓄利用等设施，
依指定依据办理
-/
def check_59c897e1fced_30 : Rule := ⟨.basis, "新建、改建和扩建生产建设项目，生产建设单位", "按照本市有关规定", "建设集雨式绿地、透水铺装、雨水集蓄利用等设施"⟩
theorem rule_59c897e1fced_30 (e : Evidence) :
    review check_59c897e1fced_30 e = .complete ↔ fulfilled check_59c897e1fced_30 e :=
  complete_iff check_59c897e1fced_30 e
example : tests check_59c897e1fced_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第二十条（节选）　直接向水体排放水污染物的企业事业单位和其他生产经营者，应当按照有关规定设置、规范排污口，
依指定依据办理
-/
def check_c07088b7d566_20 : Rule := ⟨.basis, "直接向水体排放水污染物的企业事业单位和其他生产经营者，", "按照有关规定", "设置、规范排污口"⟩
theorem rule_c07088b7d566_20 (e : Evidence) :
    review check_c07088b7d566_20 e = .complete ↔ fulfilled check_c07088b7d566_20 e :=
  complete_iff check_c07088b7d566_20 e
example : tests check_c07088b7d566_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十七条（节选）　城镇用水单位和个人应当按照国家有关规定缴纳污水处理费。
依指定依据办理
-/
def check_c07088b7d566_37 : Rule := ⟨.basis, "城镇用水单位和个人", "按照国家有关规定", "缴纳污水处理费"⟩
theorem rule_c07088b7d566_37 (e : Evidence) :
    review check_c07088b7d566_37 e = .complete ↔ fulfilled check_c07088b7d566_37 e :=
  complete_iff check_c07088b7d566_37 e
example : tests check_c07088b7d566_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十二条（节选）　有关区水务部门应当会同有关部门编制蓄滞洪区运用预案，
会同办理
-/
def check_a1d28a3cc3d7_22 : Rule := ⟨.joint, "有关区水务部门", "会同有关部门", "编制蓄滞洪区运用预案"⟩
theorem rule_a1d28a3cc3d7_22 (e : Evidence) :
    review check_a1d28a3cc3d7_22 e = .complete ↔ fulfilled check_a1d28a3cc3d7_22 e :=
  complete_iff check_a1d28a3cc3d7_22 e
example : tests check_a1d28a3cc3d7_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十条（节选）　市、有关区文化和旅游、文物部门应当会同其他有关部门加强流域红色文化保护，
会同办理
-/
def check_a1d28a3cc3d7_50 : Rule := ⟨.joint, "市、有关区文化和旅游、文物部门", "会同其他有关部门", "加强流域红色文化保护"⟩
theorem rule_a1d28a3cc3d7_50 (e : Evidence) :
    review check_a1d28a3cc3d7_50 e = .complete ↔ fulfilled check_a1d28a3cc3d7_50 e :=
  complete_iff check_a1d28a3cc3d7_50 e
example : tests check_a1d28a3cc3d7_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十二条（节选）　市、有关区文化和旅游部门应当会同有关部门完善支持流域发展政策措施，
会同办理
-/
def check_a1d28a3cc3d7_52 : Rule := ⟨.joint, "市、有关区文化和旅游部门", "会同有关部门", "完善支持流域发展政策措施"⟩
theorem rule_a1d28a3cc3d7_52 (e : Evidence) :
    review check_a1d28a3cc3d7_52 e = .complete ↔ fulfilled check_a1d28a3cc3d7_52 e :=
  complete_iff check_a1d28a3cc3d7_52 e
example : tests check_a1d28a3cc3d7_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第六十条（节选）　发生突发水污染事件时，应当及时启动应对处置预案，
及时办理
-/
def check_a1d28a3cc3d7_60 : Rule := ⟨.time, "发生突发水污染事件时，", "及时", "启动应对处置预案"⟩
theorem rule_a1d28a3cc3d7_60 (e : Evidence) :
    review check_a1d28a3cc3d7_60 e = .complete ↔ fulfilled check_a1d28a3cc3d7_60 e :=
  complete_iff check_a1d28a3cc3d7_60 e
example : tests check_a1d28a3cc3d7_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第二十三条（节选）　河湖管理范围、保护范围内依法修建的非河湖工程建筑物及其他设施，其产权单位或者管理单位应当定期检查、维护，
周期办理
-/
def check_67ba9cb96090_23 : Rule := ⟨.period, "河湖管理范围、保护范围内依法修建的非河湖工程建筑物及其他设施，其产权单位或者管理单位", "定期", "检查、维护"⟩
theorem rule_67ba9cb96090_23 (e : Evidence) :
    review check_67ba9cb96090_23 e = .complete ↔ fulfilled check_67ba9cb96090_23 e :=
  complete_iff check_67ba9cb96090_23 e
example : tests check_67ba9cb96090_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第七条（节选）　法律援助基金会应当按照章程的规定使用捐赠资金，
依指定依据办理
-/
def check_6e07009da71d_7 : Rule := ⟨.basis, "法律援助基金会", "按照章程的规定", "使用捐赠资金"⟩
theorem rule_6e07009da71d_7 (e : Evidence) :
    review check_6e07009da71d_7 e = .complete ↔ fulfilled check_6e07009da71d_7 e :=
  complete_iff check_6e07009da71d_7 e
example : tests check_6e07009da71d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第三十三条（节选）　受援人应当如实陈述与法律援助案件有关的情况，
如实提供
-/
def check_6e07009da71d_33 : Rule := ⟨.truthful, "受援人", "如实", "陈述与法律援助案件有关的情况"⟩
theorem rule_6e07009da71d_33 (e : Evidence) :
    review check_6e07009da71d_33 e = .complete ↔ fulfilled check_6e07009da71d_33 e :=
  complete_iff check_6e07009da71d_33 e
example : tests check_6e07009da71d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十三条（节选）　有关单位应当定期向市测绘行政主管部门汇交航空摄影资料副本。
周期办理
-/
def check_c48ba73bd3a9_13 : Rule := ⟨.period, "有关单位", "定期", "向市测绘行政主管部门汇交航空摄影资料副本"⟩
theorem rule_c48ba73bd3a9_13 (e : Evidence) :
    review check_c48ba73bd3a9_13 e = .complete ↔ fulfilled check_c48ba73bd3a9_13 e :=
  complete_iff check_c48ba73bd3a9_13 e
example : tests check_c48ba73bd3a9_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十九条（节选）　建设单位敷设和更新城市地下管线必须及时进行竣工测量。
及时办理
-/
def check_c48ba73bd3a9_19 : Rule := ⟨.time, "建设单位敷设和更新城市地下管线", "及时", "进行竣工测量"⟩
theorem rule_c48ba73bd3a9_19 (e : Evidence) :
    review check_c48ba73bd3a9_19 e = .complete ↔ fulfilled check_c48ba73bd3a9_19 e :=
  complete_iff check_c48ba73bd3a9_19 e
example : tests check_c48ba73bd3a9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第四十一条（节选）　食品生产加工、餐饮服务企业和单位食堂，应当按照有关规定对集烟罩、排油烟管道等集排油烟设施进行清洗。
依指定依据办理
-/
def check_e9ae54ac125c_41 : Rule := ⟨.basis, "食品生产加工、餐饮服务企业和单位食堂，", "按照有关规定", "对集烟罩、排油烟管道等集排油烟设施进行清洗"⟩
theorem rule_e9ae54ac125c_41 (e : Evidence) :
    review check_e9ae54ac125c_41 e = .complete ↔ fulfilled check_e9ae54ac125c_41 e :=
  complete_iff check_e9ae54ac125c_41 e
example : tests check_e9ae54ac125c_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十二条（节选）　任何单位发生火灾，必须立即组织力量扑救。
立即办理
-/
def check_e9ae54ac125c_72 : Rule := ⟨.time, "任何单位发生火灾，", "立即", "组织力量扑救"⟩
theorem rule_e9ae54ac125c_72 (e : Evidence) :
    review check_e9ae54ac125c_72 e = .complete ↔ fulfilled check_e9ae54ac125c_72 e :=
  complete_iff check_e9ae54ac125c_72 e
example : tests check_e9ae54ac125c_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第八十条（节选）　消防监管部门应当定期分析本地区火灾形势，
周期办理
-/
def check_e9ae54ac125c_80 : Rule := ⟨.period, "消防监管部门", "定期", "分析本地区火灾形势"⟩
theorem rule_e9ae54ac125c_80 (e : Evidence) :
    review check_e9ae54ac125c_80 e = .complete ↔ fulfilled check_e9ae54ac125c_80 e :=
  complete_iff check_e9ae54ac125c_80 e
example : tests check_e9ae54ac125c_80 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第八十七条（节选）　接到报告的人民政府应当及时核实情况，
及时办理
-/
def check_e9ae54ac125c_87 : Rule := ⟨.time, "接到报告的人民政府", "及时", "核实情况"⟩
theorem rule_e9ae54ac125c_87 (e : Evidence) :
    review check_e9ae54ac125c_87 e = .complete ↔ fulfilled check_e9ae54ac125c_87 e :=
  complete_iff check_e9ae54ac125c_87 e
example : tests check_e9ae54ac125c_87 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第四条（节选）　市人民政府应当定期对有关部门和区人民政府湿地保护目标完成情况进行考核。
周期办理
-/
def check_89753a224609_4 : Rule := ⟨.period, "市人民政府", "定期", "对有关部门和区人民政府湿地保护目标完成情况进行考核"⟩
theorem rule_89753a224609_4 (e : Evidence) :
    review check_89753a224609_4 e = .complete ↔ fulfilled check_89753a224609_4 e :=
  complete_iff check_89753a224609_4 e
example : tests check_89753a224609_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
