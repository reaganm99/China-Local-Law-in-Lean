import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三条（节选）　风景区的规划、保护、利用、服务和管理应当遵循科学规划、统一管理、严格保护、永续利用的原则，
并列原则核对
-/
def check_423e666bec29_3 : Rule := ⟨.principles, "风景区的规划、保护、利用、服务和管理", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_423e666bec29_3 (e : Evidence) :
    review check_423e666bec29_3 e = .unmet ↔ gap check_423e666bec29_3 e :=
  gap_iff check_423e666bec29_3 e
example : tests check_423e666bec29_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十条（节选）　风景区开展保护、利用、服务和管理工作应当遵循风景区总体规划、详细规划的要求。
规划方案核对
-/
def check_423e666bec29_10 : Rule := ⟨.planning, "风景区开展保护、利用、服务和管理工作", "遵循", "风景区总体规划、详细规划的要求", []⟩
theorem rule_423e666bec29_10 (e : Evidence) :
    review check_423e666bec29_10 e = .unmet ↔ gap check_423e666bec29_10 e :=
  gap_iff check_423e666bec29_10 e
example : tests check_423e666bec29_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第四条（节选）　人力资源市场建设应当坚持政府引导、市场运作、合理布局、规范有序的原则。
并列原则核对
-/
def check_c217686a9158_4 : Rule := ⟨.principles, "人力资源市场建设", "坚持", "政府引导", ["市场运作", "合理布局", "规范有序"]⟩
theorem rule_c217686a9158_4 (e : Evidence) :
    review check_c217686a9158_4 e = .unmet ↔ gap check_c217686a9158_4 e :=
  gap_iff check_c217686a9158_4 e
example : tests check_c217686a9158_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第九条（节选）　居住空间的人均使用面积和每个房间居住人数应当符合本市有关规定。
规定要求核对
-/
def check_6d3113ccfabc_9 : Rule := ⟨.provisions, "居住空间的人均使用面积和每个房间居住人数", "符合", "本市有关规定", []⟩
theorem rule_6d3113ccfabc_9 (e : Evidence) :
    review check_6d3113ccfabc_9 e = .unmet ↔ gap check_6d3113ccfabc_9 e :=
  gap_iff check_6d3113ccfabc_9 e
example : tests check_6d3113ccfabc_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第三条（节选）　本市供水用水应当遵循安全、节约、优质、高效的原则，
并列原则核对
-/
def check_91bbf04d9f30_3 : Rule := ⟨.principles, "本市供水用水", "遵循", "安全", ["节约", "优质", "高效"]⟩
theorem rule_91bbf04d9f30_3 (e : Evidence) :
    review check_91bbf04d9f30_3 e = .unmet ↔ gap check_91bbf04d9f30_3 e :=
  gap_iff check_91bbf04d9f30_3 e
example : tests check_91bbf04d9f30_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第二十二条（节选）　供水单位使用的净水剂、消毒剂等产品应当符合国家、省标准。
标准规范核对
-/
def check_91bbf04d9f30_22 : Rule := ⟨.technical, "供水单位使用的净水剂、消毒剂等产品", "符合", "国家、省标准", []⟩
theorem rule_91bbf04d9f30_22 (e : Evidence) :
    review check_91bbf04d9f30_22 e = .unmet ↔ gap check_91bbf04d9f30_22 e :=
  gap_iff check_91bbf04d9f30_22 e
example : tests check_91bbf04d9f30_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第三条（节选）　科技成果转化活动必须遵循自愿、互利、公平、诚实、信用的原则。
并列原则核对
-/
def check_ce65f8a77d3f_3 : Rule := ⟨.principles, "科技成果转化活动", "遵循", "自愿", ["互利", "公平", "诚实", "信用"]⟩
theorem rule_ce65f8a77d3f_3 (e : Evidence) :
    review check_ce65f8a77d3f_3 e = .unmet ↔ gap check_ce65f8a77d3f_3 e :=
  gap_iff check_ce65f8a77d3f_3 e
