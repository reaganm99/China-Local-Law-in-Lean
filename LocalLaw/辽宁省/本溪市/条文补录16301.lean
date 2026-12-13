import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第三十五条（节选）　乘客享有获得安全、便捷客运服务的权利，并应当遵守以下规定：（一）依次排队乘车，老、幼、病、残、孕及怀抱婴儿者优先上车；（二）主动购票，出示月票或者免费乘车证件，不得使用过期或伪造乘车票证，不得转借乘车票证；
按引导语核对前两项的归属
-/
def check_85417078c8b3_35 : Rule :=
  ⟨"乘客享有获得安全、便捷客运服务的权利，并应当遵守以下规定", .member, "依次排队乘车，老、幼、病、残、孕及怀抱婴儿者优先上车", "主动购票，出示月票或者免费乘车证件，不得使用过期或伪造乘车票证，不得转借乘车票证"⟩
theorem rule_85417078c8b3_35 (e : Evidence) (i : Position) :
    review check_85417078c8b3_35 e i = .listed ↔
    e.applies check_85417078c8b3_35 i (words check_85417078c8b3_35 i) = .yes ∧
    e.fact check_85417078c8b3_35 i (words check_85417078c8b3_35 i) = .yes :=
  positive_iff check_85417078c8b3_35 e i
example : tests check_85417078c8b3_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十五条（节选）　城市绿地内的树木所有权，按照下列规定确认：（一）1980年12月31日前生长、栽植在城区各类绿地内的树木归国家所有。（二）1981年1月1日后由市城市绿化行政主管部门组织群众义务栽植的树木归国家所有；在本单位附属绿地内栽植的树木归本单位所有；城市居民在私有房屋庭院内栽植的树木归个人所有。
按引导语核对前两项的归属
-/
def check_ccc165c7283c_15 : Rule :=
  ⟨"城市绿地内的树木所有权，按照下列规定确认", .member, "1980年12月31日前生长、栽植在城区各类绿地内的树木归国家所有", "1981年1月1日后由市城市绿化行政主管部门组织群众义务栽植的树木归国家所有；在本单位附属绿地内栽植的树木归本单位所有；城市居民在私有房屋庭院内栽植的树木归个人所有"⟩
theorem rule_ccc165c7283c_15 (e : Evidence) (i : Position) :
    review check_ccc165c7283c_15 e i = .listed ↔
    e.applies check_ccc165c7283c_15 i (words check_ccc165c7283c_15 i) = .yes ∧
    e.fact check_ccc165c7283c_15 i (words check_ccc165c7283c_15 i) = .yes :=
  positive_iff check_ccc165c7283c_15 e i
example : tests check_ccc165c7283c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第三十七条（节选）　下列建设工程，城市规划行政主管部门不得核发《建设工程规划许可证》：（一）占用城市规划确定的道路、广场用地、公共绿地、风景名胜区、学校操场、公共体育场或其他重要公用设施的；（二）占压地下管线、河道、堤岸保护地、防洪沟渠和地下文物古迹的；
按引导语核对前两项禁止事项
-/
def check_2665932de1b0_37 : Rule :=
  ⟨"下列建设工程，城市规划行政主管部门不得核发《建设工程规划许可证》", .ban, "占用城市规划确定的道路、广场用地、公共绿地、风景名胜区、学校操场、公共体育场或其他重要公用设施的", "占压地下管线、河道、堤岸保护地、防洪沟渠和地下文物古迹的"⟩
theorem rule_2665932de1b0_37 (e : Evidence) (i : Position) :
    review check_2665932de1b0_37 e i = .prohibited ↔
    e.applies check_2665932de1b0_37 i (words check_2665932de1b0_37 i) = .yes ∧
    e.fact check_2665932de1b0_37 i (words check_2665932de1b0_37 i) = .yes :=
  positive_iff check_2665932de1b0_37 e i
