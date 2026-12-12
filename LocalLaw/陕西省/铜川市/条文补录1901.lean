import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第十三条（节选）　鼓励将二次供水设施移交供水单位管理，实行与城市公共供水管网一体化、专业化运行维护。
政策表述与事项
-/
def check_08fe3243240e_13 : Rule := ⟨"", [.encourage], .none, "将二次供水设施移交供水单位管理，实行与城市公共供水管网一体化、专业化运行维护"⟩
theorem rule_08fe3243240e_13 (e : Evidence) (cs : List Claim) :
    review check_08fe3243240e_13 e cs = .matchesText ↔ applies check_08fe3243240e_13 e cs :=
  matches_iff check_08fe3243240e_13 e cs
example : tests check_08fe3243240e_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十五条（节选）　鼓励提前淘汰高油耗、高排放的机动车和非道路移动机械，减少化石能源的消耗，推广节能环保型机动车和非道路移动机械的使用。
政策表述与事项
-/
def check_4b13ea9cd0e2_15 : Rule := ⟨"", [.encourage], .none, "提前淘汰高油耗、高排放的机动车和非道路移动机械，减少化石能源的消耗，推广节能环保型机动车和非道路移动机械的使用"⟩
theorem rule_4b13ea9cd0e2_15 (e : Evidence) (cs : List Claim) :
    review check_4b13ea9cd0e2_15 e cs = .matchesText ↔ applies check_4b13ea9cd0e2_15 e cs :=
  matches_iff check_4b13ea9cd0e2_15 e cs
example : tests check_4b13ea9cd0e2_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第二十三条（节选）　鼓励见义勇为行为，依法保障见义勇为人员的合法权益。
政策表述与事项
-/
def check_f20c5e627f87_23 : Rule := ⟨"", [.encourage], .none, "见义勇为行为，依法保障见义勇为人员的合法权益"⟩
theorem rule_f20c5e627f87_23 (e : Evidence) (cs : List Claim) :
    review check_f20c5e627f87_23 e cs = .matchesText ↔ applies check_f20c5e627f87_23 e cs :=
  matches_iff check_f20c5e627f87_23 e cs
example : tests check_f20c5e627f87_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十六条（节选）　鼓励相邻地区统筹生活垃圾处理设施建设，促进生活垃圾处理设施跨行政区域共建共享。
政策表述与事项
-/
def check_b3e9e3a88205_16 : Rule := ⟨"", [.encourage], .none, "相邻地区统筹生活垃圾处理设施建设，促进生活垃圾处理设施跨行政区域共建共享"⟩
theorem rule_b3e9e3a88205_16 (e : Evidence) (cs : List Claim) :
    review check_b3e9e3a88205_16 e cs = .matchesText ↔ applies check_b3e9e3a88205_16 e cs :=
  matches_iff check_b3e9e3a88205_16 e cs
example : tests check_b3e9e3a88205_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十六条（节选）　鼓励消费者自带购物袋，减少使用一次性塑料袋。
政策表述与事项
-/
def check_b3e9e3a88205_26 : Rule := ⟨"", [.encourage], .none, "消费者自带购物袋，减少使用一次性塑料袋"⟩
theorem rule_b3e9e3a88205_26 (e : Evidence) (cs : List Claim) :
    review check_b3e9e3a88205_26 e cs = .matchesText ↔ applies check_b3e9e3a88205_26 e cs :=
  matches_iff check_b3e9e3a88205_26 e cs
example : tests check_b3e9e3a88205_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十九条（节选）　鼓励社会公益组织开展生活垃圾分类宣传动员活动，共同推动生活垃圾分类工作。
政策表述与事项
-/
def check_b3e9e3a88205_29 : Rule := ⟨"", [.encourage], .none, "社会公益组织开展生活垃圾分类宣传动员活动，共同推动生活垃圾分类工作"⟩
theorem rule_b3e9e3a88205_29 (e : Evidence) (cs : List Claim) :
    review check_b3e9e3a88205_29 e cs = .matchesText ↔ applies check_b3e9e3a88205_29 e cs :=
  matches_iff check_b3e9e3a88205_29 e cs
example : tests check_b3e9e3a88205_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第三十条（节选）　鼓励通过积分兑换等多种方式，促进单位和个人形成生活垃圾分类投放的良好行为习惯。
政策表述与方式
-/
def check_b3e9e3a88205_30 : Rule := ⟨"", [.encourage], .method "通过积分兑换等多种方式", "促进单位和个人形成生活垃圾分类投放的良好行为习惯"⟩
theorem rule_b3e9e3a88205_30 (e : Evidence) (cs : List Claim) :
    review check_b3e9e3a88205_30 e cs = .matchesText ↔ applies check_b3e9e3a88205_30 e cs :=
  matches_iff check_b3e9e3a88205_30 e cs
