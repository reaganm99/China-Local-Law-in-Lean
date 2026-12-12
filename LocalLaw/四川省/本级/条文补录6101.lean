import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十条（节选）　乡（镇）国家农业技术推广机构应当履行下列职责：（一）参与制定农业技术推广计划并组织实施；（二）组织农业技术宣传，培育新型农业经营主体；
列举前两项分别核对
-/
def check_ad07597c7608_10 : Rule :=
  ⟨"乡（镇）国家农业技术推广机构应当履行下列职责", .must, "参与制定农业技术推广计划并组织实施", "组织农业技术宣传，培育新型农业经营主体"⟩
theorem rule_ad07597c7608_10 (e : Evidence) (i : Position) :
    review check_ad07597c7608_10 e i = .fulfilled ↔
    e.applies check_ad07597c7608_10 i (words check_ad07597c7608_10 i) = .yes ∧
    e.fact check_ad07597c7608_10 i (words check_ad07597c7608_10 i) = .yes :=
  positive_iff check_ad07597c7608_10 e i
example : tests check_ad07597c7608_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十七条（节选）　常务委员会执法检查的主要内容：（一）法律、法规或者相关法律制度的遵守和执行情况；（二）上级和本级人民代表大会及其常务委员会决议、决定的贯彻执行情况；
列举前两项归类核对
-/
def check_c8f68368cb0a_47 : Rule :=
  ⟨"常务委员会执法检查的主要内容", .member, "法律、法规或者相关法律制度的遵守和执行情况", "上级和本级人民代表大会及其常务委员会决议、决定的贯彻执行情况"⟩
theorem rule_c8f68368cb0a_47 (e : Evidence) (i : Position) :
    review check_c8f68368cb0a_47 e i = .listed ↔
    e.applies check_c8f68368cb0a_47 i (words check_c8f68368cb0a_47 i) = .yes ∧
    e.fact check_c8f68368cb0a_47 i (words check_c8f68368cb0a_47 i) = .yes :=
  positive_iff check_c8f68368cb0a_47 e i
example : tests check_c8f68368cb0a_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第十五条（节选）　三星堆遗址的保护对象包括：（一）三星堆遗址的历史风貌和自然环境；（二）城墙、祭祀坑、建筑基址、道路、墓葬、窑址、作坊、古河道等遗址、遗迹；
列举前两项归类核对
-/
def check_510d09dfe268_15 : Rule :=
  ⟨"三星堆遗址的保护对象包括", .member, "三星堆遗址的历史风貌和自然环境", "城墙、祭祀坑、建筑基址、道路、墓葬、窑址、作坊、古河道等遗址、遗迹"⟩
theorem rule_510d09dfe268_15 (e : Evidence) (i : Position) :
    review check_510d09dfe268_15 e i = .listed ↔
    e.applies check_510d09dfe268_15 i (words check_510d09dfe268_15 i) = .yes ∧
    e.fact check_510d09dfe268_15 i (words check_510d09dfe268_15 i) = .yes :=
  positive_iff check_510d09dfe268_15 e i
example : tests check_510d09dfe268_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十条（节选）　世界遗产保护管理机构主要职责是：（一）宣传、实施有关法律法规；（二）组织编制和实施专项规划；
列举前两项归类核对
-/
def check_bd567fc22f64_20 : Rule :=
  ⟨"世界遗产保护管理机构主要职责是", .member, "宣传、实施有关法律法规", "组织编制和实施专项规划"⟩
theorem rule_bd567fc22f64_20 (e : Evidence) (i : Position) :
    review check_bd567fc22f64_20 e i = .listed ↔
    e.applies check_bd567fc22f64_20 i (words check_bd567fc22f64_20 i) = .yes ∧
    e.fact check_bd567fc22f64_20 i (words check_bd567fc22f64_20 i) = .yes :=
  positive_iff check_bd567fc22f64_20 e i
example : tests check_bd567fc22f64_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十二条（节选）　申请省级产业技术研究与开发专项资金资助的技术创新项目的企业，须具备下列条件：（一）在四川省内工商登记注册；（二）开展实质性生产经营活动一年以上；
列举前两项分别核对
-/
def check_6672fb9fa0a5_12 : Rule :=
  ⟨"申请省级产业技术研究与开发专项资金资助的技术创新项目的企业，须具备下列条件", .must, "在四川省内工商登记注册", "开展实质性生产经营活动一年以上"⟩
theorem rule_6672fb9fa0a5_12 (e : Evidence) (i : Position) :
    review check_6672fb9fa0a5_12 e i = .fulfilled ↔
    e.applies check_6672fb9fa0a5_12 i (words check_6672fb9fa0a5_12 i) = .yes ∧
    e.fact check_6672fb9fa0a5_12 i (words check_6672fb9fa0a5_12 i) = .yes :=
  positive_iff check_6672fb9fa0a5_12 e i
example : tests check_6672fb9fa0a5_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十二条（节选）　公共图书馆应当按照平等、开放、共享的原则免费向读者提供基本服务，包括：（一）文献信息的检索、借阅；（二）阅览室、自习室等公共空间设施场地开放；
列举前两项归类核对
-/
def check_34b61cae5968_42 : Rule :=
  ⟨"公共图书馆应当按照平等、开放、共享的原则免费向读者提供基本服务，包括", .member, "文献信息的检索、借阅", "阅览室、自习室等公共空间设施场地开放"⟩