example : tests check_2665932de1b0_37 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第二十二条（节选）　用人单位招用人员，职业中介机构从事职业中介活动，不得有下列就业歧视行为：（一）除国家规定不适合妇女的工种或者岗位外，以性别为由拒绝招用妇女，或者提高对妇女录用标准，以及对女性设置不同的薪酬标准；（二）无特殊岗位需要不招用残疾人；
按引导语核对前两项禁止事项
-/
def check_95bc22e31300_22 : Rule :=
  ⟨"用人单位招用人员，职业中介机构从事职业中介活动，不得有下列就业歧视行为", .ban, "除国家规定不适合妇女的工种或者岗位外，以性别为由拒绝招用妇女，或者提高对妇女录用标准，以及对女性设置不同的薪酬标准", "无特殊岗位需要不招用残疾人"⟩
theorem rule_95bc22e31300_22 (e : Evidence) (i : Position) :
    review check_95bc22e31300_22 e i = .prohibited ↔
    e.applies check_95bc22e31300_22 i (words check_95bc22e31300_22 i) = .yes ∧
    e.fact check_95bc22e31300_22 i (words check_95bc22e31300_22 i) = .yes :=
  positive_iff check_95bc22e31300_22 e i
example : tests check_95bc22e31300_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第十条（节选）　重点治理下列不文明行为：（一）随地吐痰、便溺，乱扔烟蒂、纸屑等垃圾，随意排放或者倾倒污水、污物，随意焚烧垃圾；（二）在禁止吸烟的场所（区域）内吸烟；
按引导语核对前两项的归属
-/
def check_757fea11c5aa_10 : Rule :=
  ⟨"重点治理下列不文明行为", .member, "随地吐痰、便溺，乱扔烟蒂、纸屑等垃圾，随意排放或者倾倒污水、污物，随意焚烧垃圾", "在禁止吸烟的场所（区域）内吸烟"⟩
theorem rule_757fea11c5aa_10 (e : Evidence) (i : Position) :
    review check_757fea11c5aa_10 e i = .listed ↔
    e.applies check_757fea11c5aa_10 i (words check_757fea11c5aa_10 i) = .yes ∧
    e.fact check_757fea11c5aa_10 i (words check_757fea11c5aa_10 i) = .yes :=
  positive_iff check_757fea11c5aa_10 e i
example : tests check_757fea11c5aa_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第三十一条（节选）　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门或者所在单位责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员给予处分：（一）对有关设施、场所疏于规划、建设、管理、维护，致使供给严重不足、设施严重残缺或者丧失功能的;（二）未依法及时受理投诉举报或者未及时调查、处理的;
按引导语核对前两项的归属
-/
def check_757fea11c5aa_31 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门或者所在单位责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员给予处分", .member, "对有关设施、场所疏于规划、建设、管理、维护，致使供给严重不足、设施严重残缺或者丧失功能的", "未依法及时受理投诉举报或者未及时调查、处理的"⟩
theorem rule_757fea11c5aa_31 (e : Evidence) (i : Position) :
    review check_757fea11c5aa_31 e i = .listed ↔
    e.applies check_757fea11c5aa_31 i (words check_757fea11c5aa_31 i) = .yes ∧
    e.fact check_757fea11c5aa_31 i (words check_757fea11c5aa_31 i) = .yes :=
  positive_iff check_757fea11c5aa_31 e i
example : tests check_757fea11c5aa_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第七条（节选）　按照生态立市的要求，实施下列战略定位：（一）统筹山水林田湖草空间，建设生态环境样板区；（二）探索生态产品价值实现机制，建设绿色产业示范区；
按引导语核对前两项的归属
-/
def check_bc8565d3c73d_7 : Rule :=
  ⟨"按照生态立市的要求，实施下列战略定位", .member, "统筹山水林田湖草空间，建设生态环境样板区", "探索生态产品价值实现机制，建设绿色产业示范区"⟩
