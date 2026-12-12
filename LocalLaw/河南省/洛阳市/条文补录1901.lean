import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十八条（节选）　鼓励和支持中国早期文明和国家起源、夏文化的研究，推进国内外的学术交流与合作。
政策表述与事项
-/
def check_025ef944d995_18 : Rule := ⟨"", [.encourage, .support], .none, "中国早期文明和国家起源、夏文化的研究，推进国内外的学术交流与合作"⟩
theorem rule_025ef944d995_18 (e : Evidence) (cs : List Claim) :
    review check_025ef944d995_18 e cs = .matchesText ↔ applies check_025ef944d995_18 e cs :=
  matches_iff check_025ef944d995_18 e cs
example : tests check_025ef944d995_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十九条（节选）　鼓励开展与二里头遗址相关文化交流、文艺创作、文化创意产品开发等活动，在确保遗址安全的前提下发展遗址特色文化和旅游产业，促进文旅融合发展。
政策表述与事项
-/
def check_025ef944d995_19 : Rule := ⟨"", [.encourage], .none, "开展与二里头遗址相关文化交流、文艺创作、文化创意产品开发等活动，在确保遗址安全的前提下发展遗址特色文化和旅游产业，促进文旅融合发展"⟩
theorem rule_025ef944d995_19 (e : Evidence) (cs : List Claim) :
    review check_025ef944d995_19 e cs = .matchesText ↔ applies check_025ef944d995_19 e cs :=
  matches_iff check_025ef944d995_19 e cs
example : tests check_025ef944d995_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第三十九条（节选）　鼓励和支持物业服务人、专业服务机构以及其他单位和个人，依托邻（乡）里中心为物业服务区域内的老年人提供助餐、助洁、医疗照料、精神关爱等多种形式的服务。
政策表述与事项
-/
def check_f5f9713e0230_39 : Rule := ⟨"", [.encourage, .support], .none, "物业服务人、专业服务机构以及其他单位和个人，依托邻（乡）里中心为物业服务区域内的老年人提供助餐、助洁、医疗照料、精神关爱等多种形式的服务"⟩
theorem rule_f5f9713e0230_39 (e : Evidence) (cs : List Claim) :
    review check_f5f9713e0230_39 e cs = .matchesText ↔ applies check_f5f9713e0230_39 e cs :=
  matches_iff check_f5f9713e0230_39 e cs
example : tests check_f5f9713e0230_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第十七条（节选）　支持关林保护管理机构等采用现代科技、信息技术等创新文物展示方式，开展教育教学研学等社会实践活动。
政策表述与事项
-/
def check_d1fe0527a545_17 : Rule := ⟨"", [.support], .none, "关林保护管理机构等采用现代科技、信息技术等创新文物展示方式，开展教育教学研学等社会实践活动"⟩
theorem rule_d1fe0527a545_17 (e : Evidence) (cs : List Claim) :
    review check_d1fe0527a545_17 e cs = .matchesText ↔ applies check_d1fe0527a545_17 e cs :=
  matches_iff check_d1fe0527a545_17 e cs
example : tests check_d1fe0527a545_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第六条（节选）　本市鼓励、支持市容环境卫生科学技术研究，推广、运用先进技术，提高市容环境卫生水平。
政策表述与事项
-/
def check_093afb1bf54f_6 : Rule := ⟨"本市", [.encourage, .support], .none, "市容环境卫生科学技术研究，推广、运用先进技术，提高市容环境卫生水平"⟩
theorem rule_093afb1bf54f_6 (e : Evidence) (cs : List Claim) :
    review check_093afb1bf54f_6 e cs = .matchesText ↔ applies check_093afb1bf54f_6 e cs :=
  matches_iff check_093afb1bf54f_6 e cs
example : tests check_093afb1bf54f_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第六条（节选）　鼓励企业和其他经济组织投资及参与城市轨道交通建设和运营管理，并依法保护其合法权益。
政策表述与事项
-/
def check_cbeff2c52096_6 : Rule := ⟨"", [.encourage], .none, "企业和其他经济组织投资及参与城市轨道交通建设和运营管理，并依法保护其合法权益"⟩
theorem rule_cbeff2c52096_6 (e : Evidence) (cs : List Claim) :
    review check_cbeff2c52096_6 e cs = .matchesText ↔ applies check_cbeff2c52096_6 e cs :=
  matches_iff check_cbeff2c52096_6 e cs
