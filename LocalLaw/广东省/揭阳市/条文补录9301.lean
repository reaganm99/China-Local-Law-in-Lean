import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第十八条（节选）　建成六十年以上，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合下列条件之一的，可以确定为历史建筑：（一）在揭阳城市发展、民俗传承和建筑史上具有关联性、代表性，能够反映特定时代特征和文化价值；（二）建筑样式、结构、材料、施工工艺或者工程技术具有揭阳建筑地域特色、艺术特色；（三）与重要历史事件或者著名人物相关的代表性建筑物、构筑物；（四）在当地具有群体心理认同感的行业建筑和民间传统文化活动场所；（五）与非物质文化遗产保护和传承直接相关的建筑物、构筑物；（六）具有其他历史文化意义的建筑物、构筑物。
按项核对择一事由
-/
def check_be9b879c95b4_18 : Rule :=
  ⟨"建成六十年以上，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合下列条件之一的，可以确定为历史建筑：", .trigger, ["在揭阳城市发展、民俗传承和建筑史上具有关联性、代表性，能够反映特定时代特征和文化价值", "建筑样式、结构、材料、施工工艺或者工程技术具有揭阳建筑地域特色、艺术特色", "与重要历史事件或者著名人物相关的代表性建筑物、构筑物", "在当地具有群体心理认同感的行业建筑和民间传统文化活动场所", "与非物质文化遗产保护和传承直接相关的建筑物、构筑物", "具有其他历史文化意义的建筑物、构筑物"]⟩
theorem rule_be9b879c95b4_18 (i : Nat) (e : Evidence) :
    review check_be9b879c95b4_18 i e = positive check_be9b879c95b4_18.mode ↔
    e.scope check_be9b879c95b4_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_be9b879c95b4_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_be9b879c95b4_18 i e
example : tests check_be9b879c95b4_18 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第四十二条（节选）　市人民政府、榕城区人民政府可以采取以下措施，促进对揭阳古城的合理利用：（一）通过政策引导、资金扶持、简化手续、减免费用、开发权益奖励等方式支持合理利用活动；（二）通过公开招标等方式，选择符合保护和利用要求的单位和个人，对古城内具备开发利用条件的历史文化街区、历史风貌区和历史建筑等进行合理的开发利用，发展旅游业及相关产业。
按项核对可选方式
-/
def check_be9b879c95b4_42 : Rule :=
  ⟨"市人民政府、榕城区人民政府可以采取以下措施，促进对揭阳古城的合理利用：", .option, ["通过政策引导、资金扶持、简化手续、减免费用、开发权益奖励等方式支持合理利用活动", "通过公开招标等方式，选择符合保护和利用要求的单位和个人，对古城内具备开发利用条件的历史文化街区、历史风貌区和历史建筑等进行合理的开发利用，发展旅游业及相关产业"]⟩
theorem rule_be9b879c95b4_42 (i : Nat) (e : Evidence) :
    review check_be9b879c95b4_42 i e = positive check_be9b879c95b4_42.mode ↔
    e.scope check_be9b879c95b4_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_be9b879c95b4_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_be9b879c95b4_42 i e
example : tests check_be9b879c95b4_42 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第十条（节选）　物业管理行业协会应当按照章程开展行业自律管理，接受住房城乡建设主管部门的指导和监督，并采取下列措施促进物业管理行业健康有序发展：（一）制定物业服务标准，总结、交流物业服务工作经验，推广先进物业服务技术和方式；（二）建立物业服务人及其从业人员诚信档案，加强行业规范；（三）调解行业纠纷，维护市场秩序和公平竞争；（四）组织开展行业培训和职业道德、从业纪律教育；（五）法律、法规规定的其他措施。
按项核对办理要求
-/
def check_a0526a89e243_10 : Rule :=
  ⟨"物业管理行业协会应当按照章程开展行业自律管理，接受住房城乡建设主管部门的指导和监督，并采取下列措施促进物业管理行业健康有序发展：", .duty, ["制定物业服务标准，总结、交流物业服务工作经验，推广先进物业服务技术和方式", "建立物业服务人及其从业人员诚信档案，加强行业规范", "调解行业纠纷，维护市场秩序和公平竞争", "组织开展行业培训和职业道德、从业纪律教育", "法律、法规规定的其他措施"]⟩
theorem rule_a0526a89e243_10 (i : Nat) (e : Evidence) :
    review check_a0526a89e243_10 i e = positive check_a0526a89e243_10.mode ↔
    e.scope check_a0526a89e243_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0526a89e243_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0526a89e243_10 i e
