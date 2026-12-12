import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第十条（节选）　市、县（市、区）人民政府及有关部门应当加强校园餐智慧监管平台建设，推动教育、市场监管、卫生健康、农业农村等信息资源跨区域、跨部门互通共享。
并列两项任务
-/
def check_c987b08b0e09_10 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强校园餐智慧监管平台建设", "推动教育、市场监管、卫生健康、农业农村等信息资源跨区域、跨部门互通共享", []⟩
theorem rule_c987b08b0e09_10 (x : Record) :
    review check_c987b08b0e09_10 x = .missing ↔ gap check_c987b08b0e09_10 x :=
  missing_iff check_c987b08b0e09_10 x
example : tests check_c987b08b0e09_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第十一条（节选）　市、县(市、区)人民政府应当加强对历史建筑和历史文化街区保护的宣传教育，普及保护知识，提高全市人民的保护意识。
并列三项任务
-/
def check_082a4fa46c50_11 : Rule := ⟨"市、县(市、区)人民政府", "加强对历史建筑和历史文化街区保护的宣传教育", "普及保护知识", ["提高全市人民的保护意识"]⟩
theorem rule_082a4fa46c50_11 (x : Record) :
    review check_082a4fa46c50_11 x = .missing ↔ gap check_082a4fa46c50_11 x :=
  missing_iff check_082a4fa46c50_11 x
example : tests check_082a4fa46c50_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第十六条（节选）　韶山市公安、应急等管理部门应当建立健全安全保障制度和信息管控平台，制定突发事件应急预案，加强安全管理，保障游客和村（居）民的人身、财产安全。
并列四项任务
-/
def check_56c02e8356cb_16 : Rule := ⟨"韶山市公安、应急等管理部门", "建立健全安全保障制度和信息管控平台", "制定突发事件应急预案", ["加强安全管理", "保障游客和村（居）民的人身、财产安全"]⟩
theorem rule_56c02e8356cb_16 (x : Record) :
    review check_56c02e8356cb_16 x = .missing ↔ gap check_56c02e8356cb_16 x :=
  missing_iff check_56c02e8356cb_16 x
example : tests check_56c02e8356cb_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第九条（节选）　相关主管部门应当加强对本行业社会风险隐患的排查并及时向本级人民政府报告，加强对相关企事业单位、社会组织的监督、指导。
并列两项任务
-/
def check_12f1d109c61f_9 : Rule := ⟨"相关主管部门", "加强对本行业社会风险隐患的排查并及时向本级人民政府报告", "加强对相关企事业单位、社会组织的监督、指导", []⟩
theorem rule_12f1d109c61f_9 (x : Record) :
    review check_12f1d109c61f_9 x = .missing ↔ gap check_12f1d109c61f_9 x :=
  missing_iff check_12f1d109c61f_9 x
example : tests check_12f1d109c61f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立健全防范、打击治理电信网络诈骗协调工作机制，统筹推进本行政区域内防范、打击治理电信网络诈骗工作。
并列两项任务
-/
def check_12f1d109c61f_23 : Rule := ⟨"市、县（市、区）人民政府", "建立健全防范、打击治理电信网络诈骗协调工作机制", "统筹推进本行政区域内防范、打击治理电信网络诈骗工作", []⟩
theorem rule_12f1d109c61f_23 (x : Record) :
    review check_12f1d109c61f_23 x = .missing ↔ gap check_12f1d109c61f_23 x :=
  missing_iff check_12f1d109c61f_23 x
example : tests check_12f1d109c61f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立健全防范和处置非法集资工作机制，统筹本行政区域内防范和处置非法集资工作。
并列两项任务
-/
def check_12f1d109c61f_24 : Rule := ⟨"市、县（市、区）人民政府", "建立健全防范和处置非法集资工作机制", "统筹本行政区域内防范和处置非法集资工作", []⟩
theorem rule_12f1d109c61f_24 (x : Record) :
    review check_12f1d109c61f_24 x = .missing ↔ gap check_12f1d109c61f_24 x :=
  missing_iff check_12f1d109c61f_24 x
