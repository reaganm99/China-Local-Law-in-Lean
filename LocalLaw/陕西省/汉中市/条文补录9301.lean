import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第四十七条（节选）　街道办事处、镇人民政府应当通过以下方式对业主委员会进行监督：（一）督促业主委员会每年向业主公布业主共有部分经营与收益、维修资金使用、经费开支等信息，保障业主的知情权和监督权；（二）业主委员会作出违反法律法规和议事规则、管理规约的决定的，应当责令限期整改，拒不整改的依法依规撤销其决定，并公告业主；（三）业主委员会不依法履行职责，严重损害业主权益的，指导业主大会召开临时会议，重新选举业主委员会。
按项核对办理要求
-/
def check_6e1c84881818_47 : Rule :=
  ⟨"街道办事处、镇人民政府应当通过以下方式对业主委员会进行监督：", .duty, ["督促业主委员会每年向业主公布业主共有部分经营与收益、维修资金使用、经费开支等信息，保障业主的知情权和监督权", "业主委员会作出违反法律法规和议事规则、管理规约的决定的，应当责令限期整改，拒不整改的依法依规撤销其决定，并公告业主", "业主委员会不依法履行职责，严重损害业主权益的，指导业主大会召开临时会议，重新选举业主委员会"]⟩
theorem rule_6e1c84881818_47 (i : Nat) (e : Evidence) :
    review check_6e1c84881818_47 i e = positive check_6e1c84881818_47.mode ↔
    e.scope check_6e1c84881818_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6e1c84881818_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6e1c84881818_47 i e
example : tests check_6e1c84881818_47 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第四十八条（节选）　业主可以通过以下方式对物业服务人进行监督：（一）参加业主大会，了解物业服务的质量状况，提出意见建议，对物业服务质量进行评估；（二）发现物业服务人未履行物业服务合同约定的，可以向业主委员会进行投诉；（三）向物业服务人提出有关物业服务情况的询问，物业服务人应当及时予以答复；（四）对物业服务人侵害自己合法权益的行为，有权请求其承担民事责任。
按项核对可选方式
-/
def check_6e1c84881818_48 : Rule :=
  ⟨"业主可以通过以下方式对物业服务人进行监督：", .option, ["参加业主大会，了解物业服务的质量状况，提出意见建议，对物业服务质量进行评估", "发现物业服务人未履行物业服务合同约定的，可以向业主委员会进行投诉", "向物业服务人提出有关物业服务情况的询问，物业服务人应当及时予以答复", "对物业服务人侵害自己合法权益的行为，有权请求其承担民事责任"]⟩
theorem rule_6e1c84881818_48 (i : Nat) (e : Evidence) :
    review check_6e1c84881818_48 i e = positive check_6e1c84881818_48.mode ↔
    e.scope check_6e1c84881818_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6e1c84881818_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6e1c84881818_48 i e
example : tests check_6e1c84881818_48 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以根据本条例第六条规定，就下列事项制定地方性法规：（一）为执行法律、行政法规和本省地方性法规，需要根据本市实际情况作具体规定的事项；（二）法律规定由市人民代表大会或者市人民代表大会常务委员会作出规定的事项；（三）属于地方性事务需要制定地方性法规的事项；（四）除《中华人民共和国立法法》第十一条规定的事项外，其他尚未制定法律、行政法规和本省地方性法规，根据需要可以先行制定本市地方性法规的事项。
按项核对地方立法事项
-/
def check_38e1a8e9af7a_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以根据本条例第六条规定，就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和本省地方性法规，需要根据本市实际情况作具体规定的事项", "法律规定由市人民代表大会或者市人民代表大会常务委员会作出规定的事项", "属于地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第十一条规定的事项外，其他尚未制定法律、行政法规和本省地方性法规，根据需要可以先行制定本市地方性法规的事项"]⟩
theorem rule_38e1a8e9af7a_7 (i : Nat) (e : Evidence) :
    review check_38e1a8e9af7a_7 i e = positive check_38e1a8e9af7a_7.mode ↔
    e.scope check_38e1a8e9af7a_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_38e1a8e9af7a_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_38e1a8e9af7a_7 i e
example : tests check_38e1a8e9af7a_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第八条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权范围内的事项；（三）本市区域特别重大事项。
按项核对地方立法事项
-/
def check_38e1a8e9af7a_8 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权范围内的事项", "本市区域特别重大事项"]⟩
theorem rule_38e1a8e9af7a_8 (i : Nat) (e : Evidence) :
    review check_38e1a8e9af7a_8 i e = positive check_38e1a8e9af7a_8.mode ↔
    e.scope check_38e1a8e9af7a_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_38e1a8e9af7a_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_38e1a8e9af7a_8 i e
