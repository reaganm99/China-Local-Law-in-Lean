import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第十条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会制定的；（二）规范市人民代表大会自身活动的；（三）需要制定法规予以规范的特别重大事项。
按项核对地方立法事项
-/
def check_bf0f55f0c6b3_10 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会制定的", "规范市人民代表大会自身活动的", "需要制定法规予以规范的特别重大事项"]⟩
theorem rule_bf0f55f0c6b3_10 (i : Nat) (e : Evidence) :
    review check_bf0f55f0c6b3_10 i e = positive check_bf0f55f0c6b3_10.mode ↔
    e.scope check_bf0f55f0c6b3_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf0f55f0c6b3_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bf0f55f0c6b3_10 i e
example : tests check_bf0f55f0c6b3_10 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十条（节选）　市、县（市、区）人民政府及其文化主管部门应当对列入保护名录的孝文化资源，根据类别、载体、规模等情况，采取下列措施，进行分级分类保护：（一）对孝文化资源相对集中、特色鲜明、保存完整的特定区域和不可移动孝文化资源，尽可能实施原址保护，确定保护范围，设置保护标识；（二）对文献资料、楹联、老地名等，进行收集整理、口述实录、系统性记录、研究、编纂、翻译出版等；（三）对传统口头文学、民俗、技艺等非物质文化资源，开展项目展示展演、培养代表性传承人等工作；（四）其他与资源类别、载体、规模等相适应的保护措施。
按项核对办理要求
-/
def check_14dd5fec70dc_10 : Rule :=
  ⟨"市、县（市、区）人民政府及其文化主管部门应当对列入保护名录的孝文化资源，根据类别、载体、规模等情况，采取下列措施，进行分级分类保护：", .duty, ["对孝文化资源相对集中、特色鲜明、保存完整的特定区域和不可移动孝文化资源，尽可能实施原址保护，确定保护范围，设置保护标识", "对文献资料、楹联、老地名等，进行收集整理、口述实录、系统性记录、研究、编纂、翻译出版等", "对传统口头文学、民俗、技艺等非物质文化资源，开展项目展示展演、培养代表性传承人等工作", "其他与资源类别、载体、规模等相适应的保护措施"]⟩
theorem rule_14dd5fec70dc_10 (i : Nat) (e : Evidence) :
    review check_14dd5fec70dc_10 i e = positive check_14dd5fec70dc_10.mode ↔
    e.scope check_14dd5fec70dc_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14dd5fec70dc_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14dd5fec70dc_10 i e
example : tests check_14dd5fec70dc_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十九条（节选）　市、县（市、区）人民政府及其文化主管部门应当结合本地实际，采取下列措施，促进文化展示、旅游消费与产业升级深度融合：（一）建设以孝文化为主题或者特色的景区、街区、村镇、公园等，完善孝文化旅游的配套设施与服务功能；（二）鼓励开展文学、美术、影视、动漫、音乐、戏剧及网络视听艺术作品的创作，开发包含孝文化元素的创意产品；（三）支持开发与孝文化有关的研学教育、康养旅游、休闲农业等体验性、教育性产品与线路；（四）推动孝文化与本土非遗技艺、传统美食、民间艺术等深度融合，运用数字化手段创新表现形态、丰富数字内容，发展特色文旅新业态、新场景；（五）培育和引进相关市场主体，支持社会资本参与孝文化创意、非遗工坊、研学基地等项目建设。
按项核对办理要求
-/
def check_14dd5fec70dc_19 : Rule :=
  ⟨"市、县（市、区）人民政府及其文化主管部门应当结合本地实际，采取下列措施，促进文化展示、旅游消费与产业升级深度融合：", .duty, ["建设以孝文化为主题或者特色的景区、街区、村镇、公园等，完善孝文化旅游的配套设施与服务功能", "鼓励开展文学、美术、影视、动漫、音乐、戏剧及网络视听艺术作品的创作，开发包含孝文化元素的创意产品", "支持开发与孝文化有关的研学教育、康养旅游、休闲农业等体验性、教育性产品与线路", "推动孝文化与本土非遗技艺、传统美食、民间艺术等深度融合，运用数字化手段创新表现形态、丰富数字内容，发展特色文旅新业态、新场景", "培育和引进相关市场主体，支持社会资本参与孝文化创意、非遗工坊、研学基地等项目建设"]⟩
theorem rule_14dd5fec70dc_19 (i : Nat) (e : Evidence) :
    review check_14dd5fec70dc_19 i e = positive check_14dd5fec70dc_19.mode ↔
    e.scope check_14dd5fec70dc_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14dd5fec70dc_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14dd5fec70dc_19 i e
example : tests check_14dd5fec70dc_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十六条（节选）　建设工程项目应当按照下列规定配套海绵城市设施：（一）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和蓄滞能力；（二）道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用；（三）公园和绿地建设应当采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为蓄滞周边区域雨水提供空间；（四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流；（五）城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量。
按项核对办理要求
-/
def check_6807aac419f3_16 : Rule :=
  ⟨"建设工程项目应当按照下列规定配套海绵城市设施：", .duty, ["建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和蓄滞能力", "道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用", "公园和绿地建设应当采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为蓄滞周边区域雨水提供空间", "城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流", "城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量"]⟩
theorem rule_6807aac419f3_16 (i : Nat) (e : Evidence) :
    review check_6807aac419f3_16 i e = positive check_6807aac419f3_16.mode ↔
    e.scope check_6807aac419f3_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6807aac419f3_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6807aac419f3_16 i e
example : tests check_6807aac419f3_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第十四条（节选）　鼓励和支持公民、法人和其他组织通过下列方式参与绵竹年画的保护工作：（一）成立研究机构，设立展示和传承场所，举办公益性展示活动，研究、收藏和传承绵竹年画；（二）整理、翻译、出版绵竹年画原始手稿、典籍、民间文学等历史文献资料；（三）将其持有的绵竹年画实物和资料捐赠或者委托保护单位进行收藏、保管、展出；（四）开展志愿服务、资助等活动。
按项核对政策支持
-/
def check_2ce8be850ce8_14 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过下列方式参与绵竹年画的保护工作：", .support, ["成立研究机构，设立展示和传承场所，举办公益性展示活动，研究、收藏和传承绵竹年画", "整理、翻译、出版绵竹年画原始手稿、典籍、民间文学等历史文献资料", "将其持有的绵竹年画实物和资料捐赠或者委托保护单位进行收藏、保管、展出", "开展志愿服务、资助等活动"]⟩
theorem rule_2ce8be850ce8_14 (i : Nat) (e : Evidence) :
    review check_2ce8be850ce8_14 i e = positive check_2ce8be850ce8_14.mode ↔
    e.scope check_2ce8be850ce8_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ce8be850ce8_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ce8be850ce8_14 i e
example : tests check_2ce8be850ce8_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