theorem rule_34b61cae5968_42 (e : Evidence) (i : Position) :
    review check_34b61cae5968_42 e i = .listed ↔
    e.applies check_34b61cae5968_42 i (words check_34b61cae5968_42 i) = .yes ∧
    e.fact check_34b61cae5968_42 i (words check_34b61cae5968_42 i) = .yes :=
  positive_iff check_34b61cae5968_42 e i
example : tests check_34b61cae5968_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第十一条（节选）　基本公共法律服务包括：（一）法治宣传教育，是指为社会公众提供的法律知识普及教育和法治文化宣传活动；（二）法律咨询，是指司法行政部门组织的为社会公众提供的法律问题解答服务；
列举前两项归类核对
-/
def check_711c07427cd1_11 : Rule :=
  ⟨"基本公共法律服务包括", .member, "法治宣传教育，是指为社会公众提供的法律知识普及教育和法治文化宣传活动", "法律咨询，是指司法行政部门组织的为社会公众提供的法律问题解答服务"⟩
theorem rule_711c07427cd1_11 (e : Evidence) (i : Position) :
    review check_711c07427cd1_11 e i = .listed ↔
    e.applies check_711c07427cd1_11 i (words check_711c07427cd1_11 i) = .yes ∧
    e.fact check_711c07427cd1_11 i (words check_711c07427cd1_11 i) = .yes :=
  positive_iff check_711c07427cd1_11 e i
example : tests check_711c07427cd1_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第八条（节选）　申请建设社会公共墓地，须提交下列材料：（一）申请报告；（二）可行性报告；
列举前两项分别核对
-/
def check_1c5f20a953df_8 : Rule :=
  ⟨"申请建设社会公共墓地，须提交下列材料", .must, "申请报告", "可行性报告"⟩
theorem rule_1c5f20a953df_8 (e : Evidence) (i : Position) :
    review check_1c5f20a953df_8 e i = .fulfilled ↔
    e.applies check_1c5f20a953df_8 i (words check_1c5f20a953df_8 i) = .yes ∧
    e.fact check_1c5f20a953df_8 i (words check_1c5f20a953df_8 i) = .yes :=
  positive_iff check_1c5f20a953df_8 e i
example : tests check_1c5f20a953df_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第二十九条（节选）　农村集体资产具体包括：（一）依法属于集体所有的土地、森林、山岭、草原、荒地、滩涂等资源性资产；（二）集体所有的用于经营的建筑物、构筑物、设施设备、无形资产、集体投资形成的投资权益等经营性资产；
列举前两项归类核对
-/
def check_54a20cbc41e7_29 : Rule :=
  ⟨"农村集体资产具体包括", .member, "依法属于集体所有的土地、森林、山岭、草原、荒地、滩涂等资源性资产", "集体所有的用于经营的建筑物、构筑物、设施设备、无形资产、集体投资形成的投资权益等经营性资产"⟩
theorem rule_54a20cbc41e7_29 (e : Evidence) (i : Position) :
    review check_54a20cbc41e7_29 e i = .listed ↔
    e.applies check_54a20cbc41e7_29 i (words check_54a20cbc41e7_29 i) = .yes ∧
    e.fact check_54a20cbc41e7_29 i (words check_54a20cbc41e7_29 i) = .yes :=
  positive_iff check_54a20cbc41e7_29 e i
example : tests check_54a20cbc41e7_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第十七条（节选）　本条所称商业宣传，包括下列行为：（一）在经营场所或者通过互联网、上门推销、展览、展销、鉴定等方式，对商品进行展示、演示、说明、解释、推介或者文字标注等；（二）张贴、散发、邮寄商品的说明、图片或者其他资料；
列举前两项归类核对
-/
def check_4b3d5bda42de_17 : Rule :=
  ⟨"本条所称商业宣传，包括下列行为", .member, "在经营场所或者通过互联网、上门推销、展览、展销、鉴定等方式，对商品进行展示、演示、说明、解释、推介或者文字标注等", "张贴、散发、邮寄商品的说明、图片或者其他资料"⟩
theorem rule_4b3d5bda42de_17 (e : Evidence) (i : Position) :
    review check_4b3d5bda42de_17 e i = .listed ↔
    e.applies check_4b3d5bda42de_17 i (words check_4b3d5bda42de_17 i) = .yes ∧
    e.fact check_4b3d5bda42de_17 i (words check_4b3d5bda42de_17 i) = .yes :=
  positive_iff check_4b3d5bda42de_17 e i
example : tests check_4b3d5bda42de_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第三条（节选）　全部或部分使用国有资金投资的项目包括：（一）使用各级财政预算资金的项目；（二）使用纳入财政管理的各种政府性专项建设基金的项目；
列举前两项归类核对
-/
def check_14484e8f536d_3 : Rule :=
  ⟨"全部或部分使用国有资金投资的项目包括", .member, "使用各级财政预算资金的项目", "使用纳入财政管理的各种政府性专项建设基金的项目"⟩
theorem rule_14484e8f536d_3 (e : Evidence) (i : Position) :
    review check_14484e8f536d_3 e i = .listed ↔
    e.applies check_14484e8f536d_3 i (words check_14484e8f536d_3 i) = .yes ∧
    e.fact check_14484e8f536d_3 i (words check_14484e8f536d_3 i) = .yes :=
  positive_iff check_14484e8f536d_3 e i
