import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第九条（节选）　鼓励单位和个人参与环境卫生志愿服务、捐赠等公益活动。
鼓励事项
-/
def check_58291c31fa99_9 : Rule := ⟨.encourage, "", none, "单位和个人参与环境卫生志愿服务、捐赠等公益活动"⟩
theorem rule_58291c31fa99_9 (e : Evidence) (c : Claim) :
    review check_58291c31fa99_9 e c = .matchesText ↔ applies check_58291c31fa99_9 e c :=
  matches_iff check_58291c31fa99_9 e c
example : tests check_58291c31fa99_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第二十八条（节选）　鼓励住宅小区配套建设电动车车棚以及充电设施。
鼓励事项
-/
def check_e047652abb26_28 : Rule := ⟨.encourage, "", none, "住宅小区配套建设电动车车棚以及充电设施"⟩
theorem rule_e047652abb26_28 (e : Evidence) (c : Claim) :
    review check_e047652abb26_28 e c = .matchesText ↔ applies check_e047652abb26_28 e c :=
  matches_iff check_e047652abb26_28 e c
example : tests check_e047652abb26_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第十二条（节选）　鼓励单位和个人参与无定河流域水环境保护活动。
鼓励事项
-/
def check_4454751c6179_12 : Rule := ⟨.encourage, "", none, "单位和个人参与无定河流域水环境保护活动"⟩
theorem rule_4454751c6179_12 (e : Evidence) (c : Claim) :
    review check_4454751c6179_12 e c = .matchesText ↔ applies check_4454751c6179_12 e c :=
  matches_iff check_4454751c6179_12 e c
example : tests check_4454751c6179_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第十四条（节选）　鼓励有条件的老旧小区和单位安装机械式立体停车设施。
鼓励事项
-/
def check_1e93dbdc540a_14 : Rule := ⟨.encourage, "", some "有条件的", "老旧小区和单位安装机械式立体停车设施"⟩
theorem rule_1e93dbdc540a_14 (e : Evidence) (c : Claim) :
    review check_1e93dbdc540a_14 e c = .matchesText ↔ applies check_1e93dbdc540a_14 e c :=
  matches_iff check_1e93dbdc540a_14 e c
example : tests check_1e93dbdc540a_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第十六条（节选）　鼓励社会资本投资建设、运营停车场。
鼓励事项
-/
def check_1e93dbdc540a_16 : Rule := ⟨.encourage, "", none, "社会资本投资建设、运营停车场"⟩
theorem rule_1e93dbdc540a_16 (e : Evidence) (c : Claim) :
    review check_1e93dbdc540a_16 e c = .matchesText ↔ applies check_1e93dbdc540a_16 e c :=
  matches_iff check_1e93dbdc540a_16 e c
example : tests check_1e93dbdc540a_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第二十六条（节选）　鼓励实行市场调节价的停车场对公众适当减收、免收停车费。
鼓励事项
-/
def check_1e93dbdc540a_26 : Rule := ⟨.encourage, "", none, "实行市场调节价的停车场对公众适当减收、免收停车费"⟩
theorem rule_1e93dbdc540a_26 (e : Evidence) (c : Claim) :
    review check_1e93dbdc540a_26 e c = .matchesText ↔ applies check_1e93dbdc540a_26 e c :=
  matches_iff check_1e93dbdc540a_26 e c
example : tests check_1e93dbdc540a_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第二十八条（节选）　鼓励商业设施、写字楼、旅游景区、体育场馆等单位的停车场在空闲时段向社会开放。
鼓励事项
-/
def check_1e93dbdc540a_28 : Rule := ⟨.encourage, "", none, "商业设施、写字楼、旅游景区、体育场馆等单位的停车场在空闲时段向社会开放"⟩
theorem rule_1e93dbdc540a_28 (e : Evidence) (c : Claim) :
    review check_1e93dbdc540a_28 e c = .matchesText ↔ applies check_1e93dbdc540a_28 e c :=
  matches_iff check_1e93dbdc540a_28 e c
example : tests check_1e93dbdc540a_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十八条（节选）　鼓励重点单位通过购买保险等方式减少气象灾害造成的损失。
鼓励事项
-/
def check_bfac67d6177d_18 : Rule := ⟨.encourage, "", none, "重点单位通过购买保险等方式减少气象灾害造成的损失"⟩
theorem rule_bfac67d6177d_18 (e : Evidence) (c : Claim) :
    review check_bfac67d6177d_18 e c = .matchesText ↔ applies check_bfac67d6177d_18 e c :=
  matches_iff check_bfac67d6177d_18 e c
example : tests check_bfac67d6177d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第二十条（节选）　鼓励采取以旧换新、折价回购等方式回收废旧家电产品、家装消费品等。
鼓励事项
-/
def check_470d261d03ac_20 : Rule := ⟨.encourage, "", none, "采取以旧换新、折价回购等方式回收废旧家电产品、家装消费品等"⟩
theorem rule_470d261d03ac_20 (e : Evidence) (c : Claim) :
    review check_470d261d03ac_20 e c = .matchesText ↔ applies check_470d261d03ac_20 e c :=
  matches_iff check_470d261d03ac_20 e c
example : tests check_470d261d03ac_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第九条（节选）　鼓励公民、法人和其他组织以志愿服务、捐赠等多种形式参与红碱淖保护区保护工作。
鼓励事项
-/
def check_78dccac06942_9 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以志愿服务、捐赠等多种形式参与红碱淖保护区保护工作"⟩
theorem rule_78dccac06942_9 (e : Evidence) (c : Claim) :
    review check_78dccac06942_9 e c = .matchesText ↔ applies check_78dccac06942_9 e c :=
  matches_iff check_78dccac06942_9 e c
example : tests check_78dccac06942_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十八条（节选）　鼓励优先使用非常规水建设人工湿地和湖泊等。
鼓励事项
-/
def check_749cf656eb43_38 : Rule := ⟨.encourage, "", none, "优先使用非常规水建设人工湿地和湖泊等"⟩
theorem rule_749cf656eb43_38 (e : Evidence) (c : Claim) :
    review check_749cf656eb43_38 e c = .matchesText ↔ applies check_749cf656eb43_38 e c :=
  matches_iff check_749cf656eb43_38 e c
example : tests check_749cf656eb43_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第十三条（节选）　鼓励利用传统村落、历史建筑、文化公园等设立陕北民歌传承、展示、展演场所。
鼓励事项
-/
def check_ec45eede29ec_13 : Rule := ⟨.encourage, "", none, "利用传统村落、历史建筑、文化公园等设立陕北民歌传承、展示、展演场所"⟩
theorem rule_ec45eede29ec_13 (e : Evidence) (c : Claim) :
    review check_ec45eede29ec_13 e c = .matchesText ↔ applies check_ec45eede29ec_13 e c :=
  matches_iff check_ec45eede29ec_13 e c
example : tests check_ec45eede29ec_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十一条（节选）　鼓励利用公共场所、公益广告设施和公共交通工具等载体开展陕北民歌公益性宣传。
鼓励事项
-/
def check_ec45eede29ec_21 : Rule := ⟨.encourage, "", none, "利用公共场所、公益广告设施和公共交通工具等载体开展陕北民歌公益性宣传"⟩
theorem rule_ec45eede29ec_21 (e : Evidence) (c : Claim) :
    review check_ec45eede29ec_21 e c = .matchesText ↔ applies check_ec45eede29ec_21 e c :=
  matches_iff check_ec45eede29ec_21 e c
example : tests check_ec45eede29ec_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
