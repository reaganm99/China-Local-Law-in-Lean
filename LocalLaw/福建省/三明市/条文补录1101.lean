import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第六条（节选）　市、三元区人民政府应当建立山体保护联席会议制度，组织研究并协调解决山体保护工作中的重大事项。
并列两项任务
-/
def check_ff7e433215ed_6 : Rule := ⟨"市、三元区人民政府", "建立山体保护联席会议制度", "组织研究并协调解决山体保护工作中的重大事项", []⟩
theorem rule_ff7e433215ed_6 (x : Record) :
    review check_ff7e433215ed_6 x = .missing ↔ gap check_ff7e433215ed_6 x :=
  missing_iff check_ff7e433215ed_6 x
example : tests check_ff7e433215ed_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第二十四条（节选）　教育主管部门和学校、幼儿园等教育机构应当推进校园文明建设，开展公共文明行为教育和实践活动，引导学生养成文明行为习惯。
并列三项任务
-/
def check_1ad5a704dfeb_24 : Rule := ⟨"教育主管部门和学校、幼儿园等教育机构", "推进校园文明建设", "开展公共文明行为教育和实践活动", ["引导学生养成文明行为习惯"]⟩
theorem rule_1ad5a704dfeb_24 (x : Record) :
    review check_1ad5a704dfeb_24 x = .missing ↔ gap check_1ad5a704dfeb_24 x :=
  missing_iff check_1ad5a704dfeb_24 x
example : tests check_1ad5a704dfeb_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第四条（节选）　市、县（市、区）人民政府及其有关部门应当依法履行农村消防工作职责，做好农村消防工作。
并列两项任务
-/
def check_5ce5789478fa_4 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "依法履行农村消防工作职责", "做好农村消防工作", []⟩
theorem rule_5ce5789478fa_4 (x : Record) :
    review check_5ce5789478fa_4 x = .missing ↔ gap check_5ce5789478fa_4 x :=
  missing_iff check_5ce5789478fa_4 x
example : tests check_5ce5789478fa_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第七条（节选）　城市管理行政执法部门应当建立完善行政执法责任制，制定行政裁量权基准等制度，规范执法行为；
并列三项任务
-/
def check_54cd20e80166_7 : Rule := ⟨"城市管理行政执法部门", "建立完善行政执法责任制", "制定行政裁量权基准等制度", ["规范执法行为"]⟩
theorem rule_54cd20e80166_7 (x : Record) :
    review check_54cd20e80166_7 x = .missing ↔ gap check_54cd20e80166_7 x :=
  missing_iff check_54cd20e80166_7 x
example : tests check_54cd20e80166_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第九条（节选）　市容和环境卫生行政主管部门、城市管理行政执法部门、文化和旅游、卫生健康等部门应当加强市容和环境卫生科学知识的宣传教育，倡导文明行为规范，提高公民自觉维护市容和环境卫生的意识。
并列三项任务
-/
def check_54cd20e80166_9 : Rule := ⟨"市容和环境卫生行政主管部门、城市管理行政执法部门、文化和旅游、卫生健康等部门", "加强市容和环境卫生科学知识的宣传教育", "倡导文明行为规范", ["提高公民自觉维护市容和环境卫生的意识"]⟩
theorem rule_54cd20e80166_9 (x : Record) :
    review check_54cd20e80166_9 x = .missing ↔ gap check_54cd20e80166_9 x :=
  missing_iff check_54cd20e80166_9 x
example : tests check_54cd20e80166_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第四十条（节选）　市、县（市、区）市容和环境卫生行政主管部门应当制定环境卫生作业规范，组织环境卫生作业人员培训；
并列两项任务
-/
def check_54cd20e80166_40 : Rule := ⟨"市、县（市、区）市容和环境卫生行政主管部门", "制定环境卫生作业规范", "组织环境卫生作业人员培训", []⟩
theorem rule_54cd20e80166_40 (x : Record) :
    review check_54cd20e80166_40 x = .missing ↔ gap check_54cd20e80166_40 x :=
  missing_iff check_54cd20e80166_40 x
example : tests check_54cd20e80166_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当划定城市扬尘污染控制区，明确控制目标和控制措施，并加强对城市建成区等人口密集区域的扬尘污染防治管理。
并列三项任务
-/
def check_51ba0741494a_21 : Rule := ⟨"市、县（市、区）人民政府", "划定城市扬尘污染控制区", "明确控制目标和控制措施", ["并加强对城市建成区等人口密集区域的扬尘污染防治管理"]⟩
theorem rule_51ba0741494a_21 (x : Record) :
    review check_51ba0741494a_21 x = .missing ↔ gap check_51ba0741494a_21 x :=
  missing_iff check_51ba0741494a_21 x
example : tests check_51ba0741494a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文节选
第十条（节选）　保险监督管理机构应当加强对种子生产承保保险机构的监督指导，督促种子生产承保保险机构及时勘验定损理赔。
并列两项任务
-/
def check_a9d9939181bd_10 : Rule := ⟨"保险监督管理机构", "加强对种子生产承保保险机构的监督指导", "督促种子生产承保保险机构及时勘验定损理赔", []⟩
theorem rule_a9d9939181bd_10 (x : Record) :
    review check_a9d9939181bd_10 x = .missing ↔ gap check_a9d9939181bd_10 x :=
  missing_iff check_a9d9939181bd_10 x
example : tests check_a9d9939181bd_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文节选
第十二条（节选）　县（市、区）人民政府应当建立健全种子生产纠纷预防调处和多元化化解机制，推进行政调解与人民调解、司法调解有效衔接。
并列两项任务
-/
def check_a9d9939181bd_12 : Rule := ⟨"县（市、区）人民政府", "建立健全种子生产纠纷预防调处和多元化化解机制", "推进行政调解与人民调解、司法调解有效衔接", []⟩
theorem rule_a9d9939181bd_12 (x : Record) :
    review check_a9d9939181bd_12 x = .missing ↔ gap check_a9d9939181bd_12 x :=
  missing_iff check_a9d9939181bd_12 x
example : tests check_a9d9939181bd_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第十九条（节选）　县住房和城乡建设主管部门应当组织水利、城市管理和生态环境等相关主管部门实施历史城区内河道、沟渠水环境综合治理，实行河道、沟渠清淤、生态修复以及活水循环工程，改善水质。
并列三项任务
-/
def check_f75aaeb10db0_19 : Rule := ⟨"县住房和城乡建设主管部门", "组织水利、城市管理和生态环境等相关主管部门实施历史城区内河道、沟渠水环境综合治理", "实行河道、沟渠清淤、生态修复以及活水循环工程", ["改善水质"]⟩
theorem rule_f75aaeb10db0_19 (x : Record) :
    review check_f75aaeb10db0_19 x = .missing ↔ gap check_f75aaeb10db0_19 x :=
  missing_iff check_f75aaeb10db0_19 x
example : tests check_f75aaeb10db0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
