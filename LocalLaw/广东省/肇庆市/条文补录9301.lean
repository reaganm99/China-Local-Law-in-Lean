import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第二十二条（节选）　农村生活垃圾清扫保洁责任按照下列规定确定：（一）村民负责其房前屋后的清扫保洁；（二）村民或者土地经营者负责其田地、山林、水面的清理保洁；（三）村民委员会负责村内的道路、河道、水渠、广场等公共区域和场所的清扫保洁；（四）驻村单位和个人负责其办公场所、住所周边的清扫保洁；（五）商铺、餐饮服务、集贸市场等经营者负责其营业场所及周边的清扫保洁。
按项核对办理规定
-/
def check_2049b3595901_22 : Rule :=
  ⟨"农村生活垃圾清扫保洁责任按照下列规定确定：", .standard, ["村民负责其房前屋后的清扫保洁", "村民或者土地经营者负责其田地、山林、水面的清理保洁", "村民委员会负责村内的道路、河道、水渠、广场等公共区域和场所的清扫保洁", "驻村单位和个人负责其办公场所、住所周边的清扫保洁", "商铺、餐饮服务、集贸市场等经营者负责其营业场所及周边的清扫保洁"]⟩
theorem rule_2049b3595901_22 (i : Nat) (e : Evidence) :
    review check_2049b3595901_22 i e = positive check_2049b3595901_22.mode ↔
    e.scope check_2049b3595901_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2049b3595901_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2049b3595901_22 i e
example : tests check_2049b3595901_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第二十六条（节选）　县（市、区）人民政府应当结合本地实际，按照村庄分类，对生活垃圾作下列处理：（一）城乡结合部或者列入城镇规划建设村庄的生活垃圾，纳入城市垃圾分类、收集、运输、处理系统；（二）人口密集、交通便利村庄的生活垃圾，运输到指定的垃圾处理场所或者转运站集中处理；（三）偏远地区或者人口分散村庄的生活垃圾，可因地制宜建设小型化、分散化、无害化处理设施就近就地处理。
按项核对办理要求
-/
def check_2049b3595901_26 : Rule :=
  ⟨"县（市、区）人民政府应当结合本地实际，按照村庄分类，对生活垃圾作下列处理：", .duty, ["城乡结合部或者列入城镇规划建设村庄的生活垃圾，纳入城市垃圾分类、收集、运输、处理系统", "人口密集、交通便利村庄的生活垃圾，运输到指定的垃圾处理场所或者转运站集中处理", "偏远地区或者人口分散村庄的生活垃圾，可因地制宜建设小型化、分散化、无害化处理设施就近就地处理"]⟩
theorem rule_2049b3595901_26 (i : Nat) (e : Evidence) :
    review check_2049b3595901_26 i e = positive check_2049b3595901_26.mode ↔
    e.scope check_2049b3595901_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2049b3595901_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2049b3595901_26 i e
example : tests check_2049b3595901_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第二十二条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_b2c79f8cedf7_22 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_b2c79f8cedf7_22 (i : Nat) (e : Evidence) :
    review check_b2c79f8cedf7_22 i e = positive check_b2c79f8cedf7_22.mode ↔
    e.scope check_b2c79f8cedf7_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2c79f8cedf7_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b2c79f8cedf7_22 i e
example : tests check_b2c79f8cedf7_22 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第三十六条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作出规定的；（三）法律规定可以由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_b2c79f8cedf7_36 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作出规定的", "法律规定可以由设区的市制定地方性法规的"]⟩
theorem rule_b2c79f8cedf7_36 (i : Nat) (e : Evidence) :
    review check_b2c79f8cedf7_36 i e = positive check_b2c79f8cedf7_36.mode ↔
    e.scope check_b2c79f8cedf7_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2c79f8cedf7_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b2c79f8cedf7_36 i e