example : tests check_38e1a8e9af7a_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十一条（节选）　维护社区公共文明，遵守下列文明行为规范：（一）遵守社区居民公约、管理规约，配合社区工作者、物业服务企业依照有关规定开展的服务和管理工作；（二）不侵占绿地，毁坏花草树木；（三）不高空抛物，防止建筑物的附属物、悬挂物或者搁置物掉落造成损害；（四）控制家庭室内活动噪声，按照规定时间和规范要求进行装修、装饰作业，采取有效措施，防止、减轻噪声污染，不干扰他人正常生活；（五）安全用电，电动车在指定位置充电，不私拉电线充电或者进楼入户充电；（六）不占用公共空间，不损坏共有设施，不在公共区域堆放杂物，不在公共场所晾晒、悬挂、摆放有碍观瞻的物品；（七）不违法违规搭建建筑物或者构筑物；（八）按照要求分类投放生活垃圾；（九）其他维护社区公共文明的行为规范。
按项核对办理规定
-/
def check_a28afd057b94_11 : Rule :=
  ⟨"维护社区公共文明，遵守下列文明行为规范：", .standard, ["遵守社区居民公约、管理规约，配合社区工作者、物业服务企业依照有关规定开展的服务和管理工作", "不侵占绿地，毁坏花草树木", "不高空抛物，防止建筑物的附属物、悬挂物或者搁置物掉落造成损害", "控制家庭室内活动噪声，按照规定时间和规范要求进行装修、装饰作业，采取有效措施，防止、减轻噪声污染，不干扰他人正常生活", "安全用电，电动车在指定位置充电，不私拉电线充电或者进楼入户充电", "不占用公共空间，不损坏共有设施，不在公共区域堆放杂物，不在公共场所晾晒、悬挂、摆放有碍观瞻的物品", "不违法违规搭建建筑物或者构筑物", "按照要求分类投放生活垃圾", "其他维护社区公共文明的行为规范"]⟩
theorem rule_a28afd057b94_11 (i : Nat) (e : Evidence) :
    review check_a28afd057b94_11 i e = positive check_a28afd057b94_11.mode ↔
    e.scope check_a28afd057b94_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a28afd057b94_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a28afd057b94_11 i e
example : tests check_a28afd057b94_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十二条（节选）　文明旅游，遵守下列文明行为规范：（一）服从景区引导和管理，爱护景区公共设施，不实施危及他人以及自身人身财产安全的行为；（二）爱护文物古迹，不在文物古迹、历史建筑及其保护设施上张贴、涂写、刻划、攀登、踩踏；（三）在设有英雄烈士纪念设施的景区内，不实施有损英雄烈士形象和破坏景区氛围的行为；（四）其他维护旅游秩序的文明行为规范。
按项核对办理规定
-/
def check_a28afd057b94_12 : Rule :=
  ⟨"文明旅游，遵守下列文明行为规范：", .standard, ["服从景区引导和管理，爱护景区公共设施，不实施危及他人以及自身人身财产安全的行为", "爱护文物古迹，不在文物古迹、历史建筑及其保护设施上张贴、涂写、刻划、攀登、踩踏", "在设有英雄烈士纪念设施的景区内，不实施有损英雄烈士形象和破坏景区氛围的行为", "其他维护旅游秩序的文明行为规范"]⟩
theorem rule_a28afd057b94_12 (i : Nat) (e : Evidence) :
    review check_a28afd057b94_12 i e = positive check_a28afd057b94_12.mode ↔
    e.scope check_a28afd057b94_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a28afd057b94_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a28afd057b94_12 i e
example : tests check_a28afd057b94_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十五条（节选）　推行健康文明、绿色环保生活，遵守下列文明行为规范：（一）节约水、电、气等资源；（二）适量点餐、按需取食、杜绝浪费；（三）优先选择乘坐、使用公共交通工具或者非机动车出行；（四）鼓励使用节水设施，推行无纸化办公，优先使用可循环利用的产品，减少使用一次性消费用品；（五）文明节俭办理婚丧嫁娶事宜，不索要高价彩礼，不铺张浪费，抵制恶俗闹婚等陋习；（六）其他健康生活的文明行为规范。
按项核对办理规定
-/
def check_a28afd057b94_15 : Rule :=
  ⟨"推行健康文明、绿色环保生活，遵守下列文明行为规范：", .standard, ["节约水、电、气等资源", "适量点餐、按需取食、杜绝浪费", "优先选择乘坐、使用公共交通工具或者非机动车出行", "鼓励使用节水设施，推行无纸化办公，优先使用可循环利用的产品，减少使用一次性消费用品", "文明节俭办理婚丧嫁娶事宜，不索要高价彩礼，不铺张浪费，抵制恶俗闹婚等陋习", "其他健康生活的文明行为规范"]⟩