example : tests check_14484e8f536d_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三条（节选）　本条例所称城市园林绿地，包括以下六类：（一）公共绿地，指常年开放供公众游憩观赏的各类公园和街头绿地；（二）单位附属绿地，指机关、团体、部队、企业、事业单位的绿化用地；
列举前两项归类核对
-/
def check_69c6da57150c_3 : Rule :=
  ⟨"本条例所称城市园林绿地，包括以下六类", .member, "公共绿地，指常年开放供公众游憩观赏的各类公园和街头绿地", "单位附属绿地，指机关、团体、部队、企业、事业单位的绿化用地"⟩
theorem rule_69c6da57150c_3 (e : Evidence) (i : Position) :
    review check_69c6da57150c_3 e i = .listed ↔
    e.applies check_69c6da57150c_3 i (words check_69c6da57150c_3 i) = .yes ∧
    e.fact check_69c6da57150c_3 i (words check_69c6da57150c_3 i) = .yes :=
  positive_iff check_69c6da57150c_3 e i
example : tests check_69c6da57150c_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第十条（节选）　居民委员会换届选举工作指导小组的主要职责：（一）宣传有关法律、法规、政策；（二）制定换届选举工作计划并组织实施；
列举前两项归类核对
-/
def check_460ad363fe79_10 : Rule :=
  ⟨"居民委员会换届选举工作指导小组的主要职责", .member, "宣传有关法律、法规、政策", "制定换届选举工作计划并组织实施"⟩
theorem rule_460ad363fe79_10 (e : Evidence) (i : Position) :
    review check_460ad363fe79_10 e i = .listed ↔
    e.applies check_460ad363fe79_10 i (words check_460ad363fe79_10 i) = .yes ∧
    e.fact check_460ad363fe79_10 i (words check_460ad363fe79_10 i) = .yes :=
  positive_iff check_460ad363fe79_10 e i
example : tests check_460ad363fe79_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第十八条（节选）　大熊猫国家公园主要保护对象包括：（一）大熊猫及其栖息地，以及同域分布的野生动植物；（二）森林、草原、湿地、河流、冰川等自然生态系统；
列举前两项归类核对
-/
def check_a918762fe453_18 : Rule :=
  ⟨"大熊猫国家公园主要保护对象包括", .member, "大熊猫及其栖息地，以及同域分布的野生动植物", "森林、草原、湿地、河流、冰川等自然生态系统"⟩
theorem rule_a918762fe453_18 (e : Evidence) (i : Position) :
    review check_a918762fe453_18 e i = .listed ↔
    e.applies check_a918762fe453_18 i (words check_a918762fe453_18 i) = .yes ∧
    e.fact check_a918762fe453_18 i (words check_a918762fe453_18 i) = .yes :=
  positive_iff check_a918762fe453_18 e i
example : tests check_a918762fe453_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第八条（节选）　县级以上地方人民政府的安全生产工作职责是：（一）加强对安全生产工作的领导，组织、督促、支持各有关部门、单位依法履行安全生产监督、管理职责，及时协调解决安全生产工作中的重大问题，保证安全生产监督管理工作的有效实施；（二）将安全生产纳入经济和社会发展总体规划，建立健全安全生产指标体系，实施安全生产综合目标管理、考核；
列举前两项归类核对
-/
def check_57de30009e03_8 : Rule :=
  ⟨"县级以上地方人民政府的安全生产工作职责是", .member, "加强对安全生产工作的领导，组织、督促、支持各有关部门、单位依法履行安全生产监督、管理职责，及时协调解决安全生产工作中的重大问题，保证安全生产监督管理工作的有效实施", "将安全生产纳入经济和社会发展总体规划，建立健全安全生产指标体系，实施安全生产综合目标管理、考核"⟩
theorem rule_57de30009e03_8 (e : Evidence) (i : Position) :
    review check_57de30009e03_8 e i = .listed ↔
    e.applies check_57de30009e03_8 i (words check_57de30009e03_8 i) = .yes ∧
    e.fact check_57de30009e03_8 i (words check_57de30009e03_8 i) = .yes :=
  positive_iff check_57de30009e03_8 e i
example : tests check_57de30009e03_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第九条（节选）　县级以上地方人民政府安全生产监督管理部门对本行政区域内的安全生产实施综合监督管理，其主要职责是：（一）宣传贯彻国家安全生产法律、法规、方针、政策，组织制定、完善安全生产标准、规范，组织、指导、协调安全生产宣传教育培训工作；（二）指导、协调和督促有关部门依法履行安全生产职责，具体实施安全生产综合目标管理和考核工作；
列举前两项归类核对
-/
def check_57de30009e03_9 : Rule :=
  ⟨"县级以上地方人民政府安全生产监督管理部门对本行政区域内的安全生产实施综合监督管理，其主要职责是", .member, "宣传贯彻国家安全生产法律、法规、方针、政策，组织制定、完善安全生产标准、规范，组织、指导、协调安全生产宣传教育培训工作", "指导、协调和督促有关部门依法履行安全生产职责，具体实施安全生产综合目标管理和考核工作"⟩
theorem rule_57de30009e03_9 (e : Evidence) (i : Position) :
    review check_57de30009e03_9 e i = .listed ↔
    e.applies check_57de30009e03_9 i (words check_57de30009e03_9 i) = .yes ∧
    e.fact check_57de30009e03_9 i (words check_57de30009e03_9 i) = .yes :=
  positive_iff check_57de30009e03_9 e i
