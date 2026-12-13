import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第二十九条（节选）　鼓励在襄阳古城保护范围内依法开展下列活动：（一）设立主题博物馆、纪念馆、展览馆；（二）开展古城传统文化研究交流活动；（三）举办具有襄阳地域特色的民俗传统文化活动；（四）发展文化创意产业，开展民间工艺品开发、收藏、展示、交易等活动；（五）利用传统民居，经营发展特色文化、餐饮、民宿等旅游服务项目；（六）其他有利于古城保护和历史文化传承的活动。
按项核对政策支持
-/
def check_afa446c5bbe6_29 : Rule :=
  ⟨"鼓励在襄阳古城保护范围内依法开展下列活动：", .support, ["设立主题博物馆、纪念馆、展览馆", "开展古城传统文化研究交流活动", "举办具有襄阳地域特色的民俗传统文化活动", "发展文化创意产业，开展民间工艺品开发、收藏、展示、交易等活动", "利用传统民居，经营发展特色文化、餐饮、民宿等旅游服务项目", "其他有利于古城保护和历史文化传承的活动"]⟩
theorem rule_afa446c5bbe6_29 (i : Nat) (e : Evidence) :
    review check_afa446c5bbe6_29 i e = positive check_afa446c5bbe6_29.mode ↔
    e.scope check_afa446c5bbe6_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_afa446c5bbe6_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_afa446c5bbe6_29 i e
example : tests check_afa446c5bbe6_29 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第八条（节选）　在全社会倡导下列文明行为：（一）热爱祖国，遵纪守法，维护国家和公共利益；（二）尊重公序良俗，自觉遵守市民公约、村规民约、行业规范以及其他文明行为准则；（三）尊老爱幼、尊师重教、家风文明、邻里和谐；（四）崇尚科学，反对封建迷信，文明办理婚丧喜庆事宜，文明祭奠；（五）践行绿色、低碳生活方式，节约资源，反对铺张浪费；（六）爱岗敬业，诚实守信，遵守文明服务规范；（七）珍惜粮食，健康饮食，文明用餐。
按项核对政策支持
-/
def check_67eb48eeb82e_8 : Rule :=
  ⟨"在全社会倡导下列文明行为：", .support, ["热爱祖国，遵纪守法，维护国家和公共利益", "尊重公序良俗，自觉遵守市民公约、村规民约、行业规范以及其他文明行为准则", "尊老爱幼、尊师重教、家风文明、邻里和谐", "崇尚科学，反对封建迷信，文明办理婚丧喜庆事宜，文明祭奠", "践行绿色、低碳生活方式，节约资源，反对铺张浪费", "爱岗敬业，诚实守信，遵守文明服务规范", "珍惜粮食，健康饮食，文明用餐"]⟩
theorem rule_67eb48eeb82e_8 (i : Nat) (e : Evidence) :
    review check_67eb48eeb82e_8 i e = positive check_67eb48eeb82e_8.mode ↔
    e.scope check_67eb48eeb82e_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67eb48eeb82e_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67eb48eeb82e_8 i e
example : tests check_67eb48eeb82e_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第二十三条（节选）　乡镇人民政府（街道办事处）应当采取下列措施，建设文明村镇：（一）加强基层群众性自治组织建设，指导村（居）民会议制定（修订）村规民约、居民公约，提升自我管理、自我服务、自我教育、自我监督能力；（二）开展文明乡风教育，治理陈规陋习，妥善化解民间纠纷；（三）完善水、电、路、通信和垃圾、污水处理等设施，开展村镇环境综合整治，保护村镇自然、历史、人文风貌；（四）完善农村基本公共文化服务体系，传承和保护优秀民族民间文化，丰富农村群众文化生活。
按项核对办理要求
-/
def check_67eb48eeb82e_23 : Rule :=
  ⟨"乡镇人民政府（街道办事处）应当采取下列措施，建设文明村镇：", .duty, ["加强基层群众性自治组织建设，指导村（居）民会议制定（修订）村规民约、居民公约，提升自我管理、自我服务、自我教育、自我监督能力", "开展文明乡风教育，治理陈规陋习，妥善化解民间纠纷", "完善水、电、路、通信和垃圾、污水处理等设施，开展村镇环境综合整治，保护村镇自然、历史、人文风貌", "完善农村基本公共文化服务体系，传承和保护优秀民族民间文化，丰富农村群众文化生活"]⟩
