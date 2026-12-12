import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第七条（节选）　业主委员会和物业服务人应当协助有关管理部门做好养犬管理工作，开展依法养犬、文明养犬宣传，引导、督促养犬人文明规范养犬，及时制止违法违规养犬行为。
并列四项任务
-/
def check_6274aa828133_7 : Rule := ⟨"业主委员会和物业服务人", "协助有关管理部门做好养犬管理工作", "开展依法养犬、文明养犬宣传", ["引导、督促养犬人文明规范养犬", "及时制止违法违规养犬行为"]⟩
theorem rule_6274aa828133_7 (x : Record) :
    review check_6274aa828133_7 x = .missing ↔ gap check_6274aa828133_7 x :=
  missing_iff check_6274aa828133_7 x
example : tests check_6274aa828133_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第三十八条（节选）　市、市辖区人民政府及其有关部门应当开展城区滨江风貌保护宣传和教育工作，鼓励社会力量通过志愿服务、技术支持、公益宣传等方式参与城区滨江风貌保护工作。
并列两项任务
-/
def check_6fdaed2cfb66_38 : Rule := ⟨"市、市辖区人民政府及其有关部门", "开展城区滨江风貌保护宣传和教育工作", "鼓励社会力量通过志愿服务、技术支持、公益宣传等方式参与城区滨江风貌保护工作", []⟩
theorem rule_6fdaed2cfb66_38 (x : Record) :
    review check_6fdaed2cfb66_38 x = .missing ↔ gap check_6fdaed2cfb66_38 x :=
  missing_iff check_6fdaed2cfb66_38 x
example : tests check_6fdaed2cfb66_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第三十八条（节选）　餐饮服务企业应当配备公筷公勺，引导消费者文明健康就餐。
并列两项任务
-/
def check_ac409b269bea_38 : Rule := ⟨"餐饮服务企业", "配备公筷公勺", "引导消费者文明健康就餐", []⟩
theorem rule_ac409b269bea_38 (x : Record) :
    review check_ac409b269bea_38 x = .missing ↔ gap check_ac409b269bea_38 x :=
  missing_iff check_ac409b269bea_38 x
example : tests check_ac409b269bea_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第三十八条（节选）　县级以上人民政府应当加大财政投入，统筹相关资金用于沮漳河流域保护；
并列两项任务
-/
def check_5322ac292f95_38 : Rule := ⟨"县级以上人民政府", "加大财政投入", "统筹相关资金用于沮漳河流域保护", []⟩
theorem rule_5322ac292f95_38 (x : Record) :
    review check_5322ac292f95_38 x = .missing ↔ gap check_5322ac292f95_38 x :=
  missing_iff check_5322ac292f95_38 x
example : tests check_5322ac292f95_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第三十九条（节选）　县级以上人民政府应当组织生态环境、水行政等主管部门，定期开展沮漳河流域水环境风险调查评估和安全隐患排查；
并列两项任务
-/
def check_5322ac292f95_39 : Rule := ⟨"县级以上人民政府", "组织生态环境、水行政等主管部门", "定期开展沮漳河流域水环境风险调查评估和安全隐患排查", []⟩
theorem rule_5322ac292f95_39 (x : Record) :
    review check_5322ac292f95_39 x = .missing ↔ gap check_5322ac292f95_39 x :=
  missing_iff check_5322ac292f95_39 x
example : tests check_5322ac292f95_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
