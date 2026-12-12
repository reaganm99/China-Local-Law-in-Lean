import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第七条（节选）　鼓励利用绿化用地、公共场地、学校操场等场所的地下空间建设地下停车场。
鼓励事项
-/
def check_afc6089e8fc8_7 : Rule := ⟨.encourage, "", none, "利用绿化用地、公共场地、学校操场等场所的地下空间建设地下停车场"⟩
theorem rule_afc6089e8fc8_7 (e : Evidence) (c : Claim) :
    review check_afc6089e8fc8_7 e c = .matchesText ↔ applies check_afc6089e8fc8_7 e c :=
  matches_iff check_afc6089e8fc8_7 e c
example : tests check_afc6089e8fc8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第十七条（节选）　鼓励公共体育设施管理单位办理有关责任保险、使用人办理意外伤害保险。
鼓励事项
-/
def check_92fbde378dae_17 : Rule := ⟨.encourage, "", none, "公共体育设施管理单位办理有关责任保险、使用人办理意外伤害保险"⟩
theorem rule_92fbde378dae_17 (e : Evidence) (c : Claim) :
    review check_92fbde378dae_17 e c = .matchesText ↔ applies check_92fbde378dae_17 e c :=
  matches_iff check_92fbde378dae_17 e c
example : tests check_92fbde378dae_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十五条（节选）　鼓励镇人民政府、街道办事处为网格员办理人身意外伤害保险等商业保险。
鼓励事项
-/
def check_82a0736ffbda_25 : Rule := ⟨.encourage, "", none, "镇人民政府、街道办事处为网格员办理人身意外伤害保险等商业保险"⟩
theorem rule_82a0736ffbda_25 (e : Evidence) (c : Claim) :
    review check_82a0736ffbda_25 e c = .matchesText ↔ applies check_82a0736ffbda_25 e c :=
  matches_iff check_82a0736ffbda_25 e c
example : tests check_82a0736ffbda_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第十六条（节选）　鼓励拥有相应社会资源的公益性社会组织参与。
鼓励事项
-/
def check_66676db82969_16 : Rule := ⟨.encourage, "", none, "拥有相应社会资源的公益性社会组织参与"⟩
theorem rule_66676db82969_16 (e : Evidence) (c : Claim) :
    review check_66676db82969_16 e c = .matchesText ↔ applies check_66676db82969_16 e c :=
  matches_iff check_66676db82969_16 e c
example : tests check_66676db82969_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第四十条（节选）　鼓励和支持生产经营单位和其他社会力量建立提供社会化应急救援服务的社会应急救援队伍。
鼓励与支持事项
-/
def check_5de143724a26_40 : Rule := ⟨.both, "", none, "生产经营单位和其他社会力量建立提供社会化应急救援服务的社会应急救援队伍"⟩
theorem rule_5de143724a26_40 (e : Evidence) (c : Claim) :
    review check_5de143724a26_40 e c = .matchesText ↔ applies check_5de143724a26_40 e c :=
  matches_iff check_5de143724a26_40 e c
example : tests check_5de143724a26_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第七条（节选）　鼓励社会资本参与建设和经营建筑垃圾处置设施、场所。
鼓励事项
-/
def check_9489090903e0_7 : Rule := ⟨.encourage, "", none, "社会资本参与建设和经营建筑垃圾处置设施、场所"⟩
theorem rule_9489090903e0_7 (e : Evidence) (c : Claim) :
    review check_9489090903e0_7 e c = .matchesText ↔ applies check_9489090903e0_7 e c :=
  matches_iff check_9489090903e0_7 e c
example : tests check_9489090903e0_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第八条（节选）　鼓励建筑装饰装修采用安全、环保、节能的新技术、新材料、新工艺。
鼓励事项
-/
def check_b363c780c26b_8 : Rule := ⟨.encourage, "", none, "建筑装饰装修采用安全、环保、节能的新技术、新材料、新工艺"⟩
theorem rule_b363c780c26b_8 (e : Evidence) (c : Claim) :
    review check_b363c780c26b_8 e c = .matchesText ↔ applies check_b363c780c26b_8 e c :=
  matches_iff check_b363c780c26b_8 e c
