import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第五条（节选）　市、县级工会、共青团、妇联、科协等人民团体以及行业协会应当发挥自身优势，联系和服务各类人才，做好相关领域的人才发展工作。
义务履行逐份记录核对
-/
def check_39923fbda589_5 : Rule :=
  ⟨"市、县级工会、共青团、妇联、科协等人民团体以及行业协会", .duty, "发挥自身优势，联系和服务各类人才，做好相关领域的人才发展工作"⟩
theorem rule_39923fbda589_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_39923fbda589_5 s allSeen xs = positive check_39923fbda589_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_39923fbda589_5 x) ∧
    (review check_39923fbda589_5 s allSeen xs = negative check_39923fbda589_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_39923fbda589_5 xs = .no) :=
  ⟨positive_iff check_39923fbda589_5 s allSeen xs, negative_iff check_39923fbda589_5 s allSeen xs⟩
example : tests check_39923fbda589_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十一条（节选）　各级人民政府、有关部门可以采用提出一般性指导意见或者建议、制发相关合同示范文本、发送提示信函等方式，指导、提示市场主体依法合规经营。
可选行为逐份记录核对
-/
def check_cc0a9c3d7703_51 : Rule :=
  ⟨"各级人民政府、有关部门", .permission, "采用提出一般性指导意见或者建议、制发相关合同示范文本、发送提示信函等方式，指导、提示市场主体依法合规经营"⟩
theorem rule_cc0a9c3d7703_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_cc0a9c3d7703_51 s allSeen xs = positive check_cc0a9c3d7703_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cc0a9c3d7703_51 x) ∧
    (review check_cc0a9c3d7703_51 s allSeen xs = negative check_cc0a9c3d7703_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cc0a9c3d7703_51 xs = .no) :=
  ⟨positive_iff check_cc0a9c3d7703_51 s allSeen xs, negative_iff check_cc0a9c3d7703_51 s allSeen xs⟩
example : tests check_cc0a9c3d7703_51 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第二十八条（节选）　市和县（市、区）财政主管部门应当在公共财政支出中统筹安排资金，保障城乡文明建设。
义务履行逐份记录核对
-/
def check_c660a187536d_28 : Rule :=
  ⟨"市和县（市、区）财政主管部门", .duty, "在公共财政支出中统筹安排资金，保障城乡文明建设"⟩
theorem rule_c660a187536d_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_c660a187536d_28 s allSeen xs = positive check_c660a187536d_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c660a187536d_28 x) ∧
    (review check_c660a187536d_28 s allSeen xs = negative check_c660a187536d_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c660a187536d_28 xs = .no) :=
  ⟨positive_iff check_c660a187536d_28 s allSeen xs, negative_iff check_c660a187536d_28 s allSeen xs⟩
example : tests check_c660a187536d_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，在立法权限内开展协同立法，协同制定的地方性法规在本行政区域或者有关区域内实施。
可选行为逐份记录核对
-/
def check_9c707c404940_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据区域协调发展的需要，在立法权限内开展协同立法，协同制定的地方性法规在本行政区域或者有关区域内实施"⟩
theorem rule_9c707c404940_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_9c707c404940_5 s allSeen xs = positive check_9c707c404940_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9c707c404940_5 x) ∧
    (review check_9c707c404940_5 s allSeen xs = negative check_9c707c404940_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9c707c404940_5 xs = .no) :=
  ⟨positive_iff check_9c707c404940_5 s allSeen xs, negative_iff check_9c707c404940_5 s allSeen xs⟩
example : tests check_9c707c404940_5 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第六十六条（节选）　常务委员会法制工作机构可以对地方性法规中有关具体问题的询问，进行研究予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_9c707c404940_66 : Rule :=
  ⟨"常务委员会法制工作机构", .permission, "对地方性法规中有关具体问题的询问，进行研究予以答复，并报常务委员会备案"⟩
theorem rule_9c707c404940_66 (s allSeen : Fact) (xs : List Entry) :
    (review check_9c707c404940_66 s allSeen xs = positive check_9c707c404940_66.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9c707c404940_66 x) ∧
    (review check_9c707c404940_66 s allSeen xs = negative check_9c707c404940_66.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9c707c404940_66 xs = .no) :=
  ⟨positive_iff check_9c707c404940_66 s allSeen xs, negative_iff check_9c707c404940_66 s allSeen xs⟩
example : tests check_9c707c404940_66 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第二十三条（节选）　生产、销售丧葬用品的单位和个人，应到工商行政管理部门申请登记注册。
义务履行逐份记录核对
-/
def check_dca72305f2b7_23 : Rule :=
  ⟨"生产、销售丧葬用品的单位和个人", .duty, "到工商行政管理部门申请登记注册"⟩
theorem rule_dca72305f2b7_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_dca72305f2b7_23 s allSeen xs = positive check_dca72305f2b7_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dca72305f2b7_23 x) ∧
    (review check_dca72305f2b7_23 s allSeen xs = negative check_dca72305f2b7_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dca72305f2b7_23 xs = .no) :=
  ⟨positive_iff check_dca72305f2b7_23 s allSeen xs, negative_iff check_dca72305f2b7_23 s allSeen xs⟩
example : tests check_dca72305f2b7_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第三十六条（节选）　取水单位或者个人应当按照取水申请批准文件建设取水工程或者设施。
义务履行逐份记录核对
-/
def check_c434f227a4e4_36 : Rule :=
  ⟨"取水单位或者个人", .duty, "按照取水申请批准文件建设取水工程或者设施"⟩
