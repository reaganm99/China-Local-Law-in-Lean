import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十六条（节选）　天然林保护范围内禁止下列行为：（一）毁林开垦、烧荒，非法采矿、采石、采砂、取土；（二）狩猎、捕杀野生动物；
按引导语核对前两项禁止事项
-/
def check_10e42e71b973_16 : Rule :=
  ⟨"天然林保护范围内禁止下列行为", .ban, "毁林开垦、烧荒，非法采矿、采石、采砂、取土", "狩猎、捕杀野生动物"⟩
theorem rule_10e42e71b973_16 (e : Evidence) (i : Position) :
    review check_10e42e71b973_16 e i = .prohibited ↔
    e.applies check_10e42e71b973_16 i (words check_10e42e71b973_16 i) = .yes ∧
    e.fact check_10e42e71b973_16 i (words check_10e42e71b973_16 i) = .yes :=
  positive_iff check_10e42e71b973_16 e i
example : tests check_10e42e71b973_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十二条（节选）　幼儿园周边的公共基础设施建设应当与幼儿园布局专项规划相适应，幼儿园选址应当符合国家规定的间距、消防、安全和环保等要求，并遵守下列规定：（一）周边200米范围内，不得设立互联网上网服务营业场所、营业性电子游戏室、桌球室、歌舞厅等影响正常教学秩序和儿童身心健康的经营场所；（二）高压电线、长输天然气管道、输油管道或者市政道路等不得穿越或者跨越幼儿园；
按引导语核对前两项的归属
-/
def check_25a9e8f2d5c8_22 : Rule :=
  ⟨"幼儿园周边的公共基础设施建设应当与幼儿园布局专项规划相适应，幼儿园选址应当符合国家规定的间距、消防、安全和环保等要求，并遵守下列规定", .member, "周边200米范围内，不得设立互联网上网服务营业场所、营业性电子游戏室、桌球室、歌舞厅等影响正常教学秩序和儿童身心健康的经营场所", "高压电线、长输天然气管道、输油管道或者市政道路等不得穿越或者跨越幼儿园"⟩
theorem rule_25a9e8f2d5c8_22 (e : Evidence) (i : Position) :
    review check_25a9e8f2d5c8_22 e i = .listed ↔
    e.applies check_25a9e8f2d5c8_22 i (words check_25a9e8f2d5c8_22 i) = .yes ∧
    e.fact check_25a9e8f2d5c8_22 i (words check_25a9e8f2d5c8_22 i) = .yes :=
  positive_iff check_25a9e8f2d5c8_22 e i
example : tests check_25a9e8f2d5c8_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十八条（节选）　校外托管机构及其从业人员不得实施下列行为：（一）违规开展学科类或者非学科类培训活动；（二）采取强迫或者诱导等方式向托管学生推销商品或者服务；
按引导语核对前两项禁止事项
-/
def check_058ec2872ee9_18 : Rule :=
  ⟨"校外托管机构及其从业人员不得实施下列行为", .ban, "违规开展学科类或者非学科类培训活动", "采取强迫或者诱导等方式向托管学生推销商品或者服务"⟩
theorem rule_058ec2872ee9_18 (e : Evidence) (i : Position) :
    review check_058ec2872ee9_18 e i = .prohibited ↔
    e.applies check_058ec2872ee9_18 i (words check_058ec2872ee9_18 i) = .yes ∧
    e.fact check_058ec2872ee9_18 i (words check_058ec2872ee9_18 i) = .yes :=
  positive_iff check_058ec2872ee9_18 e i
example : tests check_058ec2872ee9_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十二条（节选）　在生态保护红线区域内，除法律、行政法规另有规定外，禁止下列行为：（一）砍伐、烧山开垦、烧荒、取土；（二）狩猎、掘根剥树皮；
按引导语核对前两项的归属
-/
def check_8afa5423811a_12 : Rule :=
  ⟨"在生态保护红线区域内，除法律、行政法规另有规定外，禁止下列行为", .member, "砍伐、烧山开垦、烧荒、取土", "狩猎、掘根剥树皮"⟩
theorem rule_8afa5423811a_12 (e : Evidence) (i : Position) :
    review check_8afa5423811a_12 e i = .listed ↔
    e.applies check_8afa5423811a_12 i (words check_8afa5423811a_12 i) = .yes ∧
    e.fact check_8afa5423811a_12 i (words check_8afa5423811a_12 i) = .yes :=
  positive_iff check_8afa5423811a_12 e i
example : tests check_8afa5423811a_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第二十一条（节选）　在樟江流域河道管理范围内禁止从事下列活动：（一）建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；（二）围湖造地、围垦河道、种植阻碍行洪的林木及高秆作物；
按引导语核对前两项禁止事项
-/
def check_8afa5423811a_21 : Rule :=
  ⟨"在樟江流域河道管理范围内禁止从事下列活动", .ban, "建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动", "围湖造地、围垦河道、种植阻碍行洪的林木及高秆作物"⟩
