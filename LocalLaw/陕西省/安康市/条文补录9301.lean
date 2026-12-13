import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十七条（节选）　鼓励和支持组织和个人在历史文化街区内依法开展下列活动：（一）设立博物馆、陈列馆、纪念馆、美术馆、艺术馆、文化图书室等；（二）开展民间艺术表演；（三）设置非物质文化遗产传承人工作室、传习所等；（四）制作、经营传统手工艺品；（五）开办、经营文化客栈、民俗客栈、特色餐饮；（六）制作、销售旅游纪念品、传统特色产品；（七）其他保护性利用活动。
按项核对政策支持
-/
def check_32044757cabb_27 : Rule :=
  ⟨"鼓励和支持组织和个人在历史文化街区内依法开展下列活动：", .support, ["设立博物馆、陈列馆、纪念馆、美术馆、艺术馆、文化图书室等", "开展民间艺术表演", "设置非物质文化遗产传承人工作室、传习所等", "制作、经营传统手工艺品", "开办、经营文化客栈、民俗客栈、特色餐饮", "制作、销售旅游纪念品、传统特色产品", "其他保护性利用活动"]⟩
theorem rule_32044757cabb_27 (i : Nat) (e : Evidence) :
    review check_32044757cabb_27 i e = positive check_32044757cabb_27.mode ↔
    e.scope check_32044757cabb_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32044757cabb_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32044757cabb_27 i e
example : tests check_32044757cabb_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据本条例第七条的规定，可以就下列事项制定地方性法规：（一）为执行法律、行政法规和本省地方性法规的规定，需要根据本市实际情况作出具体规定的事项；（二）法律规定由市人民代表大会或者市人民代表大会常务委员会作出规定的事项；（三）属于地方性事务需要制定地方性法规的事项；（四）除《中华人民共和国立法法》第十一条规定的事项外，其他尚未制定法律、行政法规的事项，根据需要可以先行制定地方性法规的事项。
按项核对地方立法事项
-/
def check_3ecba978946f_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本条例第七条的规定，可以就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和本省地方性法规的规定，需要根据本市实际情况作出具体规定的事项", "法律规定由市人民代表大会或者市人民代表大会常务委员会作出规定的事项", "属于地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第十一条规定的事项外，其他尚未制定法律、行政法规的事项，根据需要可以先行制定地方性法规的事项"]⟩
theorem rule_3ecba978946f_8 (i : Nat) (e : Evidence) :
    review check_3ecba978946f_8 i e = positive check_3ecba978946f_8.mode ↔
    e.scope check_3ecba978946f_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ecba978946f_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ecba978946f_8 i e
example : tests check_3ecba978946f_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第九条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权的事项；（三）涉及本市行政区域特别重大事项。
按项核对地方立法事项
-/
def check_3ecba978946f_9 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权的事项", "涉及本市行政区域特别重大事项"]⟩
theorem rule_3ecba978946f_9 (i : Nat) (e : Evidence) :
    review check_3ecba978946f_9 i e = positive check_3ecba978946f_9.mode ↔
    e.scope check_3ecba978946f_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ecba978946f_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ecba978946f_9 i e
example : tests check_3ecba978946f_9 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当推进以下精神文明创建工作：（一）开展文明城市创建，加强城乡规划建设管理，保护城乡历史文化和特色风貌，维护美丽整洁的生活环境、规范有序的社会秩序，提供文明便捷高效的公共服务，促进城乡文明、和谐、宜居；（二）开展文明村镇创建，加强村镇环境整治，保护村镇自然、历史、人文风貌，健全基本公共文化服务体系，开展文明乡风教育，推动移风易俗，治理陈规陋习；（三）开展文明家庭创建，注重家庭、家教、家风，完善家庭教育指导服务体系，树立和宣传文明家庭典范，弘扬良好的家风家训，维护平等、和睦、文明的家庭关系；（四）开展文明校园创建，加强校园文化建设，把培育和践行社会主义核心价值观贯穿于创建活动全过程，营造良好育人环境。
按项核对办理要求
-/
def check_a08ed858e78d_19 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当推进以下精神文明创建工作：", .duty, ["开展文明城市创建，加强城乡规划建设管理，保护城乡历史文化和特色风貌，维护美丽整洁的生活环境、规范有序的社会秩序，提供文明便捷高效的公共服务，促进城乡文明、和谐、宜居", "开展文明村镇创建，加强村镇环境整治，保护村镇自然、历史、人文风貌，健全基本公共文化服务体系，开展文明乡风教育，推动移风易俗，治理陈规陋习", "开展文明家庭创建，注重家庭、家教、家风，完善家庭教育指导服务体系，树立和宣传文明家庭典范，弘扬良好的家风家训，维护平等、和睦、文明的家庭关系", "开展文明校园创建，加强校园文化建设，把培育和践行社会主义核心价值观贯穿于创建活动全过程，营造良好育人环境"]⟩
theorem rule_a08ed858e78d_19 (i : Nat) (e : Evidence) :
    review check_a08ed858e78d_19 i e = positive check_a08ed858e78d_19.mode ↔
    e.scope check_a08ed858e78d_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a08ed858e78d_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a08ed858e78d_19 i e
