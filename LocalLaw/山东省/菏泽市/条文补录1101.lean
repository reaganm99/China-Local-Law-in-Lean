import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第十九条（节选）　市、县（区）热线工作机构应当加强工作队伍建设，定期组织人员培训，提高服务水平和服务效率。
并列三项任务
-/
def check_53de64e33115_19 : Rule := ⟨"市、县（区）热线工作机构", "加强工作队伍建设", "定期组织人员培训", ["提高服务水平和服务效率"]⟩
theorem rule_53de64e33115_19 (x : Record) :
    review check_53de64e33115_19 x = .missing ↔ gap check_53de64e33115_19 x :=
  missing_iff check_53de64e33115_19 x
example : tests check_53de64e33115_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立健全热线工作考核机制，制定热线工作考核办法。
并列两项任务
-/
def check_53de64e33115_24 : Rule := ⟨"市、县（区）人民政府", "建立健全热线工作考核机制", "制定热线工作考核办法", []⟩
theorem rule_53de64e33115_24 (x : Record) :
    review check_53de64e33115_24 x = .missing ↔ gap check_53de64e33115_24 x :=
  missing_iff check_53de64e33115_24 x
example : tests check_53de64e33115_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三条（节选）　市、县（区）人民政府应当加强对优化营商环境工作的组织领导，完善优化营商环境政策措施，建立健全优化营商环境工作协调机制。
并列三项任务
-/
def check_0a599f01b7f1_3 : Rule := ⟨"市、县（区）人民政府", "加强对优化营商环境工作的组织领导", "完善优化营商环境政策措施", ["建立健全优化营商环境工作协调机制"]⟩
theorem rule_0a599f01b7f1_3 (x : Record) :
    review check_0a599f01b7f1_3 x = .missing ↔ gap check_0a599f01b7f1_3 x :=
  missing_iff check_0a599f01b7f1_3 x
example : tests check_0a599f01b7f1_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当发展壮大政府引导基金，引进国内一流产业链主导企业，推动核心产业、优势产业、新兴产业集群发展。
并列三项任务
-/
def check_0a599f01b7f1_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", "发展壮大政府引导基金", "引进国内一流产业链主导企业", ["推动核心产业、优势产业、新兴产业集群发展"]⟩
theorem rule_0a599f01b7f1_7 (x : Record) :
    review check_0a599f01b7f1_7 x = .missing ↔ gap check_0a599f01b7f1_7 x :=
  missing_iff check_0a599f01b7f1_7 x
example : tests check_0a599f01b7f1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十一条（节选）　市、县（区）人民政府及其有关部门应当完善政府性融资担保体系，建立健全普惠型贷款风险补偿机制和应急转贷机制，推进新兴金融业态发展，优化金融空间布局。
并列四项任务
-/
def check_0a599f01b7f1_11 : Rule := ⟨"市、县（区）人民政府及其有关部门", "完善政府性融资担保体系", "建立健全普惠型贷款风险补偿机制和应急转贷机制", ["推进新兴金融业态发展", "优化金融空间布局"]⟩
theorem rule_0a599f01b7f1_11 (x : Record) :
    review check_0a599f01b7f1_11 x = .missing ↔ gap check_0a599f01b7f1_11 x :=
  missing_iff check_0a599f01b7f1_11 x
example : tests check_0a599f01b7f1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第二十八条（节选）　市、县（区）人民政府及其有关部门应当公开政务服务相关人员身份、职责制度、评价结果，加强对政务服务工作人员的监督管理，改进工作作风，强化服务能力，提高服务水平和服务效率。
并列五项任务
-/
def check_0a599f01b7f1_28 : Rule := ⟨"市、县（区）人民政府及其有关部门", "公开政务服务相关人员身份、职责制度、评价结果", "加强对政务服务工作人员的监督管理", ["改进工作作风", "强化服务能力", "提高服务水平和服务效率"]⟩
theorem rule_0a599f01b7f1_28 (x : Record) :
    review check_0a599f01b7f1_28 x = .missing ↔ gap check_0a599f01b7f1_28 x :=
  missing_iff check_0a599f01b7f1_28 x
