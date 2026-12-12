import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强市容和环境卫生信息化建设，整合公安、住建、市场监督管理等部门视频资源，提高城市管理和服务的数字化水平。
并列三项任务
-/
def check_b059d200837b_3 : Rule := ⟨"市、县（市、区）人民政府", "加强市容和环境卫生信息化建设", "整合公安、住建、市场监督管理等部门视频资源", ["提高城市管理和服务的数字化水平"]⟩
theorem rule_b059d200837b_3 (x : Record) :
    review check_b059d200837b_3 x = .missing ↔ gap check_b059d200837b_3 x :=
  missing_iff check_b059d200837b_3 x
example : tests check_b059d200837b_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第十二条（节选）　瓷业文化遗产保护管理机构应当组织开展相关非物质文化遗产的普查、建档、研究工作，推动相关制瓷技艺传统、民俗文化传统等的保护。
并列两项任务
-/
def check_aead137d30ba_12 : Rule := ⟨"瓷业文化遗产保护管理机构", "组织开展相关非物质文化遗产的普查、建档、研究工作", "推动相关制瓷技艺传统、民俗文化传统等的保护", []⟩
theorem rule_aead137d30ba_12 (x : Record) :
    review check_aead137d30ba_12 x = .missing ↔ gap check_aead137d30ba_12 x :=
  missing_iff check_aead137d30ba_12 x
example : tests check_aead137d30ba_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强对瓷业文化遗产相关名称、标识和文化品牌的建设、宣传，推动商标、域名注册和相关知识产权保护，拓展对外交流平台，扩大瓷业文化遗产国际影响力。
并列四项任务
-/
def check_aead137d30ba_18 : Rule := ⟨"市、县（市、区）人民政府", "加强对瓷业文化遗产相关名称、标识和文化品牌的建设、宣传", "推动商标、域名注册和相关知识产权保护", ["拓展对外交流平台", "扩大瓷业文化遗产国际影响力"]⟩
theorem rule_aead137d30ba_18 (x : Record) :
    review check_aead137d30ba_18 x = .missing ↔ gap check_aead137d30ba_18 x :=
  missing_iff check_aead137d30ba_18 x
example : tests check_aead137d30ba_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第十九条（节选）　瓷业文化遗产保护管理机构应当加强对讲解员、志愿者、导游的培训，提供规范的讲解文本和外语导览服务。
并列两项任务
-/
def check_aead137d30ba_19 : Rule := ⟨"瓷业文化遗产保护管理机构", "加强对讲解员、志愿者、导游的培训", "提供规范的讲解文本和外语导览服务", []⟩
theorem rule_aead137d30ba_19 (x : Record) :
    review check_aead137d30ba_19 x = .missing ↔ gap check_aead137d30ba_19 x :=
  missing_iff check_aead137d30ba_19 x
example : tests check_aead137d30ba_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加强智能停车场建设，创新运用信息技术手段，加强对停车场的智能化管理。
并列三项任务
-/
def check_25e421d70eb8_11 : Rule := ⟨"市、县（市、区）人民政府", "加强智能停车场建设", "创新运用信息技术手段", ["加强对停车场的智能化管理"]⟩
theorem rule_25e421d70eb8_11 (x : Record) :
    review check_25e421d70eb8_11 x = .missing ↔ gap check_25e421d70eb8_11 x :=
  missing_iff check_25e421d70eb8_11 x
example : tests check_25e421d70eb8_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第二十五条（节选）　市、县（市、区）人民政府和高新技术产业开发区管理委员会、昌南新区管理委员会应当组织有关部门制定道路交通事故应急救援预案，配备应急救援人员、车辆和必要的器材、设备，并定期组织演练。
并列三项任务
-/
def check_25e421d70eb8_25 : Rule := ⟨"市、县（市、区）人民政府和高新技术产业开发区管理委员会、昌南新区管理委员会", "组织有关部门制定道路交通事故应急救援预案", "配备应急救援人员、车辆和必要的器材、设备", ["并定期组织演练"]⟩
theorem rule_25e421d70eb8_25 (x : Record) :
    review check_25e421d70eb8_25 x = .missing ↔ gap check_25e421d70eb8_25 x :=
  missing_iff check_25e421d70eb8_25 x
