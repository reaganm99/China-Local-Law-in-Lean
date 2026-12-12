import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第七条（节选）　鼓励、支持企业事业单位和个人参与学校安全工作。
鼓励与支持事项
-/
def check_f3cca04da104_7 : Rule := ⟨.both, "", none, "企业事业单位和个人参与学校安全工作"⟩
theorem rule_f3cca04da104_7 (e : Evidence) (c : Claim) :
    review check_f3cca04da104_7 e c = .matchesText ↔ applies check_f3cca04da104_7 e c :=
  matches_iff check_f3cca04da104_7 e c
example : tests check_f3cca04da104_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十一条（节选）　支持利用荒山、荒沟、荒丘、荒滩、废弃矿山、荒废厂区、闲置宅基地、闲置校舍等进行旅游开发。
支持事项
-/
def check_0c77b42616b3_11 : Rule := ⟨.support, "", none, "利用荒山、荒沟、荒丘、荒滩、废弃矿山、荒废厂区、闲置宅基地、闲置校舍等进行旅游开发"⟩
theorem rule_0c77b42616b3_11 (e : Evidence) (c : Claim) :
    review check_0c77b42616b3_11 e c = .matchesText ↔ applies check_0c77b42616b3_11 e c :=
  matches_iff check_0c77b42616b3_11 e c
example : tests check_0c77b42616b3_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第二十四条（节选）　鼓励和支持将体现历史名人的元素应用于城市道路、博物馆、音乐馆、美术馆等公共设施的设计、命名。
鼓励与支持事项
-/
def check_0c77b42616b3_24 : Rule := ⟨.both, "", none, "将体现历史名人的元素应用于城市道路、博物馆、音乐馆、美术馆等公共设施的设计、命名"⟩
theorem rule_0c77b42616b3_24 (e : Evidence) (c : Claim) :
    review check_0c77b42616b3_24 e c = .matchesText ↔ applies check_0c77b42616b3_24 e c :=
  matches_iff check_0c77b42616b3_24 e c
example : tests check_0c77b42616b3_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三十二条（节选）　鼓励和支持村集体经济组织、村民投资乡村旅游项目。
鼓励与支持事项
-/
def check_0c77b42616b3_32 : Rule := ⟨.both, "", none, "村集体经济组织、村民投资乡村旅游项目"⟩
theorem rule_0c77b42616b3_32 (e : Evidence) (c : Claim) :
    review check_0c77b42616b3_32 e c = .matchesText ↔ applies check_0c77b42616b3_32 e c :=
  matches_iff check_0c77b42616b3_32 e c
example : tests check_0c77b42616b3_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三十六条（节选）　鼓励和支持旅游专业毕业生、艺术和科技工作者、回乡创业人员等从事乡村旅游业。
鼓励与支持事项
-/
def check_0c77b42616b3_36 : Rule := ⟨.both, "", none, "旅游专业毕业生、艺术和科技工作者、回乡创业人员等从事乡村旅游业"⟩
theorem rule_0c77b42616b3_36 (e : Evidence) (c : Claim) :
    review check_0c77b42616b3_36 e c = .matchesText ↔ applies check_0c77b42616b3_36 e c :=
  matches_iff check_0c77b42616b3_36 e c
example : tests check_0c77b42616b3_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十二条（节选）　鼓励和支持建设展现焦作工业历史文化底蕴的工业遗产旅游项目。
鼓励与支持事项
-/
def check_0c77b42616b3_42 : Rule := ⟨.both, "", none, "建设展现焦作工业历史文化底蕴的工业遗产旅游项目"⟩
theorem rule_0c77b42616b3_42 (e : Evidence) (c : Claim) :
    review check_0c77b42616b3_42 e c = .matchesText ↔ applies check_0c77b42616b3_42 e c :=
  matches_iff check_0c77b42616b3_42 e c
