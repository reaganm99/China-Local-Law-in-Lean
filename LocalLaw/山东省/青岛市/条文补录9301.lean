import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第七条（节选）　在城市规划区范围内，应当按照下列标准规划设置公办普通中小学校：（一）六至十二万人口区域内设二十四至四十二班规模的高中（各县级市相对集中设置高中学校的，可以根据实际情况调整本项规定的标准）；（二）二至四万人口区域内设十八至三十班规模的初中；（三）一至二万人口区域内设十八至三十班规模的小学。
按项核对办理要求
-/
def check_ac34d7313b31_7 : Rule :=
  ⟨"在城市规划区范围内，应当按照下列标准规划设置公办普通中小学校：", .duty, ["六至十二万人口区域内设二十四至四十二班规模的高中（各县级市相对集中设置高中学校的，可以根据实际情况调整本项规定的标准）", "二至四万人口区域内设十八至三十班规模的初中", "一至二万人口区域内设十八至三十班规模的小学"]⟩
theorem rule_ac34d7313b31_7 (i : Nat) (e : Evidence) :
    review check_ac34d7313b31_7 i e = positive check_ac34d7313b31_7.mode ↔
    e.scope check_ac34d7313b31_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac34d7313b31_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ac34d7313b31_7 i e
example : tests check_ac34d7313b31_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第二十一条（节选）　市人民代表大会常务委员会重点督办的代表建议、批评和意见根据以下情形确定:(一)事关全市经济社会发展或者人民群众普遍关心的重大问题；(二)代表反映比较集中的问题；(三)综合性强、涉及面广、办理难度较大的问题；(四)涉及市人民代表大会常务委员会和市人民政府年度重点工作的问题。
按项核对办理规定
-/
def check_7c242b95790f_21 : Rule :=
  ⟨"市人民代表大会常务委员会重点督办的代表建议、批评和意见根据以下情形确定:", .standard, ["事关全市经济社会发展或者人民群众普遍关心的重大问题", "代表反映比较集中的问题", "综合性强、涉及面广、办理难度较大的问题", "涉及市人民代表大会常务委员会和市人民政府年度重点工作的问题"]⟩
theorem rule_7c242b95790f_21 (i : Nat) (e : Evidence) :
    review check_7c242b95790f_21 i e = positive check_7c242b95790f_21.mode ↔
    e.scope check_7c242b95790f_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c242b95790f_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c242b95790f_21 i e
example : tests check_7c242b95790f_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第二十六条（节选）　承办单位对代表建议、批评和意见按照下列规定办理落实：(一)能够在法定答复期限内办理落实的，应当尽快落实；(二)能够在年内办理落实的，应当在年内予以落实；(三)需要跨年度办理落实的，应当制定工作进度时间表，持续推进落实；(四)不具备条件确实不能办理落实的，应当向代表作出书面解释说明。
按项核对办理规定
-/
def check_7c242b95790f_26 : Rule :=
  ⟨"承办单位对代表建议、批评和意见按照下列规定办理落实：", .standard, ["能够在法定答复期限内办理落实的，应当尽快落实", "能够在年内办理落实的，应当在年内予以落实", "需要跨年度办理落实的，应当制定工作进度时间表，持续推进落实", "不具备条件确实不能办理落实的，应当向代表作出书面解释说明"]⟩
theorem rule_7c242b95790f_26 (i : Nat) (e : Evidence) :
    review check_7c242b95790f_26 i e = positive check_7c242b95790f_26.mode ↔
    e.scope check_7c242b95790f_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c242b95790f_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c242b95790f_26 i e
example : tests check_7c242b95790f_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十五条（节选）　经营者不得利用下列虚假的或者使人误解的价格手段诱骗他人与其交易：（一）在标价签、价目表中标示与实际不符的内容，诱骗消费者或者其他经营者与其交易的；（二）对同一商品或者服务，同时使用两种标价签或者价目表，以低价招徕顾客并以高价进行结算的；（三）使用欺骗性或者误导性的语言、文字、图片、计量单位等标价方式，诱导他人与其交易的；（四）标示的市场最低价、出厂价、批发价、特价、极品价等价格表示无依据或者无从比较的；（五）销售的商品为处理品时，不标示处理品和处理品价格的；（六）采取价外馈赠方式时，不如实标示馈赠物品的品名、数量的；（七）带有价格附加条件时，不标示或者模糊标示附加条件的；（八）虚构原价，虚假优惠折价，谎称降价或者将要提价的；（九）谎称收购、销售价格优惠于其他经营者的收购、销售价格的；（十）对实行市场调节价的商品和服务价格，谎称为政府指导价或者政府定价的；（十一）法律、法规禁止的其他行为。
按项核对明列禁止
-/
def check_236e3f1c5b66_15 : Rule :=
  ⟨"经营者不得利用下列虚假的或者使人误解的价格手段诱骗他人与其交易：", .ban, ["在标价签、价目表中标示与实际不符的内容，诱骗消费者或者其他经营者与其交易的", "对同一商品或者服务，同时使用两种标价签或者价目表，以低价招徕顾客并以高价进行结算的", "使用欺骗性或者误导性的语言、文字、图片、计量单位等标价方式，诱导他人与其交易的", "标示的市场最低价、出厂价、批发价、特价、极品价等价格表示无依据或者无从比较的", "销售的商品为处理品时，不标示处理品和处理品价格的", "采取价外馈赠方式时，不如实标示馈赠物品的品名、数量的", "带有价格附加条件时，不标示或者模糊标示附加条件的", "虚构原价，虚假优惠折价，谎称降价或者将要提价的", "谎称收购、销售价格优惠于其他经营者的收购、销售价格的", "对实行市场调节价的商品和服务价格，谎称为政府指导价或者政府定价的", "法律、法规禁止的其他行为"]⟩