example : tests check_0a599f01b7f1_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门应当制定科技发展中长期规划、年度工作计划，建立健全科技研发创新体系与科创平台体系。
并列两项任务
-/
def check_0a599f01b7f1_30 : Rule := ⟨"市、县（区）人民政府及其有关部门", "制定科技发展中长期规划、年度工作计划", "建立健全科技研发创新体系与科创平台体系", []⟩
theorem rule_0a599f01b7f1_30 (x : Record) :
    review check_0a599f01b7f1_30 x = .missing ↔ gap check_0a599f01b7f1_30 x :=
  missing_iff check_0a599f01b7f1_30 x
example : tests check_0a599f01b7f1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十一条（节选）　市、县（区）人民政府及其有关部门应当完善创新创业政策措施，统筹安排创新创业资金，加大对专业化、精细化、特色化、新颖化中小企业的支持力度，实施科技型企业梯次培育行动计划。
并列四项任务
-/
def check_0a599f01b7f1_31 : Rule := ⟨"市、县（区）人民政府及其有关部门", "完善创新创业政策措施", "统筹安排创新创业资金", ["加大对专业化、精细化、特色化、新颖化中小企业的支持力度", "实施科技型企业梯次培育行动计划"]⟩
theorem rule_0a599f01b7f1_31 (x : Record) :
    review check_0a599f01b7f1_31 x = .missing ↔ gap check_0a599f01b7f1_31 x :=
  missing_iff check_0a599f01b7f1_31 x
example : tests check_0a599f01b7f1_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四十条（节选）　人民法院与司法行政机关应当推进诉讼、执行与公证全流程协同，开展审判执行辅助事务协作。
并列两项任务
-/
def check_0a599f01b7f1_40 : Rule := ⟨"人民法院与司法行政机关", "推进诉讼、执行与公证全流程协同", "开展审判执行辅助事务协作", []⟩
theorem rule_0a599f01b7f1_40 (x : Record) :
    review check_0a599f01b7f1_40 x = .missing ↔ gap check_0a599f01b7f1_40 x :=
  missing_iff check_0a599f01b7f1_40 x
example : tests check_0a599f01b7f1_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四十二条（节选）　市、县（区）人民政府应当组织协调有关部门建立调解、仲裁、行政裁决、行政复议、诉讼等有机衔接的纠纷多元化解机制，保障各类市场主体合法权益。
并列两项任务
-/
def check_0a599f01b7f1_42 : Rule := ⟨"市、县（区）人民政府", "组织协调有关部门建立调解、仲裁、行政裁决、行政复议、诉讼等有机衔接的纠纷多元化解机制", "保障各类市场主体合法权益", []⟩
theorem rule_0a599f01b7f1_42 (x : Record) :
    review check_0a599f01b7f1_42 x = .missing ↔ gap check_0a599f01b7f1_42 x :=
  missing_iff check_0a599f01b7f1_42 x
example : tests check_0a599f01b7f1_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十条（节选）　市、县（区）人民政府应当完善慢行交通体系，优化步行线路，完善城市公共交通场站、过街无障碍设施，保障儿童出行安全。
并列四项任务
-/
def check_6fca230784dc_10 : Rule := ⟨"市、县（区）人民政府", "完善慢行交通体系", "优化步行线路", ["完善城市公共交通场站、过街无障碍设施", "保障儿童出行安全"]⟩
theorem rule_6fca230784dc_10 (x : Record) :
    review check_6fca230784dc_10 x = .missing ↔ gap check_6fca230784dc_10 x :=
  missing_iff check_6fca230784dc_10 x
example : tests check_6fca230784dc_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十六条（节选）　市、县（区）人民政府应当采取规划、土地、住房、财政、金融、保险、人才等支持措施，推动建立普惠婴幼儿照护服务体系。
并列两项任务
-/
def check_6fca230784dc_16 : Rule := ⟨"市、县（区）人民政府", "采取规划、土地、住房、财政、金融、保险、人才等支持措施", "推动建立普惠婴幼儿照护服务体系", []⟩
theorem rule_6fca230784dc_16 (x : Record) :
    review check_6fca230784dc_16 x = .missing ↔ gap check_6fca230784dc_16 x :=
  missing_iff check_6fca230784dc_16 x
example : tests check_6fca230784dc_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十三条（节选）　公安机关应当采取有力措施，依法维护学校周边的治安和交通秩序；
并列两项任务
-/
def check_6fca230784dc_23 : Rule := ⟨"公安机关", "采取有力措施", "依法维护学校周边的治安和交通秩序", []⟩
theorem rule_6fca230784dc_23 (x : Record) :
    review check_6fca230784dc_23 x = .missing ↔ gap check_6fca230784dc_23 x :=
  missing_iff check_6fca230784dc_23 x