example : tests check_cbeff2c52096_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十四条（节选）　鼓励民宿经营者开展婚纱旅拍、垂钓、采摘等多元业态经营，开发非遗文创、民俗体验等沉浸式文旅项目。
政策表述与事项
-/
def check_b15aa76890a7_14 : Rule := ⟨"", [.encourage], .none, "民宿经营者开展婚纱旅拍、垂钓、采摘等多元业态经营，开发非遗文创、民俗体验等沉浸式文旅项目"⟩
theorem rule_b15aa76890a7_14 (e : Evidence) (cs : List Claim) :
    review check_b15aa76890a7_14 e cs = .matchesText ↔ applies check_b15aa76890a7_14 e cs :=
  matches_iff check_b15aa76890a7_14 e cs
example : tests check_b15aa76890a7_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十五条（节选）　支持在景区周边、特色村镇、历史文化街区、旅游度假区、研学基地等区域，建设自然环境优美、生态环境良好、人文特色鲜明的特色民宿集群。
政策表述与事项
-/
def check_b15aa76890a7_15 : Rule := ⟨"", [.support], .none, "在景区周边、特色村镇、历史文化街区、旅游度假区、研学基地等区域，建设自然环境优美、生态环境良好、人文特色鲜明的特色民宿集群"⟩
theorem rule_b15aa76890a7_15 (e : Evidence) (cs : List Claim) :
    review check_b15aa76890a7_15 e cs = .matchesText ↔ applies check_b15aa76890a7_15 e cs :=
  matches_iff check_b15aa76890a7_15 e cs
example : tests check_b15aa76890a7_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十七条（节选）　支持民宿经营者做大做强自主品牌，开展连锁经营；
政策表述与事项
-/
def check_b15aa76890a7_17 : Rule := ⟨"", [.support], .none, "民宿经营者做大做强自主品牌，开展连锁经营"⟩
theorem rule_b15aa76890a7_17 (e : Evidence) (cs : List Claim) :
    review check_b15aa76890a7_17 e cs = .matchesText ↔ applies check_b15aa76890a7_17 e cs :=
  matches_iff check_b15aa76890a7_17 e cs
example : tests check_b15aa76890a7_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十八条（节选）　鼓励民宿经营者投保公众责任险、火灾事故险、雇佣人员人身意外伤害险、财产险、食品安全责任险等商业保险，防范经营风险。
政策表述与事项
-/
def check_b15aa76890a7_18 : Rule := ⟨"", [.encourage], .none, "民宿经营者投保公众责任险、火灾事故险、雇佣人员人身意外伤害险、财产险、食品安全责任险等商业保险，防范经营风险"⟩
theorem rule_b15aa76890a7_18 (e : Evidence) (cs : List Claim) :
    review check_b15aa76890a7_18 e cs = .matchesText ↔ applies check_b15aa76890a7_18 e cs :=
  matches_iff check_b15aa76890a7_18 e cs
example : tests check_b15aa76890a7_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第十五条（节选）　鼓励和支持各类学校、研究机构和个人等开展洛阳三彩相关文物保护、历史文化、烧制技艺、创新创意等研究活动，编撰、出版洛阳三彩专著、刊物、论文、视听作品等研究成果。
政策表述与事项
-/
def check_5bb76533898f_15 : Rule := ⟨"", [.encourage, .support], .none, "各类学校、研究机构和个人等开展洛阳三彩相关文物保护、历史文化、烧制技艺、创新创意等研究活动，编撰、出版洛阳三彩专著、刊物、论文、视听作品等研究成果"⟩
theorem rule_5bb76533898f_15 (e : Evidence) (cs : List Claim) :
    review check_5bb76533898f_15 e cs = .matchesText ↔ applies check_5bb76533898f_15 e cs :=
  matches_iff check_5bb76533898f_15 e cs
example : tests check_5bb76533898f_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第二十条（节选）　支持企业加强日用陶瓷、环境艺术陶瓷、建筑陶瓷等领域陶瓷产品的研发和应用，推动洛阳三彩向日常消费场景延伸。
政策表述与事项
-/
def check_5bb76533898f_20 : Rule := ⟨"", [.support], .none, "企业加强日用陶瓷、环境艺术陶瓷、建筑陶瓷等领域陶瓷产品的研发和应用，推动洛阳三彩向日常消费场景延伸"⟩
theorem rule_5bb76533898f_20 (e : Evidence) (cs : List Claim) :
    review check_5bb76533898f_20 e cs = .matchesText ↔ applies check_5bb76533898f_20 e cs :=
  matches_iff check_5bb76533898f_20 e cs