theorem rule_236e3f1c5b66_15 (i : Nat) (e : Evidence) :
    review check_236e3f1c5b66_15 i e = positive check_236e3f1c5b66_15.mode ↔
    e.scope check_236e3f1c5b66_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_236e3f1c5b66_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_236e3f1c5b66_15 i e
example : tests check_236e3f1c5b66_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第五十一条（节选）　对被测房间室温不合格的天数，供热单位应当按照下列标准向用户退还热费：（一）供热温度高于或者等于16℃、低于18℃的，退还热费的20%；（二）供热温度高于或者等于14℃、低于16℃的，退还热费的50%；（三）供热温度低于14℃的，全额退还热费。
按项核对办理要求
-/
def check_9ebeece0cf03_51 : Rule :=
  ⟨"对被测房间室温不合格的天数，供热单位应当按照下列标准向用户退还热费：", .duty, ["供热温度高于或者等于16℃、低于18℃的，退还热费的20%", "供热温度高于或者等于14℃、低于16℃的，退还热费的50%", "供热温度低于14℃的，全额退还热费"]⟩
theorem rule_9ebeece0cf03_51 (i : Nat) (e : Evidence) :
    review check_9ebeece0cf03_51 i e = positive check_9ebeece0cf03_51.mode ↔
    e.scope check_9ebeece0cf03_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9ebeece0cf03_51 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9ebeece0cf03_51 i e
example : tests check_9ebeece0cf03_51 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第十二条（节选）　公共停车场的建设用地使用权按照下列方式供应：（一）非营利性公共停车场，可以通过划拨方式供应；（二）在工业、商业、旅游、娱乐等经营性用地内建设公共停车场的，应当通过招标、拍卖或者挂牌方式供应；（三）对新建独立占地、营利性的公共停车场用地，同一宗用地公告后只有一个意向用地者的，可以通过协议方式供应；（四）法律、法规规定的其他方式。
按项核对办理规定
-/
def check_709e18a77cb9_12 : Rule :=
  ⟨"公共停车场的建设用地使用权按照下列方式供应：", .standard, ["非营利性公共停车场，可以通过划拨方式供应", "在工业、商业、旅游、娱乐等经营性用地内建设公共停车场的，应当通过招标、拍卖或者挂牌方式供应", "对新建独立占地、营利性的公共停车场用地，同一宗用地公告后只有一个意向用地者的，可以通过协议方式供应", "法律、法规规定的其他方式"]⟩
theorem rule_709e18a77cb9_12 (i : Nat) (e : Evidence) :
    review check_709e18a77cb9_12 i e = positive check_709e18a77cb9_12.mode ↔
    e.scope check_709e18a77cb9_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_709e18a77cb9_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_709e18a77cb9_12 i e
example : tests check_709e18a77cb9_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第十八条（节选）　全民健身场地设施管理维护责任单位按照以下规定确定：（一）政府投资建设的公共体育场地设施，由政府及其体育行政部门确定的单位负责；（二）利用体育彩票公益金等资助建设的体育场地设施，由接收单位负责；（三）社会力量投资建设的体育场地设施，由产权人或者其确定的单位负责；（四）捐赠的体育场地设施，由受捐赠单位负责；（五）居民住宅区体育场地设施，按照合同约定或者物业管理法律法规确定；（六）学校的体育场地设施，由学校或者其确定的单位负责；（七）国家机关、企业事业单位、社会组织的体育场地设施，由产权人或者其确定的单位负责。
按项核对办理规定
-/
def check_ee8c890a4a03_18 : Rule :=
  ⟨"全民健身场地设施管理维护责任单位按照以下规定确定：", .standard, ["政府投资建设的公共体育场地设施，由政府及其体育行政部门确定的单位负责", "利用体育彩票公益金等资助建设的体育场地设施，由接收单位负责", "社会力量投资建设的体育场地设施，由产权人或者其确定的单位负责", "捐赠的体育场地设施，由受捐赠单位负责", "居民住宅区体育场地设施，按照合同约定或者物业管理法律法规确定", "学校的体育场地设施，由学校或者其确定的单位负责", "国家机关、企业事业单位、社会组织的体育场地设施，由产权人或者其确定的单位负责"]⟩
theorem rule_ee8c890a4a03_18 (i : Nat) (e : Evidence) :
    review check_ee8c890a4a03_18 i e = positive check_ee8c890a4a03_18.mode ↔
    e.scope check_ee8c890a4a03_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ee8c890a4a03_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ee8c890a4a03_18 i e
example : tests check_ee8c890a4a03_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第九条（节选）　严禁下列损害古树名木的行为:(一)在树上刻划、张贴或悬挂物品;(二)借树木做施工及其他支撑物;(三)攀树、折枝、挖根或剥损树皮;(四)在树冠垂直投影以外三米的范围内,堆放物料、挖坑取土、兴建临时性建筑、倾倒有害污水污物、动用明火或排放烟气;(五)砍伐或擅自移植。
按项核对明列禁止
-/
def check_1a04b8594d5d_9 : Rule :=
  ⟨"严禁下列损害古树名木的行为:", .ban, ["在树上刻划、张贴或悬挂物品", "借树木做施工及其他支撑物", "攀树、折枝、挖根或剥损树皮", "在树冠垂直投影以外三米的范围内,堆放物料、挖坑取土、兴建临时性建筑、倾倒有害污水污物、动用明火或排放烟气", "砍伐或擅自移植"]⟩