example : tests check_ce65f8a77d3f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十六条（节选）　公民进行健身活动，应当遵守健身活动场所的管理制度，
规定要求核对
-/
def check_bb68b8c52b37_26 : Rule := ⟨.provisions, "公民进行健身活动，", "遵守", "健身活动场所的管理制度", []⟩
theorem rule_bb68b8c52b37_26 (e : Evidence) :
    review check_bb68b8c52b37_26 e = .unmet ↔ gap check_bb68b8c52b37_26 e :=
  gap_iff check_bb68b8c52b37_26 e
example : tests check_bb68b8c52b37_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第十条（节选）　设立再生资源集散交易市场，应当符合城乡规划和市再生资源回收体系建设规划的布局要求，
规定要求核对
-/
def check_365204189779_10 : Rule := ⟨.provisions, "设立再生资源集散交易市场，", "符合", "城乡规划和市再生资源回收体系建设规划的布局要求", []⟩
theorem rule_365204189779_10 (e : Evidence) :
    review check_365204189779_10 e = .unmet ↔ gap check_365204189779_10 e :=
  gap_iff check_365204189779_10 e
example : tests check_365204189779_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第十一条（节选）　设立再生资源回收站（点），应当符合市再生资源回收体系建设规划的布局要求，
规定要求核对
-/
def check_365204189779_11 : Rule := ⟨.provisions, "设立再生资源回收站（点），", "符合", "市再生资源回收体系建设规划的布局要求", []⟩
theorem rule_365204189779_11 (e : Evidence) :
    review check_365204189779_11 e = .unmet ↔ gap check_365204189779_11 e :=
  gap_iff check_365204189779_11 e
example : tests check_365204189779_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二条（节选）　优秀历史建筑被确定为文物的，其保护还应当符合文物保护法律、法规的规定。
规定要求核对
-/
def check_a8199ea501d2_2 : Rule := ⟨.provisions, "优秀历史建筑被确定为文物的，其保护还", "符合", "文物保护法律、法规的规定", []⟩
theorem rule_a8199ea501d2_2 (e : Evidence) :
    review check_a8199ea501d2_2 e = .unmet ↔ gap check_a8199ea501d2_2 e :=
  gap_iff check_a8199ea501d2_2 e
example : tests check_a8199ea501d2_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三条（节选）　历史文化风貌街区和优秀历史建筑的保护，应当遵循统一规划、整体保护、合理利用、利用促进保护的原则。
并列原则核对
-/
def check_a8199ea501d2_3 : Rule := ⟨.principles, "历史文化风貌街区和优秀历史建筑的保护，", "遵循", "统一规划", ["整体保护", "合理利用", "利用促进保护"]⟩
theorem rule_a8199ea501d2_3 (e : Evidence) :
    review check_a8199ea501d2_3 e = .unmet ↔ gap check_a8199ea501d2_3 e :=
  gap_iff check_a8199ea501d2_3 e
example : tests check_a8199ea501d2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十条（节选）　优秀历史建筑的保护，应当符合保护优先、修旧如旧、安全适用的要求，
规定要求核对
-/
def check_a8199ea501d2_30 : Rule := ⟨.provisions, "优秀历史建筑的保护，", "符合", "保护优先、修旧如旧、安全适用的要求", []⟩
theorem rule_a8199ea501d2_30 (e : Evidence) :
    review check_a8199ea501d2_30 e = .unmet ↔ gap check_a8199ea501d2_30 e :=
  gap_iff check_a8199ea501d2_30 e
example : tests check_a8199ea501d2_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第十一条（节选）　涉及国家秘密的地质资料信息的汇交共享、保管、利用，应当符合有关法律、法规的规定。
规定要求核对
-/
def check_e1a445aef35f_11 : Rule := ⟨.provisions, "涉及国家秘密的地质资料信息的汇交共享、保管、利用，", "符合", "有关法律、法规的规定", []⟩
theorem rule_e1a445aef35f_11 (e : Evidence) :
    review check_e1a445aef35f_11 e = .unmet ↔ gap check_e1a445aef35f_11 e :=
  gap_iff check_e1a445aef35f_11 e