example : tests check_b363c780c26b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十一条（节选）　鼓励经营快递业务的企业在本市设立企业总部、区域总部、全国或者区域性服务功能设施等。
鼓励事项
-/
def check_6d93102ff9e3_11 : Rule := ⟨.encourage, "", none, "经营快递业务的企业在本市设立企业总部、区域总部、全国或者区域性服务功能设施等"⟩
theorem rule_6d93102ff9e3_11 (e : Evidence) (c : Claim) :
    review check_6d93102ff9e3_11 e c = .matchesText ↔ applies check_6d93102ff9e3_11 e c :=
  matches_iff check_6d93102ff9e3_11 e c
example : tests check_6d93102ff9e3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二十一条（节选）　鼓励学校、科研机构、行业协会、职业培训机构和经营快递业务的企业联合培养快递工程专业技术人才。
鼓励事项
-/
def check_6d93102ff9e3_21 : Rule := ⟨.encourage, "", none, "学校、科研机构、行业协会、职业培训机构和经营快递业务的企业联合培养快递工程专业技术人才"⟩
theorem rule_6d93102ff9e3_21 (e : Evidence) (c : Claim) :
    review check_6d93102ff9e3_21 e c = .matchesText ↔ applies check_6d93102ff9e3_21 e c :=
  matches_iff check_6d93102ff9e3_21 e c
example : tests check_6d93102ff9e3_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四十二条（节选）　鼓励经营快递业务的企业为快递服务车辆、快递从业人员投保第三者责任险、人身意外伤害险等商业保险。
鼓励事项
-/
def check_6d93102ff9e3_42 : Rule := ⟨.encourage, "", none, "经营快递业务的企业为快递服务车辆、快递从业人员投保第三者责任险、人身意外伤害险等商业保险"⟩
theorem rule_6d93102ff9e3_42 (e : Evidence) (c : Claim) :
    review check_6d93102ff9e3_42 e c = .matchesText ↔ applies check_6d93102ff9e3_42 e c :=
  matches_iff check_6d93102ff9e3_42 e c
example : tests check_6d93102ff9e3_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第十七条（节选）　鼓励对未纳入授权运营范围的公共数据资源进行登记。
鼓励事项
-/
def check_bbd1aecc70a7_17 : Rule := ⟨.encourage, "", none, "对未纳入授权运营范围的公共数据资源进行登记"⟩
theorem rule_bbd1aecc70a7_17 (e : Evidence) (c : Claim) :
    review check_bbd1aecc70a7_17 e c = .matchesText ↔ applies check_bbd1aecc70a7_17 e c :=
  matches_iff check_bbd1aecc70a7_17 e c
example : tests check_bbd1aecc70a7_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第十九条（节选）　鼓励和支持个人、组织参与数据要素市场建设。
鼓励与支持事项
-/
def check_bbd1aecc70a7_19 : Rule := ⟨.both, "", none, "个人、组织参与数据要素市场建设"⟩
theorem rule_bbd1aecc70a7_19 (e : Evidence) (c : Claim) :
    review check_bbd1aecc70a7_19 e c = .matchesText ↔ applies check_bbd1aecc70a7_19 e c :=
  matches_iff check_bbd1aecc70a7_19 e c
example : tests check_bbd1aecc70a7_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第二十四条（节选）　鼓励企业等经营主体通过数据交易场所进行数据流通交易。
鼓励事项
-/
def check_bbd1aecc70a7_24 : Rule := ⟨.encourage, "", none, "企业等经营主体通过数据交易场所进行数据流通交易"⟩
theorem rule_bbd1aecc70a7_24 (e : Evidence) (c : Claim) :
    review check_bbd1aecc70a7_24 e c = .matchesText ↔ applies check_bbd1aecc70a7_24 e c :=
  matches_iff check_bbd1aecc70a7_24 e c