theorem rule_1a04b8594d5d_9 (i : Nat) (e : Evidence) :
    review check_1a04b8594d5d_9 i e = positive check_1a04b8594d5d_9.mode ↔
    e.scope check_1a04b8594d5d_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a04b8594d5d_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a04b8594d5d_9 i e
example : tests check_1a04b8594d5d_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第十八条（节选）　被征收房屋的建筑面积，按照以下规定确定：（一）私有房屋以房屋权属证书载明的建筑面积为准；（二）公有房屋以房屋权属证书或者计租表载明的建筑面积为准；（三）无房屋权属证书或者计租表但持有合法建设手续的房屋和计租表上未载明建筑面积的公有房屋，其建筑面积以批准建设文件载明的房屋建筑面积或者以房地产测绘机构实测的建筑面积为准。
按项核对办理规定
-/
def check_a5073362bb07_18 : Rule :=
  ⟨"被征收房屋的建筑面积，按照以下规定确定：", .standard, ["私有房屋以房屋权属证书载明的建筑面积为准", "公有房屋以房屋权属证书或者计租表载明的建筑面积为准", "无房屋权属证书或者计租表但持有合法建设手续的房屋和计租表上未载明建筑面积的公有房屋，其建筑面积以批准建设文件载明的房屋建筑面积或者以房地产测绘机构实测的建筑面积为准"]⟩
theorem rule_a5073362bb07_18 (i : Nat) (e : Evidence) :
    review check_a5073362bb07_18 i e = positive check_a5073362bb07_18.mode ↔
    e.scope check_a5073362bb07_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5073362bb07_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a5073362bb07_18 i e
example : tests check_a5073362bb07_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第十一条（节选）　自然地理实体名称的命名和更名，按下列规定审批：(一)跨市境的，由市民政部门会同有关部门协商并征求所邻市、地意见后提出方案，经市人民政府审核同意后，按有关规定报批；(二)跨区、县级市境的，由市民政部门会同有关部门协商并征求所跨区、县级市人民政府意见后提出方案，报市人民政府审批；(三)区境内的，由当地民政部门会同有关部门提出方案，经本级人民政府审核后，报市人民政府审批；(四)县级市境内的，由当地民政部门会同有关部门提出方案，经县级市人民政府审核同意后，报市民政部门审批。
按项核对办理规定
-/
def check_757790bf5f3e_11 : Rule :=
  ⟨"自然地理实体名称的命名和更名，按下列规定审批：", .standard, ["跨市境的，由市民政部门会同有关部门协商并征求所邻市、地意见后提出方案，经市人民政府审核同意后，按有关规定报批", "跨区、县级市境的，由市民政部门会同有关部门协商并征求所跨区、县级市人民政府意见后提出方案，报市人民政府审批", "区境内的，由当地民政部门会同有关部门提出方案，经本级人民政府审核后，报市人民政府审批", "县级市境内的，由当地民政部门会同有关部门提出方案，经县级市人民政府审核同意后，报市民政部门审批"]⟩
theorem rule_757790bf5f3e_11 (i : Nat) (e : Evidence) :
    review check_757790bf5f3e_11 i e = positive check_757790bf5f3e_11.mode ↔
    e.scope check_757790bf5f3e_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_757790bf5f3e_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_757790bf5f3e_11 i e
example : tests check_757790bf5f3e_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第十二条（节选）　行政区划和居民地名称的命名和更名，按下列规定审批：(一)区、县级市行政区划名称，由市民政部门提出意见，经市人民政府审核后，按有关规定报批；(二)崂山区、黄岛区、城阳区和各县级市的街道办事处、乡（镇）名称，由区、县级市民政部门会同有关部门拟定方案，经本级人民政府审查同意，并经市人民政府审核后，报省人民政府审批；(三)市南区、市北区、四方区、李沧区的街道办事处名称，由区民政部门会同有关部门拟定方案，经本级人民政府审查同意后，报市人民政府审批；(四)居民区、自然村名称，由街道办事处、乡（镇）人民政府提出意见，经区、县级市民政部门会同有关部门审核后，报区、县级市人民政府审批。
按项核对办理规定
-/
def check_757790bf5f3e_12 : Rule :=
  ⟨"行政区划和居民地名称的命名和更名，按下列规定审批：", .standard, ["区、县级市行政区划名称，由市民政部门提出意见，经市人民政府审核后，按有关规定报批", "崂山区、黄岛区、城阳区和各县级市的街道办事处、乡（镇）名称，由区、县级市民政部门会同有关部门拟定方案，经本级人民政府审查同意，并经市人民政府审核后，报省人民政府审批", "市南区、市北区、四方区、李沧区的街道办事处名称，由区民政部门会同有关部门拟定方案，经本级人民政府审查同意后，报市人民政府审批", "居民区、自然村名称，由街道办事处、乡（镇）人民政府提出意见，经区、县级市民政部门会同有关部门审核后，报区、县级市人民政府审批"]⟩
theorem rule_757790bf5f3e_12 (i : Nat) (e : Evidence) :
    review check_757790bf5f3e_12 i e = positive check_757790bf5f3e_12.mode ↔
    e.scope check_757790bf5f3e_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_757790bf5f3e_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_757790bf5f3e_12 i e