theorem rule_a28afd057b94_15 (i : Nat) (e : Evidence) :
    review check_a28afd057b94_15 i e = positive check_a28afd057b94_15.mode ↔
    e.scope check_a28afd057b94_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a28afd057b94_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a28afd057b94_15 i e
example : tests check_a28afd057b94_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十六条（节选）　文明经营，遵守下列行为规范：（一）礼貌待客；（二）明码标价；（三）不作虚假或者引人误解的宣传；（四）不违反规定摆摊设点、占道经营、出店经营；（五）不使用高音广播喇叭或者通过其他持续反复发出高噪声的方法招揽顾客；（六）杜绝其他侵害消费者合法权益的行为。
按项核对办理规定
-/
def check_a28afd057b94_16 : Rule :=
  ⟨"文明经营，遵守下列行为规范：", .standard, ["礼貌待客", "明码标价", "不作虚假或者引人误解的宣传", "不违反规定摆摊设点、占道经营、出店经营", "不使用高音广播喇叭或者通过其他持续反复发出高噪声的方法招揽顾客", "杜绝其他侵害消费者合法权益的行为"]⟩
theorem rule_a28afd057b94_16 (i : Nat) (e : Evidence) :
    review check_a28afd057b94_16 i e = positive check_a28afd057b94_16.mode ↔
    e.scope check_a28afd057b94_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a28afd057b94_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a28afd057b94_16 i e
example : tests check_a28afd057b94_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第三条（节选）　本条例保护传承的对象，包括下列具有历史、文学、艺术、美学价值的陕南民歌表现形式以及相关的实物、场所：（一）陕南民歌的歌词、曲调、曲牌、曲谱、曲目及民歌剧；（二）陕南民歌创作、收集、整理形成的资料；（三）陕南民歌特有的演唱方式、表演形式；（四）与陕南民歌相关的，具有代表性的器具实物、建筑设施和其他原始资料；（五）与陕南民歌相关的其他需要保护传承的对象。
按项核对列明范围
-/
def check_9d6f774e93e3_3 : Rule :=
  ⟨"本条例保护传承的对象，包括下列具有历史、文学、艺术、美学价值的陕南民歌表现形式以及相关的实物、场所：", .includeItem, ["陕南民歌的歌词、曲调、曲牌、曲谱、曲目及民歌剧", "陕南民歌创作、收集、整理形成的资料", "陕南民歌特有的演唱方式、表演形式", "与陕南民歌相关的，具有代表性的器具实物、建筑设施和其他原始资料", "与陕南民歌相关的其他需要保护传承的对象"]⟩
theorem rule_9d6f774e93e3_3 (i : Nat) (e : Evidence) :
    review check_9d6f774e93e3_3 i e = positive check_9d6f774e93e3_3.mode ↔
    e.scope check_9d6f774e93e3_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d6f774e93e3_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9d6f774e93e3_3 i e
example : tests check_9d6f774e93e3_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第二十一条（节选）　鼓励公民、法人和其他组织合理利用青木川名镇资源，从事下列有利于青木川名镇保护的活动：（一）设立博物馆、展览馆、美术馆、图书馆；（二）开设民俗、传统工艺等非遗展示传习场所；（三）开展当地特色文化挖掘和展演，对传统表演技艺进行创新，举办传统艺术、民俗表演等活动；（四）研学实践基地；（五）发展文化创意产业，开发、制作、展示、经营民间工艺品，旅游纪念品；（六）经营发展特色餐饮、民宿等服务项目；（七）其他有利于名镇保护和历史文化传承的活动。
按项核对政策支持
-/
def check_eba5f5834ae0_21 : Rule :=
  ⟨"鼓励公民、法人和其他组织合理利用青木川名镇资源，从事下列有利于青木川名镇保护的活动：", .support, ["设立博物馆、展览馆、美术馆、图书馆", "开设民俗、传统工艺等非遗展示传习场所", "开展当地特色文化挖掘和展演，对传统表演技艺进行创新，举办传统艺术、民俗表演等活动", "研学实践基地", "发展文化创意产业，开发、制作、展示、经营民间工艺品，旅游纪念品", "经营发展特色餐饮、民宿等服务项目", "其他有利于名镇保护和历史文化传承的活动"]⟩
theorem rule_eba5f5834ae0_21 (i : Nat) (e : Evidence) :
    review check_eba5f5834ae0_21 i e = positive check_eba5f5834ae0_21.mode ↔
    e.scope check_eba5f5834ae0_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eba5f5834ae0_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eba5f5834ae0_21 i e
example : tests check_eba5f5834ae0_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
