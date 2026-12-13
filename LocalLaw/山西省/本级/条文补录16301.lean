import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第十六条（节选）　在万家寨水库、头马营出水口至汾河水库的天然河道及汾河水库范围内，禁止下列行为:（一）直接或者间接向水体排放污水、废液，倾倒垃圾、废渣等固体废物;（二）在滩地和岸坡堆放、存贮垃圾、废渣等固体废物;
按引导语核对前两项禁止事项
-/
def check_8e94426cd2ad_16 : Rule :=
  ⟨"在万家寨水库、头马营出水口至汾河水库的天然河道及汾河水库范围内，禁止下列行为", .ban, "直接或者间接向水体排放污水、废液，倾倒垃圾、废渣等固体废物", "在滩地和岸坡堆放、存贮垃圾、废渣等固体废物"⟩
theorem rule_8e94426cd2ad_16 (e : Evidence) (i : Position) :
    review check_8e94426cd2ad_16 e i = .prohibited ↔
    e.applies check_8e94426cd2ad_16 i (words check_8e94426cd2ad_16 i) = .yes ∧
    e.fact check_8e94426cd2ad_16 i (words check_8e94426cd2ad_16 i) = .yes :=
  positive_iff check_8e94426cd2ad_16 e i
example : tests check_8e94426cd2ad_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第十四条（节选）　五台山文化景观保护对象包括文化资源和自然资源，按照下列要求实施分类保护：（一）文化资源，保障以佛光寺、显通寺、塔院寺、菩萨顶、殊像寺等为代表的古建筑群以及其他文化遗存和以佛塔、雕塑、壁画、石刻碑刻等为代表的文物的安全，保持其历史文化风貌；保障以佛教音乐等为代表的非物质文化遗产的真实性、整体性和传承性。（二）自然资源，保障以冰缘地貌、新生代夷平面等为代表的地质地貌遗迹和北魏以来的朝台线路沿线地形地貌的完整性；保障以臭冷杉、裂唇虎舌兰、亚高山草甸等为代表的植物资源，以华北豹、黄斑苇鸡等为代表的野生动物资源的安全，维护生物多样性和生态平衡。
按引导语核对前两项的归属
-/
def check_92055c2e7f47_14 : Rule :=
  ⟨"五台山文化景观保护对象包括文化资源和自然资源，按照下列要求实施分类保护", .member, "文化资源，保障以佛光寺、显通寺、塔院寺、菩萨顶、殊像寺等为代表的古建筑群以及其他文化遗存和以佛塔、雕塑、壁画、石刻碑刻等为代表的文物的安全，保持其历史文化风貌；保障以佛教音乐等为代表的非物质文化遗产的真实性、整体性和传承性", "自然资源，保障以冰缘地貌、新生代夷平面等为代表的地质地貌遗迹和北魏以来的朝台线路沿线地形地貌的完整性；保障以臭冷杉、裂唇虎舌兰、亚高山草甸等为代表的植物资源，以华北豹、黄斑苇鸡等为代表的野生动物资源的安全，维护生物多样性和生态平衡"⟩
theorem rule_92055c2e7f47_14 (e : Evidence) (i : Position) :
    review check_92055c2e7f47_14 e i = .listed ↔
    e.applies check_92055c2e7f47_14 i (words check_92055c2e7f47_14 i) = .yes ∧
    e.fact check_92055c2e7f47_14 i (words check_92055c2e7f47_14 i) = .yes :=
  positive_iff check_92055c2e7f47_14 e i
example : tests check_92055c2e7f47_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第六条（节选）　省人民代表大会常务委员会人事代表工作委员会（以下简称人事代表工作委员会）应当树立为代表服务的意识，提供下列服务保障：（一）负责代表建议、批评和意见的提出、交办、办理和督办等环节的统筹指导、组织协调和服务保障工作；（二）组织代表学习培训，有针对性地为代表讲授如何提出高质量的建议、批评和意见，邀请履职经验丰富、提出建议、批评和意见质量较高的代表交流经验；
按引导语核对前两项的归属
-/
def check_3cdd77cc9c63_6 : Rule :=
  ⟨"省人民代表大会常务委员会人事代表工作委员会（以下简称人事代表工作委员会）应当树立为代表服务的意识，提供下列服务保障", .member, "负责代表建议、批评和意见的提出、交办、办理和督办等环节的统筹指导、组织协调和服务保障工作", "组织代表学习培训，有针对性地为代表讲授如何提出高质量的建议、批评和意见，邀请履职经验丰富、提出建议、批评和意见质量较高的代表交流经验"⟩
theorem rule_3cdd77cc9c63_6 (e : Evidence) (i : Position) :
    review check_3cdd77cc9c63_6 e i = .listed ↔
    e.applies check_3cdd77cc9c63_6 i (words check_3cdd77cc9c63_6 i) = .yes ∧
    e.fact check_3cdd77cc9c63_6 i (words check_3cdd77cc9c63_6 i) = .yes :=
  positive_iff check_3cdd77cc9c63_6 e i
example : tests check_3cdd77cc9c63_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第九条（节选）　下列事项可以作为代表议案提出：（一）制定、修改、废止或者解释地方性法规的；（二）由省人民代表大会及其常务委员会决定或者批准的本行政区域内的重大事项的；
按引导语核对前两项的归属
-/
def check_fdab52b8d9b8_9 : Rule :=
  ⟨"下列事项可以作为代表议案提出", .member, "制定、修改、废止或者解释地方性法规的", "由省人民代表大会及其常务委员会决定或者批准的本行政区域内的重大事项的"⟩
theorem rule_fdab52b8d9b8_9 (e : Evidence) (i : Position) :
    review check_fdab52b8d9b8_9 e i = .listed ↔
    e.applies check_fdab52b8d9b8_9 i (words check_fdab52b8d9b8_9 i) = .yes ∧
    e.fact check_fdab52b8d9b8_9 i (words check_fdab52b8d9b8_9 i) = .yes :=
  positive_iff check_fdab52b8d9b8_9 e i
example : tests check_fdab52b8d9b8_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第十八条（节选）　议案审查委员会对代表议案提出如下审查意见：（一）符合法定条件，且提出需要解决的问题的条件比较成熟，方案具体可行的，建议由主席团决定是否列入本次会议议程进行审议；（二）符合法定条件，但其必要性、可行性需要进一步研究的，建议由主席团决定交常务委员会或者省人民代表大会有关专门委员会在闭会期间审议；
按引导语核对前两项的归属
-/
def check_fdab52b8d9b8_18 : Rule :=
  ⟨"议案审查委员会对代表议案提出如下审查意见", .member, "符合法定条件，且提出需要解决的问题的条件比较成熟，方案具体可行的，建议由主席团决定是否列入本次会议议程进行审议", "符合法定条件，但其必要性、可行性需要进一步研究的，建议由主席团决定交常务委员会或者省人民代表大会有关专门委员会在闭会期间审议"⟩