example : tests check_757790bf5f3e_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第十三条（节选）　城市道路等市政设施名称的命名和更名，按下列规定审批：(一)市南区、市北区、四方区、李沧区的，由市民政部门会同有关部门提出方案，报市人民政府审批；(二)崂山区、黄岛区、城阳区的，由区民政部门会同有关部门提出方案，经当地人民政府审核后，报市人民政府审批；(三)县级市城区的，由当地民政部门会同有关部门提出方案，报本级人民政府审批；(四)乡（镇）的，由乡（镇）人民政府提出方案，经县级市民政部门审核后，报县级市人民政府审批。
按项核对办理规定
-/
def check_757790bf5f3e_13 : Rule :=
  ⟨"城市道路等市政设施名称的命名和更名，按下列规定审批：", .standard, ["市南区、市北区、四方区、李沧区的，由市民政部门会同有关部门提出方案，报市人民政府审批", "崂山区、黄岛区、城阳区的，由区民政部门会同有关部门提出方案，经当地人民政府审核后，报市人民政府审批", "县级市城区的，由当地民政部门会同有关部门提出方案，报本级人民政府审批", "乡（镇）的，由乡（镇）人民政府提出方案，经县级市民政部门审核后，报县级市人民政府审批"]⟩
theorem rule_757790bf5f3e_13 (i : Nat) (e : Evidence) :
    review check_757790bf5f3e_13 i e = positive check_757790bf5f3e_13.mode ↔
    e.scope check_757790bf5f3e_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_757790bf5f3e_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_757790bf5f3e_13 i e
example : tests check_757790bf5f3e_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二十一条（节选）　设置地名标志应当按下列规定布局：(一)公园、名胜古迹等点状地域至少设置一个地名标志；(二)居民地等面状地域应当视范围大小设置两个或两个以上地名标志；(三)城市道路等线状地域除在起点、终点、交叉口必须设置地名标志外，必要时在适当地段增设地名标志。
按项核对办理要求
-/
def check_757790bf5f3e_21 : Rule :=
  ⟨"设置地名标志应当按下列规定布局：", .duty, ["公园、名胜古迹等点状地域至少设置一个地名标志", "居民地等面状地域应当视范围大小设置两个或两个以上地名标志", "城市道路等线状地域除在起点、终点、交叉口必须设置地名标志外，必要时在适当地段增设地名标志"]⟩
theorem rule_757790bf5f3e_21 (i : Nat) (e : Evidence) :
    review check_757790bf5f3e_21 i e = positive check_757790bf5f3e_21.mode ↔
    e.scope check_757790bf5f3e_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_757790bf5f3e_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_757790bf5f3e_21 i e
example : tests check_757790bf5f3e_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十八条（节选）　在城市、镇规划区内进行下列工程建设，建设单位或者个人应当向城乡规划主管部门申请核发建设工程规划许可证：（一）建筑物、构筑物、道路、桥梁、管线和地下工程；（二）城市雕塑、户外环境设施等工程；（三）建筑物、构筑物外立面工程；（四）法律、法规规定的其他工程。
按项核对办理要求
-/
def check_01de1bcc0d36_28 : Rule :=
  ⟨"在城市、镇规划区内进行下列工程建设，建设单位或者个人应当向城乡规划主管部门申请核发建设工程规划许可证：", .duty, ["建筑物、构筑物、道路、桥梁、管线和地下工程", "城市雕塑、户外环境设施等工程", "建筑物、构筑物外立面工程", "法律、法规规定的其他工程"]⟩
theorem rule_01de1bcc0d36_28 (i : Nat) (e : Evidence) :
    review check_01de1bcc0d36_28 i e = positive check_01de1bcc0d36_28.mode ↔
    e.scope check_01de1bcc0d36_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01de1bcc0d36_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_01de1bcc0d36_28 i e
example : tests check_01de1bcc0d36_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第十二条（节选）　下列事项在报请批准前，应当经城乡规划委员会审议：（一）编制或者修改城市绿地系统规划；（二）划定或者调整城市绿线；（三）改变城市绿地性质；（四）绿地面积达不到规定标准而确需建设的建设项目；（五）重要的城市绿化工程设计方案；（六）涉及城市绿化的其他重大事项。
按项核对办理要求
-/
def check_12abdb80a507_12 : Rule :=
  ⟨"下列事项在报请批准前，应当经城乡规划委员会审议：", .duty, ["编制或者修改城市绿地系统规划", "划定或者调整城市绿线", "改变城市绿地性质", "绿地面积达不到规定标准而确需建设的建设项目", "重要的城市绿化工程设计方案", "涉及城市绿化的其他重大事项"]⟩
theorem rule_12abdb80a507_12 (i : Nat) (e : Evidence) :
    review check_12abdb80a507_12 i e = positive check_12abdb80a507_12.mode ↔
    e.scope check_12abdb80a507_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12abdb80a507_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_12abdb80a507_12 i e
example : tests check_12abdb80a507_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第七条（节选）　用水单位应当按下列程序申报用水计划:(一)用水单位于每月底五日前向其主管部门提报次月的用水计划;(二)用水单位的主管部门于每月底三日前将次月的用水计划汇总上报。
按项核对办理要求
-/
def check_4d2331ec7b76_7 : Rule :=
  ⟨"用水单位应当按下列程序申报用水计划:", .duty, ["用水单位于每月底五日前向其主管部门提报次月的用水计划", "用水单位的主管部门于每月底三日前将次月的用水计划汇总上报"]⟩
theorem rule_4d2331ec7b76_7 (i : Nat) (e : Evidence) :
    review check_4d2331ec7b76_7 i e = positive check_4d2331ec7b76_7.mode ↔
    e.scope check_4d2331ec7b76_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d2331ec7b76_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d2331ec7b76_7 i e
