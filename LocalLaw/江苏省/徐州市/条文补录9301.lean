import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第十八条（节选）　在风景区内从事建设活动，施工单位应当采取措施，保护工地周围景物、水体、植被和地形地貌，并遵守下列规定：（一）工地周围应当设置连续、密闭、高度不低于1.8米的硬质围挡，并设置不低于0.2米的防溢座；（二）工地围挡外禁止堆放施工材料、建筑垃圾和工程渣土；（三）工地路面应当硬化，出入口外侧十米范围内应当使用混凝土、沥青等材料硬化，出入口处硬化路面的宽度不小于出入口处宽度；（四）工地出入口应当配备冲洗设施，出入口通道及两侧各五十米范围内应当保持清洁；（五）工地内裸露地面的物料堆应当覆盖；（六）施工结束后，应当及时清理场地，恢复环境原貌。
按项核对办理要求
-/
def check_1cd05361d3a9_18 : Rule :=
  ⟨"在风景区内从事建设活动，施工单位应当采取措施，保护工地周围景物、水体、植被和地形地貌，并遵守下列规定：", .duty, ["工地周围应当设置连续、密闭、高度不低于1.8米的硬质围挡，并设置不低于0.2米的防溢座", "工地围挡外禁止堆放施工材料、建筑垃圾和工程渣土", "工地路面应当硬化，出入口外侧十米范围内应当使用混凝土、沥青等材料硬化，出入口处硬化路面的宽度不小于出入口处宽度", "工地出入口应当配备冲洗设施，出入口通道及两侧各五十米范围内应当保持清洁", "工地内裸露地面的物料堆应当覆盖", "施工结束后，应当及时清理场地，恢复环境原貌"]⟩
theorem rule_1cd05361d3a9_18 (i : Nat) (e : Evidence) :
    review check_1cd05361d3a9_18 i e = positive check_1cd05361d3a9_18.mode ↔
    e.scope check_1cd05361d3a9_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cd05361d3a9_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1cd05361d3a9_18 i e
example : tests check_1cd05361d3a9_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第二十二条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）本市特别重大事项；（二）市人民代表大会及其常务委员会立法制度；（三）市人民代表大会议事规则；（四）市人民代表大会、常务委员会及专门委员会具体职责；（五）法律规定由市人民代表大会制定地方性法规的；（六）市人民代表大会认为应当由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_c2deb917b3d7_22 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["本市特别重大事项", "市人民代表大会及其常务委员会立法制度", "市人民代表大会议事规则", "市人民代表大会、常务委员会及专门委员会具体职责", "法律规定由市人民代表大会制定地方性法规的", "市人民代表大会认为应当由市人民代表大会制定地方性法规的"]⟩
theorem rule_c2deb917b3d7_22 (i : Nat) (e : Evidence) :
    review check_c2deb917b3d7_22 i e = positive check_c2deb917b3d7_22.mode ↔
    e.scope check_c2deb917b3d7_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2deb917b3d7_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2deb917b3d7_22 i e
example : tests check_c2deb917b3d7_22 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当按照下列规定确定历史文化街区、名镇、名村、传统村落的保护责任人，并向社会公布：（一）历史文化街区所在地的县（市、区）人民政府为保护责任人；（二）历史文化名镇所在地的镇人民政府、街道办事处为保护责任人；（三）历史文化名村、传统村落所在地的村民委员会、居民委员会为保护责任人；（四）市、县（市、区）人民政府成立或者确定保护管理组织的，该组织为保护责任人。
按项核对办理要求
-/
def check_ce53811ab09c_22 : Rule :=
  ⟨"市、县（市、区）人民政府应当按照下列规定确定历史文化街区、名镇、名村、传统村落的保护责任人，并向社会公布：", .duty, ["历史文化街区所在地的县（市、区）人民政府为保护责任人", "历史文化名镇所在地的镇人民政府、街道办事处为保护责任人", "历史文化名村、传统村落所在地的村民委员会、居民委员会为保护责任人", "市、县（市、区）人民政府成立或者确定保护管理组织的，该组织为保护责任人"]⟩
theorem rule_ce53811ab09c_22 (i : Nat) (e : Evidence) :
    review check_ce53811ab09c_22 i e = positive check_ce53811ab09c_22.mode ↔
    e.scope check_ce53811ab09c_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce53811ab09c_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce53811ab09c_22 i e
