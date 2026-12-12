import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十八条（节选）　市、县（市）区、乡（镇）人民政府应当制定园艺特色产业发展规划，发展鲜食玉米、蔬菜、瓜果、食用菌、苗木花卉、中药材等特色产业，支持发展设施农业。
并列三项任务
-/
def check_d99aee4c0f45_18 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", "制定园艺特色产业发展规划", "发展鲜食玉米、蔬菜、瓜果、食用菌、苗木花卉、中药材等特色产业", ["支持发展设施农业"]⟩
theorem rule_d99aee4c0f45_18 (x : Record) :
    review check_d99aee4c0f45_18 x = .missing ↔ gap check_d99aee4c0f45_18 x :=
  missing_iff check_d99aee4c0f45_18 x
example : tests check_d99aee4c0f45_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十四条（节选）　市、县（市）区人民政府应当完善农产品质量安全标准体系，推进产地环境、生产过程、产品质量、包装标识等全流程标准化。
并列两项任务
-/
def check_d99aee4c0f45_24 : Rule := ⟨"市、县（市）区人民政府", "完善农产品质量安全标准体系", "推进产地环境、生产过程、产品质量、包装标识等全流程标准化", []⟩
theorem rule_d99aee4c0f45_24 (x : Record) :
    review check_d99aee4c0f45_24 x = .missing ↔ gap check_d99aee4c0f45_24 x :=
  missing_iff check_d99aee4c0f45_24 x
example : tests check_d99aee4c0f45_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十九条（节选）　市、县（市）区、乡（镇）人民政府应当健全农村公路县（市）、乡（镇）、村三级建设、管理和养护体系，完善农村公路资金保障机制，实施农村公路路网升级工程，提升路网互联互通水平、通达深度和覆盖广度。
并列四项任务
-/
def check_d99aee4c0f45_29 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", "健全农村公路县（市）、乡（镇）、村三级建设、管理和养护体系", "完善农村公路资金保障机制", ["实施农村公路路网升级工程", "提升路网互联互通水平、通达深度和覆盖广度"]⟩
theorem rule_d99aee4c0f45_29 (x : Record) :
    review check_d99aee4c0f45_29 x = .missing ↔ gap check_d99aee4c0f45_29 x :=
  missing_iff check_d99aee4c0f45_29 x
example : tests check_d99aee4c0f45_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十一条（节选）　市、县（市）区人民政府应当组织实施乡村数字基础设施提升工程，推进农村新一代移动通信网、农业物联网等新型数字基础设施建设，提升乡村光纤网络、移动网络建设水平和覆盖质量，加快农村交通、电力、水利等传统基础设施的数字化改造。
并列四项任务
-/
def check_d99aee4c0f45_31 : Rule := ⟨"市、县（市）区人民政府", "组织实施乡村数字基础设施提升工程", "推进农村新一代移动通信网、农业物联网等新型数字基础设施建设", ["提升乡村光纤网络、移动网络建设水平和覆盖质量", "加快农村交通、电力、水利等传统基础设施的数字化改造"]⟩
theorem rule_d99aee4c0f45_31 (x : Record) :
    review check_d99aee4c0f45_31 x = .missing ↔ gap check_d99aee4c0f45_31 x :=
  missing_iff check_d99aee4c0f45_31 x
example : tests check_d99aee4c0f45_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十三条（节选）　市、县（市）区、乡（镇）人民政府应当实施国土综合整治和生态修复，实施河长制、湖长制、林长制、田长制，加强松花江、辽河、饮马河、拉林河、伊通河等我市流域水生态保护和修复，改善乡村生态环境。
并列四项任务
-/
def check_d99aee4c0f45_33 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", "实施国土综合整治和生态修复", "实施河长制、湖长制、林长制、田长制", ["加强松花江、辽河、饮马河、拉林河、伊通河等我市流域水生态保护和修复", "改善乡村生态环境"]⟩
theorem rule_d99aee4c0f45_33 (x : Record) :
    review check_d99aee4c0f45_33 x = .missing ↔ gap check_d99aee4c0f45_33 x :=
  missing_iff check_d99aee4c0f45_33 x
example : tests check_d99aee4c0f45_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十八条（节选）　市、县（市）区人民政府应当完善城乡统筹的社会保障制度，健全城乡居民基本养老保险、基本医疗保险和大病保险。
并列两项任务
-/
def check_d99aee4c0f45_38 : Rule := ⟨"市、县（市）区人民政府", "完善城乡统筹的社会保障制度", "健全城乡居民基本养老保险、基本医疗保险和大病保险", []⟩
theorem rule_d99aee4c0f45_38 (x : Record) :
    review check_d99aee4c0f45_38 x = .missing ↔ gap check_d99aee4c0f45_38 x :=
  missing_iff check_d99aee4c0f45_38 x
example : tests check_d99aee4c0f45_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十二条（节选）　市、县（市）区、乡（镇）人民政府应当推进法治乡村建设，开展民主法治示范村创建和法治宣传教育。
并列两项任务
-/
def check_d99aee4c0f45_42 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", "推进法治乡村建设", "开展民主法治示范村创建和法治宣传教育", []⟩
theorem rule_d99aee4c0f45_42 (x : Record) :
    review check_d99aee4c0f45_42 x = .missing ↔ gap check_d99aee4c0f45_42 x :=
  missing_iff check_d99aee4c0f45_42 x
example : tests check_d99aee4c0f45_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十七条（节选）　市、县（市）区、乡（镇）人民政府应当完善乡村公共文化基础设施，建设乡镇综合文化站和村级文化中心，加强基层文化队伍建设，鼓励和引导企业家、文化工作者、退休人员、文化志愿者等参与乡村文化建设。
并列四项任务
-/
def check_d99aee4c0f45_47 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", "完善乡村公共文化基础设施", "建设乡镇综合文化站和村级文化中心", ["加强基层文化队伍建设", "鼓励和引导企业家、文化工作者、退休人员、文化志愿者等参与乡村文化建设"]⟩
theorem rule_d99aee4c0f45_47 (x : Record) :
    review check_d99aee4c0f45_47 x = .missing ↔ gap check_d99aee4c0f45_47 x :=
  missing_iff check_d99aee4c0f45_47 x
example : tests check_d99aee4c0f45_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十一条（节选）　市、县（市）区人民政府应当建立健全各类人才返乡入乡激励机制，支持教育、科技、文化旅游、医疗卫生、规划建设、法律服务等方面的人才返乡入乡服务乡村振兴事业，鼓励企业家、党政干部、专家学者等人才回乡服务。
并列三项任务
-/
def check_d99aee4c0f45_51 : Rule := ⟨"市、县（市）区人民政府", "建立健全各类人才返乡入乡激励机制", "支持教育、科技、文化旅游、医疗卫生、规划建设、法律服务等方面的人才返乡入乡服务乡村振兴事业", ["鼓励企业家、党政干部、专家学者等人才回乡服务"]⟩
theorem rule_d99aee4c0f45_51 (x : Record) :
    review check_d99aee4c0f45_51 x = .missing ↔ gap check_d99aee4c0f45_51 x :=
  missing_iff check_d99aee4c0f45_51 x
example : tests check_d99aee4c0f45_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十三条（节选）　市、县（市）区人民政府应当实施高层次人才引进计划，引进、集聚海内外战略科学家、科技领军人才、企业家人才、高技能人才和高水平创新团队。
并列两项任务
-/
def check_fd0676113048_13 : Rule := ⟨"市、县（市）区人民政府", "实施高层次人才引进计划", "引进、集聚海内外战略科学家、科技领军人才、企业家人才、高技能人才和高水平创新团队", []⟩
theorem rule_fd0676113048_13 (x : Record) :
    review check_fd0676113048_13 x = .missing ↔ gap check_fd0676113048_13 x :=
  missing_iff check_fd0676113048_13 x
example : tests check_fd0676113048_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十三条（节选）　市、县（市）区人民政府应当加强人才综合服务体系建设，设立人才服务机构，建立人才服务权力清单和责任清单，健全人才服务保障体制机制，提高人才服务水平，优化人才发展环境。
并列六项任务
-/
def check_fd0676113048_53 : Rule := ⟨"市、县（市）区人民政府", "加强人才综合服务体系建设", "设立人才服务机构", ["建立人才服务权力清单和责任清单", "健全人才服务保障体制机制", "提高人才服务水平", "优化人才发展环境"]⟩
theorem rule_fd0676113048_53 (x : Record) :
    review check_fd0676113048_53 x = .missing ↔ gap check_fd0676113048_53 x :=
  missing_iff check_fd0676113048_53 x
example : tests check_fd0676113048_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十九条（节选）　市、县（市）区人民政府应当加强法治化营商环境建设，保障企业合法权益。
并列两项任务
-/
def check_fd0676113048_59 : Rule := ⟨"市、县（市）区人民政府", "加强法治化营商环境建设", "保障企业合法权益", []⟩
theorem rule_fd0676113048_59 (x : Record) :
    review check_fd0676113048_59 x = .missing ↔ gap check_fd0676113048_59 x :=
  missing_iff check_fd0676113048_59 x
example : tests check_fd0676113048_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四十一条（节选）　市、县（市）区人民政府及其有关部门应当推进土地、人力资源、资本、技术、数据等要素市场化配置改革，健全要素市场运行机制，完善要素交易规则和服务体系，促进要素自由流动，提高要素配置效率。
并列五项任务
-/
def check_45549668c7df_41 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "推进土地、人力资源、资本、技术、数据等要素市场化配置改革", "健全要素市场运行机制", ["完善要素交易规则和服务体系", "促进要素自由流动", "提高要素配置效率"]⟩
theorem rule_45549668c7df_41 (x : Record) :
    review check_45549668c7df_41 x = .missing ↔ gap check_45549668c7df_41 x :=
  missing_iff check_45549668c7df_41 x