theorem rule_fdab52b8d9b8_18 (e : Evidence) (i : Position) :
    review check_fdab52b8d9b8_18 e i = .listed ↔
    e.applies check_fdab52b8d9b8_18 i (words check_fdab52b8d9b8_18 i) = .yes ∧
    e.fact check_fdab52b8d9b8_18 i (words check_fdab52b8d9b8_18 i) = .yes :=
  positive_iff check_fdab52b8d9b8_18 e i
example : tests check_fdab52b8d9b8_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第三十六条（节选）　违反本条例规定，企业有下列行为之一的，由县级以上人民政府劳动行政部门给予警告，并责令限期改正；逾期不改的，依法予以处罚：（一）职工方提出协商要约，无正当理由拒绝协商或者逾期不答复的；（二）拒绝提供或者不如实提供工资集体协商所需资料的；
按引导语核对前两项的归属
-/
def check_fa111cf5f5b2_36 : Rule :=
  ⟨"违反本条例规定，企业有下列行为之一的，由县级以上人民政府劳动行政部门给予警告，并责令限期改正；逾期不改的，依法予以处罚", .member, "职工方提出协商要约，无正当理由拒绝协商或者逾期不答复的", "拒绝提供或者不如实提供工资集体协商所需资料的"⟩
theorem rule_fa111cf5f5b2_36 (e : Evidence) (i : Position) :
    review check_fa111cf5f5b2_36 e i = .listed ↔
    e.applies check_fa111cf5f5b2_36 i (words check_fa111cf5f5b2_36 i) = .yes ∧
    e.fact check_fa111cf5f5b2_36 i (words check_fa111cf5f5b2_36 i) = .yes :=
  positive_iff check_fa111cf5f5b2_36 e i
example : tests check_fa111cf5f5b2_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十四条（节选）　违反本条例规定，体育设施管理单位有下列行为之一的，由县级以上人民政府体育行政部门责令限期改正;情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分:（一）未建立、健全体育设施安全管理制度的;（二）未按规定制定突发事件应急预案的;
按引导语核对前两项的归属
-/
def check_abbdf6758f1d_24 : Rule :=
  ⟨"违反本条例规定，体育设施管理单位有下列行为之一的，由县级以上人民政府体育行政部门责令限期改正;情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .member, "未建立、健全体育设施安全管理制度的", "未按规定制定突发事件应急预案的"⟩
theorem rule_abbdf6758f1d_24 (e : Evidence) (i : Position) :
    review check_abbdf6758f1d_24 e i = .listed ↔
    e.applies check_abbdf6758f1d_24 i (words check_abbdf6758f1d_24 i) = .yes ∧
    e.fact check_abbdf6758f1d_24 i (words check_abbdf6758f1d_24 i) = .yes :=
  positive_iff check_abbdf6758f1d_24 e i
example : tests check_abbdf6758f1d_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十一条（节选）　下列事项应当由省人民代表大会制定法规，但立法法第十一条规定的事项除外：（一）法律规定由省人民代表大会制定法规的事项；（二）本省行政区域内政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作中涉及全局且需要制定法规的特别重大事项；
按引导语核对前两项的归属
-/
def check_5801dd930fe3_11 : Rule :=
  ⟨"下列事项应当由省人民代表大会制定法规，但立法法第十一条规定的事项除外", .member, "法律规定由省人民代表大会制定法规的事项", "本省行政区域内政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作中涉及全局且需要制定法规的特别重大事项"⟩
theorem rule_5801dd930fe3_11 (e : Evidence) (i : Position) :
    review check_5801dd930fe3_11 e i = .listed ↔
    e.applies check_5801dd930fe3_11 i (words check_5801dd930fe3_11 i) = .yes ∧
    e.fact check_5801dd930fe3_11 i (words check_5801dd930fe3_11 i) = .yes :=
  positive_iff check_5801dd930fe3_11 e i
example : tests check_5801dd930fe3_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十二条（节选）　省人民代表大会常务委员会可以就下列事项制定法规，但立法法第十一条和本条例第十一条规定的事项除外：（一）为实施法律、行政法规，根据本省实际需要作出具体规定的事项；（二）国家尚未制定法律、行政法规而需要根据本省实际先行制定法规的事项；
按引导语核对前两项的归属
-/
def check_5801dd930fe3_12 : Rule :=
  ⟨"省人民代表大会常务委员会可以就下列事项制定法规，但立法法第十一条和本条例第十一条规定的事项除外", .member, "为实施法律、行政法规，根据本省实际需要作出具体规定的事项", "国家尚未制定法律、行政法规而需要根据本省实际先行制定法规的事项"⟩
theorem rule_5801dd930fe3_12 (e : Evidence) (i : Position) :
    review check_5801dd930fe3_12 e i = .listed ↔
    e.applies check_5801dd930fe3_12 i (words check_5801dd930fe3_12 i) = .yes ∧
    e.fact check_5801dd930fe3_12 i (words check_5801dd930fe3_12 i) = .yes :=
  positive_iff check_5801dd930fe3_12 e i
example : tests check_5801dd930fe3_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第十六条（节选）　除建设地质灾害防治工程外，在地质灾害危险区内禁止下列行为:（一）新建居民点;（二）新建、改建、扩建建设项目和矿山企业;
按引导语核对前两项的归属
-/
def check_97375abc40cf_16 : Rule :=
  ⟨"除建设地质灾害防治工程外，在地质灾害危险区内禁止下列行为", .member, "新建居民点", "新建、改建、扩建建设项目和矿山企业"⟩
theorem rule_97375abc40cf_16 (e : Evidence) (i : Position) :
    review check_97375abc40cf_16 e i = .listed ↔
    e.applies check_97375abc40cf_16 i (words check_97375abc40cf_16 i) = .yes ∧
    e.fact check_97375abc40cf_16 i (words check_97375abc40cf_16 i) = .yes :=
  positive_iff check_97375abc40cf_16 e i
example : tests check_97375abc40cf_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第五十九条（节选）　本条例下列用语的含义：（一）可回收物，是指适宜回收利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等。（二）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾。
按引导语核对前两项的归属
-/
def check_87fdbc05e6f0_59 : Rule :=
  ⟨"本条例下列用语的含义", .member, "可回收物，是指适宜回收利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等", "厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾"⟩
theorem rule_87fdbc05e6f0_59 (e : Evidence) (i : Position) :
    review check_87fdbc05e6f0_59 e i = .listed ↔
    e.applies check_87fdbc05e6f0_59 i (words check_87fdbc05e6f0_59 i) = .yes ∧
    e.fact check_87fdbc05e6f0_59 i (words check_87fdbc05e6f0_59 i) = .yes :=
  positive_iff check_87fdbc05e6f0_59 e i
