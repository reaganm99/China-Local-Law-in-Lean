import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第十三条（节选）　本市鼓励、支持市场主体建立健全合规管理制度，完善重大决策法律审核和风险识别预警机制。
政策表述与事项
-/
def check_a219ed69cdee_13 : Rule := ⟨"本市", [.encourage, .support], .none, "市场主体建立健全合规管理制度，完善重大决策法律审核和风险识别预警机制"⟩
theorem rule_a219ed69cdee_13 (e : Evidence) (cs : List Claim) :
    review check_a219ed69cdee_13 e cs = .matchesText ↔ applies check_a219ed69cdee_13 e cs :=
  matches_iff check_a219ed69cdee_13 e cs
example : tests check_a219ed69cdee_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第十五条（节选）　鼓励发展会展产业集群，延伸会展产业链条,促进会展物流、保税仓储、电子商务等生产性服务业和酒店、餐饮、零售、交通等生活性服务业，以及与会展业相关的广告、策划、礼仪、会计、咨询、法律、公证、通关等各类专业服务组织的发展。
政策表述与事项
-/
def check_f2fc287c1390_15 : Rule := ⟨"", [.encourage], .none, "发展会展产业集群，延伸会展产业链条,促进会展物流、保税仓储、电子商务等生产性服务业和酒店、餐饮、零售、交通等生活性服务业，以及与会展业相关的广告、策划、礼仪、会计、咨询、法律、公证、通关等各类专业服务组织的发展"⟩
theorem rule_f2fc287c1390_15 (e : Evidence) (cs : List Claim) :
    review check_f2fc287c1390_15 e cs = .matchesText ↔ applies check_f2fc287c1390_15 e cs :=
  matches_iff check_f2fc287c1390_15 e cs
example : tests check_f2fc287c1390_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第十六条（节选）　鼓励社会资本和境外投资者参与会展场馆和配套设施建设，推进政府投资的会展场馆市场化运营。
政策表述与事项
-/
def check_f2fc287c1390_16 : Rule := ⟨"", [.encourage], .none, "社会资本和境外投资者参与会展场馆和配套设施建设，推进政府投资的会展场馆市场化运营"⟩
theorem rule_f2fc287c1390_16 (e : Evidence) (cs : List Claim) :
    review check_f2fc287c1390_16 e cs = .matchesText ↔ applies check_f2fc287c1390_16 e cs :=
  matches_iff check_f2fc287c1390_16 e cs
example : tests check_f2fc287c1390_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第十八条（节选）　鼓励和引导会展企业运用云计算、大数据、物联网、移动互联网、人工智能等现代信息技术发展新兴会展业态。
政策表述与事项
-/
def check_f2fc287c1390_18 : Rule := ⟨"", [.encourage, .guide], .none, "会展企业运用云计算、大数据、物联网、移动互联网、人工智能等现代信息技术发展新兴会展业态"⟩
theorem rule_f2fc287c1390_18 (e : Evidence) (cs : List Claim) :
    review check_f2fc287c1390_18 e cs = .matchesText ↔ applies check_f2fc287c1390_18 e cs :=
  matches_iff check_f2fc287c1390_18 e cs
example : tests check_f2fc287c1390_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第十九条（节选）　鼓励发展绿色会展，推广应用各种节能降耗的器材设备，推行绿色采购，选用绿色原材料和绿色包装物，推动会展场馆在设计、建设、使用等方面应用低碳环保技术。
政策表述与事项
-/
def check_f2fc287c1390_19 : Rule := ⟨"", [.encourage], .none, "发展绿色会展，推广应用各种节能降耗的器材设备，推行绿色采购，选用绿色原材料和绿色包装物，推动会展场馆在设计、建设、使用等方面应用低碳环保技术"⟩
theorem rule_f2fc287c1390_19 (e : Evidence) (cs : List Claim) :
    review check_f2fc287c1390_19 e cs = .matchesText ↔ applies check_f2fc287c1390_19 e cs :=
  matches_iff check_f2fc287c1390_19 e cs
example : tests check_f2fc287c1390_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三十二条（节选）　鼓励和支持金融、法律、技术、咨询、策划、人力资源等服务企业在会展活动期间设立服务站点，并与会展场馆单位建立长期合作关系。
政策表述与事项
-/
def check_f2fc287c1390_32 : Rule := ⟨"", [.encourage, .support], .none, "金融、法律、技术、咨询、策划、人力资源等服务企业在会展活动期间设立服务站点，并与会展场馆单位建立长期合作关系"⟩
theorem rule_f2fc287c1390_32 (e : Evidence) (cs : List Claim) :
    review check_f2fc287c1390_32 e cs = .matchesText ↔ applies check_f2fc287c1390_32 e cs :=
  matches_iff check_f2fc287c1390_32 e cs
