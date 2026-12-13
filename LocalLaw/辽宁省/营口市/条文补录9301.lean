import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第十四条（节选）　征收的水资源费应当全额纳入财政预算，由财政部门按照批准的部门财政预算统筹安排，主要用于下列地热水资源的节约、保护、管理和开发工作：（一）地热水资源的科学研究；（二）污水处理、地热水公共供水管线铺设等与开采和保护地热水资源相关的基础设施建设与运营管理；（三）水政执法监察及水事纠纷的调解；（四）奖励保护地热水资源的先进单位和个人；（五）与地热水资源节约、保护、管理和开发有关的其他工作。
按项核对办理要求
-/
def check_0b88e91d8f22_14 : Rule :=
  ⟨"征收的水资源费应当全额纳入财政预算，由财政部门按照批准的部门财政预算统筹安排，主要用于下列地热水资源的节约、保护、管理和开发工作：", .duty, ["地热水资源的科学研究", "污水处理、地热水公共供水管线铺设等与开采和保护地热水资源相关的基础设施建设与运营管理", "水政执法监察及水事纠纷的调解", "奖励保护地热水资源的先进单位和个人", "与地热水资源节约、保护、管理和开发有关的其他工作"]⟩
theorem rule_0b88e91d8f22_14 (i : Nat) (e : Evidence) :
    review check_0b88e91d8f22_14 i e = positive check_0b88e91d8f22_14.mode ↔
    e.scope check_0b88e91d8f22_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b88e91d8f22_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b88e91d8f22_14 i e
example : tests check_0b88e91d8f22_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四十五条（节选）　裸露地面应当按照下列规定进行绿化或者透水铺装:（一）待开发的建设用地，建设单位负责对裸露地面进行覆盖，超过三个月未开发的，应当进行临时绿化或者透水铺装；（二）市政道路以及河道沿线、公共绿地的裸露地面，分别由住房和城乡建设、水利主管部门组织按照规划进行绿化或者透水铺装；（三）其他裸露地面由使用权人或者管理单位负责进行绿化或者透水铺装。
按项核对办理要求
-/
def check_326ad5b7b7fa_45 : Rule :=
  ⟨"裸露地面应当按照下列规定进行绿化或者透水铺装:", .duty, ["待开发的建设用地，建设单位负责对裸露地面进行覆盖，超过三个月未开发的，应当进行临时绿化或者透水铺装", "市政道路以及河道沿线、公共绿地的裸露地面，分别由住房和城乡建设、水利主管部门组织按照规划进行绿化或者透水铺装", "其他裸露地面由使用权人或者管理单位负责进行绿化或者透水铺装"]⟩
theorem rule_326ad5b7b7fa_45 (i : Nat) (e : Evidence) :
    review check_326ad5b7b7fa_45 i e = positive check_326ad5b7b7fa_45.mode ↔
    e.scope check_326ad5b7b7fa_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_326ad5b7b7fa_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_326ad5b7b7fa_45 i e
example : tests check_326ad5b7b7fa_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十三条（节选）　家政服务行业协会主要开展下列工作：（一）在政府有关部门的指导下，配合落实促进行业发展的政策措施；（二）向有关部门提出促进家政服务行业发展的意见、建议；（三）建立家政服务行业纠纷调解处理机制，维护会员单位的合法权益；（四）制定家政服务行业规范、服务标准和惩戒规则；（五）组织家政服务机构开展从业人员岗位技能培训、法律知识和职业道德教育；（六）对会员单位定期开展社会评价，对会员单位及其从业人员的信用状况予以记录，并提供给家政服务信息管理平台；（七）对违反家政服务行业规范、协会章程，损害行业形象的会员单位及其从业人员，依照行业协会惩戒规则予以惩戒；（八）协会章程规定的其他工作。
按项核对列明工作
-/
def check_fe5edb0236a4_23 : Rule :=
  ⟨"家政服务行业协会主要开展下列工作：", .task, ["在政府有关部门的指导下，配合落实促进行业发展的政策措施", "向有关部门提出促进家政服务行业发展的意见、建议", "建立家政服务行业纠纷调解处理机制，维护会员单位的合法权益", "制定家政服务行业规范、服务标准和惩戒规则", "组织家政服务机构开展从业人员岗位技能培训、法律知识和职业道德教育", "对会员单位定期开展社会评价，对会员单位及其从业人员的信用状况予以记录，并提供给家政服务信息管理平台", "对违反家政服务行业规范、协会章程，损害行业形象的会员单位及其从业人员，依照行业协会惩戒规则予以惩戒", "协会章程规定的其他工作"]⟩
theorem rule_fe5edb0236a4_23 (i : Nat) (e : Evidence) :
    review check_fe5edb0236a4_23 i e = positive check_fe5edb0236a4_23.mode ↔
    e.scope check_fe5edb0236a4_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe5edb0236a4_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fe5edb0236a4_23 i e
example : tests check_fe5edb0236a4_23 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第三十五条（节选）　鼓励公民、法人和其他组织在辽河老街历史文化街区内开展下列活动：（一）设立博物馆、陈列馆、纪念馆；（二）民间艺术表演；（三）设置非物质文化遗产代表性传承人工作室、传习所、活动中心等文化活动场所；（四）制作、经营传统手工艺品；（五）经营文化客栈、特色餐饮；（六）经营传统老字号店铺；（七）制作、销售旅游纪念品、传统特色产品；（八）其他保护性利用活动。
按项核对政策支持
-/
def check_02d0249ae2b0_35 : Rule :=
  ⟨"鼓励公民、法人和其他组织在辽河老街历史文化街区内开展下列活动：", .support, ["设立博物馆、陈列馆、纪念馆", "民间艺术表演", "设置非物质文化遗产代表性传承人工作室、传习所、活动中心等文化活动场所", "制作、经营传统手工艺品", "经营文化客栈、特色餐饮", "经营传统老字号店铺", "制作、销售旅游纪念品、传统特色产品", "其他保护性利用活动"]⟩
theorem rule_02d0249ae2b0_35 (i : Nat) (e : Evidence) :
    review check_02d0249ae2b0_35 i e = positive check_02d0249ae2b0_35.mode ↔
    e.scope check_02d0249ae2b0_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_02d0249ae2b0_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_02d0249ae2b0_35 i e
example : tests check_02d0249ae2b0_35 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
