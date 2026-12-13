import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第三十六条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用：（一）就地方性法规草案或者草案修改稿征求有关代表的意见；（二）按照代表分专业有重点参与立法工作机制的要求，邀请有关代表全程参与立法调研，听取代表意见；（三）必要时，组织有关代表赴基层立法联系点、代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_e412f7978218_36 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用：", .duty, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求，邀请有关代表全程参与立法调研，听取代表意见", "必要时，组织有关代表赴基层立法联系点、代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_e412f7978218_36 (i : Nat) (e : Evidence) :
    review check_e412f7978218_36 i e = positive check_e412f7978218_36.mode ↔
    e.scope check_e412f7978218_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e412f7978218_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e412f7978218_36 i e
example : tests check_e412f7978218_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第八条（节选）　村（居）民委员会在乡（镇）人民政府、街道办事处的指导下做好以下工作：（一）协助收集辖区内老年人健康状况、家庭情况等基本信息以及养老服务需求，协助做好特定居家老年人定期巡访工作；（二）管理和维护社区（村）居家养老服务设施，协助做好居家养老服务机构监督、评议等相关工作；（三）协调建立社区（村）基层老年人协会、老年志愿服务组织，引导其开展居家养老服务；（四）教育和引导村（居）民自觉履行赡养、扶养义务，倡导将其纳入村规民约，协助调解养老纠纷；（五）其他居家养老服务相关工作。
按项核对列明工作
-/
def check_30d928cca349_8 : Rule :=
  ⟨"村（居）民委员会在乡（镇）人民政府、街道办事处的指导下做好以下工作：", .task, ["协助收集辖区内老年人健康状况、家庭情况等基本信息以及养老服务需求，协助做好特定居家老年人定期巡访工作", "管理和维护社区（村）居家养老服务设施，协助做好居家养老服务机构监督、评议等相关工作", "协调建立社区（村）基层老年人协会、老年志愿服务组织，引导其开展居家养老服务", "教育和引导村（居）民自觉履行赡养、扶养义务，倡导将其纳入村规民约，协助调解养老纠纷", "其他居家养老服务相关工作"]⟩
theorem rule_30d928cca349_8 (i : Nat) (e : Evidence) :
    review check_30d928cca349_8 i e = positive check_30d928cca349_8.mode ↔
    e.scope check_30d928cca349_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30d928cca349_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_30d928cca349_8 i e
example : tests check_30d928cca349_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第十七条（节选）　鼓励各类组织和个人依法开展下列稻鱼文化传承和交流活动：（一）田鱼养殖、水稻栽培等生产方式的传习活动；（二）艺术研究、文化创作、展览展示、教育培训等宣传活动；（三）特色农产品、特色美食、文创产品等研发活动；（四）其他有利于稻鱼文化传承的活动。
按项核对政策支持
-/
def check_5fe519a4b377_17 : Rule :=
  ⟨"鼓励各类组织和个人依法开展下列稻鱼文化传承和交流活动：", .support, ["田鱼养殖、水稻栽培等生产方式的传习活动", "艺术研究、文化创作、展览展示、教育培训等宣传活动", "特色农产品、特色美食、文创产品等研发活动", "其他有利于稻鱼文化传承的活动"]⟩
theorem rule_5fe519a4b377_17 (i : Nat) (e : Evidence) :
    review check_5fe519a4b377_17 i e = positive check_5fe519a4b377_17.mode ↔
    e.scope check_5fe519a4b377_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5fe519a4b377_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5fe519a4b377_17 i e
example : tests check_5fe519a4b377_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