example : tests check_e1a445aef35f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第四十三条（节选）　开采地下水、地热水、矿泉水的单位和个人，应当遵守国家、省、市的有关规定，
规定要求核对
-/
def check_e1a445aef35f_43 : Rule := ⟨.provisions, "开采地下水、地热水、矿泉水的单位和个人，", "遵守", "国家、省、市的有关规定", []⟩
theorem rule_e1a445aef35f_43 (e : Evidence) :
    review check_e1a445aef35f_43 e = .unmet ↔ gap check_e1a445aef35f_43 e :=
  gap_iff check_e1a445aef35f_43 e
example : tests check_e1a445aef35f_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第七条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_052e8e0f0cf3_7 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "集约发展和先规划后建设"]⟩
theorem rule_052e8e0f0cf3_7 (e : Evidence) :
    review check_052e8e0f0cf3_7 e = .unmet ↔ gap check_052e8e0f0cf3_7 e :=
  gap_iff check_052e8e0f0cf3_7 e
example : tests check_052e8e0f0cf3_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第三十六条（节选）　建设项目应当符合控制性详细规划以及本市规划管理技术规定，
规定要求核对
-/
def check_052e8e0f0cf3_36 : Rule := ⟨.provisions, "建设项目", "符合", "控制性详细规划以及本市规划管理技术规定", []⟩
theorem rule_052e8e0f0cf3_36 (e : Evidence) :
    review check_052e8e0f0cf3_36 e = .unmet ↔ gap check_052e8e0f0cf3_36 e :=
  gap_iff check_052e8e0f0cf3_36 e
example : tests check_052e8e0f0cf3_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第六条（节选）　本市城市公共客运交通的营运活动，应当遵循统一规划、普遍服务、安全便捷、规范有序、公平竞争的原则。
并列原则核对
-/
def check_1af9c50b099a_6 : Rule := ⟨.principles, "本市城市公共客运交通的营运活动，", "遵循", "统一规划", ["普遍服务", "安全便捷", "规范有序", "公平竞争"]⟩
theorem rule_1af9c50b099a_6 (e : Evidence) :
    review check_1af9c50b099a_6 e = .unmet ↔ gap check_1af9c50b099a_6 e :=
  gap_iff check_1af9c50b099a_6 e
example : tests check_1af9c50b099a_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十六条（节选）　涉及历史文化名镇、名村以及古树名木的城市更新项目的实施，应当符合相关法律、法规的规定。
规定要求核对
-/
def check_88e8154fb0b1_36 : Rule := ⟨.provisions, "涉及历史文化名镇、名村以及古树名木的城市更新项目的实施，", "符合", "相关法律、法规的规定", []⟩
theorem rule_88e8154fb0b1_36 (e : Evidence) :
    review check_88e8154fb0b1_36 e = .unmet ↔ gap check_88e8154fb0b1_36 e :=
  gap_iff check_88e8154fb0b1_36 e
example : tests check_88e8154fb0b1_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十八条（节选）　城市更新项目应当符合现行的规划建设标准和规范。
规定要求核对
-/
def check_88e8154fb0b1_38 : Rule := ⟨.provisions, "城市更新项目", "符合", "现行的规划建设标准和规范", []⟩
theorem rule_88e8154fb0b1_38 (e : Evidence) :
    review check_88e8154fb0b1_38 e = .unmet ↔ gap check_88e8154fb0b1_38 e :=
  gap_iff check_88e8154fb0b1_38 e