example : tests check_12f1d109c61f_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第五条（节选）　司法机关、行政执法部门应当制定文明司（执）法规范，加强司（执）法人员培训和管理，提升司（执）法人员能力和水平。
并列三项任务
-/
def check_d06fbeb054ee_5 : Rule := ⟨"司法机关、行政执法部门", "制定文明司（执）法规范", "加强司（执）法人员培训和管理", ["提升司（执）法人员能力和水平"]⟩
theorem rule_d06fbeb054ee_5 (x : Record) :
    review check_d06fbeb054ee_5 x = .missing ↔ gap check_d06fbeb054ee_5 x :=
  missing_iff check_d06fbeb054ee_5 x
example : tests check_d06fbeb054ee_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十四条（节选）　市、县（市、区）人民政府和有关部门、单位应当加强公共图书馆、公共阅报栏（屏）、体育场馆、群众文艺、健身活动场所等公共文化体育设施建设，建立健全管理服务制度，提供便捷服务，推动全民阅读、全民健身文明习惯和美育的养成。
并列四项任务
-/
def check_d06fbeb054ee_24 : Rule := ⟨"市、县（市、区）人民政府和有关部门、单位", "加强公共图书馆、公共阅报栏（屏）、体育场馆、群众文艺、健身活动场所等公共文化体育设施建设", "建立健全管理服务制度", ["提供便捷服务", "推动全民阅读、全民健身文明习惯和美育的养成"]⟩
theorem rule_d06fbeb054ee_24 (x : Record) :
    review check_d06fbeb054ee_24 x = .missing ↔ gap check_d06fbeb054ee_24 x :=
  missing_iff check_d06fbeb054ee_24 x
example : tests check_d06fbeb054ee_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
原文节选
第十四条（节选）　机关、团体、企业事业单位和其他组织应当加强对本单位人员的宣传教育和管理，引导其依法、文明、安全燃放烟花爆竹。
并列两项任务
-/
def check_cd34bf5e2784_14 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "加强对本单位人员的宣传教育和管理", "引导其依法、文明、安全燃放烟花爆竹", []⟩
theorem rule_cd34bf5e2784_14 (x : Record) :
    review check_cd34bf5e2784_14 x = .missing ↔ gap check_cd34bf5e2784_14 x :=
  missing_iff check_cd34bf5e2784_14 x
example : tests check_cd34bf5e2784_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文节选
第十七条（节选）　特种设备安全监督管理部门应当推进电梯应急救援机制和能力建设，加强救援信息共享和专业技能培训，推动特种设备行业协会等组织提高社会互助救援能力。
并列三项任务
-/
def check_8e4e9413bee0_17 : Rule := ⟨"特种设备安全监督管理部门", "推进电梯应急救援机制和能力建设", "加强救援信息共享和专业技能培训", ["推动特种设备行业协会等组织提高社会互助救援能力"]⟩
theorem rule_8e4e9413bee0_17 (x : Record) :
    review check_8e4e9413bee0_17 x = .missing ↔ gap check_8e4e9413bee0_17 x :=
  missing_iff check_8e4e9413bee0_17 x
example : tests check_8e4e9413bee0_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第九条（节选）　市、受益县（市、区）人民政府应当充分发挥韶山灌区教育基地的作用，加强韶灌精神和韶山灌区工程保护的宣传教育。
并列两项任务
-/
def check_21aae30947d7_9 : Rule := ⟨"市、受益县（市、区）人民政府", "充分发挥韶山灌区教育基地的作用", "加强韶灌精神和韶山灌区工程保护的宣传教育", []⟩
theorem rule_21aae30947d7_9 (x : Record) :
    review check_21aae30947d7_9 x = .missing ↔ gap check_21aae30947d7_9 x :=
  missing_iff check_21aae30947d7_9 x
example : tests check_21aae30947d7_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
