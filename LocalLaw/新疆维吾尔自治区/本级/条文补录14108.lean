import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第十五条（节选）　鼓励研发、推广废旧农田地膜回收利用先进技术与机械，开展废旧农田地膜再利用。
政策表述与事项
-/
def check_dc94de050e7d_15 : Rule := ⟨"", [.encourage], .none, "研发、推广废旧农田地膜回收利用先进技术与机械，开展废旧农田地膜再利用"⟩
theorem rule_dc94de050e7d_15 (e : Evidence) (cs : List Claim) :
    review check_dc94de050e7d_15 e cs = .matchesText ↔ applies check_dc94de050e7d_15 e cs :=
  matches_iff check_dc94de050e7d_15 e cs
example : tests check_dc94de050e7d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十一条（节选）　县级以上人民政府鼓励和支持采取先进适用的农田排水技术和措施，预防土地盐碱化，促进盐碱地和中低产田改造；
政策表述与事项
-/
def check_9c89897a85b7_21 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "采取先进适用的农田排水技术和措施，预防土地盐碱化，促进盐碱地和中低产田改造"⟩
theorem rule_9c89897a85b7_21 (e : Evidence) (cs : List Claim) :
    review check_9c89897a85b7_21 e cs = .matchesText ↔ applies check_9c89897a85b7_21 e cs :=
  matches_iff check_9c89897a85b7_21 e cs
example : tests check_9c89897a85b7_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第三十一条（节选）　鼓励和支持社会力量多渠道筹集资源，为单亲母亲、失独母亲、残疾妇女、农村留守妇女等生活困难的妇女提供救助帮扶。
政策表述与事项
-/
def check_6f3e0f6994b1_31 : Rule := ⟨"", [.encourage, .support], .none, "社会力量多渠道筹集资源，为单亲母亲、失独母亲、残疾妇女、农村留守妇女等生活困难的妇女提供救助帮扶"⟩
theorem rule_6f3e0f6994b1_31 (e : Evidence) (cs : List Claim) :
    review check_6f3e0f6994b1_31 e cs = .matchesText ↔ applies check_6f3e0f6994b1_31 e cs :=
  matches_iff check_6f3e0f6994b1_31 e cs
example : tests check_6f3e0f6994b1_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十一条（节选）　支持研究开发机构、高等院校和企业以丝绸之路经济带沿线国家为重点，联合国外研究开发机构共同建设国际科技合作基地、国际科技企业孵化器、国际技术交易平台等。
政策表述与事项
-/
def check_949a73e321a1_21 : Rule := ⟨"", [.support], .none, "研究开发机构、高等院校和企业以丝绸之路经济带沿线国家为重点，联合国外研究开发机构共同建设国际科技合作基地、国际科技企业孵化器、国际技术交易平台等"⟩
theorem rule_949a73e321a1_21 (e : Evidence) (cs : List Claim) :
    review check_949a73e321a1_21 e cs = .matchesText ↔ applies check_949a73e321a1_21 e cs :=
  matches_iff check_949a73e321a1_21 e cs
example : tests check_949a73e321a1_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十条（节选）　鼓励公民积极参与平安建设和基层社会治理、对平安建设工作提出意见建议。
政策表述与事项
-/
def check_3daff42bd4b6_40 : Rule := ⟨"", [.encourage], .none, "公民积极参与平安建设和基层社会治理、对平安建设工作提出意见建议"⟩
theorem rule_3daff42bd4b6_40 (e : Evidence) (cs : List Claim) :
    review check_3daff42bd4b6_40 e cs = .matchesText ↔ applies check_3daff42bd4b6_40 e cs :=
  matches_iff check_3daff42bd4b6_40 e cs
example : tests check_3daff42bd4b6_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第八条（节选）　鼓励和支持全社会参与社会信用体系建设，弘扬诚信文化，参与诚信教育和信用监督活动，提高守法履约意识，共同提升全社会信用水平。
政策表述与事项
-/
def check_e1a22fb29741_8 : Rule := ⟨"", [.encourage, .support], .none, "全社会参与社会信用体系建设，弘扬诚信文化，参与诚信教育和信用监督活动，提高守法履约意识，共同提升全社会信用水平"⟩
theorem rule_e1a22fb29741_8 (e : Evidence) (cs : List Claim) :
    review check_e1a22fb29741_8 e cs = .matchesText ↔ applies check_e1a22fb29741_8 e cs :=
  matches_iff check_e1a22fb29741_8 e cs
