import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第二十一条（节选）　市、县（区）人民政府应当制定相关政策，鼓励社会组织和个人捐资助学。
并列两项任务
-/
def check_582952536ed1_21 : Rule := ⟨"市、县（区）人民政府", "制定相关政策", "鼓励社会组织和个人捐资助学", []⟩
theorem rule_582952536ed1_21 (x : Record) :
    review check_582952536ed1_21 x = .missing ↔ gap check_582952536ed1_21 x :=
  missing_iff check_582952536ed1_21 x
example : tests check_582952536ed1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第二十七条（节选）　城市绿化主管部门应当建立古树名木档案，设置保护标牌，划定保护范围，加强养护管理。
并列四项任务
-/
def check_669c880f94e6_27 : Rule := ⟨"城市绿化主管部门", "建立古树名木档案", "设置保护标牌", ["划定保护范围", "加强养护管理"]⟩
theorem rule_669c880f94e6_27 (x : Record) :
    review check_669c880f94e6_27 x = .missing ↔ gap check_669c880f94e6_27 x :=
  missing_iff check_669c880f94e6_27 x
example : tests check_669c880f94e6_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第十条（节选）　市、县（区）人民政府应当建立健全民用洁净型煤购销供应机制，保障清洁低碳能源替代未到位地区居民基本生活和取暖需要的洁净型煤供应。
并列两项任务
-/
def check_d1ab598c05ba_10 : Rule := ⟨"市、县（区）人民政府", "建立健全民用洁净型煤购销供应机制", "保障清洁低碳能源替代未到位地区居民基本生活和取暖需要的洁净型煤供应", []⟩
theorem rule_d1ab598c05ba_10 (x : Record) :
    review check_d1ab598c05ba_10 x = .missing ↔ gap check_d1ab598c05ba_10 x :=
  missing_iff check_d1ab598c05ba_10 x
example : tests check_d1ab598c05ba_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第二十八条（节选）　市、县、区人民政府应当组织开展生态环境治理和修复，强化各种生态要素协同治理，统筹水环境、水生态、水资源，促进经济社会发展与水环境水资源承载能力相协调，提高河湖生态环境承载能力和水体自然净化能力。
并列五项任务
-/
def check_dca7a61bd553_28 : Rule := ⟨"市、县、区人民政府", "组织开展生态环境治理和修复", "强化各种生态要素协同治理", ["统筹水环境、水生态、水资源", "促进经济社会发展与水环境水资源承载能力相协调", "提高河湖生态环境承载能力和水体自然净化能力"]⟩
theorem rule_dca7a61bd553_28 (x : Record) :
    review check_dca7a61bd553_28 x = .missing ↔ gap check_dca7a61bd553_28 x :=
  missing_iff check_dca7a61bd553_28 x
example : tests check_dca7a61bd553_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第三十一条（节选）　县、区人民政府应当制定老旧小区整治改造计划，改善基础设施条件，推动实施基础物业服务的老旧小区向市场化物业服务过渡。
并列三项任务
-/
def check_4a578a5cf8b0_31 : Rule := ⟨"县、区人民政府", "制定老旧小区整治改造计划", "改善基础设施条件", ["推动实施基础物业服务的老旧小区向市场化物业服务过渡"]⟩
theorem rule_4a578a5cf8b0_31 (x : Record) :
    review check_4a578a5cf8b0_31 x = .missing ↔ gap check_4a578a5cf8b0_31 x :=
  missing_iff check_4a578a5cf8b0_31 x
example : tests check_4a578a5cf8b0_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