example : tests check_0c77b42616b3_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十九条（节选）　鼓励和支持旅游经营者建设房车、自驾车营地。
鼓励与支持事项
-/
def check_0c77b42616b3_49 : Rule := ⟨.both, "", none, "旅游经营者建设房车、自驾车营地"⟩
theorem rule_0c77b42616b3_49 (e : Evidence) (c : Claim) :
    review check_0c77b42616b3_49 e c = .matchesText ↔ applies check_0c77b42616b3_49 e c :=
  matches_iff check_0c77b42616b3_49 e c
example : tests check_0c77b42616b3_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第八条（节选）　鼓励单位和个人以投资、捐赠、资助、志愿服务等方式参与公园的建设、管理和服务。
鼓励事项
-/
def check_d5c8356ed507_8 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐赠、资助、志愿服务等方式参与公园的建设、管理和服务"⟩
theorem rule_d5c8356ed507_8 (e : Evidence) (c : Claim) :
    review check_d5c8356ed507_8 e c = .matchesText ↔ applies check_d5c8356ed507_8 e c :=
  matches_iff check_d5c8356ed507_8 e c
example : tests check_d5c8356ed507_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十一条（节选）　鼓励利用采煤沉陷区、废弃矿山、河流故道等场所规划建设公园。
鼓励事项
-/
def check_d5c8356ed507_11 : Rule := ⟨.encourage, "", none, "利用采煤沉陷区、废弃矿山、河流故道等场所规划建设公园"⟩
theorem rule_d5c8356ed507_11 (e : Evidence) (c : Claim) :
    review check_d5c8356ed507_11 e c = .matchesText ↔ applies check_d5c8356ed507_11 e c :=
  matches_iff check_d5c8356ed507_11 e c
example : tests check_d5c8356ed507_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第五条（节选）　鼓励家庭成员与老年人共同生活或者就近居住。
鼓励事项
-/
def check_fcbba564cc12_5 : Rule := ⟨.encourage, "", none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_fcbba564cc12_5 (e : Evidence) (c : Claim) :
    review check_fcbba564cc12_5 e c = .matchesText ↔ applies check_fcbba564cc12_5 e c :=
  matches_iff check_fcbba564cc12_5 e c
example : tests check_fcbba564cc12_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十二条（节选）　支持养老服务机构多元化、规模化、品牌化、连锁化发展。
支持事项
-/
def check_fcbba564cc12_12 : Rule := ⟨.support, "", none, "养老服务机构多元化、规模化、品牌化、连锁化发展"⟩
theorem rule_fcbba564cc12_12 (e : Evidence) (c : Claim) :
    review check_fcbba564cc12_12 e c = .matchesText ↔ applies check_fcbba564cc12_12 e c :=
  matches_iff check_fcbba564cc12_12 e c
example : tests check_fcbba564cc12_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十六条（节选）　鼓励社会力量兴办康复辅助器具社区租赁服务企业以及与社区租赁服务相关的清洁消毒、维修保养、配置评估、物流递送等机构。
鼓励事项
-/
def check_fcbba564cc12_16 : Rule := ⟨.encourage, "", none, "社会力量兴办康复辅助器具社区租赁服务企业以及与社区租赁服务相关的清洁消毒、维修保养、配置评估、物流递送等机构"⟩
theorem rule_fcbba564cc12_16 (e : Evidence) (c : Claim) :
    review check_fcbba564cc12_16 e c = .matchesText ↔ applies check_fcbba564cc12_16 e c :=
  matches_iff check_fcbba564cc12_16 e c
example : tests check_fcbba564cc12_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十八条（节选）　鼓励和支持社会力量兴办医养结合机构。
鼓励与支持事项
-/
def check_fcbba564cc12_18 : Rule := ⟨.both, "", none, "社会力量兴办医养结合机构"⟩
theorem rule_fcbba564cc12_18 (e : Evidence) (c : Claim) :
    review check_fcbba564cc12_18 e c = .matchesText ↔ applies check_fcbba564cc12_18 e c :=
  matches_iff check_fcbba564cc12_18 e c
