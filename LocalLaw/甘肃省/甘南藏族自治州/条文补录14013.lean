import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十二条（节选）　业主委员会委员应当为本物业管理区域内的业主，并符合下列条件：（一）具有完全民事行为能力；（二）遵纪守法、公正廉洁、热心公益、责任心强，具有一定的组织能力；（三）具备履行职责的身体健康条件和必要的工作时间；（四）法律法规规定的其他条件。
按项核对办理要求
-/
def check_594403bd1123_12 : Rule :=
  ⟨"业主委员会委员应当为本物业管理区域内的业主，并符合下列条件：", .duty, ["具有完全民事行为能力", "遵纪守法、公正廉洁、热心公益、责任心强，具有一定的组织能力", "具备履行职责的身体健康条件和必要的工作时间", "法律法规规定的其他条件"]⟩
theorem rule_594403bd1123_12 (i : Nat) (e : Evidence) :
    review check_594403bd1123_12 i e = positive check_594403bd1123_12.mode ↔
    e.scope check_594403bd1123_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_594403bd1123_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_594403bd1123_12 i e
example : tests check_594403bd1123_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十二条（节选）　自治州、县（市）人民政府应当按照国家、省有关标准、规定，建设下列公共文化设施：（一）自治州应当建有公共图书馆、博物馆、文化馆、美术馆、非物质文化遗产展示馆、科技馆、体育场馆、剧场（馆）、工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心、广播电视播出传输覆盖设施等公共文化设施；（二）县（市）应当建有公共图书馆、博物馆、文化馆、美术馆、非物质文化遗产展示场所、体育场馆、剧场（馆）、文化广场、新时代文明实践中心、公共阅报栏、电子阅读屏、广播电视播出传输覆盖设施等公共文化设施；（三）乡镇（街道）应当建有综合文化站、新时代文明实践所等公共文化设施；（四）村（社区）应当建有村级综合性文化服务中心、农家书屋、新时代文明实践站、体育活动广场、电影固定放映场点、广播电视播出传输覆盖设施等公共文化设施。
按项核对办理要求
-/
def check_0d34c929c5ad_12 : Rule :=
  ⟨"自治州、县（市）人民政府应当按照国家、省有关标准、规定，建设下列公共文化设施：", .duty, ["自治州应当建有公共图书馆、博物馆、文化馆、美术馆、非物质文化遗产展示馆、科技馆、体育场馆、剧场（馆）、工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心、广播电视播出传输覆盖设施等公共文化设施", "县（市）应当建有公共图书馆、博物馆、文化馆、美术馆、非物质文化遗产展示场所、体育场馆、剧场（馆）、文化广场、新时代文明实践中心、公共阅报栏、电子阅读屏、广播电视播出传输覆盖设施等公共文化设施", "乡镇（街道）应当建有综合文化站、新时代文明实践所等公共文化设施", "村（社区）应当建有村级综合性文化服务中心、农家书屋、新时代文明实践站、体育活动广场、电影固定放映场点、广播电视播出传输覆盖设施等公共文化设施"]⟩
theorem rule_0d34c929c5ad_12 (i : Nat) (e : Evidence) :
    review check_0d34c929c5ad_12 i e = positive check_0d34c929c5ad_12.mode ↔
    e.scope check_0d34c929c5ad_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0d34c929c5ad_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0d34c929c5ad_12 i e
example : tests check_0d34c929c5ad_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十七条（节选）　草原管护员应当履行下列职责：（一）宣传草原保护法律、法规及政策；（二）对管护区草原进行巡查；（三）监督草原使用者、承包经营者履行草畜平衡责任情况；（四）及时向乡（镇）人民政府报告草原使用者、承包经营者超载过牧情况；（五）及时举报草原上的违法行为，并协助执法人员开展调查处理工作。
按项核对明列职责
-/
def check_5d437548f3d9_17 : Rule :=
  ⟨"草原管护员应当履行下列职责：", .role, ["宣传草原保护法律、法规及政策", "对管护区草原进行巡查", "监督草原使用者、承包经营者履行草畜平衡责任情况", "及时向乡（镇）人民政府报告草原使用者、承包经营者超载过牧情况", "及时举报草原上的违法行为，并协助执法人员开展调查处理工作"]⟩
theorem rule_5d437548f3d9_17 (i : Nat) (e : Evidence) :
    review check_5d437548f3d9_17 i e = positive check_5d437548f3d9_17.mode ↔
    e.scope check_5d437548f3d9_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d437548f3d9_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d437548f3d9_17 i e
example : tests check_5d437548f3d9_17 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