example : tests check_88e8154fb0b1_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第九条（节选）　城市桥梁、隧道的规划与建设应当符合国家相关法律、法规的规定。
规定要求核对
-/
def check_3bfa5491c2b0_9 : Rule := ⟨.provisions, "城市桥梁、隧道的规划与建设", "符合", "国家相关法律、法规的规定", []⟩
theorem rule_3bfa5491c2b0_9 (e : Evidence) :
    review check_3bfa5491c2b0_9 e = .unmet ↔ gap check_3bfa5491c2b0_9 e :=
  gap_iff check_3bfa5491c2b0_9 e
example : tests check_3bfa5491c2b0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第十二条（节选）　用水计划的下达、核定和调整，应当遵循公开、公正、便民和效率的原则。
并列原则核对
-/
def check_6282b8a740fe_12 : Rule := ⟨.principles, "用水计划的下达、核定和调整，", "遵循", "公开", ["公正", "便民和效率"]⟩
theorem rule_6282b8a740fe_12 (e : Evidence) :
    review check_6282b8a740fe_12 e = .unmet ↔ gap check_6282b8a740fe_12 e :=
  gap_iff check_6282b8a740fe_12 e
example : tests check_6282b8a740fe_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三条（节选）　基本生态控制线的管理，应当遵循保护优先、严格管控、有序利用、绿色发展的原则，
并列原则核对
-/
def check_2d0221cc7fc0_3 : Rule := ⟨.principles, "基本生态控制线的管理，", "遵循", "保护优先", ["严格管控", "有序利用", "绿色发展"]⟩
theorem rule_2d0221cc7fc0_3 (e : Evidence) :
    review check_2d0221cc7fc0_3 e = .unmet ↔ gap check_2d0221cc7fc0_3 e :=
  gap_iff check_2d0221cc7fc0_3 e
example : tests check_2d0221cc7fc0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十五条（节选）　村庄建设应当遵循提升生态价值、控制建设规模的原则，
并列原则核对
-/
def check_2d0221cc7fc0_25 : Rule := ⟨.principles, "村庄建设", "遵循", "提升生态价值", ["控制建设规模"]⟩
theorem rule_2d0221cc7fc0_25 (e : Evidence) :
    review check_2d0221cc7fc0_25 e = .unmet ↔ gap check_2d0221cc7fc0_25 e :=
  gap_iff check_2d0221cc7fc0_25 e
example : tests check_2d0221cc7fc0_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第四条（节选）　客运出租汽车行业管理应当遵循科学规划、规范有序、安全营运、方便出行的原则。
并列原则核对
-/
def check_4def67cc9945_4 : Rule := ⟨.principles, "客运出租汽车行业管理", "遵循", "科学规划", ["规范有序", "安全营运", "方便出行"]⟩
theorem rule_4def67cc9945_4 (e : Evidence) :
    review check_4def67cc9945_4 e = .unmet ↔ gap check_4def67cc9945_4 e :=
  gap_iff check_4def67cc9945_4 e
example : tests check_4def67cc9945_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第十条（节选）　新城区发展区域性巡游车应当符合本市客运出租汽车行业发展规划，
规划方案核对
-/
def check_4def67cc9945_10 : Rule := ⟨.planning, "新城区发展区域性巡游车", "符合", "本市客运出租汽车行业发展规划", []⟩
theorem rule_4def67cc9945_10 (e : Evidence) :
    review check_4def67cc9945_10 e = .unmet ↔ gap check_4def67cc9945_10 e :=
  gap_iff check_4def67cc9945_10 e
example : tests check_4def67cc9945_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第十六条（节选）　本市建筑物、构筑物和设施应当符合国家和本市城市容貌标准。
标准规范核对
-/
def check_9ac0f760eb03_16 : Rule := ⟨.technical, "本市建筑物、构筑物和设施", "符合", "国家和本市城市容貌标准", []⟩
theorem rule_9ac0f760eb03_16 (e : Evidence) :
    review check_9ac0f760eb03_16 e = .unmet ↔ gap check_9ac0f760eb03_16 e :=
  gap_iff check_9ac0f760eb03_16 e