example : tests check_87fdbc05e6f0_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三十七条（节选）　有下列行为之一的，外商投资企业工会或有关当事人可以向有关部门提出控告，或依法申请仲裁、提起诉讼;属于违反治安管理的，依照《中华人民共和国治安管理处罚条例》的规定处罚;构成犯罪的，依法追究刑事责任:（一）阻挠或变相阻挠职工依法组织和参加工会的;（二）拒绝向本企业工会提供必要的办公场所和设施的;
按引导语核对前两项的归属
-/
def check_0fb94d727ff2_37 : Rule :=
  ⟨"有下列行为之一的，外商投资企业工会或有关当事人可以向有关部门提出控告，或依法申请仲裁、提起诉讼;属于违反治安管理的，依照《中华人民共和国治安管理处罚条例》的规定处罚;构成犯罪的，依法追究刑事责任", .member, "阻挠或变相阻挠职工依法组织和参加工会的", "拒绝向本企业工会提供必要的办公场所和设施的"⟩
theorem rule_0fb94d727ff2_37 (e : Evidence) (i : Position) :
    review check_0fb94d727ff2_37 e i = .listed ↔
    e.applies check_0fb94d727ff2_37 i (words check_0fb94d727ff2_37 i) = .yes ∧
    e.fact check_0fb94d727ff2_37 i (words check_0fb94d727ff2_37 i) = .yes :=
  positive_iff check_0fb94d727ff2_37 e i
example : tests check_0fb94d727ff2_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第三十条（节选）　下列产生含挥发性有机物废气的活动，应当使用低挥发性有机物含量的原材料和工艺，按照规定在密闭空间或者设备中进行并安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放：（一）煤炭加工与转化；（二）燃油、溶剂的储存、运输和销售；
按引导语核对前两项的归属
-/
def check_224eedd27f0b_30 : Rule :=
  ⟨"下列产生含挥发性有机物废气的活动，应当使用低挥发性有机物含量的原材料和工艺，按照规定在密闭空间或者设备中进行并安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放", .member, "煤炭加工与转化", "燃油、溶剂的储存、运输和销售"⟩
theorem rule_224eedd27f0b_30 (e : Evidence) (i : Position) :
    review check_224eedd27f0b_30 e i = .listed ↔
    e.applies check_224eedd27f0b_30 i (words check_224eedd27f0b_30 i) = .yes ∧
    e.fact check_224eedd27f0b_30 i (words check_224eedd27f0b_30 i) = .yes :=
  positive_iff check_224eedd27f0b_30 e i
example : tests check_224eedd27f0b_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第十条（节选）　县级以上人民政府学校主管部门负责下列学校安全工作：（一）建立健全学校安全工作责任制和事故责任追究制；（二）指导、督促学校建立健全和落实安全管理制度；
按引导语核对前两项的归属
-/
def check_e27fb7a7b4a1_10 : Rule :=
  ⟨"县级以上人民政府学校主管部门负责下列学校安全工作", .member, "建立健全学校安全工作责任制和事故责任追究制", "指导、督促学校建立健全和落实安全管理制度"⟩
theorem rule_e27fb7a7b4a1_10 (e : Evidence) (i : Position) :
    review check_e27fb7a7b4a1_10 e i = .listed ↔
    e.applies check_e27fb7a7b4a1_10 i (words check_e27fb7a7b4a1_10 i) = .yes ∧
    e.fact check_e27fb7a7b4a1_10 i (words check_e27fb7a7b4a1_10 i) = .yes :=
  positive_iff check_e27fb7a7b4a1_10 e i
example : tests check_e27fb7a7b4a1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第十条（节选）　生产经营单位应当建立下列有关安全生产管理制度：（一）安全生产委员会制度；（二）安全生产费用提取、使用和管理制度；
按引导语核对前两项义务
-/
def check_d5ea0dcba52e_10 : Rule :=
  ⟨"生产经营单位应当建立下列有关安全生产管理制度", .must, "安全生产委员会制度", "安全生产费用提取、使用和管理制度"⟩
theorem rule_d5ea0dcba52e_10 (e : Evidence) (i : Position) :
    review check_d5ea0dcba52e_10 e i = .fulfilled ↔
    e.applies check_d5ea0dcba52e_10 i (words check_d5ea0dcba52e_10 i) = .yes ∧
    e.fact check_d5ea0dcba52e_10 i (words check_d5ea0dcba52e_10 i) = .yes :=
  positive_iff check_d5ea0dcba52e_10 e i
example : tests check_d5ea0dcba52e_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第五十一条（节选）　生产经营单位对从业人员安全生产教育和培训的主要内容包括：（一）安全生产法律、法规和政策；（二）从业人员在安全生产方面的权利和义务；
按引导语核对前两项的归属
-/
def check_d5ea0dcba52e_51 : Rule :=
  ⟨"生产经营单位对从业人员安全生产教育和培训的主要内容包括", .member, "安全生产法律、法规和政策", "从业人员在安全生产方面的权利和义务"⟩
theorem rule_d5ea0dcba52e_51 (e : Evidence) (i : Position) :
    review check_d5ea0dcba52e_51 e i = .listed ↔
    e.applies check_d5ea0dcba52e_51 i (words check_d5ea0dcba52e_51 i) = .yes ∧
    e.fact check_d5ea0dcba52e_51 i (words check_d5ea0dcba52e_51 i) = .yes :=
  positive_iff check_d5ea0dcba52e_51 e i
example : tests check_d5ea0dcba52e_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第五条（节选）　县级以上的各级人民代表大会专门委员会、常务委员会工作机构和办事机构，乡、镇的人民代表大会主席团是代表执行代表职务的集体服务机构，为代表执行代表职务提供下列服务保障：（一）及时向代表提供信息资料；（二）采取多种方式同代表保持联系；
按引导语核对前两项的归属
-/
def check_7c3410b654ad_5 : Rule :=
  ⟨"县级以上的各级人民代表大会专门委员会、常务委员会工作机构和办事机构，乡、镇的人民代表大会主席团是代表执行代表职务的集体服务机构，为代表执行代表职务提供下列服务保障", .member, "及时向代表提供信息资料", "采取多种方式同代表保持联系"⟩
theorem rule_7c3410b654ad_5 (e : Evidence) (i : Position) :
    review check_7c3410b654ad_5 e i = .listed ↔
    e.applies check_7c3410b654ad_5 i (words check_7c3410b654ad_5 i) = .yes ∧
    e.fact check_7c3410b654ad_5 i (words check_7c3410b654ad_5 i) = .yes :=
  positive_iff check_7c3410b654ad_5 e i
example : tests check_7c3410b654ad_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第四条（节选）　县级以上人民政府渔业行政主管部门主管本行政区域的渔业工作，其主要职责是：（一）负责有关渔业法律、法规在本行政区域的具体实施；（二）为促进渔业生产和水产市场的发展提供服务；
按引导语核对前两项义务
-/
def check_5926530a6f55_4 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门主管本行政区域的渔业工作，其主要职责是", .must, "负责有关渔业法律、法规在本行政区域的具体实施", "为促进渔业生产和水产市场的发展提供服务"⟩
theorem rule_5926530a6f55_4 (e : Evidence) (i : Position) :
    review check_5926530a6f55_4 e i = .fulfilled ↔
    e.applies check_5926530a6f55_4 i (words check_5926530a6f55_4 i) = .yes ∧
    e.fact check_5926530a6f55_4 i (words check_5926530a6f55_4 i) = .yes :=
  positive_iff check_5926530a6f55_4 e i
