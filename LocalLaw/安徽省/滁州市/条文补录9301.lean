import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第十七条（节选）　市、县（市、区）人民政府民政部门和乡镇人民政府、街道办事处，应当依托城镇居住区配套建设、配置的社区养老服务设施，推动社区实现下列养老服务功能：（一）根据需要，发展具备全托、日托、上门服务、对下指导等综合功能的嵌入式养老服务机构；（二）建立健全老年助餐服务工作机制，规范助餐服务供给，完善助餐信息管理，优化餐食配送服务，采取集中供餐、配送到户等方式，为老年人提供助餐服务；（三）依托居家养老服务中心、老年人日间照料中心等，采取上门服务、日间托管等方式，为老年人提供生活照料服务；（四）综合利用社区文化、体育、教育、娱乐等公共服务设施，组织开展适合老年人的文化、体育、娱乐等活动；（五）利用信息化手段，及时接收和处理老年人的服务诉求；（六）探索开展“养老顾问”服务，提供专业咨询、委托代办等助老项目；（七）其他形式的养老服务。
按项核对办理要求
-/
def check_0b0baaf00115_17 : Rule :=
  ⟨"市、县（市、区）人民政府民政部门和乡镇人民政府、街道办事处，应当依托城镇居住区配套建设、配置的社区养老服务设施，推动社区实现下列养老服务功能：", .duty, ["根据需要，发展具备全托、日托、上门服务、对下指导等综合功能的嵌入式养老服务机构", "建立健全老年助餐服务工作机制，规范助餐服务供给，完善助餐信息管理，优化餐食配送服务，采取集中供餐、配送到户等方式，为老年人提供助餐服务", "依托居家养老服务中心、老年人日间照料中心等，采取上门服务、日间托管等方式，为老年人提供生活照料服务", "综合利用社区文化、体育、教育、娱乐等公共服务设施，组织开展适合老年人的文化、体育、娱乐等活动", "利用信息化手段，及时接收和处理老年人的服务诉求", "探索开展“养老顾问”服务，提供专业咨询、委托代办等助老项目", "其他形式的养老服务"]⟩
theorem rule_0b0baaf00115_17 (i : Nat) (e : Evidence) :
    review check_0b0baaf00115_17 i e = positive check_0b0baaf00115_17.mode ↔
    e.scope check_0b0baaf00115_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b0baaf00115_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b0baaf00115_17 i e
example : tests check_0b0baaf00115_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第十八条（节选）　历史文化名城保护实行保护责任人制度，保护责任人按照下列规定确定：（一）历史文化街区、历史文化名镇、历史文化名村、传统村落和历史地段的保护责任人为所在地的县（市、区）人民政府；（二）历史建筑的所有权人为保护责任人，所有权人下落不明或者权属不清的，使用人为保护责任人；（三）保护对象单独设立保护管理单位的，该单位为保护责任人；（四）保护对象跨辖区的，由共同上一级人民政府指定保护责任人。
按项核对办理规定
-/
def check_1ee4ce11d046_18 : Rule :=
  ⟨"历史文化名城保护实行保护责任人制度，保护责任人按照下列规定确定：", .standard, ["历史文化街区、历史文化名镇、历史文化名村、传统村落和历史地段的保护责任人为所在地的县（市、区）人民政府", "历史建筑的所有权人为保护责任人，所有权人下落不明或者权属不清的，使用人为保护责任人", "保护对象单独设立保护管理单位的，该单位为保护责任人", "保护对象跨辖区的，由共同上一级人民政府指定保护责任人"]⟩
theorem rule_1ee4ce11d046_18 (i : Nat) (e : Evidence) :
    review check_1ee4ce11d046_18 i e = positive check_1ee4ce11d046_18.mode ↔
    e.scope check_1ee4ce11d046_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ee4ce11d046_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1ee4ce11d046_18 i e
example : tests check_1ee4ce11d046_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第二十三条（节选）　市、县（市、区）人民政府可以采取下列措施，促进保护对象的合理利用：（一）通过政策引导、资金扶助、依法减免费用等方式鼓励单位、社会组织和个人参与合理利用；（二）鼓励整理、挖掘历史文化名城资源，支持利用历史文化名城资源开展文化创意、文化体验、休闲旅游、传统手工业、非物质文化遗产传播等特色经营活动或者公益活动；（三）组织开展与历史文化名城保护相关的学术研究、实践创新、文化宣传和教育活动，支持学校开展与历史文化名城保护相关的实践教育活动；（四）鼓励企事业单位、社会组织和个人将符合条件的历史建筑作为公共场所向社会开放，根据历史建筑的特点引入纪念馆、展览馆、博物馆等文化和服务功能。
按项核对可选方式
-/
def check_1ee4ce11d046_23 : Rule :=
  ⟨"市、县（市、区）人民政府可以采取下列措施，促进保护对象的合理利用：", .option, ["通过政策引导、资金扶助、依法减免费用等方式鼓励单位、社会组织和个人参与合理利用", "鼓励整理、挖掘历史文化名城资源，支持利用历史文化名城资源开展文化创意、文化体验、休闲旅游、传统手工业、非物质文化遗产传播等特色经营活动或者公益活动", "组织开展与历史文化名城保护相关的学术研究、实践创新、文化宣传和教育活动，支持学校开展与历史文化名城保护相关的实践教育活动", "鼓励企事业单位、社会组织和个人将符合条件的历史建筑作为公共场所向社会开放，根据历史建筑的特点引入纪念馆、展览馆、博物馆等文化和服务功能"]⟩
theorem rule_1ee4ce11d046_23 (i : Nat) (e : Evidence) :
    review check_1ee4ce11d046_23 i e = positive check_1ee4ce11d046_23.mode ↔
    e.scope check_1ee4ce11d046_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ee4ce11d046_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1ee4ce11d046_23 i e
example : tests check_1ee4ce11d046_23 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十八条（节选）　易产生扬尘污染的物料堆场、露天仓库、混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站应当符合下列扬尘污染防治要求：(一)划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁；（二）场坪、路面进行硬化处理，配备车辆冲冼设施，保持出场车辆干净；（三）采用密闭仓储设备或者设置不低于堆放高度的严密围挡，并配备喷淋或者其他防尘设备；（四）装卸物料采取密闭、喷淋、洒水等防尘措施；（五）采取密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设备，并保持防尘设备的正常使用；（六）对长期性的废弃物料堆放场所采取覆盖、铺装等防尘措施。
按项核对办理要求
-/
def check_ad7f44e6dc70_18 : Rule :=
  ⟨"易产生扬尘污染的物料堆场、露天仓库、混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站应当符合下列扬尘污染防治要求：", .duty, ["划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁", "场坪、路面进行硬化处理，配备车辆冲冼设施，保持出场车辆干净", "采用密闭仓储设备或者设置不低于堆放高度的严密围挡，并配备喷淋或者其他防尘设备", "装卸物料采取密闭、喷淋、洒水等防尘措施", "采取密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设备，并保持防尘设备的正常使用", "对长期性的废弃物料堆放场所采取覆盖、铺装等防尘措施"]⟩
theorem rule_ad7f44e6dc70_18 (i : Nat) (e : Evidence) :
    review check_ad7f44e6dc70_18 i e = positive check_ad7f44e6dc70_18.mode ↔
    e.scope check_ad7f44e6dc70_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad7f44e6dc70_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad7f44e6dc70_18 i e
example : tests check_ad7f44e6dc70_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
