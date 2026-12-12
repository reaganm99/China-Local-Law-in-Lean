import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第三条（节选）　市、县人民政府应当加大区域统筹和城乡一体化治理力度，加快推进压缩式垃圾转运站、生活垃圾焚烧发电厂等场所建设。
并列两项任务
-/
def check_2d3b9e49639d_3 : Rule := ⟨"市、县人民政府", "加大区域统筹和城乡一体化治理力度", "加快推进压缩式垃圾转运站、生活垃圾焚烧发电厂等场所建设", []⟩
theorem rule_2d3b9e49639d_3 (x : Record) :
    review check_2d3b9e49639d_3 x = .missing ↔ gap check_2d3b9e49639d_3 x :=
  missing_iff check_2d3b9e49639d_3 x
example : tests check_2d3b9e49639d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第十二条（节选）　市、县（市）区人民政府应当增加城市老旧供热管网改造和建筑节能改造的资金投入，协调、推动供热单位制定并实施老旧小区供热设施更新改造计划。
并列两项任务
-/
def check_61d3247671f5_12 : Rule := ⟨"市、县（市）区人民政府", "增加城市老旧供热管网改造和建筑节能改造的资金投入", "协调、推动供热单位制定并实施老旧小区供热设施更新改造计划", []⟩
theorem rule_61d3247671f5_12 (x : Record) :
    review check_61d3247671f5_12 x = .missing ↔ gap check_61d3247671f5_12 x :=
  missing_iff check_61d3247671f5_12 x
example : tests check_61d3247671f5_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第六条（节选）　市、县（市）区人民政府、有关部门应当采取多种形式，宣传普及气象灾害防御法律、法规和科学知识，开展各行业气象灾害防御技能培训，提高公众的防灾减灾意识和能力。
并列四项任务
-/
def check_5f9258328499_6 : Rule := ⟨"市、县（市）区人民政府、有关部门", "采取多种形式", "宣传普及气象灾害防御法律、法规和科学知识", ["开展各行业气象灾害防御技能培训", "提高公众的防灾减灾意识和能力"]⟩
theorem rule_5f9258328499_6 (x : Record) :
    review check_5f9258328499_6 x = .missing ↔ gap check_5f9258328499_6 x :=
  missing_iff check_5f9258328499_6 x
example : tests check_5f9258328499_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第十五条（节选）　市、县（市）区人民政府应当组织有关部门做好农用抗旱物资的储备和管理，并加强农田水利基础设施建设和农村饮水工程建设，做好抗旱应急工程及其配套设施建设和节水改造，提高抗旱供水能力和水资源利用效率。
并列四项任务
-/
def check_5f9258328499_15 : Rule := ⟨"市、县（市）区人民政府", "组织有关部门做好农用抗旱物资的储备和管理", "并加强农田水利基础设施建设和农村饮水工程建设", ["做好抗旱应急工程及其配套设施建设和节水改造", "提高抗旱供水能力和水资源利用效率"]⟩
theorem rule_5f9258328499_15 (x : Record) :
    review check_5f9258328499_15 x = .missing ↔ gap check_5f9258328499_15 x :=
  missing_iff check_5f9258328499_15 x
example : tests check_5f9258328499_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十一条（节选）　市、县（市）区人民政府应当加强对人工影响天气工作的领导和协调，配备并及时更新维护人工影响天气作业必需的设备、设施。
并列两项任务
-/
def check_5f9258328499_21 : Rule := ⟨"市、县（市）区人民政府", "加强对人工影响天气工作的领导和协调", "配备并及时更新维护人工影响天气作业必需的设备、设施", []⟩
theorem rule_5f9258328499_21 (x : Record) :
    review check_5f9258328499_21 x = .missing ↔ gap check_5f9258328499_21 x :=
  missing_iff check_5f9258328499_21 x