example : tests check_5926530a6f55_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第七十五条（节选）　机动车驾驶人有下列行为之一的，处二百元罚款:（一）连续驾驶超过四小时未停车休息或者停车休息时间少于二十分钟的;（二）在有禁止掉头或者禁止左转弯标志、标线的地点以及在铁路道口、桥梁、隧道等容易发生危险的路段掉头，在没有禁止掉头或者没有禁止左转弯标志、标线的地点掉头时妨碍正常行驶的其他车辆和行人通行，或者不按规定会车、倒车的;
按引导语核对前两项的归属
-/
def check_4729a5747ba5_75 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处二百元罚款", .member, "连续驾驶超过四小时未停车休息或者停车休息时间少于二十分钟的", "在有禁止掉头或者禁止左转弯标志、标线的地点以及在铁路道口、桥梁、隧道等容易发生危险的路段掉头，在没有禁止掉头或者没有禁止左转弯标志、标线的地点掉头时妨碍正常行驶的其他车辆和行人通行，或者不按规定会车、倒车的"⟩
theorem rule_4729a5747ba5_75 (e : Evidence) (i : Position) :
    review check_4729a5747ba5_75 e i = .listed ↔
    e.applies check_4729a5747ba5_75 i (words check_4729a5747ba5_75 i) = .yes ∧
    e.fact check_4729a5747ba5_75 i (words check_4729a5747ba5_75 i) = .yes :=
  positive_iff check_4729a5747ba5_75 e i
example : tests check_4729a5747ba5_75 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第九十二条（节选）　交通警察有下列行为之一的，依法给予行政处分;在作出行政处分决定前，可以停止其执行职务，必要时可以予以禁闭;给当事人造成损失的，应当依法承担赔偿责任:（一）违反道路交通安全法律、法规发放机动车登记证书、号牌、行驶证、检验合格标志、驾驶证的;（二）不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的;
按引导语核对前两项的归属
-/
def check_4729a5747ba5_92 : Rule :=
  ⟨"交通警察有下列行为之一的，依法给予行政处分;在作出行政处分决定前，可以停止其执行职务，必要时可以予以禁闭;给当事人造成损失的，应当依法承担赔偿责任", .member, "违反道路交通安全法律、法规发放机动车登记证书、号牌、行驶证、检验合格标志、驾驶证的", "不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的"⟩
theorem rule_4729a5747ba5_92 (e : Evidence) (i : Position) :
    review check_4729a5747ba5_92 e i = .listed ↔
    e.applies check_4729a5747ba5_92 i (words check_4729a5747ba5_92 i) = .yes ∧
    e.fact check_4729a5747ba5_92 i (words check_4729a5747ba5_92 i) = .yes :=
  positive_iff check_4729a5747ba5_92 e i
example : tests check_4729a5747ba5_92 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第三十条（节选）　违反本办法，尚构不成犯罪的，由县级以上野生动物保护主管部门按下列规定进行处罚：（一）违反本办法第二十三条第二款规定，隐瞒不报并私自处理野生动物的，没收实物或违法所得，可并处实物价值一倍的罚款；（二）破坏重点保护野生动物栖息地，责令停止破坏行为，并依照有关法律法规的规定处罚。
按引导语核对前两项的归属
-/
def check_d9f667b498b0_30 : Rule :=
  ⟨"违反本办法，尚构不成犯罪的，由县级以上野生动物保护主管部门按下列规定进行处罚", .member, "违反本办法第二十三条第二款规定，隐瞒不报并私自处理野生动物的，没收实物或违法所得，可并处实物价值一倍的罚款", "破坏重点保护野生动物栖息地，责令停止破坏行为，并依照有关法律法规的规定处罚"⟩
theorem rule_d9f667b498b0_30 (e : Evidence) (i : Position) :
    review check_d9f667b498b0_30 e i = .listed ↔
    e.applies check_d9f667b498b0_30 i (words check_d9f667b498b0_30 i) = .yes ∧
    e.fact check_d9f667b498b0_30 i (words check_d9f667b498b0_30 i) = .yes :=
  positive_iff check_d9f667b498b0_30 e i
example : tests check_d9f667b498b0_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十一条（节选）　游行、示威队伍在下列路段不得停留，但因发生意外情况，经人民警察许可停留的除外：（一）道路交叉口、铁道路口、桥梁、隧道等路段；（二）长途汽车站、消防队、医院等门口两侧各三十米路段；
按引导语核对前两项的归属
-/
def check_0e4272cdcfeb_21 : Rule :=
  ⟨"游行、示威队伍在下列路段不得停留，但因发生意外情况，经人民警察许可停留的除外", .member, "道路交叉口、铁道路口、桥梁、隧道等路段", "长途汽车站、消防队、医院等门口两侧各三十米路段"⟩
theorem rule_0e4272cdcfeb_21 (e : Evidence) (i : Position) :
    review check_0e4272cdcfeb_21 e i = .listed ↔
    e.applies check_0e4272cdcfeb_21 i (words check_0e4272cdcfeb_21 i) = .yes ∧
    e.fact check_0e4272cdcfeb_21 i (words check_0e4272cdcfeb_21 i) = .yes :=
  positive_iff check_0e4272cdcfeb_21 e i
example : tests check_0e4272cdcfeb_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第四十八条（节选）　下列建筑市场活动不适用本条例：（一）交通、水利、能源、矿山、通信等专业建设工程附属或者辅助运行的房屋建筑；（二）依法核定作为文物保护的纪念建筑物和古建筑；
按引导语核对前两项的归属
-/
def check_b7b396a2af4b_48 : Rule :=
  ⟨"下列建筑市场活动不适用本条例", .member, "交通、水利、能源、矿山、通信等专业建设工程附属或者辅助运行的房屋建筑", "依法核定作为文物保护的纪念建筑物和古建筑"⟩
theorem rule_b7b396a2af4b_48 (e : Evidence) (i : Position) :
    review check_b7b396a2af4b_48 e i = .listed ↔
    e.applies check_b7b396a2af4b_48 i (words check_b7b396a2af4b_48 i) = .yes ∧
    e.fact check_b7b396a2af4b_48 i (words check_b7b396a2af4b_48 i) = .yes :=
  positive_iff check_b7b396a2af4b_48 e i
example : tests check_b7b396a2af4b_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第二十三条（节选）　对未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的下列建设工程，产权人应当委托具有资质的单位进行抗震鉴定,并根据鉴定结论采取抗震加固等措施：（一）重大建设工程和可能产生严重次生灾害的建设工程；（二）学校、幼儿园、文化馆、博物馆、图书馆、展览馆、体育（场）馆、影剧院、医院、商场、候车室等建设工程；
按引导语核对前两项的归属
-/
def check_638e27c35494_23 : Rule :=
  ⟨"对未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的下列建设工程，产权人应当委托具有资质的单位进行抗震鉴定,并根据鉴定结论采取抗震加固等措施", .member, "重大建设工程和可能产生严重次生灾害的建设工程", "学校、幼儿园、文化馆、博物馆、图书馆、展览馆、体育（场）馆、影剧院、医院、商场、候车室等建设工程"⟩
