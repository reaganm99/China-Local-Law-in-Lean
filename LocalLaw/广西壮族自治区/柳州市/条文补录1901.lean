import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三十八条（节选）　鼓励、支持对传统村落内的历史文化资源进行合理发展利用，在传统村落设立摄影绘画、文学创作、乡村体验游、农业生态游、文化创意产业等基地。
政策表述与事项
-/
def check_26db3c0682d0_38 : Rule := ⟨"", [.encourage, .support], .none, "对传统村落内的历史文化资源进行合理发展利用，在传统村落设立摄影绘画、文学创作、乡村体验游、农业生态游、文化创意产业等基地"⟩
theorem rule_26db3c0682d0_38 (e : Evidence) (cs : List Claim) :
    review check_26db3c0682d0_38 e cs = .matchesText ↔ applies check_26db3c0682d0_38 e cs :=
  matches_iff check_26db3c0682d0_38 e cs
example : tests check_26db3c0682d0_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第七条（节选）　鼓励农贸市场开办者、场内经营者依法利用大数据、物联网、云计算、人工智能等现代信息技术，实现交易溯源、计量监管、价格监测、智能支付等智慧经营和管理。
政策表述与事项
-/
def check_6182c57cd7c0_7 : Rule := ⟨"", [.encourage], .none, "农贸市场开办者、场内经营者依法利用大数据、物联网、云计算、人工智能等现代信息技术，实现交易溯源、计量监管、价格监测、智能支付等智慧经营和管理"⟩
theorem rule_6182c57cd7c0_7 (e : Evidence) (cs : List Claim) :
    review check_6182c57cd7c0_7 e cs = .matchesText ↔ applies check_6182c57cd7c0_7 e cs :=
  matches_iff check_6182c57cd7c0_7 e cs
example : tests check_6182c57cd7c0_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第八条（节选）　鼓励支持农贸市场开办者和场内经营者依法成立行业协会，建立行业公约，推进行业自律，促进行业规范发展。
政策表述与事项
-/
def check_6182c57cd7c0_8 : Rule := ⟨"", [.encourage, .support], .none, "农贸市场开办者和场内经营者依法成立行业协会，建立行业公约，推进行业自律，促进行业规范发展"⟩
theorem rule_6182c57cd7c0_8 (e : Evidence) (cs : List Claim) :
    review check_6182c57cd7c0_8 e cs = .matchesText ↔ applies check_6182c57cd7c0_8 e cs :=
  matches_iff check_6182c57cd7c0_8 e cs
example : tests check_6182c57cd7c0_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第四十九条（节选）　鼓励和支持发展以柳州历史文化为载体的体验式旅游、研学旅行、休闲旅游等精品线路，推动历史文化传承与旅游产业融合发展。
政策表述与事项
-/
def check_9134ee6f3886_49 : Rule := ⟨"", [.encourage, .support], .none, "发展以柳州历史文化为载体的体验式旅游、研学旅行、休闲旅游等精品线路，推动历史文化传承与旅游产业融合发展"⟩
theorem rule_9134ee6f3886_49 (e : Evidence) (cs : List Claim) :
    review check_9134ee6f3886_49 e cs = .matchesText ↔ applies check_9134ee6f3886_49 e cs :=
  matches_iff check_9134ee6f3886_49 e cs
example : tests check_9134ee6f3886_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第十三条（节选）　鼓励和支持对符合建筑规范和安全要求的国家机关、企事业单位办公楼、居民住宅楼等建筑物、构筑物以及其他场所，实施立体绿化。
政策表述与事项
-/
def check_ee089d6b8452_13 : Rule := ⟨"", [.encourage, .support], .none, "对符合建筑规范和安全要求的国家机关、企事业单位办公楼、居民住宅楼等建筑物、构筑物以及其他场所，实施立体绿化"⟩
theorem rule_ee089d6b8452_13 (e : Evidence) (cs : List Claim) :
    review check_ee089d6b8452_13 e cs = .matchesText ↔ applies check_ee089d6b8452_13 e cs :=
  matches_iff check_ee089d6b8452_13 e cs