example : tests check_b2c79f8cedf7_36 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第二十三条（节选）　道路和管线铺设施工单位施工时，除符合本条例第二十二条的规定外，还应当采取以下措施：（一）实施挖土、装土、堆土、路面切割、破碎等作业时，应当不断在作业表面采取洒水、喷雾等抑尘措施。（二）采取分段开挖、分段回填方式施工的，已回填后的沟槽，应当采取覆盖或者洒水等抑尘措施。（三）使用风钻挖掘地面和清扫施工现场时，应当进行洒水降尘。（四）路面开挖后应当及时回填，未及时回填、硬化的路面应当进行绿化、铺装或者遮盖。
按项核对办理要求
-/
def check_7915c59f7f4d_23 : Rule :=
  ⟨"道路和管线铺设施工单位施工时，除符合本条例第二十二条的规定外，还应当采取以下措施：", .duty, ["实施挖土、装土、堆土、路面切割、破碎等作业时，应当不断在作业表面采取洒水、喷雾等抑尘措施", "采取分段开挖、分段回填方式施工的，已回填后的沟槽，应当采取覆盖或者洒水等抑尘措施", "使用风钻挖掘地面和清扫施工现场时，应当进行洒水降尘", "路面开挖后应当及时回填，未及时回填、硬化的路面应当进行绿化、铺装或者遮盖"]⟩
theorem rule_7915c59f7f4d_23 (i : Nat) (e : Evidence) :
    review check_7915c59f7f4d_23 i e = positive check_7915c59f7f4d_23.mode ↔
    e.scope check_7915c59f7f4d_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7915c59f7f4d_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7915c59f7f4d_23 i e
example : tests check_7915c59f7f4d_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第十二条（节选）　公民应当遵守下列公共场所文明行为规范：（一）言行得体，不大声喧哗、嬉闹。（二）减少吸烟，不在禁止吸烟的公共场所或者区域吸烟，不随意丢弃烟头。（三）不随地吐痰、便溺，不乱丢纸屑、果皮等废弃物。（四）乘坐厢式电梯时先出后进，乘坐扶手电梯时依次有序站立。（五）开展广场舞、露天演唱等健身娱乐活动时，控制音量，减少噪声，禁止在城市市区噪声敏感建筑物集中区域内使用高音广播喇叭，不得干扰他人正常工作、学习和生活。（六）参加、观看文艺演出、体育赛事等大型文体活动，应当遵守活动现场秩序，维护活动场所环境卫生。（七）倡导文明、安全、环保祭祀，不在道路、广场等公共场所抛洒、焚烧、摆放祭奠物品。（八）公民应遵守的其他公共场所文明行为规范。
按项核对办理要求
-/
def check_72aa8655c830_12 : Rule :=
  ⟨"公民应当遵守下列公共场所文明行为规范：", .duty, ["言行得体，不大声喧哗、嬉闹", "减少吸烟，不在禁止吸烟的公共场所或者区域吸烟，不随意丢弃烟头", "不随地吐痰、便溺，不乱丢纸屑、果皮等废弃物", "乘坐厢式电梯时先出后进，乘坐扶手电梯时依次有序站立", "开展广场舞、露天演唱等健身娱乐活动时，控制音量，减少噪声，禁止在城市市区噪声敏感建筑物集中区域内使用高音广播喇叭，不得干扰他人正常工作、学习和生活", "参加、观看文艺演出、体育赛事等大型文体活动，应当遵守活动现场秩序，维护活动场所环境卫生", "倡导文明、安全、环保祭祀，不在道路、广场等公共场所抛洒、焚烧、摆放祭奠物品", "公民应遵守的其他公共场所文明行为规范"]⟩
theorem rule_72aa8655c830_12 (i : Nat) (e : Evidence) :
    review check_72aa8655c830_12 i e = positive check_72aa8655c830_12.mode ↔
    e.scope check_72aa8655c830_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72aa8655c830_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72aa8655c830_12 i e
example : tests check_72aa8655c830_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第十五条（节选）　公民应当遵守下列旅游文明行为规范：（一）遵守旅游场所管理规定，爱护文物古迹、风景名胜等旅游资源和旅游设施，不乱涂乱画，不违反规定拍照、录像。（二）尊重当地风俗习惯、宗教信仰、文化传统，尊重历史文化名人。（三）崇尚、学习、捍卫英雄烈士，在参观游览英雄烈士纪念场所时，不得从事有损纪念英雄烈士环境和氛围的活动，不得破坏、污损英雄烈士纪念设施。（四）公民应遵守的其他旅游文明行为规范。
按项核对办理要求
-/
def check_72aa8655c830_15 : Rule :=
  ⟨"公民应当遵守下列旅游文明行为规范：", .duty, ["遵守旅游场所管理规定，爱护文物古迹、风景名胜等旅游资源和旅游设施，不乱涂乱画，不违反规定拍照、录像", "尊重当地风俗习惯、宗教信仰、文化传统，尊重历史文化名人", "崇尚、学习、捍卫英雄烈士，在参观游览英雄烈士纪念场所时，不得从事有损纪念英雄烈士环境和氛围的活动，不得破坏、污损英雄烈士纪念设施", "公民应遵守的其他旅游文明行为规范"]⟩
