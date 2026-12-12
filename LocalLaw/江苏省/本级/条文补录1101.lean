import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第七条（节选）　省人民政府、苏州市人民政府应当支持试验区与中国（江苏）自由贸易试验区联动创新发展，促进试验区与自由贸易试验区在制度创新、开放创新、金融创新、科技创新等方面的融合，推动人才、资本、科技、资源的有机联动。
并列三项任务
-/
def check_7fc69fc23cde_7 : Rule := ⟨"省人民政府、苏州市人民政府", "支持试验区与中国（江苏）自由贸易试验区联动创新发展", "促进试验区与自由贸易试验区在制度创新、开放创新、金融创新、科技创新等方面的融合", ["推动人才、资本、科技、资源的有机联动"]⟩
theorem rule_7fc69fc23cde_7 (x : Record) :
    review check_7fc69fc23cde_7 x = .missing ↔ gap check_7fc69fc23cde_7 x :=
  missing_iff check_7fc69fc23cde_7 x
example : tests check_7fc69fc23cde_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二十七条（节选）　热线主管部门、热线工作机构、承办单位、有关机关应当建立健全12345热线信息安全保障制度，落实信息安全保障责任，加强业务系统数据传输、访问查询、信息共享的全过程安全管理。
并列三项任务
-/
def check_aa13687ab1fb_27 : Rule := ⟨"热线主管部门、热线工作机构、承办单位、有关机关", "建立健全12345热线信息安全保障制度", "落实信息安全保障责任", ["加强业务系统数据传输、访问查询、信息共享的全过程安全管理"]⟩
theorem rule_aa13687ab1fb_27 (x : Record) :
    review check_aa13687ab1fb_27 x = .missing ↔ gap check_aa13687ab1fb_27 x :=
  missing_iff check_aa13687ab1fb_27 x
example : tests check_aa13687ab1fb_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二十八条（节选）　热线工作机构应当建立健全12345热线平台建设、运行、管理、质量检查以及效能评价等制度，推动12345热线标准化、规范化运行。
并列两项任务
-/
def check_aa13687ab1fb_28 : Rule := ⟨"热线工作机构", "建立健全12345热线平台建设、运行、管理、质量检查以及效能评价等制度", "推动12345热线标准化、规范化运行", []⟩
theorem rule_aa13687ab1fb_28 (x : Record) :
    review check_aa13687ab1fb_28 x = .missing ↔ gap check_aa13687ab1fb_28 x :=
  missing_iff check_aa13687ab1fb_28 x
example : tests check_aa13687ab1fb_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第三十条（节选）　热线主管部门应当加强12345热线工作队伍建设，定期开展业务培训、工作交流、经验总结推广等活动，做好热线工作人员的人文关怀、心理疏导和激励引导，提升工作人员业务素质和岗位认同。
并列四项任务
-/
def check_aa13687ab1fb_30 : Rule := ⟨"热线主管部门", "加强12345热线工作队伍建设", "定期开展业务培训、工作交流、经验总结推广等活动", ["做好热线工作人员的人文关怀、心理疏导和激励引导", "提升工作人员业务素质和岗位认同"]⟩
theorem rule_aa13687ab1fb_30 (x : Record) :
    review check_aa13687ab1fb_30 x = .missing ↔ gap check_aa13687ab1fb_30 x :=
  missing_iff check_aa13687ab1fb_30 x
example : tests check_aa13687ab1fb_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第七条（节选）　人力资源社会保障部门应当收集、提供、发布继续教育信息，协调、指导继续教育培训机构的教育活动。
并列两项任务
-/
def check_f57fb986f099_7 : Rule := ⟨"人力资源社会保障部门", "收集、提供、发布继续教育信息", "协调、指导继续教育培训机构的教育活动", []⟩
theorem rule_f57fb986f099_7 (x : Record) :
    review check_f57fb986f099_7 x = .missing ↔ gap check_f57fb986f099_7 x :=
  missing_iff check_f57fb986f099_7 x
example : tests check_f57fb986f099_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第八条（节选）　县级以上地方人民政府及其有关部门应当加强对企业、事业单位专利工作的指导和服务，鼓励并支持其制定和实施专利发展战略，推动有关专利管理规范的落实，提高自主创新能力和专利运用水平；
并列四项任务
-/
def check_7a93a91a588b_8 : Rule := ⟨"县级以上地方人民政府及其有关部门", "加强对企业、事业单位专利工作的指导和服务", "鼓励并支持其制定和实施专利发展战略", ["推动有关专利管理规范的落实", "提高自主创新能力和专利运用水平"]⟩
theorem rule_7a93a91a588b_8 (x : Record) :
    review check_7a93a91a588b_8 x = .missing ↔ gap check_7a93a91a588b_8 x :=
  missing_iff check_7a93a91a588b_8 x
example : tests check_7a93a91a588b_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第三十一条（节选）　中药材生产经营企业、使用单位应当遵守相关法律、法规和技术标准，建立健全信息化追溯管理制度。
并列两项任务
-/
def check_ce5961234a58_31 : Rule := ⟨"中药材生产经营企业、使用单位", "遵守相关法律、法规和技术标准", "建立健全信息化追溯管理制度", []⟩
theorem rule_ce5961234a58_31 (x : Record) :
    review check_ce5961234a58_31 x = .missing ↔ gap check_ce5961234a58_31 x :=
  missing_iff check_ce5961234a58_31 x
example : tests check_ce5961234a58_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第二十八条（节选）　地方各级人民政府应当完善政府主导、部门协作、统筹安排、产业带动的农民教育培训机制，组织开展农业技能培训、返乡创业创新培训和转产就业技能培训；
并列两项任务
-/
def check_5137605e8517_28 : Rule := ⟨"地方各级人民政府", "完善政府主导、部门协作、统筹安排、产业带动的农民教育培训机制", "组织开展农业技能培训、返乡创业创新培训和转产就业技能培训", []⟩
theorem rule_5137605e8517_28 (x : Record) :
    review check_5137605e8517_28 x = .missing ↔ gap check_5137605e8517_28 x :=
  missing_iff check_5137605e8517_28 x
example : tests check_5137605e8517_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第二十九条（节选）　县级以上地方人民政府及其教育、人力资源社会保障等有关部门应当支持举办面向农业农村的职业教育，强化校地合作、育训结合，推动农民培训和职业教育有效互通和衔接；
并列三项任务
-/
def check_5137605e8517_29 : Rule := ⟨"县级以上地方人民政府及其教育、人力资源社会保障等有关部门", "支持举办面向农业农村的职业教育", "强化校地合作、育训结合", ["推动农民培训和职业教育有效互通和衔接"]⟩
theorem rule_5137605e8517_29 (x : Record) :
    review check_5137605e8517_29 x = .missing ↔ gap check_5137605e8517_29 x :=
  missing_iff check_5137605e8517_29 x
example : tests check_5137605e8517_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第三十七条（节选）　地方各级人民政府应当保护、传承、发展乡村优秀传统文化，推进优秀农耕文化遗产识别评估、保护传承和转化创新；
并列两项任务
-/
def check_5137605e8517_37 : Rule := ⟨"地方各级人民政府", "保护、传承、发展乡村优秀传统文化", "推进优秀农耕文化遗产识别评估、保护传承和转化创新", []⟩
theorem rule_5137605e8517_37 (x : Record) :
    review check_5137605e8517_37 x = .missing ↔ gap check_5137605e8517_37 x :=
  missing_iff check_5137605e8517_37 x
example : tests check_5137605e8517_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第五十三条（节选）　地方各级人民政府应当健全常态化管理和应急管理动态衔接的基层治理机制，构建网格化管理、精细化服务、信息化支撑、开放共享的基层管理服务平台，提升乡村数字治理能力；
并列三项任务
-/
def check_5137605e8517_53 : Rule := ⟨"地方各级人民政府", "健全常态化管理和应急管理动态衔接的基层治理机制", "构建网格化管理、精细化服务、信息化支撑、开放共享的基层管理服务平台", ["提升乡村数字治理能力"]⟩
theorem rule_5137605e8517_53 (x : Record) :
    review check_5137605e8517_53 x = .missing ↔ gap check_5137605e8517_53 x :=
  missing_iff check_5137605e8517_53 x
example : tests check_5137605e8517_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第五十六条（节选）　地方各级人民政府应当完善就业优先政策，优化创新创业环境，鼓励、引导农民工、大学生、退役军人等返乡创业，支持农民就地就近就业创业；
并列四项任务
-/
def check_5137605e8517_56 : Rule := ⟨"地方各级人民政府", "完善就业优先政策", "优化创新创业环境", ["鼓励、引导农民工、大学生、退役军人等返乡创业", "支持农民就地就近就业创业"]⟩
theorem rule_5137605e8517_56 (x : Record) :
    review check_5137605e8517_56 x = .missing ↔ gap check_5137605e8517_56 x :=
  missing_iff check_5137605e8517_56 x
example : tests check_5137605e8517_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第六十三条（节选）　地方各级人民政府应当深化供销合作社综合改革，推动其加快成为服务农民生产生活综合平台；
并列两项任务
-/
def check_5137605e8517_63 : Rule := ⟨"地方各级人民政府", "深化供销合作社综合改革", "推动其加快成为服务农民生产生活综合平台", []⟩
theorem rule_5137605e8517_63 (x : Record) :
    review check_5137605e8517_63 x = .missing ↔ gap check_5137605e8517_63 x :=
  missing_iff check_5137605e8517_63 x
example : tests check_5137605e8517_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第二十条（节选）　市人民政府及其有关部门应当加强风景区内道路、通信、供水、排水、供电、供气等基础设施建设，改善交通、服务设施和游览条件。
并列两项任务
-/
def check_e5b45b057b67_20 : Rule := ⟨"市人民政府及其有关部门", "加强风景区内道路、通信、供水、排水、供电、供气等基础设施建设", "改善交通、服务设施和游览条件", []⟩
theorem rule_e5b45b057b67_20 (x : Record) :
    review check_e5b45b057b67_20 x = .missing ↔ gap check_e5b45b057b67_20 x :=
  missing_iff check_e5b45b057b67_20 x
example : tests check_e5b45b057b67_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第二十二条（节选）　人力资源社会保障、数据等部门应当支持人力资源服务业数字化转型，促进人力资源数据资源开发利用，探索人力资源规划、招聘引进、使用开发、培养考核等全产业链数字化。
并列三项任务
-/
def check_4ca68e2d3199_22 : Rule := ⟨"人力资源社会保障、数据等部门", "支持人力资源服务业数字化转型", "促进人力资源数据资源开发利用", ["探索人力资源规划、招聘引进、使用开发、培养考核等全产业链数字化"]⟩
theorem rule_4ca68e2d3199_22 (x : Record) :
    review check_4ca68e2d3199_22 x = .missing ↔ gap check_4ca68e2d3199_22 x :=
  missing_iff check_4ca68e2d3199_22 x
example : tests check_4ca68e2d3199_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第四十条（节选）　人力资源服务机构应当建立个人信息保护、个人信息安全监测预警等机制，采取必要措施防范盗取个人信息等违法行为。
并列两项任务
-/
def check_4ca68e2d3199_40 : Rule := ⟨"人力资源服务机构", "建立个人信息保护、个人信息安全监测预警等机制", "采取必要措施防范盗取个人信息等违法行为", []⟩
theorem rule_4ca68e2d3199_40 (x : Record) :
    review check_4ca68e2d3199_40 x = .missing ↔ gap check_4ca68e2d3199_40 x :=
  missing_iff check_4ca68e2d3199_40 x
example : tests check_4ca68e2d3199_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第二十一条（节选）　省人民代表大会常务委员会代表工作机构应当加强与承办单位和相关代表的联系，督促代表建议、批评和意见办理工作的落实；
并列两项任务
-/
def check_dc69ed600c13_21 : Rule := ⟨"省人民代表大会常务委员会代表工作机构", "加强与承办单位和相关代表的联系", "督促代表建议、批评和意见办理工作的落实", []⟩
theorem rule_dc69ed600c13_21 (x : Record) :
    review check_dc69ed600c13_21 x = .missing ↔ gap check_dc69ed600c13_21 x :=
  missing_iff check_dc69ed600c13_21 x
