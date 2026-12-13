import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第七条（节选）　下列区域应当列入城市景观风貌重点管控区域：（一）城市重要功能区；（二）城市重要交通节点；（三）重要的滨水地区和山前地区；（四）历史文化街区、传统建筑风貌区及其他需要进行风貌管控的街道，城市广场、公园绿地以及相邻地区；（五）对城市景观风貌具有重要影响的其他区域。
按项核对办理要求
-/
def check_cff42ec3936d_7 : Rule :=
  ⟨"下列区域应当列入城市景观风貌重点管控区域：", .duty, ["城市重要功能区", "城市重要交通节点", "重要的滨水地区和山前地区", "历史文化街区、传统建筑风貌区及其他需要进行风貌管控的街道，城市广场、公园绿地以及相邻地区", "对城市景观风貌具有重要影响的其他区域"]⟩
theorem rule_cff42ec3936d_7 (i : Nat) (e : Evidence) :
    review check_cff42ec3936d_7 i e = positive check_cff42ec3936d_7.mode ↔
    e.scope check_cff42ec3936d_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cff42ec3936d_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cff42ec3936d_7 i e
example : tests check_cff42ec3936d_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第七条（节选）　公民应当树立国家意识、法治意识、社会责任意识，践行下列美德：（一）以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德；（二）以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德；（三）以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德；（四）以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
按项核对办理要求
-/
def check_8d200477b451_7 : Rule :=
  ⟨"公民应当树立国家意识、法治意识、社会责任意识，践行下列美德：", .duty, ["以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德", "以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德", "以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德", "以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"]⟩
theorem rule_8d200477b451_7 (i : Nat) (e : Evidence) :
    review check_8d200477b451_7 i e = positive check_8d200477b451_7.mode ↔
    e.scope check_8d200477b451_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8d200477b451_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8d200477b451_7 i e
example : tests check_8d200477b451_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第九条（节选）　倡导下列文明健康绿色环保的生活方式：（一）节约资源，避免水、电、油、气等资源的浪费；（二）保护自然，参加植树造林、养绿护绿等生态环境保护活动；（三）低碳消费，优先使用可循环利用产品，减少使用一次性用品；（四）文明就餐，适量点餐，使用公筷公勺，实施“光盘行动”；（五）绿色出行，优先选择公共交通、步行和自行车；（六）移风易俗，喜事新办，丧事简办，实施生态殡葬，环保祭祀；（七）科学运动，全民健身，丰富体育活动形式，增强体质；（八）全民阅读，培养自觉阅读习惯，提高道德文化素养；（九）其他文明健康绿色环保的生活方式。
按项核对政策支持
-/
def check_8d200477b451_9 : Rule :=
  ⟨"倡导下列文明健康绿色环保的生活方式：", .support, ["节约资源，避免水、电、油、气等资源的浪费", "保护自然，参加植树造林、养绿护绿等生态环境保护活动", "低碳消费，优先使用可循环利用产品，减少使用一次性用品", "文明就餐，适量点餐，使用公筷公勺，实施“光盘行动”", "绿色出行，优先选择公共交通、步行和自行车", "移风易俗，喜事新办，丧事简办，实施生态殡葬，环保祭祀", "科学运动，全民健身，丰富体育活动形式，增强体质", "全民阅读，培养自觉阅读习惯，提高道德文化素养", "其他文明健康绿色环保的生活方式"]⟩
theorem rule_8d200477b451_9 (i : Nat) (e : Evidence) :
    review check_8d200477b451_9 i e = positive check_8d200477b451_9.mode ↔
    e.scope check_8d200477b451_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8d200477b451_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8d200477b451_9 i e
