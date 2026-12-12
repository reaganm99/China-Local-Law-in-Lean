import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第十七条（节选）　鼓励发展装配式建筑，推广钢结构装配式住宅，推行工厂化预制、装配化施工、信息化管理的新型建造模式；
政策表述与事项
-/
def check_0896c1ab7523_17 : Rule := ⟨"", [.encourage], .none, "发展装配式建筑，推广钢结构装配式住宅，推行工厂化预制、装配化施工、信息化管理的新型建造模式"⟩
theorem rule_0896c1ab7523_17 (e : Evidence) (cs : List Claim) :
    review check_0896c1ab7523_17 e cs = .matchesText ↔ applies check_0896c1ab7523_17 e cs :=
  matches_iff check_0896c1ab7523_17 e cs
example : tests check_0896c1ab7523_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第九条（节选）　鼓励居民住宅区采用互联网、物联网等信息化、智能化技术，提升居民住宅区消防安全管理水平。
政策表述与事项
-/
def check_f236c8fc8fb0_9 : Rule := ⟨"", [.encourage], .none, "居民住宅区采用互联网、物联网等信息化、智能化技术，提升居民住宅区消防安全管理水平"⟩
theorem rule_f236c8fc8fb0_9 (e : Evidence) (cs : List Claim) :
    review check_f236c8fc8fb0_9 e cs = .matchesText ↔ applies check_f236c8fc8fb0_9 e cs :=
  matches_iff check_f236c8fc8fb0_9 e cs
example : tests check_f236c8fc8fb0_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第十一条（节选）　鼓励公共停车场和专用停车场按照国家和省电动汽车充电基础设施建设标准施划电动汽车停车泊位，配建电动汽车充电设施。
政策表述与事项
-/
def check_91f42dcfaf89_11 : Rule := ⟨"", [.encourage], .none, "公共停车场和专用停车场按照国家和省电动汽车充电基础设施建设标准施划电动汽车停车泊位，配建电动汽车充电设施"⟩
theorem rule_91f42dcfaf89_11 (e : Evidence) (cs : List Claim) :
    review check_91f42dcfaf89_11 e cs = .matchesText ↔ applies check_91f42dcfaf89_11 e cs :=
  matches_iff check_91f42dcfaf89_11 e cs
example : tests check_91f42dcfaf89_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第九条（节选）　鼓励电梯生产、使用和维护保养等单位投保电梯安全责任保险，提高事故赔付能力。
政策表述与事项
-/
def check_06d3b005f081_9 : Rule := ⟨"", [.encourage], .none, "电梯生产、使用和维护保养等单位投保电梯安全责任保险，提高事故赔付能力"⟩
theorem rule_06d3b005f081_9 (e : Evidence) (cs : List Claim) :
    review check_06d3b005f081_9 e cs = .matchesText ↔ applies check_06d3b005f081_9 e cs :=
  matches_iff check_06d3b005f081_9 e cs
example : tests check_06d3b005f081_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第二十二条（节选）　鼓励在妥善保护的前提下，以建设专题博物馆、文化创意产业园、主题文化广场或者遗址公园等形式，开展工业遗产的集中展示和合理利用。
政策表述与事项
-/
def check_4e761cd0c6ec_22 : Rule := ⟨"", [.encourage], .none, "在妥善保护的前提下，以建设专题博物馆、文化创意产业园、主题文化广场或者遗址公园等形式，开展工业遗产的集中展示和合理利用"⟩
theorem rule_4e761cd0c6ec_22 (e : Evidence) (cs : List Claim) :
    review check_4e761cd0c6ec_22 e cs = .matchesText ↔ applies check_4e761cd0c6ec_22 e cs :=
  matches_iff check_4e761cd0c6ec_22 e cs
example : tests check_4e761cd0c6ec_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第二十七条（节选）　鼓励和支持高等院校、科研机构和专家学者开展对遗址的科学研究和价值阐释，深入挖掘遗址的文化内涵和时代价值。
政策表述与事项
-/
def check_66cb47dcb11d_27 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构和专家学者开展对遗址的科学研究和价值阐释，深入挖掘遗址的文化内涵和时代价值"⟩
theorem rule_66cb47dcb11d_27 (e : Evidence) (cs : List Claim) :
    review check_66cb47dcb11d_27 e cs = .matchesText ↔ applies check_66cb47dcb11d_27 e cs :=
  matches_iff check_66cb47dcb11d_27 e cs
example : tests check_66cb47dcb11d_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第二十八条（节选）　鼓励和支持中小学校利用遗址开展主题教育、科学实践、研学等教育教学活动，发挥遗址的公共文化服务功能和社会教育功能。
政策表述与事项
-/
def check_66cb47dcb11d_28 : Rule := ⟨"", [.encourage, .support], .none, "中小学校利用遗址开展主题教育、科学实践、研学等教育教学活动，发挥遗址的公共文化服务功能和社会教育功能"⟩
theorem rule_66cb47dcb11d_28 (e : Evidence) (cs : List Claim) :
    review check_66cb47dcb11d_28 e cs = .matchesText ↔ applies check_66cb47dcb11d_28 e cs :=
  matches_iff check_66cb47dcb11d_28 e cs
example : tests check_66cb47dcb11d_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第二十九条（节选）　鼓励利用遗址及其出土文物和相关研究成果，开发特色文创产品，提供多样化多层次的文化服务，传承优秀历史文化遗产。
政策表述与事项
-/
def check_66cb47dcb11d_29 : Rule := ⟨"", [.encourage], .none, "利用遗址及其出土文物和相关研究成果，开发特色文创产品，提供多样化多层次的文化服务，传承优秀历史文化遗产"⟩
theorem rule_66cb47dcb11d_29 (e : Evidence) (cs : List Claim) :
    review check_66cb47dcb11d_29 e cs = .matchesText ↔ applies check_66cb47dcb11d_29 e cs :=
  matches_iff check_66cb47dcb11d_29 e cs
example : tests check_66cb47dcb11d_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
