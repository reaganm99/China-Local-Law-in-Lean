import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十一条（节选）　扬州古城内鼓励依法从事下列活动：（一）研究和传承非物质文化遗产、拍摄影视作品、发展文化创意产业、设立文化研究基地等；（二）组织传统文化、民间艺术、民俗表演；（三）制作和销售旅游纪念品、传统特色产品；（四）开发、收藏、展示、交易民间工艺品；（五）经营民俗客栈、特色餐馆，发展旅游服务业；（六）其他有利于扬州古城保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_234192e19514_41 : Rule :=
  ⟨"扬州古城内鼓励依法从事下列活动：", .support, ["研究和传承非物质文化遗产、拍摄影视作品、发展文化创意产业、设立文化研究基地等", "组织传统文化、民间艺术、民俗表演", "制作和销售旅游纪念品、传统特色产品", "开发、收藏、展示、交易民间工艺品", "经营民俗客栈、特色餐馆，发展旅游服务业", "其他有利于扬州古城保护和历史文化传承、传播的活动"]⟩
theorem rule_234192e19514_41 (i : Nat) (e : Evidence) :
    review check_234192e19514_41 i e = positive check_234192e19514_41.mode ↔
    e.scope check_234192e19514_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_234192e19514_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_234192e19514_41 i e
example : tests check_234192e19514_41 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第五十七条（节选）　市物业管理主管部门应当会同相关部门，建立并推广使用物业管理公共服务平台，用于下列用途：（一）物业服务招投标、业主大会投票表决；（二）物业管理相关信息公开、物业管理纠纷投诉处理等；（三）录入并共享县级以上人民政府有关部门、街道办事处（乡镇人民政府）、社区居（村）民委员会在指导、监督住宅物业管理工作中需要互通的信息；（四）其他与住宅物业管理活动有关的用途。
按项核对办理要求
-/
def check_e2d6534afc19_57 : Rule :=
  ⟨"市物业管理主管部门应当会同相关部门，建立并推广使用物业管理公共服务平台，用于下列用途：", .duty, ["物业服务招投标、业主大会投票表决", "物业管理相关信息公开、物业管理纠纷投诉处理等", "录入并共享县级以上人民政府有关部门、街道办事处（乡镇人民政府）、社区居（村）民委员会在指导、监督住宅物业管理工作中需要互通的信息", "其他与住宅物业管理活动有关的用途"]⟩
theorem rule_e2d6534afc19_57 (i : Nat) (e : Evidence) :
    review check_e2d6534afc19_57 i e = positive check_e2d6534afc19_57.mode ↔
    e.scope check_e2d6534afc19_57.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2d6534afc19_57 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2d6534afc19_57 i e
example : tests check_e2d6534afc19_57 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第十九条（节选）　电梯使用单位应当按照下列规定予以确定：（一）新安装电梯未移交业主的，建设单位为使用单位；（二）委托物业服务企业或者其他管理人管理的，受托人为使用单位。
按项核对办理要求
-/
def check_a3a0b2eb69ac_19 : Rule :=
  ⟨"电梯使用单位应当按照下列规定予以确定：", .duty, ["新安装电梯未移交业主的，建设单位为使用单位", "委托物业服务企业或者其他管理人管理的，受托人为使用单位"]⟩
theorem rule_a3a0b2eb69ac_19 (i : Nat) (e : Evidence) :
    review check_a3a0b2eb69ac_19 i e = positive check_a3a0b2eb69ac_19.mode ↔
    e.scope check_a3a0b2eb69ac_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3a0b2eb69ac_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3a0b2eb69ac_19 i e