example : tests check_9ac0f760eb03_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第四十一条（节选）　市容环境卫生作业单位进行市容环境卫生作业服务，应当遵循国家和本市有关作业服务规范，
规定要求核对
-/
def check_9ac0f760eb03_41 : Rule := ⟨.provisions, "市容环境卫生作业单位进行市容环境卫生作业服务，", "遵循", "国家和本市有关作业服务规范", []⟩
theorem rule_9ac0f760eb03_41 (e : Evidence) :
    review check_9ac0f760eb03_41 e = .unmet ↔ gap check_9ac0f760eb03_41 e :=
  gap_iff check_9ac0f760eb03_41 e
example : tests check_9ac0f760eb03_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第四十五条（节选）　城市生活垃圾、建筑垃圾、粪便消纳场所应当符合环境卫生、环境保护和国土空间规划的要求，
规划方案核对
-/
def check_9ac0f760eb03_45 : Rule := ⟨.planning, "城市生活垃圾、建筑垃圾、粪便消纳场所", "符合", "环境卫生、环境保护和国土空间规划的要求", []⟩
theorem rule_9ac0f760eb03_45 (e : Evidence) :
    review check_9ac0f760eb03_45 e = .unmet ↔ gap check_9ac0f760eb03_45 e :=
  gap_iff check_9ac0f760eb03_45 e
example : tests check_9ac0f760eb03_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第三条（节选）　府澴河流域保护应当遵循生态优先、绿色发展、统筹协调、科学规划、系统治理的原则。
并列原则核对
-/
def check_adeab8e113c9_3 : Rule := ⟨.principles, "府澴河流域保护", "遵循", "生态优先", ["绿色发展", "统筹协调", "科学规划", "系统治理"]⟩
theorem rule_adeab8e113c9_3 (e : Evidence) :
    review check_adeab8e113c9_3 e = .unmet ↔ gap check_adeab8e113c9_3 e :=
  gap_iff check_adeab8e113c9_3 e
example : tests check_adeab8e113c9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第二十二条（节选）　利用非常规水源应当符合相应用途的水质标准。
标准规范核对
-/
def check_adeab8e113c9_22 : Rule := ⟨.technical, "利用非常规水源", "符合", "相应用途的水质标准", []⟩
theorem rule_adeab8e113c9_22 (e : Evidence) :
    review check_adeab8e113c9_22 e = .unmet ↔ gap check_adeab8e113c9_22 e :=
  gap_iff check_adeab8e113c9_22 e
example : tests check_adeab8e113c9_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第六条（节选）　新建建筑应当执行国家和省颁布的建筑节能标准。
标准规范核对
-/
def check_72b048b017f6_6 : Rule := ⟨.technical, "新建建筑", "执行", "国家和省颁布的建筑节能标准", []⟩
theorem rule_72b048b017f6_6 (e : Evidence) :
    review check_72b048b017f6_6 e = .unmet ↔ gap check_72b048b017f6_6 e :=
  gap_iff check_72b048b017f6_6 e
example : tests check_72b048b017f6_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第十七条（节选）　托育服务组织的场所选址、设施设备、装饰装修等，应当符合相关安全、消防、卫生和环保等要求，
规定要求核对
-/
def check_a361da0f0272_17 : Rule := ⟨.provisions, "托育服务组织的场所选址、设施设备、装饰装修等，", "符合", "相关安全、消防、卫生和环保等要求", []⟩
theorem rule_a361da0f0272_17 (e : Evidence) :
    review check_a361da0f0272_17 e = .unmet ↔ gap check_a361da0f0272_17 e :=
  gap_iff check_a361da0f0272_17 e
example : tests check_a361da0f0272_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第六条（节选）　饲养宠物应当遵守市容环境卫生管理和养犬管理有关规定，
规定要求核对
-/
def check_5d0326d43d71_6 : Rule := ⟨.provisions, "饲养宠物", "遵守", "市容环境卫生管理和养犬管理有关规定", []⟩
theorem rule_5d0326d43d71_6 (e : Evidence) :
    review check_5d0326d43d71_6 e = .unmet ↔ gap check_5d0326d43d71_6 e :=
  gap_iff check_5d0326d43d71_6 e