example : tests check_ce53811ab09c_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十八条（节选）　鼓励单位和个人在符合历史文化名城保护规划和其他保护性要求的前提下，按照适度、合理、可持续的原则，依法开展下列历史文化遗产开发利用活动：（一）开展徐州历史文化研究，举办传统市集、巡游、文化艺术体验等活动，活态展示徐州历史文化；（二）开发、推广特色旅游产品和旅游线路，发展休闲、康养、特色旅游、生态观光等徐州特色历史文化产业和新型文化业态；（三）建设展览馆、研究宣传基地等；（四）推动工业、文化遗存活化利用，依托工业遗址、河道设施、故居商号等，创新功能运用，推动历史遗存与现代服务的有机融合；（五）开展非物质文化遗产发掘、整理和研究，为代表性非物质文化遗产项目的保存、研究、宣传、展示、交流提供资金、场所等支持；（六）其他有利于徐州历史文化遗产保护和传承的活动。
按项核对政策支持
-/
def check_ce53811ab09c_48 : Rule :=
  ⟨"鼓励单位和个人在符合历史文化名城保护规划和其他保护性要求的前提下，按照适度、合理、可持续的原则，依法开展下列历史文化遗产开发利用活动：", .support, ["开展徐州历史文化研究，举办传统市集、巡游、文化艺术体验等活动，活态展示徐州历史文化", "开发、推广特色旅游产品和旅游线路，发展休闲、康养、特色旅游、生态观光等徐州特色历史文化产业和新型文化业态", "建设展览馆、研究宣传基地等", "推动工业、文化遗存活化利用，依托工业遗址、河道设施、故居商号等，创新功能运用，推动历史遗存与现代服务的有机融合", "开展非物质文化遗产发掘、整理和研究，为代表性非物质文化遗产项目的保存、研究、宣传、展示、交流提供资金、场所等支持", "其他有利于徐州历史文化遗产保护和传承的活动"]⟩
theorem rule_ce53811ab09c_48 (i : Nat) (e : Evidence) :
    review check_ce53811ab09c_48 i e = positive check_ce53811ab09c_48.mode ↔
    e.scope check_ce53811ab09c_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce53811ab09c_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce53811ab09c_48 i e
example : tests check_ce53811ab09c_48 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第十九条（节选）　市、县（市）、区人民政府及其教育主管部门以及中小学（幼儿园）应当采取下列措施，保障教师权益：（一）中小学教师平均工资收入水平不低于或者高于当地公务员平均工资收入水平；（二）奖励性绩效工资分配向教学岗位教师、班主任、融合教育教师倾斜；（三）保障公办中小学（幼儿园）政府购买服务的教师、民办中小学（幼儿园）教师在培训、考核、专业技术职务评聘、表彰奖励等方面与在编教师享受平等待遇；（四）重视教师心理健康，开展教师心理健康辅导；（五）建立健全教师申诉制度、矛盾调处机制，维护教师权利。
按项核对办理要求
-/
def check_66676db82969_19 : Rule :=
  ⟨"市、县（市）、区人民政府及其教育主管部门以及中小学（幼儿园）应当采取下列措施，保障教师权益：", .duty, ["中小学教师平均工资收入水平不低于或者高于当地公务员平均工资收入水平", "奖励性绩效工资分配向教学岗位教师、班主任、融合教育教师倾斜", "保障公办中小学（幼儿园）政府购买服务的教师、民办中小学（幼儿园）教师在培训、考核、专业技术职务评聘、表彰奖励等方面与在编教师享受平等待遇", "重视教师心理健康，开展教师心理健康辅导", "建立健全教师申诉制度、矛盾调处机制，维护教师权利"]⟩
theorem rule_66676db82969_19 (i : Nat) (e : Evidence) :
    review check_66676db82969_19 i e = positive check_66676db82969_19.mode ↔
    e.scope check_66676db82969_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66676db82969_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_66676db82969_19 i e