example : tests check_dc69ed600c13_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第四十九条（节选）　海关、商务等有关部门应当落实国家精简进出口监管证件和优化办证程序的要求，优化口岸通关流程和作业方式，推广应用进出口申报、检验、税费报缴、保证保险等环节的便利化措施；
并列三项任务
-/
def check_db1269d466ad_49 : Rule := ⟨"海关、商务等有关部门", "落实国家精简进出口监管证件和优化办证程序的要求", "优化口岸通关流程和作业方式", ["推广应用进出口申报、检验、税费报缴、保证保险等环节的便利化措施"]⟩
theorem rule_db1269d466ad_49 (x : Record) :
    review check_db1269d466ad_49 x = .missing ↔ gap check_db1269d466ad_49 x :=
  missing_iff check_db1269d466ad_49 x
example : tests check_db1269d466ad_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第七十五条（节选）　人民法院应当建立健全网上诉讼服务机制，提供诉讼指引、诉讼辅助、纠纷解决、审判事务等诉讼服务网上办理。
并列两项任务
-/
def check_db1269d466ad_75 : Rule := ⟨"人民法院", "建立健全网上诉讼服务机制", "提供诉讼指引、诉讼辅助、纠纷解决、审判事务等诉讼服务网上办理", []⟩
theorem rule_db1269d466ad_75 (x : Record) :
    review check_db1269d466ad_75 x = .missing ↔ gap check_db1269d466ad_75 x :=
  missing_iff check_db1269d466ad_75 x
example : tests check_db1269d466ad_75 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第十六条（节选）　工业和信息化、商务、文化和旅游等部门应当引导和支持传统工艺美术生产经营者培育、推广特色品牌、区域品牌，推进产品设计、文化创意、技术创新与品牌建设融合发展；
并列两项任务
-/
def check_3a6dba065945_16 : Rule := ⟨"工业和信息化、商务、文化和旅游等部门", "引导和支持传统工艺美术生产经营者培育、推广特色品牌、区域品牌", "推进产品设计、文化创意、技术创新与品牌建设融合发展", []⟩
theorem rule_3a6dba065945_16 (x : Record) :
    review check_3a6dba065945_16 x = .missing ↔ gap check_3a6dba065945_16 x :=
  missing_iff check_3a6dba065945_16 x
example : tests check_3a6dba065945_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第二十三条（节选）　利用财政性资金设立的研究开发机构、高等学校等单位应当明确专门机构负责科技成果转化工作，加强专业化队伍建设；
并列两项任务
-/
def check_dffa907e08c8_23 : Rule := ⟨"利用财政性资金设立的研究开发机构、高等学校等单位", "明确专门机构负责科技成果转化工作", "加强专业化队伍建设", []⟩
theorem rule_dffa907e08c8_23 (x : Record) :
    review check_dffa907e08c8_23 x = .missing ↔ gap check_dffa907e08c8_23 x :=
  missing_iff check_dffa907e08c8_23 x
example : tests check_dffa907e08c8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第四十五条（节选）　县级以上地方人民政府及其有关部门应当加强科技成果转化过程中的知识产权保护和管理工作，指导企业、研究开发机构和高等学校建立健全知识产权管理制度；
并列两项任务
-/
def check_dffa907e08c8_45 : Rule := ⟨"县级以上地方人民政府及其有关部门", "加强科技成果转化过程中的知识产权保护和管理工作", "指导企业、研究开发机构和高等学校建立健全知识产权管理制度", []⟩
theorem rule_dffa907e08c8_45 (x : Record) :
    review check_dffa907e08c8_45 x = .missing ↔ gap check_dffa907e08c8_45 x :=
  missing_iff check_dffa907e08c8_45 x
example : tests check_dffa907e08c8_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第六条（节选）　省、无锡市人力资源社会保障部门应当加强宜兴陶瓷领域技术技能人才队伍建设，指导、支持宜兴陶瓷领域人才引进、培育、评价、激励等工作。
并列两项任务
-/
def check_31fb58e69907_6 : Rule := ⟨"省、无锡市人力资源社会保障部门", "加强宜兴陶瓷领域技术技能人才队伍建设", "指导、支持宜兴陶瓷领域人才引进、培育、评价、激励等工作", []⟩
theorem rule_31fb58e69907_6 (x : Record) :
    review check_31fb58e69907_6 x = .missing ↔ gap check_31fb58e69907_6 x :=
  missing_iff check_31fb58e69907_6 x
example : tests check_31fb58e69907_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第十三条（节选）　省、无锡市、宜兴市人民政府及其有关部门应当加强对以宜兴紫砂陶、均陶等制作技艺为代表的宜兴陶瓷非物质文化遗产的保护传承，并支持具备条件的宜兴陶瓷非物质文化遗产申报国家级非物质文化遗产代表性项目、人类非物质文化遗产代表作。
并列两项任务
-/
def check_31fb58e69907_13 : Rule := ⟨"省、无锡市、宜兴市人民政府及其有关部门", "加强对以宜兴紫砂陶、均陶等制作技艺为代表的宜兴陶瓷非物质文化遗产的保护传承", "并支持具备条件的宜兴陶瓷非物质文化遗产申报国家级非物质文化遗产代表性项目、人类非物质文化遗产代表作", []⟩
theorem rule_31fb58e69907_13 (x : Record) :
    review check_31fb58e69907_13 x = .missing ↔ gap check_31fb58e69907_13 x :=
  missing_iff check_31fb58e69907_13 x
example : tests check_31fb58e69907_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第十四条（节选）　人民法院、人民检察院和市场监管、知识产权、版权、公安、司法行政等部门应当加强对宜兴陶瓷知识产权的保护，完善知识产权快速协同保护机制、纠纷多元化解决机制和维权援助机制；
并列两项任务
-/
def check_31fb58e69907_14 : Rule := ⟨"人民法院、人民检察院和市场监管、知识产权、版权、公安、司法行政等部门", "加强对宜兴陶瓷知识产权的保护", "完善知识产权快速协同保护机制、纠纷多元化解决机制和维权援助机制", []⟩
theorem rule_31fb58e69907_14 (x : Record) :
    review check_31fb58e69907_14 x = .missing ↔ gap check_31fb58e69907_14 x :=
  missing_iff check_31fb58e69907_14 x
example : tests check_31fb58e69907_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第十五条（节选）　宜兴市人民政府及其有关部门应当加强宜兴陶瓷宣传，组织开展陶瓷学术交流、境内外巡展、技艺大赛等活动；
并列两项任务
-/
def check_31fb58e69907_15 : Rule := ⟨"宜兴市人民政府及其有关部门", "加强宜兴陶瓷宣传", "组织开展陶瓷学术交流、境内外巡展、技艺大赛等活动", []⟩
theorem rule_31fb58e69907_15 (x : Record) :
    review check_31fb58e69907_15 x = .missing ↔ gap check_31fb58e69907_15 x :=
  missing_iff check_31fb58e69907_15 x
example : tests check_31fb58e69907_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十条（节选）　宜兴市人民政府及其有关部门应当采取措施，完善园区基础设施和配套服务，引导资本、技术、人力资源等要素聚集。
并列三项任务
-/
def check_31fb58e69907_20 : Rule := ⟨"宜兴市人民政府及其有关部门", "采取措施", "完善园区基础设施和配套服务", ["引导资本、技术、人力资源等要素聚集"]⟩
theorem rule_31fb58e69907_20 (x : Record) :
    review check_31fb58e69907_20 x = .missing ↔ gap check_31fb58e69907_20 x :=
  missing_iff check_31fb58e69907_20 x
example : tests check_31fb58e69907_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十二条（节选）　省、无锡市、宜兴市发展改革、商务、工业和信息化、科技等部门应当支持发展宜兴陶瓷产业总部经济，鼓励和支持境内外陶瓷龙头企业在宜兴市建立总部机构、打造总部基地。
并列两项任务
-/
def check_31fb58e69907_22 : Rule := ⟨"省、无锡市、宜兴市发展改革、商务、工业和信息化、科技等部门", "支持发展宜兴陶瓷产业总部经济", "鼓励和支持境内外陶瓷龙头企业在宜兴市建立总部机构、打造总部基地", []⟩
theorem rule_31fb58e69907_22 (x : Record) :
    review check_31fb58e69907_22 x = .missing ↔ gap check_31fb58e69907_22 x :=
  missing_iff check_31fb58e69907_22 x
example : tests check_31fb58e69907_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十四条（节选）　省、无锡市、宜兴市商务等部门应当引导和支持宜兴陶瓷电子商务发展，推动建设宜兴陶瓷电商产业集聚区、产业带展示选品中心等，培育和推广陶瓷新零售、跨境电子商务、直播电商等新业态。
并列三项任务
-/
def check_31fb58e69907_24 : Rule := ⟨"省、无锡市、宜兴市商务等部门", "引导和支持宜兴陶瓷电子商务发展", "推动建设宜兴陶瓷电商产业集聚区、产业带展示选品中心等", ["培育和推广陶瓷新零售、跨境电子商务、直播电商等新业态"]⟩
theorem rule_31fb58e69907_24 (x : Record) :
    review check_31fb58e69907_24 x = .missing ↔ gap check_31fb58e69907_24 x :=
  missing_iff check_31fb58e69907_24 x
example : tests check_31fb58e69907_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十七条（节选）　省、无锡市、宜兴市人民政府及其有关部门应当推动宜兴陶瓷国际化发展，推进宜兴陶瓷产业园区与综合保税区、保税物流中心等开放平台联动发展，支持建设具备设计、定制、展示、交易、交流、合作、物流、鉴定等功能的国际陶瓷博览运营平台，支持宜兴陶瓷企业通过利用跨境电商、参加国际性展会等方式拓展国际市场。
并列四项任务
-/
def check_31fb58e69907_27 : Rule := ⟨"省、无锡市、宜兴市人民政府及其有关部门", "推动宜兴陶瓷国际化发展", "推进宜兴陶瓷产业园区与综合保税区、保税物流中心等开放平台联动发展", ["支持建设具备设计、定制、展示、交易、交流、合作、物流、鉴定等功能的国际陶瓷博览运营平台", "支持宜兴陶瓷企业通过利用跨境电商、参加国际性展会等方式拓展国际市场"]⟩
theorem rule_31fb58e69907_27 (x : Record) :
    review check_31fb58e69907_27 x = .missing ↔ gap check_31fb58e69907_27 x :=
  missing_iff check_31fb58e69907_27 x
example : tests check_31fb58e69907_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三十七条（节选）　省、无锡市、宜兴市市场监管、工业和信息化等部门应当推动制定和完善陶瓷原料、制品质量等相关标准，促进宜兴陶瓷标准体系建设。
并列两项任务
-/
def check_31fb58e69907_37 : Rule := ⟨"省、无锡市、宜兴市市场监管、工业和信息化等部门", "推动制定和完善陶瓷原料、制品质量等相关标准", "促进宜兴陶瓷标准体系建设", []⟩
theorem rule_31fb58e69907_37 (x : Record) :
    review check_31fb58e69907_37 x = .missing ↔ gap check_31fb58e69907_37 x :=
  missing_iff check_31fb58e69907_37 x
example : tests check_31fb58e69907_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第七条（节选）　律师、基层法律服务工作者、公证、司法鉴定、仲裁等法律服务行业协会应当加强行业自律，组织、引导、监督会员参与公共法律服务。
并列两项任务
-/
def check_0c30386814eb_7 : Rule := ⟨"律师、基层法律服务工作者、公证、司法鉴定、仲裁等法律服务行业协会", "加强行业自律", "组织、引导、监督会员参与公共法律服务", []⟩
theorem rule_0c30386814eb_7 (x : Record) :
    review check_0c30386814eb_7 x = .missing ↔ gap check_0c30386814eb_7 x :=
  missing_iff check_0c30386814eb_7 x
example : tests check_0c30386814eb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第十条（节选）　养老服务行业协会应当加强行业自律和诚信建设，建立健全行业规范，推动养老服务标准实施，引导和规范养老服务发展。
并列四项任务
-/
def check_56e31841522b_10 : Rule := ⟨"养老服务行业协会", "加强行业自律和诚信建设", "建立健全行业规范", ["推动养老服务标准实施", "引导和规范养老服务发展"]⟩
theorem rule_56e31841522b_10 (x : Record) :
    review check_56e31841522b_10 x = .missing ↔ gap check_56e31841522b_10 x :=
  missing_iff check_56e31841522b_10 x