theorem rule_638e27c35494_23 (e : Evidence) (i : Position) :
    review check_638e27c35494_23 e i = .listed ↔
    e.applies check_638e27c35494_23 i (words check_638e27c35494_23 i) = .yes ∧
    e.fact check_638e27c35494_23 i (words check_638e27c35494_23 i) = .yes :=
  positive_iff check_638e27c35494_23 e i
example : tests check_638e27c35494_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第十九条（节选）　在文物保护单位的保护范围内，禁止进行下列可能影响文物保护单位安全及其环境的活动：（一）挖砂、采石、取土；（二）在文物本体上刻划、涂污、涂画、张贴；
按引导语核对前两项禁止事项
-/
def check_b8ccdbd0218a_19 : Rule :=
  ⟨"在文物保护单位的保护范围内，禁止进行下列可能影响文物保护单位安全及其环境的活动", .ban, "挖砂、采石、取土", "在文物本体上刻划、涂污、涂画、张贴"⟩
theorem rule_b8ccdbd0218a_19 (e : Evidence) (i : Position) :
    review check_b8ccdbd0218a_19 e i = .prohibited ↔
    e.applies check_b8ccdbd0218a_19 i (words check_b8ccdbd0218a_19 i) = .yes ∧
    e.fact check_b8ccdbd0218a_19 i (words check_b8ccdbd0218a_19 i) = .yes :=
  positive_iff check_b8ccdbd0218a_19 e i
example : tests check_b8ccdbd0218a_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第三十五条（节选）　未成年人的父母或者其他监护人应当提高网络素养，规范自身使用网络的行为，加强对未成年人使用网络行为的引导和监督，并履行下列义务：（一）在智能终端产品上安装未成年人网络保护软件、选择适合未成年人的服务模式和管理功能，避免将成年人使用的手机或者其他智能终端产品随意交由未成年人使用；（二）合理安排未成年人使用网络的时间，有效预防未成年人沉迷网络；
按引导语核对前两项的归属
-/
def check_cb49d8ffcad8_35 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当提高网络素养，规范自身使用网络的行为，加强对未成年人使用网络行为的引导和监督，并履行下列义务", .member, "在智能终端产品上安装未成年人网络保护软件、选择适合未成年人的服务模式和管理功能，避免将成年人使用的手机或者其他智能终端产品随意交由未成年人使用", "合理安排未成年人使用网络的时间，有效预防未成年人沉迷网络"⟩
theorem rule_cb49d8ffcad8_35 (e : Evidence) (i : Position) :
    review check_cb49d8ffcad8_35 e i = .listed ↔
    e.applies check_cb49d8ffcad8_35 i (words check_cb49d8ffcad8_35 i) = .yes ∧
    e.fact check_cb49d8ffcad8_35 i (words check_cb49d8ffcad8_35 i) = .yes :=
  positive_iff check_cb49d8ffcad8_35 e i
example : tests check_cb49d8ffcad8_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第十三条（节选）　除法律、法规和国家另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标项目的招标人，不得实施下列行为：（一）违法设置限制或者排斥民营企业和个体工商户的条件；（二）限定供应商、投标人的所有制形式、组织形式或者股权结构；
按引导语核对前两项的归属
-/
def check_f5bc3fadea96_13 : Rule :=
  ⟨"除法律、法规和国家另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标项目的招标人，不得实施下列行为", .member, "违法设置限制或者排斥民营企业和个体工商户的条件", "限定供应商、投标人的所有制形式、组织形式或者股权结构"⟩
theorem rule_f5bc3fadea96_13 (e : Evidence) (i : Position) :
    review check_f5bc3fadea96_13 e i = .listed ↔
    e.applies check_f5bc3fadea96_13 i (words check_f5bc3fadea96_13 i) = .yes ∧
    e.fact check_f5bc3fadea96_13 i (words check_f5bc3fadea96_13 i) = .yes :=
  positive_iff check_f5bc3fadea96_13 e i
example : tests check_f5bc3fadea96_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第十条（节选）　永久性生态公益林应当在下列林地范围内按照先后顺序划定，不得重复交叉：（一）汾河、桑干河、滹沱河、浊漳河、沁河以及流域面积大于一千平方公里的河流源头、河道管理范围外两岸的林地；（二）中型以上水库周围、主要岩溶泉重点保护区域的林地；
按引导语核对前两项的归属
-/
def check_52ff6c746df4_10 : Rule :=
  ⟨"永久性生态公益林应当在下列林地范围内按照先后顺序划定，不得重复交叉", .member, "汾河、桑干河、滹沱河、浊漳河、沁河以及流域面积大于一千平方公里的河流源头、河道管理范围外两岸的林地", "中型以上水库周围、主要岩溶泉重点保护区域的林地"⟩
theorem rule_52ff6c746df4_10 (e : Evidence) (i : Position) :
    review check_52ff6c746df4_10 e i = .listed ↔
    e.applies check_52ff6c746df4_10 i (words check_52ff6c746df4_10 i) = .yes ∧
    e.fact check_52ff6c746df4_10 i (words check_52ff6c746df4_10 i) = .yes :=
  positive_iff check_52ff6c746df4_10 e i
example : tests check_52ff6c746df4_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第十七条（节选）　任何单位和个人不得改变永久性生态公益林用途或者占用永久性生态公益林地，下列情形除外：（一）国家重点建设项目和省重点基础设施建设项目选址无法避让，确需占用永久性生态公益林地的，应当依照有关法律法规规定办理林地使用手续；（二）符合省级以上自然保护区、森林公园、湿地公园、沙漠公园总体规划的建设项目和保护永久性生态公益林的工程设施，依照有关法律法规的规定办理林地使用手续；
按引导语核对前两项的归属
-/
def check_52ff6c746df4_17 : Rule :=
  ⟨"任何单位和个人不得改变永久性生态公益林用途或者占用永久性生态公益林地，下列情形除外", .member, "国家重点建设项目和省重点基础设施建设项目选址无法避让，确需占用永久性生态公益林地的，应当依照有关法律法规规定办理林地使用手续", "符合省级以上自然保护区、森林公园、湿地公园、沙漠公园总体规划的建设项目和保护永久性生态公益林的工程设施，依照有关法律法规的规定办理林地使用手续"⟩
theorem rule_52ff6c746df4_17 (e : Evidence) (i : Position) :
    review check_52ff6c746df4_17 e i = .listed ↔
    e.applies check_52ff6c746df4_17 i (words check_52ff6c746df4_17 i) = .yes ∧
    e.fact check_52ff6c746df4_17 i (words check_52ff6c746df4_17 i) = .yes :=
  positive_iff check_52ff6c746df4_17 e i