example : tests check_6fca230784dc_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十七条（节选）　市、县（区）人民政府应当加强儿童友好城市建设的财政资金保障，建立多元化投融资机制，引导社会资本参与儿童友好城市建设。
并列三项任务
-/
def check_6fca230784dc_27 : Rule := ⟨"市、县（区）人民政府", "加强儿童友好城市建设的财政资金保障", "建立多元化投融资机制", ["引导社会资本参与儿童友好城市建设"]⟩
theorem rule_6fca230784dc_27 (x : Record) :
    review check_6fca230784dc_27 x = .missing ↔ gap check_6fca230784dc_27 x :=
  missing_iff check_6fca230784dc_27 x
example : tests check_6fca230784dc_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第三十一条（节选）　市、县（区）人民政府应当探索开通儿童救助保护热线，受理各类侵害儿童合法权益案件线索、儿童心理问题疏导、儿童生活困难求助等涉及儿童保护方面的报告、咨询和求助。
并列两项任务
-/
def check_6fca230784dc_31 : Rule := ⟨"市、县（区）人民政府", "探索开通儿童救助保护热线", "受理各类侵害儿童合法权益案件线索、儿童心理问题疏导、儿童生活困难求助等涉及儿童保护方面的报告、咨询和求助", []⟩
theorem rule_6fca230784dc_31 (x : Record) :
    review check_6fca230784dc_31 x = .missing ↔ gap check_6fca230784dc_31 x :=
  missing_iff check_6fca230784dc_31 x
example : tests check_6fca230784dc_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第二十七条（节选）　市人民政府生态环境主管部门、自然资源和规划部门应当建立巡查制度，采取定期巡查、不定期抽查形式，加强过程监管。
并列三项任务
-/
def check_b2a94ee0afa3_27 : Rule := ⟨"市人民政府生态环境主管部门、自然资源和规划部门", "建立巡查制度", "采取定期巡查、不定期抽查形式", ["加强过程监管"]⟩
theorem rule_b2a94ee0afa3_27 (x : Record) :
    review check_b2a94ee0afa3_27 x = .missing ↔ gap check_b2a94ee0afa3_27 x :=
  missing_iff check_b2a94ee0afa3_27 x
example : tests check_b2a94ee0afa3_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第四十九条（节选）　市、县人民政府应当加强对有关部门、单位和下级人民政府城乡规划工作的领导、协调、监督和考核，建立城乡规划领导决策责任终身制和城乡规划实施管控责任追究制度，促进城乡规划实施。
并列三项任务
-/
def check_9565b474d907_49 : Rule := ⟨"市、县人民政府", "加强对有关部门、单位和下级人民政府城乡规划工作的领导、协调、监督和考核", "建立城乡规划领导决策责任终身制和城乡规划实施管控责任追究制度", ["促进城乡规划实施"]⟩
theorem rule_9565b474d907_49 (x : Record) :
    review check_9565b474d907_49 x = .missing ↔ gap check_9565b474d907_49 x :=
  missing_iff check_9565b474d907_49 x
example : tests check_9565b474d907_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第六条（节选）　市、县（区）人民政府应当组织开展群众性城市绿化活动，鼓励单位和个人以投资、捐资、认建、认养、志愿服务等形式，参与城市绿化工作。
并列三项任务
-/
def check_599dd72c644a_6 : Rule := ⟨"市、县（区）人民政府", "组织开展群众性城市绿化活动", "鼓励单位和个人以投资、捐资、认建、认养、志愿服务等形式", ["参与城市绿化工作"]⟩
theorem rule_599dd72c644a_6 (x : Record) :
    review check_599dd72c644a_6 x = .missing ↔ gap check_599dd72c644a_6 x :=
  missing_iff check_599dd72c644a_6 x
example : tests check_599dd72c644a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第六条（节选）　市、县（区）、镇（乡）人民政府及其有关部门应当加强大气环境保护法律法规宣传，普及大气污染防治科学知识；
并列两项任务
-/
def check_27cc98f88101_6 : Rule := ⟨"市、县（区）、镇（乡）人民政府及其有关部门", "加强大气环境保护法律法规宣传", "普及大气污染防治科学知识", []⟩
theorem rule_27cc98f88101_6 (x : Record) :
    review check_27cc98f88101_6 x = .missing ↔ gap check_27cc98f88101_6 x :=
  missing_iff check_27cc98f88101_6 x
