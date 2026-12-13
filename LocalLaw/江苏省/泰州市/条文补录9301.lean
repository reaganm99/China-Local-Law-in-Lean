import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第二十二条（节选）　全民健身场地设施管理维护单位，按照下列规定确定：（一）政府投资建设的公共体育场地设施，由政府及其有关部门确定或者指定的单位负责管理和维护；（二）社会力量投资建设的公共体育场地设施、经营性体育场地设施，由产权单位或者由其指定的单位负责管理和维护；（三）学校的体育场地设施，由学校负责管理和维护；（四）体育主管部门资助建设的体育场地设施，由接收单位负责管理和维护；（五）居民住宅区体育场地设施，由业主共同决定自行管理和维护或者由选聘的物业服务人负责管理和维护；（六）捐赠的体育场地设施，由受捐赠单位负责管理和维护；（七）国家机关、企业事业单位和其他组织内部的体育场地设施，由产权单位负责管理和维护。
按项核对办理规定
-/
def check_213cdfb1590b_22 : Rule :=
  ⟨"全民健身场地设施管理维护单位，按照下列规定确定：", .standard, ["政府投资建设的公共体育场地设施，由政府及其有关部门确定或者指定的单位负责管理和维护", "社会力量投资建设的公共体育场地设施、经营性体育场地设施，由产权单位或者由其指定的单位负责管理和维护", "学校的体育场地设施，由学校负责管理和维护", "体育主管部门资助建设的体育场地设施，由接收单位负责管理和维护", "居民住宅区体育场地设施，由业主共同决定自行管理和维护或者由选聘的物业服务人负责管理和维护", "捐赠的体育场地设施，由受捐赠单位负责管理和维护", "国家机关、企业事业单位和其他组织内部的体育场地设施，由产权单位负责管理和维护"]⟩
theorem rule_213cdfb1590b_22 (i : Nat) (e : Evidence) :
    review check_213cdfb1590b_22 i e = positive check_213cdfb1590b_22.mode ↔
    e.scope check_213cdfb1590b_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_213cdfb1590b_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_213cdfb1590b_22 i e
example : tests check_213cdfb1590b_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第十一条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会制定地方性法规的事项；（二）市人民代表大会及其常务委员会立法制度；（三）本市特别重大事项；（四）市人民代表大会认为应当由其制定地方性法规的事项。
按项核对地方立法事项
-/
def check_d069e9d7b926_11 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会制定地方性法规的事项", "市人民代表大会及其常务委员会立法制度", "本市特别重大事项", "市人民代表大会认为应当由其制定地方性法规的事项"]⟩
theorem rule_d069e9d7b926_11 (i : Nat) (e : Evidence) :
    review check_d069e9d7b926_11 i e = positive check_d069e9d7b926_11.mode ↔
    e.scope check_d069e9d7b926_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d069e9d7b926_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d069e9d7b926_11 i e
example : tests check_d069e9d7b926_11 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第十一条（节选）　下列保护对象应当列入历史文化名城名镇保护名录：（一）泰州、兴化等历史文化名城；（二）海陵区城中、五巷-涵西街、涵东街、渔行水村和姜堰区溱潼镇绿树院-院士旧居等历史文化街区，兴化市东门、北门和泰兴市黄桥镇东片、西片等历史文化街区；（三）溱潼、沙沟、黄桥等历史文化名镇；（四）传统村落；（五）海陵区钟楼巷、八字桥西街、北山寺街和高港区庆元街、姜堰区北大街、兴化市西门等历史地段；（六）文物保护单位和登记的不可移动文物；（七）历史建筑、泰州传统民居和近现代工业遗产；（八）历史地名、商业老字号；（九）历史河道、古护城河、古运河、古桥、古井、古文化遗址、古代石刻、古树名木等历史环境要素；（十）具有地方特色的传统戏剧曲艺、传统技艺、传统民俗等非物质文化遗产和传统产业；（十一）国务院和省、市、县级市人民政府批准公布的其他保护对象。
按项核对办理要求
-/
def check_906544868dc1_11 : Rule :=
  ⟨"下列保护对象应当列入历史文化名城名镇保护名录：", .duty, ["泰州、兴化等历史文化名城", "海陵区城中、五巷-涵西街、涵东街、渔行水村和姜堰区溱潼镇绿树院-院士旧居等历史文化街区，兴化市东门、北门和泰兴市黄桥镇东片、西片等历史文化街区", "溱潼、沙沟、黄桥等历史文化名镇", "传统村落", "海陵区钟楼巷、八字桥西街、北山寺街和高港区庆元街、姜堰区北大街、兴化市西门等历史地段", "文物保护单位和登记的不可移动文物", "历史建筑、泰州传统民居和近现代工业遗产", "历史地名、商业老字号", "历史河道、古护城河、古运河、古桥、古井、古文化遗址、古代石刻、古树名木等历史环境要素", "具有地方特色的传统戏剧曲艺、传统技艺、传统民俗等非物质文化遗产和传统产业", "国务院和省、市、县级市人民政府批准公布的其他保护对象"]⟩