example : tests check_bbd1aecc70a7_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第二十八条（节选）　鼓励数据流通服务机构为数据交易提供数据产品开发、发布、承销和数据资产合规化、标准化、增值化服务。
鼓励事项
-/
def check_bbd1aecc70a7_28 : Rule := ⟨.encourage, "", none, "数据流通服务机构为数据交易提供数据产品开发、发布、承销和数据资产合规化、标准化、增值化服务"⟩
theorem rule_bbd1aecc70a7_28 (e : Evidence) (c : Claim) :
    review check_bbd1aecc70a7_28 e c = .matchesText ↔ applies check_bbd1aecc70a7_28 e c :=
  matches_iff check_bbd1aecc70a7_28 e c
example : tests check_bbd1aecc70a7_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十七条（节选）　支持行业龙头企业、互联网平台企业与中小企业双向公平授权。
支持事项
-/
def check_bbd1aecc70a7_37 : Rule := ⟨.support, "", none, "行业龙头企业、互联网平台企业与中小企业双向公平授权"⟩
theorem rule_bbd1aecc70a7_37 (e : Evidence) (c : Claim) :
    review check_bbd1aecc70a7_37 e c = .matchesText ↔ applies check_bbd1aecc70a7_37 e c :=
  matches_iff check_bbd1aecc70a7_37 e c
example : tests check_bbd1aecc70a7_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十八条（节选）　鼓励高等学校、科研机构等加强数据领域相关学科专业建设和人才培养；
鼓励事项
-/
def check_bbd1aecc70a7_48 : Rule := ⟨.encourage, "", none, "高等学校、科研机构等加强数据领域相关学科专业建设和人才培养"⟩
theorem rule_bbd1aecc70a7_48 (e : Evidence) (c : Claim) :
    review check_bbd1aecc70a7_48 e c = .matchesText ↔ applies check_bbd1aecc70a7_48 e c :=
  matches_iff check_bbd1aecc70a7_48 e c
example : tests check_bbd1aecc70a7_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十一条（节选）　鼓励和支持公民参加扶贫、济困、助学、助医、环保、赈灾等慈善公益活动。
鼓励与支持事项
-/
def check_ff3fe3fcde9a_21 : Rule := ⟨.both, "", none, "公民参加扶贫、济困、助学、助医、环保、赈灾等慈善公益活动"⟩
theorem rule_ff3fe3fcde9a_21 (e : Evidence) (c : Claim) :
    review check_ff3fe3fcde9a_21 e c = .matchesText ↔ applies check_ff3fe3fcde9a_21 e c :=
  matches_iff check_ff3fe3fcde9a_21 e c
example : tests check_ff3fe3fcde9a_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十二条（节选）　鼓励和支持公民参加志愿服务活动、依法设立志愿服务组织。
鼓励与支持事项
-/
def check_ff3fe3fcde9a_22 : Rule := ⟨.both, "", none, "公民参加志愿服务活动、依法设立志愿服务组织"⟩
theorem rule_ff3fe3fcde9a_22 (e : Evidence) (c : Claim) :
    review check_ff3fe3fcde9a_22 e c = .matchesText ↔ applies check_ff3fe3fcde9a_22 e c :=
  matches_iff check_ff3fe3fcde9a_22 e c
example : tests check_ff3fe3fcde9a_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十六条（节选）　鼓励和支持国家机关、企业事业单位和其他组织为环卫工人、快递从业人员和其他需要帮助的户外工作人员提供饮用茶水、加热饭菜、遮风避雨等便利服务。
鼓励与支持事项
-/
def check_ff3fe3fcde9a_26 : Rule := ⟨.both, "", none, "国家机关、企业事业单位和其他组织为环卫工人、快递从业人员和其他需要帮助的户外工作人员提供饮用茶水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_ff3fe3fcde9a_26 (e : Evidence) (c : Claim) :
    review check_ff3fe3fcde9a_26 e c = .matchesText ↔ applies check_ff3fe3fcde9a_26 e c :=
  matches_iff check_ff3fe3fcde9a_26 e c