example : tests check_4d2331ec7b76_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第二十五条（节选）　单位和个人符合下列条件之一的,由人民政府给予表彰或奖励:(一)在城市节约用水的科学研究和推广应用节约用水先进技术、先进经验方面有突出贡献的;(二)保护和使用节水型设施、设备、器具成绩突出的;(三)替代水利用成绩显著的;(四)城市节约用水工作有突出成绩的;(五)举报、制止违反本条例的行为,并经查证属实的。
按项核对择一事由
-/
def check_4d2331ec7b76_25 : Rule :=
  ⟨"单位和个人符合下列条件之一的,由人民政府给予表彰或奖励:", .trigger, ["在城市节约用水的科学研究和推广应用节约用水先进技术、先进经验方面有突出贡献的", "保护和使用节水型设施、设备、器具成绩突出的", "替代水利用成绩显著的", "城市节约用水工作有突出成绩的", "举报、制止违反本条例的行为,并经查证属实的"]⟩
theorem rule_4d2331ec7b76_25 (i : Nat) (e : Evidence) :
    review check_4d2331ec7b76_25 i e = positive check_4d2331ec7b76_25.mode ↔
    e.scope check_4d2331ec7b76_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d2331ec7b76_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d2331ec7b76_25 i e
example : tests check_4d2331ec7b76_25 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第十八条（节选）　下列区域内的建设工程，市城乡规划主管部门在规划许可前，应当向市人民代表大会有关专门委员会报告：（一）团岛湾头至王哥庄晓望河入海口的海岸带范围内；（二）历史文化街区的核心保护区内；（三）浮山、太平山山体绿线外延一百米范围内。
按项核对办理要求
-/
def check_f8e0212388ad_18 : Rule :=
  ⟨"下列区域内的建设工程，市城乡规划主管部门在规划许可前，应当向市人民代表大会有关专门委员会报告：", .duty, ["团岛湾头至王哥庄晓望河入海口的海岸带范围内", "历史文化街区的核心保护区内", "浮山、太平山山体绿线外延一百米范围内"]⟩
theorem rule_f8e0212388ad_18 (i : Nat) (e : Evidence) :
    review check_f8e0212388ad_18 i e = positive check_f8e0212388ad_18.mode ↔
    e.scope check_f8e0212388ad_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8e0212388ad_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8e0212388ad_18 i e
example : tests check_f8e0212388ad_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第十八条（节选）　拆迁和建设施工工地，应当遵守下列规定，采取有效措施防治粉尘污染：（一）使用密闭装置输送建筑垃圾，严禁从楼上向下抛撒建筑垃圾或者其他产生扬尘的物品；（二）工地现场周边应当围挡，防止物料、渣土外泄；（三）施工场地的主干道必须硬化，并采取措施防止车辆将泥沙带出施工现场；（四）运输和装卸物料应当防止遗撒或者扬尘；（五）在城市建成区内进行建设施工，应当按规定使用成品混凝土。
按项核对办理要求
-/
def check_1f8d1c09cb9c_18 : Rule :=
  ⟨"拆迁和建设施工工地，应当遵守下列规定，采取有效措施防治粉尘污染：", .duty, ["使用密闭装置输送建筑垃圾，严禁从楼上向下抛撒建筑垃圾或者其他产生扬尘的物品", "工地现场周边应当围挡，防止物料、渣土外泄", "施工场地的主干道必须硬化，并采取措施防止车辆将泥沙带出施工现场", "运输和装卸物料应当防止遗撒或者扬尘", "在城市建成区内进行建设施工，应当按规定使用成品混凝土"]⟩
theorem rule_1f8d1c09cb9c_18 (i : Nat) (e : Evidence) :
    review check_1f8d1c09cb9c_18 i e = positive check_1f8d1c09cb9c_18.mode ↔
    e.scope check_1f8d1c09cb9c_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f8d1c09cb9c_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f8d1c09cb9c_18 i e
example : tests check_1f8d1c09cb9c_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第十五条（节选）　参加事业单位社会基本养老保险的中小学教师达到法定年龄退休时,具有下列情形之一的,其基本养老金按照档案工资的百分之百计发:(一)从事教育教学工作男满三十年、女满二十五年的;(二)从事教育教学工作满二十五年、获得市(地)级以上人民政府或者市(地)级以上教育行政部门与人事部门联合授予的教育教学方面荣誉称号的。
按项核对择一事由
-/
def check_95d79d4d917f_15 : Rule :=
  ⟨"参加事业单位社会基本养老保险的中小学教师达到法定年龄退休时,具有下列情形之一的,其基本养老金按照档案工资的百分之百计发:", .trigger, ["从事教育教学工作男满三十年、女满二十五年的", "从事教育教学工作满二十五年、获得市(地)级以上人民政府或者市(地)级以上教育行政部门与人事部门联合授予的教育教学方面荣誉称号的"]⟩
theorem rule_95d79d4d917f_15 (i : Nat) (e : Evidence) :
    review check_95d79d4d917f_15 i e = positive check_95d79d4d917f_15.mode ↔
    e.scope check_95d79d4d917f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95d79d4d917f_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95d79d4d917f_15 i e