theorem rule_67eb48eeb82e_23 (i : Nat) (e : Evidence) :
    review check_67eb48eeb82e_23 i e = positive check_67eb48eeb82e_23.mode ↔
    e.scope check_67eb48eeb82e_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67eb48eeb82e_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67eb48eeb82e_23 i e
example : tests check_67eb48eeb82e_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第二十四条（节选）　国家机关、企事业单位、人民团体、社会组织等应当依照各自职能职责，采取下列措施，建设文明单位：（一）完善单位规章制度，科学、民主、规范管理；（二）规范服务行为，制定服务标准，公开服务承诺，提高文明服务水平；（三）规范经营行为，诚信守约；（四）培育健康向上的单位文化，教育职工遵纪守法、恪守职业道德、言行举止文明；（五）组织开展公益活动，主动履行社会责任。
按项核对办理要求
-/
def check_67eb48eeb82e_24 : Rule :=
  ⟨"国家机关、企事业单位、人民团体、社会组织等应当依照各自职能职责，采取下列措施，建设文明单位：", .duty, ["完善单位规章制度，科学、民主、规范管理", "规范服务行为，制定服务标准，公开服务承诺，提高文明服务水平", "规范经营行为，诚信守约", "培育健康向上的单位文化，教育职工遵纪守法、恪守职业道德、言行举止文明", "组织开展公益活动，主动履行社会责任"]⟩
theorem rule_67eb48eeb82e_24 (i : Nat) (e : Evidence) :
    review check_67eb48eeb82e_24 i e = positive check_67eb48eeb82e_24.mode ↔
    e.scope check_67eb48eeb82e_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67eb48eeb82e_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67eb48eeb82e_24 i e
example : tests check_67eb48eeb82e_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第十九条（节选）　海绵城市设施移交后，应当按照下列规定及时确定运行维护责任人：（一）政府投资建设的海绵城市设施，建设单位或者运行管理单位负责运行维护；（二）社会资本投资建设的海绵城市设施，所有权人负责运行维护；（三）通过政府和社会资本合作、特许经营、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运行维护；（四）运行维护责任人不明确的，由住房和城市更新部门按照“谁使用、谁维护”的原则确定。
按项核对办理要求
-/
def check_bc82e1c760da_19 : Rule :=
  ⟨"海绵城市设施移交后，应当按照下列规定及时确定运行维护责任人：", .duty, ["政府投资建设的海绵城市设施，建设单位或者运行管理单位负责运行维护", "社会资本投资建设的海绵城市设施，所有权人负责运行维护", "通过政府和社会资本合作、特许经营、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运行维护", "运行维护责任人不明确的，由住房和城市更新部门按照“谁使用、谁维护”的原则确定"]⟩
theorem rule_bc82e1c760da_19 (i : Nat) (e : Evidence) :
    review check_bc82e1c760da_19 i e = positive check_bc82e1c760da_19.mode ↔
    e.scope check_bc82e1c760da_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc82e1c760da_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc82e1c760da_19 i e
example : tests check_bc82e1c760da_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第十条（节选）　相关县（市）人民政府应当会同长渠遗产管理单位，依法按照下列标准，划定长渠遗产的管理范围和保护范围：（一）长渠干渠填方渠道外堤脚线或者挖方渠道开口线两侧外延十米为管理范围，此范围外二十米为保护范围；（二）长渠支渠填方渠道外堤脚线或者挖方渠道开口线两侧外延五米为管理范围，此范围外十米为保护范围；（三）其他相关遗产管理范围和保护范围按照有关法律、法规规定，结合实际情况另行划定。
按项核对办理要求
-/
def check_43be02072cd9_10 : Rule :=
  ⟨"相关县（市）人民政府应当会同长渠遗产管理单位，依法按照下列标准，划定长渠遗产的管理范围和保护范围：", .duty, ["长渠干渠填方渠道外堤脚线或者挖方渠道开口线两侧外延十米为管理范围，此范围外二十米为保护范围", "长渠支渠填方渠道外堤脚线或者挖方渠道开口线两侧外延五米为管理范围，此范围外十米为保护范围", "其他相关遗产管理范围和保护范围按照有关法律、法规规定，结合实际情况另行划定"]⟩
theorem rule_43be02072cd9_10 (i : Nat) (e : Evidence) :
    review check_43be02072cd9_10 i e = positive check_43be02072cd9_10.mode ↔
    e.scope check_43be02072cd9_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43be02072cd9_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43be02072cd9_10 i e
example : tests check_43be02072cd9_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
