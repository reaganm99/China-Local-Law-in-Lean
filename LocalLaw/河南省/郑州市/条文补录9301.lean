import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第五条（节选）　用人单位依法享有用工自主权，可以通过下列途径招收劳动者：（一）通过自有途径发布招聘信息；（二）委托人力资源中介服务组织；（三）参加职业招聘洽谈会；（四）通过大众传播媒介发布招聘信息；（五）其他合法途径。
按项核对可选方式
-/
def check_2dff372d98cb_5 : Rule :=
  ⟨"用人单位依法享有用工自主权，可以通过下列途径招收劳动者：", .option, ["通过自有途径发布招聘信息", "委托人力资源中介服务组织", "参加职业招聘洽谈会", "通过大众传播媒介发布招聘信息", "其他合法途径"]⟩
theorem rule_2dff372d98cb_5 (i : Nat) (e : Evidence) :
    review check_2dff372d98cb_5 i e = positive check_2dff372d98cb_5.mode ↔
    e.scope check_2dff372d98cb_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2dff372d98cb_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2dff372d98cb_5 i e
example : tests check_2dff372d98cb_5 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第十四条（节选）　古树名木的保护范围由市古树名木主管部门按照下列规定进行划定：（一）树龄五百年以上的树木属于一级古树，一级古树和名木的单株保护范围不小于树冠垂直投影外五米；（二）树龄三百年以上不满五百年的树木属于二级古树，单株保护范围不小于树冠垂直投影外三米；（三）树龄一百年以上不满三百年的树木属于三级古树，单株保护范围不小于树冠垂直投影外二米。
按项核对办理规定
-/
def check_c7ab1e3d7b23_14 : Rule :=
  ⟨"古树名木的保护范围由市古树名木主管部门按照下列规定进行划定：", .standard, ["树龄五百年以上的树木属于一级古树，一级古树和名木的单株保护范围不小于树冠垂直投影外五米", "树龄三百年以上不满五百年的树木属于二级古树，单株保护范围不小于树冠垂直投影外三米", "树龄一百年以上不满三百年的树木属于三级古树，单株保护范围不小于树冠垂直投影外二米"]⟩
theorem rule_c7ab1e3d7b23_14 (i : Nat) (e : Evidence) :
    review check_c7ab1e3d7b23_14 i e = positive check_c7ab1e3d7b23_14.mode ↔
    e.scope check_c7ab1e3d7b23_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7ab1e3d7b23_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c7ab1e3d7b23_14 i e
example : tests check_c7ab1e3d7b23_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第十七条（节选）　本市对古树名木实行养护管理责任制，并按照下列规定确定养护责任人，做好日常养护管理：（一）国家机关、社会团体、企业事业单位和文物保护单位、宗教活动场所等用地范围内的古树名木，所在单位为养护责任人；（二）机场、铁路、公路、河道堤坝、水库湖渠等用地范围内的古树名木，相应管理单位为养护责任人；（三）自然保护区、风景名胜区、森林公园、湿地公园等用地范围内的古树名木，管理机构为养护责任人；（四）城市规划区内的公园、道路、绿地、广场等公共设施用地范围内的古树名木，管理单位为养护责任人；（五）农村集体土地上的古树名木，土地使用权人为养护责任人，土地使用权属不清或者有争议的，村民委员会为养护责任人；（六）国有土地上的住宅小区、居民庭院内不属于个人所有的古树名木，物业服务人为养护责任人，无物业服务人的，所在地的乡镇人民政府、街道办事处为养护责任人；（七）建设工程用地范围内的古树名木，建设单位为建设期间的养护责任人；（八）古树名木属于个人所有的，所有权人为养护责任人。
按项核对办理规定
-/
def check_c7ab1e3d7b23_17 : Rule :=
  ⟨"本市对古树名木实行养护管理责任制，并按照下列规定确定养护责任人，做好日常养护管理：", .standard, ["国家机关、社会团体、企业事业单位和文物保护单位、宗教活动场所等用地范围内的古树名木，所在单位为养护责任人", "机场、铁路、公路、河道堤坝、水库湖渠等用地范围内的古树名木，相应管理单位为养护责任人", "自然保护区、风景名胜区、森林公园、湿地公园等用地范围内的古树名木，管理机构为养护责任人", "城市规划区内的公园、道路、绿地、广场等公共设施用地范围内的古树名木，管理单位为养护责任人", "农村集体土地上的古树名木，土地使用权人为养护责任人，土地使用权属不清或者有争议的，村民委员会为养护责任人", "国有土地上的住宅小区、居民庭院内不属于个人所有的古树名木，物业服务人为养护责任人，无物业服务人的，所在地的乡镇人民政府、街道办事处为养护责任人", "建设工程用地范围内的古树名木，建设单位为建设期间的养护责任人", "古树名木属于个人所有的，所有权人为养护责任人"]⟩