example : tests check_56e31841522b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当制定闲置资源改造为养老服务设施的办法，规范闲置资源改造手续办理。
并列两项任务
-/
def check_56e31841522b_26 : Rule := ⟨"市、县（市、区）人民政府", "制定闲置资源改造为养老服务设施的办法", "规范闲置资源改造手续办理", []⟩
theorem rule_56e31841522b_26 (x : Record) :
    review check_56e31841522b_26 x = .missing ↔ gap check_56e31841522b_26 x :=
  missing_iff check_56e31841522b_26 x
example : tests check_56e31841522b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第三十七条（节选）　设区的市、县（市、区）人民政府及其住房城乡建设等部门应当推进住宅区、社区公共服务场所的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的公共设施的适老化改造，推进符合电梯增设条件的公共场所和已建成多层住宅加装电梯。
并列两项任务
-/
def check_56e31841522b_37 : Rule := ⟨"设区的市、县（市、区）人民政府及其住房城乡建设等部门", "推进住宅区、社区公共服务场所的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的公共设施的适老化改造", "推进符合电梯增设条件的公共场所和已建成多层住宅加装电梯", []⟩
theorem rule_56e31841522b_37 (x : Record) :
    review check_56e31841522b_37 x = .missing ↔ gap check_56e31841522b_37 x :=
  missing_iff check_56e31841522b_37 x
example : tests check_56e31841522b_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第四十二条（节选）　养老机构应当实行二十四小时值班，做好老年人照料护理工作。
并列两项任务
-/
def check_56e31841522b_42 : Rule := ⟨"养老机构", "实行二十四小时值班", "做好老年人照料护理工作", []⟩
theorem rule_56e31841522b_42 (x : Record) :
    review check_56e31841522b_42 x = .missing ↔ gap check_56e31841522b_42 x :=
  missing_iff check_56e31841522b_42 x
example : tests check_56e31841522b_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第五十六条（节选）　卫生健康、民政、医疗保障部门应当发挥中医药在健康养老中的作用，推广应用适用于老年人的中医药技术、方法和中医特色医养康养结合服务。
并列两项任务
-/
def check_56e31841522b_56 : Rule := ⟨"卫生健康、民政、医疗保障部门", "发挥中医药在健康养老中的作用", "推广应用适用于老年人的中医药技术、方法和中医特色医养康养结合服务", []⟩
theorem rule_56e31841522b_56 (x : Record) :
    review check_56e31841522b_56 x = .missing ↔ gap check_56e31841522b_56 x :=
  missing_iff check_56e31841522b_56 x
example : tests check_56e31841522b_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第三十一条（节选）　农业机械化主管部门应当提高安全监督管理能力，配备相应执法装备。
并列两项任务
-/
def check_911b9463b56c_31 : Rule := ⟨"农业机械化主管部门", "提高安全监督管理能力", "配备相应执法装备", []⟩
theorem rule_911b9463b56c_31 (x : Record) :
    review check_911b9463b56c_31 x = .missing ↔ gap check_911b9463b56c_31 x :=
  missing_iff check_911b9463b56c_31 x
example : tests check_911b9463b56c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第三十四条（节选）　地方各级人民政府应当鼓励、支持农村集体经济组织、生产经营企业、科技服务单位和农民兴办农业机械服务组织，建立服务网点；
并列两项任务
-/
def check_6b293e4f4efd_34 : Rule := ⟨"地方各级人民政府", "鼓励、支持农村集体经济组织、生产经营企业、科技服务单位和农民兴办农业机械服务组织", "建立服务网点", []⟩
theorem rule_6b293e4f4efd_34 (x : Record) :
    review check_6b293e4f4efd_34 x = .missing ↔ gap check_6b293e4f4efd_34 x :=
  missing_iff check_6b293e4f4efd_34 x
example : tests check_6b293e4f4efd_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第三十八条（节选）　农业机械管理部门应当组织、协调农业机械跨区作业，提供技术和信息服务，并实施安全监督管理。
并列三项任务
-/
def check_6b293e4f4efd_38 : Rule := ⟨"农业机械管理部门", "组织、协调农业机械跨区作业", "提供技术和信息服务", ["并实施安全监督管理"]⟩
theorem rule_6b293e4f4efd_38 (x : Record) :
    review check_6b293e4f4efd_38 x = .missing ↔ gap check_6b293e4f4efd_38 x :=
  missing_iff check_6b293e4f4efd_38 x
example : tests check_6b293e4f4efd_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第二十五条（节选）　省、设区的市和开发县农业综合开发主管部门应当建立健全计划、执行、监督相互制约机制，做好对农业综合开发工程建设、资金使用、项目运营等情况的监督检查工作，接受审计、监察等机关的监督。
并列三项任务
-/
def check_10687ce7411d_25 : Rule := ⟨"省、设区的市和开发县农业综合开发主管部门", "建立健全计划、执行、监督相互制约机制", "做好对农业综合开发工程建设、资金使用、项目运营等情况的监督检查工作", ["接受审计、监察等机关的监督"]⟩
theorem rule_10687ce7411d_25 (x : Record) :
    review check_10687ce7411d_25 x = .missing ↔ gap check_10687ce7411d_25 x :=
  missing_iff check_10687ce7411d_25 x
example : tests check_10687ce7411d_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第二十八条（节选）　农业农村主管部门应当加强对农产品生产记录格式和内容的指导，推广农产品生产记录范本，支持农产品生产者采用现代信息技术手段采集、存留生产记录和受检情况记录。
并列三项任务
-/
def check_712c51b3bf79_28 : Rule := ⟨"农业农村主管部门", "加强对农产品生产记录格式和内容的指导", "推广农产品生产记录范本", ["支持农产品生产者采用现代信息技术手段采集、存留生产记录和受检情况记录"]⟩
theorem rule_712c51b3bf79_28 (x : Record) :
    review check_712c51b3bf79_28 x = .missing ↔ gap check_712c51b3bf79_28 x :=
  missing_iff check_712c51b3bf79_28 x
example : tests check_712c51b3bf79_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第二十四条（节选）　县（市、区）人民政府应当组织有关部门以及乡镇人民政府加强农村公路相关法律、法规宣传教育，提高全社会交通安全意识和爱路护路意识。
并列两项任务
-/
def check_d1053381eeca_24 : Rule := ⟨"县（市、区）人民政府", "组织有关部门以及乡镇人民政府加强农村公路相关法律、法规宣传教育", "提高全社会交通安全意识和爱路护路意识", []⟩
theorem rule_d1053381eeca_24 (x : Record) :
    review check_d1053381eeca_24 x = .missing ↔ gap check_d1053381eeca_24 x :=
  missing_iff check_d1053381eeca_24 x
example : tests check_d1053381eeca_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府应当加强本行政区域内农村公路的货物运输源头超限超载治理工作，组织交通运输、公安、工业和信息化、住房和城乡建设、自然资源、水利、市场监管等有关部门，加强对货运源头单位货物装载环节的监督检查。
并列三项任务
-/
def check_d1053381eeca_29 : Rule := ⟨"设区的市、县（市、区）人民政府", "加强本行政区域内农村公路的货物运输源头超限超载治理工作", "组织交通运输、公安、工业和信息化、住房和城乡建设、自然资源、水利、市场监管等有关部门", ["加强对货运源头单位货物装载环节的监督检查"]⟩
theorem rule_d1053381eeca_29 (x : Record) :
    review check_d1053381eeca_29 x = .missing ↔ gap check_d1053381eeca_29 x :=
  missing_iff check_d1053381eeca_29 x
example : tests check_d1053381eeca_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十七条（节选）　县（市、区）人民政府应当组织交通运输、财政等部门编制农村公路养护发展规划，健全养护评价机制，保障农村公路养护质量。
并列三项任务
-/
def check_d1053381eeca_37 : Rule := ⟨"县（市、区）人民政府", "组织交通运输、财政等部门编制农村公路养护发展规划", "健全养护评价机制", ["保障农村公路养护质量"]⟩
theorem rule_d1053381eeca_37 (x : Record) :
    review check_d1053381eeca_37 x = .missing ↔ gap check_d1053381eeca_37 x :=
  missing_iff check_d1053381eeca_37 x
example : tests check_d1053381eeca_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第四十二条（节选）　县（市、区）人民政府应当组织有关部门按照国家和省有关规定，统筹城乡绿化、特色田园乡村、旅游乡村建设，实施农村公路路域环境综合治理，推进农村公路沿线洁化、绿化、美化，促进农村公路与生态环境自然和谐。
并列五项任务
-/
def check_d1053381eeca_42 : Rule := ⟨"县（市、区）人民政府", "组织有关部门按照国家和省有关规定", "统筹城乡绿化、特色田园乡村、旅游乡村建设", ["实施农村公路路域环境综合治理", "推进农村公路沿线洁化、绿化、美化", "促进农村公路与生态环境自然和谐"]⟩
theorem rule_d1053381eeca_42 (x : Record) :
    review check_d1053381eeca_42 x = .missing ↔ gap check_d1053381eeca_42 x :=
  missing_iff check_d1053381eeca_42 x
example : tests check_d1053381eeca_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第十六条（节选）　县（市、区）人民政府应当加强对农村河道管护工作的组织领导和监督检查，建立健全农村河道管护机制，完善管护责任体系。
并列三项任务
-/
def check_f9e081984c0b_16 : Rule := ⟨"县（市、区）人民政府", "加强对农村河道管护工作的组织领导和监督检查", "建立健全农村河道管护机制", ["完善管护责任体系"]⟩
theorem rule_f9e081984c0b_16 (x : Record) :
    review check_f9e081984c0b_16 x = .missing ↔ gap check_f9e081984c0b_16 x :=
  missing_iff check_f9e081984c0b_16 x
example : tests check_f9e081984c0b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第二十条（节选）　县（市、区）人民政府水行政主管部门应当培育河道维修养护市场，规范市场秩序，提高农村河道维修养护效能。
并列三项任务
-/
def check_f9e081984c0b_20 : Rule := ⟨"县（市、区）人民政府水行政主管部门", "培育河道维修养护市场", "规范市场秩序", ["提高农村河道维修养护效能"]⟩
theorem rule_f9e081984c0b_20 (x : Record) :
    review check_f9e081984c0b_20 x = .missing ↔ gap check_f9e081984c0b_20 x :=
  missing_iff check_f9e081984c0b_20 x
example : tests check_f9e081984c0b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第四十五条（节选）　县（市、区）人民政府水利、农业农村、财政等部门应当培育和扶持农民用水合作组织建设，支持农民用水合作组织创新发展。
并列两项任务
-/
def check_f9e081984c0b_45 : Rule := ⟨"县（市、区）人民政府水利、农业农村、财政等部门", "培育和扶持农民用水合作组织建设", "支持农民用水合作组织创新发展", []⟩
theorem rule_f9e081984c0b_45 (x : Record) :
    review check_f9e081984c0b_45 x = .missing ↔ gap check_f9e081984c0b_45 x :=
  missing_iff check_f9e081984c0b_45 x
example : tests check_f9e081984c0b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第五十三条（节选）　县（市、区）人民政府应当组织有关部门建立完善县域范围内的河道管护、灌区管理、农村供水工程管理等信息系统，构建重要水源地的水环境监测站网、农田灌排骨干工程自动化监控系统，管理信息网络覆盖到乡镇、大中型灌区管理单位。
并列三项任务
-/
def check_f9e081984c0b_53 : Rule := ⟨"县（市、区）人民政府", "组织有关部门建立完善县域范围内的河道管护、灌区管理、农村供水工程管理等信息系统", "构建重要水源地的水环境监测站网、农田灌排骨干工程自动化监控系统", ["管理信息网络覆盖到乡镇、大中型灌区管理单位"]⟩
theorem rule_f9e081984c0b_53 (x : Record) :
    review check_f9e081984c0b_53 x = .missing ↔ gap check_f9e081984c0b_53 x :=
  missing_iff check_f9e081984c0b_53 x
example : tests check_f9e081984c0b_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第九条（节选）　相关行业协会应当强化行业自律，推进行业规范和自我约束，促进行业健康发展。
并列三项任务
-/
def check_270edf5e71bd_9 : Rule := ⟨"相关行业协会", "强化行业自律", "推进行业规范和自我约束", ["促进行业健康发展"]⟩
theorem rule_270edf5e71bd_9 (x : Record) :
    review check_270edf5e71bd_9 x = .missing ↔ gap check_270edf5e71bd_9 x :=
  missing_iff check_270edf5e71bd_9 x
