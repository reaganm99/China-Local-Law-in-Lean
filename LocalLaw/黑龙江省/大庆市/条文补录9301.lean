import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第十六条（节选）　地方性法规可以就下列事项作出规定：（一）为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规的规定，需要根据本市的实际情况作具体规定的事项；（二）属于地方性事务需要制定地方性法规的事项。
按项核对可选方式
-/
def check_11d725c005da_16 : Rule :=
  ⟨"地方性法规可以就下列事项作出规定：", .option, ["为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规的规定，需要根据本市的实际情况作具体规定的事项", "属于地方性事务需要制定地方性法规的事项"]⟩
theorem rule_11d725c005da_16 (i : Nat) (e : Evidence) :
    review check_11d725c005da_16 i e = positive check_11d725c005da_16.mode ↔
    e.scope check_11d725c005da_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11d725c005da_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_11d725c005da_16 i e
example : tests check_11d725c005da_16 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第二十六条（节选）　鼓励下列文明健康的生活方式：（一）理性消费，不攀比，不铺张浪费；（二）合理配餐，适量取餐，文明节约用餐，践行光盘行动，推行分餐制，使用公筷公勺；（三）绿色出行，优先选择步行、骑车或者乘坐公共交通工具；（四）移风易俗，喜事新办简办，不恶俗闹婚；（五）厚养薄葬，实施绿色生态殡葬、环保祭祀；（六）友善互助，尊重他人隐私和生活方式；（七）其他文明健康的生活方式。
按项核对政策支持
-/
def check_7db97db6278d_26 : Rule :=
  ⟨"鼓励下列文明健康的生活方式：", .support, ["理性消费，不攀比，不铺张浪费", "合理配餐，适量取餐，文明节约用餐，践行光盘行动，推行分餐制，使用公筷公勺", "绿色出行，优先选择步行、骑车或者乘坐公共交通工具", "移风易俗，喜事新办简办，不恶俗闹婚", "厚养薄葬，实施绿色生态殡葬、环保祭祀", "友善互助，尊重他人隐私和生活方式", "其他文明健康的生活方式"]⟩
theorem rule_7db97db6278d_26 (i : Nat) (e : Evidence) :
    review check_7db97db6278d_26 i e = positive check_7db97db6278d_26.mode ↔
    e.scope check_7db97db6278d_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7db97db6278d_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7db97db6278d_26 i e
example : tests check_7db97db6278d_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第六条（节选）　本市行政区域内，禁止从事下列道路非法客运：（一）未依法取得班线客运经营许可，擅自从事起讫地跨省级行政区域、跨设区的市级行政区域、跨四县及大同区行政区域的班车客运经营，或者擅自从事四县及大同区行政区域内、毗邻县之间、大同区与毗邻的县之间的班车客运经营的；（二）未依法取得包车客运经营许可，擅自从事包车客运经营的；（三）未依法取得旅游客运经营许可，擅自从事旅游客运经营的；（四）未依法取得巡游出租汽车经营许可，擅自从事巡游出租汽车客运经营的；（五）未依法取得网络预约出租汽车经营许可，擅自从事网络预约出租汽车客运经营的；（六）巡游出租汽车、网络预约出租汽车超越许可事项，从事班车客运、包车客运、旅游客运经营的；（七）网络预约出租汽车平台公司在网络预约出租汽车以巡游方式招揽客源后，通过平台派单的方式，变相从事巡游出租汽车客运经营的；（八）聚合平台与未依法取得网络预约出租汽车经营许可的网络预约出租汽车平台公司合作，面向乘客并匹配供需信息，共同提供网络预约出租汽车服务的；（九）法律、法规禁止的其他道路非法客运。
按项核对明列禁止
-/
def check_5c099da75f33_6 : Rule :=
  ⟨"本市行政区域内，禁止从事下列道路非法客运：", .ban, ["未依法取得班线客运经营许可，擅自从事起讫地跨省级行政区域、跨设区的市级行政区域、跨四县及大同区行政区域的班车客运经营，或者擅自从事四县及大同区行政区域内、毗邻县之间、大同区与毗邻的县之间的班车客运经营的", "未依法取得包车客运经营许可，擅自从事包车客运经营的", "未依法取得旅游客运经营许可，擅自从事旅游客运经营的", "未依法取得巡游出租汽车经营许可，擅自从事巡游出租汽车客运经营的", "未依法取得网络预约出租汽车经营许可，擅自从事网络预约出租汽车客运经营的", "巡游出租汽车、网络预约出租汽车超越许可事项，从事班车客运、包车客运、旅游客运经营的", "网络预约出租汽车平台公司在网络预约出租汽车以巡游方式招揽客源后，通过平台派单的方式，变相从事巡游出租汽车客运经营的", "聚合平台与未依法取得网络预约出租汽车经营许可的网络预约出租汽车平台公司合作，面向乘客并匹配供需信息，共同提供网络预约出租汽车服务的", "法律、法规禁止的其他道路非法客运"]⟩