theorem rule_c7ab1e3d7b23_17 (i : Nat) (e : Evidence) :
    review check_c7ab1e3d7b23_17 i e = positive check_c7ab1e3d7b23_17.mode ↔
    e.scope check_c7ab1e3d7b23_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7ab1e3d7b23_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c7ab1e3d7b23_17 i e
example : tests check_c7ab1e3d7b23_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十二条（节选）　修改控制性详细规划，组织编制机关按照下列程序进行：（一）组织专家对修改的必要性和可行性进行论证；（二）在本地的主要媒体上公示或者采用其他形式征求利害关系人意见，必要时应组织听证；（三）依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意；（四）组织编制修改方案。
按项核对办理规定
-/
def check_61601bbe5521_22 : Rule :=
  ⟨"修改控制性详细规划，组织编制机关按照下列程序进行：", .standard, ["组织专家对修改的必要性和可行性进行论证", "在本地的主要媒体上公示或者采用其他形式征求利害关系人意见，必要时应组织听证", "依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意", "组织编制修改方案"]⟩
theorem rule_61601bbe5521_22 (i : Nat) (e : Evidence) :
    review check_61601bbe5521_22 i e = positive check_61601bbe5521_22.mode ↔
    e.scope check_61601bbe5521_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61601bbe5521_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_61601bbe5521_22 i e
example : tests check_61601bbe5521_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十八条（节选）　按照国家规定需要有关部门批准或者核准的建设工程，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当持下列材料向城乡规划主管部门申请办理选址意见书：（一）书面申请；（二）拟建工程的相关证明文件；（三）现状地形图；（四）法律、法规、规章规定的其他材料。
按项核对办理要求
-/
def check_61601bbe5521_28 : Rule :=
  ⟨"按照国家规定需要有关部门批准或者核准的建设工程，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当持下列材料向城乡规划主管部门申请办理选址意见书：", .duty, ["书面申请", "拟建工程的相关证明文件", "现状地形图", "法律、法规、规章规定的其他材料"]⟩
theorem rule_61601bbe5521_28 (i : Nat) (e : Evidence) :
    review check_61601bbe5521_28 i e = positive check_61601bbe5521_28.mode ↔
    e.scope check_61601bbe5521_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61601bbe5521_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_61601bbe5521_28 i e
example : tests check_61601bbe5521_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第三十一条（节选）　在城市、镇规划区内以划拨方式提供国有土地使用权的建设工程，在办理土地划拨手续前，建设单位应当持下列材料向城乡规划主管部门申请办理建设用地规划许可证：（一）书面申请；（二）选址意见书；（三）建设工程批准、核准、备案文件；（四）现状地形图；（五）法律、法规、规章规定的其他材料。
按项核对办理要求
-/
def check_61601bbe5521_31 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式提供国有土地使用权的建设工程，在办理土地划拨手续前，建设单位应当持下列材料向城乡规划主管部门申请办理建设用地规划许可证：", .duty, ["书面申请", "选址意见书", "建设工程批准、核准、备案文件", "现状地形图", "法律、法规、规章规定的其他材料"]⟩
theorem rule_61601bbe5521_31 (i : Nat) (e : Evidence) :
    review check_61601bbe5521_31 i e = positive check_61601bbe5521_31.mode ↔
    e.scope check_61601bbe5521_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61601bbe5521_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_61601bbe5521_31 i e