example : tests check_a0526a89e243_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当根据国家、省和市基本公共文化服务资金使用管理的有关规定，结合实际对下列全民阅读服务设施的建设和阅读促进活动给予补助：（一）村（社区）全民阅读服务设施的建设；（二）非政府设立的免费向公众开放的全民阅读服务设施的建设；（三）公益性阅读推广活动的开展；（四）体现本市历史文化内涵和地方特色出版物的整理、创作和出版等活动。
按项核对办理要求
-/
def check_83cae6f57241_25 : Rule :=
  ⟨"市、县（市、区）人民政府应当根据国家、省和市基本公共文化服务资金使用管理的有关规定，结合实际对下列全民阅读服务设施的建设和阅读促进活动给予补助：", .duty, ["村（社区）全民阅读服务设施的建设", "非政府设立的免费向公众开放的全民阅读服务设施的建设", "公益性阅读推广活动的开展", "体现本市历史文化内涵和地方特色出版物的整理、创作和出版等活动"]⟩
theorem rule_83cae6f57241_25 (i : Nat) (e : Evidence) :
    review check_83cae6f57241_25 i e = positive check_83cae6f57241_25.mode ↔
    e.scope check_83cae6f57241_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83cae6f57241_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83cae6f57241_25 i e
example : tests check_83cae6f57241_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十八条（节选）　全民阅读服务设施应当按照下列规定确定管理单位：（一）政府设立的公共图书馆，由本级公共图书馆作为管理单位；（二）农家书屋、社区书屋，由所在地村（居）民委员会作为管理单位；（三）其他全民阅读服务设施，由其设立主体或者其设立主体确定的单位作为管理单位。
按项核对办理要求
-/
def check_83cae6f57241_28 : Rule :=
  ⟨"全民阅读服务设施应当按照下列规定确定管理单位：", .duty, ["政府设立的公共图书馆，由本级公共图书馆作为管理单位", "农家书屋、社区书屋，由所在地村（居）民委员会作为管理单位", "其他全民阅读服务设施，由其设立主体或者其设立主体确定的单位作为管理单位"]⟩
theorem rule_83cae6f57241_28 (i : Nat) (e : Evidence) :
    review check_83cae6f57241_28 i e = positive check_83cae6f57241_28.mode ↔
    e.scope check_83cae6f57241_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83cae6f57241_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83cae6f57241_28 i e
example : tests check_83cae6f57241_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第二十三条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_7c8889f3aa24_23 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_7c8889f3aa24_23 (i : Nat) (e : Evidence) :
    review check_7c8889f3aa24_23 i e = positive check_7c8889f3aa24_23.mode ↔
    e.scope check_7c8889f3aa24_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c8889f3aa24_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c8889f3aa24_23 i e
example : tests check_7c8889f3aa24_23 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第三十八条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面事项作具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定可以由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_7c8889f3aa24_38 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面事项作具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定可以由设区的市制定地方性法规的"]⟩
theorem rule_7c8889f3aa24_38 (i : Nat) (e : Evidence) :
    review check_7c8889f3aa24_38 i e = positive check_7c8889f3aa24_38.mode ↔
    e.scope check_7c8889f3aa24_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c8889f3aa24_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c8889f3aa24_38 i e
example : tests check_7c8889f3aa24_38 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第三条（节选）　本条例保护传承的对象，包括下列具有历史、文学、艺术价值的潮剧表现形式以及相关的实物和场所:（一）潮剧的代表性剧目、剧本、唱腔、语言、音乐、曲谱、传统表演艺术、舞台美术等；（二）与潮剧密切相关的化妆技艺以及乐器、服装、道具、布景、盔头、头饰等制作技艺；（三）与潮剧密切相关的历史档案、文献资料、器具实物、场所设施；（四）潮剧特有的传统习俗；（五）与潮剧密切相关的其他保护传承对象。
按项核对列明范围
-/
def check_2b20791d0025_3 : Rule :=
  ⟨"本条例保护传承的对象，包括下列具有历史、文学、艺术价值的潮剧表现形式以及相关的实物和场所:", .includeItem, ["潮剧的代表性剧目、剧本、唱腔、语言、音乐、曲谱、传统表演艺术、舞台美术等", "与潮剧密切相关的化妆技艺以及乐器、服装、道具、布景、盔头、头饰等制作技艺", "与潮剧密切相关的历史档案、文献资料、器具实物、场所设施", "潮剧特有的传统习俗", "与潮剧密切相关的其他保护传承对象"]⟩
theorem rule_2b20791d0025_3 (i : Nat) (e : Evidence) :
    review check_2b20791d0025_3 i e = positive check_2b20791d0025_3.mode ↔
    e.scope check_2b20791d0025_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b20791d0025_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2b20791d0025_3 i e
example : tests check_2b20791d0025_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
