import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员范围；（四）听取和审议市人民代表大会常务委员会代表资格审查委员会关于市人民代表大会代表资格的审查报告；（五）审议市人民代表大会常务委员会工作报告稿；（六）审议上次市人民代表大会主席团交付市人民代表大会常务委员会或者专门委员会审议的代表提出的议案审议结果的报告；（七）审议上次市人民代表大会代表建议、批评和意见办理情况的报告；（八）会议的其他准备事项。
按项核对列明工作
-/
def check_f0f6c9e5c15a_6 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员范围", "听取和审议市人民代表大会常务委员会代表资格审查委员会关于市人民代表大会代表资格的审查报告", "审议市人民代表大会常务委员会工作报告稿", "审议上次市人民代表大会主席团交付市人民代表大会常务委员会或者专门委员会审议的代表提出的议案审议结果的报告", "审议上次市人民代表大会代表建议、批评和意见办理情况的报告", "会议的其他准备事项"]⟩
theorem rule_f0f6c9e5c15a_6 (i : Nat) (e : Evidence) :
    review check_f0f6c9e5c15a_6 i e = positive check_f0f6c9e5c15a_6.mode ↔
    e.scope check_f0f6c9e5c15a_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0f6c9e5c15a_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0f6c9e5c15a_6 i e
example : tests check_f0f6c9e5c15a_6 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第十二条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_f0f6c9e5c15a_12 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_f0f6c9e5c15a_12 (i : Nat) (e : Evidence) :
    review check_f0f6c9e5c15a_12 i e = positive check_f0f6c9e5c15a_12.mode ↔
    e.scope check_f0f6c9e5c15a_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0f6c9e5c15a_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0f6c9e5c15a_12 i e
example : tests check_f0f6c9e5c15a_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第十二条（节选）　禁止在下列区域进行住房建设：（一）永久基本农田和生态保护红线内；（二）饮用水水源一级保护区；（三）传统村落的核心保护区和历史文化街区、名镇、名村的核心保护范围；（四）文物保护单位保护范围；（五）崩塌、滑坡威胁区，泥石流沟内及沟口，坡度大于二十五度且岩土体结构松散等需要削坡建房的地段；（六）公路建筑控制区；（七）铁路建筑限界范围；（八）架空电力线路、地下电缆、光缆保护区；（九）石油、天然气管道保护范围；（十）河道、湖泊、水库管理范围，行洪、泄洪通道，堤防和护堤地；（十一）法律、法规规定的其他禁止住房建设区域。
按项核对明列禁止
-/
def check_714b3f54f059_12 : Rule :=
  ⟨"禁止在下列区域进行住房建设：", .ban, ["永久基本农田和生态保护红线内", "饮用水水源一级保护区", "传统村落的核心保护区和历史文化街区、名镇、名村的核心保护范围", "文物保护单位保护范围", "崩塌、滑坡威胁区，泥石流沟内及沟口，坡度大于二十五度且岩土体结构松散等需要削坡建房的地段", "公路建筑控制区", "铁路建筑限界范围", "架空电力线路、地下电缆、光缆保护区", "石油、天然气管道保护范围", "河道、湖泊、水库管理范围，行洪、泄洪通道，堤防和护堤地", "法律、法规规定的其他禁止住房建设区域"]⟩
theorem rule_714b3f54f059_12 (i : Nat) (e : Evidence) :
    review check_714b3f54f059_12 i e = positive check_714b3f54f059_12.mode ↔
    e.scope check_714b3f54f059_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_714b3f54f059_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_714b3f54f059_12 i e
example : tests check_714b3f54f059_12 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第二十二条（节选）　城市规划区内的裸露土地，按照下列规定确定责任人进行绿化、透水铺装或者遮盖：（一）单位范围内的，由所在单位负责；（二）居住区内的，由物业服务人负责，没有物业服务人的，由其管理单位负责，没有管理单位的，由所在地乡（镇）人民政府、街道办事处负责；（三）市政道路、公共用地、河道堤防范围内的，由相关管理单位负责；（四）储备土地的，由土地储备管理机构负责；（五）空闲土地的，由土地使用权人或者管理人负责；（六）其他区域的，由所在地乡（镇）人民政府、街道办事处负责。
按项核对办理规定
-/
def check_7c48223a669e_22 : Rule :=
  ⟨"城市规划区内的裸露土地，按照下列规定确定责任人进行绿化、透水铺装或者遮盖：", .standard, ["单位范围内的，由所在单位负责", "居住区内的，由物业服务人负责，没有物业服务人的，由其管理单位负责，没有管理单位的，由所在地乡（镇）人民政府、街道办事处负责", "市政道路、公共用地、河道堤防范围内的，由相关管理单位负责", "储备土地的，由土地储备管理机构负责", "空闲土地的，由土地使用权人或者管理人负责", "其他区域的，由所在地乡（镇）人民政府、街道办事处负责"]⟩
theorem rule_7c48223a669e_22 (i : Nat) (e : Evidence) :
    review check_7c48223a669e_22 i e = positive check_7c48223a669e_22.mode ↔
    e.scope check_7c48223a669e_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c48223a669e_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c48223a669e_22 i e
