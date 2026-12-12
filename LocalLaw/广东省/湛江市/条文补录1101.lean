import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第八条（节选）　人民代表大会常务委员会应当采取听取和审议专项工作报告、执法检查、专题询问、质询、备案审查等方式，加强对优化营商环境工作的监督。
并列两项任务
-/
def check_5f37970b3d5d_8 : Rule := ⟨"人民代表大会常务委员会", "采取听取和审议专项工作报告、执法检查、专题询问、质询、备案审查等方式", "加强对优化营商环境工作的监督", []⟩
theorem rule_5f37970b3d5d_8 (x : Record) :
    review check_5f37970b3d5d_8 x = .missing ↔ gap check_5f37970b3d5d_8 x :=
  missing_iff check_5f37970b3d5d_8 x
example : tests check_5f37970b3d5d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当健全多部门联合执法、跨区域执法协作等知识产权保护体制机制，加大对知识产权的保护力度。
并列两项任务
-/
def check_5f37970b3d5d_47 : Rule := ⟨"市、县（市、区）人民政府", "健全多部门联合执法、跨区域执法协作等知识产权保护体制机制", "加大对知识产权的保护力度", []⟩
theorem rule_5f37970b3d5d_47 (x : Record) :
    review check_5f37970b3d5d_47 x = .missing ↔ gap check_5f37970b3d5d_47 x :=
  missing_iff check_5f37970b3d5d_47 x
example : tests check_5f37970b3d5d_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第五十四条（节选）　行政机关、人民法院、调解组织、仲裁机构应当加强协调配合，完善诉前调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制。
并列两项任务
-/
def check_5f37970b3d5d_54 : Rule := ⟨"行政机关、人民法院、调解组织、仲裁机构", "加强协调配合", "完善诉前调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制", []⟩
theorem rule_5f37970b3d5d_54 (x : Record) :
    review check_5f37970b3d5d_54 x = .missing ↔ gap check_5f37970b3d5d_54 x :=
  missing_iff check_5f37970b3d5d_54 x
example : tests check_5f37970b3d5d_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第五十五条（节选）　市、县（市、区）人民政府、人民法院应当深化、创新企业破产和强制清算工作协调机制，保障破产工作协调机制常态化、规范化高效运行，建立破产费用资金保障机制，统筹推进企业破产过程中的业务协调、信息共享、财产处置、信用修复、职工安置、风险防范和融资支持等工作，提高企业破产工作的办理效率和社会效益。
并列五项任务
-/
def check_5f37970b3d5d_55 : Rule := ⟨"市、县（市、区）人民政府、人民法院", "深化、创新企业破产和强制清算工作协调机制", "保障破产工作协调机制常态化、规范化高效运行", ["建立破产费用资金保障机制", "统筹推进企业破产过程中的业务协调、信息共享、财产处置、信用修复、职工安置、风险防范和融资支持等工作", "提高企业破产工作的办理效率和社会效益"]⟩
theorem rule_5f37970b3d5d_55 (x : Record) :
    review check_5f37970b3d5d_55 x = .missing ↔ gap check_5f37970b3d5d_55 x :=
  missing_iff check_5f37970b3d5d_55 x
example : tests check_5f37970b3d5d_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第九条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设委员会办事机构应当建立健全文明行为促进与保障工作机制，推进新时代文明实践中心建设，组织开展文明创建等实践活动，引导和促进文明行为。
并列四项任务
-/
def check_ac42e859a8df_9 : Rule := ⟨"市、县（市、区）人民政府及有关部门、精神文明建设委员会办事机构", "建立健全文明行为促进与保障工作机制", "推进新时代文明实践中心建设", ["组织开展文明创建等实践活动", "引导和促进文明行为"]⟩
theorem rule_ac42e859a8df_9 (x : Record) :
    review check_ac42e859a8df_9 x = .missing ↔ gap check_ac42e859a8df_9 x :=
  missing_iff check_ac42e859a8df_9 x
example : tests check_ac42e859a8df_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第五条（节选）　湖光岩景区周边的村民委员会应当协助、配合做好湖光岩景区的保护管理工作，组织村民制定保护湖光岩景区的村规民约。
并列两项任务
-/
def check_d16a7ba4c34c_5 : Rule := ⟨"湖光岩景区周边的村民委员会", "协助、配合做好湖光岩景区的保护管理工作", "组织村民制定保护湖光岩景区的村规民约", []⟩
theorem rule_d16a7ba4c34c_5 (x : Record) :
    review check_d16a7ba4c34c_5 x = .missing ↔ gap check_d16a7ba4c34c_5 x :=
  missing_iff check_d16a7ba4c34c_5 x
example : tests check_d16a7ba4c34c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第六条（节选）　景区管理机构、文化广电旅游体育等部门应当加强湖光岩景区保护管理方面的法律、法规和科普知识的宣传教育，开展多种形式的宣传活动。
并列两项任务
-/
def check_d16a7ba4c34c_6 : Rule := ⟨"景区管理机构、文化广电旅游体育等部门", "加强湖光岩景区保护管理方面的法律、法规和科普知识的宣传教育", "开展多种形式的宣传活动", []⟩
theorem rule_d16a7ba4c34c_6 (x : Record) :
    review check_d16a7ba4c34c_6 x = .missing ↔ gap check_d16a7ba4c34c_6 x :=
  missing_iff check_d16a7ba4c34c_6 x