example : tests check_5d0326d43d71_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三条（节选）　本市旅游业发展应当遵循统一规划、可持续发展的原则，
并列原则核对
-/
def check_8ae7d6606ffe_3 : Rule := ⟨.principles, "本市旅游业发展", "遵循", "统一规划", ["可持续发展"]⟩
theorem rule_8ae7d6606ffe_3 (e : Evidence) :
    review check_8ae7d6606ffe_3 e = .unmet ↔ gap check_8ae7d6606ffe_3 e :=
  gap_iff check_8ae7d6606ffe_3 e
example : tests check_8ae7d6606ffe_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第二十五条（节选）　新建、改建、扩建旅游项目，应当符合旅游发展规划；
规划方案核对
-/
def check_8ae7d6606ffe_25 : Rule := ⟨.planning, "新建、改建、扩建旅游项目，", "符合", "旅游发展规划", []⟩
theorem rule_8ae7d6606ffe_25 (e : Evidence) :
    review check_8ae7d6606ffe_25 e = .unmet ↔ gap check_8ae7d6606ffe_25 e :=
  gap_iff check_8ae7d6606ffe_25 e
example : tests check_8ae7d6606ffe_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十四条（节选）　旅游客运企业用于旅游经营活动的车辆应当符合国家标准，
标准规范核对
-/
def check_8ae7d6606ffe_34 : Rule := ⟨.technical, "旅游客运企业用于旅游经营活动的车辆", "符合", "国家标准", []⟩
theorem rule_8ae7d6606ffe_34 (e : Evidence) :
    review check_8ae7d6606ffe_34 e = .unmet ↔ gap check_8ae7d6606ffe_34 e :=
  gap_iff check_8ae7d6606ffe_34 e
example : tests check_8ae7d6606ffe_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第十五条（节选）　在本市销售、使用的车用燃料应当符合本市执行的标准。
标准规范核对
-/
def check_3e1c0df76e8c_15 : Rule := ⟨.technical, "在本市销售、使用的车用燃料", "符合", "本市执行的标准", []⟩
theorem rule_3e1c0df76e8c_15 (e : Evidence) :
    review check_3e1c0df76e8c_15 e = .unmet ↔ gap check_3e1c0df76e8c_15 e :=
  gap_iff check_3e1c0df76e8c_15 e
example : tests check_3e1c0df76e8c_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十一条（节选）　重大基础设施项目的选址和建设，应当符合气象灾害防御规划的要求。
规划方案核对
-/
def check_319b0441d5e1_11 : Rule := ⟨.planning, "重大基础设施项目的选址和建设，", "符合", "气象灾害防御规划的要求", []⟩
theorem rule_319b0441d5e1_11 (e : Evidence) :
    review check_319b0441d5e1_11 e = .unmet ↔ gap check_319b0441d5e1_11 e :=
  gap_iff check_319b0441d5e1_11 e
example : tests check_319b0441d5e1_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第七条（节选）　编制水资源保护规划应当遵循保护优先、合理利用的原则，
并列原则核对
-/
def check_41e768e84e07_7 : Rule := ⟨.principles, "编制水资源保护规划", "遵循", "保护优先", ["合理利用"]⟩
theorem rule_41e768e84e07_7 (e : Evidence) :
    review check_41e768e84e07_7 e = .unmet ↔ gap check_41e768e84e07_7 e :=
  gap_iff check_41e768e84e07_7 e
example : tests check_41e768e84e07_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第七条（节选）　从事测绘活动应当遵守保密法律、法规的规定，
规定要求核对
-/
def check_b34aa2023799_7 : Rule := ⟨.provisions, "从事测绘活动", "遵守", "保密法律、法规的规定", []⟩
theorem rule_b34aa2023799_7 (e : Evidence) :
    review check_b34aa2023799_7 e = .unmet ↔ gap check_b34aa2023799_7 e :=
  gap_iff check_b34aa2023799_7 e