example : tests check_7c48223a669e_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第十六条（节选）　文明经营，遵守下列规范：（一）依法经营、诚实守信、公平竞争；（二）提供商品或者服务时，明码标价；（三）依法依规开展广告宣传，不欺骗、误导消费者；（四）依法保护顾客信息、商业秘密；（五）经营活动不妨碍公共秩序、占用盲道，主动履行包卫生、包绿化、包秩序的门前三包义务；（六）其他文明经营的行为规范。
按项核对办理规定
-/
def check_f0eecf66679a_16 : Rule :=
  ⟨"文明经营，遵守下列规范：", .standard, ["依法经营、诚实守信、公平竞争", "提供商品或者服务时，明码标价", "依法依规开展广告宣传，不欺骗、误导消费者", "依法保护顾客信息、商业秘密", "经营活动不妨碍公共秩序、占用盲道，主动履行包卫生、包绿化、包秩序的门前三包义务", "其他文明经营的行为规范"]⟩
theorem rule_f0eecf66679a_16 (i : Nat) (e : Evidence) :
    review check_f0eecf66679a_16 i e = positive check_f0eecf66679a_16.mode ↔
    e.scope check_f0eecf66679a_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0eecf66679a_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0eecf66679a_16 i e
example : tests check_f0eecf66679a_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第十七条（节选）　文明旅游，遵守下列规范：（一）保护文物、名胜古迹和其他重要历史文化与自然遗产；（二）尊重当地风俗习惯、文化传统和宗教信仰；（三）服从景区景点管理；（四）爱护花草树木和旅游设施，维护景区环境；（五）其他文明旅游的行为规范。
按项核对办理规定
-/
def check_f0eecf66679a_17 : Rule :=
  ⟨"文明旅游，遵守下列规范：", .standard, ["保护文物、名胜古迹和其他重要历史文化与自然遗产", "尊重当地风俗习惯、文化传统和宗教信仰", "服从景区景点管理", "爱护花草树木和旅游设施，维护景区环境", "其他文明旅游的行为规范"]⟩
theorem rule_f0eecf66679a_17 (i : Nat) (e : Evidence) :
    review check_f0eecf66679a_17 i e = positive check_f0eecf66679a_17.mode ↔
    e.scope check_f0eecf66679a_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0eecf66679a_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0eecf66679a_17 i e
example : tests check_f0eecf66679a_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第十九条（节选）　树立优良家风，遵守下列规范：（一）家庭成员互相尊重，互相扶持；（二）夫妻和睦，互敬互爱，勤俭持家；（三）尊敬长辈，赡养、关心老人；（四）关爱未成年人健康成长，教育其养成文明行为习惯；（五）邻里之间互敬互助、和谐相处；（六）其他家庭文明的行为规范。
按项核对办理规定
-/
def check_f0eecf66679a_19 : Rule :=
  ⟨"树立优良家风，遵守下列规范：", .standard, ["家庭成员互相尊重，互相扶持", "夫妻和睦，互敬互爱，勤俭持家", "尊敬长辈，赡养、关心老人", "关爱未成年人健康成长，教育其养成文明行为习惯", "邻里之间互敬互助、和谐相处", "其他家庭文明的行为规范"]⟩
theorem rule_f0eecf66679a_19 (i : Nat) (e : Evidence) :
    review check_f0eecf66679a_19 i e = positive check_f0eecf66679a_19.mode ↔
    e.scope check_f0eecf66679a_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0eecf66679a_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0eecf66679a_19 i e
example : tests check_f0eecf66679a_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第二十二条（节选）　传承、弘扬优秀客家文化，倡导下列行为：（一）发扬客家人爱国爱乡、吃苦耐劳、开拓进取、崇先报本、崇文重教、忠厚传家、和衷共济等优良传统；（二）保护和传承客家方言、客家民间艺术以及优秀的客家民俗文化；（三）保护、传承和合理利用客家传统技艺；（四）捐献客家文物，或者将客家文物交付相关部门使用；（五）其他传承、弘扬优秀客家文化的行为。
按项核对政策支持
-/
def check_f0eecf66679a_22 : Rule :=
  ⟨"传承、弘扬优秀客家文化，倡导下列行为：", .support, ["发扬客家人爱国爱乡、吃苦耐劳、开拓进取、崇先报本、崇文重教、忠厚传家、和衷共济等优良传统", "保护和传承客家方言、客家民间艺术以及优秀的客家民俗文化", "保护、传承和合理利用客家传统技艺", "捐献客家文物，或者将客家文物交付相关部门使用", "其他传承、弘扬优秀客家文化的行为"]⟩
theorem rule_f0eecf66679a_22 (i : Nat) (e : Evidence) :
    review check_f0eecf66679a_22 i e = positive check_f0eecf66679a_22.mode ↔
    e.scope check_f0eecf66679a_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0eecf66679a_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0eecf66679a_22 i e
example : tests check_f0eecf66679a_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第五条（节选）　下列事项由市人民代表大会制定地方性法规：（一）涉及市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项；（二）涉及市人民代表大会及其常务委员会立法程序、立法工作机制等方面的事项；（三）法律规定应当由设区的市人民代表大会制定地方性法规的其他事项。
按项核对地方立法事项
-/
def check_b2672f70f034_5 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["涉及市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项", "涉及市人民代表大会及其常务委员会立法程序、立法工作机制等方面的事项", "法律规定应当由设区的市人民代表大会制定地方性法规的其他事项"]⟩
theorem rule_b2672f70f034_5 (i : Nat) (e : Evidence) :
    review check_b2672f70f034_5 i e = positive check_b2672f70f034_5.mode ↔
    e.scope check_b2672f70f034_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2672f70f034_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b2672f70f034_5 i e
example : tests check_b2672f70f034_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
