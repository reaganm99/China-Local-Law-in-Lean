import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第二十三条（节选）　市、县（市、区）教育、卫生健康等主管部门、学校应当根据职责，采取下列有效措施解决或者缓解儿童在生活和学业以及情感等方面的压力，促进儿童身心健康发展：（一）发挥体育、美育、劳动教育作用，丰富校园文化；（二）及时了解儿童遇到的压力和困难，及早关注儿童心理健康状况，正确引导、激励儿童；
按引导语核对前两项的归属
-/
def check_004aaa24975e_23 : Rule :=
  ⟨"市、县（市、区）教育、卫生健康等主管部门、学校应当根据职责，采取下列有效措施解决或者缓解儿童在生活和学业以及情感等方面的压力，促进儿童身心健康发展", .member, "发挥体育、美育、劳动教育作用，丰富校园文化", "及时了解儿童遇到的压力和困难，及早关注儿童心理健康状况，正确引导、激励儿童"⟩
theorem rule_004aaa24975e_23 (e : Evidence) (i : Position) :
    review check_004aaa24975e_23 e i = .listed ↔
    e.applies check_004aaa24975e_23 i (words check_004aaa24975e_23 i) = .yes ∧
    e.fact check_004aaa24975e_23 i (words check_004aaa24975e_23 i) = .yes :=
  positive_iff check_004aaa24975e_23 e i
example : tests check_004aaa24975e_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第二十七条（节选）　犬只收容留检场所应当按照下列规定处置收容的犬只：（一）能够查询到养犬人的，应当通知养犬人携带有效证件在十日内认领，养犬人无正当理由逾期不认领的，视为弃养；（二）无法查询或者无法联系到养犬人的，应当在养犬管理服务信息系统等发布犬只招领公告，告知十日内认领，逾期无人认领的，视为弃养；
按引导语核对前两项的归属
-/
def check_997e8192ec38_27 : Rule :=
  ⟨"犬只收容留检场所应当按照下列规定处置收容的犬只", .member, "能够查询到养犬人的，应当通知养犬人携带有效证件在十日内认领，养犬人无正当理由逾期不认领的，视为弃养", "无法查询或者无法联系到养犬人的，应当在养犬管理服务信息系统等发布犬只招领公告，告知十日内认领，逾期无人认领的，视为弃养"⟩
theorem rule_997e8192ec38_27 (e : Evidence) (i : Position) :
    review check_997e8192ec38_27 e i = .listed ↔
    e.applies check_997e8192ec38_27 i (words check_997e8192ec38_27 i) = .yes ∧
    e.fact check_997e8192ec38_27 i (words check_997e8192ec38_27 i) = .yes :=
  positive_iff check_997e8192ec38_27 e i
example : tests check_997e8192ec38_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第四十四条（节选）　本条例中下列用语的含义：（一）居家养老服务机构，是指依法成立并从事居家养老服务的法人或者非法人组织。（二）居家养老服务中心，是指为居住在乡镇、街道辖区内的老年人提供各类综合性居家养老服务，可辐射周边进行资源统筹利用的区域性居家养老服务场所或者机构。
按引导语核对前两项的归属
-/
def check_bbae76bc49ab_44 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "居家养老服务机构，是指依法成立并从事居家养老服务的法人或者非法人组织", "居家养老服务中心，是指为居住在乡镇、街道辖区内的老年人提供各类综合性居家养老服务，可辐射周边进行资源统筹利用的区域性居家养老服务场所或者机构"⟩
theorem rule_bbae76bc49ab_44 (e : Evidence) (i : Position) :
    review check_bbae76bc49ab_44 e i = .listed ↔
    e.applies check_bbae76bc49ab_44 i (words check_bbae76bc49ab_44 i) = .yes ∧
    e.fact check_bbae76bc49ab_44 i (words check_bbae76bc49ab_44 i) = .yes :=
  positive_iff check_bbae76bc49ab_44 e i
example : tests check_bbae76bc49ab_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第二十八条（节选）　下列排水单位和个人应当配建相应的隔油池、格栅井、沉泥井、沉砂池、毛发收集池等污水预处理设施，并定期清疏，保障设施正常运行:（一）从事工业、建筑、餐饮、医疗等活动的；（二）农贸市场、加油站、垃圾中转站；
按引导语核对前两项的归属
-/
def check_dc034aa30139_28 : Rule :=
  ⟨"下列排水单位和个人应当配建相应的隔油池、格栅井、沉泥井、沉砂池、毛发收集池等污水预处理设施，并定期清疏，保障设施正常运行", .member, "从事工业、建筑、餐饮、医疗等活动的", "农贸市场、加油站、垃圾中转站"⟩
theorem rule_dc034aa30139_28 (e : Evidence) (i : Position) :
    review check_dc034aa30139_28 e i = .listed ↔
    e.applies check_dc034aa30139_28 i (words check_dc034aa30139_28 i) = .yes ∧
    e.fact check_dc034aa30139_28 i (words check_dc034aa30139_28 i) = .yes :=
  positive_iff check_dc034aa30139_28 e i
