import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第四十四条（节选）　无线电管理部门应当加强铁路沿线无线电电磁环境和无线电台（站）信号监测，加强对铁路机车专用无线电导航、遇险救助和安全通信等涉及人身安全的无线电频率的特别保护，保障铁路运营指挥调度系统的正常使用。
并列三项任务
-/
def check_3dd2126df802_44 : Rule := ⟨"无线电管理部门", "加强铁路沿线无线电电磁环境和无线电台（站）信号监测", "加强对铁路机车专用无线电导航、遇险救助和安全通信等涉及人身安全的无线电频率的特别保护", ["保障铁路运营指挥调度系统的正常使用"]⟩
theorem rule_3dd2126df802_44 (x : Record) :
    review check_3dd2126df802_44 x = .missing ↔ gap check_3dd2126df802_44 x :=
  missing_iff check_3dd2126df802_44 x
example : tests check_3dd2126df802_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第九条（节选）　人民检察院应当依法履行刑事、民事、行政和公益诉讼等检察职能，监督纠正诉讼活动中的违法问题，加强与人民调解、行政调解衔接联动，促进刑事和解和民事纠纷、行政争议实质性化解。
并列四项任务
-/
def check_bfddedf5b047_9 : Rule := ⟨"人民检察院", "依法履行刑事、民事、行政和公益诉讼等检察职能", "监督纠正诉讼活动中的违法问题", ["加强与人民调解、行政调解衔接联动", "促进刑事和解和民事纠纷、行政争议实质性化解"]⟩
theorem rule_bfddedf5b047_9 (x : Record) :
    review check_bfddedf5b047_9 x = .missing ↔ gap check_bfddedf5b047_9 x :=
  missing_iff check_bfddedf5b047_9 x
example : tests check_bfddedf5b047_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第十条（节选）　企业事业单位、社会组织和其他组织应当履行相应的矛盾纠纷预防化解责任，积极参与矛盾纠纷预防化解。
并列两项任务
-/
def check_bfddedf5b047_10 : Rule := ⟨"企业事业单位、社会组织和其他组织", "履行相应的矛盾纠纷预防化解责任", "积极参与矛盾纠纷预防化解", []⟩
theorem rule_bfddedf5b047_10 (x : Record) :
    review check_bfddedf5b047_10 x = .missing ↔ gap check_bfddedf5b047_10 x :=
  missing_iff check_bfddedf5b047_10 x
example : tests check_bfddedf5b047_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十六条（节选）　社会工作服务机构应当加强专业能力建设，开展专业服务，提高服务质量。
并列三项任务
-/
def check_e484e80ff537_46 : Rule := ⟨"社会工作服务机构", "加强专业能力建设", "开展专业服务", ["提高服务质量"]⟩
theorem rule_e484e80ff537_46 (x : Record) :
    review check_e484e80ff537_46 x = .missing ↔ gap check_e484e80ff537_46 x :=
  missing_iff check_e484e80ff537_46 x
example : tests check_e484e80ff537_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第十二条（节选）　县级以上地方人民政府及其有关部门应当优化食品产业布局，推动食品安全技术改造升级；
并列两项任务
-/
def check_62d68ff1a1b0_12 : Rule := ⟨"县级以上地方人民政府及其有关部门", "优化食品产业布局", "推动食品安全技术改造升级", []⟩
theorem rule_62d68ff1a1b0_12 (x : Record) :
    review check_62d68ff1a1b0_12 x = .missing ↔ gap check_62d68ff1a1b0_12 x :=
  missing_iff check_62d68ff1a1b0_12 x
example : tests check_62d68ff1a1b0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第三十一条（节选）　大型、中型食品生产企业和重点食品生产企业应当实施危害分析与关键控制点体系，提高食品安全管理水平。
并列两项任务
-/
def check_62d68ff1a1b0_31 : Rule := ⟨"大型、中型食品生产企业和重点食品生产企业", "实施危害分析与关键控制点体系", "提高食品安全管理水平", []⟩
theorem rule_62d68ff1a1b0_31 (x : Record) :
    review check_62d68ff1a1b0_31 x = .missing ↔ gap check_62d68ff1a1b0_31 x :=
  missing_iff check_62d68ff1a1b0_31 x
example : tests check_62d68ff1a1b0_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第四条（节选）　县级以上地方人民政府应当加强对高速公路灭火与应急救援工作的领导，建立应急反应和处置机制，健全相关部门和单位协同联动、信息共享机制，支持高速公路消防救援队（站）建设；
并列四项任务
-/
def check_aef4f1b806b2_4 : Rule := ⟨"县级以上地方人民政府", "加强对高速公路灭火与应急救援工作的领导", "建立应急反应和处置机制", ["健全相关部门和单位协同联动、信息共享机制", "支持高速公路消防救援队（站）建设"]⟩
theorem rule_aef4f1b806b2_4 (x : Record) :
    review check_aef4f1b806b2_4 x = .missing ↔ gap check_aef4f1b806b2_4 x :=
  missing_iff check_aef4f1b806b2_4 x
example : tests check_aef4f1b806b2_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第五十四条（节选）　示范区内人民法院应当深化知识产权审判改革，提高知识产权审判质量和效率，加强知识产权司法保护。
并列三项任务
-/
def check_b469cd6bb122_54 : Rule := ⟨"示范区内人民法院", "深化知识产权审判改革", "提高知识产权审判质量和效率", ["加强知识产权司法保护"]⟩
theorem rule_b469cd6bb122_54 (x : Record) :
    review check_b469cd6bb122_54 x = .missing ↔ gap check_b469cd6bb122_54 x :=
  missing_iff check_b469cd6bb122_54 x
example : tests check_b469cd6bb122_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