example : tests check_ff3fe3fcde9a_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十七条（节选）　鼓励和支持地铁、公共汽车、出租车等公共交通工具采取播放音视频、张贴标语等方式宣传介绍文明行为规范。
鼓励与支持事项
-/
def check_ff3fe3fcde9a_27 : Rule := ⟨.both, "", none, "地铁、公共汽车、出租车等公共交通工具采取播放音视频、张贴标语等方式宣传介绍文明行为规范"⟩
theorem rule_ff3fe3fcde9a_27 (e : Evidence) (c : Claim) :
    review check_ff3fe3fcde9a_27 e c = .matchesText ↔ applies check_ff3fe3fcde9a_27 e c :=
  matches_iff check_ff3fe3fcde9a_27 e c
example : tests check_ff3fe3fcde9a_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十二条（节选）　鼓励利用荒地、荒坡、荒滩、废弃矿山矿区和废旧厂房等开发旅游项目。
鼓励事项
-/
def check_fd78f67ece92_12 : Rule := ⟨.encourage, "", none, "利用荒地、荒坡、荒滩、废弃矿山矿区和废旧厂房等开发旅游项目"⟩
theorem rule_fd78f67ece92_12 (e : Evidence) (c : Claim) :
    review check_fd78f67ece92_12 e c = .matchesText ↔ applies check_fd78f67ece92_12 e c :=
  matches_iff check_fd78f67ece92_12 e c
example : tests check_fd78f67ece92_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十五条（节选）　鼓励利用社会资本开办民间博物馆、展览馆、纪念馆等旅游项目。
鼓励事项
-/
def check_fd78f67ece92_15 : Rule := ⟨.encourage, "", none, "利用社会资本开办民间博物馆、展览馆、纪念馆等旅游项目"⟩
theorem rule_fd78f67ece92_15 (e : Evidence) (c : Claim) :
    review check_fd78f67ece92_15 e c = .matchesText ↔ applies check_fd78f67ece92_15 e c :=
  matches_iff check_fd78f67ece92_15 e c
example : tests check_fd78f67ece92_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第三十五条（节选）　鼓励收费旅游景区每年安排一定的时间对市民免费开放或者实行票价优惠。
鼓励事项
-/
def check_fd78f67ece92_35 : Rule := ⟨.encourage, "", none, "收费旅游景区每年安排一定的时间对市民免费开放或者实行票价优惠"⟩
theorem rule_fd78f67ece92_35 (e : Evidence) (c : Claim) :
    review check_fd78f67ece92_35 e c = .matchesText ↔ applies check_fd78f67ece92_35 e c :=
  matches_iff check_fd78f67ece92_35 e c
example : tests check_fd78f67ece92_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第十七条（节选）　鼓励采购人优先选择残疾人福利性单位的产品。
鼓励事项
-/
def check_77dfcd2e29d2_17 : Rule := ⟨.encourage, "", none, "采购人优先选择残疾人福利性单位的产品"⟩
theorem rule_77dfcd2e29d2_17 (e : Evidence) (c : Claim) :
    review check_77dfcd2e29d2_17 e c = .matchesText ↔ applies check_77dfcd2e29d2_17 e c :=
  matches_iff check_77dfcd2e29d2_17 e c
example : tests check_77dfcd2e29d2_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第三十三条（节选）　鼓励有条件的港区或者港口整体建设绿色港区或者港口。
鼓励事项
-/
def check_ce61188afabf_33 : Rule := ⟨.encourage, "", some "有条件的", "港区或者港口整体建设绿色港区或者港口"⟩
theorem rule_ce61188afabf_33 (e : Evidence) (c : Claim) :
    review check_ce61188afabf_33 e c = .matchesText ↔ applies check_ce61188afabf_33 e c :=
  matches_iff check_ce61188afabf_33 e c