example : tests check_45549668c7df_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四十四条（节选）　市、县（市）区人民政府应当培育和发展数字经济新产业、新业态和新模式，支持构建农业、工业、商业、交通、文化、金融、能源、城市管理、公共服务等领域基础支撑平台和应用系统，引导数字经济和实体经济深度融合，构建数字经济的生态系统。
并列四项任务
-/
def check_45549668c7df_44 : Rule := ⟨"市、县（市）区人民政府", "培育和发展数字经济新产业、新业态和新模式", "支持构建农业、工业、商业、交通、文化、金融、能源、城市管理、公共服务等领域基础支撑平台和应用系统", ["引导数字经济和实体经济深度融合", "构建数字经济的生态系统"]⟩
theorem rule_45549668c7df_44 (x : Record) :
    review check_45549668c7df_44 x = .missing ↔ gap check_45549668c7df_44 x :=
  missing_iff check_45549668c7df_44 x
example : tests check_45549668c7df_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第五十三条（节选）　知识产权主管部门应当构建知识产权公共服务体系，建立健全知识产权保护体系；
并列两项任务
-/
def check_45549668c7df_53 : Rule := ⟨"知识产权主管部门", "构建知识产权公共服务体系", "建立健全知识产权保护体系", []⟩
theorem rule_45549668c7df_53 (x : Record) :
    review check_45549668c7df_53 x = .missing ↔ gap check_45549668c7df_53 x :=
  missing_iff check_45549668c7df_53 x
example : tests check_45549668c7df_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第五十四条（节选）　市、县（市）区人民政府及其有关部门应当完善人力资源管理服务，促进人力资源合理流动和优化配置，保障经营主体用工稳定。
并列三项任务
-/
def check_45549668c7df_54 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "完善人力资源管理服务", "促进人力资源合理流动和优化配置", ["保障经营主体用工稳定"]⟩
theorem rule_45549668c7df_54 (x : Record) :
    review check_45549668c7df_54 x = .missing ↔ gap check_45549668c7df_54 x :=
  missing_iff check_45549668c7df_54 x
example : tests check_45549668c7df_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六十一条（节选）　市、县（市）区人民政府应当完善交通基础设施布局，推动区域交通一体化，健全立体式综合交通网络，优化城市交通出行结构，提升交通运输质量、效率、安全度、便捷度。
并列五项任务
-/
def check_45549668c7df_61 : Rule := ⟨"市、县（市）区人民政府", "完善交通基础设施布局", "推动区域交通一体化", ["健全立体式综合交通网络", "优化城市交通出行结构", "提升交通运输质量、效率、安全度、便捷度"]⟩
theorem rule_45549668c7df_61 (x : Record) :
    review check_45549668c7df_61 x = .missing ↔ gap check_45549668c7df_61 x :=
  missing_iff check_45549668c7df_61 x
example : tests check_45549668c7df_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六十二条（节选）　市、县（市）区人民政府应当加强社会治理工作，提升社会治理能力，完善社会治理体系，建设平安稳定的社会环境。
并列四项任务
-/
def check_45549668c7df_62 : Rule := ⟨"市、县（市）区人民政府", "加强社会治理工作", "提升社会治理能力", ["完善社会治理体系", "建设平安稳定的社会环境"]⟩
theorem rule_45549668c7df_62 (x : Record) :
    review check_45549668c7df_62 x = .missing ↔ gap check_45549668c7df_62 x :=
  missing_iff check_45549668c7df_62 x
example : tests check_45549668c7df_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六十四条（节选）　市、县（市）区人民政府及其有关部门应当加强社会信用体系建设，推动信用信息深度开发利用，提升信用服务水平。
并列三项任务
-/
def check_45549668c7df_64 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "加强社会信用体系建设", "推动信用信息深度开发利用", ["提升信用服务水平"]⟩
theorem rule_45549668c7df_64 (x : Record) :
    review check_45549668c7df_64 x = .missing ↔ gap check_45549668c7df_64 x :=
  missing_iff check_45549668c7df_64 x
example : tests check_45549668c7df_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第七条（节选）　市、县（市）区人民政府应当组织制定供水突发事件应急预案，建立应急救援体系。
并列两项任务
-/
def check_7b8391d0e3f8_7 : Rule := ⟨"市、县（市）区人民政府", "组织制定供水突发事件应急预案", "建立应急救援体系", []⟩
theorem rule_7b8391d0e3f8_7 (x : Record) :
    review check_7b8391d0e3f8_7 x = .missing ↔ gap check_7b8391d0e3f8_7 x :=
  missing_iff check_7b8391d0e3f8_7 x
example : tests check_7b8391d0e3f8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第五十条（节选）　市、县（市）区人民政府应当加大对农村饮用水安全工程建设和运行管理的资金投入，保障农村饮用水供水安全。
并列两项任务
-/
def check_7b8391d0e3f8_50 : Rule := ⟨"市、县（市）区人民政府", "加大对农村饮用水安全工程建设和运行管理的资金投入", "保障农村饮用水供水安全", []⟩
theorem rule_7b8391d0e3f8_50 (x : Record) :
    review check_7b8391d0e3f8_50 x = .missing ↔ gap check_7b8391d0e3f8_50 x :=
  missing_iff check_7b8391d0e3f8_50 x
example : tests check_7b8391d0e3f8_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十二条（节选）　市、县（市）区人民政府应当加强中小企业人才支持，建立和完善市场化的人才发现和引进机制，吸引各类科技人才来本市创业创新。
并列三项任务
-/
def check_4fb0b796d6ac_22 : Rule := ⟨"市、县（市）区人民政府", "加强中小企业人才支持", "建立和完善市场化的人才发现和引进机制", ["吸引各类科技人才来本市创业创新"]⟩
theorem rule_4fb0b796d6ac_22 (x : Record) :
    review check_4fb0b796d6ac_22 x = .missing ↔ gap check_4fb0b796d6ac_22 x :=
  missing_iff check_4fb0b796d6ac_22 x
example : tests check_4fb0b796d6ac_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十六条（节选）　市、县（市）区人民政府及其有关部门应当推动中小企业集约集聚，加快汽车、高端装备、农产品加工、光电信息、生物医药等中小企业产业集群壮大，提升中小企业产业集群专业化、特色化发展水平。
并列三项任务
-/
def check_4fb0b796d6ac_26 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "推动中小企业集约集聚", "加快汽车、高端装备、农产品加工、光电信息、生物医药等中小企业产业集群壮大", ["提升中小企业产业集群专业化、特色化发展水平"]⟩
theorem rule_4fb0b796d6ac_26 (x : Record) :
    review check_4fb0b796d6ac_26 x = .missing ↔ gap check_4fb0b796d6ac_26 x :=
  missing_iff check_4fb0b796d6ac_26 x
example : tests check_4fb0b796d6ac_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对养犬管理工作的领导，建立养犬管理工作部门联动机制，协调解决养犬管理工作中的问题，保障养犬管理所需的人员、经费、场所、装备设施。
并列四项任务
-/
def check_f608e370159b_4 : Rule := ⟨"市、县（市）区人民政府", "加强对养犬管理工作的领导", "建立养犬管理工作部门联动机制", ["协调解决养犬管理工作中的问题", "保障养犬管理所需的人员、经费、场所、装备设施"]⟩
theorem rule_f608e370159b_4 (x : Record) :
    review check_f608e370159b_4 x = .missing ↔ gap check_f608e370159b_4 x :=
  missing_iff check_f608e370159b_4 x
example : tests check_f608e370159b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对养老服务工作的组织领导，建立养老服务联席会议制度，统筹推进协调本行政区域内养老服务工作；
并列三项任务
-/
def check_1f7058b70cb9_4 : Rule := ⟨"市、县（市）区人民政府", "加强对养老服务工作的组织领导", "建立养老服务联席会议制度", ["统筹推进协调本行政区域内养老服务工作"]⟩
theorem rule_1f7058b70cb9_4 (x : Record) :
    review check_1f7058b70cb9_4 x = .missing ↔ gap check_1f7058b70cb9_4 x :=
  missing_iff check_1f7058b70cb9_4 x
example : tests check_1f7058b70cb9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十条（节选）　市、县（市）区人民政府应当完善居家社区养老服务政策和基本公共服务，加强对居家社区养老服务工作的统筹协调，支持企事业单位、社会组织等为老年人提供多样化居家社区养老服务。
并列三项任务
-/
def check_1f7058b70cb9_20 : Rule := ⟨"市、县（市）区人民政府", "完善居家社区养老服务政策和基本公共服务", "加强对居家社区养老服务工作的统筹协调", ["支持企事业单位、社会组织等为老年人提供多样化居家社区养老服务"]⟩
theorem rule_1f7058b70cb9_20 (x : Record) :
    review check_1f7058b70cb9_20 x = .missing ↔ gap check_1f7058b70cb9_20 x :=
  missing_iff check_1f7058b70cb9_20 x
example : tests check_1f7058b70cb9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十一条（节选）　市、县（市）区人民政府应当健全居家社区养老服务网络，指导乡（镇）人民政府、街道办事处开展居家社区养老服务工作。
并列两项任务
-/
def check_1f7058b70cb9_21 : Rule := ⟨"市、县（市）区人民政府", "健全居家社区养老服务网络", "指导乡（镇）人民政府、街道办事处开展居家社区养老服务工作", []⟩
theorem rule_1f7058b70cb9_21 (x : Record) :
    review check_1f7058b70cb9_21 x = .missing ↔ gap check_1f7058b70cb9_21 x :=
  missing_iff check_1f7058b70cb9_21 x
example : tests check_1f7058b70cb9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第四十七条（节选）　市、县（市）区人民政府应当推进养老机构责任保险工作，引导和鼓励养老机构购买责任保险，构建养老机构风险分担机制。
并列三项任务
-/
def check_1f7058b70cb9_47 : Rule := ⟨"市、县（市）区人民政府", "推进养老机构责任保险工作", "引导和鼓励养老机构购买责任保险", ["构建养老机构风险分担机制"]⟩
theorem rule_1f7058b70cb9_47 (x : Record) :
    review check_1f7058b70cb9_47 x = .missing ↔ gap check_1f7058b70cb9_47 x :=
  missing_iff check_1f7058b70cb9_47 x
example : tests check_1f7058b70cb9_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五十条（节选）　卫生健康部门应当完善基层医疗卫生服务网络，加快推进医疗卫生服务进入社区（村）和居民家庭，提供医疗、护理服务；
并列三项任务
-/
def check_1f7058b70cb9_50 : Rule := ⟨"卫生健康部门", "完善基层医疗卫生服务网络", "加快推进医疗卫生服务进入社区（村）和居民家庭", ["提供医疗、护理服务"]⟩
theorem rule_1f7058b70cb9_50 (x : Record) :
    review check_1f7058b70cb9_50 x = .missing ↔ gap check_1f7058b70cb9_50 x :=
  missing_iff check_1f7058b70cb9_50 x
