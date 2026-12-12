import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十五条（节选）　市、县级人民政府应当建立健全居家社区养老服务体系，优先保障经济困难的孤寡、失能、高龄、独居、留守、计划生育特殊家庭等老年人的居家社区养老服务需求；
并列两项任务
-/
def check_43f60a68e5f4_15 : Rule := ⟨"市、县级人民政府", "建立健全居家社区养老服务体系", "优先保障经济困难的孤寡、失能、高龄、独居、留守、计划生育特殊家庭等老年人的居家社区养老服务需求", []⟩
theorem rule_43f60a68e5f4_15 (x : Record) :
    review check_43f60a68e5f4_15 x = .missing ↔ gap check_43f60a68e5f4_15 x :=
  missing_iff check_43f60a68e5f4_15 x
example : tests check_43f60a68e5f4_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第三十五条（节选）　民政、卫生健康、数据和政务服务等部门应当支持在养老机构内设置医疗机构，支持医疗机构按照有关规定设立养老机构，提供医养结合的养老服务。
并列三项任务
-/
def check_43f60a68e5f4_35 : Rule := ⟨"民政、卫生健康、数据和政务服务等部门", "支持在养老机构内设置医疗机构", "支持医疗机构按照有关规定设立养老机构", ["提供医养结合的养老服务"]⟩
theorem rule_43f60a68e5f4_35 (x : Record) :
    review check_43f60a68e5f4_35 x = .missing ↔ gap check_43f60a68e5f4_35 x :=
  missing_iff check_43f60a68e5f4_35 x
example : tests check_43f60a68e5f4_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第三十六条（节选）　市、县级人民政府应当加强综合性管理人才、专业护理人才等养老服务人才培养，促进养老服务产业高质量发展。
并列两项任务
-/
def check_43f60a68e5f4_36 : Rule := ⟨"市、县级人民政府", "加强综合性管理人才、专业护理人才等养老服务人才培养", "促进养老服务产业高质量发展", []⟩
theorem rule_43f60a68e5f4_36 (x : Record) :
    review check_43f60a68e5f4_36 x = .missing ↔ gap check_43f60a68e5f4_36 x :=
  missing_iff check_43f60a68e5f4_36 x
example : tests check_43f60a68e5f4_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十一条（节选）　市、县级人民政府应当推动金融机构为养老服务项目提供金融服务，鼓励和引导各类金融机构创新金融产品和服务方式，加大对养老服务的金融支持力度。
并列三项任务
-/
def check_43f60a68e5f4_41 : Rule := ⟨"市、县级人民政府", "推动金融机构为养老服务项目提供金融服务", "鼓励和引导各类金融机构创新金融产品和服务方式", ["加大对养老服务的金融支持力度"]⟩
theorem rule_43f60a68e5f4_41 (x : Record) :
    review check_43f60a68e5f4_41 x = .missing ↔ gap check_43f60a68e5f4_41 x :=
  missing_iff check_43f60a68e5f4_41 x
example : tests check_43f60a68e5f4_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十三条（节选）　市、县级人民政府应当推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用，鼓励和支持企业研发智能康复辅助器具、便携式健康监测设备、智能养老监护设备、家庭服务机器人等相关产品。
并列两项任务
-/
def check_43f60a68e5f4_43 : Rule := ⟨"市、县级人民政府", "推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用", "鼓励和支持企业研发智能康复辅助器具、便携式健康监测设备、智能养老监护设备、家庭服务机器人等相关产品", []⟩
theorem rule_43f60a68e5f4_43 (x : Record) :
    review check_43f60a68e5f4_43 x = .missing ↔ gap check_43f60a68e5f4_43 x :=
  missing_iff check_43f60a68e5f4_43 x