example : tests check_d16a7ba4c34c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第三十三条（节选）　物业服务人应当遵守安全生产、公共卫生、消防、治安、防灾等有关公共安全法律法规的规定，制定物业管理区域安全防范应急预案，做好物业管理区域的安全管理工作，并接受有关部门的指导。
并列四项任务
-/
def check_fe565ba2ea69_33 : Rule := ⟨"物业服务人", "遵守安全生产、公共卫生、消防、治安、防灾等有关公共安全法律法规的规定", "制定物业管理区域安全防范应急预案", ["做好物业管理区域的安全管理工作", "并接受有关部门的指导"]⟩
theorem rule_fe565ba2ea69_33 (x : Record) :
    review check_fe565ba2ea69_33 x = .missing ↔ gap check_fe565ba2ea69_33 x :=
  missing_iff check_fe565ba2ea69_33 x
example : tests check_fe565ba2ea69_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十二条（节选）　市场监督管理、文化广电旅游体育等有关主管部门应当加强行业管理，督促所管理的餐饮服务单位、旅馆经营单位减少一次性塑料制品及其复合制品的使用。
并列两项任务
-/
def check_2c29fa8beeac_22 : Rule := ⟨"市场监督管理、文化广电旅游体育等有关主管部门", "加强行业管理", "督促所管理的餐饮服务单位、旅馆经营单位减少一次性塑料制品及其复合制品的使用", []⟩
theorem rule_2c29fa8beeac_22 (x : Record) :
    review check_2c29fa8beeac_22 x = .missing ↔ gap check_2c29fa8beeac_22 x :=
  missing_iff check_2c29fa8beeac_22 x
example : tests check_2c29fa8beeac_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第二十七条（节选）　物业服务企业、管理单位应当加强居民区（楼）的电动自行车消防安全管理，及时制止在居民楼梯间、楼道、疏散通道、安全出口等区域停放电动自行车及充电行为；
并列两项任务
-/
def check_78d00f07eaef_27 : Rule := ⟨"物业服务企业、管理单位", "加强居民区（楼）的电动自行车消防安全管理", "及时制止在居民楼梯间、楼道、疏散通道、安全出口等区域停放电动自行车及充电行为", []⟩
theorem rule_78d00f07eaef_27 (x : Record) :
    review check_78d00f07eaef_27 x = .missing ↔ gap check_78d00f07eaef_27 x :=
  missing_iff check_78d00f07eaef_27 x
example : tests check_78d00f07eaef_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第八条（节选）　市、县（市、区）人民政府应当定期组织检查和评估红树林湿地保护专项规划实施情况，加强监管。
并列两项任务
-/
def check_40ff8699c5b7_8 : Rule := ⟨"市、县（市、区）人民政府", "定期组织检查和评估红树林湿地保护专项规划实施情况", "加强监管", []⟩
theorem rule_40ff8699c5b7_8 (x : Record) :
    review check_40ff8699c5b7_8 x = .missing ↔ gap check_40ff8699c5b7_8 x :=
  missing_iff check_40ff8699c5b7_8 x
example : tests check_40ff8699c5b7_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第十二条（节选）　市人民政府、廉江市人民政府应当采取生态护岸、保护入库河流洲滩和入库河流生态系统修复、增殖放流等生态保护和治理措施，促进鹤地水库水生态功能的保护和修复，提高水体自然净化能力。
并列三项任务
-/
def check_ee0619a55864_12 : Rule := ⟨"市人民政府、廉江市人民政府", "采取生态护岸、保护入库河流洲滩和入库河流生态系统修复、增殖放流等生态保护和治理措施", "促进鹤地水库水生态功能的保护和修复", ["提高水体自然净化能力"]⟩
theorem rule_ee0619a55864_12 (x : Record) :
    review check_ee0619a55864_12 x = .missing ↔ gap check_ee0619a55864_12 x :=
  missing_iff check_ee0619a55864_12 x
example : tests check_ee0619a55864_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第二十三条（节选）　生态环境、农业农村主管部门应当加强畜禽粪便、污水处置的技术指导和监督，支持采取种植和养殖相结合的方式消纳利用畜禽养殖废弃物。
并列两项任务
-/
def check_ee0619a55864_23 : Rule := ⟨"生态环境、农业农村主管部门", "加强畜禽粪便、污水处置的技术指导和监督", "支持采取种植和养殖相结合的方式消纳利用畜禽养殖废弃物", []⟩
theorem rule_ee0619a55864_23 (x : Record) :
    review check_ee0619a55864_23 x = .missing ↔ gap check_ee0619a55864_23 x :=
  missing_iff check_ee0619a55864_23 x
example : tests check_ee0619a55864_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