theorem rule_c434f227a4e4_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_c434f227a4e4_36 s allSeen xs = positive check_c434f227a4e4_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c434f227a4e4_36 x) ∧
    (review check_c434f227a4e4_36 s allSeen xs = negative check_c434f227a4e4_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c434f227a4e4_36 xs = .no) :=
  ⟨positive_iff check_c434f227a4e4_36 s allSeen xs, negative_iff check_c434f227a4e4_36 s allSeen xs⟩
example : tests check_c434f227a4e4_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三十六条（节选）　市、县级水行政主管部门应当加快建立以大数据、空间地理信息、移动互联网等现代信息技术为支撑的河道智能管理系统，实现数字化、精细化、规范化管理。
义务履行逐份记录核对
-/
def check_9f9076951686_36 : Rule :=
  ⟨"市、县级水行政主管部门", .duty, "加快建立以大数据、空间地理信息、移动互联网等现代信息技术为支撑的河道智能管理系统，实现数字化、精细化、规范化管理"⟩
theorem rule_9f9076951686_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_9f9076951686_36 s allSeen xs = positive check_9f9076951686_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9f9076951686_36 x) ∧
    (review check_9f9076951686_36 s allSeen xs = negative check_9f9076951686_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9f9076951686_36 xs = .no) :=
  ⟨positive_iff check_9f9076951686_36 s allSeen xs, negative_iff check_9f9076951686_36 s allSeen xs⟩
example : tests check_9f9076951686_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第十三条（节选）　市、县(市、区)人民政府应当组织制定和实施健康教育与健康促进规划,健全健康教育工作网络,加强机构和人才队伍建设,将健康教育列入公民素质教育内容,建立权威的信息发布平台,普及科学卫生防病技能和健康知识,提升公民健康素养。
义务履行逐份记录核对
-/
def check_b79d3df4ead1_13 : Rule :=
  ⟨"市、县(市、区)人民政府", .duty, "组织制定和实施健康教育与健康促进规划,健全健康教育工作网络,加强机构和人才队伍建设,将健康教育列入公民素质教育内容,建立权威的信息发布平台,普及科学卫生防病技能和健康知识,提升公民健康素养"⟩
theorem rule_b79d3df4ead1_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_b79d3df4ead1_13 s allSeen xs = positive check_b79d3df4ead1_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b79d3df4ead1_13 x) ∧
    (review check_b79d3df4ead1_13 s allSeen xs = negative check_b79d3df4ead1_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b79d3df4ead1_13 xs = .no) :=
  ⟨positive_iff check_b79d3df4ead1_13 s allSeen xs, negative_iff check_b79d3df4ead1_13 s allSeen xs⟩
example : tests check_b79d3df4ead1_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十二条（节选）　市、县(市、区)人民政府应当将健康融入各项政策,把全生命周期健康管理理念贯穿城市规划、建设、管理全过程各环节,推动健康城市建设。
义务履行逐份记录核对
-/
def check_b79d3df4ead1_22 : Rule :=
  ⟨"市、县(市、区)人民政府", .duty, "将健康融入各项政策,把全生命周期健康管理理念贯穿城市规划、建设、管理全过程各环节,推动健康城市建设"⟩
theorem rule_b79d3df4ead1_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_b79d3df4ead1_22 s allSeen xs = positive check_b79d3df4ead1_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b79d3df4ead1_22 x) ∧
    (review check_b79d3df4ead1_22 s allSeen xs = negative check_b79d3df4ead1_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b79d3df4ead1_22 xs = .no) :=
  ⟨positive_iff check_b79d3df4ead1_22 s allSeen xs, negative_iff check_b79d3df4ead1_22 s allSeen xs⟩
example : tests check_b79d3df4ead1_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十四条（节选）　市、县(市、区)、乡镇人民政府应当按照国家和省、市有关标准,组织开展卫生城市、卫生县城、卫生村镇创建活动和巩固提升活动,全面提升公共卫生环境建设管理水平。
义务履行逐份记录核对
-/
def check_b79d3df4ead1_24 : Rule :=
  ⟨"市、县(市、区)、乡镇人民政府", .duty, "按照国家和省、市有关标准,组织开展卫生城市、卫生县城、卫生村镇创建活动和巩固提升活动,全面提升公共卫生环境建设管理水平"⟩
theorem rule_b79d3df4ead1_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_b79d3df4ead1_24 s allSeen xs = positive check_b79d3df4ead1_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b79d3df4ead1_24 x) ∧
    (review check_b79d3df4ead1_24 s allSeen xs = negative check_b79d3df4ead1_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b79d3df4ead1_24 xs = .no) :=
  ⟨positive_iff check_b79d3df4ead1_24 s allSeen xs, negative_iff check_b79d3df4ead1_24 s allSeen xs⟩
example : tests check_b79d3df4ead1_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十七条（节选）　市、县(市、区)人民政府应当按照有关法律、法规和国家规定标准,组织开展农村环境卫生综合整治,持续改善农村生产、生活条件。
义务履行逐份记录核对
-/
def check_b79d3df4ead1_27 : Rule :=
  ⟨"市、县(市、区)人民政府", .duty, "按照有关法律、法规和国家规定标准,组织开展农村环境卫生综合整治,持续改善农村生产、生活条件"⟩
theorem rule_b79d3df4ead1_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_b79d3df4ead1_27 s allSeen xs = positive check_b79d3df4ead1_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b79d3df4ead1_27 x) ∧
    (review check_b79d3df4ead1_27 s allSeen xs = negative check_b79d3df4ead1_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b79d3df4ead1_27 xs = .no) :=
  ⟨positive_iff check_b79d3df4ead1_27 s allSeen xs, negative_iff check_b79d3df4ead1_27 s allSeen xs⟩
example : tests check_b79d3df4ead1_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
