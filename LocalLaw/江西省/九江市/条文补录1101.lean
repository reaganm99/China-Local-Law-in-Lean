import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强历史建筑保护的宣传教育，普及保护知识。
并列两项任务
-/
def check_7f35c026810a_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强历史建筑保护的宣传教育", "普及保护知识", []⟩
theorem rule_7f35c026810a_6 (x : Record) :
    review check_7f35c026810a_6 x = .missing ↔ gap check_7f35c026810a_6 x :=
  missing_iff check_7f35c026810a_6 x
example : tests check_7f35c026810a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当发展与历史建筑保护相适应的产业，支持发掘、收集、整理、研究和利用与历史建筑有关的文化活动。
并列两项任务
-/
def check_7f35c026810a_25 : Rule := ⟨"市、县（市、区）人民政府", "发展与历史建筑保护相适应的产业", "支持发掘、收集、整理、研究和利用与历史建筑有关的文化活动", []⟩
theorem rule_7f35c026810a_25 (x : Record) :
    review check_7f35c026810a_25 x = .missing ↔ gap check_7f35c026810a_25 x :=
  missing_iff check_7f35c026810a_25 x
example : tests check_7f35c026810a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第二十一条（节选）　市、县（市、区）人民政府市场监管部门应当加强对农用薄膜线下农资市场、网络销售平台的检查力度，依法查处违规销售行为。
并列两项任务
-/
def check_d6def982a399_21 : Rule := ⟨"市、县（市、区）人民政府市场监管部门", "加强对农用薄膜线下农资市场、网络销售平台的检查力度", "依法查处违规销售行为", []⟩
theorem rule_d6def982a399_21 (x : Record) :
    review check_d6def982a399_21 x = .missing ↔ gap check_d6def982a399_21 x :=
  missing_iff check_d6def982a399_21 x
example : tests check_d6def982a399_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第二十二条（节选）　农药生产者、经营者应当依法履行相应的农药包装废弃物回收处理义务，引导农药使用者及时交回农药包装废弃物。
并列两项任务
-/
def check_d6def982a399_22 : Rule := ⟨"农药生产者、经营者", "依法履行相应的农药包装废弃物回收处理义务", "引导农药使用者及时交回农药包装废弃物", []⟩
theorem rule_d6def982a399_22 (x : Record) :
    review check_d6def982a399_22 x = .missing ↔ gap check_d6def982a399_22 x :=
  missing_iff check_d6def982a399_22 x
example : tests check_d6def982a399_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市居住区配套设施规划、建设、移交和监督管理工作的领导，建立健全城市居住区配套设施管理工作协调机制，统筹解决相关工作中的重大事项。
并列三项任务
-/
def check_dc5044daa8a9_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对城市居住区配套设施规划、建设、移交和监督管理工作的领导", "建立健全城市居住区配套设施管理工作协调机制", ["统筹解决相关工作中的重大事项"]⟩
theorem rule_dc5044daa8a9_4 (x : Record) :
    review check_dc5044daa8a9_4 x = .missing ↔ gap check_dc5044daa8a9_4 x :=
  missing_iff check_dc5044daa8a9_4 x
example : tests check_dc5044daa8a9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强智能停车场建设,创新运用信息技术手段，加强对停车场的智能化管理。
并列两项任务
-/
def check_b8255bb92e67_16 : Rule := ⟨"市、县（市、区）人民政府", "加强智能停车场建设,创新运用信息技术手段", "加强对停车场的智能化管理", []⟩
theorem rule_b8255bb92e67_16 (x : Record) :
    review check_b8255bb92e67_16 x = .missing ↔ gap check_b8255bb92e67_16 x :=
  missing_iff check_b8255bb92e67_16 x
example : tests check_b8255bb92e67_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强市政、交通、文化、治安、卫生健康、大数据等基础设施的规划、建设和管理，完善盲道、无障碍通道、过街天桥、非机动车道和停放区、公共厕所和无障碍厕位等公用设施。
并列两项任务
-/
def check_d3719e2a9378_25 : Rule := ⟨"市、县（市、区）人民政府", "加强市政、交通、文化、治安、卫生健康、大数据等基础设施的规划、建设和管理", "完善盲道、无障碍通道、过街天桥、非机动车道和停放区、公共厕所和无障碍厕位等公用设施", []⟩
theorem rule_d3719e2a9378_25 (x : Record) :
    review check_d3719e2a9378_25 x = .missing ↔ gap check_d3719e2a9378_25 x :=
  missing_iff check_d3719e2a9378_25 x
example : tests check_d3719e2a9378_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第四十三条（节选）　市、县（市、区）人民政府（管委会）住房和城乡建设主管部门应当建立物业管理信用体系，加强行业诚信管理。
并列两项任务
-/
def check_5bcb7bb5ae93_43 : Rule := ⟨"市、县（市、区）人民政府（管委会）住房和城乡建设主管部门", "建立物业管理信用体系", "加强行业诚信管理", []⟩
theorem rule_5bcb7bb5ae93_43 (x : Record) :
    review check_5bcb7bb5ae93_43 x = .missing ↔ gap check_5bcb7bb5ae93_43 x :=
  missing_iff check_5bcb7bb5ae93_43 x
example : tests check_5bcb7bb5ae93_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
