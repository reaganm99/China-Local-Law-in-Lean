import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十七条（节选）　鼓励单位和个人在古城依法从事下列活动：（一）拍摄影视作品、书法创作、设立文化创作基地、发展文化创意产业等；（二）组织传统戏曲、民间艺术、民俗等表演；（三）开办各类专题博物馆、陈列馆以及艺术品、民间藏品交易展示场馆；（四）开发古城游、文化游、水乡游等特色旅游；（五）经营民宿、特色小吃和传统餐饮；（六）制作、销售、展示绍兴名优特产品、民间工艺品、旅游纪念品；（七）其他有利于古城保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_d94837381a7b_37 : Rule :=
  ⟨"鼓励单位和个人在古城依法从事下列活动：", .support, ["拍摄影视作品、书法创作、设立文化创作基地、发展文化创意产业等", "组织传统戏曲、民间艺术、民俗等表演", "开办各类专题博物馆、陈列馆以及艺术品、民间藏品交易展示场馆", "开发古城游、文化游、水乡游等特色旅游", "经营民宿、特色小吃和传统餐饮", "制作、销售、展示绍兴名优特产品、民间工艺品、旅游纪念品", "其他有利于古城保护和历史文化传承、传播的活动"]⟩
theorem rule_d94837381a7b_37 (i : Nat) (e : Evidence) :
    review check_d94837381a7b_37 i e = positive check_d94837381a7b_37.mode ↔
    e.scope check_d94837381a7b_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d94837381a7b_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d94837381a7b_37 i e
example : tests check_d94837381a7b_37 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第三十五条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，可以通过下列方式发挥市人民代表大会代表的作用:（一）就地方性法规草案或者草案修改稿征求有关代表的意见；（二）按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见；（三）必要时,组织有关代表赴代表联络站听取人民群众的意见；（四）其他方式。
按项核对可选方式
-/
def check_1d643f0b43b8_35 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，可以通过下列方式发挥市人民代表大会代表的作用:", .option, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见", "必要时,组织有关代表赴代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_1d643f0b43b8_35 (i : Nat) (e : Evidence) :
    review check_1d643f0b43b8_35 i e = positive check_1d643f0b43b8_35.mode ↔
    e.scope check_1d643f0b43b8_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d643f0b43b8_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1d643f0b43b8_35 i e
example : tests check_1d643f0b43b8_35 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十七条（节选）　市和县（市、区）水行政主管部门应当依照法律、法规和本条例第五条的规定，具体履行有关水资源保护的下列监督管理职责：（一）检查水资源保护规划的实施情况；（二）监督检查取水单位和个人遵守取水许可制度的情况；（三）监督检查单位和个人在江河、湖泊、水库及其管理范围内的建设项目等开发利用水资源的活动；（四）监督管理计划用水、节约用水的执行情况；（五）其他依法应当履行的监督职责。
按项核对办理要求
-/
def check_28af1bb4ab61_27 : Rule :=
  ⟨"市和县（市、区）水行政主管部门应当依照法律、法规和本条例第五条的规定，具体履行有关水资源保护的下列监督管理职责：", .duty, ["检查水资源保护规划的实施情况", "监督检查取水单位和个人遵守取水许可制度的情况", "监督检查单位和个人在江河、湖泊、水库及其管理范围内的建设项目等开发利用水资源的活动", "监督管理计划用水、节约用水的执行情况", "其他依法应当履行的监督职责"]⟩
theorem rule_28af1bb4ab61_27 (i : Nat) (e : Evidence) :
    review check_28af1bb4ab61_27 i e = positive check_28af1bb4ab61_27.mode ↔
    e.scope check_28af1bb4ab61_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_28af1bb4ab61_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_28af1bb4ab61_27 i e
example : tests check_28af1bb4ab61_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第十四条（节选）　绍兴老字号保护传承对象，包括下列具有历史性、民族性、文化性、价值性、信誉性的老字号文化资源表现形式以及相关的实物实迹：（一）字号、商标；（二）老作坊、老店铺、老厂区等场所；（三）反映老字号历史文化的传统技艺、工艺、民俗、礼仪，以及相关文献、手稿、影像等档案资料；（四）其他需要保护传承的对象。
按项核对列明范围
-/
def check_bb72ebc40a63_14 : Rule :=
  ⟨"绍兴老字号保护传承对象，包括下列具有历史性、民族性、文化性、价值性、信誉性的老字号文化资源表现形式以及相关的实物实迹：", .includeItem, ["字号、商标", "老作坊、老店铺、老厂区等场所", "反映老字号历史文化的传统技艺、工艺、民俗、礼仪，以及相关文献、手稿、影像等档案资料", "其他需要保护传承的对象"]⟩
theorem rule_bb72ebc40a63_14 (i : Nat) (e : Evidence) :
    review check_bb72ebc40a63_14 i e = positive check_bb72ebc40a63_14.mode ↔
    e.scope check_bb72ebc40a63_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb72ebc40a63_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bb72ebc40a63_14 i e
example : tests check_bb72ebc40a63_14 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