example : tests check_61601bbe5521_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十二条（节选）　下列建设工程，应当按照控制性详细规划的要求，配套建设相应的城市公共汽车客运设施，与主体工程同步设计、同步建设、同步验收、同步交付使用：（一）新建、改建或者扩建大型住宅区、大型商业区和机场、火车站、长途汽车站、轨道交通站点等人流集散场所；（二）新建、改建或者扩建文化、卫生、体育、娱乐等大型公共设施。
按项核对办理要求
-/
def check_30f08d120002_12 : Rule :=
  ⟨"下列建设工程，应当按照控制性详细规划的要求，配套建设相应的城市公共汽车客运设施，与主体工程同步设计、同步建设、同步验收、同步交付使用：", .duty, ["新建、改建或者扩建大型住宅区、大型商业区和机场、火车站、长途汽车站、轨道交通站点等人流集散场所", "新建、改建或者扩建文化、卫生、体育、娱乐等大型公共设施"]⟩
theorem rule_30f08d120002_12 (i : Nat) (e : Evidence) :
    review check_30f08d120002_12 i e = positive check_30f08d120002_12.mode ↔
    e.scope check_30f08d120002_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30f08d120002_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_30f08d120002_12 i e
example : tests check_30f08d120002_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十六条（节选）　综合督导和专项督导应有两名以上督学参加，并按下列程序进行督导：（一）确定督导任务、要求，制订工作计划和方案，向被督导单位发出书面通知；（二）指导被督导单位根据要求进行自查、自评；（三）对被督导单位进行检查、评估；（四）向被督导单位提出督导意见，通报督导结果，下达督导结果通知书。
按项核对办理规定
-/
def check_e4da6c259e93_16 : Rule :=
  ⟨"综合督导和专项督导应有两名以上督学参加，并按下列程序进行督导：", .standard, ["确定督导任务、要求，制订工作计划和方案，向被督导单位发出书面通知", "指导被督导单位根据要求进行自查、自评", "对被督导单位进行检查、评估", "向被督导单位提出督导意见，通报督导结果，下达督导结果通知书"]⟩
theorem rule_e4da6c259e93_16 (i : Nat) (e : Evidence) :
    review check_e4da6c259e93_16 i e = positive check_e4da6c259e93_16.mode ↔
    e.scope check_e4da6c259e93_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4da6c259e93_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e4da6c259e93_16 i e
example : tests check_e4da6c259e93_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第十四条（节选）　公民应当文明生活,自觉践行下列行为：（一）倡导绿色低碳生活方式，节约水、电、油、气等资源；（二）合理消费、文明用餐、厉行节约；（三）分类、收集日常废旧物品，推进循环利用；（四）树立新风，破除陋习，文明办理婚丧喜庆事宜；（五）遵守饲养畜禽、宠物的有关规定。
按项核对办理要求
-/
def check_e743afd45c70_14 : Rule :=
  ⟨"公民应当文明生活,自觉践行下列行为：", .duty, ["倡导绿色低碳生活方式，节约水、电、油、气等资源", "合理消费、文明用餐、厉行节约", "分类、收集日常废旧物品，推进循环利用", "树立新风，破除陋习，文明办理婚丧喜庆事宜", "遵守饲养畜禽、宠物的有关规定"]⟩
theorem rule_e743afd45c70_14 (i : Nat) (e : Evidence) :
    review check_e743afd45c70_14 i e = positive check_e743afd45c70_14.mode ↔
    e.scope check_e743afd45c70_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e743afd45c70_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e743afd45c70_14 i e
example : tests check_e743afd45c70_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第十七条（节选）　公民应当文明旅游，自觉践行下列行为：（一）遵守旅游管理规范，尊重当地风俗习惯；（二）爱护文物古迹、风景名胜、旅游设施等旅游资源；（三）服从景区、景点工作人员引导和管理，不得从事危及人身财产安全的活动。
按项核对办理要求
-/
def check_e743afd45c70_17 : Rule :=
  ⟨"公民应当文明旅游，自觉践行下列行为：", .duty, ["遵守旅游管理规范，尊重当地风俗习惯", "爱护文物古迹、风景名胜、旅游设施等旅游资源", "服从景区、景点工作人员引导和管理，不得从事危及人身财产安全的活动"]⟩
theorem rule_e743afd45c70_17 (i : Nat) (e : Evidence) :
    review check_e743afd45c70_17 i e = positive check_e743afd45c70_17.mode ↔
    e.scope check_e743afd45c70_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e743afd45c70_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e743afd45c70_17 i e