example : tests check_95d79d4d917f_15 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第十八条（节选）　其中，下列建设项目，风景区管理机构应当提请崂山风景名胜区管理委员会审议：（一）一级保护区内的新建、扩建项目；（二）二级保护区内的重大项目；（三）建设地标性建筑物、构筑物；（四）重要景观、景点周边的建设项目；（五）崂山风景名胜区管理委员会确定的其他项目。
按项核对办理要求
-/
def check_2825c2053589_18 : Rule :=
  ⟨"其中，下列建设项目，风景区管理机构应当提请崂山风景名胜区管理委员会审议：", .duty, ["一级保护区内的新建、扩建项目", "二级保护区内的重大项目", "建设地标性建筑物、构筑物", "重要景观、景点周边的建设项目", "崂山风景名胜区管理委员会确定的其他项目"]⟩
theorem rule_2825c2053589_18 (i : Nat) (e : Evidence) :
    review check_2825c2053589_18 i e = positive check_2825c2053589_18.mode ↔
    e.scope check_2825c2053589_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2825c2053589_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2825c2053589_18 i e
example : tests check_2825c2053589_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第二十九条（节选）　在风景区内从事下列活动，应当经风景区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）因科学研究、文化交流等采集物种、标本；（二）张贴、悬挂户外广告；（三）设置户外广告设施、牌匾等；（四）举办大型游乐等活动；（五）设置穿越景区上空的游览航线；（六）利用景物、景点拍摄电影、电视；（七）捶拓碑碣石刻；（八）其他可能影响生态和景观的活动。
按项核对办理要求
-/
def check_2825c2053589_29 : Rule :=
  ⟨"在风景区内从事下列活动，应当经风景区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["因科学研究、文化交流等采集物种、标本", "张贴、悬挂户外广告", "设置户外广告设施、牌匾等", "举办大型游乐等活动", "设置穿越景区上空的游览航线", "利用景物、景点拍摄电影、电视", "捶拓碑碣石刻", "其他可能影响生态和景观的活动"]⟩
theorem rule_2825c2053589_29 (i : Nat) (e : Evidence) :
    review check_2825c2053589_29 i e = positive check_2825c2053589_29.mode ↔
    e.scope check_2825c2053589_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2825c2053589_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2825c2053589_29 i e
example : tests check_2825c2053589_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第十四条（节选）　有下列情形之一的,有关主管部门或单位应当及时向市或区(市)档案行政管理部门提供信息:(一)行政区划的变动;(二)市、区(市)直属单位的建立、变更或者撤销;(三)列入市、区(市)的重点建设项目、重大科学技术研究和技术改造项目以及有关普查项目的立项;(四)市、区(市)及其所属部门举办或承办的具有重大影响的活动;(五)辖区内发生的重大事件;(六)档案行政管理部门认为应当提供信息的其他事项。
按项核对择一事由
-/
def check_51c366a4ef51_14 : Rule :=
  ⟨"有下列情形之一的,有关主管部门或单位应当及时向市或区(市)档案行政管理部门提供信息:", .trigger, ["行政区划的变动", "市、区(市)直属单位的建立、变更或者撤销", "列入市、区(市)的重点建设项目、重大科学技术研究和技术改造项目以及有关普查项目的立项", "市、区(市)及其所属部门举办或承办的具有重大影响的活动", "辖区内发生的重大事件", "档案行政管理部门认为应当提供信息的其他事项"]⟩
theorem rule_51c366a4ef51_14 (i : Nat) (e : Evidence) :
    review check_51c366a4ef51_14 i e = positive check_51c366a4ef51_14.mode ↔
    e.scope check_51c366a4ef51_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51c366a4ef51_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51c366a4ef51_14 i e
example : tests check_51c366a4ef51_14 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第十八条（节选）　有关单位应当按照下列规定向档案馆移交档案:(一)列入综合档案馆收集范围的档案,自档案形成之日起满十年向市、区(市)综合档案馆移交;(二)列入专门档案馆收集范围的档案,自项目结束之日起一年内向专门档案馆移交;(三)列入部门档案馆或者企业、事业单位档案馆收集范围的档案,于形成的次年六月底以前向部门档案馆或者企业、事业单位档案馆移交。
按项核对办理要求
-/
def check_51c366a4ef51_18 : Rule :=
  ⟨"有关单位应当按照下列规定向档案馆移交档案:", .duty, ["列入综合档案馆收集范围的档案,自档案形成之日起满十年向市、区(市)综合档案馆移交", "列入专门档案馆收集范围的档案,自项目结束之日起一年内向专门档案馆移交", "列入部门档案馆或者企业、事业单位档案馆收集范围的档案,于形成的次年六月底以前向部门档案馆或者企业、事业单位档案馆移交"]⟩
theorem rule_51c366a4ef51_18 (i : Nat) (e : Evidence) :
    review check_51c366a4ef51_18 i e = positive check_51c366a4ef51_18.mode ↔
    e.scope check_51c366a4ef51_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51c366a4ef51_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51c366a4ef51_18 i e
example : tests check_51c366a4ef51_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十二条（节选）　国有企业、事业单位的产权变动时,其档案应当按有关规定做以下处理:(一)向综合档案馆移交;(二)向其主管部门移交;(三)由指定的单位代为保管;(四)依法转让。
按项核对办理要求
-/
def check_51c366a4ef51_22 : Rule :=
  ⟨"国有企业、事业单位的产权变动时,其档案应当按有关规定做以下处理:", .duty, ["向综合档案馆移交", "向其主管部门移交", "由指定的单位代为保管", "依法转让"]⟩
theorem rule_51c366a4ef51_22 (i : Nat) (e : Evidence) :
    review check_51c366a4ef51_22 i e = positive check_51c366a4ef51_22.mode ↔
    e.scope check_51c366a4ef51_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51c366a4ef51_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51c366a4ef51_22 i e