example : tests check_270edf5e71bd_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第五十二条（节选）　省医疗保障行政部门应当规范医疗服务价格项目管理，建立灵敏有度的价格动态调整机制，发挥价格合理补偿功能，建立价格成本调查、价格监测和信息发布机制。
并列四项任务
-/
def check_270edf5e71bd_52 : Rule := ⟨"省医疗保障行政部门", "规范医疗服务价格项目管理", "建立灵敏有度的价格动态调整机制", ["发挥价格合理补偿功能", "建立价格成本调查、价格监测和信息发布机制"]⟩
theorem rule_270edf5e71bd_52 (x : Record) :
    review check_270edf5e71bd_52 x = .missing ↔ gap check_270edf5e71bd_52 x :=
  missing_iff check_270edf5e71bd_52 x
example : tests check_270edf5e71bd_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十三条（节选）　文化、经贸等有关部门应当扶持具有地方特色的民间传统工艺和民间手艺的整理和研究，保护、利用和发展传统工艺。
并列两项任务
-/
def check_2890a8c09f0c_33 : Rule := ⟨"文化、经贸等有关部门", "扶持具有地方特色的民间传统工艺和民间手艺的整理和研究", "保护、利用和发展传统工艺", []⟩
theorem rule_2890a8c09f0c_33 (x : Record) :
    review check_2890a8c09f0c_33 x = .missing ↔ gap check_2890a8c09f0c_33 x :=
  missing_iff check_2890a8c09f0c_33 x
example : tests check_2890a8c09f0c_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第十一条（节选）　人民法院、人民检察院、公安机关、司法行政机关应当建立家庭暴力典型案例发布制度，开展以案释法和警示教育活动。
并列两项任务
-/
def check_dd8c7fba045f_11 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政机关", "建立家庭暴力典型案例发布制度", "开展以案释法和警示教育活动", []⟩
theorem rule_dd8c7fba045f_11 (x : Record) :
    review check_dd8c7fba045f_11 x = .missing ↔ gap check_dd8c7fba045f_11 x :=
  missing_iff check_dd8c7fba045f_11 x
example : tests check_dd8c7fba045f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第九条（节选）　国家安全机关应当加强对网络涉及反间谍安全防范事项的管理，监督和指导网络运营者落实反间谍安全防范责任。
并列两项任务
-/
def check_563c5e062326_9 : Rule := ⟨"国家安全机关", "加强对网络涉及反间谍安全防范事项的管理", "监督和指导网络运营者落实反间谍安全防范责任", []⟩
theorem rule_563c5e062326_9 (x : Record) :
    review check_563c5e062326_9 x = .missing ↔ gap check_563c5e062326_9 x :=
  missing_iff check_563c5e062326_9 x
example : tests check_563c5e062326_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第十一条（节选）　沿海地区各级人民政府应当加强海上国家安全人民防线建设，建立健全宣传教育、群防群治、表彰奖励等工作机制，鼓励和引导海洋渔业相关单位和从业人员发现并报告涉嫌间谍行为的信息和线索，协助防范、制止间谍行为。
并列四项任务
-/
def check_563c5e062326_11 : Rule := ⟨"沿海地区各级人民政府", "加强海上国家安全人民防线建设", "建立健全宣传教育、群防群治、表彰奖励等工作机制", ["鼓励和引导海洋渔业相关单位和从业人员发现并报告涉嫌间谍行为的信息和线索", "协助防范、制止间谍行为"]⟩
theorem rule_563c5e062326_11 (x : Record) :
    review check_563c5e062326_11 x = .missing ↔ gap check_563c5e062326_11 x :=
  missing_iff check_563c5e062326_11 x
example : tests check_563c5e062326_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十二条（节选）　哲学社会科学工作主管部门、人才工作主管部门、教育部门应当编制、实施人才发展规划，优化人才队伍结构，加大各层次人才培养力度，构建种类齐全、梯队衔接、结构合理、专业突出的哲学社会科学人才体系。
并列四项任务
-/
def check_2d0a2d9c3018_12 : Rule := ⟨"哲学社会科学工作主管部门、人才工作主管部门、教育部门", "编制、实施人才发展规划", "优化人才队伍结构", ["加大各层次人才培养力度", "构建种类齐全、梯队衔接、结构合理、专业突出的哲学社会科学人才体系"]⟩
theorem rule_2d0a2d9c3018_12 (x : Record) :
    review check_2d0a2d9c3018_12 x = .missing ↔ gap check_2d0a2d9c3018_12 x :=
  missing_iff check_2d0a2d9c3018_12 x
example : tests check_2d0a2d9c3018_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五十四条（节选）　农业农村主管部门应当加强对农用薄膜使用、回收的监督管理，定期开展农用薄膜残留监测，指导农用薄膜回收利用体系建设。
并列三项任务
-/
def check_b3896a6eb331_54 : Rule := ⟨"农业农村主管部门", "加强对农用薄膜使用、回收的监督管理", "定期开展农用薄膜残留监测", ["指导农用薄膜回收利用体系建设"]⟩
theorem rule_b3896a6eb331_54 (x : Record) :
    review check_b3896a6eb331_54 x = .missing ↔ gap check_b3896a6eb331_54 x :=
  missing_iff check_b3896a6eb331_54 x
example : tests check_b3896a6eb331_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五十五条（节选）　农药生产者、经营者应当依法履行相应的农药包装废弃物回收处理义务，采取有效措施引导农药使用者及时交回农药包装废弃物。
并列两项任务
-/
def check_b3896a6eb331_55 : Rule := ⟨"农药生产者、经营者", "依法履行相应的农药包装废弃物回收处理义务", "采取有效措施引导农药使用者及时交回农药包装废弃物", []⟩
theorem rule_b3896a6eb331_55 (x : Record) :
    review check_b3896a6eb331_55 x = .missing ↔ gap check_b3896a6eb331_55 x :=
  missing_iff check_b3896a6eb331_55 x
example : tests check_b3896a6eb331_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第十二条（节选）　工会、共青团、妇联以及其他社会团体应当发挥各自优势，协助人民政府开展各种形式的国防教育活动。
并列两项任务
-/
def check_3954124550da_12 : Rule := ⟨"工会、共青团、妇联以及其他社会团体", "发挥各自优势", "协助人民政府开展各种形式的国防教育活动", []⟩
theorem rule_3954124550da_12 (x : Record) :
    review check_3954124550da_12 x = .missing ↔ gap check_3954124550da_12 x :=
  missing_iff check_3954124550da_12 x
example : tests check_3954124550da_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第五条（节选）　县级以上地方人民政府应当加强对土壤污染防治工作的领导，组织、协调、督促有关部门依法履行土壤污染防治监督管理职责；
并列两项任务
-/
def check_0a2b1f5bf235_5 : Rule := ⟨"县级以上地方人民政府", "加强对土壤污染防治工作的领导", "组织、协调、督促有关部门依法履行土壤污染防治监督管理职责", []⟩
theorem rule_0a2b1f5bf235_5 (x : Record) :
    review check_0a2b1f5bf235_5 x = .missing ↔ gap check_0a2b1f5bf235_5 x :=
  missing_iff check_0a2b1f5bf235_5 x
example : tests check_0a2b1f5bf235_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第二十四条（节选）　农业农村主管部门应当加强对畜禽粪污资源化利用的技术指导，支持畜禽粪污处理、利用设施的建设。
并列两项任务
-/
def check_0a2b1f5bf235_24 : Rule := ⟨"农业农村主管部门", "加强对畜禽粪污资源化利用的技术指导", "支持畜禽粪污处理、利用设施的建设", []⟩
theorem rule_0a2b1f5bf235_24 (x : Record) :
    review check_0a2b1f5bf235_24 x = .missing ↔ gap check_0a2b1f5bf235_24 x :=
  missing_iff check_0a2b1f5bf235_24 x
example : tests check_0a2b1f5bf235_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第四条（节选）　省人民政府应当制定地方志事业发展规划，推动全省地方志事业平稳、健康、有序发展。
并列两项任务
-/
def check_d1b8ff1eb0d5_4 : Rule := ⟨"省人民政府", "制定地方志事业发展规划", "推动全省地方志事业平稳、健康、有序发展", []⟩
theorem rule_d1b8ff1eb0d5_4 (x : Record) :
    review check_d1b8ff1eb0d5_4 x = .missing ↔ gap check_d1b8ff1eb0d5_4 x :=
  missing_iff check_d1b8ff1eb0d5_4 x
example : tests check_d1b8ff1eb0d5_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第二十一条（节选）　卫生健康主管部门应当加强本行政区域内城乡居民生活饮用水的卫生监测，建立居民生活饮用水卫生监测信息发布制度。
并列两项任务
-/
def check_447d787a3cf1_21 : Rule := ⟨"卫生健康主管部门", "加强本行政区域内城乡居民生活饮用水的卫生监测", "建立居民生活饮用水卫生监测信息发布制度", []⟩
theorem rule_447d787a3cf1_21 (x : Record) :
    review check_447d787a3cf1_21 x = .missing ↔ gap check_447d787a3cf1_21 x :=
  missing_iff check_447d787a3cf1_21 x
example : tests check_447d787a3cf1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府应当统筹安排公共环境卫生设施建设资金，鼓励社会资金投资建设公共环境卫生设施。
并列两项任务
-/
def check_1761c1f1f33c_27 : Rule := ⟨"设区的市、县（市、区）人民政府", "统筹安排公共环境卫生设施建设资金", "鼓励社会资金投资建设公共环境卫生设施", []⟩
theorem rule_1761c1f1f33c_27 (x : Record) :
    review check_1761c1f1f33c_27 x = .missing ↔ gap check_1761c1f1f33c_27 x :=
  missing_iff check_1761c1f1f33c_27 x
example : tests check_1761c1f1f33c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第五十五条（节选）　设区的市、县（市、区）人民政府应当健全城市管理行政执法机构，配备与执法任务相适应的城市管理行政执法人员，完善执法人员考核晋升、教育培训、责任追究等制度机制，保障和监督执法人员依法行使职权，提高执法能力和水平。
并列五项任务
-/
def check_1761c1f1f33c_55 : Rule := ⟨"设区的市、县（市、区）人民政府", "健全城市管理行政执法机构", "配备与执法任务相适应的城市管理行政执法人员", ["完善执法人员考核晋升、教育培训、责任追究等制度机制", "保障和监督执法人员依法行使职权", "提高执法能力和水平"]⟩
theorem rule_1761c1f1f33c_55 (x : Record) :
    review check_1761c1f1f33c_55 x = .missing ↔ gap check_1761c1f1f33c_55 x :=
  missing_iff check_1761c1f1f33c_55 x
example : tests check_1761c1f1f33c_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第三十一条（节选）　县（市、区）人民政府应当采取措施，推动社区卫生服务中心、乡镇卫生院按照社区医院标准建设；
并列两项任务
-/
def check_cbe0ac9e59a3_31 : Rule := ⟨"县（市、区）人民政府", "采取措施", "推动社区卫生服务中心、乡镇卫生院按照社区医院标准建设", []⟩
theorem rule_cbe0ac9e59a3_31 (x : Record) :
    review check_cbe0ac9e59a3_31 x = .missing ↔ gap check_cbe0ac9e59a3_31 x :=
  missing_iff check_cbe0ac9e59a3_31 x
example : tests check_cbe0ac9e59a3_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第四十八条（节选）　设区的市、县（市）人民政府应当建立和完善扬尘污染防治工作体制，组织划定城市扬尘污染控制区，明确城市扬尘污染控制区的控制目标和控制措施。
并列三项任务
-/
def check_30fd59594ff7_48 : Rule := ⟨"设区的市、县（市）人民政府", "建立和完善扬尘污染防治工作体制", "组织划定城市扬尘污染控制区", ["明确城市扬尘污染控制区的控制目标和控制措施"]⟩
theorem rule_30fd59594ff7_48 (x : Record) :
    review check_30fd59594ff7_48 x = .missing ↔ gap check_30fd59594ff7_48 x :=
  missing_iff check_30fd59594ff7_48 x