example : tests check_b34aa2023799_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第十条（节选）　测制本市基本地形图，应当执行本市基本地形图比例尺系列和分幅标准。
标准规范核对
-/
def check_b34aa2023799_10 : Rule := ⟨.technical, "测制本市基本地形图，", "执行", "本市基本地形图比例尺系列和分幅标准", []⟩
theorem rule_b34aa2023799_10 (e : Evidence) :
    review check_b34aa2023799_10 e = .unmet ↔ gap check_b34aa2023799_10 e :=
  gap_iff check_b34aa2023799_10 e
example : tests check_b34aa2023799_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第九条（节选）　新（改、扩）建燃气工程应当符合市、区燃气发展规划。
规划方案核对
-/
def check_6d4f35d209c5_9 : Rule := ⟨.planning, "新（改、扩）建燃气工程", "符合", "市、区燃气发展规划", []⟩
theorem rule_6d4f35d209c5_9 (e : Evidence) :
    review check_6d4f35d209c5_9 e = .unmet ↔ gap check_6d4f35d209c5_9 e :=
  gap_iff check_6d4f35d209c5_9 e
example : tests check_6d4f35d209c5_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第十五条（节选）　设立燃气供气场站（包括液化石油气储配站、瓶装液化石油气供应站、燃气车船加气站等），还应当符合本市燃气供气场站设置技术规定。
规定要求核对
-/
def check_6d4f35d209c5_15 : Rule := ⟨.provisions, "设立燃气供气场站（包括液化石油气储配站、瓶装液化石油气供应站、燃气车船加气站等），还", "符合", "本市燃气供气场站设置技术规定", []⟩
theorem rule_6d4f35d209c5_15 (e : Evidence) :
    review check_6d4f35d209c5_15 e = .unmet ↔ gap check_6d4f35d209c5_15 e :=
  gap_iff check_6d4f35d209c5_15 e
example : tests check_6d4f35d209c5_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第二十四条（节选）　在本市生产、销售的燃气器具应当符合国家产品质量标准。
标准规范核对
-/
def check_6d4f35d209c5_24 : Rule := ⟨.technical, "在本市生产、销售的燃气器具", "符合", "国家产品质量标准", []⟩
theorem rule_6d4f35d209c5_24 (e : Evidence) :
    review check_6d4f35d209c5_24 e = .unmet ↔ gap check_6d4f35d209c5_24 e :=
  gap_iff check_6d4f35d209c5_24 e
example : tests check_6d4f35d209c5_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五十九条（节选）　住宅专项维修资金的管理，应当遵循业主共有、统一交存、专户存储、业主决策、专款专用、政府监管的原则。
并列原则核对
-/
def check_e20e554c4e88_59 : Rule := ⟨.principles, "住宅专项维修资金的管理，", "遵循", "业主共有", ["统一交存", "专户存储", "业主决策", "专款专用", "政府监管"]⟩
theorem rule_e20e554c4e88_59 (e : Evidence) :
    review check_e20e554c4e88_59 e = .unmet ↔ gap check_e20e554c4e88_59 e :=
  gap_iff check_e20e554c4e88_59 e
example : tests check_e20e554c4e88_59 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第六十七条（节选）　利用共用部位、共用设施设备进行经营的，应当符合法律、法规和管理规约的规定，
规定要求核对
-/
def check_e20e554c4e88_67 : Rule := ⟨.provisions, "利用共用部位、共用设施设备进行经营的，", "符合", "法律、法规和管理规约的规定", []⟩
theorem rule_e20e554c4e88_67 (e : Evidence) :
    review check_e20e554c4e88_67 e = .unmet ↔ gap check_e20e554c4e88_67 e :=
  gap_iff check_e20e554c4e88_67 e