example : tests check_f2fc287c1390_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第四十条（节选）　鼓励通过现代科学技术手段，实现保护对象的展示与管理。
政策表述与方式
-/
def check_25ca18dd5896_40 : Rule := ⟨"", [.encourage], .method "通过现代科学技术手段", "实现保护对象的展示与管理"⟩
theorem rule_25ca18dd5896_40 (e : Evidence) (cs : List Claim) :
    review check_25ca18dd5896_40 e cs = .matchesText ↔ applies check_25ca18dd5896_40 e cs :=
  matches_iff check_25ca18dd5896_40 e cs
example : tests check_25ca18dd5896_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第二十二条（节选）　鼓励和支持盐碱地绿化新技术的开发和推广，引进和培育适宜盐碱地生长的植物品种，开展盐碱地绿化试验研究，提高盐碱地绿化水平。
政策表述与事项
-/
def check_4dd4e4997210_22 : Rule := ⟨"", [.encourage, .support], .none, "盐碱地绿化新技术的开发和推广，引进和培育适宜盐碱地生长的植物品种，开展盐碱地绿化试验研究，提高盐碱地绿化水平"⟩
theorem rule_4dd4e4997210_22 (e : Evidence) (cs : List Claim) :
    review check_4dd4e4997210_22 e cs = .matchesText ↔ applies check_4dd4e4997210_22 e cs :=
  matches_iff check_4dd4e4997210_22 e cs
example : tests check_4dd4e4997210_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十八条（节选）　鼓励养老服务设施与教育、卫生健康、文化等公共服务设施的综合利用，探索建设老幼共托服务综合体。
政策表述与事项
-/
def check_00a3dc253861_18 : Rule := ⟨"", [.encourage], .none, "养老服务设施与教育、卫生健康、文化等公共服务设施的综合利用，探索建设老幼共托服务综合体"⟩
theorem rule_00a3dc253861_18 (e : Evidence) (cs : List Claim) :
    review check_00a3dc253861_18 e cs = .matchesText ↔ applies check_00a3dc253861_18 e cs :=
  matches_iff check_00a3dc253861_18 e cs
example : tests check_00a3dc253861_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十五条（节选）　鼓励通过财政补助、村集体自筹、老年人子女承担、社会捐赠等多渠道筹集运营资金，为农村老年人提供助餐配餐服务。
政策表述与事项
-/
def check_00a3dc253861_25 : Rule := ⟨"", [.encourage], .none, "通过财政补助、村集体自筹、老年人子女承担、社会捐赠等多渠道筹集运营资金，为农村老年人提供助餐配餐服务"⟩
theorem rule_00a3dc253861_25 (e : Evidence) (cs : List Claim) :
    review check_00a3dc253861_25 e cs = .matchesText ↔ applies check_00a3dc253861_25 e cs :=
  matches_iff check_00a3dc253861_25 e cs
example : tests check_00a3dc253861_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三十五条（节选）　鼓励有条件的村将经营收入、土地流转和集体经营性建设用地出租出让等集体经济收益，通过法定程序，按照一定比例用于解决本村老年人的养老服务需求。
政策表述与资格
-/
def check_00a3dc253861_35 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村将经营收入、土地流转和集体经营性建设用地出租出让等集体经济收益，通过法定程序，按照一定比例用于解决本村老年人的养老服务需求"⟩
theorem rule_00a3dc253861_35 (e : Evidence) (cs : List Claim) :
    review check_00a3dc253861_35 e cs = .matchesText ↔ applies check_00a3dc253861_35 e cs :=
  matches_iff check_00a3dc253861_35 e cs
example : tests check_00a3dc253861_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三十九条（节选）　鼓励发展商业性护理保险产品，满足参保老年人个性化照护服务需求。
政策表述与事项
-/
def check_00a3dc253861_39 : Rule := ⟨"", [.encourage], .none, "发展商业性护理保险产品，满足参保老年人个性化照护服务需求"⟩
theorem rule_00a3dc253861_39 (e : Evidence) (cs : List Claim) :
    review check_00a3dc253861_39 e cs = .matchesText ↔ applies check_00a3dc253861_39 e cs :=
  matches_iff check_00a3dc253861_39 e cs