example : tests check_1f7058b70cb9_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五十四条（节选）　市、县（市）区人民政府应当支持发展面向失能失智老年人提供专业护理服务的养老机构，增加护理型养老床位有效供给。
并列两项任务
-/
def check_1f7058b70cb9_54 : Rule := ⟨"市、县（市）区人民政府", "支持发展面向失能失智老年人提供专业护理服务的养老机构", "增加护理型养老床位有效供给", []⟩
theorem rule_1f7058b70cb9_54 (x : Record) :
    review check_1f7058b70cb9_54 x = .missing ↔ gap check_1f7058b70cb9_54 x :=
  missing_iff check_1f7058b70cb9_54 x
example : tests check_1f7058b70cb9_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五十八条（节选）　市、县（市）区人民政府应当健全养老服务人才引进、培养、管理使用、岗位晋升、激励评价机制，提高养老服务人员专业化水平。
并列两项任务
-/
def check_1f7058b70cb9_58 : Rule := ⟨"市、县（市）区人民政府", "健全养老服务人才引进、培养、管理使用、岗位晋升、激励评价机制", "提高养老服务人员专业化水平", []⟩
theorem rule_1f7058b70cb9_58 (x : Record) :
    review check_1f7058b70cb9_58 x = .missing ↔ gap check_1f7058b70cb9_58 x :=
  missing_iff check_1f7058b70cb9_58 x
example : tests check_1f7058b70cb9_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第七十一条（节选）　市、县（市）区人民政府应当推进智慧养老服务信息化平台建设，整合各类养老服务资源，推动供需对接，提高养老服务水平。
并列四项任务
-/
def check_1f7058b70cb9_71 : Rule := ⟨"市、县（市）区人民政府", "推进智慧养老服务信息化平台建设", "整合各类养老服务资源", ["推动供需对接", "提高养老服务水平"]⟩
theorem rule_1f7058b70cb9_71 (x : Record) :
    review check_1f7058b70cb9_71 x = .missing ↔ gap check_1f7058b70cb9_71 x :=
  missing_iff check_1f7058b70cb9_71 x
example : tests check_1f7058b70cb9_71 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当鼓励和支持农业机械科研、技术推广单位和个人引进、开发先进适用的农业机械，鼓励研究开发节能、环保、安全、低耗、高效、智能化的农业机械化技术，鼓励农业机械化科技创新。
并列三项任务
-/
def check_9a302beea501_27 : Rule := ⟨"市、县（市）、区人民政府", "鼓励和支持农业机械科研、技术推广单位和个人引进、开发先进适用的农业机械", "鼓励研究开发节能、环保、安全、低耗、高效、智能化的农业机械化技术", ["鼓励农业机械化科技创新"]⟩
theorem rule_9a302beea501_27 (x : Record) :
    review check_9a302beea501_27 x = .missing ↔ gap check_9a302beea501_27 x :=
  missing_iff check_9a302beea501_27 x
example : tests check_9a302beea501_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第七条（节选）　市、县（市）区人民政府应当引导金融机构加大对农村供水的支持力度，吸引社会资本参与农村供水工程建设和管理，鼓励社会各方投资、捐资建设农村供水工程。
并列三项任务
-/
def check_6c3174938729_7 : Rule := ⟨"市、县（市）区人民政府", "引导金融机构加大对农村供水的支持力度", "吸引社会资本参与农村供水工程建设和管理", ["鼓励社会各方投资、捐资建设农村供水工程"]⟩
theorem rule_6c3174938729_7 (x : Record) :
    review check_6c3174938729_7 x = .missing ↔ gap check_6c3174938729_7 x :=
  missing_iff check_6c3174938729_7 x
example : tests check_6c3174938729_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三十二条（节选）　市、县（市）区人民政府应当采取示范、奖励等措施，鼓励畜禽分散饲养向集中饲养方式转变，扶持畜禽养殖场污染防治设施建设。
并列三项任务
-/
def check_b66879de6dcf_32 : Rule := ⟨"市、县（市）区人民政府", "采取示范、奖励等措施", "鼓励畜禽分散饲养向集中饲养方式转变", ["扶持畜禽养殖场污染防治设施建设"]⟩
theorem rule_b66879de6dcf_32 (x : Record) :
    review check_b66879de6dcf_32 x = .missing ↔ gap check_b66879de6dcf_32 x :=
  missing_iff check_b66879de6dcf_32 x
example : tests check_b66879de6dcf_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第四十条（节选）　市、县（市）区人民政府及其有关部门应当推进农村清洁能源高效利用，鼓励使用电能、太阳能、燃气、沼气、地热等清洁能源。
并列两项任务
-/
def check_b66879de6dcf_40 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "推进农村清洁能源高效利用", "鼓励使用电能、太阳能、燃气、沼气、地热等清洁能源", []⟩
theorem rule_b66879de6dcf_40 (x : Record) :
    review check_b66879de6dcf_40 x = .missing ↔ gap check_b66879de6dcf_40 x :=
  missing_iff check_b66879de6dcf_40 x
example : tests check_b66879de6dcf_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十六条（节选）　市、县（市）区人民政府应当加强社区信息化建设，统筹推进智慧社区基础设施、系统平台和应用终端建设；
并列两项任务
-/
def check_913c11d90d70_16 : Rule := ⟨"市、县（市）区人民政府", "加强社区信息化建设", "统筹推进智慧社区基础设施、系统平台和应用终端建设", []⟩
theorem rule_913c11d90d70_16 (x : Record) :
    review check_913c11d90d70_16 x = .missing ↔ gap check_913c11d90d70_16 x :=
  missing_iff check_913c11d90d70_16 x
example : tests check_913c11d90d70_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十九条（节选）　市、县（市）区人民政府应当加强社区养老、托幼、助残等服务供给，鼓励发展适应儿童、老年人、妇女、残疾人和优抚对象等需要的托幼、养老、助残、照护、教育培训等各类社区服务。
并列两项任务
-/
def check_913c11d90d70_19 : Rule := ⟨"市、县（市）区人民政府", "加强社区养老、托幼、助残等服务供给", "鼓励发展适应儿童、老年人、妇女、残疾人和优抚对象等需要的托幼、养老、助残、照护、教育培训等各类社区服务", []⟩
theorem rule_913c11d90d70_19 (x : Record) :
    review check_913c11d90d70_19 x = .missing ↔ gap check_913c11d90d70_19 x :=
  missing_iff check_913c11d90d70_19 x
example : tests check_913c11d90d70_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十条（节选）　市、县（市）区人民政府应当统筹城市生活服务网点建设改造，完善网点布局，引导社会力量发展社区托幼、养老、护理、家政、休闲、健身、文化、培训、再生资源回收等服务业态。
并列三项任务
-/
def check_913c11d90d70_20 : Rule := ⟨"市、县（市）区人民政府", "统筹城市生活服务网点建设改造", "完善网点布局", ["引导社会力量发展社区托幼、养老、护理、家政、休闲、健身、文化、培训、再生资源回收等服务业态"]⟩
theorem rule_913c11d90d70_20 (x : Record) :
    review check_913c11d90d70_20 x = .missing ↔ gap check_913c11d90d70_20 x :=
  missing_iff check_913c11d90d70_20 x
example : tests check_913c11d90d70_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十四条（节选）　市、县（市）区人民政府应当制定培育发展社区社会组织的政策措施，鼓励居（村）民组建社区服务类、文化体育类等社区社会组织。
并列两项任务
-/
def check_913c11d90d70_24 : Rule := ⟨"市、县（市）区人民政府", "制定培育发展社区社会组织的政策措施", "鼓励居（村）民组建社区服务类、文化体育类等社区社会组织", []⟩
theorem rule_913c11d90d70_24 (x : Record) :
    review check_913c11d90d70_24 x = .missing ↔ gap check_913c11d90d70_24 x :=
  missing_iff check_913c11d90d70_24 x
example : tests check_913c11d90d70_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十六条（节选）　市、县（市）区人民政府应当加强法治宣传教育，提高居民法律意识，引导和支持居民理性表达诉求、依法开展活动和维护权益，促进社区法治建设。
并列四项任务
-/
def check_913c11d90d70_26 : Rule := ⟨"市、县（市）区人民政府", "加强法治宣传教育", "提高居民法律意识", ["引导和支持居民理性表达诉求、依法开展活动和维护权益", "促进社区法治建设"]⟩
theorem rule_913c11d90d70_26 (x : Record) :
    review check_913c11d90d70_26 x = .missing ↔ gap check_913c11d90d70_26 x :=
  missing_iff check_913c11d90d70_26 x
example : tests check_913c11d90d70_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第三十一条（节选）　街道办事处、乡（镇）人民政府应当指导支持社区建立应急事件处置机制，定期开展安全风险识别、应急处理和善后工作演练等活动，并提供必要的物资保障。
并列三项任务
-/
def check_913c11d90d70_31 : Rule := ⟨"街道办事处、乡（镇）人民政府", "指导支持社区建立应急事件处置机制", "定期开展安全风险识别、应急处理和善后工作演练等活动", ["并提供必要的物资保障"]⟩
theorem rule_913c11d90d70_31 (x : Record) :
    review check_913c11d90d70_31 x = .missing ↔ gap check_913c11d90d70_31 x :=
  missing_iff check_913c11d90d70_31 x
example : tests check_913c11d90d70_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十一条（节选）　城乡规划主管部门应当加强自然资源和地理空间数据库的建设，促进各有关行政主管部门之间的信息共享。
并列两项任务
-/
def check_5152916e18a2_11 : Rule := ⟨"城乡规划主管部门", "加强自然资源和地理空间数据库的建设", "促进各有关行政主管部门之间的信息共享", []⟩
theorem rule_5152916e18a2_11 (x : Record) :
    review check_5152916e18a2_11 x = .missing ↔ gap check_5152916e18a2_11 x :=
  missing_iff check_5152916e18a2_11 x