theorem rule_72aa8655c830_15 (i : Nat) (e : Evidence) :
    review check_72aa8655c830_15 i e = positive check_72aa8655c830_15.mode ↔
    e.scope check_72aa8655c830_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72aa8655c830_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72aa8655c830_15 i e
example : tests check_72aa8655c830_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第十九条（节选）　公民、法人、非法人组织从事商业活动时，应当遵守下列文明行为规范：（一）语言文明、热情服务、礼貌待客。（二）文明经商，诚信经营，提供商品和服务应当明码标价，不得欺诈、诱骗、误导或者强迫消费。（三）禁止使用高音广播喇叭或者采用其他发出高噪音的方法招揽顾客。（四）公民应遵守的其他经商文明行为规范。
按项核对办理要求
-/
def check_72aa8655c830_19 : Rule :=
  ⟨"公民、法人、非法人组织从事商业活动时，应当遵守下列文明行为规范：", .duty, ["语言文明、热情服务、礼貌待客", "文明经商，诚信经营，提供商品和服务应当明码标价，不得欺诈、诱骗、误导或者强迫消费", "禁止使用高音广播喇叭或者采用其他发出高噪音的方法招揽顾客", "公民应遵守的其他经商文明行为规范"]⟩
theorem rule_72aa8655c830_19 (i : Nat) (e : Evidence) :
    review check_72aa8655c830_19 i e = positive check_72aa8655c830_19.mode ↔
    e.scope check_72aa8655c830_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72aa8655c830_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72aa8655c830_19 i e
example : tests check_72aa8655c830_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第二十三条（节选）　公民应当遵守下列家庭文明行为规范：（一）弘扬孝德文化，尊敬长辈，时常关心、看望、照料老年人。（二）家庭和睦、互敬互爱、勤俭持家，培育和传承良好家风。（三）关心爱护未成年人健康成长，教育其养成文明行为习惯。（四）与邻居诚心相待，和睦相处，互帮互助，构建和谐的邻里关系。（五）公民应遵守的其他家庭文明行为规范。
按项核对办理要求
-/
def check_72aa8655c830_23 : Rule :=
  ⟨"公民应当遵守下列家庭文明行为规范：", .duty, ["弘扬孝德文化，尊敬长辈，时常关心、看望、照料老年人", "家庭和睦、互敬互爱、勤俭持家，培育和传承良好家风", "关心爱护未成年人健康成长，教育其养成文明行为习惯", "与邻居诚心相待，和睦相处，互帮互助，构建和谐的邻里关系", "公民应遵守的其他家庭文明行为规范"]⟩
theorem rule_72aa8655c830_23 (i : Nat) (e : Evidence) :
    review check_72aa8655c830_23 i e = positive check_72aa8655c830_23.mode ↔
    e.scope check_72aa8655c830_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72aa8655c830_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72aa8655c830_23 i e
example : tests check_72aa8655c830_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第三十条（节选）　鼓励企事业单位和社会组织对符合下列情形的人员予以表扬奖励：（一）从事慈善公益活动成效显著的。（二）参加志愿服务活动表现突出、成绩显著的。（三）积极参加无偿献血或者对无偿献血事业作出显著成绩和贡献的。（四）见义勇为或者乐于助人表现突出的。（五）其他在文明行为促进工作中表现优异的。
按项核对政策支持
-/
def check_72aa8655c830_30 : Rule :=
  ⟨"鼓励企事业单位和社会组织对符合下列情形的人员予以表扬奖励：", .support, ["从事慈善公益活动成效显著的", "参加志愿服务活动表现突出、成绩显著的", "积极参加无偿献血或者对无偿献血事业作出显著成绩和贡献的", "见义勇为或者乐于助人表现突出的", "其他在文明行为促进工作中表现优异的"]⟩
theorem rule_72aa8655c830_30 (i : Nat) (e : Evidence) :
    review check_72aa8655c830_30 i e = positive check_72aa8655c830_30.mode ↔
    e.scope check_72aa8655c830_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72aa8655c830_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72aa8655c830_30 i e
