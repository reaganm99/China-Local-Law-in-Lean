import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第二十三条（节选）　根据传统村落的文化价值、资源禀赋、产业发展、区位条件等现状，在保护的基础上，按照下列方式依法合理利用：（一）对文化底蕴深厚、自然景观独特、区位条件优越的传统村落，打造乡村旅游新业态，推动农文旅融合发展；（二）对产业基础较好、具备一定发展潜力的传统村落，因地制宜发展特色产业，改善生产生活条件；（三）对村寨保存较为完好、区位条件一般的传统村落，以保护为主，逐步创造发展条件。
按项核对办理规定
-/
def check_04718a3f0212_23 : Rule :=
  ⟨"根据传统村落的文化价值、资源禀赋、产业发展、区位条件等现状，在保护的基础上，按照下列方式依法合理利用：", .standard, ["对文化底蕴深厚、自然景观独特、区位条件优越的传统村落，打造乡村旅游新业态，推动农文旅融合发展", "对产业基础较好、具备一定发展潜力的传统村落，因地制宜发展特色产业，改善生产生活条件", "对村寨保存较为完好、区位条件一般的传统村落，以保护为主，逐步创造发展条件"]⟩
theorem rule_04718a3f0212_23 (i : Nat) (e : Evidence) :
    review check_04718a3f0212_23 i e = positive check_04718a3f0212_23.mode ↔
    e.scope check_04718a3f0212_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_04718a3f0212_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_04718a3f0212_23 i e
example : tests check_04718a3f0212_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第二十四条（节选）　鼓励通过下列方式对传统建筑依法进行保护性利用：（一）开办博物馆、陈列馆、纪念馆、村史馆等；（二）设立非物质文化遗产展示传习场所；（三）开办传统作坊、传统商铺、特色民宿、农家乐；（四）设立农耕文化、传统技艺体验基地；（五）其他有利于传统建筑保护的利用方式。
按项核对政策支持
-/
def check_04718a3f0212_24 : Rule :=
  ⟨"鼓励通过下列方式对传统建筑依法进行保护性利用：", .support, ["开办博物馆、陈列馆、纪念馆、村史馆等", "设立非物质文化遗产展示传习场所", "开办传统作坊、传统商铺、特色民宿、农家乐", "设立农耕文化、传统技艺体验基地", "其他有利于传统建筑保护的利用方式"]⟩
theorem rule_04718a3f0212_24 (i : Nat) (e : Evidence) :
    review check_04718a3f0212_24 i e = positive check_04718a3f0212_24.mode ↔
    e.scope check_04718a3f0212_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_04718a3f0212_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_04718a3f0212_24 i e
example : tests check_04718a3f0212_24 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第八条（节选）　农村饮用水水源地保护范围按照下列标准划定：（一）泉水、井水型水源取水口周边不小于20米范围；（二）山塘、水库型水源取水口半径不小于200米范围，但不超过集雨范围；（三）河流型水源取水口上游不小于1000米，下游不小于100米，两岸纵深不小于50米，但不超过集雨范围。
按项核对办理规定
-/
def check_d65ba0f938fb_8 : Rule :=
  ⟨"农村饮用水水源地保护范围按照下列标准划定：", .standard, ["泉水、井水型水源取水口周边不小于20米范围", "山塘、水库型水源取水口半径不小于200米范围，但不超过集雨范围", "河流型水源取水口上游不小于1000米，下游不小于100米，两岸纵深不小于50米，但不超过集雨范围"]⟩
theorem rule_d65ba0f938fb_8 (i : Nat) (e : Evidence) :
    review check_d65ba0f938fb_8 i e = positive check_d65ba0f938fb_8.mode ↔
    e.scope check_d65ba0f938fb_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d65ba0f938fb_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d65ba0f938fb_8 i e
example : tests check_d65ba0f938fb_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十七条（节选）　维护校园文明，自觉遵守下列行为规范：（一）学校立德树人，加强师德师风建设，促进学生文明行为养成，培育健康向上的校园文化；（二）教师为人师表，遵守职业道德规范和行为准则，关爱学生身心健康，尊重学生人格；（三）学生勤奋学习，遵守学生守则，尊敬师长、团结同学、友爱互助；（四）家长、监护人以及其他人员尊师重教，关心支持教育，遵守教学秩序；（五）其他校园文明行为规范。
按项核对办理规定
-/
def check_3a95945bff37_17 : Rule :=
  ⟨"维护校园文明，自觉遵守下列行为规范：", .standard, ["学校立德树人，加强师德师风建设，促进学生文明行为养成，培育健康向上的校园文化", "教师为人师表，遵守职业道德规范和行为准则，关爱学生身心健康，尊重学生人格", "学生勤奋学习，遵守学生守则，尊敬师长、团结同学、友爱互助", "家长、监护人以及其他人员尊师重教，关心支持教育，遵守教学秩序", "其他校园文明行为规范"]⟩
theorem rule_3a95945bff37_17 (i : Nat) (e : Evidence) :
    review check_3a95945bff37_17 i e = positive check_3a95945bff37_17.mode ↔
    e.scope check_3a95945bff37_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a95945bff37_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a95945bff37_17 i e