example : tests check_5152916e18a2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四条（节选）　市、区人民政府应当加强对城市供热工作的领导，建立工作协调机制，及时处理城市供热管理工作中的重大事项。
并列三项任务
-/
def check_50454684dd2d_4 : Rule := ⟨"市、区人民政府", "加强对城市供热工作的领导", "建立工作协调机制", ["及时处理城市供热管理工作中的重大事项"]⟩
theorem rule_50454684dd2d_4 (x : Record) :
    review check_50454684dd2d_4 x = .missing ↔ gap check_50454684dd2d_4 x :=
  missing_iff check_50454684dd2d_4 x
example : tests check_50454684dd2d_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第四十一条（节选）　市、县（市）、双阳区、九台区人民政府应当加强城市公共汽电车应急能力建设，组织有关部门、经营企业和其他有关单位联合开展城市公共汽电车应急处置演练，提高突发事件应急处置能力。
并列三项任务
-/
def check_73c706626289_41 : Rule := ⟨"市、县（市）、双阳区、九台区人民政府", "加强城市公共汽电车应急能力建设", "组织有关部门、经营企业和其他有关单位联合开展城市公共汽电车应急处置演练", ["提高突发事件应急处置能力"]⟩
theorem rule_73c706626289_41 (x : Record) :
    review check_73c706626289_41 x = .missing ↔ gap check_73c706626289_41 x :=
  missing_iff check_73c706626289_41 x
example : tests check_73c706626289_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十七条（节选）　市、区人民政府应当建立和完善符合职业特点的录用、考核、培训、晋升、交流与回避等制度，建立优秀协管人员考试录用激励机制。
并列两项任务
-/
def check_0b4d06f02c98_37 : Rule := ⟨"市、区人民政府", "建立和完善符合职业特点的录用、考核、培训、晋升、交流与回避等制度", "建立优秀协管人员考试录用激励机制", []⟩
theorem rule_0b4d06f02c98_37 (x : Record) :
    review check_0b4d06f02c98_37 x = .missing ↔ gap check_0b4d06f02c98_37 x :=
  missing_iff check_0b4d06f02c98_37 x
example : tests check_0b4d06f02c98_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第四十一条（节选）　市、区人民政府及城市管理有关部门应当创新城市管理的运行服务机制，引导和支持社会力量参与城市管理，推动市政设施建设和维护、园林绿化养护、环境卫生等公共服务社会化和市场化。
并列三项任务
-/
def check_0b4d06f02c98_41 : Rule := ⟨"市、区人民政府及城市管理有关部门", "创新城市管理的运行服务机制", "引导和支持社会力量参与城市管理", ["推动市政设施建设和维护、园林绿化养护、环境卫生等公共服务社会化和市场化"]⟩
theorem rule_0b4d06f02c98_41 (x : Record) :
    review check_0b4d06f02c98_41 x = .missing ↔ gap check_0b4d06f02c98_41 x :=
  missing_iff check_0b4d06f02c98_41 x
example : tests check_0b4d06f02c98_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十条（节选）　市、县（市）区人民政府和有关部门应当加强妇女权益保障工作的数字化建设，推进现代信息技术在保障妇女合法权益、促进男女平等工作中的综合应用。
并列两项任务
-/
def check_9f45e7c83c59_10 : Rule := ⟨"市、县（市）区人民政府和有关部门", "加强妇女权益保障工作的数字化建设", "推进现代信息技术在保障妇女合法权益、促进男女平等工作中的综合应用", []⟩
theorem rule_9f45e7c83c59_10 (x : Record) :
    review check_9f45e7c83c59_10 x = .missing ↔ gap check_9f45e7c83c59_10 x :=
  missing_iff check_9f45e7c83c59_10 x
example : tests check_9f45e7c83c59_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十四条（节选）　市、县（市）区人民政府应当加强女性人才的培养、引进工作，完善有利于女性人才选拔、聘任与发展的评价、激励、服务保障等措施，推动企业与高校联合开展女性人才培养，提高女性职业技能水平，建设高水平女性人才队伍，发挥女性在人才强市建设中的作用。
并列六项任务
-/
def check_9f45e7c83c59_24 : Rule := ⟨"市、县（市）区人民政府", "加强女性人才的培养、引进工作", "完善有利于女性人才选拔、聘任与发展的评价、激励、服务保障等措施", ["推动企业与高校联合开展女性人才培养", "提高女性职业技能水平", "建设高水平女性人才队伍", "发挥女性在人才强市建设中的作用"]⟩
theorem rule_9f45e7c83c59_24 (x : Record) :
    review check_9f45e7c83c59_24 x = .missing ↔ gap check_9f45e7c83c59_24 x :=
  missing_iff check_9f45e7c83c59_24 x
example : tests check_9f45e7c83c59_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三十四条（节选）　市、县（市）区人民政府应当采取购买服务、综合奖补、减免租金、派驻公办教师、培训教师和教研指导等方式，支持普惠性民办幼儿园发展。
并列两项任务
-/
def check_d9106782bc39_34 : Rule := ⟨"市、县（市）区人民政府", "采取购买服务、综合奖补、减免租金、派驻公办教师、培训教师和教研指导等方式", "支持普惠性民办幼儿园发展", []⟩
theorem rule_d9106782bc39_34 (x : Record) :
    review check_d9106782bc39_34 x = .missing ↔ gap check_d9106782bc39_34 x :=
  missing_iff check_d9106782bc39_34 x
example : tests check_d9106782bc39_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三十八条（节选）　教育主管部门应当加强对营利性民办幼儿园参与并购、加盟、连锁经营等行为的监督管理，规范办园行为。
并列两项任务
-/
def check_d9106782bc39_38 : Rule := ⟨"教育主管部门", "加强对营利性民办幼儿园参与并购、加盟、连锁经营等行为的监督管理", "规范办园行为", []⟩
theorem rule_d9106782bc39_38 (x : Record) :
    review check_d9106782bc39_38 x = .missing ↔ gap check_d9106782bc39_38 x :=
  missing_iff check_d9106782bc39_38 x
example : tests check_d9106782bc39_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十三条（节选）　市、县（市）区人民政府及其有关部门应当建立本行政区域、本行业安全生产应急救援体系，制定生产安全事故应急救援预案，并定期组织演练；
并列三项任务
-/
def check_df78ac8642fc_53 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "建立本行政区域、本行业安全生产应急救援体系", "制定生产安全事故应急救援预案", ["并定期组织演练"]⟩
theorem rule_df78ac8642fc_53 (x : Record) :
    review check_df78ac8642fc_53 x = .missing ↔ gap check_df78ac8642fc_53 x :=
  missing_iff check_df78ac8642fc_53 x
example : tests check_df78ac8642fc_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第六条（节选）　市交通运输主管部门应当建立出租汽车运力规模动态监测和调整机制，制定巡游出租汽车运力投放计划；
并列两项任务
-/
def check_b03e8c085231_6 : Rule := ⟨"市交通运输主管部门", "建立出租汽车运力规模动态监测和调整机制", "制定巡游出租汽车运力投放计划", []⟩
theorem rule_b03e8c085231_6 (x : Record) :
    review check_b03e8c085231_6 x = .missing ↔ gap check_b03e8c085231_6 x :=
  missing_iff check_b03e8c085231_6 x
example : tests check_b03e8c085231_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第四十三条（节选）　市、县（市）区交通运输、城市管理、市场监管、公安机关交通管理等部门应当开展联合执法，建立日常巡查机制，加强对火车站、客运汽车站、旅游景点等地出租汽车运营秩序的监督检查，依法查处各类违法行为，维护运营秩序和行业稳定。
并列五项任务
-/
def check_b03e8c085231_43 : Rule := ⟨"市、县（市）区交通运输、城市管理、市场监管、公安机关交通管理等部门", "开展联合执法", "建立日常巡查机制", ["加强对火车站、客运汽车站、旅游景点等地出租汽车运营秩序的监督检查", "依法查处各类违法行为", "维护运营秩序和行业稳定"]⟩
theorem rule_b03e8c085231_43 (x : Record) :
    review check_b03e8c085231_43 x = .missing ↔ gap check_b03e8c085231_43 x :=
  missing_iff check_b03e8c085231_43 x
example : tests check_b03e8c085231_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第四十七条（节选）　市、县（市）、双阳区、九台区人民政府应当制定新能源汽车推广应用政策，鼓励出租汽车经营者使用新能源车辆从事经营。
并列两项任务
-/
def check_b03e8c085231_47 : Rule := ⟨"市、县（市）、双阳区、九台区人民政府", "制定新能源汽车推广应用政策", "鼓励出租汽车经营者使用新能源车辆从事经营", []⟩
theorem rule_b03e8c085231_47 (x : Record) :
    review check_b03e8c085231_47 x = .missing ↔ gap check_b03e8c085231_47 x :=
  missing_iff check_b03e8c085231_47 x
example : tests check_b03e8c085231_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十条（节选）　市、县（市）、区人民政府应当帮助少数民族发展文化事业，扶持民族乡办好广播站、文化馆等文化设施。
并列两项任务
-/
def check_0f14257b68c7_30 : Rule := ⟨"市、县（市）、区人民政府", "帮助少数民族发展文化事业", "扶持民族乡办好广播站、文化馆等文化设施", []⟩
theorem rule_0f14257b68c7_30 (x : Record) :
    review check_0f14257b68c7_30 x = .missing ↔ gap check_0f14257b68c7_30 x :=
  missing_iff check_0f14257b68c7_30 x
example : tests check_0f14257b68c7_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第四条（节选）　市、县（市）区人民政府应当保障市容和环境卫生工作的资金投入，促进城市环境卫生事业健康发展。
并列两项任务
-/
def check_19bd959a2791_4 : Rule := ⟨"市、县（市）区人民政府", "保障市容和环境卫生工作的资金投入", "促进城市环境卫生事业健康发展", []⟩
theorem rule_19bd959a2791_4 (x : Record) :
    review check_19bd959a2791_4 x = .missing ↔ gap check_19bd959a2791_4 x :=
  missing_iff check_19bd959a2791_4 x