example : tests check_57de30009e03_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十条（节选）　县级以上地方人民政府有关部门在各自的职责范围内依法对有关的安全生产工作实施监督管理，其主要职责是：（一）贯彻实施国家安全生产法律、法规、方针、政策、标准、规范；（二）督促、指导生产经营单位建立健全和落实安全生产责任制；
列举前两项归类核对
-/
def check_57de30009e03_10 : Rule :=
  ⟨"县级以上地方人民政府有关部门在各自的职责范围内依法对有关的安全生产工作实施监督管理，其主要职责是", .member, "贯彻实施国家安全生产法律、法规、方针、政策、标准、规范", "督促、指导生产经营单位建立健全和落实安全生产责任制"⟩
theorem rule_57de30009e03_10 (e : Evidence) (i : Position) :
    review check_57de30009e03_10 e i = .listed ↔
    e.applies check_57de30009e03_10 i (words check_57de30009e03_10 i) = .yes ∧
    e.fact check_57de30009e03_10 i (words check_57de30009e03_10 i) = .yes :=
  positive_iff check_57de30009e03_10 e i
example : tests check_57de30009e03_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二十二条（节选）　省和相关市（州）、县（市、区）人民政府教育等主管部门应当指导和支持开展川剧进校园工作：（一）将川剧纳入美育教育体系，因地制宜开展川剧教育活动，有条件的义务教育阶段学校，开展川剧研学等活动，支持建立川剧传承艺术特色学校；（二）支持学校建立多种类型的川剧兴趣小组、校园川剧社团、川剧工作坊等；
列举前两项分别核对
-/
def check_4f733ee067d6_22 : Rule :=
  ⟨"省和相关市（州）、县（市、区）人民政府教育等主管部门应当指导和支持开展川剧进校园工作", .must, "将川剧纳入美育教育体系，因地制宜开展川剧教育活动，有条件的义务教育阶段学校，开展川剧研学等活动，支持建立川剧传承艺术特色学校", "支持学校建立多种类型的川剧兴趣小组、校园川剧社团、川剧工作坊等"⟩
theorem rule_4f733ee067d6_22 (e : Evidence) (i : Position) :
    review check_4f733ee067d6_22 e i = .fulfilled ↔
    e.applies check_4f733ee067d6_22 i (words check_4f733ee067d6_22 i) = .yes ∧
    e.fact check_4f733ee067d6_22 i (words check_4f733ee067d6_22 i) = .yes :=
  positive_iff check_4f733ee067d6_22 e i
example : tests check_4f733ee067d6_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第三条（节选）　包括：（一）全部使用财政资金的建设项目；（二）未全部使用财政资金，财政资金占项目总投资的比例超过百分之五十，或总投资比例在百分之五十以下，但政府拥有项目建设、运营实际控制权的建设项目。
列举前两项归类核对
-/
def check_cf9894ad5548_3 : Rule :=
  ⟨"包括", .member, "全部使用财政资金的建设项目", "未全部使用财政资金，财政资金占项目总投资的比例超过百分之五十，或总投资比例在百分之五十以下，但政府拥有项目建设、运营实际控制权的建设项目"⟩
theorem rule_cf9894ad5548_3 (e : Evidence) (i : Position) :
    review check_cf9894ad5548_3 e i = .listed ↔
    e.applies check_cf9894ad5548_3 i (words check_cf9894ad5548_3 i) = .yes ∧
    e.fact check_cf9894ad5548_3 i (words check_cf9894ad5548_3 i) = .yes :=
  positive_iff check_cf9894ad5548_3 e i
example : tests check_cf9894ad5548_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第二十三条（节选）　列入年度审计项目计划的政府投资建设项目具备下列条件后，审计机关应当开展审计：（一）实施跟踪审计的项目取得已批复的项目可行性研究报告；（二）实施竣工决算或者工程结算审计的项目，已经完成初步验收、编制竣工财务决算或者工程结算并能提供本条例第十八条规定的资料。
列举前两项分别核对
-/
def check_cf9894ad5548_23 : Rule :=
  ⟨"列入年度审计项目计划的政府投资建设项目具备下列条件后，审计机关应当开展审计", .must, "实施跟踪审计的项目取得已批复的项目可行性研究报告", "实施竣工决算或者工程结算审计的项目，已经完成初步验收、编制竣工财务决算或者工程结算并能提供本条例第十八条规定的资料"⟩
theorem rule_cf9894ad5548_23 (e : Evidence) (i : Position) :
    review check_cf9894ad5548_23 e i = .fulfilled ↔
    e.applies check_cf9894ad5548_23 i (words check_cf9894ad5548_23 i) = .yes ∧
    e.fact check_cf9894ad5548_23 i (words check_cf9894ad5548_23 i) = .yes :=
  positive_iff check_cf9894ad5548_23 e i
example : tests check_cf9894ad5548_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第三条（节选）　教育督导包括以下内容：（一）县级以上地方人民政府对本级人民政府有关部门和下级人民政府依法履行教育职责实施督导；（二）县级以上地方人民政府对本行政区域内所管辖的各级各类学校和其他教育机构（以下统称学校）教育教学实施督导；
列举前两项归类核对
-/
def check_caffaa55116a_3 : Rule :=
  ⟨"教育督导包括以下内容", .member, "县级以上地方人民政府对本级人民政府有关部门和下级人民政府依法履行教育职责实施督导", "县级以上地方人民政府对本行政区域内所管辖的各级各类学校和其他教育机构（以下统称学校）教育教学实施督导"⟩