theorem rule_906544868dc1_11 (i : Nat) (e : Evidence) :
    review check_906544868dc1_11 i e = positive check_906544868dc1_11.mode ↔
    e.scope check_906544868dc1_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_906544868dc1_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_906544868dc1_11 i e
example : tests check_906544868dc1_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第九条（节选）　倡导下列文明行为：（一）绿色、低碳生活，节约水、电、油、气等公共资源；（二）出行乘坐公共交通工具，乘坐公交车时主动为老人、儿童、病人、残疾人、孕妇、怀抱婴幼儿的乘客等让座；（三）兴趣和爱好文明、高雅；（四）邻里之间互相尊重、互相帮助；（五）爱护和合理使用公共区域、公用设施设备，主动参与楼院、小区、村庄的绿化、美化活动；（六）关爱孤寡老人、空巢老人、失独家庭、留守儿童、困境儿童、残疾人等特殊群体。
按项核对政策支持
-/
def check_d81e3b84bb66_9 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["绿色、低碳生活，节约水、电、油、气等公共资源", "出行乘坐公共交通工具，乘坐公交车时主动为老人、儿童、病人、残疾人、孕妇、怀抱婴幼儿的乘客等让座", "兴趣和爱好文明、高雅", "邻里之间互相尊重、互相帮助", "爱护和合理使用公共区域、公用设施设备，主动参与楼院、小区、村庄的绿化、美化活动", "关爱孤寡老人、空巢老人、失独家庭、留守儿童、困境儿童、残疾人等特殊群体"]⟩
theorem rule_d81e3b84bb66_9 (i : Nat) (e : Evidence) :
    review check_d81e3b84bb66_9 i e = positive check_d81e3b84bb66_9.mode ↔
    e.scope check_d81e3b84bb66_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d81e3b84bb66_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d81e3b84bb66_9 i e
example : tests check_d81e3b84bb66_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第十七条（节选）　禁止企业事业单位和其他生产经营者通过以下逃避监管的方式排放水污染物：（一）利用蒸发、蒸腾方式排放水污染物；（二）以逃避现场检查为目的的临时停产；（三）以其他方式不正常排放水污染物；（四）法律、法规禁止的其他行为和活动。
按项核对明列禁止
-/
def check_91529792f64c_17 : Rule :=
  ⟨"禁止企业事业单位和其他生产经营者通过以下逃避监管的方式排放水污染物：", .ban, ["利用蒸发、蒸腾方式排放水污染物", "以逃避现场检查为目的的临时停产", "以其他方式不正常排放水污染物", "法律、法规禁止的其他行为和活动"]⟩
theorem rule_91529792f64c_17 (i : Nat) (e : Evidence) :
    review check_91529792f64c_17 i e = positive check_91529792f64c_17.mode ↔
    e.scope check_91529792f64c_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91529792f64c_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91529792f64c_17 i e
example : tests check_91529792f64c_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十二条（节选）　绿化建设责任按照下列规定确定：（一）城市道路绿地、公园绿地的绿化由园林绿化行政主管部门组织建设；（二）公路、铁路、河道等工程建设项目附属绿地的绿化由建设单位负责建设；（三）新建、改建、扩建的居住区绿地和单位附属绿地的绿化，由建设单位负责建设；（四）现有居住区绿地和单位附属绿地的绿化，由居住区管理机构和本单位负责建设；（五）建制镇、农村绿化由乡镇人民政府组织有关单位建设；（六）开发区（园区）、旅游景区的绿化由其管理机构组织建设。
按项核对办理规定
-/
def check_737f61e9ffd7_12 : Rule :=
  ⟨"绿化建设责任按照下列规定确定：", .standard, ["城市道路绿地、公园绿地的绿化由园林绿化行政主管部门组织建设", "公路、铁路、河道等工程建设项目附属绿地的绿化由建设单位负责建设", "新建、改建、扩建的居住区绿地和单位附属绿地的绿化，由建设单位负责建设", "现有居住区绿地和单位附属绿地的绿化，由居住区管理机构和本单位负责建设", "建制镇、农村绿化由乡镇人民政府组织有关单位建设", "开发区（园区）、旅游景区的绿化由其管理机构组织建设"]⟩
theorem rule_737f61e9ffd7_12 (i : Nat) (e : Evidence) :
    review check_737f61e9ffd7_12 i e = positive check_737f61e9ffd7_12.mode ↔
    e.scope check_737f61e9ffd7_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_737f61e9ffd7_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_737f61e9ffd7_12 i e
example : tests check_737f61e9ffd7_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