example : tests check_30fd59594ff7_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五十五条（节选）　设区的市、县（市）人民政府城市市容环境卫生主管部门应当加强对运输工程渣土等建筑垃圾的车辆的监管，规范工程渣土等建筑垃圾运输处置作业，依法查处遗撒行为。
并列三项任务
-/
def check_30fd59594ff7_55 : Rule := ⟨"设区的市、县（市）人民政府城市市容环境卫生主管部门", "加强对运输工程渣土等建筑垃圾的车辆的监管", "规范工程渣土等建筑垃圾运输处置作业", ["依法查处遗撒行为"]⟩
theorem rule_30fd59594ff7_55 (x : Record) :
    review check_30fd59594ff7_55 x = .missing ↔ gap check_30fd59594ff7_55 x :=
  missing_iff check_30fd59594ff7_55 x
example : tests check_30fd59594ff7_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第八条（节选）　太湖流域市、县（市、区）人民政府及其生态环境主管部门应当采取措施，保障公民的环境信息知情权，鼓励和支持公民、社会组织参与太湖水环境保护。
并列三项任务
-/
def check_f5c26ac4078e_8 : Rule := ⟨"太湖流域市、县（市、区）人民政府及其生态环境主管部门", "采取措施", "保障公民的环境信息知情权", ["鼓励和支持公民、社会组织参与太湖水环境保护"]⟩
theorem rule_f5c26ac4078e_8 (x : Record) :
    review check_f5c26ac4078e_8 x = .missing ↔ gap check_f5c26ac4078e_8 x :=
  missing_iff check_f5c26ac4078e_8 x
example : tests check_f5c26ac4078e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二十九条（节选）　市、县管理机构应当建立健全安全保障制度，加强安全管理，建立健全应急管理机制，及时处理突发事件。
并列四项任务
-/
def check_7cb34833cf75_29 : Rule := ⟨"市、县管理机构", "建立健全安全保障制度", "加强安全管理", ["建立健全应急管理机制", "及时处理突发事件"]⟩
theorem rule_7cb34833cf75_29 (x : Record) :
    review check_7cb34833cf75_29 x = .missing ↔ gap check_7cb34833cf75_29 x :=
  missing_iff check_7cb34833cf75_29 x
example : tests check_7cb34833cf75_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第三十七条（节选）　女职工人数较多的用人单位应当建立孕妇休息室、哺乳室，配备必要的母婴服务设施。
并列两项任务
-/
def check_d09616cdb5f5_37 : Rule := ⟨"女职工人数较多的用人单位", "建立孕妇休息室、哺乳室", "配备必要的母婴服务设施", []⟩
theorem rule_d09616cdb5f5_37 (x : Record) :
    review check_d09616cdb5f5_37 x = .missing ↔ gap check_d09616cdb5f5_37 x :=
  missing_iff check_d09616cdb5f5_37 x
example : tests check_d09616cdb5f5_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第二十八条（节选）　有关部门和单位应当加强对学生营养知识的研究和宣传工作，指导学校和家长为学生提供科学合理的营养膳食。
并列两项任务
-/
def check_13606added3b_28 : Rule := ⟨"有关部门和单位", "加强对学生营养知识的研究和宣传工作", "指导学校和家长为学生提供科学合理的营养膳食", []⟩
theorem rule_13606added3b_28 (x : Record) :
    review check_13606added3b_28 x = .missing ↔ gap check_13606added3b_28 x :=
  missing_iff check_13606added3b_28 x
example : tests check_13606added3b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三十条（节选）　学校应当建立健全校务会议等管理制度和教职工（代表）大会制度，实行民主决策、民主管理、民主监督；
并列两项任务
-/
def check_d8eb20f487d2_30 : Rule := ⟨"学校", "建立健全校务会议等管理制度和教职工（代表）大会制度", "实行民主决策、民主管理、民主监督", []⟩
theorem rule_d8eb20f487d2_30 (x : Record) :
    review check_d8eb20f487d2_30 x = .missing ↔ gap check_d8eb20f487d2_30 x :=
  missing_iff check_d8eb20f487d2_30 x
example : tests check_d8eb20f487d2_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第六条（节选）　地方各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
并列三项任务
-/
def check_082aca1a2496_6 : Rule := ⟨"地方各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院", "加强同代表的联系", "听取代表的意见和建议", ["加强和改进各方面工作"]⟩
theorem rule_082aca1a2496_6 (x : Record) :
    review check_082aca1a2496_6 x = .missing ↔ gap check_082aca1a2496_6 x :=
  missing_iff check_082aca1a2496_6 x
example : tests check_082aca1a2496_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第三十四条（节选）　地方各级国家农业技术推广机构应当建立农业技术推广人员工作责任制度和考评制度，规范推广行为，制定考核指标。
并列三项任务
-/
def check_ca67efd60384_34 : Rule := ⟨"地方各级国家农业技术推广机构", "建立农业技术推广人员工作责任制度和考评制度", "规范推广行为", ["制定考核指标"]⟩
theorem rule_ca67efd60384_34 (x : Record) :
    review check_ca67efd60384_34 x = .missing ↔ gap check_ca67efd60384_34 x :=
  missing_iff check_ca67efd60384_34 x
example : tests check_ca67efd60384_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二十二条（节选）　企业、企业化管理的事业单位应当建立劳动争议调解委员会，调解劳动争议。
并列两项任务
-/
def check_7c677d2a6b44_22 : Rule := ⟨"企业、企业化管理的事业单位", "建立劳动争议调解委员会", "调解劳动争议", []⟩
theorem rule_7c677d2a6b44_22 (x : Record) :
    review check_7c677d2a6b44_22 x = .missing ↔ gap check_7c677d2a6b44_22 x :=
  missing_iff check_7c677d2a6b44_22 x
example : tests check_7c677d2a6b44_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第四条（节选）　地方各级人民政府应当组织全民义务植树，开展植树造林活动；
并列两项任务
-/
def check_00d744c7fbe9_4 : Rule := ⟨"地方各级人民政府", "组织全民义务植树", "开展植树造林活动", []⟩
theorem rule_00d744c7fbe9_4 (x : Record) :
    review check_00d744c7fbe9_4 x = .missing ↔ gap check_00d744c7fbe9_4 x :=
  missing_iff check_00d744c7fbe9_4 x
example : tests check_00d744c7fbe9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第十八条（节选）　县级林业主管部门应当指导乡村林场、林业合作经济组织和经营森林、林木的有关单位，编制森林经营方案。
并列两项任务
-/
def check_00d744c7fbe9_18 : Rule := ⟨"县级林业主管部门", "指导乡村林场、林业合作经济组织和经营森林、林木的有关单位", "编制森林经营方案", []⟩
theorem rule_00d744c7fbe9_18 (x : Record) :
    review check_00d744c7fbe9_18 x = .missing ↔ gap check_00d744c7fbe9_18 x :=
  missing_iff check_00d744c7fbe9_18 x
example : tests check_00d744c7fbe9_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第五条（节选）　省农业农村部门应当制定家庭农场名录管理办法，明确名录录入条件、内容和程序等要求。
并列两项任务
-/
def check_6974c5038d16_5 : Rule := ⟨"省农业农村部门", "制定家庭农场名录管理办法", "明确名录录入条件、内容和程序等要求", []⟩
theorem rule_6974c5038d16_5 (x : Record) :
    review check_6974c5038d16_5 x = .missing ↔ gap check_6974c5038d16_5 x :=
  missing_iff check_6974c5038d16_5 x
example : tests check_6974c5038d16_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第二十六条（节选）　农业农村、商务、供销合作社等有关部门和单位应当组织开展产销对接活动，帮助家庭农场拓展农产品销售渠道。
并列两项任务
-/
def check_6974c5038d16_26 : Rule := ⟨"农业农村、商务、供销合作社等有关部门和单位", "组织开展产销对接活动", "帮助家庭农场拓展农产品销售渠道", []⟩
theorem rule_6974c5038d16_26 (x : Record) :
    review check_6974c5038d16_26 x = .missing ↔ gap check_6974c5038d16_26 x :=
  missing_iff check_6974c5038d16_26 x
example : tests check_6974c5038d16_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第二十四条（节选）　文化和旅游、广播电视等部门应当推动公共文化机构开展家庭教育宣传，鼓励开发相关公共文化服务产品。
并列两项任务
-/
def check_fe8beeab724c_24 : Rule := ⟨"文化和旅游、广播电视等部门", "推动公共文化机构开展家庭教育宣传", "鼓励开发相关公共文化服务产品", []⟩
theorem rule_fe8beeab724c_24 (x : Record) :
    review check_fe8beeab724c_24 x = .missing ↔ gap check_fe8beeab724c_24 x :=
  missing_iff check_fe8beeab724c_24 x
example : tests check_fe8beeab724c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第四十五条（节选）　人力资源社会保障行政部门应当建立健全包括工资支付情况在内的用人单位劳动保障守法诚信档案，开展劳动保障守法诚信等级评价；
并列两项任务
-/
def check_3a48a7636af6_45 : Rule := ⟨"人力资源社会保障行政部门", "建立健全包括工资支付情况在内的用人单位劳动保障守法诚信档案", "开展劳动保障守法诚信等级评价", []⟩
theorem rule_3a48a7636af6_45 (x : Record) :
    review check_3a48a7636af6_45 x = .missing ↔ gap check_3a48a7636af6_45 x :=
  missing_iff check_3a48a7636af6_45 x
example : tests check_3a48a7636af6_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十二条（节选）　广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位应当遵守知识产权法律法规，采取措施保护知识产权。
并列两项任务
-/
def check_5d84512d94fc_32 : Rule := ⟨"广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位", "遵守知识产权法律法规", "采取措施保护知识产权", []⟩
theorem rule_5d84512d94fc_32 (x : Record) :
    review check_5d84512d94fc_32 x = .missing ↔ gap check_5d84512d94fc_32 x :=
  missing_iff check_5d84512d94fc_32 x
example : tests check_5d84512d94fc_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第三十三条（节选）　开发区管理机构应当完善重大招商项目跟踪服务机制，推动优质资源向优势企业集聚。
并列两项任务
-/
def check_4b9c0512a750_33 : Rule := ⟨"开发区管理机构", "完善重大招商项目跟踪服务机制", "推动优质资源向优势企业集聚", []⟩
theorem rule_4b9c0512a750_33 (x : Record) :
    review check_4b9c0512a750_33 x = .missing ↔ gap check_4b9c0512a750_33 x :=
  missing_iff check_4b9c0512a750_33 x
example : tests check_4b9c0512a750_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第三十二条（节选）　设区的市、县（市）人民政府应当加大投入，统筹规划建设污水处理厂尾水再生利用设施和再生水供水管网。
并列两项任务
-/
def check_e3de8dab7a2d_32 : Rule := ⟨"设区的市、县（市）人民政府", "加大投入", "统筹规划建设污水处理厂尾水再生利用设施和再生水供水管网", []⟩
theorem rule_e3de8dab7a2d_32 (x : Record) :
    review check_e3de8dab7a2d_32 x = .missing ↔ gap check_e3de8dab7a2d_32 x :=
  missing_iff check_e3de8dab7a2d_32 x
example : tests check_e3de8dab7a2d_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第二十条（节选）　相关部门应当加强线上线下业务安全管理，采取相应的技术措施和其他必要措施，加强风险监测，建立突发事件应急处置机制，做好社会保障卡居民服务一卡通相关数据安全和网络安全工作；
并列五项任务
-/
def check_a0f37e75dc86_20 : Rule := ⟨"相关部门", "加强线上线下业务安全管理", "采取相应的技术措施和其他必要措施", ["加强风险监测", "建立突发事件应急处置机制", "做好社会保障卡居民服务一卡通相关数据安全和网络安全工作"]⟩
theorem rule_a0f37e75dc86_20 (x : Record) :
    review check_a0f37e75dc86_20 x = .missing ↔ gap check_a0f37e75dc86_20 x :=
  missing_iff check_a0f37e75dc86_20 x
example : tests check_a0f37e75dc86_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第四十七条（节选）　公安机关应当依法维护收费公路交通秩序，提高收费公路的通行效率，并加强收费公路收费站区、服务区等的治安管理，保障人身安全，保护公民、法人和其他组织的财产安全及其他合法权益。
并列五项任务
-/
def check_1fe930c4113d_47 : Rule := ⟨"公安机关", "依法维护收费公路交通秩序", "提高收费公路的通行效率", ["并加强收费公路收费站区、服务区等的治安管理", "保障人身安全", "保护公民、法人和其他组织的财产安全及其他合法权益"]⟩
theorem rule_1fe930c4113d_47 (x : Record) :
    review check_1fe930c4113d_47 x = .missing ↔ gap check_1fe930c4113d_47 x :=
  missing_iff check_1fe930c4113d_47 x