example : tests check_a08ed858e78d_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第三条（节选）　本条例保护传承的对象，包括下列具有历史、文学、艺术、美学价值的汉调二黄文化表现形式以及相关的实物、场所：（一）汉调二黄艺术的方言声腔、剧目剧本、传统表演艺术形式、音乐曲谱、舞台美术及相关知识产权；（二）与汉调二黄艺术相关的乐器、道具、服饰等制作技艺；（三）汉调二黄艺术特有的传统习俗、历史技艺、活态传承等；（四）与汉调二黄艺术相关的历史档案、文献资料、器具实物以及历史性建筑设施等；（五）与汉调二黄艺术相关的其他需要保护传承的对象。
按项核对列明范围
-/
def check_5b9ac36e4944_3 : Rule :=
  ⟨"本条例保护传承的对象，包括下列具有历史、文学、艺术、美学价值的汉调二黄文化表现形式以及相关的实物、场所：", .includeItem, ["汉调二黄艺术的方言声腔、剧目剧本、传统表演艺术形式、音乐曲谱、舞台美术及相关知识产权", "与汉调二黄艺术相关的乐器、道具、服饰等制作技艺", "汉调二黄艺术特有的传统习俗、历史技艺、活态传承等", "与汉调二黄艺术相关的历史档案、文献资料、器具实物以及历史性建筑设施等", "与汉调二黄艺术相关的其他需要保护传承的对象"]⟩
theorem rule_5b9ac36e4944_3 (i : Nat) (e : Evidence) :
    review check_5b9ac36e4944_3 i e = positive check_5b9ac36e4944_3.mode ↔
    e.scope check_5b9ac36e4944_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b9ac36e4944_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5b9ac36e4944_3 i e
example : tests check_5b9ac36e4944_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十五条（节选）　市、县（市、区）文化主管部门可以采取政府购买服务的方式开展以下活动：（一）组织汉调二黄艺术优秀剧目惠民演出；（二）支持汉调二黄艺术院团或者汉调二黄艺术社会组织的公益性演出活动；（三）开展汉调二黄艺术理论研究；（四）征集、购买优秀汉调二黄剧本；（五）汉调二黄艺术保护传承的其他公益性活动。
按项核对可选方式
-/
def check_5b9ac36e4944_15 : Rule :=
  ⟨"市、县（市、区）文化主管部门可以采取政府购买服务的方式开展以下活动：", .option, ["组织汉调二黄艺术优秀剧目惠民演出", "支持汉调二黄艺术院团或者汉调二黄艺术社会组织的公益性演出活动", "开展汉调二黄艺术理论研究", "征集、购买优秀汉调二黄剧本", "汉调二黄艺术保护传承的其他公益性活动"]⟩
theorem rule_5b9ac36e4944_15 (i : Nat) (e : Evidence) :
    review check_5b9ac36e4944_15 i e = positive check_5b9ac36e4944_15.mode ↔
    e.scope check_5b9ac36e4944_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b9ac36e4944_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5b9ac36e4944_15 i e
example : tests check_5b9ac36e4944_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第三十条（节选）　鼓励依法开展下列有利于凤堰梯田保护的活动：（一）开展插秧、收割、丰收庆祝等农耕文化活动；（二）举办放水、交接水等传统灌溉文化活动；（三）挖掘、整理凤堰梯田民间文学、传统音乐、传统技艺、民俗等非物质文化遗产，创作文学、舞台、影视艺术作品，开展研究交流活动；（四）其他活动。
按项核对政策支持
-/
def check_f31e7a2909a0_30 : Rule :=
  ⟨"鼓励依法开展下列有利于凤堰梯田保护的活动：", .support, ["开展插秧、收割、丰收庆祝等农耕文化活动", "举办放水、交接水等传统灌溉文化活动", "挖掘、整理凤堰梯田民间文学、传统音乐、传统技艺、民俗等非物质文化遗产，创作文学、舞台、影视艺术作品，开展研究交流活动", "其他活动"]⟩
theorem rule_f31e7a2909a0_30 (i : Nat) (e : Evidence) :
    review check_f31e7a2909a0_30 i e = positive check_f31e7a2909a0_30.mode ↔
    e.scope check_f31e7a2909a0_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f31e7a2909a0_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f31e7a2909a0_30 i e