theorem rule_5c099da75f33_6 (i : Nat) (e : Evidence) :
    review check_5c099da75f33_6 i e = positive check_5c099da75f33_6.mode ↔
    e.scope check_5c099da75f33_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c099da75f33_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c099da75f33_6 i e
example : tests check_5c099da75f33_6 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第二十三条（节选）　海绵城市设施运行维护责任主体，按照下列规定确定：（一）道路、广场、停车场、公园、绿地、城市排水等市政设施中的海绵城市设施，由相关行政主管部门或者其委托的单位负责运行维护；（二）公共建筑、商业楼宇、住宅小区、工矿厂区等的海绵城市设施，由所有权人或者其委托的单位负责运行维护；（三）通过政府和社会资本合作、政府购买服务等形式建设的海绵城市设施，按照合同约定进行运行维护。
按项核对办理规定
-/
def check_bf5663d9e07e_23 : Rule :=
  ⟨"海绵城市设施运行维护责任主体，按照下列规定确定：", .standard, ["道路、广场、停车场、公园、绿地、城市排水等市政设施中的海绵城市设施，由相关行政主管部门或者其委托的单位负责运行维护", "公共建筑、商业楼宇、住宅小区、工矿厂区等的海绵城市设施，由所有权人或者其委托的单位负责运行维护", "通过政府和社会资本合作、政府购买服务等形式建设的海绵城市设施，按照合同约定进行运行维护"]⟩
theorem rule_bf5663d9e07e_23 (i : Nat) (e : Evidence) :
    review check_bf5663d9e07e_23 i e = positive check_bf5663d9e07e_23.mode ↔
    e.scope check_bf5663d9e07e_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf5663d9e07e_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bf5663d9e07e_23 i e
example : tests check_bf5663d9e07e_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第十八条（节选）　业主大会议事规则应当就下列主要事项作出约定：（一）业主大会名称；（二）业主委员会的职责；（三）业主委员会议事规则；（四）业主大会会议召开的形式、时间和议事方式；（五）业主投票权数的确定方法；（六）业主代表的产生方式；（七）业主大会会议的表决程序；（八）业主委员会委员的资格、人数和任期等；（九）业主委员会换届程序、补选办法等；（十）业主大会、业主委员会工作经费的筹集、使用和管理；（十一）业主大会、业主委员会印章的使用和管理。
按项核对办理要求
-/
def check_cbae8a51b995_18 : Rule :=
  ⟨"业主大会议事规则应当就下列主要事项作出约定：", .duty, ["业主大会名称", "业主委员会的职责", "业主委员会议事规则", "业主大会会议召开的形式、时间和议事方式", "业主投票权数的确定方法", "业主代表的产生方式", "业主大会会议的表决程序", "业主委员会委员的资格、人数和任期等", "业主委员会换届程序、补选办法等", "业主大会、业主委员会工作经费的筹集、使用和管理", "业主大会、业主委员会印章的使用和管理"]⟩
theorem rule_cbae8a51b995_18 (i : Nat) (e : Evidence) :
    review check_cbae8a51b995_18 i e = positive check_cbae8a51b995_18.mode ↔
    e.scope check_cbae8a51b995_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbae8a51b995_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cbae8a51b995_18 i e
example : tests check_cbae8a51b995_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
