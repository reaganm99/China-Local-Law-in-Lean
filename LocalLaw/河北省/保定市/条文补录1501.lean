import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十条（节选）　鼓励商业银行在高新区设立科技支行；
鼓励事项
-/
def check_06886133f445_30 : Rule := ⟨.encourage, "", none, "商业银行在高新区设立科技支行"⟩
theorem rule_06886133f445_30 (e : Evidence) (c : Claim) :
    review check_06886133f445_30 e c = .matchesText ↔ applies check_06886133f445_30 e c :=
  matches_iff check_06886133f445_30 e c
example : tests check_06886133f445_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十二条（节选）　支持符合条件的高新区开发建设主体及区内企业申请首次公开发行股票并上市融资。
支持事项
-/
def check_06886133f445_32 : Rule := ⟨.support, "", some "符合条件的", "高新区开发建设主体及区内企业申请首次公开发行股票并上市融资"⟩
theorem rule_06886133f445_32 (e : Evidence) (c : Claim) :
    review check_06886133f445_32 e c = .matchesText ↔ applies check_06886133f445_32 e c :=
  matches_iff check_06886133f445_32 e c
example : tests check_06886133f445_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第十六条（节选）　支持在山区、偏远地区建设标准化寄宿制小学。
支持事项
-/
def check_8fee1b776d0f_16 : Rule := ⟨.support, "", none, "在山区、偏远地区建设标准化寄宿制小学"⟩
theorem rule_8fee1b776d0f_16 (e : Evidence) (c : Claim) :
    review check_8fee1b776d0f_16 e c = .matchesText ↔ applies check_8fee1b776d0f_16 e c :=
  matches_iff check_8fee1b776d0f_16 e c
example : tests check_8fee1b776d0f_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第九条（节选）　鼓励和支持社会资本、社会力量参与投资建设全民健身场地和设施、举办或者赞助全民健身活动、为全民健身提供产品和服务。
鼓励与支持事项
-/
def check_1191758c33a3_9 : Rule := ⟨.both, "", none, "社会资本、社会力量参与投资建设全民健身场地和设施、举办或者赞助全民健身活动、为全民健身提供产品和服务"⟩
theorem rule_1191758c33a3_9 (e : Evidence) (c : Claim) :
    review check_1191758c33a3_9 e c = .matchesText ↔ applies check_1191758c33a3_9 e c :=
  matches_iff check_1191758c33a3_9 e c
example : tests check_1191758c33a3_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十一条（节选）　鼓励乡（镇）人民政府、街道办事处根据当地实际举办乡（镇）、街道运动会等全民健身活动。
鼓励事项
-/
def check_1191758c33a3_11 : Rule := ⟨.encourage, "", none, "乡（镇）人民政府、街道办事处根据当地实际举办乡（镇）、街道运动会等全民健身活动"⟩
theorem rule_1191758c33a3_11 (e : Evidence) (c : Claim) :
    review check_1191758c33a3_11 e c = .matchesText ↔ applies check_1191758c33a3_11 e c :=
  matches_iff check_1191758c33a3_11 e c
example : tests check_1191758c33a3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十六条（节选）　鼓励各类单项、行业和人群体育协会承接或者举办有体育爱好者广泛参与的专项体育赛事。
鼓励事项
-/
def check_1191758c33a3_16 : Rule := ⟨.encourage, "", none, "各类单项、行业和人群体育协会承接或者举办有体育爱好者广泛参与的专项体育赛事"⟩
theorem rule_1191758c33a3_16 (e : Evidence) (c : Claim) :
    review check_1191758c33a3_16 e c = .matchesText ↔ applies check_1191758c33a3_16 e c :=
  matches_iff check_1191758c33a3_16 e c
example : tests check_1191758c33a3_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第二十九条（节选）　鼓励社会力量投资建设的体育设施向社会开放。
鼓励事项
-/
def check_1191758c33a3_29 : Rule := ⟨.encourage, "", none, "社会力量投资建设的体育设施向社会开放"⟩
theorem rule_1191758c33a3_29 (e : Evidence) (c : Claim) :
    review check_1191758c33a3_29 e c = .matchesText ↔ applies check_1191758c33a3_29 e c :=
  matches_iff check_1191758c33a3_29 e c
example : tests check_1191758c33a3_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第四十条（节选）　鼓励全民健身活动组织者、健身场所管理者依法投保有关责任保险。
鼓励事项
-/
def check_1191758c33a3_40 : Rule := ⟨.encourage, "", none, "全民健身活动组织者、健身场所管理者依法投保有关责任保险"⟩
theorem rule_1191758c33a3_40 (e : Evidence) (c : Claim) :
    review check_1191758c33a3_40 e c = .matchesText ↔ applies check_1191758c33a3_40 e c :=
  matches_iff check_1191758c33a3_40 e c
example : tests check_1191758c33a3_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二十四条（节选）　鼓励临街单位建设社会共享型绿地。
鼓励事项
-/
def check_c0c1300d0bb2_24 : Rule := ⟨.encourage, "", none, "临街单位建设社会共享型绿地"⟩
theorem rule_c0c1300d0bb2_24 (e : Evidence) (c : Claim) :
    review check_c0c1300d0bb2_24 e c = .matchesText ↔ applies check_c0c1300d0bb2_24 e c :=
  matches_iff check_c0c1300d0bb2_24 e c