theorem rule_bc8565d3c73d_7 (e : Evidence) (i : Position) :
    review check_bc8565d3c73d_7 e i = .listed ↔
    e.applies check_bc8565d3c73d_7 i (words check_bc8565d3c73d_7 i) = .yes ∧
    e.fact check_bc8565d3c73d_7 i (words check_bc8565d3c73d_7 i) = .yes :=
  positive_iff check_bc8565d3c73d_7 e i
example : tests check_bc8565d3c73d_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第十五条（节选）　确需从事的，应当事前征求电力企业意见，报电力管理部门批准、按照国家有关规定到相关部门办理手续并采取安全措施后方可进行：（一）在架空电力线路保护区和风力发电塔架间打桩、钻探、挖掘、修筑道路、地下开采，拆除建筑物、构筑物，砍伐树木等；（二）在架空电力线路保护区内架设电信、广播及其他线路；
按引导语核对前两项的归属
-/
def check_fd4160b97f50_15 : Rule :=
  ⟨"确需从事的，应当事前征求电力企业意见，报电力管理部门批准、按照国家有关规定到相关部门办理手续并采取安全措施后方可进行", .member, "在架空电力线路保护区和风力发电塔架间打桩、钻探、挖掘、修筑道路、地下开采，拆除建筑物、构筑物，砍伐树木等", "在架空电力线路保护区内架设电信、广播及其他线路"⟩
theorem rule_fd4160b97f50_15 (e : Evidence) (i : Position) :
    review check_fd4160b97f50_15 e i = .listed ↔
    e.applies check_fd4160b97f50_15 i (words check_fd4160b97f50_15 i) = .yes ∧
    e.fact check_fd4160b97f50_15 i (words check_fd4160b97f50_15 i) = .yes :=
  positive_iff check_fd4160b97f50_15 e i
example : tests check_fd4160b97f50_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第三条（节选）　本条例所称的红色资源，是指中国共产党团结带领各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、中国特色社会主义新时代，所形成的具有重要历史价值、教育意义、纪念意义的下列物质资源和精神资源：（一）重要机构和重要会议旧址、遗址；（二）重要人物故居、旧居、活动地、墓地；
按引导语核对前两项的归属
-/
def check_1358dffe842e_3 : Rule :=
  ⟨"本条例所称的红色资源，是指中国共产党团结带领各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、中国特色社会主义新时代，所形成的具有重要历史价值、教育意义、纪念意义的下列物质资源和精神资源", .member, "重要机构和重要会议旧址、遗址", "重要人物故居、旧居、活动地、墓地"⟩
theorem rule_1358dffe842e_3 (e : Evidence) (i : Position) :
    review check_1358dffe842e_3 e i = .listed ↔
    e.applies check_1358dffe842e_3 i (words check_1358dffe842e_3 i) = .yes ∧
    e.fact check_1358dffe842e_3 i (words check_1358dffe842e_3 i) = .yes :=
  positive_iff check_1358dffe842e_3 e i
example : tests check_1358dffe842e_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第八条（节选）　在饮用水水源准保护区内，禁止下列行为：（一）新建、扩建对水体污染严重的建设项目；（二）改建增加排污量的建设项目;
按引导语核对前两项禁止事项
-/
def check_ddc9b75de941_8 : Rule :=
  ⟨"在饮用水水源准保护区内，禁止下列行为", .ban, "新建、扩建对水体污染严重的建设项目", "改建增加排污量的建设项目"⟩
theorem rule_ddc9b75de941_8 (e : Evidence) (i : Position) :
    review check_ddc9b75de941_8 e i = .prohibited ↔
    e.applies check_ddc9b75de941_8 i (words check_ddc9b75de941_8 i) = .yes ∧
    e.fact check_ddc9b75de941_8 i (words check_ddc9b75de941_8 i) = .yes :=
  positive_iff check_ddc9b75de941_8 e i
example : tests check_ddc9b75de941_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