example : tests check_fcbba564cc12_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第十五条（节选）　鼓励怀药生产经营者申请使用怀药区域公用品牌。
鼓励事项
-/
def check_5e700f32e097_15 : Rule := ⟨.encourage, "", none, "怀药生产经营者申请使用怀药区域公用品牌"⟩
theorem rule_5e700f32e097_15 (e : Evidence) (c : Claim) :
    review check_5e700f32e097_15 e c = .matchesText ↔ applies check_5e700f32e097_15 e c :=
  matches_iff check_5e700f32e097_15 e c
example : tests check_5e700f32e097_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第七条（节选）　鼓励支持公民、法人和其他组织参与城乡社区治理。
鼓励与支持事项
-/
def check_0adaa575d7d1_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与城乡社区治理"⟩
theorem rule_0adaa575d7d1_7 (e : Evidence) (c : Claim) :
    review check_0adaa575d7d1_7 e c = .matchesText ↔ applies check_0adaa575d7d1_7 e c :=
  matches_iff check_0adaa575d7d1_7 e c
example : tests check_0adaa575d7d1_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十条（节选）　鼓励驻社区单位为社区提供综合服务设施。
鼓励事项
-/
def check_0adaa575d7d1_10 : Rule := ⟨.encourage, "", none, "驻社区单位为社区提供综合服务设施"⟩
theorem rule_0adaa575d7d1_10 (e : Evidence) (c : Claim) :
    review check_0adaa575d7d1_10 e c = .matchesText ↔ applies check_0adaa575d7d1_10 e c :=
  matches_iff check_0adaa575d7d1_10 e c
example : tests check_0adaa575d7d1_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十四条（节选）　鼓励和支持村（居）民委员会、物业管理服务企业、社会组织等开展村（居）民养老、托幼、护理、关爱、家政、休闲、健身、文化、培训、再生资源回收等服务。
鼓励与支持事项
-/
def check_0adaa575d7d1_24 : Rule := ⟨.both, "", none, "村（居）民委员会、物业管理服务企业、社会组织等开展村（居）民养老、托幼、护理、关爱、家政、休闲、健身、文化、培训、再生资源回收等服务"⟩
theorem rule_0adaa575d7d1_24 (e : Evidence) (c : Claim) :
    review check_0adaa575d7d1_24 e c = .matchesText ↔ applies check_0adaa575d7d1_24 e c :=
  matches_iff check_0adaa575d7d1_24 e c
example : tests check_0adaa575d7d1_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第二十条（节选）　鼓励新建、改建、扩建的居住区和国家机关、企事业单位按照相关标准配建充电设施。
鼓励事项
-/
def check_0abe56a7124d_20 : Rule := ⟨.encourage, "", none, "新建、改建、扩建的居住区和国家机关、企事业单位按照相关标准配建充电设施"⟩
theorem rule_0abe56a7124d_20 (e : Evidence) (c : Claim) :
    review check_0abe56a7124d_20 e c = .matchesText ↔ applies check_0abe56a7124d_20 e c :=
  matches_iff check_0abe56a7124d_20 e c
example : tests check_0abe56a7124d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第七条（节选）　鼓励单位和个人以投资、捐赠等方式依法参与大沙河建设和保护活动。
鼓励事项
-/
def check_dbc64dfbe1ad_7 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐赠等方式依法参与大沙河建设和保护活动"⟩
theorem rule_dbc64dfbe1ad_7 (e : Evidence) (c : Claim) :
    review check_dbc64dfbe1ad_7 e c = .matchesText ↔ applies check_dbc64dfbe1ad_7 e c :=
  matches_iff check_dbc64dfbe1ad_7 e c
example : tests check_dbc64dfbe1ad_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第八条（节选）　鼓励、支持单位和个人通过志愿服务方式开展大沙河保护。
鼓励与支持事项
-/
def check_dbc64dfbe1ad_8 : Rule := ⟨.both, "", none, "单位和个人通过志愿服务方式开展大沙河保护"⟩
theorem rule_dbc64dfbe1ad_8 (e : Evidence) (c : Claim) :
    review check_dbc64dfbe1ad_8 e c = .matchesText ↔ applies check_dbc64dfbe1ad_8 e c :=
  matches_iff check_dbc64dfbe1ad_8 e c