example : tests check_ce61188afabf_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第八条（节选）　鼓励、支持社会力量通过捐资、科研、志愿服务等方式参与河湖管理、保护和监督。
鼓励与支持事项
-/
def check_1e49854159e3_8 : Rule := ⟨.both, "", none, "社会力量通过捐资、科研、志愿服务等方式参与河湖管理、保护和监督"⟩
theorem rule_1e49854159e3_8 (e : Evidence) (c : Claim) :
    review check_1e49854159e3_8 e c = .matchesText ↔ applies check_1e49854159e3_8 e c :=
  matches_iff check_1e49854159e3_8 e c
example : tests check_1e49854159e3_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十一条（节选）　鼓励消防安全责任人和管理人员参加消防职业技能等级认定。
鼓励事项
-/
def check_352ab8a51149_21 : Rule := ⟨.encourage, "", none, "消防安全责任人和管理人员参加消防职业技能等级认定"⟩
theorem rule_352ab8a51149_21 (e : Evidence) (c : Claim) :
    review check_352ab8a51149_21 e c = .matchesText ↔ applies check_352ab8a51149_21 e c :=
  matches_iff check_352ab8a51149_21 e c
example : tests check_352ab8a51149_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第九条（节选）　鼓励高层建筑业主或者使用人配备灭火器、逃生梯等灭火逃生器材。
鼓励事项
-/
def check_87418de26d2b_9 : Rule := ⟨.encourage, "", none, "高层建筑业主或者使用人配备灭火器、逃生梯等灭火逃生器材"⟩
theorem rule_87418de26d2b_9 (e : Evidence) (c : Claim) :
    review check_87418de26d2b_9 e c = .matchesText ↔ applies check_87418de26d2b_9 e c :=
  matches_iff check_87418de26d2b_9 e c
example : tests check_87418de26d2b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十二条（节选）　鼓励自然人、法人和非法人组织向有关部门和单位提出列入淮海战役红色资源名录的建议名单。
鼓励事项
-/
def check_735915ceab09_12 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织向有关部门和单位提出列入淮海战役红色资源名录的建议名单"⟩
theorem rule_735915ceab09_12 (e : Evidence) (c : Claim) :
    review check_735915ceab09_12 e c = .matchesText ↔ applies check_735915ceab09_12 e c :=
  matches_iff check_735915ceab09_12 e c
example : tests check_735915ceab09_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第二十条（节选）　鼓励单位和个人将收藏的淮海战役可移动红色物质资源捐赠或者出借给收藏、研究单位进行展览和研究。
鼓励事项
-/
def check_735915ceab09_20 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的淮海战役可移动红色物质资源捐赠或者出借给收藏、研究单位进行展览和研究"⟩
theorem rule_735915ceab09_20 (e : Evidence) (c : Claim) :
    review check_735915ceab09_20 e c = .matchesText ↔ applies check_735915ceab09_20 e c :=
  matches_iff check_735915ceab09_20 e c
example : tests check_735915ceab09_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第二十七条（节选）　鼓励在淮海战役旧址、遗址、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动。
鼓励事项
-/
def check_735915ceab09_27 : Rule := ⟨.encourage, "", none, "在淮海战役旧址、遗址、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动"⟩
theorem rule_735915ceab09_27 (e : Evidence) (c : Claim) :
    review check_735915ceab09_27 e c = .matchesText ↔ applies check_735915ceab09_27 e c :=
  matches_iff check_735915ceab09_27 e c