example : tests check_66676db82969_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第二十四条（节选）　市、县（市）、区人民政府及其教育主管部门和中小学（幼儿园）应当采取下列措施，培养、激励名师、名校长，发挥名师、名校长的示范引领作用：（一）制定并实施名师、名校长培养计划；（二）持续提高名师、名校长待遇，并按照标准及时落实；（三）持续优化名师、名校长工作条件、工作环境；（四）完善名师、名校长考核机制。
按项核对办理要求
-/
def check_66676db82969_24 : Rule :=
  ⟨"市、县（市）、区人民政府及其教育主管部门和中小学（幼儿园）应当采取下列措施，培养、激励名师、名校长，发挥名师、名校长的示范引领作用：", .duty, ["制定并实施名师、名校长培养计划", "持续提高名师、名校长待遇，并按照标准及时落实", "持续优化名师、名校长工作条件、工作环境", "完善名师、名校长考核机制"]⟩
theorem rule_66676db82969_24 (i : Nat) (e : Evidence) :
    review check_66676db82969_24 i e = positive check_66676db82969_24.mode ↔
    e.scope check_66676db82969_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66676db82969_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_66676db82969_24 i e
example : tests check_66676db82969_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十八条（节选）　任何单位和个人不得安排涉及中小学（幼儿园）的下列活动：（一）安排教师到与教育教学无关的场所开展相关工作；（二）重复安排中小学（幼儿园）课程中已有或者类似的教育宣传活动；（三）违反规定安排学校停课、使用学校场地或者人员举办有关活动；（四）其他与教育教学无关的活动。
按项核对明列禁止
-/
def check_66676db82969_38 : Rule :=
  ⟨"任何单位和个人不得安排涉及中小学（幼儿园）的下列活动：", .ban, ["安排教师到与教育教学无关的场所开展相关工作", "重复安排中小学（幼儿园）课程中已有或者类似的教育宣传活动", "违反规定安排学校停课、使用学校场地或者人员举办有关活动", "其他与教育教学无关的活动"]⟩
theorem rule_66676db82969_38 (i : Nat) (e : Evidence) :
    review check_66676db82969_38 i e = positive check_66676db82969_38.mode ↔
    e.scope check_66676db82969_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66676db82969_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_66676db82969_38 i e
example : tests check_66676db82969_38 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第十六条（节选）　下列行为应当向房屋所在地的县（市）、区房屋安全行政主管部门申请房屋结构变动安全许可，依法还应当由其他部门许可的，从其规定：（一）在楼面结构层开凿、扩大洞口；（二）拆除或者部分拆除房屋中抗震、防火措施以外的非承重墙体。
按项核对办理要求
-/
def check_63d14417e4a3_16 : Rule :=
  ⟨"下列行为应当向房屋所在地的县（市）、区房屋安全行政主管部门申请房屋结构变动安全许可，依法还应当由其他部门许可的，从其规定：", .duty, ["在楼面结构层开凿、扩大洞口", "拆除或者部分拆除房屋中抗震、防火措施以外的非承重墙体"]⟩
theorem rule_63d14417e4a3_16 (i : Nat) (e : Evidence) :
    review check_63d14417e4a3_16 i e = positive check_63d14417e4a3_16.mode ↔
    e.scope check_63d14417e4a3_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_63d14417e4a3_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_63d14417e4a3_16 i e