example : tests check_dc034aa30139_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三十条（节选）　城镇排水设施安全保护范围按照下列规定划定，并由城市管理部门设置保护标识，向社会公布，国家另有规定的除外：（一）直径六百毫米以上排水管道外壁两侧各五米区域；（二）直径不足六百毫米排水管道外壁两侧各二点五米区域；
按引导语核对前两项的归属
-/
def check_dc034aa30139_30 : Rule :=
  ⟨"城镇排水设施安全保护范围按照下列规定划定，并由城市管理部门设置保护标识，向社会公布，国家另有规定的除外", .member, "直径六百毫米以上排水管道外壁两侧各五米区域", "直径不足六百毫米排水管道外壁两侧各二点五米区域"⟩
theorem rule_dc034aa30139_30 (e : Evidence) (i : Position) :
    review check_dc034aa30139_30 e i = .listed ↔
    e.applies check_dc034aa30139_30 i (words check_dc034aa30139_30 i) = .yes ∧
    e.fact check_dc034aa30139_30 i (words check_dc034aa30139_30 i) = .yes :=
  positive_iff check_dc034aa30139_30 e i
example : tests check_dc034aa30139_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第六条（节选）　公民应当践行社会主义核心价值观，爱国敬业，遵纪守法，明理善德，弘扬传统美德、社会公德、家庭美德，提升个人品德，倡导下列行为：（一）保护生态，珍惜资源，低碳生活，垃圾分类投放；（二）文明出行，礼让为先；
按引导语核对前两项的归属
-/
def check_32d176ff7408_6 : Rule :=
  ⟨"公民应当践行社会主义核心价值观，爱国敬业，遵纪守法，明理善德，弘扬传统美德、社会公德、家庭美德，提升个人品德，倡导下列行为", .member, "保护生态，珍惜资源，低碳生活，垃圾分类投放", "文明出行，礼让为先"⟩
theorem rule_32d176ff7408_6 (e : Evidence) (i : Position) :
    review check_32d176ff7408_6 e i = .listed ↔
    e.applies check_32d176ff7408_6 i (words check_32d176ff7408_6 i) = .yes ∧
    e.fact check_32d176ff7408_6 i (words check_32d176ff7408_6 i) = .yes :=
  positive_iff check_32d176ff7408_6 e i
example : tests check_32d176ff7408_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第十九条（节选）　楠溪江保护范围内禁止下列污染环境、破坏生态的行为：（一）违反规定建设畜禽养殖场；（二）河道采砂；
按引导语核对前两项禁止事项
-/
def check_081b90d7483a_19 : Rule :=
  ⟨"楠溪江保护范围内禁止下列污染环境、破坏生态的行为", .ban, "违反规定建设畜禽养殖场", "河道采砂"⟩
theorem rule_081b90d7483a_19 (e : Evidence) (i : Position) :
    review check_081b90d7483a_19 e i = .prohibited ↔
    e.applies check_081b90d7483a_19 i (words check_081b90d7483a_19 i) = .yes ∧
    e.fact check_081b90d7483a_19 i (words check_081b90d7483a_19 i) = .yes :=
  positive_iff check_081b90d7483a_19 e i
example : tests check_081b90d7483a_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第十六条（节选）　生态环境主管部门或者其他负有生态环境服务活动监督管理职责的部门实施监督检查，有权采取下列措施，有关单位和人员应当予以配合，不得拒绝、阻挠或者弄虚作假：（一）进行现场检查；（二）向生态环境服务机构及其从业人员、其他有关单位和个人调查有关情况；
按引导语核对前两项的归属
-/
def check_ab14418ded0d_16 : Rule :=
  ⟨"生态环境主管部门或者其他负有生态环境服务活动监督管理职责的部门实施监督检查，有权采取下列措施，有关单位和人员应当予以配合，不得拒绝、阻挠或者弄虚作假", .member, "进行现场检查", "向生态环境服务机构及其从业人员、其他有关单位和个人调查有关情况"⟩
theorem rule_ab14418ded0d_16 (e : Evidence) (i : Position) :
    review check_ab14418ded0d_16 e i = .listed ↔
    e.applies check_ab14418ded0d_16 i (words check_ab14418ded0d_16 i) = .yes ∧
    e.fact check_ab14418ded0d_16 i (words check_ab14418ded0d_16 i) = .yes :=
  positive_iff check_ab14418ded0d_16 e i
example : tests check_ab14418ded0d_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第三十条（节选）　禁止下列影响轨道交通公共场所容貌、环境卫生和公共秩序的行为：（一）在车站、列车等轨道交通设施设备上涂写、喷涂、刻画，擅自张贴、悬挂物品；（二）在车站、列车内随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、包装物、口香糖等废弃物；
按引导语核对前两项禁止事项
-/
def check_c206b574bfef_30 : Rule :=
  ⟨"禁止下列影响轨道交通公共场所容貌、环境卫生和公共秩序的行为", .ban, "在车站、列车等轨道交通设施设备上涂写、喷涂、刻画，擅自张贴、悬挂物品", "在车站、列车内随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、包装物、口香糖等废弃物"⟩
theorem rule_c206b574bfef_30 (e : Evidence) (i : Position) :
    review check_c206b574bfef_30 e i = .prohibited ↔
    e.applies check_c206b574bfef_30 i (words check_c206b574bfef_30 i) = .yes ∧
    e.fact check_c206b574bfef_30 i (words check_c206b574bfef_30 i) = .yes :=
  positive_iff check_c206b574bfef_30 e i
example : tests check_c206b574bfef_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