example : tests check_c0c1300d0bb2_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第三十三条（节选）　鼓励在城市更新活动中采取租赁方式配置工矿仓储用地、公共管理与公共服务用地。
鼓励事项
-/
def check_37a0abc9ece6_33 : Rule := ⟨.encourage, "", none, "在城市更新活动中采取租赁方式配置工矿仓储用地、公共管理与公共服务用地"⟩
theorem rule_37a0abc9ece6_33 (e : Evidence) (c : Claim) :
    review check_37a0abc9ece6_33 e c = .matchesText ↔ applies check_37a0abc9ece6_33 e c :=
  matches_iff check_37a0abc9ece6_33 e c
example : tests check_37a0abc9ece6_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第三十五条（节选）　鼓励开展非物质工业遗产的记录和非物质工业遗产代表性项目的整理、出版等活动。
鼓励事项
-/
def check_0f896e9abd33_35 : Rule := ⟨.encourage, "", none, "开展非物质工业遗产的记录和非物质工业遗产代表性项目的整理、出版等活动"⟩
theorem rule_0f896e9abd33_35 (e : Evidence) (c : Claim) :
    review check_0f896e9abd33_35 e c = .matchesText ↔ applies check_0f896e9abd33_35 e c :=
  matches_iff check_0f896e9abd33_35 e c
example : tests check_0f896e9abd33_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十条（节选）　鼓励经营快递业务的企业以及上下游关联企业使用可循环利用或者可重复利用的包装箱、中转袋等包装产品。
鼓励事项
-/
def check_21a3c99fbc5d_20 : Rule := ⟨.encourage, "", none, "经营快递业务的企业以及上下游关联企业使用可循环利用或者可重复利用的包装箱、中转袋等包装产品"⟩
theorem rule_21a3c99fbc5d_20 (e : Evidence) (c : Claim) :
    review check_21a3c99fbc5d_20 e c = .matchesText ↔ applies check_21a3c99fbc5d_20 e c :=
  matches_iff check_21a3c99fbc5d_20 e c
example : tests check_21a3c99fbc5d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第二十四条（节选）　鼓励用人单位在招聘录用、职位晋升、待遇激励等方面予以优待。
鼓励事项
-/
def check_2d968b67fcb9_24 : Rule := ⟨.encourage, "", none, "用人单位在招聘录用、职位晋升、待遇激励等方面予以优待"⟩
theorem rule_2d968b67fcb9_24 (e : Evidence) (c : Claim) :
    review check_2d968b67fcb9_24 e c = .matchesText ↔ applies check_2d968b67fcb9_24 e c :=
  matches_iff check_2d968b67fcb9_24 e c
example : tests check_2d968b67fcb9_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第三十四条（节选）　鼓励公民、法人或者其他组织参与河道的巡查工作。
鼓励事项
-/
def check_75e68386fdae_34 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织参与河道的巡查工作"⟩
theorem rule_75e68386fdae_34 (e : Evidence) (c : Claim) :
    review check_75e68386fdae_34 e c = .matchesText ↔ applies check_75e68386fdae_34 e c :=
  matches_iff check_75e68386fdae_34 e c
example : tests check_75e68386fdae_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二十五条（节选）　鼓励地下水利用单位节约用水和循环用水。
鼓励事项
-/
def check_78435a9a53f3_25 : Rule := ⟨.encourage, "", none, "地下水利用单位节约用水和循环用水"⟩
theorem rule_78435a9a53f3_25 (e : Evidence) (c : Claim) :
    review check_78435a9a53f3_25 e c = .matchesText ↔ applies check_78435a9a53f3_25 e c :=
  matches_iff check_78435a9a53f3_25 e c
example : tests check_78435a9a53f3_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三十八条（节选）　鼓励环雄安新区区域内企业的排放标准逐步与雄安新区企业的排放标准接轨。
鼓励事项
-/
def check_78435a9a53f3_38 : Rule := ⟨.encourage, "", none, "环雄安新区区域内企业的排放标准逐步与雄安新区企业的排放标准接轨"⟩
theorem rule_78435a9a53f3_38 (e : Evidence) (c : Claim) :
    review check_78435a9a53f3_38 e c = .matchesText ↔ applies check_78435a9a53f3_38 e c :=
  matches_iff check_78435a9a53f3_38 e c
example : tests check_78435a9a53f3_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第十八条（节选）　鼓励民营企业、承包户等各类经营主体采取必要的禁牧防护措施。
鼓励事项
-/
def check_c6b513582776_18 : Rule := ⟨.encourage, "", none, "民营企业、承包户等各类经营主体采取必要的禁牧防护措施"⟩
theorem rule_c6b513582776_18 (e : Evidence) (c : Claim) :
    review check_c6b513582776_18 e c = .matchesText ↔ applies check_c6b513582776_18 e c :=
  matches_iff check_c6b513582776_18 e c
example : tests check_c6b513582776_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第十八条（节选）　鼓励单位和个人依法通过捐赠、设立基金等方式参与职业教育产教融合。
鼓励事项
-/
def check_47a37fefe171_18 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、设立基金等方式参与职业教育产教融合"⟩
theorem rule_47a37fefe171_18 (e : Evidence) (c : Claim) :
    review check_47a37fefe171_18 e c = .matchesText ↔ applies check_47a37fefe171_18 e c :=
  matches_iff check_47a37fefe171_18 e c
example : tests check_47a37fefe171_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第二十五条（节选）　鼓励企业为实习学生购买补充意外伤害保险。
鼓励事项
-/
def check_47a37fefe171_25 : Rule := ⟨.encourage, "", none, "企业为实习学生购买补充意外伤害保险"⟩
theorem rule_47a37fefe171_25 (e : Evidence) (c : Claim) :
    review check_47a37fefe171_25 e c = .matchesText ↔ applies check_47a37fefe171_25 e c :=
  matches_iff check_47a37fefe171_25 e c
example : tests check_47a37fefe171_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