example : tests check_00a3dc253861_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第十二条（节选）　鼓励经营快递业务的企业使用新能源或者清洁能源车辆，加快新能源汽车的推广运用，推进快递服务车辆的标准化、厢式化。
政策表述与事项
-/
def check_3b5399f23622_12 : Rule := ⟨"", [.encourage], .none, "经营快递业务的企业使用新能源或者清洁能源车辆，加快新能源汽车的推广运用，推进快递服务车辆的标准化、厢式化"⟩
theorem rule_3b5399f23622_12 (e : Evidence) (cs : List Claim) :
    review check_3b5399f23622_12 e cs = .matchesText ↔ applies check_3b5399f23622_12 e cs :=
  matches_iff check_3b5399f23622_12 e cs
example : tests check_3b5399f23622_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第二十三条（节选）　倡导使用和推广普通话。
政策表述与事项
-/
def check_13f2540452ed_23 : Rule := ⟨"", [.advocate], .none, "使用和推广普通话"⟩
theorem rule_13f2540452ed_23 (e : Evidence) (cs : List Claim) :
    review check_13f2540452ed_23 e cs = .matchesText ↔ applies check_13f2540452ed_23 e cs :=
  matches_iff check_13f2540452ed_23 e cs
example : tests check_13f2540452ed_23 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十四条（节选）　鼓励和支持海洋牧场经营者拓展海洋牧场功能，建设生产、观光、垂钓、餐饮、娱乐、文化、科普等多元融合发展的现代化海洋牧场。
政策表述与事项
-/
def check_ffb29b320ede_14 : Rule := ⟨"", [.encourage, .support], .none, "海洋牧场经营者拓展海洋牧场功能，建设生产、观光、垂钓、餐饮、娱乐、文化、科普等多元融合发展的现代化海洋牧场"⟩
theorem rule_ffb29b320ede_14 (e : Evidence) (cs : List Claim) :
    review check_ffb29b320ede_14 e cs = .matchesText ↔ applies check_ffb29b320ede_14 e cs :=
  matches_iff check_ffb29b320ede_14 e cs
example : tests check_ffb29b320ede_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二十一条（节选）　鼓励和支持有条件的海洋牧场配备水下在线监测系统，适时开展海洋牧场环境监测和渔业资源调查，及时掌握海洋牧场环境和资源变化情况。
政策表述与资格
-/
def check_ffb29b320ede_21 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "海洋牧场配备水下在线监测系统，适时开展海洋牧场环境监测和渔业资源调查，及时掌握海洋牧场环境和资源变化情况"⟩
theorem rule_ffb29b320ede_21 (e : Evidence) (cs : List Claim) :
    review check_ffb29b320ede_21 e cs = .matchesText ↔ applies check_ffb29b320ede_21 e cs :=
  matches_iff check_ffb29b320ede_21 e cs
example : tests check_ffb29b320ede_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第三条（节选）　倡导将社会主义核心价值观融入临时管理规约、管理规约，弘扬优秀传统文化，增强居民的社区认同感、归属感、责任感和荣誉感。
政策表述与事项
-/
def check_979647aa11db_3 : Rule := ⟨"", [.advocate], .none, "将社会主义核心价值观融入临时管理规约、管理规约，弘扬优秀传统文化，增强居民的社区认同感、归属感、责任感和荣誉感"⟩
theorem rule_979647aa11db_3 (e : Evidence) (cs : List Claim) :
    review check_979647aa11db_3 e cs = .matchesText ↔ applies check_979647aa11db_3 e cs :=
  matches_iff check_979647aa11db_3 e cs
example : tests check_979647aa11db_3 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第十二条（节选）　鼓励物业服务人运用物联网、云计算、大数据、区块链和人工智能等技术，建设物业服务平台，依法依规与相关部门实现数据共享应用，提升物业服务水平。
政策表述与事项
-/
def check_979647aa11db_12 : Rule := ⟨"", [.encourage], .none, "物业服务人运用物联网、云计算、大数据、区块链和人工智能等技术，建设物业服务平台，依法依规与相关部门实现数据共享应用，提升物业服务水平"⟩
theorem rule_979647aa11db_12 (e : Evidence) (cs : List Claim) :
    review check_979647aa11db_12 e cs = .matchesText ↔ applies check_979647aa11db_12 e cs :=
  matches_iff check_979647aa11db_12 e cs
example : tests check_979647aa11db_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第十七条（节选）　鼓励物业服务人利用智能化停车管理系统，实现对同一车位的多车管理，方便业主或者物业使用人临时停车需要。
政策表述与事项
-/
def check_979647aa11db_17 : Rule := ⟨"", [.encourage], .none, "物业服务人利用智能化停车管理系统，实现对同一车位的多车管理，方便业主或者物业使用人临时停车需要"⟩
theorem rule_979647aa11db_17 (e : Evidence) (cs : List Claim) :
    review check_979647aa11db_17 e cs = .matchesText ↔ applies check_979647aa11db_17 e cs :=
  matches_iff check_979647aa11db_17 e cs