example : tests check_735915ceab09_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第三十条（节选）　鼓励文艺表演团体、文艺工作者、演出场所经营单位等开展淮海战役红色主题文艺作品创作、展演展映等活动。
鼓励事项
-/
def check_735915ceab09_30 : Rule := ⟨.encourage, "", none, "文艺表演团体、文艺工作者、演出场所经营单位等开展淮海战役红色主题文艺作品创作、展演展映等活动"⟩
theorem rule_735915ceab09_30 (e : Evidence) (c : Claim) :
    review check_735915ceab09_30 e c = .matchesText ↔ applies check_735915ceab09_30 e c :=
  matches_iff check_735915ceab09_30 e c
example : tests check_735915ceab09_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第三十二条（节选）　鼓励纪念馆、档案馆、博物馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位开展专题展览、公益讲座、媒体宣传、阅读推广等传承弘扬活动。
鼓励事项
-/
def check_735915ceab09_32 : Rule := ⟨.encourage, "", none, "纪念馆、档案馆、博物馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位开展专题展览、公益讲座、媒体宣传、阅读推广等传承弘扬活动"⟩
theorem rule_735915ceab09_32 (e : Evidence) (c : Claim) :
    review check_735915ceab09_32 e c = .matchesText ↔ applies check_735915ceab09_32 e c :=
  matches_iff check_735915ceab09_32 e c
example : tests check_735915ceab09_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第三十四条（节选）　鼓励淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所管理单位与国家机关、群团组织、企业事业单位、基层群众性自治组织、驻地部队等开展合作共建。
鼓励事项
-/
def check_735915ceab09_34 : Rule := ⟨.encourage, "", none, "淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所管理单位与国家机关、群团组织、企业事业单位、基层群众性自治组织、驻地部队等开展合作共建"⟩
theorem rule_735915ceab09_34 (e : Evidence) (c : Claim) :
    review check_735915ceab09_34 e c = .matchesText ↔ applies check_735915ceab09_34 e c :=
  matches_iff check_735915ceab09_34 e c
example : tests check_735915ceab09_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第二十五条（节选）　支持律师事务所、基层法律服务所等法律服务机构提供市场化调解服务。
支持事项
-/
def check_a94ebaa7eec6_25 : Rule := ⟨.support, "", none, "律师事务所、基层法律服务所等法律服务机构提供市场化调解服务"⟩
theorem rule_a94ebaa7eec6_25 (e : Evidence) (c : Claim) :
    review check_a94ebaa7eec6_25 e c = .matchesText ↔ applies check_a94ebaa7eec6_25 e c :=
  matches_iff check_a94ebaa7eec6_25 e c
example : tests check_a94ebaa7eec6_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第四十六条（节选）　鼓励社会各界为矛盾纠纷预防化解提供捐赠、资助服务。
鼓励事项
-/
def check_a94ebaa7eec6_46 : Rule := ⟨.encourage, "", none, "社会各界为矛盾纠纷预防化解提供捐赠、资助服务"⟩
theorem rule_a94ebaa7eec6_46 (e : Evidence) (c : Claim) :
    review check_a94ebaa7eec6_46 e c = .matchesText ↔ applies check_a94ebaa7eec6_46 e c :=
  matches_iff check_a94ebaa7eec6_46 e c
example : tests check_a94ebaa7eec6_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十四条（节选）　鼓励在公园、广场等公共场所开展质量文化主题宣传活动。
鼓励事项
-/
def check_aa4c9ac8c224_24 : Rule := ⟨.encourage, "", none, "在公园、广场等公共场所开展质量文化主题宣传活动"⟩
theorem rule_aa4c9ac8c224_24 (e : Evidence) (c : Claim) :
    review check_aa4c9ac8c224_24 e c = .matchesText ↔ applies check_aa4c9ac8c224_24 e c :=
  matches_iff check_aa4c9ac8c224_24 e c