example : tests check_27cc98f88101_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三十九条（节选）　市、县（区）人民政府应当落实绿化责任制，加强公共绿地、农田防护林和绿色生态屏障建设，提高城乡绿化率、森林覆盖率，改善大气环境质量。
并列四项任务
-/
def check_27cc98f88101_39 : Rule := ⟨"市、县（区）人民政府", "落实绿化责任制", "加强公共绿地、农田防护林和绿色生态屏障建设", ["提高城乡绿化率、森林覆盖率", "改善大气环境质量"]⟩
theorem rule_27cc98f88101_39 (x : Record) :
    review check_27cc98f88101_39 x = .missing ↔ gap check_27cc98f88101_39 x :=
  missing_iff check_27cc98f88101_39 x
example : tests check_27cc98f88101_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十一条（节选）　市、县（区）人民政府应当建立和完善扬尘污染防治工作制度，明确扬尘污染控制目标和控制措施。
并列两项任务
-/
def check_27cc98f88101_41 : Rule := ⟨"市、县（区）人民政府", "建立和完善扬尘污染防治工作制度", "明确扬尘污染控制目标和控制措施", []⟩
theorem rule_27cc98f88101_41 (x : Record) :
    review check_27cc98f88101_41 x = .missing ↔ gap check_27cc98f88101_41 x :=
  missing_iff check_27cc98f88101_41 x
example : tests check_27cc98f88101_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第五条（节选）　市、县（区）人民政府应当建立健全旅游业发展综合协调机制和考核激励机制，统筹解决旅游业发展中的重大问题。
并列两项任务
-/
def check_309a301c4f9c_5 : Rule := ⟨"市、县（区）人民政府", "建立健全旅游业发展综合协调机制和考核激励机制", "统筹解决旅游业发展中的重大问题", []⟩
theorem rule_309a301c4f9c_5 (x : Record) :
    review check_309a301c4f9c_5 x = .missing ↔ gap check_309a301c4f9c_5 x :=
  missing_iff check_309a301c4f9c_5 x
example : tests check_309a301c4f9c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第八条（节选）　市、县（区）人民政府应当加强旅游人才队伍建设，加大旅游高层次、紧缺人才引进力度，提升旅游人才服务保障水平。
并列三项任务
-/
def check_309a301c4f9c_8 : Rule := ⟨"市、县（区）人民政府", "加强旅游人才队伍建设", "加大旅游高层次、紧缺人才引进力度", ["提升旅游人才服务保障水平"]⟩
theorem rule_309a301c4f9c_8 (x : Record) :
    review check_309a301c4f9c_8 x = .missing ↔ gap check_309a301c4f9c_8 x :=
  missing_iff check_309a301c4f9c_8 x
example : tests check_309a301c4f9c_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第十三条（节选）　市、县（区）人民政府应当保护、传承非物质文化遗产，培育非遗旅游景区、非遗旅游街区等。
并列两项任务
-/
def check_309a301c4f9c_13 : Rule := ⟨"市、县（区）人民政府", "保护、传承非物质文化遗产", "培育非遗旅游景区、非遗旅游街区等", []⟩
theorem rule_309a301c4f9c_13 (x : Record) :
    review check_309a301c4f9c_13 x = .missing ↔ gap check_309a301c4f9c_13 x :=
  missing_iff check_309a301c4f9c_13 x
example : tests check_309a301c4f9c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第十六条（节选）　市、县（区）人民政府应当鼓励和支持挖掘菏泽传统餐饮文化，传承和弘扬餐饮老字号，促进菏泽美食与旅游业融合发展。
并列三项任务
-/
def check_309a301c4f9c_16 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持挖掘菏泽传统餐饮文化", "传承和弘扬餐饮老字号", ["促进菏泽美食与旅游业融合发展"]⟩
theorem rule_309a301c4f9c_16 (x : Record) :
    review check_309a301c4f9c_16 x = .missing ↔ gap check_309a301c4f9c_16 x :=
  missing_iff check_309a301c4f9c_16 x