example : tests check_979647aa11db_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第五十二条（节选）　鼓励有条件的物业服务人向养老、托幼、家政、文化、健康、房屋经纪、快递收发等领域延伸，满足居民多样化多层次居住生活需求。
政策表述与资格
-/
def check_979647aa11db_52 : Rule := ⟨"", [.encourage], .qualification "有条件的", "物业服务人向养老、托幼、家政、文化、健康、房屋经纪、快递收发等领域延伸，满足居民多样化多层次居住生活需求"⟩
theorem rule_979647aa11db_52 (e : Evidence) (cs : List Claim) :
    review check_979647aa11db_52 e cs = .matchesText ↔ applies check_979647aa11db_52 e cs :=
  matches_iff check_979647aa11db_52 e cs
example : tests check_979647aa11db_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十九条（节选）　鼓励和支持社会资本参与红色文化资源的保护与利用，投资建设保护设施，打造多元传播平台，培育、推出红色旅游景区、线路和产品。
政策表述与事项
-/
def check_0aed0c475d80_29 : Rule := ⟨"", [.encourage, .support], .none, "社会资本参与红色文化资源的保护与利用，投资建设保护设施，打造多元传播平台，培育、推出红色旅游景区、线路和产品"⟩
theorem rule_0aed0c475d80_29 (e : Evidence) (cs : List Claim) :
    review check_0aed0c475d80_29 e cs = .matchesText ↔ applies check_0aed0c475d80_29 e cs :=
  matches_iff check_0aed0c475d80_29 e cs
example : tests check_0aed0c475d80_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第七条（节选）　鼓励单位和个人在公安机关交通管理部门的统一组织指导下，进行道路交通安全志愿服务，协助交通警察维护道路交通秩序，宣传道路交通安全法律、法规。
政策表述与事项
-/
def check_3b38080ff161_7 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门的统一组织指导下，进行道路交通安全志愿服务，协助交通警察维护道路交通秩序，宣传道路交通安全法律、法规"⟩
theorem rule_3b38080ff161_7 (e : Evidence) (cs : List Claim) :
    review check_3b38080ff161_7 e cs = .matchesText ↔ applies check_3b38080ff161_7 e cs :=
  matches_iff check_3b38080ff161_7 e cs
example : tests check_3b38080ff161_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第二十七条（节选）　鼓励大（中）型公共建筑、商业街区、居住区等重大建设项目充分利用地下空间，规划建设多层地下停车场。
政策表述与事项
-/
def check_3b38080ff161_27 : Rule := ⟨"", [.encourage], .none, "大（中）型公共建筑、商业街区、居住区等重大建设项目充分利用地下空间，规划建设多层地下停车场"⟩
theorem rule_3b38080ff161_27 (e : Evidence) (cs : List Claim) :
    review check_3b38080ff161_27 e cs = .matchesText ↔ applies check_3b38080ff161_27 e cs :=
  matches_iff check_3b38080ff161_27 e cs
example : tests check_3b38080ff161_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第二十九条（节选）　鼓励开发利用停车场（泊位）移动智能终端应用软件，方便社会公众查询停车场（泊位）信息和预定车位。
政策表述与事项
-/
def check_3b38080ff161_29 : Rule := ⟨"", [.encourage], .none, "开发利用停车场（泊位）移动智能终端应用软件，方便社会公众查询停车场（泊位）信息和预定车位"⟩
theorem rule_3b38080ff161_29 (e : Evidence) (cs : List Claim) :
    review check_3b38080ff161_29 e cs = .matchesText ↔ applies check_3b38080ff161_29 e cs :=
  matches_iff check_3b38080ff161_29 e cs
example : tests check_3b38080ff161_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十二条（节选）　鼓励社会力量投资建设生态、智能化停车场，满足古城停车需要。
政策表述与事项
-/
def check_b4d17d614b45_22 : Rule := ⟨"", [.encourage], .none, "社会力量投资建设生态、智能化停车场，满足古城停车需要"⟩
theorem rule_b4d17d614b45_22 (e : Evidence) (cs : List Claim) :
    review check_b4d17d614b45_22 e cs = .matchesText ↔ applies check_b4d17d614b45_22 e cs :=
  matches_iff check_b4d17d614b45_22 e cs
