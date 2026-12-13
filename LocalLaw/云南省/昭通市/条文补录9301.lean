import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十一条（节选）　保护生态环境，遵守下列行为规范：（一）参与赤水河、金沙江等流域生态环境保护，遵守法律法规规定；（二）排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染；（三）不在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；（四）不在公共绿化区域随意采摘花果、攀折树木、踩踏草坪、穿行绿化带、搬走绿植；（五）不在禁止的区域和时段露天烧烤食物、熏制腊肉、香肠等；（六）不向河流、湖泊、库塘等沿岸和水体丢弃废弃物、违规排放污水。
按项核对办理规定
-/
def check_dadf61f4a22f_11 : Rule :=
  ⟨"保护生态环境，遵守下列行为规范：", .standard, ["参与赤水河、金沙江等流域生态环境保护，遵守法律法规规定", "排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", "不在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目", "不在公共绿化区域随意采摘花果、攀折树木、踩踏草坪、穿行绿化带、搬走绿植", "不在禁止的区域和时段露天烧烤食物、熏制腊肉、香肠等", "不向河流、湖泊、库塘等沿岸和水体丢弃废弃物、违规排放污水"]⟩
theorem rule_dadf61f4a22f_11 (i : Nat) (e : Evidence) :
    review check_dadf61f4a22f_11 i e = positive check_dadf61f4a22f_11.mode ↔
    e.scope check_dadf61f4a22f_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dadf61f4a22f_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dadf61f4a22f_11 i e
example : tests check_dadf61f4a22f_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十三条（节选）　文明旅游，遵守下列行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）爱护文物古迹、风景名胜等旅游资源；（三）遵守景区秩序，服从景区引导和管理；（四）爱护景区公共设施和环境卫生。
按项核对办理规定
-/
def check_dadf61f4a22f_13 : Rule :=
  ⟨"文明旅游，遵守下列行为规范：", .standard, ["尊重当地风俗习惯、文化传统和宗教信仰", "爱护文物古迹、风景名胜等旅游资源", "遵守景区秩序，服从景区引导和管理", "爱护景区公共设施和环境卫生"]⟩
theorem rule_dadf61f4a22f_13 (i : Nat) (e : Evidence) :
    review check_dadf61f4a22f_13 i e = positive check_dadf61f4a22f_13.mode ↔
    e.scope check_dadf61f4a22f_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dadf61f4a22f_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dadf61f4a22f_13 i e
example : tests check_dadf61f4a22f_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十四条（节选）　文明经营，遵守下列行为规范：（一）依法经营，诚实守信，公平竞争，不作虚假或者误导性宣传，不销售假冒伪劣产品，不缺斤少两；（二）依法保护商业秘密和个人信息，保护消费者合法权益；（三）保持经营场所及其周边干净整洁，不占用经营场所门店外区域或者人行道等公共区域经营；（四）文明买卖，不大音量叫卖，不强买强卖；（五）网络交易经营者全面、真实、准确、及时披露商品或者服务信息。
按项核对办理规定
-/
def check_dadf61f4a22f_14 : Rule :=
  ⟨"文明经营，遵守下列行为规范：", .standard, ["依法经营，诚实守信，公平竞争，不作虚假或者误导性宣传，不销售假冒伪劣产品，不缺斤少两", "依法保护商业秘密和个人信息，保护消费者合法权益", "保持经营场所及其周边干净整洁，不占用经营场所门店外区域或者人行道等公共区域经营", "文明买卖，不大音量叫卖，不强买强卖", "网络交易经营者全面、真实、准确、及时披露商品或者服务信息"]⟩
theorem rule_dadf61f4a22f_14 (i : Nat) (e : Evidence) :
    review check_dadf61f4a22f_14 i e = positive check_dadf61f4a22f_14.mode ↔
    e.scope check_dadf61f4a22f_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dadf61f4a22f_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dadf61f4a22f_14 i e
