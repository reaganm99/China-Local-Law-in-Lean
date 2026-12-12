import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对城市市容和环境卫生工作的领导，建立以公共财政为基础的多元化投入保障机制。
并列两项任务
-/
def check_4ca2e7861668_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对城市市容和环境卫生工作的领导", "建立以公共财政为基础的多元化投入保障机制", []⟩
theorem rule_4ca2e7861668_3 (x : Record) :
    review check_4ca2e7861668_3 x = .missing ↔ gap check_4ca2e7861668_3 x :=
  missing_iff check_4ca2e7861668_3 x
example : tests check_4ca2e7861668_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第十二条（节选）　市、县（市、区）人民政府应当落实煤改电、煤改气等政策措施，推广使用电能、天然气、液化石油气、工业余热、太阳能、生物质能等清洁能源和可再生能源，构建清洁低碳、安全高效的能源体系。
并列三项任务
-/
def check_a29ee4c416a5_12 : Rule := ⟨"市、县（市、区）人民政府", "落实煤改电、煤改气等政策措施", "推广使用电能、天然气、液化石油气、工业余热、太阳能、生物质能等清洁能源和可再生能源", ["构建清洁低碳、安全高效的能源体系"]⟩
theorem rule_a29ee4c416a5_12 (x : Record) :
    review check_a29ee4c416a5_12 x = .missing ↔ gap check_a29ee4c416a5_12 x :=
  missing_iff check_a29ee4c416a5_12 x
example : tests check_a29ee4c416a5_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第十三条（节选）　市、县（市、区）人民政府应当推广节能环保型和新能源机动车，加快充电站（桩）、加气站等基础设施规划建设，鼓励和支持公交、出租、市容环境卫生、邮政、物流配送等用车和公务用车使用节能环保型和新能源机动车。
并列三项任务
-/
def check_a29ee4c416a5_13 : Rule := ⟨"市、县（市、区）人民政府", "推广节能环保型和新能源机动车", "加快充电站（桩）、加气站等基础设施规划建设", ["鼓励和支持公交、出租、市容环境卫生、邮政、物流配送等用车和公务用车使用节能环保型和新能源机动车"]⟩
theorem rule_a29ee4c416a5_13 (x : Record) :
    review check_a29ee4c416a5_13 x = .missing ↔ gap check_a29ee4c416a5_13 x :=
  missing_iff check_a29ee4c416a5_13 x
example : tests check_a29ee4c416a5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第五条（节选）　市、沿海县级人民政府应当建立海岸带综合管理协调机制，统筹解决海岸带保护与利用管理工作中的重大问题。
并列两项任务
-/
def check_305e53522c2a_5 : Rule := ⟨"市、沿海县级人民政府", "建立海岸带综合管理协调机制", "统筹解决海岸带保护与利用管理工作中的重大问题", []⟩
theorem rule_305e53522c2a_5 (x : Record) :
    review check_305e53522c2a_5 x = .missing ↔ gap check_305e53522c2a_5 x :=
  missing_iff check_305e53522c2a_5 x
example : tests check_305e53522c2a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第九条（节选）　市、沿海县级人民政府及其有关部门应当制定具体政策措施，发展生态、安全、高效海水养殖，支持、鼓励传统海水养殖业转型升级。
并列三项任务
-/
def check_305e53522c2a_9 : Rule := ⟨"市、沿海县级人民政府及其有关部门", "制定具体政策措施", "发展生态、安全、高效海水养殖", ["支持、鼓励传统海水养殖业转型升级"]⟩
theorem rule_305e53522c2a_9 (x : Record) :
    review check_305e53522c2a_9 x = .missing ↔ gap check_305e53522c2a_9 x :=
  missing_iff check_305e53522c2a_9 x
example : tests check_305e53522c2a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文节选
第五条（节选）　市人民政府环境卫生主管部门应当制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，公布生活垃圾分类指导目录，加强监督管理。
并列三项任务
-/
def check_ca5b42bc3595_5 : Rule := ⟨"市人民政府环境卫生主管部门", "制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范", "公布生活垃圾分类指导目录", ["加强监督管理"]⟩
theorem rule_ca5b42bc3595_5 (x : Record) :
    review check_ca5b42bc3595_5 x = .missing ↔ gap check_ca5b42bc3595_5 x :=
  missing_iff check_ca5b42bc3595_5 x
example : tests check_ca5b42bc3595_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对电动自行车管理工作的领导，建立职责明确、部门协同、各方参与的管理工作机制。
并列两项任务
-/
def check_ffa451c7b02c_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对电动自行车管理工作的领导", "建立职责明确、部门协同、各方参与的管理工作机制", []⟩
theorem rule_ffa451c7b02c_4 (x : Record) :
    review check_ffa451c7b02c_4 x = .missing ↔ gap check_ffa451c7b02c_4 x :=
  missing_iff check_ffa451c7b02c_4 x
example : tests check_ffa451c7b02c_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第三条（节选）　市、县（市、区）、乡镇人民政府应当加强对畜禽养殖污染防治工作的组织领导，统筹生态环境保护与畜禽养殖业发展需要，健全工作机制，加大资金投入，加强基础设施建设，支持和引导畜禽养殖污染防治以及畜禽养殖废弃物综合利用。
并列六项任务
-/
def check_8141e4b42705_3 : Rule := ⟨"市、县（市、区）、乡镇人民政府", "加强对畜禽养殖污染防治工作的组织领导", "统筹生态环境保护与畜禽养殖业发展需要", ["健全工作机制", "加大资金投入", "加强基础设施建设", "支持和引导畜禽养殖污染防治以及畜禽养殖废弃物综合利用"]⟩
theorem rule_8141e4b42705_3 (x : Record) :
    review check_8141e4b42705_3 x = .missing ↔ gap check_8141e4b42705_3 x :=
  missing_iff check_8141e4b42705_3 x
example : tests check_8141e4b42705_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《锦州市违法建设治理规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
原文节选
第二条（节选）　市、县（市、区）人民政府应当建立违法建设治理地域责任制、日常巡查制度和投诉举报制度，实行查处机关、街道、社区、村组、物业小区相结合的网格化监管。
并列两项任务
-/
def check_51c1307cb046_2 : Rule := ⟨"市、县（市、区）人民政府", "建立违法建设治理地域责任制、日常巡查制度和投诉举报制度", "实行查处机关、街道、社区、村组、物业小区相结合的网格化监管", []⟩
theorem rule_51c1307cb046_2 (x : Record) :
    review check_51c1307cb046_2 x = .missing ↔ gap check_51c1307cb046_2 x :=
  missing_iff check_51c1307cb046_2 x
example : tests check_51c1307cb046_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