theorem rule_8afa5423811a_21 (e : Evidence) (i : Position) :
    review check_8afa5423811a_21 e i = .prohibited ↔
    e.applies check_8afa5423811a_21 i (words check_8afa5423811a_21 i) = .yes ∧
    e.fact check_8afa5423811a_21 i (words check_8afa5423811a_21 i) = .yes :=
  positive_iff check_8afa5423811a_21 e i
example : tests check_8afa5423811a_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第二十二条（节选）　在樟江流域河道管理范围内，未经批准不得从事以下活动：（一）新建、改建或者扩大排污口；（二）修建水工程，或者建设桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆等；
按引导语核对前两项的归属
-/
def check_8afa5423811a_22 : Rule :=
  ⟨"在樟江流域河道管理范围内，未经批准不得从事以下活动", .member, "新建、改建或者扩大排污口", "修建水工程，或者建设桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆等"⟩
theorem rule_8afa5423811a_22 (e : Evidence) (i : Position) :
    review check_8afa5423811a_22 e i = .listed ↔
    e.applies check_8afa5423811a_22 i (words check_8afa5423811a_22 i) = .yes ∧
    e.fact check_8afa5423811a_22 i (words check_8afa5423811a_22 i) = .yes :=
  positive_iff check_8afa5423811a_22 e i
example : tests check_8afa5423811a_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十五条（节选）　违反本条例第二十一条规定的，由县级人民政府有关行政主管部门按照下列规定处罚：（一）违反第一项规定的，由县级人民政府水行政主管部门责令停止违法行为、限期拆除违法建筑物、构筑物，并恢复原状；逾期不拆除的依法强制拆除，所需费用由违法者承担，并处一万元以上五万元以下罚款；（二）违反第二、四项规定的，由县级人民政府水行政主管部门责令停止违法行为、限期恢复原状，并处一万元以上五万元以下罚款；
按引导语核对前两项的归属
-/
def check_8afa5423811a_35 : Rule :=
  ⟨"违反本条例第二十一条规定的，由县级人民政府有关行政主管部门按照下列规定处罚", .member, "违反第一项规定的，由县级人民政府水行政主管部门责令停止违法行为、限期拆除违法建筑物、构筑物，并恢复原状；逾期不拆除的依法强制拆除，所需费用由违法者承担，并处一万元以上五万元以下罚款", "违反第二、四项规定的，由县级人民政府水行政主管部门责令停止违法行为、限期恢复原状，并处一万元以上五万元以下罚款"⟩
theorem rule_8afa5423811a_35 (e : Evidence) (i : Position) :
    review check_8afa5423811a_35 e i = .listed ↔
    e.applies check_8afa5423811a_35 i (words check_8afa5423811a_35 i) = .yes ∧
    e.fact check_8afa5423811a_35 i (words check_8afa5423811a_35 i) = .yes :=
  positive_iff check_8afa5423811a_35 e i
example : tests check_8afa5423811a_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十八条（节选）　涟江流域河道管理范围的划定：（一）有堤防或者护岸的，以堤防外坡脚线、护岸控导工程外沿线确定，包括两岸堤防或者护岸之间的水域、整治工程、沙洲、滩地（含可耕地）、行洪区等；（二）无堤防的，有防洪规划的按照设计洪水位确定；无防洪规划的按照国家防洪标准规定确定；
按引导语核对前两项的归属
-/
def check_045539edf29e_18 : Rule :=
  ⟨"涟江流域河道管理范围的划定", .member, "有堤防或者护岸的，以堤防外坡脚线、护岸控导工程外沿线确定，包括两岸堤防或者护岸之间的水域、整治工程、沙洲、滩地（含可耕地）、行洪区等", "无堤防的，有防洪规划的按照设计洪水位确定；无防洪规划的按照国家防洪标准规定确定"⟩
theorem rule_045539edf29e_18 (e : Evidence) (i : Position) :
    review check_045539edf29e_18 e i = .listed ↔
    e.applies check_045539edf29e_18 i (words check_045539edf29e_18 i) = .yes ∧
    e.fact check_045539edf29e_18 i (words check_045539edf29e_18 i) = .yes :=
  positive_iff check_045539edf29e_18 e i
example : tests check_045539edf29e_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十九条（节选）　在涟江流域河道管理范围内，禁止下列行为：（一）建设妨碍行洪的建筑物、构筑物；（二）修建围堤、阻水渠道、阻水道路；
按引导语核对前两项禁止事项
-/
def check_045539edf29e_19 : Rule :=
  ⟨"在涟江流域河道管理范围内，禁止下列行为", .ban, "建设妨碍行洪的建筑物、构筑物", "修建围堤、阻水渠道、阻水道路"⟩
theorem rule_045539edf29e_19 (e : Evidence) (i : Position) :
    review check_045539edf29e_19 e i = .prohibited ↔
    e.applies check_045539edf29e_19 i (words check_045539edf29e_19 i) = .yes ∧
    e.fact check_045539edf29e_19 i (words check_045539edf29e_19 i) = .yes :=
  positive_iff check_045539edf29e_19 e i
example : tests check_045539edf29e_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