example : tests check_52ff6c746df4_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十一条（节选）　流域内设区的市、县（市、区）人民政府应当采取下列措施，扩大引黄水使用规模，保护地下水资源:（一）在地下水超采地区，严格控制开采地下水。在地下水严重超采地区，依法划定地下水禁止开采或者限制开采区;（二）按照批准的方案，依法收回取水许可证，关闭自备水井;
按引导语核对前两项的归属
-/
def check_e47aae4d68ce_11 : Rule :=
  ⟨"流域内设区的市、县（市、区）人民政府应当采取下列措施，扩大引黄水使用规模，保护地下水资源", .member, "在地下水超采地区，严格控制开采地下水。在地下水严重超采地区，依法划定地下水禁止开采或者限制开采区", "按照批准的方案，依法收回取水许可证，关闭自备水井"⟩
theorem rule_e47aae4d68ce_11 (e : Evidence) (i : Position) :
    review check_e47aae4d68ce_11 e i = .listed ↔
    e.applies check_e47aae4d68ce_11 i (words check_e47aae4d68ce_11 i) = .yes ∧
    e.fact check_e47aae4d68ce_11 i (words check_e47aae4d68ce_11 i) = .yes :=
  positive_iff check_e47aae4d68ce_11 e i
example : tests check_e47aae4d68ce_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第十八条（节选）　在河道管理范围内，禁止下列活动：（一）建设妨碍行洪的建筑物、构筑物；（二）修建围堤、阻水渠道、阻水道路；
按引导语核对前两项禁止事项
-/
def check_5fd285067b00_18 : Rule :=
  ⟨"在河道管理范围内，禁止下列活动", .ban, "建设妨碍行洪的建筑物、构筑物", "修建围堤、阻水渠道、阻水道路"⟩
theorem rule_5fd285067b00_18 (e : Evidence) (i : Position) :
    review check_5fd285067b00_18 e i = .prohibited ↔
    e.applies check_5fd285067b00_18 i (words check_5fd285067b00_18 i) = .yes ∧
    e.fact check_5fd285067b00_18 i (words check_5fd285067b00_18 i) = .yes :=
  positive_iff check_5fd285067b00_18 e i
example : tests check_5fd285067b00_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第二十条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人等特定群体；（二）一户多残、重度残疾或者无固定生活来源的残疾人；
按引导语核对前两项的归属
-/
def check_5b0efa5aada2_20 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人等特定群体", "一户多残、重度残疾或者无固定生活来源的残疾人"⟩
theorem rule_5b0efa5aada2_20 (e : Evidence) (i : Position) :
    review check_5b0efa5aada2_20 e i = .listed ↔
    e.applies check_5b0efa5aada2_20 i (words check_5b0efa5aada2_20 i) = .yes ∧
    e.fact check_5b0efa5aada2_20 i (words check_5b0efa5aada2_20 i) = .yes :=
  positive_iff check_5b0efa5aada2_20 e i
example : tests check_5b0efa5aada2_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十五条（节选）　综合楼、商住楼和居民住宅区等建筑物的物业服务企业或者管理单位应当履行下列消防安全职责：（一）建立健全消防安全制度，落实消防安全责任；（二）开展消防安全宣传教育，普及消防安全常识；
按引导语核对前两项义务
-/
def check_926a84e4ae54_25 : Rule :=
  ⟨"综合楼、商住楼和居民住宅区等建筑物的物业服务企业或者管理单位应当履行下列消防安全职责", .must, "建立健全消防安全制度，落实消防安全责任", "开展消防安全宣传教育，普及消防安全常识"⟩
theorem rule_926a84e4ae54_25 (e : Evidence) (i : Position) :
    review check_926a84e4ae54_25 e i = .fulfilled ↔
    e.applies check_926a84e4ae54_25 i (words check_926a84e4ae54_25 i) = .yes ∧
    e.fact check_926a84e4ae54_25 i (words check_926a84e4ae54_25 i) = .yes :=
  positive_iff check_926a84e4ae54_25 e i
example : tests check_926a84e4ae54_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第三十条（节选）　违反本条例规定，有下列情形之一，由国家安全机关给予警告，责令限期改正；逾期未改正的，暂扣许可证件；拒不改正或者无法改正的，责令停止建设或者使用，吊销已发放的许可证件，或者建议有关主管部门依法予以处理：（一）擅自变更许可确定的条件进行建设、管理、使用的；（二）未经验收，擅自投入使用的；
按引导语核对前两项的归属
-/
def check_7d93b769f2d4_30 : Rule :=
  ⟨"违反本条例规定，有下列情形之一，由国家安全机关给予警告，责令限期改正；逾期未改正的，暂扣许可证件；拒不改正或者无法改正的，责令停止建设或者使用，吊销已发放的许可证件，或者建议有关主管部门依法予以处理", .member, "擅自变更许可确定的条件进行建设、管理、使用的", "未经验收，擅自投入使用的"⟩
theorem rule_7d93b769f2d4_30 (e : Evidence) (i : Position) :
    review check_7d93b769f2d4_30 e i = .listed ↔
    e.applies check_7d93b769f2d4_30 i (words check_7d93b769f2d4_30 i) = .yes ∧
    e.fact check_7d93b769f2d4_30 i (words check_7d93b769f2d4_30 i) = .yes :=
  positive_iff check_7d93b769f2d4_30 e i
example : tests check_7d93b769f2d4_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第四十条（节选）　物业服务企业应当按照法律、法规规定和物业服务合同约定提供物业服务，并遵守下列规定：（一）提供的物业服务符合国家和本省的标准、规范，不得低于合同约定的服务等级或者质量标准；（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_17b1f4937134_40 : Rule :=
  ⟨"物业服务企业应当按照法律、法规规定和物业服务合同约定提供物业服务，并遵守下列规定", .member, "提供的物业服务符合国家和本省的标准、规范，不得低于合同约定的服务等级或者质量标准", "及时向业主、物业使用人告知安全、合理使用物业的注意事项"⟩
theorem rule_17b1f4937134_40 (e : Evidence) (i : Position) :
    review check_17b1f4937134_40 e i = .listed ↔
    e.applies check_17b1f4937134_40 i (words check_17b1f4937134_40 i) = .yes ∧
    e.fact check_17b1f4937134_40 i (words check_17b1f4937134_40 i) = .yes :=
  positive_iff check_17b1f4937134_40 e i
example : tests check_17b1f4937134_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第二十六条（节选）　在电力电缆保护区，不得从事下列影响电力设施安全的行为：（一）堆放杂物或者倾倒垃圾；（二）使用机械掘土、种植树木，新建、改建、扩建建筑物和构筑物；
按引导语核对前两项禁止事项
-/
def check_4992678c1e0e_26 : Rule :=
  ⟨"在电力电缆保护区，不得从事下列影响电力设施安全的行为", .ban, "堆放杂物或者倾倒垃圾", "使用机械掘土、种植树木，新建、改建、扩建建筑物和构筑物"⟩
theorem rule_4992678c1e0e_26 (e : Evidence) (i : Position) :
    review check_4992678c1e0e_26 e i = .prohibited ↔
    e.applies check_4992678c1e0e_26 i (words check_4992678c1e0e_26 i) = .yes ∧
    e.fact check_4992678c1e0e_26 i (words check_4992678c1e0e_26 i) = .yes :=
  positive_iff check_4992678c1e0e_26 e i