example : tests check_f31e7a2909a0_30 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第二十六条（节选）　建设单位应当同时报送筹备首次业主大会会议所需的下列资料：（一）物业服务区域划分资料；（二）物业服务区域内建筑物面积清册；（三）业主名册及联系方式；（四）建筑规划总平面图；（五）共用设施设备的交接资料；（六）物业服务用房配置确认资料；（七）其他有关的文件资料。
按项核对办理要求
-/
def check_653562bb8a03_26 : Rule :=
  ⟨"建设单位应当同时报送筹备首次业主大会会议所需的下列资料：", .duty, ["物业服务区域划分资料", "物业服务区域内建筑物面积清册", "业主名册及联系方式", "建筑规划总平面图", "共用设施设备的交接资料", "物业服务用房配置确认资料", "其他有关的文件资料"]⟩
theorem rule_653562bb8a03_26 (i : Nat) (e : Evidence) :
    review check_653562bb8a03_26 i e = positive check_653562bb8a03_26.mode ↔
    e.scope check_653562bb8a03_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_653562bb8a03_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_653562bb8a03_26 i e
example : tests check_653562bb8a03_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十条（节选）　市、县（市、区）人民政府应当对下列区域依法实行重点保护：（一）马坡岭、黄石滩等城镇集中式饮用水水源保护区；（二）化龙山等国家级自然保护区；（三）南宫山、上坝河、鬼谷岭、凤凰山、千家坪等国家森林公园；（四）观音河、汉江莲花古渡、旬河源、千层河、古仙湖、曙河源等国家级湿地公园；（五）其他需要重点保护的区域。
按项核对办理要求
-/
def check_5d7e0c0b3893_20 : Rule :=
  ⟨"市、县（市、区）人民政府应当对下列区域依法实行重点保护：", .duty, ["马坡岭、黄石滩等城镇集中式饮用水水源保护区", "化龙山等国家级自然保护区", "南宫山、上坝河、鬼谷岭、凤凰山、千家坪等国家森林公园", "观音河、汉江莲花古渡、旬河源、千层河、古仙湖、曙河源等国家级湿地公园", "其他需要重点保护的区域"]⟩
theorem rule_5d7e0c0b3893_20 (i : Nat) (e : Evidence) :
    review check_5d7e0c0b3893_20 i e = positive check_5d7e0c0b3893_20.mode ↔
    e.scope check_5d7e0c0b3893_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d7e0c0b3893_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d7e0c0b3893_20 i e
example : tests check_5d7e0c0b3893_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第二十三条（节选）　保护管理责任人按照下列规定确定：（一）国有不可移动红色文化遗存，使用人或者管理人为保护管理责任人；（二）国有可移动红色文化遗存，收藏单位为保护管理责任人；（三）非国有红色文化遗存，所有权人或者使用人为保护管理责任人；（四）所有权人不明确，且暂无管理人或者使用权人的，由县（市、区）文物行政主管部门指定专门机构或者专人负责日常保护管理。
按项核对办理规定
-/
def check_279066df337a_23 : Rule :=
  ⟨"保护管理责任人按照下列规定确定：", .standard, ["国有不可移动红色文化遗存，使用人或者管理人为保护管理责任人", "国有可移动红色文化遗存，收藏单位为保护管理责任人", "非国有红色文化遗存，所有权人或者使用人为保护管理责任人", "所有权人不明确，且暂无管理人或者使用权人的，由县（市、区）文物行政主管部门指定专门机构或者专人负责日常保护管理"]⟩
theorem rule_279066df337a_23 (i : Nat) (e : Evidence) :
    review check_279066df337a_23 i e = positive check_279066df337a_23.mode ↔
    e.scope check_279066df337a_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_279066df337a_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_279066df337a_23 i e
example : tests check_279066df337a_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第三条（节选）　本条例保护传承的对象，包括下列具有历史、文学、艺术、美学价值的陕南民歌表现形式以及相关的实物、场所：（一）陕南民歌的歌词、曲调、曲牌、曲谱、曲目、民歌剧；（二）陕南民歌创作、收集、整理形成的资料；（三）陕南民歌特有的演唱方式、表演形式；（四）与陕南民歌相关的，具有代表性的器具实物、建筑设施和其他原始资料；（五）与陕南民歌相关的其他需要保护传承的对象。
按项核对列明范围
-/
def check_335dc8225a58_3 : Rule :=
  ⟨"本条例保护传承的对象，包括下列具有历史、文学、艺术、美学价值的陕南民歌表现形式以及相关的实物、场所：", .includeItem, ["陕南民歌的歌词、曲调、曲牌、曲谱、曲目、民歌剧", "陕南民歌创作、收集、整理形成的资料", "陕南民歌特有的演唱方式、表演形式", "与陕南民歌相关的，具有代表性的器具实物、建筑设施和其他原始资料", "与陕南民歌相关的其他需要保护传承的对象"]⟩
theorem rule_335dc8225a58_3 (i : Nat) (e : Evidence) :
    review check_335dc8225a58_3 i e = positive check_335dc8225a58_3.mode ↔
    e.scope check_335dc8225a58_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_335dc8225a58_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_335dc8225a58_3 i e
example : tests check_335dc8225a58_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