example : tests check_1fe930c4113d_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第三十一条（节选）　县级以上地方人民政府以及有关部门应当引导和支持平台企业加强数据、产品、内容等资源整合共享，探索适宜本地区的平台经济发展场景和模式，推进平台经济领域互联互通；
并列三项任务
-/
def check_fbaa91550a49_31 : Rule := ⟨"县级以上地方人民政府以及有关部门", "引导和支持平台企业加强数据、产品、内容等资源整合共享", "探索适宜本地区的平台经济发展场景和模式", ["推进平台经济领域互联互通"]⟩
theorem rule_fbaa91550a49_31 (x : Record) :
    review check_fbaa91550a49_31 x = .missing ↔ gap check_fbaa91550a49_31 x :=
  missing_iff check_fbaa91550a49_31 x
example : tests check_fbaa91550a49_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第三十九条（节选）　县级以上地方人民政府以及有关部门应当加大对工业互联网发展的支持力度，推进企业级、区域级、行业级等工业互联网平台建设和应用，培育国家级跨行业跨领域工业互联网平台，提升工业信息安全保障能力；
并列四项任务
-/
def check_fbaa91550a49_39 : Rule := ⟨"县级以上地方人民政府以及有关部门", "加大对工业互联网发展的支持力度", "推进企业级、区域级、行业级等工业互联网平台建设和应用", ["培育国家级跨行业跨领域工业互联网平台", "提升工业信息安全保障能力"]⟩
theorem rule_fbaa91550a49_39 (x : Record) :
    review check_fbaa91550a49_39 x = .missing ↔ gap check_fbaa91550a49_39 x :=
  missing_iff check_fbaa91550a49_39 x
example : tests check_fbaa91550a49_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第五十三条（节选）　县级以上地方人民政府以及卫生健康、医疗保障等部门应当加强智慧医疗健康体系建设，推进全省统一医疗保障信息平台落地应用，统筹全民健康信息平台、医院信息平台建设和信息互联互通，强化医疗健康大数据开发应用，发展互联网医疗，促进大健康产业发展。
并列六项任务
-/
def check_fbaa91550a49_53 : Rule := ⟨"县级以上地方人民政府以及卫生健康、医疗保障等部门", "加强智慧医疗健康体系建设", "推进全省统一医疗保障信息平台落地应用", ["统筹全民健康信息平台、医院信息平台建设和信息互联互通", "强化医疗健康大数据开发应用", "发展互联网医疗", "促进大健康产业发展"]⟩
theorem rule_fbaa91550a49_53 (x : Record) :
    review check_fbaa91550a49_53 x = .missing ↔ gap check_fbaa91550a49_53 x :=
  missing_iff check_fbaa91550a49_53 x
example : tests check_fbaa91550a49_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第六十六条（节选）　数据、工业和信息化等部门应当组织企业开展数据管理国家标准实施工作，推动企业规范数据管理，提升数据质量。
并列三项任务
-/
def check_fbaa91550a49_66 : Rule := ⟨"数据、工业和信息化等部门", "组织企业开展数据管理国家标准实施工作", "推动企业规范数据管理", ["提升数据质量"]⟩
theorem rule_fbaa91550a49_66 (x : Record) :
    review check_fbaa91550a49_66 x = .missing ↔ gap check_fbaa91550a49_66 x :=
  missing_iff check_fbaa91550a49_66 x
example : tests check_fbaa91550a49_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十四条（节选）　数据主管部门应当做好规划组织实施工作，落实国家数据战略有关要求，统筹协调推进数据产业发展；
并列三项任务
-/
def check_6b8312be9606_44 : Rule := ⟨"数据主管部门", "做好规划组织实施工作", "落实国家数据战略有关要求", ["统筹协调推进数据产业发展"]⟩
theorem rule_6b8312be9606_44 (x : Record) :
    review check_6b8312be9606_44 x = .missing ↔ gap check_6b8312be9606_44 x :=
  missing_iff check_6b8312be9606_44 x
example : tests check_6b8312be9606_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十四条（节选）　县级以上地方人民政府、工业和信息化等有关部门应当推动数据在制造业等工业领域的发展应用，支持工业企业实施智能化改造、数字化转型和网络化联接，推进智能车间、智能工厂建设，提升工业互联网应用水平；
并列四项任务
-/
def check_6b8312be9606_54 : Rule := ⟨"县级以上地方人民政府、工业和信息化等有关部门", "推动数据在制造业等工业领域的发展应用", "支持工业企业实施智能化改造、数字化转型和网络化联接", ["推进智能车间、智能工厂建设", "提升工业互联网应用水平"]⟩
theorem rule_6b8312be9606_54 (x : Record) :
    review check_6b8312be9606_54 x = .missing ↔ gap check_6b8312be9606_54 x :=
  missing_iff check_6b8312be9606_54 x
example : tests check_6b8312be9606_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十六条（节选）　县级以上地方人民政府、有关部门应当促进数据和服务业深度融合，加快发展信息服务业；
并列两项任务
-/
def check_6b8312be9606_56 : Rule := ⟨"县级以上地方人民政府、有关部门", "促进数据和服务业深度融合", "加快发展信息服务业", []⟩
theorem rule_6b8312be9606_56 (x : Record) :
    review check_6b8312be9606_56 x = .missing ↔ gap check_6b8312be9606_56 x :=
  missing_iff check_6b8312be9606_56 x
example : tests check_6b8312be9606_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十六条（节选）　省数据、通信管理、发展改革、工业和信息化、网信等部门应当优化算力布局，推进全省算力网建设，加强省内算力协同，推动算力与数据、算法一体化应用，促进算力与绿色电力融合，统筹推进算力发展与安全保障。
并列六项任务
-/
def check_6b8312be9606_66 : Rule := ⟨"省数据、通信管理、发展改革、工业和信息化、网信等部门", "优化算力布局", "推进全省算力网建设", ["加强省内算力协同", "推动算力与数据、算法一体化应用", "促进算力与绿色电力融合", "统筹推进算力发展与安全保障"]⟩
theorem rule_6b8312be9606_66 (x : Record) :
    review check_6b8312be9606_66 x = .missing ↔ gap check_6b8312be9606_66 x :=
  missing_iff check_6b8312be9606_66 x
example : tests check_6b8312be9606_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第五条（节选）　设区的市、县（市、区）人民政府应当明确有关部门，协助做好本行政区域内的无线电管理工作。
并列两项任务
-/
def check_e2af60b177f9_5 : Rule := ⟨"设区的市、县（市、区）人民政府", "明确有关部门", "协助做好本行政区域内的无线电管理工作", []⟩
theorem rule_e2af60b177f9_5 (x : Record) :
    review check_e2af60b177f9_5 x = .missing ↔ gap check_e2af60b177f9_5 x :=
  missing_iff check_e2af60b177f9_5 x
example : tests check_e2af60b177f9_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第十五条（节选）　设置、使用无线电台（站）的单位和个人应当遵守国家和省有关电磁辐射污染防治规定，采取必要措施防止、减轻电磁辐射污染，接受生态环境部门的监督管理。
并列三项任务
-/
def check_e2af60b177f9_15 : Rule := ⟨"设置、使用无线电台（站）的单位和个人", "遵守国家和省有关电磁辐射污染防治规定", "采取必要措施防止、减轻电磁辐射污染", ["接受生态环境部门的监督管理"]⟩
theorem rule_e2af60b177f9_15 (x : Record) :
    review check_e2af60b177f9_15 x = .missing ↔ gap check_e2af60b177f9_15 x :=
  missing_iff check_e2af60b177f9_15 x
example : tests check_e2af60b177f9_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十七条（节选）　无线电管理部门应当加强无线电应急保障机制建设，制定应急预案，定期组织演练，提高无线电管理应急处置能力。
并列四项任务
-/
def check_e2af60b177f9_27 : Rule := ⟨"无线电管理部门", "加强无线电应急保障机制建设", "制定应急预案", ["定期组织演练", "提高无线电管理应急处置能力"]⟩
theorem rule_e2af60b177f9_27 (x : Record) :
    review check_e2af60b177f9_27 x = .missing ↔ gap check_e2af60b177f9_27 x :=
  missing_iff check_e2af60b177f9_27 x
example : tests check_e2af60b177f9_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第十一条（节选）　临时机构应当明确专人负责收集、整理、保管和提供利用本机构的档案，接受同级档案主管部门的监督和指导。
并列两项任务
-/
def check_65364a9ef3d4_11 : Rule := ⟨"临时机构", "明确专人负责收集、整理、保管和提供利用本机构的档案", "接受同级档案主管部门的监督和指导", []⟩
theorem rule_65364a9ef3d4_11 (x : Record) :
    review check_65364a9ef3d4_11 x = .missing ↔ gap check_65364a9ef3d4_11 x :=
  missing_iff check_65364a9ef3d4_11 x
example : tests check_65364a9ef3d4_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五十二条（节选）　省、设区的市人民政府应当组织有关部门采取措施，促进现代信息技术在民用航空领域的应用，加大信息化与民用航空融合发展的扶持力度，推进智慧机场建设，提高民用机场公共服务水平。
并列五项任务
-/
def check_7995fee0d640_52 : Rule := ⟨"省、设区的市人民政府", "组织有关部门采取措施", "促进现代信息技术在民用航空领域的应用", ["加大信息化与民用航空融合发展的扶持力度", "推进智慧机场建设", "提高民用机场公共服务水平"]⟩
theorem rule_7995fee0d640_52 (x : Record) :
    review check_7995fee0d640_52 x = .missing ↔ gap check_7995fee0d640_52 x :=
  missing_iff check_7995fee0d640_52 x
example : tests check_7995fee0d640_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第二十三条（节选）　地方金融管理、发展改革、数据等部门应当加强与人民银行分支机构、国家金融监督管理部门派出机构的合作，完善相关平台金融产品供需对接、信用信息共享、授信流程支持等功能，推进跨境贸易结算便利化，推动金融机构为民营经济组织提供金融综合服务。
并列四项任务
-/
def check_4db926376db4_23 : Rule := ⟨"地方金融管理、发展改革、数据等部门", "加强与人民银行分支机构、国家金融监督管理部门派出机构的合作", "完善相关平台金融产品供需对接、信用信息共享、授信流程支持等功能", ["推进跨境贸易结算便利化", "推动金融机构为民营经济组织提供金融综合服务"]⟩
theorem rule_4db926376db4_23 (x : Record) :
    review check_4db926376db4_23 x = .missing ↔ gap check_4db926376db4_23 x :=
  missing_iff check_4db926376db4_23 x
example : tests check_4db926376db4_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第十四条（节选）　水文机构应当加强对水功能区水质状况的动态监测，编制水功能区水质监测简报；
并列两项任务
-/
def check_ea3356327426_14 : Rule := ⟨"水文机构", "加强对水功能区水质状况的动态监测", "编制水功能区水质监测简报", []⟩
theorem rule_ea3356327426_14 (x : Record) :
    review check_ea3356327426_14 x = .missing ↔ gap check_ea3356327426_14 x :=
  missing_iff check_ea3356327426_14 x
example : tests check_ea3356327426_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第十五条（节选）　水文机构应当加强对饮用水源地水量、水质的监测，编制饮用水源地水文情报预报；
并列两项任务
-/
def check_ea3356327426_15 : Rule := ⟨"水文机构", "加强对饮用水源地水量、水质的监测", "编制饮用水源地水文情报预报", []⟩
theorem rule_ea3356327426_15 (x : Record) :
    review check_ea3356327426_15 x = .missing ↔ gap check_ea3356327426_15 x :=
  missing_iff check_ea3356327426_15 x
example : tests check_ea3356327426_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第五十一条（节选）　设区的市、县（市、区）人民政府应当组织有关部门按照水生态环境保护规划和其他有关专项规划，制定本行政区域水域生态修复实施方案。
并列两项任务
-/
def check_68c7c935e7ba_51 : Rule := ⟨"设区的市、县（市、区）人民政府", "组织有关部门按照水生态环境保护规划和其他有关专项规划", "制定本行政区域水域生态修复实施方案", []⟩
theorem rule_68c7c935e7ba_51 (x : Record) :
    review check_68c7c935e7ba_51 x = .missing ↔ gap check_68c7c935e7ba_51 x :=
  missing_iff check_68c7c935e7ba_51 x