example : tests check_309a301c4f9c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第二十条（节选）　市、县（区）人民政府应当促进旅游业与教育、工业、商务、体育、中医药、环保等融合发展，培育研学旅游、工业旅游、商务会展旅游、体育旅游、康养旅游、生态旅游等旅游新业态，扩大优质旅游产品供给。
并列三项任务
-/
def check_309a301c4f9c_20 : Rule := ⟨"市、县（区）人民政府", "促进旅游业与教育、工业、商务、体育、中医药、环保等融合发展", "培育研学旅游、工业旅游、商务会展旅游、体育旅游、康养旅游、生态旅游等旅游新业态", ["扩大优质旅游产品供给"]⟩
theorem rule_309a301c4f9c_20 (x : Record) :
    review check_309a301c4f9c_20 x = .missing ↔ gap check_309a301c4f9c_20 x :=
  missing_iff check_309a301c4f9c_20 x
example : tests check_309a301c4f9c_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第八条（节选）　市、县（区）、镇（乡）人民政府及其有关部门应当加强水环境保护宣传教育，普及相关科技知识，提高公众的水环境保护意识。
并列三项任务
-/
def check_0556c9396557_8 : Rule := ⟨"市、县（区）、镇（乡）人民政府及其有关部门", "加强水环境保护宣传教育", "普及相关科技知识", ["提高公众的水环境保护意识"]⟩
theorem rule_0556c9396557_8 (x : Record) :
    review check_0556c9396557_8 x = .missing ↔ gap check_0556c9396557_8 x :=
  missing_iff check_0556c9396557_8 x
example : tests check_0556c9396557_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第十九条（节选）　排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水。
并列两项任务
-/
def check_0556c9396557_19 : Rule := ⟨"排放工业废水的企业", "采取有效措施", "收集和处理产生的全部废水", []⟩
theorem rule_0556c9396557_19 (x : Record) :
    review check_0556c9396557_19 x = .missing ↔ gap check_0556c9396557_19 x :=
  missing_iff check_0556c9396557_19 x
example : tests check_0556c9396557_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十条（节选）　县（区）、镇（乡）人民政府应当建立和完善农村污水、垃圾收集处理制度，推进农村污水、垃圾集中处理。
并列两项任务
-/
def check_0556c9396557_20 : Rule := ⟨"县（区）、镇（乡）人民政府", "建立和完善农村污水、垃圾收集处理制度", "推进农村污水、垃圾集中处理", []⟩
theorem rule_0556c9396557_20 (x : Record) :
    review check_0556c9396557_20 x = .missing ↔ gap check_0556c9396557_20 x :=
  missing_iff check_0556c9396557_20 x
example : tests check_0556c9396557_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当建立牡丹及其制品质量安全追溯体系，监督和指导生产经营主体全面落实质量安全追溯制度。
并列两项任务
-/
def check_9b63ffe859fa_21 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立牡丹及其制品质量安全追溯体系", "监督和指导生产经营主体全面落实质量安全追溯制度", []⟩
theorem rule_9b63ffe859fa_21 (x : Record) :
    review check_9b63ffe859fa_21 x = .missing ↔ gap check_9b63ffe859fa_21 x :=
  missing_iff check_9b63ffe859fa_21 x
example : tests check_9b63ffe859fa_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第二十二条（节选）　市场监督管理、林业等部门应当加强牡丹及其制品质量安全检测和监督，指导牡丹生产经营主体强化质量安全管理。
并列两项任务
-/
def check_9b63ffe859fa_22 : Rule := ⟨"市场监督管理、林业等部门", "加强牡丹及其制品质量安全检测和监督", "指导牡丹生产经营主体强化质量安全管理", []⟩
theorem rule_9b63ffe859fa_22 (x : Record) :
    review check_9b63ffe859fa_22 x = .missing ↔ gap check_9b63ffe859fa_22 x :=
  missing_iff check_9b63ffe859fa_22 x
example : tests check_9b63ffe859fa_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第三十三条（节选）　市、县（区）人民政府应当加强区域和国际间牡丹文化的交流合作，支持牡丹生产经营主体参加国内外展会、文化交流活动。
并列两项任务
-/
def check_9b63ffe859fa_33 : Rule := ⟨"市、县（区）人民政府", "加强区域和国际间牡丹文化的交流合作", "支持牡丹生产经营主体参加国内外展会、文化交流活动", []⟩
theorem rule_9b63ffe859fa_33 (x : Record) :
    review check_9b63ffe859fa_33 x = .missing ↔ gap check_9b63ffe859fa_33 x :=
  missing_iff check_9b63ffe859fa_33 x
