import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第六条（节选）　鼓励研发、采用和推广供水与节约用水的先进技术，降低水的消耗量，提高水的重复利用率。
政策表述与事项
-/
def check_1483ca679844_6 : Rule := ⟨"", [.encourage], .none, "研发、采用和推广供水与节约用水的先进技术，降低水的消耗量，提高水的重复利用率"⟩
theorem rule_1483ca679844_6 (e : Evidence) (cs : List Claim) :
    review check_1483ca679844_6 e cs = .matchesText ↔ applies check_1483ca679844_6 e cs :=
  matches_iff check_1483ca679844_6 e cs
example : tests check_1483ca679844_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第三十条（节选）　鼓励机关、企业事业单位以及沿街商店、宾馆酒店、银行等的内部厕所向社会免费开放，并设置相应指示标识。
政策表述与事项
-/
def check_e05c9160648f_30 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位以及沿街商店、宾馆酒店、银行等的内部厕所向社会免费开放，并设置相应指示标识"⟩
theorem rule_e05c9160648f_30 (e : Evidence) (cs : List Claim) :
    review check_e05c9160648f_30 e cs = .matchesText ↔ applies check_e05c9160648f_30 e cs :=
  matches_iff check_e05c9160648f_30 e cs
example : tests check_e05c9160648f_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第十九条（节选）　鼓励境内外投资者开发旅游资源，建设旅游配套设施。
政策表述与事项
-/
def check_80080adb45c9_19 : Rule := ⟨"", [.encourage], .none, "境内外投资者开发旅游资源，建设旅游配套设施"⟩
theorem rule_80080adb45c9_19 (e : Evidence) (cs : List Claim) :
    review check_80080adb45c9_19 e cs = .matchesText ↔ applies check_80080adb45c9_19 e cs :=
  matches_iff check_80080adb45c9_19 e cs
example : tests check_80080adb45c9_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第十八条（节选）　鼓励各级河长利用广东智慧河长网上平台，采取调查走访、联合巡河、智能巡河等方式开展巡河工作，并听取河湖沿岸居民意见。
政策表述与事项
-/
def check_41ed45dc8920_18 : Rule := ⟨"", [.encourage], .none, "各级河长利用广东智慧河长网上平台，采取调查走访、联合巡河、智能巡河等方式开展巡河工作，并听取河湖沿岸居民意见"⟩
theorem rule_41ed45dc8920_18 (e : Evidence) (cs : List Claim) :
    review check_41ed45dc8920_18 e cs = .matchesText ↔ applies check_41ed45dc8920_18 e cs :=
  matches_iff check_41ed45dc8920_18 e cs
example : tests check_41ed45dc8920_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十九条（节选）　鼓励和支持在有效保护的基础上，合理利用潮剧资源开发具有地方特色和市场潜力的文化产品和文化服务。
政策表述与事项
-/
def check_9eb90714e863_19 : Rule := ⟨"", [.encourage, .support], .none, "在有效保护的基础上，合理利用潮剧资源开发具有地方特色和市场潜力的文化产品和文化服务"⟩
theorem rule_9eb90714e863_19 (e : Evidence) (cs : List Claim) :
    review check_9eb90714e863_19 e cs = .matchesText ↔ applies check_9eb90714e863_19 e cs :=
  matches_iff check_9eb90714e863_19 e cs
example : tests check_9eb90714e863_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第十三条（节选）　支持潮汕菜特色品牌经营者参与联合办学，合作建设潮汕菜产学研基地，开展职业技能提升和学徒制培训。
政策表述与事项
-/
def check_ec445cf7a004_13 : Rule := ⟨"", [.support], .none, "潮汕菜特色品牌经营者参与联合办学，合作建设潮汕菜产学研基地，开展职业技能提升和学徒制培训"⟩
theorem rule_ec445cf7a004_13 (e : Evidence) (cs : List Claim) :
    review check_ec445cf7a004_13 e cs = .matchesText ↔ applies check_ec445cf7a004_13 e cs :=
  matches_iff check_ec445cf7a004_13 e cs
example : tests check_ec445cf7a004_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