example : tests check_43f60a68e5f4_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第二十二条（节选）　市、县级人民政府应当推进海绵城市建设，推广海绵型建筑、道路、公园、绿地等，逐步完善滞、渗、蓄、净、用、排等相结合的雨水收集利用系统，增加对地下水的补给。
并列四项任务
-/
def check_c03a27a1bde6_22 : Rule := ⟨"市、县级人民政府", "推进海绵城市建设", "推广海绵型建筑、道路、公园、绿地等", ["逐步完善滞、渗、蓄、净、用、排等相结合的雨水收集利用系统", "增加对地下水的补给"]⟩
theorem rule_c03a27a1bde6_22 (x : Record) :
    review check_c03a27a1bde6_22 x = .missing ↔ gap check_c03a27a1bde6_22 x :=
  missing_iff check_c03a27a1bde6_22 x
example : tests check_c03a27a1bde6_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十三条（节选）　市、县级人民政府应当加强南水北调工程、引黄工程和其他重点地表水水源工程的建设、保护和管理，完善地表水置换地下水的输配水工程设施，扩大地表水供水范围。
并列三项任务
-/
def check_c03a27a1bde6_33 : Rule := ⟨"市、县级人民政府", "加强南水北调工程、引黄工程和其他重点地表水水源工程的建设、保护和管理", "完善地表水置换地下水的输配水工程设施", ["扩大地表水供水范围"]⟩
theorem rule_c03a27a1bde6_33 (x : Record) :
    review check_c03a27a1bde6_33 x = .missing ↔ gap check_c03a27a1bde6_33 x :=
  missing_iff check_c03a27a1bde6_33 x
example : tests check_c03a27a1bde6_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立文化和旅游、公安、财政、自然资源和规划、市场监督管理、水行政、生态环境等部门参加的文物保护联动工作机制，加强文物保护工作。
并列两项任务
-/
def check_ccd1e62d2979_5 : Rule := ⟨"市、县（市、区）人民政府", "建立文化和旅游、公安、财政、自然资源和规划、市场监督管理、水行政、生态环境等部门参加的文物保护联动工作机制", "加强文物保护工作", []⟩
theorem rule_ccd1e62d2979_5 (x : Record) :
    review check_ccd1e62d2979_5 x = .missing ↔ gap check_ccd1e62d2979_5 x :=
  missing_iff check_ccd1e62d2979_5 x
example : tests check_ccd1e62d2979_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第六条（节选）　市、县级人民政府应当鼓励、支持海绵城市科学技术研究，推广应用新技术、新工艺、新材料和新设备，发挥科学技术在海绵城市建设管理中的支撑作用。
并列三项任务
-/
def check_a9f786702985_6 : Rule := ⟨"市、县级人民政府", "鼓励、支持海绵城市科学技术研究", "推广应用新技术、新工艺、新材料和新设备", ["发挥科学技术在海绵城市建设管理中的支撑作用"]⟩
theorem rule_a9f786702985_6 (x : Record) :
    review check_a9f786702985_6 x = .missing ↔ gap check_a9f786702985_6 x :=
  missing_iff check_a9f786702985_6 x
example : tests check_a9f786702985_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第十五条（节选）　旅游行政主管部门应当推进旅游景区厕所提档升级，提升管理维护水平。
并列两项任务
-/
def check_2373aea15ba2_15 : Rule := ⟨"旅游行政主管部门", "推进旅游景区厕所提档升级", "提升管理维护水平", []⟩
theorem rule_2373aea15ba2_15 (x : Record) :
    review check_2373aea15ba2_15 x = .missing ↔ gap check_2373aea15ba2_15 x :=
  missing_iff check_2373aea15ba2_15 x