example : tests check_8d200477b451_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第十条（节选）　在维护公共场所秩序方面，遵守下列行为规范：（一）着装整洁得体，言行举止文明；（二）轻声接打电话，控制手机以及其他电子设备外放音量；（三）开展广场舞、娱乐健身、网络直播、商业宣传等活动控制音量，规范合理使用场地、设施设备，避免影响周围环境和城市公共形象；（四）在图书馆、博物馆等场馆内遵守保持安静等要求；（五）在爱国主义教育基地、设有英雄烈士纪念设施等庄严肃穆的场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范；（六）观看电影、演出、展览和体育比赛等文体活动，遵守礼仪规范和场馆秩序；（七）按照安全线、一米线等引导标识依次排队、等候服务，上下楼梯靠右通行，乘坐厢式电梯先出后进、扶手电梯依次站列；（八）其他维护公共场所秩序的行为规范。
按项核对办理规定
-/
def check_8d200477b451_10 : Rule :=
  ⟨"在维护公共场所秩序方面，遵守下列行为规范：", .standard, ["着装整洁得体，言行举止文明", "轻声接打电话，控制手机以及其他电子设备外放音量", "开展广场舞、娱乐健身、网络直播、商业宣传等活动控制音量，规范合理使用场地、设施设备，避免影响周围环境和城市公共形象", "在图书馆、博物馆等场馆内遵守保持安静等要求", "在爱国主义教育基地、设有英雄烈士纪念设施等庄严肃穆的场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范", "观看电影、演出、展览和体育比赛等文体活动，遵守礼仪规范和场馆秩序", "按照安全线、一米线等引导标识依次排队、等候服务，上下楼梯靠右通行，乘坐厢式电梯先出后进、扶手电梯依次站列", "其他维护公共场所秩序的行为规范"]⟩
theorem rule_8d200477b451_10 (i : Nat) (e : Evidence) :
    review check_8d200477b451_10 i e = positive check_8d200477b451_10.mode ↔
    e.scope check_8d200477b451_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8d200477b451_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8d200477b451_10 i e
example : tests check_8d200477b451_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第十六条（节选）　自然资源和规划部门应当会同住房和城乡建设部门，组织相关部门和海绵城市建设专家委员会对下列建设项目设计方案的海绵城市建设内容进行论证：（一）国家、省、市重点建设项目；（二）对城市水循环系统影响较大的建设项目；（三）对自然生态、地形地貌影响较大的建设项目；（四）宗地面积超过5万平方米的建设项目。
按项核对办理要求
-/
def check_5e3af66f11c0_16 : Rule :=
  ⟨"自然资源和规划部门应当会同住房和城乡建设部门，组织相关部门和海绵城市建设专家委员会对下列建设项目设计方案的海绵城市建设内容进行论证：", .duty, ["国家、省、市重点建设项目", "对城市水循环系统影响较大的建设项目", "对自然生态、地形地貌影响较大的建设项目", "宗地面积超过5万平方米的建设项目"]⟩
theorem rule_5e3af66f11c0_16 (i : Nat) (e : Evidence) :
    review check_5e3af66f11c0_16 i e = positive check_5e3af66f11c0_16.mode ↔
    e.scope check_5e3af66f11c0_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5e3af66f11c0_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5e3af66f11c0_16 i e
example : tests check_5e3af66f11c0_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第二十条（节选）　产生生活垃圾的单位和个人应当按照规定的地点和方式分类投放生活垃圾，并遵守下列规定：（一）可回收物，投放至可回收物收集容器、收集站（点），或者预约、交售给再生资源回收站（点）、回收经营者等，并保持清洁干燥；（二）有害垃圾，投放至有害垃圾收集容器、暂存点、集中收集点或者交给有资质的回收单位；（三）厨余垃圾，投放至厨余垃圾收集容器，不得将厨余垃圾与餐具、塑料、木竹等不利于后续处理的杂物混合；（四）其他垃圾投放至其他垃圾收集容器或者收集点；（五）大件生活垃圾可以预约收集单位回收，或者投放至投放管理责任人指定的地点。
按项核对办理要求
-/
def check_5c8363c90964_20 : Rule :=
  ⟨"产生生活垃圾的单位和个人应当按照规定的地点和方式分类投放生活垃圾，并遵守下列规定：", .duty, ["可回收物，投放至可回收物收集容器、收集站（点），或者预约、交售给再生资源回收站（点）、回收经营者等，并保持清洁干燥", "有害垃圾，投放至有害垃圾收集容器、暂存点、集中收集点或者交给有资质的回收单位", "厨余垃圾，投放至厨余垃圾收集容器，不得将厨余垃圾与餐具、塑料、木竹等不利于后续处理的杂物混合", "其他垃圾投放至其他垃圾收集容器或者收集点", "大件生活垃圾可以预约收集单位回收，或者投放至投放管理责任人指定的地点"]⟩
theorem rule_5c8363c90964_20 (i : Nat) (e : Evidence) :
    review check_5c8363c90964_20 i e = positive check_5c8363c90964_20.mode ↔
    e.scope check_5c8363c90964_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c8363c90964_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c8363c90964_20 i e
example : tests check_5c8363c90964_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
