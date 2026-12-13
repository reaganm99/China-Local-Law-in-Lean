import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第十条（节选）　责任人按下列规定分工：（一）村（居）民负责本户住宅庭院、房前屋后、承包或管理使用的田地、山林、池塘等的清洁工作；（二）村（居）民委员会负责村庄区域内巷道、广场、河塘沟渠等公共区域和公共建筑周边的清洁工作；（三）县人民政府是农村公路清洁工作的责任主体，县道、乡道、村道的清洁工作分别由县人民政府交通运输主管部门、乡（镇）人民政府和村（居）民委员会负责组织实施；（四）驻村范围内机关、企事业单位、社会团体及其他组织负责各自办公管理区域的清洁工作；（五）集贸市场、商店、餐馆、饮食摊点等场所的管理者、经营者，负责各自经营范围内的清洁工作；（六）节庆、文体、喜庆、丧葬等活动组织者负责活动产生垃圾的清洁工作；（七）建设工程施工单位负责施工区域的清洁工作；（八）按照上述规定无法确定责任人的，由所在地乡（镇）人民政府、街道办事处依法确定。
按项核对办理规定
-/
def check_2d3b9e49639d_10 : Rule :=
  ⟨"责任人按下列规定分工：", .standard, ["村（居）民负责本户住宅庭院、房前屋后、承包或管理使用的田地、山林、池塘等的清洁工作", "村（居）民委员会负责村庄区域内巷道、广场、河塘沟渠等公共区域和公共建筑周边的清洁工作", "县人民政府是农村公路清洁工作的责任主体，县道、乡道、村道的清洁工作分别由县人民政府交通运输主管部门、乡（镇）人民政府和村（居）民委员会负责组织实施", "驻村范围内机关、企事业单位、社会团体及其他组织负责各自办公管理区域的清洁工作", "集贸市场、商店、餐馆、饮食摊点等场所的管理者、经营者，负责各自经营范围内的清洁工作", "节庆、文体、喜庆、丧葬等活动组织者负责活动产生垃圾的清洁工作", "建设工程施工单位负责施工区域的清洁工作", "按照上述规定无法确定责任人的，由所在地乡（镇）人民政府、街道办事处依法确定"]⟩
theorem rule_2d3b9e49639d_10 (i : Nat) (e : Evidence) :
    review check_2d3b9e49639d_10 i e = positive check_2d3b9e49639d_10.mode ↔
    e.scope check_2d3b9e49639d_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d3b9e49639d_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d3b9e49639d_10 i e
example : tests check_2d3b9e49639d_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四条（节选）　本条例第三条规定范围内的下列事项由市人民代表大会制定地方性法规：（一）规定本市特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）对市人民代表大会的法定职责、议事规则等作出具体规定的；（四）其他应当由市人民代表大会作出规定的。
按项核对地方立法事项
-/
def check_a4c7a87c16d3_4 : Rule :=
  ⟨"本条例第三条规定范围内的下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "对市人民代表大会的法定职责、议事规则等作出具体规定的", "其他应当由市人民代表大会作出规定的"]⟩
theorem rule_a4c7a87c16d3_4 (i : Nat) (e : Evidence) :
    review check_a4c7a87c16d3_4 i e = positive check_a4c7a87c16d3_4.mode ↔
    e.scope check_a4c7a87c16d3_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a4c7a87c16d3_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a4c7a87c16d3_4 i e
example : tests check_a4c7a87c16d3_4 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三十三条（节选）　鼓励单位和个人通过以下方式，依法参与历史文化资源的保护利用：（一）设立博物馆、陈列馆、纪念馆、主题公园、科普基地等；（二）开设非物质文化遗产代表性传承人工作室、传习所等，研究和传承非物质文化遗产；（三）开办文化客栈、民宿；（四）开设传统作坊、传统商铺；（五）制作、展示、推广传统手工艺品；（六）成立公益性组织，开展志愿服务活动；（七）其他保护利用方式。
按项核对政策支持
-/
def check_5a7a2972cd09_33 : Rule :=
  ⟨"鼓励单位和个人通过以下方式，依法参与历史文化资源的保护利用：", .support, ["设立博物馆、陈列馆、纪念馆、主题公园、科普基地等", "开设非物质文化遗产代表性传承人工作室、传习所等，研究和传承非物质文化遗产", "开办文化客栈、民宿", "开设传统作坊、传统商铺", "制作、展示、推广传统手工艺品", "成立公益性组织，开展志愿服务活动", "其他保护利用方式"]⟩
theorem rule_5a7a2972cd09_33 (i : Nat) (e : Evidence) :
    review check_5a7a2972cd09_33 i e = positive check_5a7a2972cd09_33.mode ↔
    e.scope check_5a7a2972cd09_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a7a2972cd09_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5a7a2972cd09_33 i e
example : tests check_5a7a2972cd09_33 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第十七条（节选）　因举办文化、旅游、体育、公益活动或者展销会、交易会等需要设置临时性大型户外广告设施的，设置人应当于活动举行前向市城市管理综合行政执法部门申请办理设置许可，并提交下列材料：（一）临时户外广告设施设置申请表；（二）营业执照或者其他证明主体资格合法有效的文件；（三）举办活动或者交易会、展销会的批准文件；（四）设置位置平面图和效果图；（五）安全承诺书；（六）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_7f7d1a29a307_17 : Rule :=
  ⟨"因举办文化、旅游、体育、公益活动或者展销会、交易会等需要设置临时性大型户外广告设施的，设置人应当于活动举行前向市城市管理综合行政执法部门申请办理设置许可，并提交下列材料：", .duty, ["临时户外广告设施设置申请表", "营业执照或者其他证明主体资格合法有效的文件", "举办活动或者交易会、展销会的批准文件", "设置位置平面图和效果图", "安全承诺书", "法律、法规规定的其他材料"]⟩
theorem rule_7f7d1a29a307_17 (i : Nat) (e : Evidence) :
    review check_7f7d1a29a307_17 i e = positive check_7f7d1a29a307_17.mode ↔
    e.scope check_7f7d1a29a307_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7f7d1a29a307_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7f7d1a29a307_17 i e
example : tests check_7f7d1a29a307_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