theorem rule_caffaa55116a_3 (e : Evidence) (i : Position) :
    review check_caffaa55116a_3 e i = .listed ↔
    e.applies check_caffaa55116a_3 i (words check_caffaa55116a_3 i) = .yes ∧
    e.fact check_caffaa55116a_3 i (words check_caffaa55116a_3 i) = .yes :=
  positive_iff check_caffaa55116a_3 e i
example : tests check_caffaa55116a_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第十九条（节选）　教育督导机构对本级人民政府有关部门和下级人民政府实施的教育督导，包括下列事项：（一）各级各类教育的规划布局、协调发展、改革发展，提供公共教育服务等情况；（二）教育经费的投入、管理和使用情况；
列举前两项归类核对
-/
def check_caffaa55116a_19 : Rule :=
  ⟨"教育督导机构对本级人民政府有关部门和下级人民政府实施的教育督导，包括下列事项", .member, "各级各类教育的规划布局、协调发展、改革发展，提供公共教育服务等情况", "教育经费的投入、管理和使用情况"⟩
theorem rule_caffaa55116a_19 (e : Evidence) (i : Position) :
    review check_caffaa55116a_19 e i = .listed ↔
    e.applies check_caffaa55116a_19 i (words check_caffaa55116a_19 i) = .yes ∧
    e.fact check_caffaa55116a_19 i (words check_caffaa55116a_19 i) = .yes :=
  positive_iff check_caffaa55116a_19 e i
example : tests check_caffaa55116a_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第二十条（节选）　教育督导机构对学校实施的教育督导，包括下列事项：（一）坚持立德树人，培养法治意识，实施素质教育的情况；（二）依法规范办学的情况；
列举前两项归类核对
-/
def check_caffaa55116a_20 : Rule :=
  ⟨"教育督导机构对学校实施的教育督导，包括下列事项", .member, "坚持立德树人，培养法治意识，实施素质教育的情况", "依法规范办学的情况"⟩
theorem rule_caffaa55116a_20 (e : Evidence) (i : Position) :
    review check_caffaa55116a_20 e i = .listed ↔
    e.applies check_caffaa55116a_20 i (words check_caffaa55116a_20 i) = .yes ∧
    e.fact check_caffaa55116a_20 i (words check_caffaa55116a_20 i) = .yes :=
  positive_iff check_caffaa55116a_20 e i
example : tests check_caffaa55116a_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第十条（节选）　村民委员会换届选举工作指导小组的主要职责：（一）宣传有关法律、法规、政策；（二）制定换届选举工作计划并组织实施；
列举前两项归类核对
-/
def check_68b2532774be_10 : Rule :=
  ⟨"村民委员会换届选举工作指导小组的主要职责", .member, "宣传有关法律、法规、政策", "制定换届选举工作计划并组织实施"⟩
theorem rule_68b2532774be_10 (e : Evidence) (i : Position) :
    review check_68b2532774be_10 e i = .listed ↔
    e.applies check_68b2532774be_10 i (words check_68b2532774be_10 i) = .yes ∧
    e.fact check_68b2532774be_10 i (words check_68b2532774be_10 i) = .yes :=
  positive_iff check_68b2532774be_10 e i
example : tests check_68b2532774be_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第十四条（节选）　下列标准必须执行：（一）强制性的国家标准、行业标准和地方标准；（二）法律、法规规定必须执行的其他标准；
列举前两项分别核对
-/
def check_69bcf05b0150_14 : Rule :=
  ⟨"下列标准必须执行", .must, "强制性的国家标准、行业标准和地方标准", "法律、法规规定必须执行的其他标准"⟩
theorem rule_69bcf05b0150_14 (e : Evidence) (i : Position) :
    review check_69bcf05b0150_14 e i = .fulfilled ↔
    e.applies check_69bcf05b0150_14 i (words check_69bcf05b0150_14 i) = .yes ∧
    e.fact check_69bcf05b0150_14 i (words check_69bcf05b0150_14 i) = .yes :=
  positive_iff check_69bcf05b0150_14 e i
example : tests check_69bcf05b0150_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十五条（节选）　水利工程管理单位的主要职责是：（一）贯彻执行有关的法律、法规和方针政策，依法管理、保护、维修、养护水利工程，确保工程安全和正常运行；（二）按照水利工程管理要求，制定工程的日常管理制度，做好工程的检查、观测，建立健全工程技术档案，加强标准化管理；
列举前两项归类核对
-/
def check_1ef748246169_15 : Rule :=
  ⟨"水利工程管理单位的主要职责是", .member, "贯彻执行有关的法律、法规和方针政策，依法管理、保护、维修、养护水利工程，确保工程安全和正常运行", "按照水利工程管理要求，制定工程的日常管理制度，做好工程的检查、观测，建立健全工程技术档案，加强标准化管理"⟩
theorem rule_1ef748246169_15 (e : Evidence) (i : Position) :
    review check_1ef748246169_15 e i = .listed ↔
    e.applies check_1ef748246169_15 i (words check_1ef748246169_15 i) = .yes ∧
    e.fact check_1ef748246169_15 i (words check_1ef748246169_15 i) = .yes :=
  positive_iff check_1ef748246169_15 e i