example : tests check_25e421d70eb8_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当制定政策、采取措施，推动陶瓷文化传承、创新和发展。
并列两项任务
-/
def check_1b8a3df69929_25 : Rule := ⟨"市、县（市、区）人民政府", "制定政策、采取措施", "推动陶瓷文化传承、创新和发展", []⟩
theorem rule_1b8a3df69929_25 (x : Record) :
    review check_1b8a3df69929_25 x = .missing ↔ gap check_1b8a3df69929_25 x :=
  missing_iff check_1b8a3df69929_25 x
example : tests check_1b8a3df69929_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强陶瓷博物馆的建设与管理，开展智慧陶瓷博物馆建设和博物馆馆藏文物数字化应用，推动陶瓷博物馆发展升级。
并列三项任务
-/
def check_1b8a3df69929_29 : Rule := ⟨"市、县（市、区）人民政府", "加强陶瓷博物馆的建设与管理", "开展智慧陶瓷博物馆建设和博物馆馆藏文物数字化应用", ["推动陶瓷博物馆发展升级"]⟩
theorem rule_1b8a3df69929_29 (x : Record) :
    review check_1b8a3df69929_29 x = .missing ↔ gap check_1b8a3df69929_29 x :=
  missing_iff check_1b8a3df69929_29 x
example : tests check_1b8a3df69929_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十四条（节选）　市、县（市、区）人民政府文化旅游主管部门、陶瓷文化研究机构应当组织开展陶瓷文化研究，收集整理陶瓷文化资料,编辑出版陶瓷文化成果专著。
并列两项任务
-/
def check_1b8a3df69929_34 : Rule := ⟨"市、县（市、区）人民政府文化旅游主管部门、陶瓷文化研究机构", "组织开展陶瓷文化研究", "收集整理陶瓷文化资料,编辑出版陶瓷文化成果专著", []⟩
theorem rule_1b8a3df69929_34 (x : Record) :
    review check_1b8a3df69929_34 x = .missing ↔ gap check_1b8a3df69929_34 x :=
  missing_iff check_1b8a3df69929_34 x
example : tests check_1b8a3df69929_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当鼓励和支持陶瓷文创产品研发和创意设计，加强设计人才和陶瓷企业的产学研联合，推动陶瓷设计及创意产业集聚。
并列三项任务
-/
def check_1b8a3df69929_38 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持陶瓷文创产品研发和创意设计", "加强设计人才和陶瓷企业的产学研联合", ["推动陶瓷设计及创意产业集聚"]⟩
theorem rule_1b8a3df69929_38 (x : Record) :
    review check_1b8a3df69929_38 x = .missing ↔ gap check_1b8a3df69929_38 x :=
  missing_iff check_1b8a3df69929_38 x
example : tests check_1b8a3df69929_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当开展陶瓷产品质量认证，加强陶瓷产品质量监管，实施陶瓷产品质量全程追溯制度。
并列三项任务
-/
def check_1b8a3df69929_39 : Rule := ⟨"市、县（市、区）人民政府", "开展陶瓷产品质量认证", "加强陶瓷产品质量监管", ["实施陶瓷产品质量全程追溯制度"]⟩
theorem rule_1b8a3df69929_39 (x : Record) :
    review check_1b8a3df69929_39 x = .missing ↔ gap check_1b8a3df69929_39 x :=
  missing_iff check_1b8a3df69929_39 x
example : tests check_1b8a3df69929_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当加强陶瓷知识产权保护，构建陶瓷知识产权服务体系。
并列两项任务
-/
def check_1b8a3df69929_41 : Rule := ⟨"市、县（市、区）人民政府", "加强陶瓷知识产权保护", "构建陶瓷知识产权服务体系", []⟩
theorem rule_1b8a3df69929_41 (x : Record) :
    review check_1b8a3df69929_41 x = .missing ↔ gap check_1b8a3df69929_41 x :=
  missing_iff check_1b8a3df69929_41 x
example : tests check_1b8a3df69929_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
