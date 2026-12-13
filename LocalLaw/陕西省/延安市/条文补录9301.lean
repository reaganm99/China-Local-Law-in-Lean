import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：（一）为执行法律、行政法规、省地方性法规的规定作出具体规定的事项；（二）法律规定由市人民代表大会或者市人民代表大会常务委员会作出规定的事项；（三）属于地方性事务需要制定地方性法规的事项；（四）除《中华人民共和国立法法》第十一条规定的事项外，国家、本省尚未制定法律或者法规，需要先行制定地方性法规的事项。
按项核对地方立法事项
-/
def check_eda75d09a9c1_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规、省地方性法规的规定作出具体规定的事项", "法律规定由市人民代表大会或者市人民代表大会常务委员会作出规定的事项", "属于地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第十一条规定的事项外，国家、本省尚未制定法律或者法规，需要先行制定地方性法规的事项"]⟩
theorem rule_eda75d09a9c1_7 (i : Nat) (e : Evidence) :
    review check_eda75d09a9c1_7 i e = positive check_eda75d09a9c1_7.mode ↔
    e.scope check_eda75d09a9c1_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eda75d09a9c1_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eda75d09a9c1_7 i e
example : tests check_eda75d09a9c1_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第八条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权的事项；（三）本市行政区域内特别重大的事项。
按项核对地方立法事项
-/
def check_eda75d09a9c1_8 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权的事项", "本市行政区域内特别重大的事项"]⟩
theorem rule_eda75d09a9c1_8 (i : Nat) (e : Evidence) :
    review check_eda75d09a9c1_8 i e = positive check_eda75d09a9c1_8.mode ↔
    e.scope check_eda75d09a9c1_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eda75d09a9c1_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eda75d09a9c1_8 i e