example : tests check_3a95945bff37_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十八条（节选）　倡导下列家庭文明行为规范：（一）弘扬家庭美德，培育和传承良好家教家风；（二）家庭成员之间平等相待、和睦相处、互帮互助；（三）尊敬长辈，履行赡养义务，时常探望、问候、陪伴老人，给予生活保障和精神慰藉；（四）关心关爱未成年人身心健康，引导、培育未成年人养成良好的行为习惯；（五）其他家庭文明行为规范。
按项核对政策支持
-/
def check_3a95945bff37_18 : Rule :=
  ⟨"倡导下列家庭文明行为规范：", .support, ["弘扬家庭美德，培育和传承良好家教家风", "家庭成员之间平等相待、和睦相处、互帮互助", "尊敬长辈，履行赡养义务，时常探望、问候、陪伴老人，给予生活保障和精神慰藉", "关心关爱未成年人身心健康，引导、培育未成年人养成良好的行为习惯", "其他家庭文明行为规范"]⟩
theorem rule_3a95945bff37_18 (i : Nat) (e : Evidence) :
    review check_3a95945bff37_18 i e = positive check_3a95945bff37_18.mode ↔
    e.scope check_3a95945bff37_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a95945bff37_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a95945bff37_18 i e
example : tests check_3a95945bff37_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十九条（节选）　倡导下列健康生活文明行为规范：（一）厉行节约反对浪费，节约粮食、水、电、气等资源；（二）深化移风易俗，培育文明新风，树立文明婚嫁、厚养薄葬观念，摒弃高额彩礼、滥办酒席等陋习，节俭操办婚丧事宜，不相互攀比、大操大办、铺张浪费；（三）优先选择步行、骑行或者公共交通工具等绿色出行方式；（四）践行光盘行动，按需点餐、取食，聚餐使用公筷公勺；（五）按照标识分类投放垃圾；（六）积极参与全民健身、全民阅读活动；（七）其他健康生活文明行为规范。
按项核对政策支持
-/
def check_3a95945bff37_19 : Rule :=
  ⟨"倡导下列健康生活文明行为规范：", .support, ["厉行节约反对浪费，节约粮食、水、电、气等资源", "深化移风易俗，培育文明新风，树立文明婚嫁、厚养薄葬观念，摒弃高额彩礼、滥办酒席等陋习，节俭操办婚丧事宜，不相互攀比、大操大办、铺张浪费", "优先选择步行、骑行或者公共交通工具等绿色出行方式", "践行光盘行动，按需点餐、取食，聚餐使用公筷公勺", "按照标识分类投放垃圾", "积极参与全民健身、全民阅读活动", "其他健康生活文明行为规范"]⟩
theorem rule_3a95945bff37_19 (i : Nat) (e : Evidence) :
    review check_3a95945bff37_19 i e = positive check_3a95945bff37_19.mode ↔
    e.scope check_3a95945bff37_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a95945bff37_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a95945bff37_19 i e
example : tests check_3a95945bff37_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第二十条（节选）　倡导下列乡风文明行为规范：（一）遵守村规民约，邻里和睦共处、互帮互助；（二）按照规定处理生活垃圾、污水和粪污；（三）保持房前屋后卫生、整洁，有序堆放生产、生活物资，定期清扫畜禽圈舍；（四）开展村晚、村戏、广场舞、趣味运动等有益健康的文化体育活动；（五）其他乡风文明行为规范。
按项核对政策支持
-/
def check_3a95945bff37_20 : Rule :=
  ⟨"倡导下列乡风文明行为规范：", .support, ["遵守村规民约，邻里和睦共处、互帮互助", "按照规定处理生活垃圾、污水和粪污", "保持房前屋后卫生、整洁，有序堆放生产、生活物资，定期清扫畜禽圈舍", "开展村晚、村戏、广场舞、趣味运动等有益健康的文化体育活动", "其他乡风文明行为规范"]⟩
theorem rule_3a95945bff37_20 (i : Nat) (e : Evidence) :
    review check_3a95945bff37_20 i e = positive check_3a95945bff37_20.mode ↔
    e.scope check_3a95945bff37_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a95945bff37_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a95945bff37_20 i e
example : tests check_3a95945bff37_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第二十三条（节选）　市、县级人民政府及有关部门应当科学规划，合理布局，建设和完善下列公共设施：（一）客运站场、公共交通站（台）、交通信号灯、交通标志标线等交通设施；（二）人行步道、过街天桥、地下通道、非机动车道、停车场（位）、绿化照明、公共充电桩等市政设施；（三）盲道、缘石坡道、轮椅坡道、电梯等无障碍设施；（四）农贸市场、集市市场、临时摊点等生活设施；（五）公共厕所、垃圾分类收集清运处理和污水收集处理等环卫设施；（六）博物馆、陈列馆、文化馆、图书馆、剧院、体育场（馆）等公共文化体育设施；（七）公园、广场等公共场所的休憩、健身设施；（八）便民广告信息栏、文明行为引导标识；（九）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_3a95945bff37_23 : Rule :=
  ⟨"市、县级人民政府及有关部门应当科学规划，合理布局，建设和完善下列公共设施：", .duty, ["客运站场、公共交通站（台）、交通信号灯、交通标志标线等交通设施", "人行步道、过街天桥、地下通道、非机动车道、停车场（位）、绿化照明、公共充电桩等市政设施", "盲道、缘石坡道、轮椅坡道、电梯等无障碍设施", "农贸市场、集市市场、临时摊点等生活设施", "公共厕所、垃圾分类收集清运处理和污水收集处理等环卫设施", "博物馆、陈列馆、文化馆、图书馆、剧院、体育场（馆）等公共文化体育设施", "公园、广场等公共场所的休憩、健身设施", "便民广告信息栏、文明行为引导标识", "其他与文明行为促进有关的设施"]⟩
theorem rule_3a95945bff37_23 (i : Nat) (e : Evidence) :
    review check_3a95945bff37_23 i e = positive check_3a95945bff37_23.mode ↔
    e.scope check_3a95945bff37_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a95945bff37_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a95945bff37_23 i e
example : tests check_3a95945bff37_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