example : tests check_19bd959a2791_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第七条（节选）　市容和环境卫生、教育、卫生和文化广播电视新闻出版等部门应当加强市容和环境卫生宣传教育工作，提高公民的市容和环境卫生意识。
并列两项任务
-/
def check_19bd959a2791_7 : Rule := ⟨"市容和环境卫生、教育、卫生和文化广播电视新闻出版等部门", "加强市容和环境卫生宣传教育工作", "提高公民的市容和环境卫生意识", []⟩
theorem rule_19bd959a2791_7 (x : Record) :
    review check_19bd959a2791_7 x = .missing ↔ gap check_19bd959a2791_7 x :=
  missing_iff check_19bd959a2791_7 x
example : tests check_19bd959a2791_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第五条（节选）　市、县（市）区市政设施主管部门应当建立突发事件的应急处置机制，制定和实施应急预案。
并列两项任务
-/
def check_232aed0c9b24_5 : Rule := ⟨"市、县（市）区市政设施主管部门", "建立突发事件的应急处置机制", "制定和实施应急预案", []⟩
theorem rule_232aed0c9b24_5 (x : Record) :
    review check_232aed0c9b24_5 x = .missing ↔ gap check_232aed0c9b24_5 x :=
  missing_iff check_232aed0c9b24_5 x
example : tests check_232aed0c9b24_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第七条（节选）　市、县（市）人民政府应当建立文物普查制度，定期组织开展文物普查工作。
并列两项任务
-/
def check_5308d29a92f2_7 : Rule := ⟨"市、县（市）人民政府", "建立文物普查制度", "定期组织开展文物普查工作", []⟩
theorem rule_5308d29a92f2_7 (x : Record) :
    review check_5308d29a92f2_7 x = .missing ↔ gap check_5308d29a92f2_7 x :=
  missing_iff check_5308d29a92f2_7 x
example : tests check_5308d29a92f2_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十一条（节选）　市、县（市）区人民政府应当组织对本行政区域旅游发展规划、旅游专项规划的执行情况进行评估，评估结果及时向社会公布。
并列两项任务
-/
def check_a355a167776d_11 : Rule := ⟨"市、县（市）区人民政府", "组织对本行政区域旅游发展规划、旅游专项规划的执行情况进行评估", "评估结果及时向社会公布", []⟩
theorem rule_a355a167776d_11 (x : Record) :
    review check_a355a167776d_11 x = .missing ↔ gap check_a355a167776d_11 x :=
  missing_iff check_a355a167776d_11 x
example : tests check_a355a167776d_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十七条（节选）　市、县（市）区人民政府应当引导社会资本加大旅游业投资，鼓励各类市场主体通过资源整合、改制重组、收购兼并、线上线下融合等方式投资旅游业，促进旅游投资主体多元化。
并列三项任务
-/
def check_a355a167776d_17 : Rule := ⟨"市、县（市）区人民政府", "引导社会资本加大旅游业投资", "鼓励各类市场主体通过资源整合、改制重组、收购兼并、线上线下融合等方式投资旅游业", ["促进旅游投资主体多元化"]⟩
theorem rule_a355a167776d_17 (x : Record) :
    review check_a355a167776d_17 x = .missing ↔ gap check_a355a167776d_17 x :=
  missing_iff check_a355a167776d_17 x
example : tests check_a355a167776d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十条（节选）　市、县（市）区人民政府及其有关部门应当建立健全旅游标准体系，完善旅游服务标准化推进机制，鼓励和支持有关社会团体参与制订、修订涉旅标准，并组织开展宣传贯彻和监督检查。
并列四项任务
-/
def check_a355a167776d_20 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "建立健全旅游标准体系", "完善旅游服务标准化推进机制", ["鼓励和支持有关社会团体参与制订、修订涉旅标准", "并组织开展宣传贯彻和监督检查"]⟩
theorem rule_a355a167776d_20 (x : Record) :
    review check_a355a167776d_20 x = .missing ↔ gap check_a355a167776d_20 x :=
  missing_iff check_a355a167776d_20 x
example : tests check_a355a167776d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十一条（节选）　市、县（市）区人民政府应当建立政府、行业、企业、学校协作的人才培养模式，加快旅游管理、企业运营以及冰雪旅游、避暑旅游、乡村旅游、工业旅游、文化旅游等专业人才的培养，推进旅游智库和人才引进绿色通道建设，加大旅游高端、紧缺人才的引进和服务保障。
并列四项任务
-/
def check_a355a167776d_21 : Rule := ⟨"市、县（市）区人民政府", "建立政府、行业、企业、学校协作的人才培养模式", "加快旅游管理、企业运营以及冰雪旅游、避暑旅游、乡村旅游、工业旅游、文化旅游等专业人才的培养", ["推进旅游智库和人才引进绿色通道建设", "加大旅游高端、紧缺人才的引进和服务保障"]⟩
theorem rule_a355a167776d_21 (x : Record) :
    review check_a355a167776d_21 x = .missing ↔ gap check_a355a167776d_21 x :=
  missing_iff check_a355a167776d_21 x
example : tests check_a355a167776d_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十四条（节选）　市、县（市）区人民政府应当完善冰雪旅游基础设施、公共服务设施和相关休闲配套设施建设，推动冰雪旅游健康有序发展。
并列两项任务
-/
def check_a355a167776d_24 : Rule := ⟨"市、县（市）区人民政府", "完善冰雪旅游基础设施、公共服务设施和相关休闲配套设施建设", "推动冰雪旅游健康有序发展", []⟩
theorem rule_a355a167776d_24 (x : Record) :
    review check_a355a167776d_24 x = .missing ↔ gap check_a355a167776d_24 x :=
  missing_iff check_a355a167776d_24 x
example : tests check_a355a167776d_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十四条（节选）　市、县（市）区人民政府应当充分发挥城市公园、绿地、绿道、特色街区等公共空间的休闲功能，拓展休闲旅游空间。
并列两项任务
-/
def check_a355a167776d_34 : Rule := ⟨"市、县（市）区人民政府", "充分发挥城市公园、绿地、绿道、特色街区等公共空间的休闲功能", "拓展休闲旅游空间", []⟩
theorem rule_a355a167776d_34 (x : Record) :
    review check_a355a167776d_34 x = .missing ↔ gap check_a355a167776d_34 x :=
  missing_iff check_a355a167776d_34 x
example : tests check_a355a167776d_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第四十五条（节选）　市、县（市）区人民政府应当加强文明旅游宣传教育，引导旅游者安全、文明、环保旅游，鼓励旅游经营者开发和经营低碳、绿色、环保旅游产品。
并列三项任务
-/
def check_a355a167776d_45 : Rule := ⟨"市、县（市）区人民政府", "加强文明旅游宣传教育", "引导旅游者安全、文明、环保旅游", ["鼓励旅游经营者开发和经营低碳、绿色、环保旅游产品"]⟩
theorem rule_a355a167776d_45 (x : Record) :
    review check_a355a167776d_45 x = .missing ↔ gap check_a355a167776d_45 x :=
  missing_iff check_a355a167776d_45 x
example : tests check_a355a167776d_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第五十一条（节选）　市、县（市）区人民政府应当加强旅游统计工作，完善旅游统计指标体系和调查方法，加强数据基础分析和应用研究。
并列三项任务
-/
def check_a355a167776d_51 : Rule := ⟨"市、县（市）区人民政府", "加强旅游统计工作", "完善旅游统计指标体系和调查方法", ["加强数据基础分析和应用研究"]⟩
theorem rule_a355a167776d_51 (x : Record) :
    review check_a355a167776d_51 x = .missing ↔ gap check_a355a167776d_51 x :=
  missing_iff check_a355a167776d_51 x
example : tests check_a355a167776d_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第十七条（节选）　市、县（市）区人民政府应当建立动物疫病监测网络，加强动物疫病监测。
并列两项任务
-/
def check_415d0b1a74dd_17 : Rule := ⟨"市、县（市）区人民政府", "建立动物疫病监测网络", "加强动物疫病监测", []⟩
theorem rule_415d0b1a74dd_17 (x : Record) :
    review check_415d0b1a74dd_17 x = .missing ↔ gap check_415d0b1a74dd_17 x :=
  missing_iff check_415d0b1a74dd_17 x
example : tests check_415d0b1a74dd_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第三十七条（节选）　市、区人民政府应当组织相关部门，建立停车场综合治理工作机制和查处协调联动机制，开展联合执法、重点监管、普法宣传等工作。
并列三项任务
-/
def check_a13915b9f595_37 : Rule := ⟨"市、区人民政府", "组织相关部门", "建立停车场综合治理工作机制和查处协调联动机制", ["开展联合执法、重点监管、普法宣传等工作"]⟩
theorem rule_a13915b9f595_37 (x : Record) :
    review check_a13915b9f595_37 x = .missing ↔ gap check_a13915b9f595_37 x :=
  missing_iff check_a13915b9f595_37 x
example : tests check_a13915b9f595_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十九条（节选）　市、县（市）区人民政府应当组织有关部门按照气象灾害防御规划，建设和完善气象灾害防御设施。
并列两项任务
-/
def check_496f77c7568f_19 : Rule := ⟨"市、县（市）区人民政府", "组织有关部门按照气象灾害防御规划", "建设和完善气象灾害防御设施", []⟩
theorem rule_496f77c7568f_19 (x : Record) :
    review check_496f77c7568f_19 x = .missing ↔ gap check_496f77c7568f_19 x :=
  missing_iff check_496f77c7568f_19 x
example : tests check_496f77c7568f_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十一条（节选）　市、县（市）区人民政府应当加强城市气候适应性和重大气象灾害防控能力建设，健全城市极端气象灾害立体监测网络和城市内涝气象监测预警系统，组织气象主管机构等有关部门开展极端天气对供水、供电、供暖、供气等城市生命线安全运行的影响评估，完善保障城市生命线安全运行以及建筑节能、低空经济、重大活动等智能管理的气象服务体系。
并列四项任务
-/
def check_496f77c7568f_21 : Rule := ⟨"市、县（市）区人民政府", "加强城市气候适应性和重大气象灾害防控能力建设", "健全城市极端气象灾害立体监测网络和城市内涝气象监测预警系统", ["组织气象主管机构等有关部门开展极端天气对供水、供电、供暖、供气等城市生命线安全运行的影响评估", "完善保障城市生命线安全运行以及建筑节能、低空经济、重大活动等智能管理的气象服务体系"]⟩
theorem rule_496f77c7568f_21 (x : Record) :
    review check_496f77c7568f_21 x = .missing ↔ gap check_496f77c7568f_21 x :=
  missing_iff check_496f77c7568f_21 x
