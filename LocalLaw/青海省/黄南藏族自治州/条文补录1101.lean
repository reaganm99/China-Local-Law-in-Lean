import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第十八条（节选）　州、县（市）人民政府及其有关部门应当支持可循环、易回收、可降解替代材料及产品的引进和推广，培育有利于规范回收和循环利用、减少污染的新业态新模式。
并列两项任务
-/
def check_1eb94c265baf_18 : Rule := ⟨"州、县（市）人民政府及其有关部门", "支持可循环、易回收、可降解替代材料及产品的引进和推广", "培育有利于规范回收和循环利用、减少污染的新业态新模式", []⟩
theorem rule_1eb94c265baf_18 (x : Record) :
    review check_1eb94c265baf_18 x = .missing ↔ gap check_1eb94c265baf_18 x :=
  missing_iff check_1eb94c265baf_18 x
example : tests check_1eb94c265baf_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第十一条（节选）　州、县（市）人民政府应当建立健全城乡社区治理体制机制，推动政府治理同社会调节、居民自治良性互动，提高城乡社区治理规范化、社会化、法治化、智能化、专业化水平。
并列三项任务
-/
def check_d296dc6e4d52_11 : Rule := ⟨"州、县（市）人民政府", "建立健全城乡社区治理体制机制", "推动政府治理同社会调节、居民自治良性互动", ["提高城乡社区治理规范化、社会化、法治化、智能化、专业化水平"]⟩
theorem rule_d296dc6e4d52_11 (x : Record) :
    review check_d296dc6e4d52_11 x = .missing ↔ gap check_d296dc6e4d52_11 x :=
  missing_iff check_d296dc6e4d52_11 x
example : tests check_d296dc6e4d52_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第二十八条（节选）　州、县（市）人民政府应当编制城乡社区公共服务指导目录，做好劳动就业、社会保障、卫生健康、教育事业、社会服务、住房保障、文化体育、公共安全、公共法律服务、调解仲裁等公共服务事项。
并列两项任务
-/
def check_d296dc6e4d52_28 : Rule := ⟨"州、县（市）人民政府", "编制城乡社区公共服务指导目录", "做好劳动就业、社会保障、卫生健康、教育事业、社会服务、住房保障、文化体育、公共安全、公共法律服务、调解仲裁等公共服务事项", []⟩
theorem rule_d296dc6e4d52_28 (x : Record) :
    review check_d296dc6e4d52_28 x = .missing ↔ gap check_d296dc6e4d52_28 x :=
  missing_iff check_d296dc6e4d52_28 x
example : tests check_d296dc6e4d52_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第二十九条（节选）　州、县（市）人民政府应当建立公共服务提升机制，促进治理与服务融合，落实党和国家各项惠民富民安民政策。
并列三项任务
-/
def check_d296dc6e4d52_29 : Rule := ⟨"州、县（市）人民政府", "建立公共服务提升机制", "促进治理与服务融合", ["落实党和国家各项惠民富民安民政策"]⟩
theorem rule_d296dc6e4d52_29 (x : Record) :
    review check_d296dc6e4d52_29 x = .missing ↔ gap check_d296dc6e4d52_29 x :=
  missing_iff check_d296dc6e4d52_29 x
example : tests check_d296dc6e4d52_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第三十九条（节选）　州、县（市）人民政府应当加大城乡社区基础设施建设投资，推进城乡社区办公用房、活动场所以及文化、教育、科技、体育、卫生、环境、交通、邮政、通信、法律、安全等公共服务设施建设，提供运行中的维护维修费用，保障设施正常使用。
并列四项任务
-/
def check_d296dc6e4d52_39 : Rule := ⟨"州、县（市）人民政府", "加大城乡社区基础设施建设投资", "推进城乡社区办公用房、活动场所以及文化、教育、科技、体育、卫生、环境、交通、邮政、通信、法律、安全等公共服务设施建设", ["提供运行中的维护维修费用", "保障设施正常使用"]⟩
theorem rule_d296dc6e4d52_39 (x : Record) :
    review check_d296dc6e4d52_39 x = .missing ↔ gap check_d296dc6e4d52_39 x :=
  missing_iff check_d296dc6e4d52_39 x
example : tests check_d296dc6e4d52_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十五条（节选）　州、县（市）人民政府应当加强对城乡社区治理工作的管理和工作成效评估，完善考核评价体系和激励办法。
并列两项任务
-/
def check_d296dc6e4d52_45 : Rule := ⟨"州、县（市）人民政府", "加强对城乡社区治理工作的管理和工作成效评估", "完善考核评价体系和激励办法", []⟩
theorem rule_d296dc6e4d52_45 (x : Record) :
    review check_d296dc6e4d52_45 x = .missing ↔ gap check_d296dc6e4d52_45 x :=
  missing_iff check_d296dc6e4d52_45 x
example : tests check_d296dc6e4d52_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