example : tests check_72aa8655c830_30 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第三十五条（节选）　全市各级人民政府及有关部门应当科学规划，合理布局，建设完善下列设施：（一）公交站牌、交通标志标线等交通设施。（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施。（三）盲道、坡道、电梯等无障碍设施和母婴室等便利设施。（四）公共厕所、垃圾收集处理设施等环卫设施。（五）广告栏、宣传栏等公益广告宣传设施。（六）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_72aa8655c830_35 : Rule :=
  ⟨"全市各级人民政府及有关部门应当科学规划，合理布局，建设完善下列设施：", .duty, ["公交站牌、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍设施和母婴室等便利设施", "公共厕所、垃圾收集处理设施等环卫设施", "广告栏、宣传栏等公益广告宣传设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_72aa8655c830_35 (i : Nat) (e : Evidence) :
    review check_72aa8655c830_35 i e = positive check_72aa8655c830_35.mode ↔
    e.scope check_72aa8655c830_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72aa8655c830_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72aa8655c830_35 i e
example : tests check_72aa8655c830_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第三十六条（节选）　房屋出租人应当履行下列燃气安全责任：（一）确保出租房屋配套的燃气管道及设施、燃气器具处于适租状态；（二）将主管部门或者燃气经营企业制定的用户安全用气指引和安全用气手册内容告知承租人；（三）发现承租人有违反燃气安全规定行为的，督促承租人整改，并及时报告燃气经营企业或者所在乡镇街道、县（市、区）燃气主管部门。
按项核对办理要求
-/
def check_bffdb70d1a41_36 : Rule :=
  ⟨"房屋出租人应当履行下列燃气安全责任：", .duty, ["确保出租房屋配套的燃气管道及设施、燃气器具处于适租状态", "将主管部门或者燃气经营企业制定的用户安全用气指引和安全用气手册内容告知承租人", "发现承租人有违反燃气安全规定行为的，督促承租人整改，并及时报告燃气经营企业或者所在乡镇街道、县（市、区）燃气主管部门"]⟩
theorem rule_bffdb70d1a41_36 (i : Nat) (e : Evidence) :
    review check_bffdb70d1a41_36 i e = positive check_bffdb70d1a41_36.mode ↔
    e.scope check_bffdb70d1a41_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bffdb70d1a41_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bffdb70d1a41_36 i e
example : tests check_bffdb70d1a41_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十条（节选）　端砚石禁止开采区内实施以下保护措施：（一）不得新立端砚石资源采矿权；（二）废弃的端砚石资源开采坑口坑洞应当予以封闭；（三）在端砚石禁止开采区附近的矿产资源开发项目，应当符合相关设施安全规定，预留足够的安全距离。
按项核对明列禁止
-/
def check_a743344a668c_10 : Rule :=
  ⟨"端砚石禁止开采区内实施以下保护措施：", .ban, ["不得新立端砚石资源采矿权", "废弃的端砚石资源开采坑口坑洞应当予以封闭", "在端砚石禁止开采区附近的矿产资源开发项目，应当符合相关设施安全规定，预留足够的安全距离"]⟩
theorem rule_a743344a668c_10 (i : Nat) (e : Evidence) :
    review check_a743344a668c_10 i e = positive check_a743344a668c_10.mode ↔
    e.scope check_a743344a668c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a743344a668c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a743344a668c_10 i e
example : tests check_a743344a668c_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十七条（节选）　禁止矿业权人实施以下行为：（一）超越批准范围勘查、开采端砚石资源；（二）超量开采端砚石资源；（三）非法将端砚石资源探矿权、采矿权转让或者倒卖牟利；（四）以破坏性方法开采端砚石资源；（五）法律法规禁止的其他相关行为。
按项核对明列禁止
-/
def check_a743344a668c_17 : Rule :=
  ⟨"禁止矿业权人实施以下行为：", .ban, ["超越批准范围勘查、开采端砚石资源", "超量开采端砚石资源", "非法将端砚石资源探矿权、采矿权转让或者倒卖牟利", "以破坏性方法开采端砚石资源", "法律法规禁止的其他相关行为"]⟩
theorem rule_a743344a668c_17 (i : Nat) (e : Evidence) :
    review check_a743344a668c_17 i e = positive check_a743344a668c_17.mode ↔
    e.scope check_a743344a668c_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a743344a668c_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a743344a668c_17 i e
example : tests check_a743344a668c_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