example : tests check_e20e554c4e88_67 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第二十条（节选）　临床用血的包装、储存、运输，应当符合国家规定的卫生标准和要求。
规定要求核对
-/
def check_6e3473c9354e_20 : Rule := ⟨.provisions, "临床用血的包装、储存、运输，", "符合", "国家规定的卫生标准和要求", []⟩
theorem rule_6e3473c9354e_20 (e : Evidence) :
    review check_6e3473c9354e_20 e = .unmet ↔ gap check_6e3473c9354e_20 e :=
  gap_iff check_6e3473c9354e_20 e
example : tests check_6e3473c9354e_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第二条（节选）　本市生产和销售的蔬菜应当符合国家规定的蔬菜农药残留标准。
标准规范核对
-/
def check_640f15fe7b1d_2 : Rule := ⟨.technical, "本市生产和销售的蔬菜", "符合", "国家规定的蔬菜农药残留标准", []⟩
theorem rule_640f15fe7b1d_2 (e : Evidence) :
    review check_640f15fe7b1d_2 e = .unmet ↔ gap check_640f15fe7b1d_2 e :=
  gap_iff check_640f15fe7b1d_2 e
example : tests check_640f15fe7b1d_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三条（节选）　轨道交通是社会公用事业，应当遵循统一规划、优先发展、多元投资、规范运营、安全便捷的原则。
并列原则核对
-/
def check_172e9ad8f38b_3 : Rule := ⟨.principles, "轨道交通是社会公用事业，", "遵循", "统一规划", ["优先发展", "多元投资", "规范运营", "安全便捷"]⟩
theorem rule_172e9ad8f38b_3 (e : Evidence) :
    review check_172e9ad8f38b_3 e = .unmet ↔ gap check_172e9ad8f38b_3 e :=
  gap_iff check_172e9ad8f38b_3 e
example : tests check_172e9ad8f38b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十四条（节选）　轨道交通物业综合开发利用应当符合城市总体规划和轨道交通线路综合规划。
规划方案核对
-/
def check_172e9ad8f38b_14 : Rule := ⟨.planning, "轨道交通物业综合开发利用", "符合", "城市总体规划和轨道交通线路综合规划", []⟩
theorem rule_172e9ad8f38b_14 (e : Evidence) :
    review check_172e9ad8f38b_14 e = .unmet ↔ gap check_172e9ad8f38b_14 e :=
  gap_iff check_172e9ad8f38b_14 e
example : tests check_172e9ad8f38b_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十六条（节选）　轨道交通建设应当遵守国家基本建设项目管理规定，
规定要求核对
-/
def check_172e9ad8f38b_16 : Rule := ⟨.provisions, "轨道交通建设", "遵守", "国家基本建设项目管理规定", []⟩
theorem rule_172e9ad8f38b_16 (e : Evidence) :
    review check_172e9ad8f38b_16 e = .unmet ↔ gap check_172e9ad8f38b_16 e :=
  gap_iff check_172e9ad8f38b_16 e
example : tests check_172e9ad8f38b_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十七条（节选）　轨道交通工程建设项目的勘察、设计、施工、监理，应当符合国家规定的技术标准，
标准规范核对
-/
def check_172e9ad8f38b_17 : Rule := ⟨.technical, "轨道交通工程建设项目的勘察、设计、施工、监理，", "符合", "国家规定的技术标准", []⟩
theorem rule_172e9ad8f38b_17 (e : Evidence) :
    review check_172e9ad8f38b_17 e = .unmet ↔ gap check_172e9ad8f38b_17 e :=
  gap_iff check_172e9ad8f38b_17 e
example : tests check_172e9ad8f38b_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第七条（节选）　急救站的设置应当符合国家规定的标准。
标准规范核对
-/
def check_be3d90d59304_7 : Rule := ⟨.technical, "急救站的设置", "符合", "国家规定的标准", []⟩
theorem rule_be3d90d59304_7 (e : Evidence) :
    review check_be3d90d59304_7 e = .unmet ↔ gap check_be3d90d59304_7 e :=
  gap_iff check_be3d90d59304_7 e
example : tests check_be3d90d59304_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