example : tests check_4992678c1e0e_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第十九条（节选）　采矿权申请人取得采矿权，应当符合下列规定:（一）申请开办的矿山建设规模应符合本省矿产资源开发规划，可供开采的矿产储量与矿山建设规模、服务年限相适应。矿山建设须符合规模生产原则;（二）有符合国家规定的矿山设计或者矿产开发利用方案，开采顺序、开采方法、选矿工艺及采、选矿设备必须科学、先进、合理、安全。开采回采率、采矿贫化率、选矿回收率指标能达到规定的要求，具体要求由省地质矿产主管部门制定;
按引导语核对前两项义务
-/
def check_d758c040305c_19 : Rule :=
  ⟨"采矿权申请人取得采矿权，应当符合下列规定", .must, "申请开办的矿山建设规模应符合本省矿产资源开发规划，可供开采的矿产储量与矿山建设规模、服务年限相适应。矿山建设须符合规模生产原则", "有符合国家规定的矿山设计或者矿产开发利用方案，开采顺序、开采方法、选矿工艺及采、选矿设备必须科学、先进、合理、安全。开采回采率、采矿贫化率、选矿回收率指标能达到规定的要求，具体要求由省地质矿产主管部门制定"⟩
theorem rule_d758c040305c_19 (e : Evidence) (i : Position) :
    review check_d758c040305c_19 e i = .fulfilled ↔
    e.applies check_d758c040305c_19 i (words check_d758c040305c_19 i) = .yes ∧
    e.fact check_d758c040305c_19 i (words check_d758c040305c_19 i) = .yes :=
  positive_iff check_d758c040305c_19 e i
example : tests check_d758c040305c_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十九条（节选）　科协经费来源是:（一）财政拨款;（二）团体会员缴纳的会费;
按引导语核对前两项的归属
-/
def check_07071f8c04c6_19 : Rule :=
  ⟨"科协经费来源是", .member, "财政拨款", "团体会员缴纳的会费"⟩
theorem rule_07071f8c04c6_19 (e : Evidence) (i : Position) :
    review check_07071f8c04c6_19 e i = .listed ↔
    e.applies check_07071f8c04c6_19 i (words check_07071f8c04c6_19 i) = .yes ∧
    e.fact check_07071f8c04c6_19 i (words check_07071f8c04c6_19 i) = .yes :=
  positive_iff check_07071f8c04c6_19 e i
example : tests check_07071f8c04c6_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第四十六条（节选）　在突发事件应对工作中，县级以上人民政府及有关部门和单位违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分:（一）未制定应急预案的;（二）未实行二十四小时值班的;
按引导语核对前两项的归属
-/
def check_3b529a425401_46 : Rule :=
  ⟨"在突发事件应对工作中，县级以上人民政府及有关部门和单位违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未制定应急预案的", "未实行二十四小时值班的"⟩
theorem rule_3b529a425401_46 (e : Evidence) (i : Position) :
    review check_3b529a425401_46 e i = .listed ↔
    e.applies check_3b529a425401_46 i (words check_3b529a425401_46 i) = .yes ∧
    e.fact check_3b529a425401_46 i (words check_3b529a425401_46 i) = .yes :=
  positive_iff check_3b529a425401_46 e i
example : tests check_3b529a425401_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第三十六条（节选）　行政执法机关有下列情形之一的，责令限期改正；逾期不改正的，给予通报批评等处理；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行或者拖延履行法定职责；（二）未实施行政裁量权基准制度；
按引导语核对前两项的归属
-/
def check_c7eb78371378_36 : Rule :=
  ⟨"行政执法机关有下列情形之一的，责令限期改正；逾期不改正的，给予通报批评等处理；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "不履行或者拖延履行法定职责", "未实施行政裁量权基准制度"⟩
theorem rule_c7eb78371378_36 (e : Evidence) (i : Position) :
    review check_c7eb78371378_36 e i = .listed ↔
    e.applies check_c7eb78371378_36 i (words check_c7eb78371378_36 i) = .yes ∧
    e.fact check_c7eb78371378_36 i (words check_c7eb78371378_36 i) = .yes :=
  positive_iff check_c7eb78371378_36 e i
example : tests check_c7eb78371378_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十七条（节选）　见义勇为基金、见义勇为专项资金的来源:（一）财政拨款;（二）境内外组织和个人的捐赠;
按引导语核对前两项的归属
-/
def check_bc1593e02c5e_27 : Rule :=
  ⟨"见义勇为基金、见义勇为专项资金的来源", .member, "财政拨款", "境内外组织和个人的捐赠"⟩
theorem rule_bc1593e02c5e_27 (e : Evidence) (i : Position) :
    review check_bc1593e02c5e_27 e i = .listed ↔
    e.applies check_bc1593e02c5e_27 i (words check_bc1593e02c5e_27 i) = .yes ∧
    e.fact check_bc1593e02c5e_27 i (words check_bc1593e02c5e_27 i) = .yes :=
  positive_iff check_bc1593e02c5e_27 e i
example : tests check_bc1593e02c5e_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第三十条（节选）　违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位、上级主管机关或者监察机关依法给予行政处分;构成犯罪的，依法追究刑事责任:（一）不按规定调查、核实、确认见义勇为行为的;（二）未采取有效措施保护见义勇为人员及其亲属的人身、财产安全的;
按引导语核对前两项的归属
-/
def check_bc1593e02c5e_30 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位、上级主管机关或者监察机关依法给予行政处分;构成犯罪的，依法追究刑事责任", .member, "不按规定调查、核实、确认见义勇为行为的", "未采取有效措施保护见义勇为人员及其亲属的人身、财产安全的"⟩
theorem rule_bc1593e02c5e_30 (e : Evidence) (i : Position) :
    review check_bc1593e02c5e_30 e i = .listed ↔
    e.applies check_bc1593e02c5e_30 i (words check_bc1593e02c5e_30 i) = .yes ∧
    e.fact check_bc1593e02c5e_30 i (words check_bc1593e02c5e_30 i) = .yes :=
  positive_iff check_bc1593e02c5e_30 e i
example : tests check_bc1593e02c5e_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第七条（节选）　任何单位和个人不得利用计算机信息系统制作、复制和传播含有下列内容的信息：（一）危害国家统一、主权和领土完整的；（二）危害国家安全的；
按引导语核对前两项禁止事项
-/
def check_8412fa87a1a9_7 : Rule :=
  ⟨"任何单位和个人不得利用计算机信息系统制作、复制和传播含有下列内容的信息", .ban, "危害国家统一、主权和领土完整的", "危害国家安全的"⟩
theorem rule_8412fa87a1a9_7 (e : Evidence) (i : Position) :
    review check_8412fa87a1a9_7 e i = .prohibited ↔
    e.applies check_8412fa87a1a9_7 i (words check_8412fa87a1a9_7 i) = .yes ∧
    e.fact check_8412fa87a1a9_7 i (words check_8412fa87a1a9_7 i) = .yes :=
  positive_iff check_8412fa87a1a9_7 e i