example : tests check_2373aea15ba2_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第二十六条（节选）　国家机关、社会团体、企业事业单位及其他组织应当加强职工健康管理，完善健康服务设施设备，支持职工参加体育健身活动，倡导为职工定期开展健康体检。
并列四项任务
-/
def check_2373aea15ba2_26 : Rule := ⟨"国家机关、社会团体、企业事业单位及其他组织", "加强职工健康管理", "完善健康服务设施设备", ["支持职工参加体育健身活动", "倡导为职工定期开展健康体检"]⟩
theorem rule_2373aea15ba2_26 (x : Record) :
    review check_2373aea15ba2_26 x = .missing ↔ gap check_2373aea15ba2_26 x :=
  missing_iff check_2373aea15ba2_26 x
example : tests check_2373aea15ba2_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立生态环境教育领导协调机制，统筹本行政区域生态环境教育工作，协调生态环境教育重大事项。
并列三项任务
-/
def check_64c2593cbcf4_6 : Rule := ⟨"市、县（市、区）人民政府", "建立生态环境教育领导协调机制", "统筹本行政区域生态环境教育工作", ["协调生态环境教育重大事项"]⟩
theorem rule_64c2593cbcf4_6 (x : Record) :
    review check_64c2593cbcf4_6 x = .missing ↔ gap check_64c2593cbcf4_6 x :=
  missing_iff check_64c2593cbcf4_6 x
example : tests check_64c2593cbcf4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第十五条（节选）　生态环境、农业农村、科学技术等主管部门应当组织开展文明祭祀、秸秆禁烧、烟花禁放、清洁取暖等农村生态环境教育活动，宣传生态环境保护法律、法规和知识，提高农民生态环境保护技能。
并列三项任务
-/
def check_64c2593cbcf4_15 : Rule := ⟨"生态环境、农业农村、科学技术等主管部门", "组织开展文明祭祀、秸秆禁烧、烟花禁放、清洁取暖等农村生态环境教育活动", "宣传生态环境保护法律、法规和知识", ["提高农民生态环境保护技能"]⟩
theorem rule_64c2593cbcf4_15 (x : Record) :
    review check_64c2593cbcf4_15 x = .missing ↔ gap check_64c2593cbcf4_15 x :=
  missing_iff check_64c2593cbcf4_15 x
example : tests check_64c2593cbcf4_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第十九条（节选）　党校、职业教育等教育机构应当设置生态环境教育内容，开展专题培训活动。
并列两项任务
-/
def check_64c2593cbcf4_19 : Rule := ⟨"党校、职业教育等教育机构", "设置生态环境教育内容", "开展专题培训活动", []⟩
theorem rule_64c2593cbcf4_19 (x : Record) :
    review check_64c2593cbcf4_19 x = .missing ↔ gap check_64c2593cbcf4_19 x :=
  missing_iff check_64c2593cbcf4_19 x
example : tests check_64c2593cbcf4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第六条（节选）　电梯生产、经营、使用、维护保养单位以及检验、检测机构和有关社会组织应当加强对电梯安全知识的宣传，引导社会公众正确乘用电梯。
并列两项任务
-/
def check_3c3275fb22f5_6 : Rule := ⟨"电梯生产、经营、使用、维护保养单位以及检验、检测机构和有关社会组织", "加强对电梯安全知识的宣传", "引导社会公众正确乘用电梯", []⟩
theorem rule_3c3275fb22f5_6 (x : Record) :
    review check_3c3275fb22f5_6 x = .missing ↔ gap check_3c3275fb22f5_6 x :=
  missing_iff check_3c3275fb22f5_6 x
example : tests check_3c3275fb22f5_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第七条（节选）　市、县级人民政府应当鼓励和支持节约用水技术研究，推广应用先进节约用水技术、工艺和产品，促进节约用水科技成果转化，培育节约用水产业，发展节水型工业、农业和服务业，建设节水型社会。
并列六项任务
-/
def check_3c866d3e024b_7 : Rule := ⟨"市、县级人民政府", "鼓励和支持节约用水技术研究", "推广应用先进节约用水技术、工艺和产品", ["促进节约用水科技成果转化", "培育节约用水产业", "发展节水型工业、农业和服务业", "建设节水型社会"]⟩
theorem rule_3c866d3e024b_7 (x : Record) :
    review check_3c866d3e024b_7 x = .missing ↔ gap check_3c866d3e024b_7 x :=
  missing_iff check_3c866d3e024b_7 x