example : tests check_a3a0b2eb69ac_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第十四条（节选）　农贸市场开办者应当按照下列要求，履行市场经营秩序管理责任：（一）按照规定实行分区销售，科学设置经营区域；（二）核验和复印保存场内经营者的营业执照、许可证件等资料，对入场临时销售自产食用农产品的农民进行登记；（三）督促场内经营者按照规定亮照、亮证经营、实行明码标价；（四）设置方便消费者使用的公平秤，督促场内经营者使用经检定合格的计量器具；（五）在农贸市场醒目位置设置公示栏，及时公布农贸市场内食品安全、投诉举报电话等信息；（六）发现有哄抬物价、欺行霸市等违反经营秩序行为的，应当立即报告相关部门；（七）配合消费者协会和相关部门对消费投诉进行调查处理；（八）法律、法规规定的其他市场经营秩序管理责任。
按项核对办理要求
-/
def check_033bdbfc7ceb_14 : Rule :=
  ⟨"农贸市场开办者应当按照下列要求，履行市场经营秩序管理责任：", .duty, ["按照规定实行分区销售，科学设置经营区域", "核验和复印保存场内经营者的营业执照、许可证件等资料，对入场临时销售自产食用农产品的农民进行登记", "督促场内经营者按照规定亮照、亮证经营、实行明码标价", "设置方便消费者使用的公平秤，督促场内经营者使用经检定合格的计量器具", "在农贸市场醒目位置设置公示栏，及时公布农贸市场内食品安全、投诉举报电话等信息", "发现有哄抬物价、欺行霸市等违反经营秩序行为的，应当立即报告相关部门", "配合消费者协会和相关部门对消费投诉进行调查处理", "法律、法规规定的其他市场经营秩序管理责任"]⟩
theorem rule_033bdbfc7ceb_14 (i : Nat) (e : Evidence) :
    review check_033bdbfc7ceb_14 i e = positive check_033bdbfc7ceb_14.mode ↔
    e.scope check_033bdbfc7ceb_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_033bdbfc7ceb_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_033bdbfc7ceb_14 i e
example : tests check_033bdbfc7ceb_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第二十二条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）本市特别重大事项；（二）市人民代表大会及其常务委员会立法制度；（三）法律规定由市人民代表大会制定地方性法规的；（四）市人民代表大会认为应当由其制定地方性法规的。
按项核对地方立法事项
-/
def check_3416fc61315e_22 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["本市特别重大事项", "市人民代表大会及其常务委员会立法制度", "法律规定由市人民代表大会制定地方性法规的", "市人民代表大会认为应当由其制定地方性法规的"]⟩
theorem rule_3416fc61315e_22 (i : Nat) (e : Evidence) :
    review check_3416fc61315e_22 i e = positive check_3416fc61315e_22.mode ↔
    e.scope check_3416fc61315e_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3416fc61315e_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3416fc61315e_22 i e
example : tests check_3416fc61315e_22 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第二十三条（节选）　精神文明建设工作机构应当会同有关部门采取下列措施，推进文明行为促进工作：（一）组织文明城市、文明单位、文明社区、文明村镇、文明校园、文明家庭等群众性精神文明创建以及道德模范、扬州好人等“城市榜样”评选活动，发挥先进典型的示范引领作用；（二）推动落实“扬州文明有礼二十四条”；（三）在公园、广场等公共文化场所和城乡公共空间，开展体现扬州地域特点、文化特色、城市品位的公益宣传；（四）健全完善志愿服务组织和志愿者的注册、记录、评价以及保障激励机制；（五）建立跨部门、跨行业、跨区域的文明行为积分制度，对公民文明行为给予激励。
按项核对办理要求
-/
def check_8833c3937c2f_23 : Rule :=
  ⟨"精神文明建设工作机构应当会同有关部门采取下列措施，推进文明行为促进工作：", .duty, ["组织文明城市、文明单位、文明社区、文明村镇、文明校园、文明家庭等群众性精神文明创建以及道德模范、扬州好人等“城市榜样”评选活动，发挥先进典型的示范引领作用", "推动落实“扬州文明有礼二十四条”", "在公园、广场等公共文化场所和城乡公共空间，开展体现扬州地域特点、文化特色、城市品位的公益宣传", "健全完善志愿服务组织和志愿者的注册、记录、评价以及保障激励机制", "建立跨部门、跨行业、跨区域的文明行为积分制度，对公民文明行为给予激励"]⟩
theorem rule_8833c3937c2f_23 (i : Nat) (e : Evidence) :
    review check_8833c3937c2f_23 i e = positive check_8833c3937c2f_23.mode ↔
    e.scope check_8833c3937c2f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8833c3937c2f_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8833c3937c2f_23 i e
example : tests check_8833c3937c2f_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十一条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管委会审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_d20a6d265fb1_31 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管委会审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_d20a6d265fb1_31 (i : Nat) (e : Evidence) :
    review check_d20a6d265fb1_31 i e = positive check_d20a6d265fb1_31.mode ↔
    e.scope check_d20a6d265fb1_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d20a6d265fb1_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d20a6d265fb1_31 i e
example : tests check_d20a6d265fb1_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