example : tests check_e743afd45c70_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处和村（居）民委员会应当采取下列措施，建设文明村镇（社区）：（一）加强基层群众性自治组织建设，依法制定业主公约、村规民约，提升自我教育、自我管理、自我服务能力；（二）完善水、电、路、通信设施和垃圾、污水处理等设施，开展环境综合整治，保护自然、历史、人文风貌；（三）完善基本公共文化服务体系，传承和保护优秀民族民间文化，丰富群众文化生活；（四）开展文明素养教育，推动移风易俗，治理陈规陋习；（五）培育弘扬新乡贤文化，发挥新乡贤引领、示范作用，促进见贤思齐、崇德向善；（六）倡导邻里守望，为老年人、妇女、儿童、残疾人等提供帮助；（七）加强集贸市场管理，推动分区经营、路市分离。
按项核对办理要求
-/
def check_e743afd45c70_33 : Rule :=
  ⟨"乡镇人民政府、街道办事处和村（居）民委员会应当采取下列措施，建设文明村镇（社区）：", .duty, ["加强基层群众性自治组织建设，依法制定业主公约、村规民约，提升自我教育、自我管理、自我服务能力", "完善水、电、路、通信设施和垃圾、污水处理等设施，开展环境综合整治，保护自然、历史、人文风貌", "完善基本公共文化服务体系，传承和保护优秀民族民间文化，丰富群众文化生活", "开展文明素养教育，推动移风易俗，治理陈规陋习", "培育弘扬新乡贤文化，发挥新乡贤引领、示范作用，促进见贤思齐、崇德向善", "倡导邻里守望，为老年人、妇女、儿童、残疾人等提供帮助", "加强集贸市场管理，推动分区经营、路市分离"]⟩
theorem rule_e743afd45c70_33 (i : Nat) (e : Evidence) :
    review check_e743afd45c70_33 i e = positive check_e743afd45c70_33.mode ↔
    e.scope check_e743afd45c70_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e743afd45c70_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e743afd45c70_33 i e
example : tests check_e743afd45c70_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十四条（节选）　国家机关、企业事业单位、人民团体、社会组织应当采取下列措施，建设文明单位:（一）完善单位规章制度，科学、民主、规范管理；（二）规范服务行为，制定服务标准，公开服务承诺，优化服务内容和流程，提供优质高效文明服务；（三）培育健康向上的单位文化，教育职工遵纪守法、恪守职业道德、言行举止文明；（四）组织开展公益活动，主动履行社会责任；（五）改善、美化工作环境。
按项核对办理要求
-/
def check_e743afd45c70_34 : Rule :=
  ⟨"国家机关、企业事业单位、人民团体、社会组织应当采取下列措施，建设文明单位:", .duty, ["完善单位规章制度，科学、民主、规范管理", "规范服务行为，制定服务标准，公开服务承诺，优化服务内容和流程，提供优质高效文明服务", "培育健康向上的单位文化，教育职工遵纪守法、恪守职业道德、言行举止文明", "组织开展公益活动，主动履行社会责任", "改善、美化工作环境"]⟩
theorem rule_e743afd45c70_34 (i : Nat) (e : Evidence) :
    review check_e743afd45c70_34 i e = positive check_e743afd45c70_34.mode ↔
    e.scope check_e743afd45c70_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e743afd45c70_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e743afd45c70_34 i e
example : tests check_e743afd45c70_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四十八条（节选）　农民宅基地按下列规定确认土地使用权：（一）1982年7月底前划定宅基地，按规定的标准调整后的面积确认土地使用权；（二）1982年8月至1987年9月期间划定的宅基地，按标准的面积确认土地使用权，超过县（市）人民政府规定标准的部门，土地使用权确认给土地所有者；（三）1987年10月以后划定的宅基地，按批准的面积确认土地使用权，超过《河南省＜土地管理法＞实施办法》第四十八条规定标准的部分，土地使用权确认给土地所有者。
按项核对办理规定
-/
def check_3a24525bf72e_48 : Rule :=
  ⟨"农民宅基地按下列规定确认土地使用权：", .standard, ["1982年7月底前划定宅基地，按规定的标准调整后的面积确认土地使用权", "1982年8月至1987年9月期间划定的宅基地，按标准的面积确认土地使用权，超过县（市）人民政府规定标准的部门，土地使用权确认给土地所有者", "1987年10月以后划定的宅基地，按批准的面积确认土地使用权，超过《河南省＜土地管理法＞实施办法》第四十八条规定标准的部分，土地使用权确认给土地所有者"]⟩