example : tests check_5f9258328499_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第八条（节选）　本市各级人民政府及其有关部门和工会、共青团、妇联、科协等组织应当采取有效措施，加强对生活垃圾源头减量和分类管理的宣传，普及生活垃圾分类知识，教育引导公众养成生活垃圾分类习惯，督促和指导生活垃圾分类工作。
并列五项任务
-/
def check_56f412c2b1ac_8 : Rule := ⟨"本市各级人民政府及其有关部门和工会、共青团、妇联、科协等组织", "采取有效措施", "加强对生活垃圾源头减量和分类管理的宣传", ["普及生活垃圾分类知识", "教育引导公众养成生活垃圾分类习惯", "督促和指导生活垃圾分类工作"]⟩
theorem rule_56f412c2b1ac_8 (x : Record) :
    review check_56f412c2b1ac_8 x = .missing ↔ gap check_56f412c2b1ac_8 x :=
  missing_iff check_56f412c2b1ac_8 x
example : tests check_56f412c2b1ac_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十一条（节选）　市、县（市）区人民政府及其有关部门应当建立健全市场主体信用管理制度，加强在生态环境保护、安全生产、食品药品安全、产品质量、交通运输、文化旅游、工程建设等领域的信用管理和服务。
并列两项任务
-/
def check_a432044acb04_11 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "建立健全市场主体信用管理制度", "加强在生态环境保护、安全生产、食品药品安全、产品质量、交通运输、文化旅游、工程建设等领域的信用管理和服务", []⟩
theorem rule_a432044acb04_11 (x : Record) :
    review check_a432044acb04_11 x = .missing ↔ gap check_a432044acb04_11 x :=
  missing_iff check_a432044acb04_11 x
example : tests check_a432044acb04_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第二十二条（节选）　市、县（市）区人民政府应当建立健全守信联合激励和失信联合惩戒机制，加强对守信主体的激励、奖励和对失信主体的约束、惩戒。
并列两项任务
-/
def check_a432044acb04_22 : Rule := ⟨"市、县（市）区人民政府", "建立健全守信联合激励和失信联合惩戒机制", "加强对守信主体的激励、奖励和对失信主体的约束、惩戒", []⟩
theorem rule_a432044acb04_22 (x : Record) :
    review check_a432044acb04_22 x = .missing ↔ gap check_a432044acb04_22 x :=
  missing_iff check_a432044acb04_22 x
example : tests check_a432044acb04_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第三十七条（节选）　市、县（市）区人民政府应当培育、发展现代信用服务业，制定信用服务行业发展规划和产业发展政策，支持诚信促进会等社会信用服务组织为社会提供相关信用产品与服务，推动信用服务行业健康有序发展。
并列四项任务
-/
def check_a432044acb04_37 : Rule := ⟨"市、县（市）区人民政府", "培育、发展现代信用服务业", "制定信用服务行业发展规划和产业发展政策", ["支持诚信促进会等社会信用服务组织为社会提供相关信用产品与服务", "推动信用服务行业健康有序发展"]⟩
theorem rule_a432044acb04_37 (x : Record) :
    review check_a432044acb04_37 x = .missing ↔ gap check_a432044acb04_37 x :=
  missing_iff check_a432044acb04_37 x
example : tests check_a432044acb04_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第三十八条（节选）　市、县（市）区人民政府应当建立健全第三方信用服务应用机制，鼓励在政府采购、行政审批、市场准入、招商引资、资质审核等公共管理领域充分使用信用报告。
并列两项任务
-/
def check_a432044acb04_38 : Rule := ⟨"市、县（市）区人民政府", "建立健全第三方信用服务应用机制", "鼓励在政府采购、行政审批、市场准入、招商引资、资质审核等公共管理领域充分使用信用报告", []⟩
theorem rule_a432044acb04_38 (x : Record) :
    review check_a432044acb04_38 x = .missing ↔ gap check_a432044acb04_38 x :=
  missing_iff check_a432044acb04_38 x
example : tests check_a432044acb04_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