example : tests check_e1a22fb29741_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十七条（节选）　鼓励成立信用服务行业组织，加强行业自律管理，推动制定信用服务有关标准、技术规范和管理规范，编制、发布行业发展报告。
政策表述与事项
-/
def check_e1a22fb29741_17 : Rule := ⟨"", [.encourage], .none, "成立信用服务行业组织，加强行业自律管理，推动制定信用服务有关标准、技术规范和管理规范，编制、发布行业发展报告"⟩
theorem rule_e1a22fb29741_17 (e : Evidence) (cs : List Claim) :
    review check_e1a22fb29741_17 e cs = .matchesText ↔ applies check_e1a22fb29741_17 e cs :=
  matches_iff check_e1a22fb29741_17 e cs
example : tests check_e1a22fb29741_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十六条（节选）　鼓励律师事务所、公证机构、基层法律服务机构为老年人减免法律服务费用，并为行动不便的老年人提供上门服务。
政策表述与事项
-/
def check_5483536fd485_26 : Rule := ⟨"", [.encourage], .none, "律师事务所、公证机构、基层法律服务机构为老年人减免法律服务费用，并为行动不便的老年人提供上门服务"⟩
theorem rule_5483536fd485_26 (e : Evidence) (cs : List Claim) :
    review check_5483536fd485_26 e cs = .matchesText ↔ applies check_5483536fd485_26 e cs :=
  matches_iff check_5483536fd485_26 e cs
example : tests check_5483536fd485_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五条（节选）　鼓励和引导快递企业采用先进技术，发展规模化、品牌化、网络化经营。
政策表述与事项
-/
def check_2a37d639f7de_5 : Rule := ⟨"", [.encourage, .guide], .none, "快递企业采用先进技术，发展规模化、品牌化、网络化经营"⟩
theorem rule_2a37d639f7de_5 (e : Evidence) (cs : List Claim) :
    review check_2a37d639f7de_5 e cs = .matchesText ↔ applies check_2a37d639f7de_5 e cs :=
  matches_iff check_2a37d639f7de_5 e cs
example : tests check_2a37d639f7de_5 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十八条（节选）　鼓励和支持高等学校、科研机构加强预防未成年人犯罪方面的科学研究，依托大数据等信息技术手段加强分析研判和信息共享，促进研究成果的运用和转化，建立健全相关服务规范和标准。
政策表述与事项
-/
def check_6ebf0ceac28a_18 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构加强预防未成年人犯罪方面的科学研究，依托大数据等信息技术手段加强分析研判和信息共享，促进研究成果的运用和转化，建立健全相关服务规范和标准"⟩
theorem rule_6ebf0ceac28a_18 (e : Evidence) (cs : List Claim) :
    review check_6ebf0ceac28a_18 e cs = .matchesText ↔ applies check_6ebf0ceac28a_18 e cs :=
  matches_iff check_6ebf0ceac28a_18 e cs
example : tests check_6ebf0ceac28a_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十九条（节选）　鼓励和支持国家机关、人民团体、社会组织、企业事业单位以及社会工作者、心理咨询师、律师等通过12355青少年公共服务热线及其网络服务平台提供预防未成年人违法犯罪方面的咨询、帮助。
政策表述与事项
-/
def check_6ebf0ceac28a_19 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、人民团体、社会组织、企业事业单位以及社会工作者、心理咨询师、律师等通过12355青少年公共服务热线及其网络服务平台提供预防未成年人违法犯罪方面的咨询、帮助"⟩
theorem rule_6ebf0ceac28a_19 (e : Evidence) (cs : List Claim) :
    review check_6ebf0ceac28a_19 e cs = .matchesText ↔ applies check_6ebf0ceac28a_19 e cs :=
  matches_iff check_6ebf0ceac28a_19 e cs
example : tests check_6ebf0ceac28a_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