example : tests check_9b63ffe859fa_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第四十一条（节选）　市、县（区）人民政府应当加强牡丹产业人才队伍建设，完善牡丹产业人才培养、引进、激励政策，建立牡丹专家库。
并列三项任务
-/
def check_9b63ffe859fa_41 : Rule := ⟨"市、县（区）人民政府", "加强牡丹产业人才队伍建设", "完善牡丹产业人才培养、引进、激励政策", ["建立牡丹专家库"]⟩
theorem rule_9b63ffe859fa_41 (x : Record) :
    review check_9b63ffe859fa_41 x = .missing ↔ gap check_9b63ffe859fa_41 x :=
  missing_iff check_9b63ffe859fa_41 x
example : tests check_9b63ffe859fa_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十五条（节选）　市、县区人民政府应当建立濒临消失的非物质文化遗产代表性项目名录，加强对濒临消失的非物质文化遗产代表性项目的重点保护。
并列两项任务
-/
def check_051a3892848a_15 : Rule := ⟨"市、县区人民政府", "建立濒临消失的非物质文化遗产代表性项目名录", "加强对濒临消失的非物质文化遗产代表性项目的重点保护", []⟩
theorem rule_051a3892848a_15 (x : Record) :
    review check_051a3892848a_15 x = .missing ↔ gap check_051a3892848a_15 x :=
  missing_iff check_051a3892848a_15 x
example : tests check_051a3892848a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第七条（节选）　市、县区人民政府及其城市管理等有关部门应当加强餐厨废弃物管理法规以及相关知识的宣传教育，引导社会公众自觉遵法守法，发挥社会和舆论的监督作用。
并列三项任务
-/
def check_e7f621587c86_7 : Rule := ⟨"市、县区人民政府及其城市管理等有关部门", "加强餐厨废弃物管理法规以及相关知识的宣传教育", "引导社会公众自觉遵法守法", ["发挥社会和舆论的监督作用"]⟩
theorem rule_e7f621587c86_7 (x : Record) :
    review check_e7f621587c86_7 x = .missing ↔ gap check_e7f621587c86_7 x :=
  missing_iff check_e7f621587c86_7 x
example : tests check_e7f621587c86_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第十八条（节选）　市、县区人民政府应当建立餐厨废弃物监督管理工作协调联动机制，组织有关部门开展联合执法，依法查处餐厨废弃物产生、收集运输和处置中的违法行为。
并列三项任务
-/
def check_e7f621587c86_18 : Rule := ⟨"市、县区人民政府", "建立餐厨废弃物监督管理工作协调联动机制", "组织有关部门开展联合执法", ["依法查处餐厨废弃物产生、收集运输和处置中的违法行为"]⟩
theorem rule_e7f621587c86_18 (x : Record) :
    review check_e7f621587c86_18 x = .missing ↔ gap check_e7f621587c86_18 x :=
  missing_iff check_e7f621587c86_18 x
example : tests check_e7f621587c86_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十三条（节选）　市、县（区）人民政府应当推进节水型城市建设，改造提升城镇供水体系和供水管网，完善农村集中供水和节水配套设施建设，推广普及节水型用水器具，引导城乡居民形成节水型生活方式。
并列五项任务
-/
def check_dcde4a77fc55_13 : Rule := ⟨"市、县（区）人民政府", "推进节水型城市建设", "改造提升城镇供水体系和供水管网", ["完善农村集中供水和节水配套设施建设", "推广普及节水型用水器具", "引导城乡居民形成节水型生活方式"]⟩
theorem rule_dcde4a77fc55_13 (x : Record) :
    review check_dcde4a77fc55_13 x = .missing ↔ gap check_dcde4a77fc55_13 x :=
  missing_iff check_dcde4a77fc55_13 x
example : tests check_dcde4a77fc55_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十七条（节选）　市、县（区）人民政府应当完善黄河水资源节约集约利用的资金投入机制，落实国家节能节水税收优惠政策，建立完善节水奖励、农业用水精准补贴、价格调节等节水激励机制，引导社会资本投入节水产业。
并列四项任务
-/
def check_dcde4a77fc55_17 : Rule := ⟨"市、县（区）人民政府", "完善黄河水资源节约集约利用的资金投入机制", "落实国家节能节水税收优惠政策", ["建立完善节水奖励、农业用水精准补贴、价格调节等节水激励机制", "引导社会资本投入节水产业"]⟩
theorem rule_dcde4a77fc55_17 (x : Record) :
    review check_dcde4a77fc55_17 x = .missing ↔ gap check_dcde4a77fc55_17 x :=
  missing_iff check_dcde4a77fc55_17 x
example : tests check_dcde4a77fc55_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