example : tests check_63d14417e4a3_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第九条（节选）　倡导下列文明行为：（一）遵守公共礼仪，言行举止文明，着装整洁得体；（二）适量点餐、取餐，饮酒、劝酒适度，聚餐使用公筷公勺；（三）乘坐公共交通工具自觉排队，主动为需要照顾的乘客让座；（四）外出旅行时尊重当地风俗习惯、文化传统和宗教信仰；（五）邻里之间团结互助，和睦共处，维护公共空间秩序，爱护公共环境；（六）遵守职业道德，爱岗敬业、诚实守信、办事公道、奉献社会；（七）树立良好家风，勤俭持家、敬老爱幼，营造平等、和睦的家庭氛围；（八）摒弃陈规陋习，抵制攀比之风，节俭办理婚丧祭贺事宜；（九）诚信经营、公平竞争、文明服务，自觉履行法定和约定义务，保障消费者合法权益；（十）践行低碳、绿色生活方式，减少日常生活废弃物对环境造成的危害；（十一）其他有利于提高社会文明程度的行为。
按项核对政策支持
-/
def check_ff3fe3fcde9a_9 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["遵守公共礼仪，言行举止文明，着装整洁得体", "适量点餐、取餐，饮酒、劝酒适度，聚餐使用公筷公勺", "乘坐公共交通工具自觉排队，主动为需要照顾的乘客让座", "外出旅行时尊重当地风俗习惯、文化传统和宗教信仰", "邻里之间团结互助，和睦共处，维护公共空间秩序，爱护公共环境", "遵守职业道德，爱岗敬业、诚实守信、办事公道、奉献社会", "树立良好家风，勤俭持家、敬老爱幼，营造平等、和睦的家庭氛围", "摒弃陈规陋习，抵制攀比之风，节俭办理婚丧祭贺事宜", "诚信经营、公平竞争、文明服务，自觉履行法定和约定义务，保障消费者合法权益", "践行低碳、绿色生活方式，减少日常生活废弃物对环境造成的危害", "其他有利于提高社会文明程度的行为"]⟩
theorem rule_ff3fe3fcde9a_9 (i : Nat) (e : Evidence) :
    review check_ff3fe3fcde9a_9 i e = positive check_ff3fe3fcde9a_9.mode ↔
    e.scope check_ff3fe3fcde9a_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff3fe3fcde9a_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff3fe3fcde9a_9 i e
example : tests check_ff3fe3fcde9a_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第二十八条（节选）　对有下列行为负有管理责任的部门或者单位，由爱卫会提出整改建议书，有关部门或单位应当依法办理：（一）公共卫生设施破损，影响使用的；（二）垃圾、粪便、污水等废弃物的收集、处理不符合卫生标准的；（三）责任区的卫生不符合标准的；（四）未按照规定进行农村改水改厕和开展粪便无害化处理工作的；（五）爱卫会成员单位及非成员单位弄虚作假，未做好爱国卫生工作的。
按项核对办理要求
-/
def check_e049e6c4dd10_28 : Rule :=
  ⟨"对有下列行为负有管理责任的部门或者单位，由爱卫会提出整改建议书，有关部门或单位应当依法办理：", .duty, ["公共卫生设施破损，影响使用的", "垃圾、粪便、污水等废弃物的收集、处理不符合卫生标准的", "责任区的卫生不符合标准的", "未按照规定进行农村改水改厕和开展粪便无害化处理工作的", "爱卫会成员单位及非成员单位弄虚作假，未做好爱国卫生工作的"]⟩
theorem rule_e049e6c4dd10_28 (i : Nat) (e : Evidence) :
    review check_e049e6c4dd10_28 i e = positive check_e049e6c4dd10_28.mode ↔
    e.scope check_e049e6c4dd10_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e049e6c4dd10_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e049e6c4dd10_28 i e
example : tests check_e049e6c4dd10_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第十七条（节选）　电梯使用单位按照下列规定确定：（一）新安装的电梯尚未移交的，项目建设单位为电梯使用单位；（二）电梯所有权人自行管理电梯，属于单一所有权人的，该电梯所有权人为电梯使用单位，属于多个所有权人共有的，应当协商确定电梯使用单位；（三）电梯所有权人委托物业服务企业或者其他管理人管理电梯的，该物业服务企业或者其他管理人为电梯使用单位；（四）电梯所有权人出租、出借或者以其他方式转移物业使用权的，可以约定物业使用人为电梯使用单位。
按项核对办理规定
-/
def check_5df0436db855_17 : Rule :=
  ⟨"电梯使用单位按照下列规定确定：", .standard, ["新安装的电梯尚未移交的，项目建设单位为电梯使用单位", "电梯所有权人自行管理电梯，属于单一所有权人的，该电梯所有权人为电梯使用单位，属于多个所有权人共有的，应当协商确定电梯使用单位", "电梯所有权人委托物业服务企业或者其他管理人管理电梯的，该物业服务企业或者其他管理人为电梯使用单位", "电梯所有权人出租、出借或者以其他方式转移物业使用权的，可以约定物业使用人为电梯使用单位"]⟩
theorem rule_5df0436db855_17 (i : Nat) (e : Evidence) :
    review check_5df0436db855_17 i e = positive check_5df0436db855_17.mode ↔
    e.scope check_5df0436db855_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5df0436db855_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5df0436db855_17 i e
example : tests check_5df0436db855_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