example : tests check_1ef748246169_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二十条（节选）　河长制办公室履行下列主要职责：（一）组织实施河湖长制具体工作，拟制河湖长制相关制度，开展河湖长制协调、监督、考核、激励等工作；（二）统筹编制一河（湖）一策管理保护方案等，负责编制河湖名录、一河（湖）一档；
列举前两项归类核对
-/
def check_f73a5d331b4b_20 : Rule :=
  ⟨"河长制办公室履行下列主要职责", .member, "组织实施河湖长制具体工作，拟制河湖长制相关制度，开展河湖长制协调、监督、考核、激励等工作", "统筹编制一河（湖）一策管理保护方案等，负责编制河湖名录、一河（湖）一档"⟩
theorem rule_f73a5d331b4b_20 (e : Evidence) (i : Position) :
    review check_f73a5d331b4b_20 e i = .listed ↔
    e.applies check_f73a5d331b4b_20 i (words check_f73a5d331b4b_20 i) = .yes ∧
    e.fact check_f73a5d331b4b_20 i (words check_f73a5d331b4b_20 i) = .yes :=
  positive_iff check_f73a5d331b4b_20 e i
example : tests check_f73a5d331b4b_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第十条（节选）　河道采砂规划包括下列内容：（一）砂石储量、分布与补给分析；（二）禁采区和可采区；
列举前两项归类核对
-/
def check_eed328498255_10 : Rule :=
  ⟨"河道采砂规划包括下列内容", .member, "砂石储量、分布与补给分析", "禁采区和可采区"⟩
theorem rule_eed328498255_10 (e : Evidence) (i : Position) :
    review check_eed328498255_10 e i = .listed ↔
    e.applies check_eed328498255_10 i (words check_eed328498255_10 i) = .yes ∧
    e.fact check_eed328498255_10 i (words check_eed328498255_10 i) = .yes :=
  positive_iff check_eed328498255_10 e i
example : tests check_eed328498255_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第二十一条（节选）　管理规约应当包含以下事项：（一）有关物业的使用、维护、管理；（二）业主的共同利益和应当履行的义务；
列举前两项分别核对
-/
def check_c3961b007c34_21 : Rule :=
  ⟨"管理规约应当包含以下事项", .must, "有关物业的使用、维护、管理", "业主的共同利益和应当履行的义务"⟩
theorem rule_c3961b007c34_21 (e : Evidence) (i : Position) :
    review check_c3961b007c34_21 e i = .fulfilled ↔
    e.applies check_c3961b007c34_21 i (words check_c3961b007c34_21 i) = .yes ∧
    e.fact check_c3961b007c34_21 i (words check_c3961b007c34_21 i) = .yes :=
  positive_iff check_c3961b007c34_21 e i
example : tests check_c3961b007c34_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第二十二条（节选）　业主大会议事规则应当包含以下事项：（一）业主大会的议事方式、表决程序；（二）业主委员会的组成、职责、届期、工作经费及其开支范围和开支金额、成员工作补贴标准和任职条件及资格终止情形、设立候补委员的规定；
列举前两项分别核对
-/
def check_c3961b007c34_22 : Rule :=
  ⟨"业主大会议事规则应当包含以下事项", .must, "业主大会的议事方式、表决程序", "业主委员会的组成、职责、届期、工作经费及其开支范围和开支金额、成员工作补贴标准和任职条件及资格终止情形、设立候补委员的规定"⟩
theorem rule_c3961b007c34_22 (e : Evidence) (i : Position) :
    review check_c3961b007c34_22 e i = .fulfilled ↔
    e.applies check_c3961b007c34_22 i (words check_c3961b007c34_22 i) = .yes ∧
    e.fact check_c3961b007c34_22 i (words check_c3961b007c34_22 i) = .yes :=
  positive_iff check_c3961b007c34_22 e i
example : tests check_c3961b007c34_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十三条（节选）　窃电行为包括：（一）在供电设施或者用电设施上擅自接线的；（二）绕越或者故意损坏用电计量装置的；
列举前两项归类核对
-/
def check_3d0f2a230e2c_33 : Rule :=
  ⟨"窃电行为包括", .member, "在供电设施或者用电设施上擅自接线的", "绕越或者故意损坏用电计量装置的"⟩
theorem rule_3d0f2a230e2c_33 (e : Evidence) (i : Position) :
    review check_3d0f2a230e2c_33 e i = .listed ↔
    e.applies check_3d0f2a230e2c_33 i (words check_3d0f2a230e2c_33 i) = .yes ∧
    e.fact check_3d0f2a230e2c_33 i (words check_3d0f2a230e2c_33 i) = .yes :=
  positive_iff check_3d0f2a230e2c_33 e i
example : tests check_3d0f2a230e2c_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第三十四条（节选）　职业学校不得有以下行为：（一）发布未经备案的招生简章，或者进行虚假宣传、误导考生填报志愿；（二）利用经济手段有偿招生；
列举前两项禁止核对
-/
def check_3198c03cb11b_34 : Rule :=
  ⟨"职业学校不得有以下行为", .ban, "发布未经备案的招生简章，或者进行虚假宣传、误导考生填报志愿", "利用经济手段有偿招生"⟩
theorem rule_3198c03cb11b_34 (e : Evidence) (i : Position) :
    review check_3198c03cb11b_34 e i = .prohibited ↔
    e.applies check_3198c03cb11b_34 i (words check_3198c03cb11b_34 i) = .yes ∧
    e.fact check_3198c03cb11b_34 i (words check_3198c03cb11b_34 i) = .yes :=
  positive_iff check_3198c03cb11b_34 e i