example : tests check_aa4c9ac8c224_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十五条（节选）　鼓励高等院校、职业学校、科研院所、社会组织培育多层次、实用型质量人才。
鼓励事项
-/
def check_aa4c9ac8c224_25 : Rule := ⟨.encourage, "", none, "高等院校、职业学校、科研院所、社会组织培育多层次、实用型质量人才"⟩
theorem rule_aa4c9ac8c224_25 (e : Evidence) (c : Claim) :
    review check_aa4c9ac8c224_25 e c = .matchesText ↔ applies check_aa4c9ac8c224_25 e c :=
  matches_iff check_aa4c9ac8c224_25 e c
example : tests check_aa4c9ac8c224_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十一条（节选）　鼓励有条件的场所提供错时、延时服务。
鼓励事项
-/
def check_2dc5c7b23265_11 : Rule := ⟨.encourage, "", some "有条件的", "场所提供错时、延时服务"⟩
theorem rule_2dc5c7b23265_11 (e : Evidence) (c : Claim) :
    review check_2dc5c7b23265_11 e c = .matchesText ↔ applies check_2dc5c7b23265_11 e c :=
  matches_iff check_2dc5c7b23265_11 e c
example : tests check_2dc5c7b23265_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十二条（节选）　鼓励和支持青年参加继续教育和职业培训。
鼓励与支持事项
-/
def check_2dc5c7b23265_12 : Rule := ⟨.both, "", none, "青年参加继续教育和职业培训"⟩
theorem rule_2dc5c7b23265_12 (e : Evidence) (c : Claim) :
    review check_2dc5c7b23265_12 e c = .matchesText ↔ applies check_2dc5c7b23265_12 e c :=
  matches_iff check_2dc5c7b23265_12 e c
example : tests check_2dc5c7b23265_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十三条（节选）　支持体育社会组织为青年提供健身指导和服务。
支持事项
-/
def check_2dc5c7b23265_13 : Rule := ⟨.support, "", none, "体育社会组织为青年提供健身指导和服务"⟩
theorem rule_2dc5c7b23265_13 (e : Evidence) (c : Claim) :
    review check_2dc5c7b23265_13 e c = .matchesText ↔ applies check_2dc5c7b23265_13 e c :=
  matches_iff check_2dc5c7b23265_13 e c
example : tests check_2dc5c7b23265_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十七条（节选）　鼓励有条件的高等院校、职业学校为本校未就业的毕业生提供短期住宿服务。
鼓励事项
-/
def check_2dc5c7b23265_27 : Rule := ⟨.encourage, "", some "有条件的", "高等院校、职业学校为本校未就业的毕业生提供短期住宿服务"⟩
theorem rule_2dc5c7b23265_27 (e : Evidence) (c : Claim) :
    review check_2dc5c7b23265_27 e c = .matchesText ↔ applies check_2dc5c7b23265_27 e c :=
  matches_iff check_2dc5c7b23265_27 e c
example : tests check_2dc5c7b23265_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十九条（节选）　鼓励国家机关、企业事业单位和其他社会组织为青年组织健康向上的集体交友、联谊等活动。
鼓励事项
-/
def check_2dc5c7b23265_29 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他社会组织为青年组织健康向上的集体交友、联谊等活动"⟩
theorem rule_2dc5c7b23265_29 (e : Evidence) (c : Claim) :
    review check_2dc5c7b23265_29 e c = .matchesText ↔ applies check_2dc5c7b23265_29 e c :=
  matches_iff check_2dc5c7b23265_29 e c
example : tests check_2dc5c7b23265_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十五条（节选）　鼓励国家机关、企业事业单位开办职工食堂。
鼓励事项
-/
def check_2dc5c7b23265_35 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位开办职工食堂"⟩
theorem rule_2dc5c7b23265_35 (e : Evidence) (c : Claim) :
    review check_2dc5c7b23265_35 e c = .matchesText ↔ applies check_2dc5c7b23265_35 e c :=
  matches_iff check_2dc5c7b23265_35 e c
example : tests check_2dc5c7b23265_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