example : tests check_496f77c7568f_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十二条（节选）　市、县（市）区人民政府应当完善农业现代化气象保障体系，加强粮食安全气象风险监测预警，提升粮食生产全过程气象灾害精细化预报能力。
并列三项任务
-/
def check_496f77c7568f_22 : Rule := ⟨"市、县（市）区人民政府", "完善农业现代化气象保障体系", "加强粮食安全气象风险监测预警", ["提升粮食生产全过程气象灾害精细化预报能力"]⟩
theorem rule_496f77c7568f_22 (x : Record) :
    review check_496f77c7568f_22 x = .missing ↔ gap check_496f77c7568f_22 x :=
  missing_iff check_496f77c7568f_22 x
example : tests check_496f77c7568f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第六条（节选）　市、县（市）区人民政府应当保障海绵城市建设资金投入，统筹安排海绵城市建设资金。
并列两项任务
-/
def check_8538a111b5d9_6 : Rule := ⟨"市、县（市）区人民政府", "保障海绵城市建设资金投入", "统筹安排海绵城市建设资金", []⟩
theorem rule_8538a111b5d9_6 (x : Record) :
    review check_8538a111b5d9_6 x = .missing ↔ gap check_8538a111b5d9_6 x :=
  missing_iff check_8538a111b5d9_6 x
example : tests check_8538a111b5d9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第七条（节选）　市、县（市）区人民政府及其相关部门应当组织新闻媒体等开展海绵城市建设宣传，普及海绵城市建设的相关知识，引导公众参与海绵城市建设。
并列三项任务
-/
def check_8538a111b5d9_7 : Rule := ⟨"市、县（市）区人民政府及其相关部门", "组织新闻媒体等开展海绵城市建设宣传", "普及海绵城市建设的相关知识", ["引导公众参与海绵城市建设"]⟩
theorem rule_8538a111b5d9_7 (x : Record) :
    review check_8538a111b5d9_7 x = .missing ↔ gap check_8538a111b5d9_7 x :=
  missing_iff check_8538a111b5d9_7 x
example : tests check_8538a111b5d9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第四条（节选）　市、区人民政府应当加强对燃气工作的领导，建立工作协调机制，及时处理燃气管理工作中的重大事项。
并列三项任务
-/
def check_efdbfeede6b7_4 : Rule := ⟨"市、区人民政府", "加强对燃气工作的领导", "建立工作协调机制", ["及时处理燃气管理工作中的重大事项"]⟩
theorem rule_efdbfeede6b7_4 (x : Record) :
    review check_efdbfeede6b7_4 x = .missing ↔ gap check_efdbfeede6b7_4 x :=
  missing_iff check_efdbfeede6b7_4 x
example : tests check_efdbfeede6b7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第五条（节选）　市、县（市）区人民政府应当加强生活垃圾源头减量和分类工作领导，建立生活垃圾分类管理协调机制，协调解决生活垃圾分类管理工作中的重大事项。
并列三项任务
-/
def check_37a5d2476fb6_5 : Rule := ⟨"市、县（市）区人民政府", "加强生活垃圾源头减量和分类工作领导", "建立生活垃圾分类管理协调机制", ["协调解决生活垃圾分类管理工作中的重大事项"]⟩
theorem rule_37a5d2476fb6_5 (x : Record) :
    review check_37a5d2476fb6_5 x = .missing ↔ gap check_37a5d2476fb6_5 x :=
  missing_iff check_37a5d2476fb6_5 x
example : tests check_37a5d2476fb6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第八条（节选）　工会、共青团、妇联等组织应当发挥各自优势，组织开展生活垃圾源头减量和分类的宣传动员，推动全社会共同参与生活垃圾源头减量和分类活动。
并列三项任务
-/
def check_37a5d2476fb6_8 : Rule := ⟨"工会、共青团、妇联等组织", "发挥各自优势", "组织开展生活垃圾源头减量和分类的宣传动员", ["推动全社会共同参与生活垃圾源头减量和分类活动"]⟩
theorem rule_37a5d2476fb6_8 (x : Record) :
    review check_37a5d2476fb6_8 x = .missing ↔ gap check_37a5d2476fb6_8 x :=
  missing_iff check_37a5d2476fb6_8 x
example : tests check_37a5d2476fb6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四十四条（节选）　市、县（市）区城市管理主管部门应当制定本行政区域生活垃圾收集、运输、处置应急预案，建立应急机制。
并列两项任务
-/
def check_37a5d2476fb6_44 : Rule := ⟨"市、县（市）区城市管理主管部门", "制定本行政区域生活垃圾收集、运输、处置应急预案", "建立应急机制", []⟩
theorem rule_37a5d2476fb6_44 (x : Record) :
    review check_37a5d2476fb6_44 x = .missing ↔ gap check_37a5d2476fb6_44 x :=
  missing_iff check_37a5d2476fb6_44 x
example : tests check_37a5d2476fb6_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第二十九条（节选）　市、县（市）区人民政府应当支持作品创作、传播与数字化利用，促进影视、文化创意、软件等领域的版权交易与产业转化，鼓励权利人依法进行版权登记。
并列三项任务
-/
def check_1aab154be14b_29 : Rule := ⟨"市、县（市）区人民政府", "支持作品创作、传播与数字化利用", "促进影视、文化创意、软件等领域的版权交易与产业转化", ["鼓励权利人依法进行版权登记"]⟩
theorem rule_1aab154be14b_29 (x : Record) :
    review check_1aab154be14b_29 x = .missing ↔ gap check_1aab154be14b_29 x :=
  missing_iff check_1aab154be14b_29 x
example : tests check_1aab154be14b_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第三十条（节选）　市、县（市）区人民政府应当推进商标品牌建设，培育区域商标品牌。
并列两项任务
-/
def check_1aab154be14b_30 : Rule := ⟨"市、县（市）区人民政府", "推进商标品牌建设", "培育区域商标品牌", []⟩
theorem rule_1aab154be14b_30 (x : Record) :
    review check_1aab154be14b_30 x = .missing ↔ gap check_1aab154be14b_30 x :=
  missing_iff check_1aab154be14b_30 x
example : tests check_1aab154be14b_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第三十一条（节选）　市、县（市）区人民政府应当加强地理标志保护与运用，鼓励长春大米、双阳梅花鹿、公主岭玉米等品牌的宣传推广，推动地理标志与特色产业发展、生态文明建设、历史文化传承以及乡村振兴融合，提升地理标志品牌影响力和产品竞争力。
并列四项任务
-/
def check_1aab154be14b_31 : Rule := ⟨"市、县（市）区人民政府", "加强地理标志保护与运用", "鼓励长春大米、双阳梅花鹿、公主岭玉米等品牌的宣传推广", ["推动地理标志与特色产业发展、生态文明建设、历史文化传承以及乡村振兴融合", "提升地理标志品牌影响力和产品竞争力"]⟩
theorem rule_1aab154be14b_31 (x : Record) :
    review check_1aab154be14b_31 x = .missing ↔ gap check_1aab154be14b_31 x :=
  missing_iff check_1aab154be14b_31 x
example : tests check_1aab154be14b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第三十二条（节选）　市、县（市）区人民政府应当加强农业领域知识产权布局，扶持植物新品种培育，支持生物育种、智慧农业、绿色种植等领域的技术创新。
并列三项任务
-/
def check_1aab154be14b_32 : Rule := ⟨"市、县（市）区人民政府", "加强农业领域知识产权布局", "扶持植物新品种培育", ["支持生物育种、智慧农业、绿色种植等领域的技术创新"]⟩
theorem rule_1aab154be14b_32 (x : Record) :
    review check_1aab154be14b_32 x = .missing ↔ gap check_1aab154be14b_32 x :=
  missing_iff check_1aab154be14b_32 x
example : tests check_1aab154be14b_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第四十五条（节选）　知识产权管理部门应当加强展会知识产权保护的统筹协调、专业指导和监督检查，维护展会知识产权保护秩序，强化展会知识产权保护宣传，提供知识产权保护法律和相关技术咨询，帮助参展方提升知识产权保护意识。
并列五项任务
-/
def check_1aab154be14b_45 : Rule := ⟨"知识产权管理部门", "加强展会知识产权保护的统筹协调、专业指导和监督检查", "维护展会知识产权保护秩序", ["强化展会知识产权保护宣传", "提供知识产权保护法律和相关技术咨询", "帮助参展方提升知识产权保护意识"]⟩
theorem rule_1aab154be14b_45 (x : Record) :
    review check_1aab154be14b_45 x = .missing ↔ gap check_1aab154be14b_45 x :=
  missing_iff check_1aab154be14b_45 x
example : tests check_1aab154be14b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七条（节选）　企业、高等学校、研究开发机构、科技服务机构以及行业协会、商会、学会、联盟等社会组织应当发挥在创新链相关环节的作用，积极开展科技创新活动。
并列两项任务
-/
def check_61cff7ee9619_7 : Rule := ⟨"企业、高等学校、研究开发机构、科技服务机构以及行业协会、商会、学会、联盟等社会组织", "发挥在创新链相关环节的作用", "积极开展科技创新活动", []⟩
theorem rule_61cff7ee9619_7 (x : Record) :
    review check_61cff7ee9619_7 x = .missing ↔ gap check_61cff7ee9619_7 x :=
  missing_iff check_61cff7ee9619_7 x
example : tests check_61cff7ee9619_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十一条（节选）　市、县（市）区人民政府应当建立科技安全保障协调工作机制，健全预防和化解科技安全风险的制度机制，强化重点产业供应链安全管理和保障，防范化解科技领域重大风险，提高科技安全治理水平。
并列五项任务
-/
def check_61cff7ee9619_11 : Rule := ⟨"市、县（市）区人民政府", "建立科技安全保障协调工作机制", "健全预防和化解科技安全风险的制度机制", ["强化重点产业供应链安全管理和保障", "防范化解科技领域重大风险", "提高科技安全治理水平"]⟩
theorem rule_61cff7ee9619_11 (x : Record) :
    review check_61cff7ee9619_11 x = .missing ↔ gap check_61cff7ee9619_11 x :=
  missing_iff check_61cff7ee9619_11 x