example : tests check_b3e9e3a88205_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第四十三条（节选）　鼓励生产者、销售者通过自主回收、联合回收或者委托回收等模式，提高废弃产品和包装物的再利用率。
政策表述与事项
-/
def check_b3e9e3a88205_43 : Rule := ⟨"", [.encourage], .none, "生产者、销售者通过自主回收、联合回收或者委托回收等模式，提高废弃产品和包装物的再利用率"⟩
theorem rule_b3e9e3a88205_43 (e : Evidence) (cs : List Claim) :
    review check_b3e9e3a88205_43 e cs = .matchesText ↔ applies check_b3e9e3a88205_43 e cs :=
  matches_iff check_b3e9e3a88205_43 e cs
example : tests check_b3e9e3a88205_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第十二条（节选）　鼓励和支持各类学校、科研机构、协会、学会和个人等开展耀州窑陶瓷相关的历史、艺术、科技等研究和创新实践，挖掘整理耀州窑陶瓷古籍文献、古窑图谱、传统配方、烧制技艺，编撰、出版耀州窑陶瓷专著、刊物、论文、视听作品等研究成果。
政策表述与事项
-/
def check_5f837c21fe33_12 : Rule := ⟨"", [.encourage, .support], .none, "各类学校、科研机构、协会、学会和个人等开展耀州窑陶瓷相关的历史、艺术、科技等研究和创新实践，挖掘整理耀州窑陶瓷古籍文献、古窑图谱、传统配方、烧制技艺，编撰、出版耀州窑陶瓷专著、刊物、论文、视听作品等研究成果"⟩
theorem rule_5f837c21fe33_12 (e : Evidence) (cs : List Claim) :
    review check_5f837c21fe33_12 e cs = .matchesText ↔ applies check_5f837c21fe33_12 e cs :=
  matches_iff check_5f837c21fe33_12 e cs
example : tests check_5f837c21fe33_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第九条（节选）　鼓励企业事业单位和其他组织、个人，以捐赠、志愿服务等方式参与照金革命旧址保护工作。
政策表述与事项
-/
def check_0b59817a509b_9 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他组织、个人，以捐赠、志愿服务等方式参与照金革命旧址保护工作"⟩
theorem rule_0b59817a509b_9 (e : Evidence) (cs : List Claim) :
    review check_0b59817a509b_9 e cs = .matchesText ↔ applies check_0b59817a509b_9 e cs :=
  matches_iff check_0b59817a509b_9 e cs
example : tests check_0b59817a509b_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第十一条（节选）　鼓励和支持社会组织、志愿者开展饮用水水源地保护的相关工作，提高公众参与饮用水水源地保护的意识和能力。
政策表述与事项
-/
def check_7cbd50ff406f_11 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、志愿者开展饮用水水源地保护的相关工作，提高公众参与饮用水水源地保护的意识和能力"⟩
theorem rule_7cbd50ff406f_11 (e : Evidence) (cs : List Claim) :
    review check_7cbd50ff406f_11 e cs = .matchesText ↔ applies check_7cbd50ff406f_11 e cs :=
  matches_iff check_7cbd50ff406f_11 e cs
example : tests check_7cbd50ff406f_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第十九条（节选）　鼓励支持社会组织和个人设立魏长城文化展览馆，开发魏长城历史文化讲解、数字展示等内容，宣传展示魏长城文化。
政策表述与事项
-/
def check_81a53972a5c9_19 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人设立魏长城文化展览馆，开发魏长城历史文化讲解、数字展示等内容，宣传展示魏长城文化"⟩
theorem rule_81a53972a5c9_19 (e : Evidence) (cs : List Claim) :
    review check_81a53972a5c9_19 e cs = .matchesText ↔ applies check_81a53972a5c9_19 e cs :=
  matches_iff check_81a53972a5c9_19 e cs
example : tests check_81a53972a5c9_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第二十一条（节选）　鼓励开发与魏长城文化相关的文创产品、旅游线路，推动魏长城保护与旅游业融合发展。
政策表述与事项
-/
def check_81a53972a5c9_21 : Rule := ⟨"", [.encourage], .none, "开发与魏长城文化相关的文创产品、旅游线路，推动魏长城保护与旅游业融合发展"⟩
theorem rule_81a53972a5c9_21 (e : Evidence) (cs : List Claim) :
    review check_81a53972a5c9_21 e cs = .matchesText ↔ applies check_81a53972a5c9_21 e cs :=
  matches_iff check_81a53972a5c9_21 e cs
example : tests check_81a53972a5c9_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