example : tests check_dadf61f4a22f_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十八条（节选）　维护校园文明，遵守下列行为规范：（一）立德树人，培育优良师德师风、校风、教风、学风；（二）遵守教师职业道德，不歧视、辱骂、体罚或者变相体罚学生；（三）遵守学生行为规范，尊敬师长，不欺凌同学；（四）维护校园及其周边安宁，不扰乱教学秩序；（五）强化家校沟通，家校矛盾通过合法途径解决。
按项核对办理规定
-/
def check_dadf61f4a22f_18 : Rule :=
  ⟨"维护校园文明，遵守下列行为规范：", .standard, ["立德树人，培育优良师德师风、校风、教风、学风", "遵守教师职业道德，不歧视、辱骂、体罚或者变相体罚学生", "遵守学生行为规范，尊敬师长，不欺凌同学", "维护校园及其周边安宁，不扰乱教学秩序", "强化家校沟通，家校矛盾通过合法途径解决"]⟩
theorem rule_dadf61f4a22f_18 (i : Nat) (e : Evidence) :
    review check_dadf61f4a22f_18 i e = positive check_dadf61f4a22f_18.mode ↔
    e.scope check_dadf61f4a22f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dadf61f4a22f_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dadf61f4a22f_18 i e
example : tests check_dadf61f4a22f_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第二十条（节选）　维护文明乡风，遵守下列行为规范：（一）遵守村规民约，邻里和谐互助；（二）有序堆放生产、生活物资，保持房前屋后干净整洁；（三）圈养畜禽，及时清理畜禽粪便；（四）规范处置生产生活垃圾和污水；（五）不相互攀比，盲目修建大房大屋；（六）遵守殡葬管理规定，生态安葬，不建豪华坟墓。
按项核对办理规定
-/
def check_dadf61f4a22f_20 : Rule :=
  ⟨"维护文明乡风，遵守下列行为规范：", .standard, ["遵守村规民约，邻里和谐互助", "有序堆放生产、生活物资，保持房前屋后干净整洁", "圈养畜禽，及时清理畜禽粪便", "规范处置生产生活垃圾和污水", "不相互攀比，盲目修建大房大屋", "遵守殡葬管理规定，生态安葬，不建豪华坟墓"]⟩
theorem rule_dadf61f4a22f_20 (i : Nat) (e : Evidence) :
    review check_dadf61f4a22f_20 i e = positive check_dadf61f4a22f_20.mode ↔
    e.scope check_dadf61f4a22f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dadf61f4a22f_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dadf61f4a22f_20 i e
example : tests check_dadf61f4a22f_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第二十三条（节选）　引领社会风尚，倡导下列文明行为：（一）讲普通话，写规范字；（二）绿色低碳生活，节约水、电、油、气等资源；（三）减少使用塑料袋、一次性餐具、一次性洗浴用品；（四）文明用餐，不酗酒，使用公勺公筷，节约粮食，按需点餐，杜绝浪费；（五）绿色出行，优先选择步行、骑自行车或者乘坐公共交通工具；（六）分类投放垃圾，支持垃圾有效回收利用，参与垃圾减量，减少垃圾生成；（七）参与全民健身、全民阅读等活动；（八）崇尚科学，自觉抵制封建迷信、邪教；（九）抵制高价彩礼、恶俗婚闹，不高价随礼，文明节俭操办婚、丧、祭等事宜。
按项核对政策支持
-/
def check_dadf61f4a22f_23 : Rule :=
  ⟨"引领社会风尚，倡导下列文明行为：", .support, ["讲普通话，写规范字", "绿色低碳生活，节约水、电、油、气等资源", "减少使用塑料袋、一次性餐具、一次性洗浴用品", "文明用餐，不酗酒，使用公勺公筷，节约粮食，按需点餐，杜绝浪费", "绿色出行，优先选择步行、骑自行车或者乘坐公共交通工具", "分类投放垃圾，支持垃圾有效回收利用，参与垃圾减量，减少垃圾生成", "参与全民健身、全民阅读等活动", "崇尚科学，自觉抵制封建迷信、邪教", "抵制高价彩礼、恶俗婚闹，不高价随礼，文明节俭操办婚、丧、祭等事宜"]⟩
theorem rule_dadf61f4a22f_23 (i : Nat) (e : Evidence) :
    review check_dadf61f4a22f_23 i e = positive check_dadf61f4a22f_23.mode ↔
    e.scope check_dadf61f4a22f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dadf61f4a22f_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dadf61f4a22f_23 i e
example : tests check_dadf61f4a22f_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