example : tests check_ee089d6b8452_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第十一条（节选）　鼓励市、县（区）人民政府在不破坏天然水域生态环境和渔业资源的前提下，建设必要的垂钓设施，组织开展垂钓赛事活动，推动垂钓活动与文化、体育、旅游等其他产业融合发展。
政策表述与事项
-/
def check_c07b507d3d43_11 : Rule := ⟨"", [.encourage], .none, "市、县（区）人民政府在不破坏天然水域生态环境和渔业资源的前提下，建设必要的垂钓设施，组织开展垂钓赛事活动，推动垂钓活动与文化、体育、旅游等其他产业融合发展"⟩
theorem rule_c07b507d3d43_11 (e : Evidence) (cs : List Claim) :
    review check_c07b507d3d43_11 e cs = .matchesText ↔ applies check_c07b507d3d43_11 e cs :=
  matches_iff check_c07b507d3d43_11 e cs
example : tests check_c07b507d3d43_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第二十八条（节选）　鼓励高等院校、职业院校与充电基础设施相关企业进行校企合作，开展人才供需预测、教育教学指导、创业创新孵化、产学研用融合等服务。
政策表述与事项
-/
def check_3d6189a46710_28 : Rule := ⟨"", [.encourage], .none, "高等院校、职业院校与充电基础设施相关企业进行校企合作，开展人才供需预测、教育教学指导、创业创新孵化、产学研用融合等服务"⟩
theorem rule_3d6189a46710_28 (e : Evidence) (cs : List Claim) :
    review check_3d6189a46710_28 e cs = .matchesText ↔ applies check_3d6189a46710_28 e cs :=
  matches_iff check_3d6189a46710_28 e cs
example : tests check_3d6189a46710_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第三十一条（节选）　鼓励充电服务企业依法接受委托，提供住宅小区充电基础设施统一建设、运营、管理等服务，或者为个人提供自用充电基础设施安装与维护管理一体化服务。
政策表述与事项
-/
def check_3d6189a46710_31 : Rule := ⟨"", [.encourage], .none, "充电服务企业依法接受委托，提供住宅小区充电基础设施统一建设、运营、管理等服务，或者为个人提供自用充电基础设施安装与维护管理一体化服务"⟩
theorem rule_3d6189a46710_31 (e : Evidence) (cs : List Claim) :
    review check_3d6189a46710_31 e cs = .matchesText ↔ applies check_3d6189a46710_31 e cs :=
  matches_iff check_3d6189a46710_31 e cs
example : tests check_3d6189a46710_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第五条（节选）　鼓励和支持社会力量捐助村寨消防公益事业，以多种形式依法参与对孤儿、事实无人抚养儿童、留守儿童、独居老人、重度残疾人、智力残疾人和精神残疾人等人员的帮扶、宣传教育、火灾逃生自救演练等村寨消防安全辅助工作。
政策表述与事项
-/
def check_adef084d0f67_5 : Rule := ⟨"", [.encourage, .support], .none, "社会力量捐助村寨消防公益事业，以多种形式依法参与对孤儿、事实无人抚养儿童、留守儿童、独居老人、重度残疾人、智力残疾人和精神残疾人等人员的帮扶、宣传教育、火灾逃生自救演练等村寨消防安全辅助工作"⟩
theorem rule_adef084d0f67_5 (e : Evidence) (cs : List Claim) :
    review check_adef084d0f67_5 e cs = .matchesText ↔ applies check_adef084d0f67_5 e cs :=
  matches_iff check_adef084d0f67_5 e cs