example : tests check_61cff7ee9619_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十六条（节选）　市、县（市）区人民政府应当统筹规划、优化配置科技创新资源，整合和设置科研实验基地。
并列两项任务
-/
def check_61cff7ee9619_16 : Rule := ⟨"市、县（市）区人民政府", "统筹规划、优化配置科技创新资源", "整合和设置科研实验基地", []⟩
theorem rule_61cff7ee9619_16 (x : Record) :
    review check_61cff7ee9619_16 x = .missing ↔ gap check_61cff7ee9619_16 x :=
  missing_iff check_61cff7ee9619_16 x
example : tests check_61cff7ee9619_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十二条（节选）　政府设立的高等学校、研究开发机构应当完善科技成果转化管理制度，建立有利于促进科技成果转化的绩效考核评价体系，优化科技成果转化流程，加强科技成果转化队伍建设，提供必要的经费保障。
并列五项任务
-/
def check_61cff7ee9619_22 : Rule := ⟨"政府设立的高等学校、研究开发机构", "完善科技成果转化管理制度", "建立有利于促进科技成果转化的绩效考核评价体系", ["优化科技成果转化流程", "加强科技成果转化队伍建设", "提供必要的经费保障"]⟩
theorem rule_61cff7ee9619_22 (x : Record) :
    review check_61cff7ee9619_22 x = .missing ↔ gap check_61cff7ee9619_22 x :=
  missing_iff check_61cff7ee9619_22 x
example : tests check_61cff7ee9619_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十八条（节选）　市、县（市）区人民政府应当完善政府、企业、高等学校、研究开发机构、社会组织、投融资机构等共同参与的多元评价体系，健全科技成果评价机制，探索和运用分类评价方法，建立以成果创新水平、转化应用绩效、对经济社会发展实际贡献为导向的评价体系。
并列四项任务
-/
def check_61cff7ee9619_28 : Rule := ⟨"市、县（市）区人民政府", "完善政府、企业、高等学校、研究开发机构、社会组织、投融资机构等共同参与的多元评价体系", "健全科技成果评价机制", ["探索和运用分类评价方法", "建立以成果创新水平、转化应用绩效、对经济社会发展实际贡献为导向的评价体系"]⟩
theorem rule_61cff7ee9619_28 (x : Record) :
    review check_61cff7ee9619_28 x = .missing ↔ gap check_61cff7ee9619_28 x :=
  missing_iff check_61cff7ee9619_28 x
example : tests check_61cff7ee9619_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十三条（节选）　市、县（市）区人民政府应当培育和发展统一开放、互联互通、竞争有序的技术市场，鼓励创办从事技术评估、技术经纪和创新创业服务等活动的中介服务机构，引导建立社会化、专业化、网络化、信息化和智能化的技术交易服务体系和创新创业服务体系，推动科技成果的应用和推广。
并列四项任务
-/
def check_61cff7ee9619_33 : Rule := ⟨"市、县（市）区人民政府", "培育和发展统一开放、互联互通、竞争有序的技术市场", "鼓励创办从事技术评估、技术经纪和创新创业服务等活动的中介服务机构", ["引导建立社会化、专业化、网络化、信息化和智能化的技术交易服务体系和创新创业服务体系", "推动科技成果的应用和推广"]⟩
theorem rule_61cff7ee9619_33 (x : Record) :
    review check_61cff7ee9619_33 x = .missing ↔ gap check_61cff7ee9619_33 x :=
  missing_iff check_61cff7ee9619_33 x
example : tests check_61cff7ee9619_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十六条（节选）　市、县（市）区人民政府应当培育具有影响力和竞争力的科技领军企业，充分发挥科技领军企业的创新带动作用。
并列两项任务
-/
def check_61cff7ee9619_36 : Rule := ⟨"市、县（市）区人民政府", "培育具有影响力和竞争力的科技领军企业", "充分发挥科技领军企业的创新带动作用", []⟩
theorem rule_61cff7ee9619_36 (x : Record) :
    review check_61cff7ee9619_36 x = .missing ↔ gap check_61cff7ee9619_36 x :=
  missing_iff check_61cff7ee9619_36 x
example : tests check_61cff7ee9619_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十条（节选）　市、县（市）区人民政府应当鼓励支持创新创业，完善科技创新型企业全生命周期的孵化体系，推动众创空间、孵化器、加速器、产业园区等创新载体建设。
并列三项任务
-/
def check_61cff7ee9619_40 : Rule := ⟨"市、县（市）区人民政府", "鼓励支持创新创业", "完善科技创新型企业全生命周期的孵化体系", ["推动众创空间、孵化器、加速器、产业园区等创新载体建设"]⟩
theorem rule_61cff7ee9619_40 (x : Record) :
    review check_61cff7ee9619_40 x = .missing ↔ gap check_61cff7ee9619_40 x :=
  missing_iff check_61cff7ee9619_40 x
example : tests check_61cff7ee9619_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十八条（节选）　市、县（市）区人民政府应当建立和完善高技能人才培养、引进、评价、使用、激励、保障等机制，提高高技能人才待遇水平。
并列两项任务
-/
def check_61cff7ee9619_48 : Rule := ⟨"市、县（市）区人民政府", "建立和完善高技能人才培养、引进、评价、使用、激励、保障等机制", "提高高技能人才待遇水平", []⟩
theorem rule_61cff7ee9619_48 (x : Record) :
    review check_61cff7ee9619_48 x = .missing ↔ gap check_61cff7ee9619_48 x :=
  missing_iff check_61cff7ee9619_48 x
example : tests check_61cff7ee9619_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十九条（节选）　市、县（市）区人民政府应当建立市场化的人才发现和引进机制，吸引各类科技人才来本市创新创业。
并列两项任务
-/
def check_61cff7ee9619_49 : Rule := ⟨"市、县（市）区人民政府", "建立市场化的人才发现和引进机制", "吸引各类科技人才来本市创新创业", []⟩
theorem rule_61cff7ee9619_49 (x : Record) :
    review check_61cff7ee9619_49 x = .missing ↔ gap check_61cff7ee9619_49 x :=
  missing_iff check_61cff7ee9619_49 x
example : tests check_61cff7ee9619_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十二条（节选）　市、县（市）区人民政府、企业事业单位和社会组织应当采取措施，完善体现知识、技术等创新要素价值的收益分配机制，优化收入结构，建立工资稳定增长机制，提高科学技术人员的工资水平；
并列五项任务
-/
def check_61cff7ee9619_52 : Rule := ⟨"市、县（市）区人民政府、企业事业单位和社会组织", "采取措施", "完善体现知识、技术等创新要素价值的收益分配机制", ["优化收入结构", "建立工资稳定增长机制", "提高科学技术人员的工资水平"]⟩
theorem rule_61cff7ee9619_52 (x : Record) :
    review check_61cff7ee9619_52 x = .missing ↔ gap check_61cff7ee9619_52 x :=
  missing_iff check_61cff7ee9619_52 x
example : tests check_61cff7ee9619_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十五条（节选）　市、县（市）区人民政府应当建立和完善科技特派员制度，拓宽科技特派员服务领域。
并列两项任务
-/
def check_61cff7ee9619_55 : Rule := ⟨"市、县（市）区人民政府", "建立和完善科技特派员制度", "拓宽科技特派员服务领域", []⟩
theorem rule_61cff7ee9619_55 (x : Record) :
    review check_61cff7ee9619_55 x = .missing ↔ gap check_61cff7ee9619_55 x :=
  missing_iff check_61cff7ee9619_55 x
example : tests check_61cff7ee9619_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十条（节选）　市、县（市）区人民政府应当加大科技创业投资引导资金投入，运用阶段参股、投资保障和风险补偿等政策，引导社会资本进入天使投资领域。
并列三项任务
-/
def check_61cff7ee9619_60 : Rule := ⟨"市、县（市）区人民政府", "加大科技创业投资引导资金投入", "运用阶段参股、投资保障和风险补偿等政策", ["引导社会资本进入天使投资领域"]⟩
theorem rule_61cff7ee9619_60 (x : Record) :
    review check_61cff7ee9619_60 x = .missing ↔ gap check_61cff7ee9619_60 x :=
  missing_iff check_61cff7ee9619_60 x
example : tests check_61cff7ee9619_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十五条（节选）　市、县（市）区人民政府应当制定科学普及发展规划，提升科普服务能力，提高全民科学素质。
并列三项任务
-/
def check_61cff7ee9619_75 : Rule := ⟨"市、县（市）区人民政府", "制定科学普及发展规划", "提升科普服务能力", ["提高全民科学素质"]⟩
theorem rule_61cff7ee9619_75 (x : Record) :
    review check_61cff7ee9619_75 x = .missing ↔ gap check_61cff7ee9619_75 x :=
  missing_iff check_61cff7ee9619_75 x
example : tests check_61cff7ee9619_75 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十四条（节选）　市、县（市）区人力资源和社会保障部门应当建立健全精神卫生工作专业人才培养和引进机制，鼓励精神卫生专业人员从事本职工作。
并列两项任务
-/
def check_8107e6000256_14 : Rule := ⟨"市、县（市）区人力资源和社会保障部门", "建立健全精神卫生工作专业人才培养和引进机制", "鼓励精神卫生专业人员从事本职工作", []⟩
theorem rule_8107e6000256_14 (x : Record) :
    review check_8107e6000256_14 x = .missing ↔ gap check_8107e6000256_14 x :=
  missing_iff check_8107e6000256_14 x
example : tests check_8107e6000256_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第二十九条（节选）　精神障碍患者的监护人应当履行监护责任，维护精神障碍患者的合法权益，保障精神障碍患者及时接受治疗。
并列三项任务
-/
def check_8107e6000256_29 : Rule := ⟨"精神障碍患者的监护人", "履行监护责任", "维护精神障碍患者的合法权益", ["保障精神障碍患者及时接受治疗"]⟩
theorem rule_8107e6000256_29 (x : Record) :
    review check_8107e6000256_29 x = .missing ↔ gap check_8107e6000256_29 x :=
  missing_iff check_8107e6000256_29 x