example : tests check_dbc64dfbe1ad_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第七条（节选）　鼓励单位和个人以捐赠、资助等方式参与太极拳保护和发展工作。
鼓励事项
-/
def check_39c6edf11b33_7 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、资助等方式参与太极拳保护和发展工作"⟩
theorem rule_39c6edf11b33_7 (e : Evidence) (c : Claim) :
    review check_39c6edf11b33_7 e c = .matchesText ↔ applies check_39c6edf11b33_7 e c :=
  matches_iff check_39c6edf11b33_7 e c
example : tests check_39c6edf11b33_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二十六条（节选）　鼓励单位和个人创作体现太极拳元素的文学、美术、书法、音乐、舞蹈、影视、戏剧等文化艺术作品；
鼓励事项
-/
def check_39c6edf11b33_26 : Rule := ⟨.encourage, "", none, "单位和个人创作体现太极拳元素的文学、美术、书法、音乐、舞蹈、影视、戏剧等文化艺术作品"⟩
theorem rule_39c6edf11b33_26 (e : Evidence) (c : Claim) :
    review check_39c6edf11b33_26 e c = .matchesText ↔ applies check_39c6edf11b33_26 e c :=
  matches_iff check_39c6edf11b33_26 e c
example : tests check_39c6edf11b33_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第八条（节选）　鼓励生活垃圾减量化、资源化、无害化处理等方面新技术、新工艺、新材料、新装备的研发、引进和应用。
鼓励事项
-/
def check_a155eacb85eb_8 : Rule := ⟨.encourage, "", none, "生活垃圾减量化、资源化、无害化处理等方面新技术、新工艺、新材料、新装备的研发、引进和应用"⟩
theorem rule_a155eacb85eb_8 (e : Evidence) (c : Claim) :
    review check_a155eacb85eb_8 e c = .matchesText ↔ applies check_a155eacb85eb_8 e c :=
  matches_iff check_a155eacb85eb_8 e c
example : tests check_a155eacb85eb_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十六条（节选）　鼓励单位和个人购买、使用综合利用产品和可重复使用产品。
鼓励事项
-/
def check_a155eacb85eb_16 : Rule := ⟨.encourage, "", none, "单位和个人购买、使用综合利用产品和可重复使用产品"⟩
theorem rule_a155eacb85eb_16 (e : Evidence) (c : Claim) :
    review check_a155eacb85eb_16 e c = .matchesText ↔ applies check_a155eacb85eb_16 e c :=
  matches_iff check_a155eacb85eb_16 e c
example : tests check_a155eacb85eb_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第三十六条（节选）　鼓励再生资源回收利用企业对生活垃圾中的废塑料、废玻璃、废竹木、废织物等可回收物进行回收利用。
鼓励事项
-/
def check_a155eacb85eb_36 : Rule := ⟨.encourage, "", none, "再生资源回收利用企业对生活垃圾中的废塑料、废玻璃、废竹木、废织物等可回收物进行回收利用"⟩
theorem rule_a155eacb85eb_36 (e : Evidence) (c : Claim) :
    review check_a155eacb85eb_36 e c = .matchesText ↔ applies check_a155eacb85eb_36 e c :=
  matches_iff check_a155eacb85eb_36 e c
example : tests check_a155eacb85eb_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第四十一条（节选）　鼓励社会公益组织、志愿服务组织和志愿者参与生活垃圾分类的宣传、引导、督促和服务等活动。
鼓励事项
-/
def check_a155eacb85eb_41 : Rule := ⟨.encourage, "", none, "社会公益组织、志愿服务组织和志愿者参与生活垃圾分类的宣传、引导、督促和服务等活动"⟩
theorem rule_a155eacb85eb_41 (e : Evidence) (c : Claim) :
    review check_a155eacb85eb_41 e c = .matchesText ↔ applies check_a155eacb85eb_41 e c :=
  matches_iff check_a155eacb85eb_41 e c
example : tests check_a155eacb85eb_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