example : tests check_eda75d09a9c1_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十条（节选）　市、县（市、区）文化和旅游主管部门根据需要采取下列措施，支持安塞腰鼓代表性传承人开展传承、传播活动：（一）提供必要的传承场所；（二）提供必要的经费，资助其开展授徒、传艺、交流等活动；（三）支持其参加社会公益性活动；（四）支持其开展传承、传播活动的其他措施。
按项核对政策支持
-/
def check_dc808ef86621_10 : Rule :=
  ⟨"市、县（市、区）文化和旅游主管部门根据需要采取下列措施，支持安塞腰鼓代表性传承人开展传承、传播活动：", .support, ["提供必要的传承场所", "提供必要的经费，资助其开展授徒、传艺、交流等活动", "支持其参加社会公益性活动", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_dc808ef86621_10 (i : Nat) (e : Evidence) :
    review check_dc808ef86621_10 i e = positive check_dc808ef86621_10.mode ↔
    e.scope check_dc808ef86621_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc808ef86621_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc808ef86621_10 i e
example : tests check_dc808ef86621_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第八条（节选）　在维护公共场所秩序方面，自觉遵守下列行为规范：（一）着装整洁，言行得体；（二）等候服务时依次排队，文明礼让；（三）上下楼梯靠右侧通行，乘坐电梯先下后上；（四）观看文艺演出、体育比赛等活动时，遵守现场秩序，尊重演职人员，文明喝彩；（五）开展庆典、营销、娱乐、健身等活动，应当合理选择场地、设备和时间，不得干扰他人正常工作生活，爱护并合理使用公共设施；（六）遵守图书馆、博物馆、纪念馆、影剧院等公共场所规定，保持安静；（七）使用手机等电子设备时，按照规定保持静音或者控制外放音量；（八）其他行为规范。
按项核对办理规定
-/
def check_ba56def81081_8 : Rule :=
  ⟨"在维护公共场所秩序方面，自觉遵守下列行为规范：", .standard, ["着装整洁，言行得体", "等候服务时依次排队，文明礼让", "上下楼梯靠右侧通行，乘坐电梯先下后上", "观看文艺演出、体育比赛等活动时，遵守现场秩序，尊重演职人员，文明喝彩", "开展庆典、营销、娱乐、健身等活动，应当合理选择场地、设备和时间，不得干扰他人正常工作生活，爱护并合理使用公共设施", "遵守图书馆、博物馆、纪念馆、影剧院等公共场所规定，保持安静", "使用手机等电子设备时，按照规定保持静音或者控制外放音量", "其他行为规范"]⟩
theorem rule_ba56def81081_8 (i : Nat) (e : Evidence) :
    review check_ba56def81081_8 i e = positive check_ba56def81081_8.mode ↔
    e.scope check_ba56def81081_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba56def81081_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba56def81081_8 i e
example : tests check_ba56def81081_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第十一条（节选）　在维护旅游文明方面，自觉遵守下列行为规范：（一）爱护革命旧址、英雄烈士纪念设施等红色文化资源；（二）爱护文物古迹以及其他重要历史文化遗产、风景名胜等文化旅游资源；（三）遵守景区管理，爱护景区公共设施，保护生态环境；（四）尊重当地风俗习惯和宗教信仰；（五）其他行为规范。
按项核对办理规定
-/
def check_ba56def81081_11 : Rule :=
  ⟨"在维护旅游文明方面，自觉遵守下列行为规范：", .standard, ["爱护革命旧址、英雄烈士纪念设施等红色文化资源", "爱护文物古迹以及其他重要历史文化遗产、风景名胜等文化旅游资源", "遵守景区管理，爱护景区公共设施，保护生态环境", "尊重当地风俗习惯和宗教信仰", "其他行为规范"]⟩
theorem rule_ba56def81081_11 (i : Nat) (e : Evidence) :
    review check_ba56def81081_11 i e = positive check_ba56def81081_11.mode ↔
    e.scope check_ba56def81081_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba56def81081_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba56def81081_11 i e
example : tests check_ba56def81081_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第十二条（节选）　在维护城乡社区公共文明方面，自觉遵守下列行为规范：（一）遵守村规民约、居民公约，配合村民委员会、居民委员会、物业服务单位依法依规开展工作；（二）邻里和睦相处、互敬互助，依法依规、友善处理矛盾纠纷；（三）在室内使用电器、乐器或者进行其他娱乐、体育锻炼活动时，应当遵守有关规定，采取有效措施，避免干扰周边居民正常生活；（四）合理使用公共区域，爱护公用设施，规范停放各类交通工具；（五）关爱空巢老人、留守儿童、残疾人等特殊群体；（六）其他行为规范。
按项核对办理规定
-/
def check_ba56def81081_12 : Rule :=
  ⟨"在维护城乡社区公共文明方面，自觉遵守下列行为规范：", .standard, ["遵守村规民约、居民公约，配合村民委员会、居民委员会、物业服务单位依法依规开展工作", "邻里和睦相处、互敬互助，依法依规、友善处理矛盾纠纷", "在室内使用电器、乐器或者进行其他娱乐、体育锻炼活动时，应当遵守有关规定，采取有效措施，避免干扰周边居民正常生活", "合理使用公共区域，爱护公用设施，规范停放各类交通工具", "关爱空巢老人、留守儿童、残疾人等特殊群体", "其他行为规范"]⟩
theorem rule_ba56def81081_12 (i : Nat) (e : Evidence) :
    review check_ba56def81081_12 i e = positive check_ba56def81081_12.mode ↔
    e.scope check_ba56def81081_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba56def81081_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba56def81081_12 i e
example : tests check_ba56def81081_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第十四条（节选）　在维护校园文明方面，自觉遵守下列行为规范：（一）坚持立德树人，坚持用延安精神教书育人，促进学生德智体美劳全面发展；（二）爱护教学设施，遵守教学秩序，营造有序、安全的校园及周边环境；（三）教育工作者应当加强师德修养，着装得体，文明教学，关爱学生，尊重学生人格尊严；（四）学生应当践行文明礼仪，尊重教师，团结同学，互帮互助，自觉抵制校园欺凌行为；（五）其他行为规范。
按项核对办理规定
-/
def check_ba56def81081_14 : Rule :=
  ⟨"在维护校园文明方面，自觉遵守下列行为规范：", .standard, ["坚持立德树人，坚持用延安精神教书育人，促进学生德智体美劳全面发展", "爱护教学设施，遵守教学秩序，营造有序、安全的校园及周边环境", "教育工作者应当加强师德修养，着装得体，文明教学，关爱学生，尊重学生人格尊严", "学生应当践行文明礼仪，尊重教师，团结同学，互帮互助，自觉抵制校园欺凌行为", "其他行为规范"]⟩
theorem rule_ba56def81081_14 (i : Nat) (e : Evidence) :
    review check_ba56def81081_14 i e = positive check_ba56def81081_14.mode ↔
    e.scope check_ba56def81081_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba56def81081_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba56def81081_14 i e
example : tests check_ba56def81081_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第十六条（节选）　在维护市场文明方面，自觉遵守下列行为规范：（一）商场、超市等经营者应当诚信经营，明码实价，买卖公平，信守承诺，不以次充好、缺斤少两；（二）不虚假宣传，杜绝虚假广告；（三）不得设定不公平、不合理的交易条件，不得强制交易；（四）集市贸易市场布局合理，设施齐全，经营规范，并设有管理机构或者投诉电话提示牌；（五）文化娱乐场所不得提供低俗产品和服务；（六）其他行为规范。
按项核对办理规定
-/
def check_ba56def81081_16 : Rule :=
  ⟨"在维护市场文明方面，自觉遵守下列行为规范：", .standard, ["商场、超市等经营者应当诚信经营，明码实价，买卖公平，信守承诺，不以次充好、缺斤少两", "不虚假宣传，杜绝虚假广告", "不得设定不公平、不合理的交易条件，不得强制交易", "集市贸易市场布局合理，设施齐全，经营规范，并设有管理机构或者投诉电话提示牌", "文化娱乐场所不得提供低俗产品和服务", "其他行为规范"]⟩
theorem rule_ba56def81081_16 (i : Nat) (e : Evidence) :
    review check_ba56def81081_16 i e = positive check_ba56def81081_16.mode ↔
    e.scope check_ba56def81081_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba56def81081_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba56def81081_16 i e
example : tests check_ba56def81081_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第二十条（节选）　在践行健康环保生活、绿色发展理念方面，鼓励和倡导下列行为规范：（一）节约水、电、气等能源资源，购买使用节能电器、节水器具等绿色产品；（二）选择公共交通工具、非机动车、步行等绿色出行方式；（三）积极参加植树造林、护林、养绿护绿等活动，使用可循环利用产品，减少和避免使用一次性用品；（四）爱惜粮食，合理消费，文明用餐，避免餐饮浪费；（五）聚餐时使用公筷公勺；（六）其他行为规范。
按项核对政策支持
-/
def check_ba56def81081_20 : Rule :=
  ⟨"在践行健康环保生活、绿色发展理念方面，鼓励和倡导下列行为规范：", .support, ["节约水、电、气等能源资源，购买使用节能电器、节水器具等绿色产品", "选择公共交通工具、非机动车、步行等绿色出行方式", "积极参加植树造林、护林、养绿护绿等活动，使用可循环利用产品，减少和避免使用一次性用品", "爱惜粮食，合理消费，文明用餐，避免餐饮浪费", "聚餐时使用公筷公勺", "其他行为规范"]⟩
theorem rule_ba56def81081_20 (i : Nat) (e : Evidence) :
    review check_ba56def81081_20 i e = positive check_ba56def81081_20.mode ↔
    e.scope check_ba56def81081_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba56def81081_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba56def81081_20 i e
example : tests check_ba56def81081_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十三条（节选）　市、县（市、区）人民政府及其有关部门应当科学规划、合理布局、逐步完善下列公共服务设施：（一）道路、公交站亭、停车位、交通标志等交通设施；（二）非机动车道、人行横道、过街天桥、地下通道、绿化照明、停车场、充电桩等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）公共厕所、垃圾中转站、污水处理厂等环卫设施；（五）体育场（馆）、图书馆、影剧院、爱国主义教育基地、母婴室等公共文化服务设施；（六）公园、广场、社区、居民区等场所或者区域休闲健身娱乐设施；（七）广告栏、宣传栏等公益广告宣传设施；（八）与促进文明行为有关的其他设施。
按项核对办理要求
-/
def check_ba56def81081_33 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当科学规划、合理布局、逐步完善下列公共服务设施：", .duty, ["道路、公交站亭、停车位、交通标志等交通设施", "非机动车道、人行横道、过街天桥、地下通道、绿化照明、停车场、充电桩等市政设施", "盲道、坡道、电梯等无障碍设施", "公共厕所、垃圾中转站、污水处理厂等环卫设施", "体育场（馆）、图书馆、影剧院、爱国主义教育基地、母婴室等公共文化服务设施", "公园、广场、社区、居民区等场所或者区域休闲健身娱乐设施", "广告栏、宣传栏等公益广告宣传设施", "与促进文明行为有关的其他设施"]⟩
theorem rule_ba56def81081_33 (i : Nat) (e : Evidence) :
    review check_ba56def81081_33 i e = positive check_ba56def81081_33.mode ↔
    e.scope check_ba56def81081_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba56def81081_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba56def81081_33 i e
example : tests check_ba56def81081_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第九条（节选）　新建、改建、扩建项目的立项、规划、建设、验收、管理应当符合海绵城市建设要求，并按照下列规定配套建设海绵城市设施：（一）建筑与小区按照低影响开发要求，规划建设雨水系统，提高对雨水的积存和滞蓄能力；（二）公园和绿地采取低影响开发措施，消纳自身雨水，为滞蓄周边区域雨水提供空间；（三）改变道路、广场和停车场等场所的雨水快排、直排方式，增强绿色空间对雨水的消纳功能；（四）城市排水防涝工程实施雨污分流，科学布局雨水调蓄利用设施，建设行泄通道，提高内涝防治水平；（五）城市坑塘、河湖、湿地等水体治理注重恢复和保护水系的自然连通，增强水体流动性，提高雨洪径流的调蓄调配能力；（六）公共服务设施减少硬质铺装面积，配套建设雨水收集利用设施；（七）工矿、企业厂区建设雨水收集、净化、蓄存和利用设施；（八）其他建设项目应当结合项目特点配套建设海绵城市设施。
按项核对办理要求
-/
def check_4c81fa3ef5d0_9 : Rule :=
  ⟨"新建、改建、扩建项目的立项、规划、建设、验收、管理应当符合海绵城市建设要求，并按照下列规定配套建设海绵城市设施：", .duty, ["建筑与小区按照低影响开发要求，规划建设雨水系统，提高对雨水的积存和滞蓄能力", "公园和绿地采取低影响开发措施，消纳自身雨水，为滞蓄周边区域雨水提供空间", "改变道路、广场和停车场等场所的雨水快排、直排方式，增强绿色空间对雨水的消纳功能", "城市排水防涝工程实施雨污分流，科学布局雨水调蓄利用设施，建设行泄通道，提高内涝防治水平", "城市坑塘、河湖、湿地等水体治理注重恢复和保护水系的自然连通，增强水体流动性，提高雨洪径流的调蓄调配能力", "公共服务设施减少硬质铺装面积，配套建设雨水收集利用设施", "工矿、企业厂区建设雨水收集、净化、蓄存和利用设施", "其他建设项目应当结合项目特点配套建设海绵城市设施"]⟩
theorem rule_4c81fa3ef5d0_9 (i : Nat) (e : Evidence) :
    review check_4c81fa3ef5d0_9 i e = positive check_4c81fa3ef5d0_9.mode ↔
    e.scope check_4c81fa3ef5d0_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4c81fa3ef5d0_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4c81fa3ef5d0_9 i e
example : tests check_4c81fa3ef5d0_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第九条（节选）　陕北民歌保护传承发展对象包括下列具有历史、文学、艺术、美学价值的陕北民歌表现形式以及相关实物、场所：（一）陕北民歌的歌词、歌谱、曲调；（二）陕北民歌的演唱技法、表演形式、伴奏技艺以及方言、民俗；（三）与陕北民歌相关的传统乐器、服饰、道具等实物；（四）与陕北民歌相关的传统村落、具有代表性的历史建筑等原生性文化生态空间；（五）与陕北民歌相关的文献档案、影音资料等；（六）其他需要保护传承发展的对象。
按项核对列明范围
-/
def check_b33a8b7e0bf3_9 : Rule :=
  ⟨"陕北民歌保护传承发展对象包括下列具有历史、文学、艺术、美学价值的陕北民歌表现形式以及相关实物、场所：", .includeItem, ["陕北民歌的歌词、歌谱、曲调", "陕北民歌的演唱技法、表演形式、伴奏技艺以及方言、民俗", "与陕北民歌相关的传统乐器、服饰、道具等实物", "与陕北民歌相关的传统村落、具有代表性的历史建筑等原生性文化生态空间", "与陕北民歌相关的文献档案、影音资料等", "其他需要保护传承发展的对象"]⟩
theorem rule_b33a8b7e0bf3_9 (i : Nat) (e : Evidence) :
    review check_b33a8b7e0bf3_9 i e = positive check_b33a8b7e0bf3_9.mode ↔
    e.scope check_b33a8b7e0bf3_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b33a8b7e0bf3_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b33a8b7e0bf3_9 i e
example : tests check_b33a8b7e0bf3_9 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