example : tests check_adef084d0f67_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第十八条（节选）　鼓励柳州螺蛳粉生产经营主体进行产品研发，创新品种口味，加大预制菜研发力度，创制螺蛳鸭脚煲、螺蛳饭、螺蛳酱等衍生产品，延长产业链。
政策表述与事项
-/
def check_5515cb2c5de3_18 : Rule := ⟨"", [.encourage], .none, "柳州螺蛳粉生产经营主体进行产品研发，创新品种口味，加大预制菜研发力度，创制螺蛳鸭脚煲、螺蛳饭、螺蛳酱等衍生产品，延长产业链"⟩
theorem rule_5515cb2c5de3_18 (e : Evidence) (cs : List Claim) :
    review check_5515cb2c5de3_18 e cs = .matchesText ↔ applies check_5515cb2c5de3_18 e cs :=
  matches_iff check_5515cb2c5de3_18 e cs
example : tests check_5515cb2c5de3_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十一条（节选）　鼓励柳州螺蛳粉生产经营主体利用国际市场、国际资源，在境外设立零售网点，构建分销网络。
政策表述与事项
-/
def check_5515cb2c5de3_21 : Rule := ⟨"", [.encourage], .none, "柳州螺蛳粉生产经营主体利用国际市场、国际资源，在境外设立零售网点，构建分销网络"⟩
theorem rule_5515cb2c5de3_21 (e : Evidence) (cs : List Claim) :
    review check_5515cb2c5de3_21 e cs = .matchesText ↔ applies check_5515cb2c5de3_21 e cs :=
  matches_iff check_5515cb2c5de3_21 e cs
example : tests check_5515cb2c5de3_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十三条（节选）　鼓励和支持预包装柳州螺蛳粉生产企业开办餐饮门店，引入智能技术，打造集餐饮美食体验、文化展示、产品推广于一体的柳州螺蛳粉品牌专卖店。
政策表述与事项
-/
def check_5515cb2c5de3_23 : Rule := ⟨"", [.encourage, .support], .none, "预包装柳州螺蛳粉生产企业开办餐饮门店，引入智能技术，打造集餐饮美食体验、文化展示、产品推广于一体的柳州螺蛳粉品牌专卖店"⟩
theorem rule_5515cb2c5de3_23 (e : Evidence) (cs : List Claim) :
    review check_5515cb2c5de3_23 e cs = .matchesText ↔ applies check_5515cb2c5de3_23 e cs :=
  matches_iff check_5515cb2c5de3_23 e cs
example : tests check_5515cb2c5de3_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十四条（节选）　鼓励有条件的柳州螺蛳粉生产企业对其下属直营店、加盟店统一采购配送原材料，或者对其他餐饮门店提供统一原材料配送；
政策表述与资格
-/
def check_5515cb2c5de3_24 : Rule := ⟨"", [.encourage], .qualification "有条件的", "柳州螺蛳粉生产企业对其下属直营店、加盟店统一采购配送原材料，或者对其他餐饮门店提供统一原材料配送"⟩
theorem rule_5515cb2c5de3_24 (e : Evidence) (cs : List Claim) :
    review check_5515cb2c5de3_24 e cs = .matchesText ↔ applies check_5515cb2c5de3_24 e cs :=
  matches_iff check_5515cb2c5de3_24 e cs
example : tests check_5515cb2c5de3_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第三十四条（节选）　鼓励和引导行业社会组织开展柳州螺蛳粉餐饮门店评比工作，打造使用本地优质原材料，保持本地传统风味特色的餐饮示范门店、品牌门店。
政策表述与事项
-/
def check_5515cb2c5de3_34 : Rule := ⟨"", [.encourage, .guide], .none, "行业社会组织开展柳州螺蛳粉餐饮门店评比工作，打造使用本地优质原材料，保持本地传统风味特色的餐饮示范门店、品牌门店"⟩
theorem rule_5515cb2c5de3_34 (e : Evidence) (cs : List Claim) :
    review check_5515cb2c5de3_34 e cs = .matchesText ↔ applies check_5515cb2c5de3_34 e cs :=
  matches_iff check_5515cb2c5de3_34 e cs