example : tests check_8412fa87a1a9_7 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第八条（节选）　任何单位和个人不得利用计算机信息系统实施下列行为：（一）擅自进入计算机信息系统或者非法占有、使用计算机信息系统资源；（二）擅自对计算机信息系统功能进行删除、修改、增加，或者干扰计算机信息系统功能的正常运行；
按引导语核对前两项禁止事项
-/
def check_8412fa87a1a9_8 : Rule :=
  ⟨"任何单位和个人不得利用计算机信息系统实施下列行为", .ban, "擅自进入计算机信息系统或者非法占有、使用计算机信息系统资源", "擅自对计算机信息系统功能进行删除、修改、增加，或者干扰计算机信息系统功能的正常运行"⟩
theorem rule_8412fa87a1a9_8 (e : Evidence) (i : Position) :
    review check_8412fa87a1a9_8 e i = .prohibited ↔
    e.applies check_8412fa87a1a9_8 i (words check_8412fa87a1a9_8 i) = .yes ∧
    e.fact check_8412fa87a1a9_8 i (words check_8412fa87a1a9_8 i) = .yes :=
  positive_iff check_8412fa87a1a9_8 e i
example : tests check_8412fa87a1a9_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第四十五条（节选）　违反本条例规定，有下列行为之一的，由所在单位、上级行政主管部门或监察部门对负有直接责任的主管人员和其他直接责任人员给予行政处分；违反治安管理规定的，依照《中华人民共和国治安管理处罚条例》处罚；构成犯罪的，依法追究刑事责任：（一）不按照规定拟订并实施破坏性地震应急预案的；（二）违抗抗震救灾指挥部命令，拒不承担地震应急任务的；
按引导语核对前两项的归属
-/
def check_b45f786b6136_45 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由所在单位、上级行政主管部门或监察部门对负有直接责任的主管人员和其他直接责任人员给予行政处分；违反治安管理规定的，依照《中华人民共和国治安管理处罚条例》处罚；构成犯罪的，依法追究刑事责任", .member, "不按照规定拟订并实施破坏性地震应急预案的", "违抗抗震救灾指挥部命令，拒不承担地震应急任务的"⟩
theorem rule_b45f786b6136_45 (e : Evidence) (i : Position) :
    review check_b45f786b6136_45 e i = .listed ↔
    e.applies check_b45f786b6136_45 i (words check_b45f786b6136_45 i) = .yes ∧
    e.fact check_b45f786b6136_45 i (words check_b45f786b6136_45 i) = .yes :=
  positive_iff check_b45f786b6136_45 e i
example : tests check_b45f786b6136_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第五十一条（节选）　有下列行为之一，依照《中华人民共和国治安管理处罚条例》处罚；构成犯罪的，依法追究刑事责任：（一）散布地震谣言，扰乱社会秩序的；（二）阻碍抗震救灾人员执行职务的；
按引导语核对前两项的归属
-/
def check_b45f786b6136_51 : Rule :=
  ⟨"有下列行为之一，依照《中华人民共和国治安管理处罚条例》处罚；构成犯罪的，依法追究刑事责任", .member, "散布地震谣言，扰乱社会秩序的", "阻碍抗震救灾人员执行职务的"⟩
theorem rule_b45f786b6136_51 (e : Evidence) (i : Position) :
    review check_b45f786b6136_51 e i = .listed ↔
    e.applies check_b45f786b6136_51 i (words check_b45f786b6136_51 i) = .yes ∧
    e.fact check_b45f786b6136_51 i (words check_b45f786b6136_51 i) = .yes :=
  positive_iff check_b45f786b6136_51 e i
example : tests check_b45f786b6136_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第三条（节选）　本规定所称餐饮浪费，是指在下列餐饮活动中，不合理使用、不必要废弃餐饮食品的行为：（一）公务用餐活动；（二）职工食堂餐饮活动；
按引导语核对前两项的归属
-/
def check_d1ab33cc2c2b_3 : Rule :=
  ⟨"本规定所称餐饮浪费，是指在下列餐饮活动中，不合理使用、不必要废弃餐饮食品的行为", .member, "公务用餐活动", "职工食堂餐饮活动"⟩
theorem rule_d1ab33cc2c2b_3 (e : Evidence) (i : Position) :
    review check_d1ab33cc2c2b_3 e i = .listed ↔
    e.applies check_d1ab33cc2c2b_3 i (words check_d1ab33cc2c2b_3 i) = .yes ∧
    e.fact check_d1ab33cc2c2b_3 i (words check_d1ab33cc2c2b_3 i) = .yes :=
  positive_iff check_d1ab33cc2c2b_3 e i
example : tests check_d1ab33cc2c2b_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第七条（节选）　居民委员会、村民委员会应当做好下列预防未成年人犯罪工作：（一）积极开展有针对性的预防未成年人犯罪宣传活动；（二）及时掌握本辖区未成年人的监护、就学、就业信息，上报失管、失学、失业情况，并给予关爱帮扶；
按引导语核对前两项义务
-/
def check_e2e5ce352c7f_7 : Rule :=
  ⟨"居民委员会、村民委员会应当做好下列预防未成年人犯罪工作", .must, "积极开展有针对性的预防未成年人犯罪宣传活动", "及时掌握本辖区未成年人的监护、就学、就业信息，上报失管、失学、失业情况，并给予关爱帮扶"⟩
theorem rule_e2e5ce352c7f_7 (e : Evidence) (i : Position) :
    review check_e2e5ce352c7f_7 e i = .fulfilled ↔
    e.applies check_e2e5ce352c7f_7 i (words check_e2e5ce352c7f_7 i) = .yes ∧
    e.fact check_e2e5ce352c7f_7 i (words check_e2e5ce352c7f_7 i) = .yes :=
  positive_iff check_e2e5ce352c7f_7 e i
example : tests check_e2e5ce352c7f_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三十三条（节选）　县（市、区）人民政府应当为食品小作坊、小经营店和小摊点的生产经营提供下列服务：（一）统筹规划、建设、改造适宜生产经营的集中场所、街区，完善基础设施和配套设施；（二）建立健全食品安全信息网络；
按引导语核对前两项义务
-/
def check_e87f9fb5337d_33 : Rule :=
  ⟨"县（市、区）人民政府应当为食品小作坊、小经营店和小摊点的生产经营提供下列服务", .must, "统筹规划、建设、改造适宜生产经营的集中场所、街区，完善基础设施和配套设施", "建立健全食品安全信息网络"⟩
theorem rule_e87f9fb5337d_33 (e : Evidence) (i : Position) :
    review check_e87f9fb5337d_33 e i = .fulfilled ↔
    e.applies check_e87f9fb5337d_33 i (words check_e87f9fb5337d_33 i) = .yes ∧
    e.fact check_e87f9fb5337d_33 i (words check_e87f9fb5337d_33 i) = .yes :=
  positive_iff check_e87f9fb5337d_33 e i
example : tests check_e87f9fb5337d_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