example : tests check_8107e6000256_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十七条（节选）　市、县（市）区人民政府应当落实基本养老保险制度，保障老年人的基本生活。
并列两项任务
-/
def check_9463d9cc8fa7_17 : Rule := ⟨"市、县（市）区人民政府", "落实基本养老保险制度", "保障老年人的基本生活", []⟩
theorem rule_9463d9cc8fa7_17 (x : Record) :
    review check_9463d9cc8fa7_17 x = .missing ↔ gap check_9463d9cc8fa7_17 x :=
  missing_iff check_9463d9cc8fa7_17 x
example : tests check_9463d9cc8fa7_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十八条（节选）　市、县（市）区人民政府应当完善职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗保险体系，保障老年人的基本医疗需要。
并列两项任务
-/
def check_9463d9cc8fa7_18 : Rule := ⟨"市、县（市）区人民政府", "完善职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗保险体系", "保障老年人的基本医疗需要", []⟩
theorem rule_9463d9cc8fa7_18 (x : Record) :
    review check_9463d9cc8fa7_18 x = .missing ↔ gap check_9463d9cc8fa7_18 x :=
  missing_iff check_9463d9cc8fa7_18 x
example : tests check_9463d9cc8fa7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第三十三条（节选）　市、县（市）区人民政府及有关部门应当建立健全医疗卫生机构和养老机构的合作机制，支持和推动医疗卫生服务进入养老机构、社区；
并列两项任务
-/
def check_9463d9cc8fa7_33 : Rule := ⟨"市、县（市）区人民政府及有关部门", "建立健全医疗卫生机构和养老机构的合作机制", "支持和推动医疗卫生服务进入养老机构、社区", []⟩
theorem rule_9463d9cc8fa7_33 (x : Record) :
    review check_9463d9cc8fa7_33 x = .missing ↔ gap check_9463d9cc8fa7_33 x :=
  missing_iff check_9463d9cc8fa7_33 x
example : tests check_9463d9cc8fa7_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十四条（节选）　市、县（市）区人民政府应当培育、发展和扶持老年协会等老年人组织，加强老年人组织能力建设和规范化建设，促进老年人通过老年人组织参与社会活动。
并列三项任务
-/
def check_9463d9cc8fa7_44 : Rule := ⟨"市、县（市）区人民政府", "培育、发展和扶持老年协会等老年人组织", "加强老年人组织能力建设和规范化建设", ["促进老年人通过老年人组织参与社会活动"]⟩
theorem rule_9463d9cc8fa7_44 (x : Record) :
    review check_9463d9cc8fa7_44 x = .missing ↔ gap check_9463d9cc8fa7_44 x :=
  missing_iff check_9463d9cc8fa7_44 x
example : tests check_9463d9cc8fa7_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第二十八条（节选）　市、县（市）区人民政府应当加强肉品质量安全管理，完善肉品质量安全追溯监管体系建设，提高监管能力。
并列三项任务
-/
def check_d77b6c85b624_28 : Rule := ⟨"市、县（市）区人民政府", "加强肉品质量安全管理", "完善肉品质量安全追溯监管体系建设", ["提高监管能力"]⟩
theorem rule_d77b6c85b624_28 (x : Record) :
    review check_d77b6c85b624_28 x = .missing ↔ gap check_d77b6c85b624_28 x :=
  missing_iff check_d77b6c85b624_28 x
example : tests check_d77b6c85b624_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第六条（节选）　市、县（市）区人民政府应当加强节约用水科学技术研究和技术推广体系建设，培育和发展节水产业。
并列两项任务
-/
def check_3cc866b87cd9_6 : Rule := ⟨"市、县（市）区人民政府", "加强节约用水科学技术研究和技术推广体系建设", "培育和发展节水产业", []⟩
theorem rule_3cc866b87cd9_6 (x : Record) :
    review check_3cc866b87cd9_6 x = .missing ↔ gap check_3cc866b87cd9_6 x :=
  missing_iff check_3cc866b87cd9_6 x
example : tests check_3cc866b87cd9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十四条（节选）　市、县（市）区人民政府应当制定对污水、再生水、雨水、雪水等非常规水源开发利用项目的扶持政策，鼓励非常规水源的开发、利用。
并列两项任务
-/
def check_3cc866b87cd9_34 : Rule := ⟨"市、县（市）区人民政府", "制定对污水、再生水、雨水、雪水等非常规水源开发利用项目的扶持政策", "鼓励非常规水源的开发、利用", []⟩
theorem rule_3cc866b87cd9_34 (x : Record) :
    review check_3cc866b87cd9_34 x = .missing ↔ gap check_3cc866b87cd9_34 x :=
  missing_iff check_3cc866b87cd9_34 x
example : tests check_3cc866b87cd9_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第四十条（节选）　市、县（市）区人民政府应当加强节约用水监督管理，建立健全节约用水监督检查机制。
并列两项任务
-/
def check_3cc866b87cd9_40 : Rule := ⟨"市、县（市）区人民政府", "加强节约用水监督管理", "建立健全节约用水监督检查机制", []⟩
theorem rule_3cc866b87cd9_40 (x : Record) :
    review check_3cc866b87cd9_40 x = .missing ↔ gap check_3cc866b87cd9_40 x :=
  missing_iff check_3cc866b87cd9_40 x
example : tests check_3cc866b87cd9_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第十条（节选）　用能单位应当开展节能教育，组织有关人员参加节能培训。
并列两项任务
-/
def check_a3affde58831_10 : Rule := ⟨"用能单位", "开展节能教育", "组织有关人员参加节能培训", []⟩
theorem rule_a3affde58831_10 (x : Record) :
    review check_a3affde58831_10 x = .missing ↔ gap check_a3affde58831_10 x :=
  missing_iff check_a3affde58831_10 x
example : tests check_a3affde58831_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十七条（节选）　市、县（市）区人民政府应当指导街道办事处做好应急准备工作，强化应急状态下对街道办事处人、财、物的支持。
并列两项任务
-/
def check_f05c7bb461dc_27 : Rule := ⟨"市、县（市）区人民政府", "指导街道办事处做好应急准备工作", "强化应急状态下对街道办事处人、财、物的支持", []⟩
theorem rule_f05c7bb461dc_27 (x : Record) :
    review check_f05c7bb461dc_27 x = .missing ↔ gap check_f05c7bb461dc_27 x :=
  missing_iff check_f05c7bb461dc_27 x
example : tests check_f05c7bb461dc_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第十七条（节选）　公主岭市人民政府应当推广中水回用技术，提升中水产能，推动在高耗水领域优先使用中水，提高中水利用率。
并列四项任务
-/
def check_a5f58f2ad871_17 : Rule := ⟨"公主岭市人民政府", "推广中水回用技术", "提升中水产能", ["推动在高耗水领域优先使用中水", "提高中水利用率"]⟩
theorem rule_a5f58f2ad871_17 (x : Record) :
    review check_a5f58f2ad871_17 x = .missing ↔ gap check_a5f58f2ad871_17 x :=
  missing_iff check_a5f58f2ad871_17 x
example : tests check_a5f58f2ad871_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第十九条（节选）　市、公主岭市人民政府应当统筹推进流域生态环境保护与修复工作，建立长效机制，提高流域生态环境承载力。
并列三项任务
-/
def check_a5f58f2ad871_19 : Rule := ⟨"市、公主岭市人民政府", "统筹推进流域生态环境保护与修复工作", "建立长效机制", ["提高流域生态环境承载力"]⟩
theorem rule_a5f58f2ad871_19 (x : Record) :
    review check_a5f58f2ad871_19 x = .missing ↔ gap check_a5f58f2ad871_19 x :=
  missing_iff check_a5f58f2ad871_19 x
example : tests check_a5f58f2ad871_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第五条（节选）　市、县（市）区人民政府应当加强野生动物保护的宣传教育和科学知识普及工作，鼓励和支持基层群众性自治组织、社会组织、企业事业单位、志愿者开展野生动物保护法律法规和保护知识的宣传活动。
并列两项任务
-/
def check_0c94c44f86b9_5 : Rule := ⟨"市、县（市）区人民政府", "加强野生动物保护的宣传教育和科学知识普及工作", "鼓励和支持基层群众性自治组织、社会组织、企业事业单位、志愿者开展野生动物保护法律法规和保护知识的宣传活动", []⟩
theorem rule_0c94c44f86b9_5 (x : Record) :
    review check_0c94c44f86b9_5 x = .missing ↔ gap check_0c94c44f86b9_5 x :=
  missing_iff check_0c94c44f86b9_5 x
example : tests check_0c94c44f86b9_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第九条（节选）　市、县（市）区野生动物保护主管部门应当组织社会各方面力量，采取生物和工程技术等措施，维护和改善野生动物生存环境，保护和发展野生动物资源。
并列四项任务
-/
def check_0c94c44f86b9_9 : Rule := ⟨"市、县（市）区野生动物保护主管部门", "组织社会各方面力量", "采取生物和工程技术等措施", ["维护和改善野生动物生存环境", "保护和发展野生动物资源"]⟩
theorem rule_0c94c44f86b9_9 (x : Record) :
    review check_0c94c44f86b9_9 x = .missing ↔ gap check_0c94c44f86b9_9 x :=
  missing_iff check_0c94c44f86b9_9 x
example : tests check_0c94c44f86b9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第七条（节选）　市、县（市）区人民政府及有关部门应当组织开展饮用水水源保护的宣传教育，普及饮用水水源保护法律、法规和科学知识，提高公众参与饮用水水源保护的意识和能力。
并列三项任务
-/
def check_5c11ad1a5271_7 : Rule := ⟨"市、县（市）区人民政府及有关部门", "组织开展饮用水水源保护的宣传教育", "普及饮用水水源保护法律、法规和科学知识", ["提高公众参与饮用水水源保护的意识和能力"]⟩
theorem rule_5c11ad1a5271_7 (x : Record) :
    review check_5c11ad1a5271_7 x = .missing ↔ gap check_5c11ad1a5271_7 x :=
  missing_iff check_5c11ad1a5271_7 x
example : tests check_5c11ad1a5271_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