example : tests check_68c7c935e7ba_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第三十七条（节选）　水行政主管部门应当建立水资源统计制度，建立和完善水资源信息系统，监督检查取水单位和个人用水计划的执行情况。
并列三项任务
-/
def check_2ec49ccdef84_37 : Rule := ⟨"水行政主管部门", "建立水资源统计制度", "建立和完善水资源信息系统", ["监督检查取水单位和个人用水计划的执行情况"]⟩
theorem rule_2ec49ccdef84_37 (x : Record) :
    review check_2ec49ccdef84_37 x = .missing ↔ gap check_2ec49ccdef84_37 x :=
  missing_iff check_2ec49ccdef84_37 x
example : tests check_2ec49ccdef84_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第三十八条（节选）　水路运输经营人应当遵守有关船舶污染防治法律、法规的规定，履行船舶污染防治义务。
并列两项任务
-/
def check_cea0c0e1bcaa_38 : Rule := ⟨"水路运输经营人", "遵守有关船舶污染防治法律、法规的规定", "履行船舶污染防治义务", []⟩
theorem rule_cea0c0e1bcaa_38 (x : Record) :
    review check_cea0c0e1bcaa_38 x = .missing ↔ gap check_cea0c0e1bcaa_38 x :=
  missing_iff check_cea0c0e1bcaa_38 x
example : tests check_cea0c0e1bcaa_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第五十三条（节选）　县级以上地方人民政府及其有关部门应当采取有效措施，调整运输结构，推进大宗货物运输向铁路、水路转移；
并列三项任务
-/
def check_cea0c0e1bcaa_53 : Rule := ⟨"县级以上地方人民政府及其有关部门", "采取有效措施", "调整运输结构", ["推进大宗货物运输向铁路、水路转移"]⟩
theorem rule_cea0c0e1bcaa_53 (x : Record) :
    review check_cea0c0e1bcaa_53 x = .missing ↔ gap check_cea0c0e1bcaa_53 x :=
  missing_iff check_cea0c0e1bcaa_53 x
example : tests check_cea0c0e1bcaa_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第五条（节选）　沿海县级以上地方人民政府及其有关部门应当采取措施，鼓励有利于海洋资源和生态环境保护的开发利用活动，促进海洋经济的发展。
并列三项任务
-/
def check_4a1e892b9c1c_5 : Rule := ⟨"沿海县级以上地方人民政府及其有关部门", "采取措施", "鼓励有利于海洋资源和生态环境保护的开发利用活动", ["促进海洋经济的发展"]⟩
theorem rule_4a1e892b9c1c_5 (x : Record) :
    review check_4a1e892b9c1c_5 x = .missing ↔ gap check_4a1e892b9c1c_5 x :=
  missing_iff check_4a1e892b9c1c_5 x
example : tests check_4a1e892b9c1c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第七条（节选）　沿海地方各级人民政府、有关部门应当加强海洋生态环境保护法律、法规的宣传教育，鼓励、支持单位和个人开展保护海洋生态环境的公益性活动。
并列两项任务
-/
def check_aed9ba28e3b9_7 : Rule := ⟨"沿海地方各级人民政府、有关部门", "加强海洋生态环境保护法律、法规的宣传教育", "鼓励、支持单位和个人开展保护海洋生态环境的公益性活动", []⟩
theorem rule_aed9ba28e3b9_7 (x : Record) :
    review check_aed9ba28e3b9_7 x = .missing ↔ gap check_aed9ba28e3b9_7 x :=
  missing_iff check_aed9ba28e3b9_7 x
example : tests check_aed9ba28e3b9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第五十条（节选）　省以及沿海设区的市、县（市、区）人民政府应当加强海洋灾害预警报体系建设，完善船舶应急救助预案，健全海上突发事故应急体系，提高航海保障、海洋污染应急处置、海上救生和救助服务水平。
并列四项任务
-/
def check_0a7fe08d0cdf_50 : Rule := ⟨"省以及沿海设区的市、县（市、区）人民政府", "加强海洋灾害预警报体系建设", "完善船舶应急救助预案", ["健全海上突发事故应急体系", "提高航海保障、海洋污染应急处置、海上救生和救助服务水平"]⟩
theorem rule_0a7fe08d0cdf_50 (x : Record) :
    review check_0a7fe08d0cdf_50 x = .missing ↔ gap check_0a7fe08d0cdf_50 x :=
  missing_iff check_0a7fe08d0cdf_50 x
example : tests check_0a7fe08d0cdf_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第四条（节选）　消费者权益保护委员会和其他消费者组织应当依法履行保护消费者权益的职责，加强对商品和服务的社会监督，维护消费者的合法权益。
并列三项任务
-/
def check_5105daa0642a_4 : Rule := ⟨"消费者权益保护委员会和其他消费者组织", "依法履行保护消费者权益的职责", "加强对商品和服务的社会监督", ["维护消费者的合法权益"]⟩
theorem rule_5105daa0642a_4 (x : Record) :
    review check_5105daa0642a_4 x = .missing ↔ gap check_5105daa0642a_4 x :=
  missing_iff check_5105daa0642a_4 x
example : tests check_5105daa0642a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第四十六条（节选）　设区的市、县（市、区）人民政府应当建立消费维权统筹协调机制，组织建立统一、独立的消费者维权网络平台，督促各有关行政部门和消费者权益保护委员会及时处理消费争议。
并列三项任务
-/
def check_5105daa0642a_46 : Rule := ⟨"设区的市、县（市、区）人民政府", "建立消费维权统筹协调机制", "组织建立统一、独立的消费者维权网络平台", ["督促各有关行政部门和消费者权益保护委员会及时处理消费争议"]⟩
theorem rule_5105daa0642a_46 (x : Record) :
    review check_5105daa0642a_46 x = .missing ↔ gap check_5105daa0642a_46 x :=
  missing_iff check_5105daa0642a_46 x
example : tests check_5105daa0642a_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第六十一条（节选）　县级以上地方人民政府应当完善灭火和应急救援物资的生产、采购、储存体系和紧急调集、配送机制，优化物资品种、规模、结构和区域布局；
并列两项任务
-/
def check_01a9c73ee46d_61 : Rule := ⟨"县级以上地方人民政府", "完善灭火和应急救援物资的生产、采购、储存体系和紧急调集、配送机制", "优化物资品种、规模、结构和区域布局", []⟩
theorem rule_01a9c73ee46d_61 (x : Record) :
    review check_01a9c73ee46d_61 x = .missing ↔ gap check_01a9c73ee46d_61 x :=
  missing_iff check_01a9c73ee46d_61 x
example : tests check_01a9c73ee46d_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第三十二条（节选）　渔业生产单位应当建立健全安全生产规章制度，加强安全生产教育培训及日常管理工作，落实各项安全生产措施，保障渔业安全生产。
并列四项任务
-/
def check_9467bd115ba2_32 : Rule := ⟨"渔业生产单位", "建立健全安全生产规章制度", "加强安全生产教育培训及日常管理工作", ["落实各项安全生产措施", "保障渔业安全生产"]⟩
theorem rule_9467bd115ba2_32 (x : Record) :
    review check_9467bd115ba2_32 x = .missing ↔ gap check_9467bd115ba2_32 x :=
  missing_iff check_9467bd115ba2_32 x
example : tests check_9467bd115ba2_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第三十四条（节选）　县（市、区）人民政府渔业渔政主管部门应当采取措施，引导其他渔业船舶在公布的渔港靠泊卸载渔获物。
并列两项任务
-/
def check_9467bd115ba2_34 : Rule := ⟨"县（市、区）人民政府渔业渔政主管部门", "采取措施", "引导其他渔业船舶在公布的渔港靠泊卸载渔获物", []⟩
theorem rule_9467bd115ba2_34 (x : Record) :
    review check_9467bd115ba2_34 x = .missing ↔ gap check_9467bd115ba2_34 x :=
  missing_iff check_9467bd115ba2_34 x
example : tests check_9467bd115ba2_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第七条（节选）　地方各级人民政府、有关部门应当加强湿地保护宣传教育，普及湿地保护法律知识和科学知识，提高全社会湿地保护意识；
并列三项任务
-/
def check_76bd6ac33b75_7 : Rule := ⟨"地方各级人民政府、有关部门", "加强湿地保护宣传教育", "普及湿地保护法律知识和科学知识", ["提高全社会湿地保护意识"]⟩
theorem rule_76bd6ac33b75_7 (x : Record) :
    review check_76bd6ac33b75_7 x = .missing ↔ gap check_76bd6ac33b75_7 x :=
  missing_iff check_76bd6ac33b75_7 x
example : tests check_76bd6ac33b75_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十七条（节选）　省人民政府应当完善转移支付制度，实施差异化补偿，加大对生态保护红线、生态空间管控区域覆盖比例较高地区和南水北调东线水源地等生态功能重要性突出地区的支持力度。
并列三项任务
-/
def check_494db03361b4_47 : Rule := ⟨"省人民政府", "完善转移支付制度", "实施差异化补偿", ["加大对生态保护红线、生态空间管控区域覆盖比例较高地区和南水北调东线水源地等生态功能重要性突出地区的支持力度"]⟩
theorem rule_494db03361b4_47 (x : Record) :
    review check_494db03361b4_47 x = .missing ↔ gap check_494db03361b4_47 x :=
  missing_iff check_494db03361b4_47 x
example : tests check_494db03361b4_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第七十三条（节选）　省、设区的市人民政府应当加强应对气候变化工作，建立健全碳达峰碳中和工作推进机制，落实碳达峰碳中和任务，推动能源消费总量和强度控制向碳排放总量和强度控制转变。
并列四项任务
-/
def check_494db03361b4_73 : Rule := ⟨"省、设区的市人民政府", "加强应对气候变化工作", "建立健全碳达峰碳中和工作推进机制", ["落实碳达峰碳中和任务", "推动能源消费总量和强度控制向碳排放总量和强度控制转变"]⟩
theorem rule_494db03361b4_73 (x : Record) :
    review check_494db03361b4_73 x = .missing ↔ gap check_494db03361b4_73 x :=
  missing_iff check_494db03361b4_73 x
example : tests check_494db03361b4_73 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第二十七条（节选）　卫生健康（疾病预防控制）部门和城乡供水、水利、生态环境、市场监督管理等有关部门应当加强协作配合，强化执法协调和信息共享，依法查处涉及生活饮用水卫生安全的违法行为。
并列三项任务
-/
def check_9ee561c83228_27 : Rule := ⟨"卫生健康（疾病预防控制）部门和城乡供水、水利、生态环境、市场监督管理等有关部门", "加强协作配合", "强化执法协调和信息共享", ["依法查处涉及生活饮用水卫生安全的违法行为"]⟩
theorem rule_9ee561c83228_27 (x : Record) :
    review check_9ee561c83228_27 x = .missing ↔ gap check_9ee561c83228_27 x :=
  missing_iff check_9ee561c83228_27 x
example : tests check_9ee561c83228_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第五十一条（节选）　省人民政府应当推动生物多样性保护协同治理，健全生态保护补偿制度；
并列两项任务
-/
def check_022ee3b00685_51 : Rule := ⟨"省人民政府", "推动生物多样性保护协同治理", "健全生态保护补偿制度", []⟩
theorem rule_022ee3b00685_51 (x : Record) :
    review check_022ee3b00685_51 x = .missing ↔ gap check_022ee3b00685_51 x :=
  missing_iff check_022ee3b00685_51 x
example : tests check_022ee3b00685_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第五十六条（节选）　企业、高等学校、科研院所等单位应当加强知识产权规范化管理，建立健全知识产权管理制度。
并列两项任务
-/
def check_62f02681b3e1_56 : Rule := ⟨"企业、高等学校、科研院所等单位", "加强知识产权规范化管理", "建立健全知识产权管理制度", []⟩
theorem rule_62f02681b3e1_56 (x : Record) :
    review check_62f02681b3e1_56 x = .missing ↔ gap check_62f02681b3e1_56 x :=
  missing_iff check_62f02681b3e1_56 x