example : tests check_51c366a4ef51_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第三十九条（节选）　有下列情形之一的,由市、区(市)人民政府、档案行政管理部门以及有关主管部门给予表彰或奖励:(一)将珍贵档案捐献给国家的;(二)在档案科学研究方面做出重要贡献的;(三)为保护国家档案安全做出突出成绩的;(四)对档案的收集、管理和利用做出显著成绩的;(五)同违反档案法律、法规的行为做斗争表现突出的。
按项核对择一事由
-/
def check_51c366a4ef51_39 : Rule :=
  ⟨"有下列情形之一的,由市、区(市)人民政府、档案行政管理部门以及有关主管部门给予表彰或奖励:", .trigger, ["将珍贵档案捐献给国家的", "在档案科学研究方面做出重要贡献的", "为保护国家档案安全做出突出成绩的", "对档案的收集、管理和利用做出显著成绩的", "同违反档案法律、法规的行为做斗争表现突出的"]⟩
theorem rule_51c366a4ef51_39 (i : Nat) (e : Evidence) :
    review check_51c366a4ef51_39 i e = positive check_51c366a4ef51_39.mode ↔
    e.scope check_51c366a4ef51_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51c366a4ef51_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51c366a4ef51_39 i e
example : tests check_51c366a4ef51_39 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第七条（节选）　使用海域、滩涂从事养殖生产的单位和个人,应当持下列材料向海域、滩涂所在地的渔业行政主管部门申请领取养殖证:（一）养殖申请书;（二）海域、滩涂开发使用情况证明材料;（三）海域、滩涂界至图;（四）在海岸带范围内从事养殖生产需设置建筑物、构筑物的,应当提交规划行政主管部门的批准文件。
按项核对办理要求
-/
def check_0072a0012f50_7 : Rule :=
  ⟨"使用海域、滩涂从事养殖生产的单位和个人,应当持下列材料向海域、滩涂所在地的渔业行政主管部门申请领取养殖证:", .duty, ["养殖申请书", "海域、滩涂开发使用情况证明材料", "海域、滩涂界至图", "在海岸带范围内从事养殖生产需设置建筑物、构筑物的,应当提交规划行政主管部门的批准文件"]⟩
theorem rule_0072a0012f50_7 (i : Nat) (e : Evidence) :
    review check_0072a0012f50_7 i e = positive check_0072a0012f50_7.mode ↔
    e.scope check_0072a0012f50_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0072a0012f50_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0072a0012f50_7 i e
example : tests check_0072a0012f50_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十七条（节选）　从事捕捞作业的单位和个人,应当持下列材料向其所在地渔业行政主管部门申请捕捞许可证:（一）捕捞许可申请书;（二）渔业船网工具指标批准书;（三）户籍证明或者营业执照。
按项核对办理要求
-/
def check_0072a0012f50_17 : Rule :=
  ⟨"从事捕捞作业的单位和个人,应当持下列材料向其所在地渔业行政主管部门申请捕捞许可证:", .duty, ["捕捞许可申请书", "渔业船网工具指标批准书", "户籍证明或者营业执照"]⟩
theorem rule_0072a0012f50_17 (i : Nat) (e : Evidence) :
    review check_0072a0012f50_17 i e = positive check_0072a0012f50_17.mode ↔
    e.scope check_0072a0012f50_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0072a0012f50_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0072a0012f50_17 i e