example : tests check_b4d17d614b45_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十八条（节选）　鼓励原住居民在青州古城居住，利用自有资产依法从事与青州古城保护相适应的经营活动。
政策表述与事项
-/
def check_b4d17d614b45_28 : Rule := ⟨"", [.encourage], .none, "原住居民在青州古城居住，利用自有资产依法从事与青州古城保护相适应的经营活动"⟩
theorem rule_b4d17d614b45_28 (e : Evidence) (cs : List Claim) :
    review check_b4d17d614b45_28 e cs = .matchesText ↔ applies check_b4d17d614b45_28 e cs :=
  matches_iff check_b4d17d614b45_28 e cs
example : tests check_b4d17d614b45_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十九条（节选）　支持和鼓励在青州古城内设立博物馆、纪念场馆、展览馆、公园等并向公众开放，合理利用不可移动文物和历史建筑。
政策表述与事项
-/
def check_b4d17d614b45_29 : Rule := ⟨"", [.support, .encourage], .none, "在青州古城内设立博物馆、纪念场馆、展览馆、公园等并向公众开放，合理利用不可移动文物和历史建筑"⟩
theorem rule_b4d17d614b45_29 (e : Evidence) (cs : List Claim) :
    review check_b4d17d614b45_29 e cs = .matchesText ↔ applies check_b4d17d614b45_29 e cs :=
  matches_iff check_b4d17d614b45_29 e cs
example : tests check_b4d17d614b45_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第七条（节选）　鼓励通过成立合作社、发展产业联盟等方式，加强产业协作，优化资源配置，提高风筝文化产业的规模化、集约化水平。
政策表述与方式
-/
def check_167b85096c28_7 : Rule := ⟨"", [.encourage], .method "通过成立合作社、发展产业联盟等方式", "加强产业协作，优化资源配置，提高风筝文化产业的规模化、集约化水平"⟩
theorem rule_167b85096c28_7 (e : Evidence) (cs : List Claim) :
    review check_167b85096c28_7 e cs = .matchesText ↔ applies check_167b85096c28_7 e cs :=
  matches_iff check_167b85096c28_7 e cs
example : tests check_167b85096c28_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十二条（节选）　支持风筝文化产业与旅游、体育、教育、康养等领域融合发展，扩大风筝文化产业综合经济社会效益。
政策表述与事项
-/
def check_167b85096c28_12 : Rule := ⟨"", [.support], .none, "风筝文化产业与旅游、体育、教育、康养等领域融合发展，扩大风筝文化产业综合经济社会效益"⟩
theorem rule_167b85096c28_12 (e : Evidence) (cs : List Claim) :
    review check_167b85096c28_12 e cs = .matchesText ↔ applies check_167b85096c28_12 e cs :=
  matches_iff check_167b85096c28_12 e cs
example : tests check_167b85096c28_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十七条（节选）　鼓励和支持单位、个人参加国内外举办的各类风筝赛事和文化交流活动，提升潍坊城市知名度、美誉度和影响力。
政策表述与事项
-/
def check_167b85096c28_17 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人参加国内外举办的各类风筝赛事和文化交流活动，提升潍坊城市知名度、美誉度和影响力"⟩
theorem rule_167b85096c28_17 (e : Evidence) (cs : List Claim) :
    review check_167b85096c28_17 e cs = .matchesText ↔ applies check_167b85096c28_17 e cs :=
  matches_iff check_167b85096c28_17 e cs
example : tests check_167b85096c28_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十条（节选）　鼓励在城乡规划和建设中体现潍坊风筝文化特色，将潍坊风筝文化经典性元素、标志性符号等文化资源应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名。
政策表述与事项
-/
def check_167b85096c28_20 : Rule := ⟨"", [.encourage], .none, "在城乡规划和建设中体现潍坊风筝文化特色，将潍坊风筝文化经典性元素、标志性符号等文化资源应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名"⟩
theorem rule_167b85096c28_20 (e : Evidence) (cs : List Claim) :
    review check_167b85096c28_20 e cs = .matchesText ↔ applies check_167b85096c28_20 e cs :=
  matches_iff check_167b85096c28_20 e cs
example : tests check_167b85096c28_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十五条（节选）　鼓励和支持风筝文化产业从业者申请商标国际注册，拓展海外市场保护范围。
政策表述与事项
-/
def check_167b85096c28_25 : Rule := ⟨"", [.encourage, .support], .none, "风筝文化产业从业者申请商标国际注册，拓展海外市场保护范围"⟩
theorem rule_167b85096c28_25 (e : Evidence) (cs : List Claim) :
    review check_167b85096c28_25 e cs = .matchesText ↔ applies check_167b85096c28_25 e cs :=
  matches_iff check_167b85096c28_25 e cs
example : tests check_167b85096c28_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