example : tests check_3198c03cb11b_34 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第三十五条（节选）　职业培训机构不得有以下行为：（一）发布虚假招生广告、招生简章；（二）利用经济手段有偿招生；
列举前两项禁止核对
-/
def check_3198c03cb11b_35 : Rule :=
  ⟨"职业培训机构不得有以下行为", .ban, "发布虚假招生广告、招生简章", "利用经济手段有偿招生"⟩
theorem rule_3198c03cb11b_35 (e : Evidence) (i : Position) :
    review check_3198c03cb11b_35 e i = .prohibited ↔
    e.applies check_3198c03cb11b_35 i (words check_3198c03cb11b_35 i) = .yes ∧
    e.fact check_3198c03cb11b_35 i (words check_3198c03cb11b_35 i) = .yes :=
  positive_iff check_3198c03cb11b_35 e i
example : tests check_3198c03cb11b_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第十七条（节选）　自然保护区管理机构的主要职责：（一）宣传、贯彻执行国家有关自然保护的法律、法规和方针政策；（二）制定自然保护区的各项管理制度，组织实施自然保护区建设保护规划，统一管理自然保护区；
列举前两项归类核对
-/
def check_b90efb018fd0_17 : Rule :=
  ⟨"自然保护区管理机构的主要职责", .member, "宣传、贯彻执行国家有关自然保护的法律、法规和方针政策", "制定自然保护区的各项管理制度，组织实施自然保护区建设保护规划，统一管理自然保护区"⟩
theorem rule_b90efb018fd0_17 (e : Evidence) (i : Position) :
    review check_b90efb018fd0_17 e i = .listed ↔
    e.applies check_b90efb018fd0_17 i (words check_b90efb018fd0_17 i) = .yes ∧
    e.fact check_b90efb018fd0_17 i (words check_b90efb018fd0_17 i) = .yes :=
  positive_iff check_b90efb018fd0_17 e i
example : tests check_b90efb018fd0_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十四条（节选）　行政执法监督包括下列内容：（一）行政规范性文件的合法性；（二）行政执法主体、执法权限、执法程序的合法性；
列举前两项归类核对
-/
def check_1f564556526d_14 : Rule :=
  ⟨"行政执法监督包括下列内容", .member, "行政规范性文件的合法性", "行政执法主体、执法权限、执法程序的合法性"⟩
theorem rule_1f564556526d_14 (e : Evidence) (i : Position) :
    review check_1f564556526d_14 e i = .listed ↔
    e.applies check_1f564556526d_14 i (words check_1f564556526d_14 i) = .yes ∧
    e.fact check_1f564556526d_14 i (words check_1f564556526d_14 i) = .yes :=
  positive_iff check_1f564556526d_14 e i
example : tests check_1f564556526d_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十一条（节选）　审计机关对有关部门组织、管理政府性投资项目的审计，包括下列内容：（一）贯彻执行国家宏观调控和投资政策情况；（二）投资项目资金分配情况；
列举前两项归类核对
-/
def check_1efee7485f97_21 : Rule :=
  ⟨"审计机关对有关部门组织、管理政府性投资项目的审计，包括下列内容", .member, "贯彻执行国家宏观调控和投资政策情况", "投资项目资金分配情况"⟩
theorem rule_1efee7485f97_21 (e : Evidence) (i : Position) :
    review check_1efee7485f97_21 e i = .listed ↔
    e.applies check_1efee7485f97_21 i (words check_1efee7485f97_21 i) = .yes ∧
    e.fact check_1efee7485f97_21 i (words check_1efee7485f97_21 i) = .yes :=
  positive_iff check_1efee7485f97_21 e i
example : tests check_1efee7485f97_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十三条（节选）　审计机关对本级各部门（含直属单位）年度预算执行情况的审计，包括下列内容：（一）执行和完善部门预算制度情况；（二）根据财政部门下达的部门预算向所属单位批复预算情况；
列举前两项归类核对
-/
def check_1efee7485f97_23 : Rule :=
  ⟨"审计机关对本级各部门（含直属单位）年度预算执行情况的审计，包括下列内容", .member, "执行和完善部门预算制度情况", "根据财政部门下达的部门预算向所属单位批复预算情况"⟩
theorem rule_1efee7485f97_23 (e : Evidence) (i : Position) :
    review check_1efee7485f97_23 e i = .listed ↔
    e.applies check_1efee7485f97_23 i (words check_1efee7485f97_23 i) = .yes ∧
    e.fact check_1efee7485f97_23 i (words check_1efee7485f97_23 i) = .yes :=
  positive_iff check_1efee7485f97_23 e i
example : tests check_1efee7485f97_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十四条（节选）　审计机关对下级政府预算执行情况、决算及其他财政收支情况的审计，包括下列内容：（一）执行国家财政法律法规和方针政策情况，建立和完善财税制度情况，推进和完善各项财政改革情况，财政体制运行情况；（二）财政预决算编制情况；
列举前两项归类核对
-/
def check_1efee7485f97_24 : Rule :=
  ⟨"审计机关对下级政府预算执行情况、决算及其他财政收支情况的审计，包括下列内容", .member, "执行国家财政法律法规和方针政策情况，建立和完善财税制度情况，推进和完善各项财政改革情况，财政体制运行情况", "财政预决算编制情况"⟩