example : tests check_0072a0012f50_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第四十九条（节选）　建设单位应当在街道办事处（镇人民政府）的监督下，向前期物业服务企业移交物业服务用房和下列资料：（一）物业管理区域划分相关文件；（二）竣工总平面图，单体建筑、结构、设备的竣工图，配套设施、地下管线工程竣工图等竣工验收资料；（三）设施设备的安装、使用和维护保养等技术资料；（四）物业质量保修文件和物业使用说明文件；（五）业主名册；（六）物业管理必需的其他资料。
按项核对办理要求
-/
def check_8eaa158c8689_49 : Rule :=
  ⟨"建设单位应当在街道办事处（镇人民政府）的监督下，向前期物业服务企业移交物业服务用房和下列资料：", .duty, ["物业管理区域划分相关文件", "竣工总平面图，单体建筑、结构、设备的竣工图，配套设施、地下管线工程竣工图等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "业主名册", "物业管理必需的其他资料"]⟩
theorem rule_8eaa158c8689_49 (i : Nat) (e : Evidence) :
    review check_8eaa158c8689_49 i e = positive check_8eaa158c8689_49.mode ↔
    e.scope check_8eaa158c8689_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8eaa158c8689_49 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8eaa158c8689_49 i e
example : tests check_8eaa158c8689_49 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第十九条（节选）　市人民政府财政部门和相关部门应当予以配合，并提供下列相关资料：（一）部门预算编制实施意见;（二）部门预算编制的定额标准；（三）部门预算草案,包括编制说明,部门机构及人员、资产负债情况,上一年度预算执行情况,当年预算收支安排,结余结转资金安排使用情况；（四）部门重大项目支出数额、立项依据和项目预期绩效；（五）部门预算编制的其他相关资料。
按项核对办理要求
-/
def check_b6efe121ab1a_19 : Rule :=
  ⟨"市人民政府财政部门和相关部门应当予以配合，并提供下列相关资料：", .duty, ["部门预算编制实施意见", "部门预算编制的定额标准", "部门预算草案,包括编制说明,部门机构及人员、资产负债情况,上一年度预算执行情况,当年预算收支安排,结余结转资金安排使用情况", "部门重大项目支出数额、立项依据和项目预期绩效", "部门预算编制的其他相关资料"]⟩
theorem rule_b6efe121ab1a_19 (i : Nat) (e : Evidence) :
    review check_b6efe121ab1a_19 i e = positive check_b6efe121ab1a_19.mode ↔
    e.scope check_b6efe121ab1a_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6efe121ab1a_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6efe121ab1a_19 i e
example : tests check_b6efe121ab1a_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十条（节选）　对预算执行情况重点监督下列内容：（一）市人民代表大会及其常务委员会关于预算决议、决定执行情况；（二）预算收入执行情况及依法征收情况；（三）预算支出执行情况及支出政策实施情况；（四）重点支出及重大投资项目资金拨付、使用和绩效情况；（五）部门预算的执行和绩效管理情况；（六）结转、结余资金统筹使用情况；（七）预备费及预算稳定调节基金使用情况；（八）社会保险等专项预算资金收支管理情况；（九）上级财政转移支付资金的安排和使用及向下级财政转移支付情况；（十）政府债务的规模、结构、使用、偿还等情况；（十一）政府采购预算执行情况，政府购买服务预算管理情况；（十二）其他与预算执行相关的重要事项。
按项核对审议与决定事项
-/
def check_b6efe121ab1a_30 : Rule :=
  ⟨"对预算执行情况重点监督下列内容：", .agenda, ["市人民代表大会及其常务委员会关于预算决议、决定执行情况", "预算收入执行情况及依法征收情况", "预算支出执行情况及支出政策实施情况", "重点支出及重大投资项目资金拨付、使用和绩效情况", "部门预算的执行和绩效管理情况", "结转、结余资金统筹使用情况", "预备费及预算稳定调节基金使用情况", "社会保险等专项预算资金收支管理情况", "上级财政转移支付资金的安排和使用及向下级财政转移支付情况", "政府债务的规模、结构、使用、偿还等情况", "政府采购预算执行情况，政府购买服务预算管理情况", "其他与预算执行相关的重要事项"]⟩
theorem rule_b6efe121ab1a_30 (i : Nat) (e : Evidence) :
    review check_b6efe121ab1a_30 i e = positive check_b6efe121ab1a_30.mode ↔
    e.scope check_b6efe121ab1a_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6efe121ab1a_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6efe121ab1a_30 i e
example : tests check_b6efe121ab1a_30 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十七条（节选）　对预算调整方案重点审查下列内容：（一）提出预算调整的理由和依据是否符合预算法等法律、法规的规定；（二）预算调整方案是否完整、细化；（三）预算调整的项目和数额是否符合本市经济社会发展实际；（四）预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源；（五）预算调整提出增加举借债务的，是否符合国家债务限额管理的规定，是否有切实可行的偿还计划和稳定的偿还资金来源；（六）执行预算调整方案的措施是否具体、可行；（七）与预算调整有关重要事项的说明是否清晰；（八）其他需要重点审查的内容。
按项核对审议与决定事项
-/
def check_b6efe121ab1a_37 : Rule :=
  ⟨"对预算调整方案重点审查下列内容：", .agenda, ["提出预算调整的理由和依据是否符合预算法等法律、法规的规定", "预算调整方案是否完整、细化", "预算调整的项目和数额是否符合本市经济社会发展实际", "预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源", "预算调整提出增加举借债务的，是否符合国家债务限额管理的规定，是否有切实可行的偿还计划和稳定的偿还资金来源", "执行预算调整方案的措施是否具体、可行", "与预算调整有关重要事项的说明是否清晰", "其他需要重点审查的内容"]⟩
theorem rule_b6efe121ab1a_37 (i : Nat) (e : Evidence) :
    review check_b6efe121ab1a_37 i e = positive check_b6efe121ab1a_37.mode ↔
    e.scope check_b6efe121ab1a_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6efe121ab1a_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6efe121ab1a_37 i e
example : tests check_b6efe121ab1a_37 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第四十三条（节选）　对市级决算草案重点审查下列内容：（一）预算收入情况，税收收入与非税收入占比情况；（二）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（三）结转资金的使用情况，资金结余情况；（四）市级预算调整及执行情况；（五）财政转移支付安排执行情况，转移支付项目开展绩效评价情况；（六）经批准举借债务的规模、结构、使用、偿还等情况；（七）市级预备费使用情况，超收收入安排情况，预算稳定调节基金的规模和使用情况；（八）市人民代表大会批准的预算决议落实情况；（九）其他与决算有关的重要情况。
按项核对审议与决定事项
-/
def check_b6efe121ab1a_43 : Rule :=
  ⟨"对市级决算草案重点审查下列内容：", .agenda, ["预算收入情况，税收收入与非税收入占比情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "结转资金的使用情况，资金结余情况", "市级预算调整及执行情况", "财政转移支付安排执行情况，转移支付项目开展绩效评价情况", "经批准举借债务的规模、结构、使用、偿还等情况", "市级预备费使用情况，超收收入安排情况，预算稳定调节基金的规模和使用情况", "市人民代表大会批准的预算决议落实情况", "其他与决算有关的重要情况"]⟩
theorem rule_b6efe121ab1a_43 (i : Nat) (e : Evidence) :
    review check_b6efe121ab1a_43 i e = positive check_b6efe121ab1a_43.mode ↔
    e.scope check_b6efe121ab1a_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6efe121ab1a_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6efe121ab1a_43 i e
example : tests check_b6efe121ab1a_43 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