example : tests check_62f02681b3e1_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第三十九条（节选）　公共信用信息工作机构应当建立完善公共信用信息系统的信息查询登记管理制度，明确信息查询权限和程序，保存信息查询记录。
并列三项任务
-/
def check_1e7b9c7ee0a1_39 : Rule := ⟨"公共信用信息工作机构", "建立完善公共信用信息系统的信息查询登记管理制度", "明确信息查询权限和程序", ["保存信息查询记录"]⟩
theorem rule_1e7b9c7ee0a1_39 (x : Record) :
    review check_1e7b9c7ee0a1_39 x = .missing ↔ gap check_1e7b9c7ee0a1_39 x :=
  missing_iff check_1e7b9c7ee0a1_39 x
example : tests check_1e7b9c7ee0a1_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十三条（节选）　行业领域信用管理部门、公共信用信息工作机构和市场信用信息采集单位应当加强信用信息系统安全防护和管理，建立健全安全管理制度，实行信息系统安全等级保护，保障信用信息存储安全。
并列四项任务
-/
def check_1e7b9c7ee0a1_43 : Rule := ⟨"行业领域信用管理部门、公共信用信息工作机构和市场信用信息采集单位", "加强信用信息系统安全防护和管理", "建立健全安全管理制度", ["实行信息系统安全等级保护", "保障信用信息存储安全"]⟩
theorem rule_1e7b9c7ee0a1_43 (x : Record) :
    review check_1e7b9c7ee0a1_43 x = .missing ↔ gap check_1e7b9c7ee0a1_43 x :=
  missing_iff check_1e7b9c7ee0a1_43 x
example : tests check_1e7b9c7ee0a1_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第五十五条（节选）　社会信用综合管理部门和其他相关监督管理部门应当加强对信用服务机构出具信用报告的规范管理，推动信用报告异地互认、跨行业互认。
并列两项任务
-/
def check_1e7b9c7ee0a1_55 : Rule := ⟨"社会信用综合管理部门和其他相关监督管理部门", "加强对信用服务机构出具信用报告的规范管理", "推动信用报告异地互认、跨行业互认", []⟩
theorem rule_1e7b9c7ee0a1_55 (x : Record) :
    review check_1e7b9c7ee0a1_55 x = .missing ↔ gap check_1e7b9c7ee0a1_55 x :=
  missing_iff check_1e7b9c7ee0a1_55 x
example : tests check_1e7b9c7ee0a1_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第二十四条（节选）　企业事业单位、居民委员会、村民委员会的治安保卫组织应当落实各项保卫措施，组织群众自防自治，做好本地区、本部门、本单位的治安保卫工作。
并列三项任务
-/
def check_04dab6aed38c_24 : Rule := ⟨"企业事业单位、居民委员会、村民委员会的治安保卫组织", "落实各项保卫措施", "组织群众自防自治", ["做好本地区、本部门、本单位的治安保卫工作"]⟩
theorem rule_04dab6aed38c_24 (x : Record) :
    review check_04dab6aed38c_24 x = .missing ↔ gap check_04dab6aed38c_24 x :=
  missing_iff check_04dab6aed38c_24 x
example : tests check_04dab6aed38c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第十五条（节选）　地方各级人民政府、有关部门和组织应当鼓励和支持企业事业单位、社会组织、志愿者等社会力量依法参与社区矫正工作，鼓励和支持具有法律、教育、心理等专业知识的人员参与社区矫正工作。
并列两项任务
-/
def check_a6691669b07e_15 : Rule := ⟨"地方各级人民政府、有关部门和组织", "鼓励和支持企业事业单位、社会组织、志愿者等社会力量依法参与社区矫正工作", "鼓励和支持具有法律、教育、心理等专业知识的人员参与社区矫正工作", []⟩
theorem rule_a6691669b07e_15 (x : Record) :
    review check_a6691669b07e_15 x = .missing ↔ gap check_a6691669b07e_15 x :=
  missing_iff check_a6691669b07e_15 x
example : tests check_a6691669b07e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第四十二条（节选）　卫生健康部门应当指导医疗机构，规范开展暂予监外执行社区矫正对象病情诊断、妊娠检查、生活不能自理鉴别等工作；
并列两项任务
-/
def check_a6691669b07e_42 : Rule := ⟨"卫生健康部门", "指导医疗机构", "规范开展暂予监外执行社区矫正对象病情诊断、妊娠检查、生活不能自理鉴别等工作", []⟩
theorem rule_a6691669b07e_42 (x : Record) :
    review check_a6691669b07e_42 x = .missing ↔ gap check_a6691669b07e_42 x :=
  missing_iff check_a6691669b07e_42 x
example : tests check_a6691669b07e_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第十四条（节选）　城市街道办事处、乡镇人民政府、基层有关部门和组织应当采取措施，加强对居民、流动人口的禁毒宣传教育。
并列两项任务
-/
def check_e3534dd3b7ce_14 : Rule := ⟨"城市街道办事处、乡镇人民政府、基层有关部门和组织", "采取措施", "加强对居民、流动人口的禁毒宣传教育", []⟩
theorem rule_e3534dd3b7ce_14 (x : Record) :
    review check_e3534dd3b7ce_14 x = .missing ↔ gap check_e3534dd3b7ce_14 x :=
  missing_iff check_e3534dd3b7ce_14 x
example : tests check_e3534dd3b7ce_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第九条（节选）　精神障碍患者的监护人应当履行监护职责，支持配合精神障碍患者接受诊断、治疗和康复，维护精神障碍患者的合法权益。
并列三项任务
-/
def check_ac36e71ba5c1_9 : Rule := ⟨"精神障碍患者的监护人", "履行监护职责", "支持配合精神障碍患者接受诊断、治疗和康复", ["维护精神障碍患者的合法权益"]⟩
theorem rule_ac36e71ba5c1_9 (x : Record) :
    review check_ac36e71ba5c1_9 x = .missing ↔ gap check_ac36e71ba5c1_9 x :=
  missing_iff check_ac36e71ba5c1_9 x
example : tests check_ac36e71ba5c1_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第三十五条（节选）　统计人员应当接受统计继续教育，提高业务素质和职业道德水平。
并列两项任务
-/
def check_b2af5621c42d_35 : Rule := ⟨"统计人员", "接受统计继续教育", "提高业务素质和职业道德水平", []⟩
theorem rule_b2af5621c42d_35 (x : Record) :
    review check_b2af5621c42d_35 x = .missing ↔ gap check_b2af5621c42d_35 x :=
  missing_iff check_b2af5621c42d_35 x
example : tests check_b2af5621c42d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第三十七条（节选）　养老服务机构应当加强对养老服务人员的岗位培训，提高养老服务人员职业道德和业务技术水平。
并列两项任务
-/
def check_a0eebf2a4b94_37 : Rule := ⟨"养老服务机构", "加强对养老服务人员的岗位培训", "提高养老服务人员职业道德和业务技术水平", []⟩
theorem rule_a0eebf2a4b94_37 (x : Record) :
    review check_a0eebf2a4b94_37 x = .missing ↔ gap check_a0eebf2a4b94_37 x :=
  missing_iff check_a0eebf2a4b94_37 x
example : tests check_a0eebf2a4b94_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第十六条（节选）　村民委员会、居民委员会、农村集体经济组织应当组织耕地使用者维护田间基础设施，改善耕作条件。
并列两项任务
-/
def check_997d26a5c758_16 : Rule := ⟨"村民委员会、居民委员会、农村集体经济组织", "组织耕地使用者维护田间基础设施", "改善耕作条件", []⟩
theorem rule_997d26a5c758_16 (x : Record) :
    review check_997d26a5c758_16 x = .missing ↔ gap check_997d26a5c758_16 x :=
  missing_iff check_997d26a5c758_16 x
example : tests check_997d26a5c758_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第四十一条（节选）　民政、教育和人力资源社会保障等有关行政部门、行业主管部门和业务主管单位应当支持相关行业组织参与校企合作，加强指导、规范和监督。
并列两项任务
-/
def check_0b90049f13c7_41 : Rule := ⟨"民政、教育和人力资源社会保障等有关行政部门、行业主管部门和业务主管单位", "支持相关行业组织参与校企合作", "加强指导、规范和监督", []⟩
theorem rule_0b90049f13c7_41 (x : Record) :
    review check_0b90049f13c7_41 x = .missing ↔ gap check_0b90049f13c7_41 x :=
  missing_iff check_0b90049f13c7_41 x
example : tests check_0b90049f13c7_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第十条（节选）　相关行业协会应当强化行业自律，提升行业规范化水平，促进行业健康发展。
并列三项任务
-/
def check_c8722aaca1a0_10 : Rule := ⟨"相关行业协会", "强化行业自律", "提升行业规范化水平", ["促进行业健康发展"]⟩
theorem rule_c8722aaca1a0_10 (x : Record) :
    review check_c8722aaca1a0_10 x = .missing ↔ gap check_c8722aaca1a0_10 x :=
  missing_iff check_c8722aaca1a0_10 x
example : tests check_c8722aaca1a0_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第六条（节选）　财政部门、有关部门应当建立健全政策衔接、信息互通、线索移送、协调联动、会商通报、结果共享等工作机制，加强专业能力建设，配备与财会监督任务相匹配的人员力量。
并列三项任务
-/
def check_4f7a9ca15ba2_6 : Rule := ⟨"财政部门、有关部门", "建立健全政策衔接、信息互通、线索移送、协调联动、会商通报、结果共享等工作机制", "加强专业能力建设", ["配备与财会监督任务相匹配的人员力量"]⟩
theorem rule_4f7a9ca15ba2_6 (x : Record) :
    review check_4f7a9ca15ba2_6 x = .missing ↔ gap check_4f7a9ca15ba2_6 x :=
  missing_iff check_4f7a9ca15ba2_6 x
example : tests check_4f7a9ca15ba2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第三十四条（节选）　版权、知识产权、文化和旅游、市场监管等部门应当加强软件正版化工作宣传培训和督促检查，引导公众自觉抵制盗版软件。
并列两项任务
-/
def check_07f71b14e6f5_34 : Rule := ⟨"版权、知识产权、文化和旅游、市场监管等部门", "加强软件正版化工作宣传培训和督促检查", "引导公众自觉抵制盗版软件", []⟩
theorem rule_07f71b14e6f5_34 (x : Record) :
    review check_07f71b14e6f5_34 x = .missing ↔ gap check_07f71b14e6f5_34 x :=
  missing_iff check_07f71b14e6f5_34 x
example : tests check_07f71b14e6f5_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二十二条（节选）　交通运输部门应当健全信用管理制度，加强机动车驾驶员培训机构质量信誉考核结果的运用，强化对机动车驾驶员培训机构和教练员的信用监管。
并列三项任务
-/
def check_ea992f929534_22 : Rule := ⟨"交通运输部门", "健全信用管理制度", "加强机动车驾驶员培训机构质量信誉考核结果的运用", ["强化对机动车驾驶员培训机构和教练员的信用监管"]⟩
theorem rule_ea992f929534_22 (x : Record) :
    review check_ea992f929534_22 x = .missing ↔ gap check_ea992f929534_22 x :=
  missing_iff check_ea992f929534_22 x
example : tests check_ea992f929534_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第三十条（节选）　设区的市、县（市、区）人民政府应当采取措施，引导出租汽车客运市场合理配置运力规模和结构。
并列两项任务
-/
def check_11c787d5efb1_30 : Rule := ⟨"设区的市、县（市、区）人民政府", "采取措施", "引导出租汽车客运市场合理配置运力规模和结构", []⟩
theorem rule_11c787d5efb1_30 (x : Record) :
    review check_11c787d5efb1_30 x = .missing ↔ gap check_11c787d5efb1_30 x :=
  missing_iff check_11c787d5efb1_30 x
example : tests check_11c787d5efb1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第九条（节选）　野生动物保护主管部门应当加强对野生动物保护组织的指导，鼓励、支持其发挥野生动物保护、宣传、教育和对外交流等方面的作用。
并列两项任务
-/
def check_cb938474e9d3_9 : Rule := ⟨"野生动物保护主管部门", "加强对野生动物保护组织的指导", "鼓励、支持其发挥野生动物保护、宣传、教育和对外交流等方面的作用", []⟩
theorem rule_cb938474e9d3_9 (x : Record) :
    review check_cb938474e9d3_9 x = .missing ↔ gap check_cb938474e9d3_9 x :=
  missing_iff check_cb938474e9d3_9 x
example : tests check_cb938474e9d3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