theorem rule_1efee7485f97_24 (e : Evidence) (i : Position) :
    review check_1efee7485f97_24 e i = .listed ↔
    e.applies check_1efee7485f97_24 i (words check_1efee7485f97_24 i) = .yes ∧
    e.fact check_1efee7485f97_24 i (words check_1efee7485f97_24 i) = .yes :=
  positive_iff check_1efee7485f97_24 e i
example : tests check_1efee7485f97_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十五条（节选）　本条例规定的财政资金的绩效审计包括下列内容：（一）有关部门、单位执行相关法律、法规、政策、制度情况，财政政策目标实现情况，使用财政项目支出资金的经济性、效率性和效果性；（二）财政及相关部门科学、合规、合理、及时地分配、拨付财政资金情况；
列举前两项归类核对
-/
def check_1efee7485f97_25 : Rule :=
  ⟨"本条例规定的财政资金的绩效审计包括下列内容", .member, "有关部门、单位执行相关法律、法规、政策、制度情况，财政政策目标实现情况，使用财政项目支出资金的经济性、效率性和效果性", "财政及相关部门科学、合规、合理、及时地分配、拨付财政资金情况"⟩
theorem rule_1efee7485f97_25 (e : Evidence) (i : Position) :
    review check_1efee7485f97_25 e i = .listed ↔
    e.applies check_1efee7485f97_25 i (words check_1efee7485f97_25 i) = .yes ∧
    e.fact check_1efee7485f97_25 i (words check_1efee7485f97_25 i) = .yes :=
  positive_iff check_1efee7485f97_25 e i
example : tests check_1efee7485f97_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第二十二条（节选）　阆中古城保护对象主要包括：（一）古城传统格局、历史风貌和空间尺度，以及与其相互依存的自然景观和环境；（二）文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑；
列举前两项归类核对
-/
def check_0ee331bcb530_22 : Rule :=
  ⟨"阆中古城保护对象主要包括", .member, "古城传统格局、历史风貌和空间尺度，以及与其相互依存的自然景观和环境", "文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑"⟩
theorem rule_0ee331bcb530_22 (e : Evidence) (i : Position) :
    review check_0ee331bcb530_22 e i = .listed ↔
    e.applies check_0ee331bcb530_22 i (words check_0ee331bcb530_22 i) = .yes ∧
    e.fact check_0ee331bcb530_22 i (words check_0ee331bcb530_22 i) = .yes :=
  positive_iff check_0ee331bcb530_22 e i
example : tests check_0ee331bcb530_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第九条（节选）　集体合同包括以下内容：（一）企业劳动标准；（二）劳动纪律；
列举前两项归类核对
-/
def check_88b13df21348_9 : Rule :=
  ⟨"集体合同包括以下内容", .member, "企业劳动标准", "劳动纪律"⟩
theorem rule_88b13df21348_9 (e : Evidence) (i : Position) :
    review check_88b13df21348_9 e i = .listed ↔
    e.applies check_88b13df21348_9 i (words check_88b13df21348_9 i) = .yes ∧
    e.fact check_88b13df21348_9 i (words check_88b13df21348_9 i) = .yes :=
  positive_iff check_88b13df21348_9 e i
example : tests check_88b13df21348_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第三十五条（节选）　因签订集体合同发生的争议包括：（一）一方要求签订集体合同，另一方无故拖延的；（二）对协商代表资格有异议的；
列举前两项归类核对
-/
def check_88b13df21348_35 : Rule :=
  ⟨"因签订集体合同发生的争议包括", .member, "一方要求签订集体合同，另一方无故拖延的", "对协商代表资格有异议的"⟩
theorem rule_88b13df21348_35 (e : Evidence) (i : Position) :
    review check_88b13df21348_35 e i = .listed ↔
    e.applies check_88b13df21348_35 i (words check_88b13df21348_35 i) = .yes ∧
    e.fact check_88b13df21348_35 i (words check_88b13df21348_35 i) = .yes :=
  positive_iff check_88b13df21348_35 e i
example : tests check_88b13df21348_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第二十六条（节选）　地方人民政府生态环境主管部门在饮用水水源保护管理和污染防治中承担以下主要职责：（一）会同水行政等部门制定饮用水水源保护区环境保护和污染防治规划，经同级人民政府批准后组织实施；（二）负责对当地饮用水水源保护区的生态环境质量进行监测和评估，定期发布饮用水水源水质信息；
列举前两项归类核对
-/
def check_9a7ad601dfb4_26 : Rule :=
  ⟨"地方人民政府生态环境主管部门在饮用水水源保护管理和污染防治中承担以下主要职责", .member, "会同水行政等部门制定饮用水水源保护区环境保护和污染防治规划，经同级人民政府批准后组织实施", "负责对当地饮用水水源保护区的生态环境质量进行监测和评估，定期发布饮用水水源水质信息"⟩
theorem rule_9a7ad601dfb4_26 (e : Evidence) (i : Position) :
    review check_9a7ad601dfb4_26 e i = .listed ↔
    e.applies check_9a7ad601dfb4_26 i (words check_9a7ad601dfb4_26 i) = .yes ∧
    e.fact check_9a7ad601dfb4_26 i (words check_9a7ad601dfb4_26 i) = .yes :=
  positive_iff check_9a7ad601dfb4_26 e i
example : tests check_9a7ad601dfb4_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