example : tests check_3c866d3e024b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第三十七条（节选）　街道办事处、居民委员会应当加强对辖区居民节水的指导，普及节水知识，提高居民节水意识，倡导节水型生活方式，建设节水型居民小区。
并列五项任务
-/
def check_3c866d3e024b_37 : Rule := ⟨"街道办事处、居民委员会", "加强对辖区居民节水的指导", "普及节水知识", ["提高居民节水意识", "倡导节水型生活方式", "建设节水型居民小区"]⟩
theorem rule_3c866d3e024b_37 (x : Record) :
    review check_3c866d3e024b_37 x = .missing ↔ gap check_3c866d3e024b_37 x :=
  missing_iff check_3c866d3e024b_37 x
example : tests check_3c866d3e024b_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强非物质文化遗产的宣传、展示、展演工作，提高全社会保护非物质文化遗产的意识。
并列两项任务
-/
def check_21ca395ce06e_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强非物质文化遗产的宣传、展示、展演工作", "提高全社会保护非物质文化遗产的意识", []⟩
theorem rule_21ca395ce06e_8 (x : Record) :
    review check_21ca395ce06e_8 x = .missing ↔ gap check_21ca395ce06e_8 x :=
  missing_iff check_21ca395ce06e_8 x
example : tests check_21ca395ce06e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第十六条（节选）　市、有关县级人民政府及其有关主管部门应当采取措施，建立健全水生态保护和修复长效机制，加强日常维护管理，促进水生态功能的保护和修复，提高水体自然净化能力。
并列五项任务
-/
def check_d15d64d8fec7_16 : Rule := ⟨"市、有关县级人民政府及其有关主管部门", "采取措施", "建立健全水生态保护和修复长效机制", ["加强日常维护管理", "促进水生态功能的保护和修复", "提高水体自然净化能力"]⟩
theorem rule_d15d64d8fec7_16 (x : Record) :
    review check_d15d64d8fec7_16 x = .missing ↔ gap check_d15d64d8fec7_16 x :=
  missing_iff check_d15d64d8fec7_16 x
example : tests check_d15d64d8fec7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第十九条（节选）　市、有关县林业、水利及相关主管部门应当加强水源涵养林、护岸林的建设、保护和管理，提高涵养水源和保持水土的能力。
并列两项任务
-/
def check_d15d64d8fec7_19 : Rule := ⟨"市、有关县林业、水利及相关主管部门", "加强水源涵养林、护岸林的建设、保护和管理", "提高涵养水源和保持水土的能力", []⟩
theorem rule_d15d64d8fec7_19 (x : Record) :
    review check_d15d64d8fec7_19 x = .missing ↔ gap check_d15d64d8fec7_19 x :=
  missing_iff check_d15d64d8fec7_19 x
example : tests check_d15d64d8fec7_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第二十一条（节选）　市、有关县级人民政府应当统筹建设自然保护区内及周边、入湖引水河道两侧城镇污水管网，加强对污水处理设施维护运营单位的监督管理，提高污水收集率和处理率。
并列三项任务
-/
def check_d15d64d8fec7_21 : Rule := ⟨"市、有关县级人民政府", "统筹建设自然保护区内及周边、入湖引水河道两侧城镇污水管网", "加强对污水处理设施维护运营单位的监督管理", ["提高污水收集率和处理率"]⟩
theorem rule_d15d64d8fec7_21 (x : Record) :
    review check_d15d64d8fec7_21 x = .missing ↔ gap check_d15d64d8fec7_21 x :=
  missing_iff check_d15d64d8fec7_21 x
example : tests check_d15d64d8fec7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