example : tests check_5bb76533898f_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第二十一条（节选）　鼓励和支持洛阳三彩企业进行品牌培育和创新，提升洛阳三彩产品的市场知名度，创建具有核心竞争力的品牌。
政策表述与事项
-/
def check_5bb76533898f_21 : Rule := ⟨"", [.encourage, .support], .none, "洛阳三彩企业进行品牌培育和创新，提升洛阳三彩产品的市场知名度，创建具有核心竞争力的品牌"⟩
theorem rule_5bb76533898f_21 (e : Evidence) (cs : List Claim) :
    review check_5bb76533898f_21 e cs = .matchesText ↔ applies check_5bb76533898f_21 e cs :=
  matches_iff check_5bb76533898f_21 e cs
example : tests check_5bb76533898f_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第九条（节选）　鼓励牡丹传统种植区所在的县、区人民政府建立牡丹种植基地，对符合标准的牡丹种植基地挂牌保护，实行分级管理，并给予技术扶持。
政策表述与事项
-/
def check_7028c42ba2d4_9 : Rule := ⟨"", [.encourage], .none, "牡丹传统种植区所在的县、区人民政府建立牡丹种植基地，对符合标准的牡丹种植基地挂牌保护，实行分级管理，并给予技术扶持"⟩
theorem rule_7028c42ba2d4_9 (e : Evidence) (cs : List Claim) :
    review check_7028c42ba2d4_9 e cs = .matchesText ↔ applies check_7028c42ba2d4_9 e cs :=
  matches_iff check_7028c42ba2d4_9 e cs
example : tests check_7028c42ba2d4_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第十八条（节选）　鼓励和支持洛阳牡丹异地建园、布展，扩大洛阳牡丹品牌影响力和知名度。
政策表述与事项
-/
def check_7028c42ba2d4_18 : Rule := ⟨"", [.encourage, .support], .none, "洛阳牡丹异地建园、布展，扩大洛阳牡丹品牌影响力和知名度"⟩
theorem rule_7028c42ba2d4_18 (e : Evidence) (cs : List Claim) :
    review check_7028c42ba2d4_18 e cs = .matchesText ↔ applies check_7028c42ba2d4_18 e cs :=
  matches_iff check_7028c42ba2d4_18 e cs
example : tests check_7028c42ba2d4_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二十二条（节选）　鼓励和支持洛阳牡丹产业相关企业加大科技投入，整合资源和生产要素，研究加工技术，提高产能和品质。
政策表述与事项
-/
def check_7028c42ba2d4_22 : Rule := ⟨"", [.encourage, .support], .none, "洛阳牡丹产业相关企业加大科技投入，整合资源和生产要素，研究加工技术，提高产能和品质"⟩
theorem rule_7028c42ba2d4_22 (e : Evidence) (cs : List Claim) :
    review check_7028c42ba2d4_22 e cs = .matchesText ↔ applies check_7028c42ba2d4_22 e cs :=
  matches_iff check_7028c42ba2d4_22 e cs
example : tests check_7028c42ba2d4_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二十五条（节选）　支持信息技术在牡丹产业中的应用，推动大数据、人工智能等数字化技术与牡丹产业相融合，培育洛阳牡丹数字化产业新形态。
政策表述与事项
-/
def check_7028c42ba2d4_25 : Rule := ⟨"", [.support], .none, "信息技术在牡丹产业中的应用，推动大数据、人工智能等数字化技术与牡丹产业相融合，培育洛阳牡丹数字化产业新形态"⟩
theorem rule_7028c42ba2d4_25 (e : Evidence) (cs : List Claim) :
    review check_7028c42ba2d4_25 e cs = .matchesText ↔ applies check_7028c42ba2d4_25 e cs :=
  matches_iff check_7028c42ba2d4_25 e cs
example : tests check_7028c42ba2d4_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二十七条（节选）　支持洛阳牡丹企业参加博览会、商品交易会、贸易洽谈会等推介活动，拓展牡丹产业市场规模，提升品牌形象。
政策表述与事项
-/
def check_7028c42ba2d4_27 : Rule := ⟨"", [.support], .none, "洛阳牡丹企业参加博览会、商品交易会、贸易洽谈会等推介活动，拓展牡丹产业市场规模，提升品牌形象"⟩
theorem rule_7028c42ba2d4_27 (e : Evidence) (cs : List Claim) :
    review check_7028c42ba2d4_27 e cs = .matchesText ↔ applies check_7028c42ba2d4_27 e cs :=
  matches_iff check_7028c42ba2d4_27 e cs
