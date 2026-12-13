import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二十一条（节选）　除残疾人携带辅助犬外，禁止携带犬只进入下列场所：（一）机关和事业单位办公区、学校教学区、幼儿园、少年儿童活动场所、医疗机构（动物诊疗机构除外）等公共区域；（二）商场、超市、餐饮场所等公共营业场所；
按引导语核对前两项的归属
-/
def check_3a41ff4b21d5_21 : Rule :=
  ⟨"除残疾人携带辅助犬外，禁止携带犬只进入下列场所", .member, "机关和事业单位办公区、学校教学区、幼儿园、少年儿童活动场所、医疗机构（动物诊疗机构除外）等公共区域", "商场、超市、餐饮场所等公共营业场所"⟩
theorem rule_3a41ff4b21d5_21 (e : Evidence) (i : Position) :
    review check_3a41ff4b21d5_21 e i = .listed ↔
    e.applies check_3a41ff4b21d5_21 i (words check_3a41ff4b21d5_21 i) = .yes ∧
    e.fact check_3a41ff4b21d5_21 i (words check_3a41ff4b21d5_21 i) = .yes :=
  positive_iff check_3a41ff4b21d5_21 e i
example : tests check_3a41ff4b21d5_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第四十九条（节选）　违反本条例规定，热经营企业有下列行为之一的，由城市供热主管部门责令限期改正；逾期未改正的，依据国家和省有关规定予以处罚：（一）擅自转让、出租供热经营项目；（二）擅自将运行的主要供热设施变卖；
按引导语核对前两项的归属
-/
def check_940757cafb8c_49 : Rule :=
  ⟨"违反本条例规定，热经营企业有下列行为之一的，由城市供热主管部门责令限期改正；逾期未改正的，依据国家和省有关规定予以处罚", .member, "擅自转让、出租供热经营项目", "擅自将运行的主要供热设施变卖"⟩
theorem rule_940757cafb8c_49 (e : Evidence) (i : Position) :
    review check_940757cafb8c_49 e i = .listed ↔
    e.applies check_940757cafb8c_49 i (words check_940757cafb8c_49 i) = .yes ∧
    e.fact check_940757cafb8c_49 i (words check_940757cafb8c_49 i) = .yes :=
  positive_iff check_940757cafb8c_49 e i
example : tests check_940757cafb8c_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第十条（节选）　其主要职责是:(一)贯彻落实有关爱国卫生工作的法律、法规、规章和政策;(二)制定爱国卫生工作规划、计划、规范和标准，部署落实本行政区域内的爱国卫生工作;
按引导语核对前两项义务
-/
def check_a3af22f897c6_10 : Rule :=
  ⟨"其主要职责是", .must, "贯彻落实有关爱国卫生工作的法律、法规、规章和政策", "制定爱国卫生工作规划、计划、规范和标准，部署落实本行政区域内的爱国卫生工作"⟩
theorem rule_a3af22f897c6_10 (e : Evidence) (i : Position) :
    review check_a3af22f897c6_10 e i = .fulfilled ↔
    e.applies check_a3af22f897c6_10 i (words check_a3af22f897c6_10 i) = .yes ∧
    e.fact check_a3af22f897c6_10 i (words check_a3af22f897c6_10 i) = .yes :=
  positive_iff check_a3af22f897c6_10 e i
example : tests check_a3af22f897c6_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第十七条（节选）　市、县（市、区）健康教育和健康促进工作应当符合以下要求：(一)市、县（市、区）人民政府应当制定和实施健康教育和健康促进工作规划，组织开展以普及卫生科学常识为主要内容的全民健康教育和健康促进活动，加强健康教育专业机构人才队伍建设，健全健康教育和健康促进工作网络，加大健康教育和健康促进工作的经费投入；(二)国家机关、社会团体、企事业单位、村民委员会、居民委员会和其他组织应当结合各自特点，有针对性地开展健康教育，增强全社会卫生意识和全民自我保健能力；
按引导语核对前两项义务
-/
def check_a3af22f897c6_17 : Rule :=
  ⟨"市、县（市、区）健康教育和健康促进工作应当符合以下要求", .must, "市、县（市、区）人民政府应当制定和实施健康教育和健康促进工作规划，组织开展以普及卫生科学常识为主要内容的全民健康教育和健康促进活动，加强健康教育专业机构人才队伍建设，健全健康教育和健康促进工作网络，加大健康教育和健康促进工作的经费投入", "国家机关、社会团体、企事业单位、村民委员会、居民委员会和其他组织应当结合各自特点，有针对性地开展健康教育，增强全社会卫生意识和全民自我保健能力"⟩
theorem rule_a3af22f897c6_17 (e : Evidence) (i : Position) :
    review check_a3af22f897c6_17 e i = .fulfilled ↔
    e.applies check_a3af22f897c6_17 i (words check_a3af22f897c6_17 i) = .yes ∧
    e.fact check_a3af22f897c6_17 i (words check_a3af22f897c6_17 i) = .yes :=
  positive_iff check_a3af22f897c6_17 e i
example : tests check_a3af22f897c6_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十八条（节选）　公民个人应当遵守下列社会卫生规范：(一)不随地吐痰、便溺；(二)不乱扔乱弃果皮、纸屑、烟蒂、口香糖、塑料袋、饮料瓶（盒）、建筑渣土、动物尸体等废弃物；
按引导语核对前两项义务
-/
def check_a3af22f897c6_28 : Rule :=
  ⟨"公民个人应当遵守下列社会卫生规范", .must, "不随地吐痰、便溺", "不乱扔乱弃果皮、纸屑、烟蒂、口香糖、塑料袋、饮料瓶（盒）、建筑渣土、动物尸体等废弃物"⟩
theorem rule_a3af22f897c6_28 (e : Evidence) (i : Position) :
    review check_a3af22f897c6_28 e i = .fulfilled ↔
    e.applies check_a3af22f897c6_28 i (words check_a3af22f897c6_28 i) = .yes ∧
    e.fact check_a3af22f897c6_28 i (words check_a3af22f897c6_28 i) = .yes :=
  positive_iff check_a3af22f897c6_28 e i
example : tests check_a3af22f897c6_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三十七条（节选）　市、县（市、区）人民政府对在开展爱国卫生工作中做出显著贡献的单位和个人，按照国家和省有关规定予以表彰和奖励:（一）在爱国卫生工作中成绩显著的；（二）在爱国卫生科学研究中做出突出贡献，取得显著效益的；
按引导语核对前两项的归属
-/
def check_a3af22f897c6_37 : Rule :=
  ⟨"市、县（市、区）人民政府对在开展爱国卫生工作中做出显著贡献的单位和个人，按照国家和省有关规定予以表彰和奖励", .member, "在爱国卫生工作中成绩显著的", "在爱国卫生科学研究中做出突出贡献，取得显著效益的"⟩
theorem rule_a3af22f897c6_37 (e : Evidence) (i : Position) :
    review check_a3af22f897c6_37 e i = .listed ↔
    e.applies check_a3af22f897c6_37 i (words check_a3af22f897c6_37 i) = .yes ∧
    e.fact check_a3af22f897c6_37 i (words check_a3af22f897c6_37 i) = .yes :=
  positive_iff check_a3af22f897c6_37 e i
example : tests check_a3af22f897c6_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