example : tests check_5515cb2c5de3_34 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第三十八条（节选）　鼓励和引导银行、保险等金融机构开发和创新适合柳州螺蛳粉产业发展的金融产品和服务。
政策表述与事项
-/
def check_5515cb2c5de3_38 : Rule := ⟨"", [.encourage, .guide], .none, "银行、保险等金融机构开发和创新适合柳州螺蛳粉产业发展的金融产品和服务"⟩
theorem rule_5515cb2c5de3_38 (e : Evidence) (cs : List Claim) :
    review check_5515cb2c5de3_38 e cs = .matchesText ↔ applies check_5515cb2c5de3_38 e cs :=
  matches_iff check_5515cb2c5de3_38 e cs
example : tests check_5515cb2c5de3_38 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十三条（节选）　鼓励柳州螺蛳粉餐饮企业开展品牌连锁经营，在国内外以餐饮连锁店、加盟店等形式开店经营。
政策表述与事项
-/
def check_5515cb2c5de3_43 : Rule := ⟨"", [.encourage], .none, "柳州螺蛳粉餐饮企业开展品牌连锁经营，在国内外以餐饮连锁店、加盟店等形式开店经营"⟩
theorem rule_5515cb2c5de3_43 (e : Evidence) (cs : List Claim) :
    review check_5515cb2c5de3_43 e cs = .matchesText ↔ applies check_5515cb2c5de3_43 e cs :=
  matches_iff check_5515cb2c5de3_43 e cs
example : tests check_5515cb2c5de3_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十四条（节选）　支持柳州螺蛳粉产业园区、特色小镇、特色街区等产业集聚区建设，壮大柳州螺蛳粉产业集群。
政策表述与事项
-/
def check_5515cb2c5de3_44 : Rule := ⟨"", [.support], .none, "柳州螺蛳粉产业园区、特色小镇、特色街区等产业集聚区建设，壮大柳州螺蛳粉产业集群"⟩
theorem rule_5515cb2c5de3_44 (e : Evidence) (cs : List Claim) :
    review check_5515cb2c5de3_44 e cs = .matchesText ↔ applies check_5515cb2c5de3_44 e cs :=
  matches_iff check_5515cb2c5de3_44 e cs
example : tests check_5515cb2c5de3_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第九条（节选）　市人民政府支持以产业园区为基础建设市域产教联合体，在重点行业和领域打造行业产教融合共同体，推进实体化运行，发挥其在专业规划、人才培养、技术创新、产业升级、社会服务等方面的作用。
政策表述与事项
-/
def check_e7f245f3fbe7_9 : Rule := ⟨"市人民政府", [.support], .none, "以产业园区为基础建设市域产教联合体，在重点行业和领域打造行业产教融合共同体，推进实体化运行，发挥其在专业规划、人才培养、技术创新、产业升级、社会服务等方面的作用"⟩
theorem rule_e7f245f3fbe7_9 (e : Evidence) (cs : List Claim) :
    review check_e7f245f3fbe7_9 e cs = .matchesText ↔ applies check_e7f245f3fbe7_9 e cs :=
  matches_iff check_e7f245f3fbe7_9 e cs
example : tests check_e7f245f3fbe7_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第十七条（节选）　鼓励职业学校和企业共同完善专业人才双向交流聘任制度，畅通企业人才到学校任教和学校教师到企业任职的渠道。
政策表述与事项
-/
def check_e7f245f3fbe7_17 : Rule := ⟨"", [.encourage], .none, "职业学校和企业共同完善专业人才双向交流聘任制度，畅通企业人才到学校任教和学校教师到企业任职的渠道"⟩
theorem rule_e7f245f3fbe7_17 (e : Evidence) (cs : List Claim) :
    review check_e7f245f3fbe7_17 e cs = .matchesText ↔ applies check_e7f245f3fbe7_17 e cs :=
  matches_iff check_e7f245f3fbe7_17 e cs
example : tests check_e7f245f3fbe7_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