example : tests check_7028c42ba2d4_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第三十四条（节选）　支持牡丹文创产品的研发与创新，推动牡丹画、牡丹瓷、牡丹服饰、牡丹数字产品等衍生品的产业发展。
政策表述与事项
-/
def check_7028c42ba2d4_34 : Rule := ⟨"", [.support], .none, "牡丹文创产品的研发与创新，推动牡丹画、牡丹瓷、牡丹服饰、牡丹数字产品等衍生品的产业发展"⟩
theorem rule_7028c42ba2d4_34 (e : Evidence) (cs : List Claim) :
    review check_7028c42ba2d4_34 e cs = .matchesText ↔ applies check_7028c42ba2d4_34 e cs :=
  matches_iff check_7028c42ba2d4_34 e cs
example : tests check_7028c42ba2d4_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第七条（节选）　鼓励和引导国有企业、民营企业等各类企业增加研究开发投入。
政策表述与事项
-/
def check_9bd25fc7e989_7 : Rule := ⟨"", [.encourage, .guide], .none, "国有企业、民营企业等各类企业增加研究开发投入"⟩
theorem rule_9bd25fc7e989_7 (e : Evidence) (cs : List Claim) :
    review check_9bd25fc7e989_7 e cs = .matchesText ↔ applies check_9bd25fc7e989_7 e cs :=
  matches_iff check_9bd25fc7e989_7 e cs
example : tests check_9bd25fc7e989_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十条（节选）　鼓励和引导企业与科研机构、高等院校共同推进国家重大技术创新产品、服务标准的研究。
政策表述与事项
-/
def check_9bd25fc7e989_10 : Rule := ⟨"", [.encourage, .guide], .none, "企业与科研机构、高等院校共同推进国家重大技术创新产品、服务标准的研究"⟩
theorem rule_9bd25fc7e989_10 (e : Evidence) (cs : List Claim) :
    review check_9bd25fc7e989_10 e cs = .matchesText ↔ applies check_9bd25fc7e989_10 e cs :=
  matches_iff check_9bd25fc7e989_10 e cs
example : tests check_9bd25fc7e989_10 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十九条（节选）　鼓励单位和个人依法独立或者联合设立科学技术研究开发机构，投资兴建科研基础设施。
政策表述与事项
-/
def check_9bd25fc7e989_19 : Rule := ⟨"", [.encourage], .none, "单位和个人依法独立或者联合设立科学技术研究开发机构，投资兴建科研基础设施"⟩
theorem rule_9bd25fc7e989_19 (e : Evidence) (cs : List Claim) :
    review check_9bd25fc7e989_19 e cs = .matchesText ↔ applies check_9bd25fc7e989_19 e cs :=
  matches_iff check_9bd25fc7e989_19 e cs
example : tests check_9bd25fc7e989_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十四条（节选）　鼓励科研机构、高等院校与企业之间进行高层次科技创新创业人才双向兼职、任职，联合开展科研攻关、成果转化和技术创新服务活动。
政策表述与事项
-/
def check_9bd25fc7e989_24 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校与企业之间进行高层次科技创新创业人才双向兼职、任职，联合开展科研攻关、成果转化和技术创新服务活动"⟩
theorem rule_9bd25fc7e989_24 (e : Evidence) (cs : List Claim) :
    review check_9bd25fc7e989_24 e cs = .matchesText ↔ applies check_9bd25fc7e989_24 e cs :=
  matches_iff check_9bd25fc7e989_24 e cs
example : tests check_9bd25fc7e989_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十九条（节选）　鼓励和支持公民、法人和其他组织在有效保护的基础上，合理利用非物质文化遗产资源，开发具有地方特色、民族特色和市场潜力的传统文化产品和文化服务。
政策表述与事项
-/
def check_aef6dd94e169_19 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织在有效保护的基础上，合理利用非物质文化遗产资源，开发具有地方特色、民族特色和市场潜力的传统文化产品和文化服务"⟩
theorem rule_aef6dd94e169_19 (e : Evidence) (cs : List Claim) :
    review check_aef6dd94e169_19 e cs = .matchesText ↔ applies check_aef6dd94e169_19 e cs :=
  matches_iff check_aef6dd94e169_19 e cs
example : tests check_aef6dd94e169_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