theorem rule_3a24525bf72e_48 (i : Nat) (e : Evidence) :
    review check_3a24525bf72e_48 i e = positive check_3a24525bf72e_48.mode ↔
    e.scope check_3a24525bf72e_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a24525bf72e_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a24525bf72e_48 i e
example : tests check_3a24525bf72e_48 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五十四条（节选）　确定土地权属应当按下列规定测算面积：（一）有批准图件的，按批准的图件面积复核；（二）无批准图件的，按宗地现状的界址线及明显的标志物测算；（三）独立宗地按界址的围墙或其他建筑物外部角线测算；（四）单位与个人混杂宗地，按认定的界址线立界测算；（五）两个单位或个人共享一堵墙或同一梁柱的宗地，墙、梁产权属一方的，按墙、梁外垂直线测算，产权共有的按中心线测算；（六）公共用地面积按各自拥有的建筑物产权面积的比例分别测算分摊。
按项核对办理要求
-/
def check_3a24525bf72e_54 : Rule :=
  ⟨"确定土地权属应当按下列规定测算面积：", .duty, ["有批准图件的，按批准的图件面积复核", "无批准图件的，按宗地现状的界址线及明显的标志物测算", "独立宗地按界址的围墙或其他建筑物外部角线测算", "单位与个人混杂宗地，按认定的界址线立界测算", "两个单位或个人共享一堵墙或同一梁柱的宗地，墙、梁产权属一方的，按墙、梁外垂直线测算，产权共有的按中心线测算", "公共用地面积按各自拥有的建筑物产权面积的比例分别测算分摊"]⟩
theorem rule_3a24525bf72e_54 (i : Nat) (e : Evidence) :
    review check_3a24525bf72e_54 i e = positive check_3a24525bf72e_54.mode ↔
    e.scope check_3a24525bf72e_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a24525bf72e_54 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a24525bf72e_54 i e
example : tests check_3a24525bf72e_54 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第十八条（节选）　计划用水单位超计划用水的加价水费，由价格行政主管部门按照下列规定依法核定：（一）超出计划量百分之二十以下的部分，按照同一用水性质水价标准的两倍收取；（二）超出计划量百分之二十至百分之五十的部分，按照同一用水性质水价标准的三倍收取；（三）超出计划量百分之五十以上的部分，按照同一用水性质水价标准的四倍收取。
按项核对办理规定
-/
def check_93431f97273a_18 : Rule :=
  ⟨"计划用水单位超计划用水的加价水费，由价格行政主管部门按照下列规定依法核定：", .standard, ["超出计划量百分之二十以下的部分，按照同一用水性质水价标准的两倍收取", "超出计划量百分之二十至百分之五十的部分，按照同一用水性质水价标准的三倍收取", "超出计划量百分之五十以上的部分，按照同一用水性质水价标准的四倍收取"]⟩
theorem rule_93431f97273a_18 (i : Nat) (e : Evidence) :
    review check_93431f97273a_18 i e = positive check_93431f97273a_18.mode ↔
    e.scope check_93431f97273a_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93431f97273a_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93431f97273a_18 i e
example : tests check_93431f97273a_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第五条（节选）　县（市）、区应当组织街道办事处、乡镇人民政府开展辖区内的下列网格化服务管理工作：（一）按照标准合理划分网格；（二）负责网格长（员）的配备、管理、培训、考核；（三）执行网格事项准入标准和政策；（四）健全多中心合一的社会治理综合服务机制；（五）落实网格化平台依法派发的工作任务。
按项核对办理要求
-/
def check_a143e5bd4fff_5 : Rule :=
  ⟨"县（市）、区应当组织街道办事处、乡镇人民政府开展辖区内的下列网格化服务管理工作：", .duty, ["按照标准合理划分网格", "负责网格长（员）的配备、管理、培训、考核", "执行网格事项准入标准和政策", "健全多中心合一的社会治理综合服务机制", "落实网格化平台依法派发的工作任务"]⟩
theorem rule_a143e5bd4fff_5 (i : Nat) (e : Evidence) :
    review check_a143e5bd4fff_5 i e = positive check_a143e5bd4fff_5.mode ↔
    e.scope check_a143e5bd4fff_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a143e5bd4fff_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a143e5bd4fff_5 i e
example : tests check_a143e5bd4fff_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
