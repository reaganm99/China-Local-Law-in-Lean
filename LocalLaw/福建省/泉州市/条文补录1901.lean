import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第四条（节选）　引导和支持遗产点所在村（居）民委员会依法组织制定村规民约、居民公约，建立群众性保护组织，参与泉州世界遗产的保护。
政策表述与事项
-/
def check_706626cb4662_4 : Rule := ⟨"", [.guide, .support], .none, "遗产点所在村（居）民委员会依法组织制定村规民约、居民公约，建立群众性保护组织，参与泉州世界遗产的保护"⟩
theorem rule_706626cb4662_4 (e : Evidence) (cs : List Claim) :
    review check_706626cb4662_4 e cs = .matchesText ↔ applies check_706626cb4662_4 e cs :=
  matches_iff check_706626cb4662_4 e cs
example : tests check_706626cb4662_4 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第五条（节选）　引导和支持村（居）民委员会将华侨历史遗存保护纳入村规民约、居民公约，建立群众性保护组织，参与华侨历史遗存的保护。
政策表述与事项
-/
def check_498a603c3610_5 : Rule := ⟨"", [.guide, .support], .none, "村（居）民委员会将华侨历史遗存保护纳入村规民约、居民公约，建立群众性保护组织，参与华侨历史遗存的保护"⟩
theorem rule_498a603c3610_5 (e : Evidence) (cs : List Claim) :
    review check_498a603c3610_5 e cs = .matchesText ↔ applies check_498a603c3610_5 e cs :=
  matches_iff check_498a603c3610_5 e cs
example : tests check_498a603c3610_5 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第七条（节选）　支持以孤独症儿童关爱联盟、孤独症儿童关爱专项基金、孤独症儿童关爱网络服务平台为基础，整合发展社会关爱服务力量。
政策表述与事项
-/
def check_1cb202aeb7f6_7 : Rule := ⟨"", [.support], .none, "以孤独症儿童关爱联盟、孤独症儿童关爱专项基金、孤独症儿童关爱网络服务平台为基础，整合发展社会关爱服务力量"⟩
theorem rule_1cb202aeb7f6_7 (e : Evidence) (cs : List Claim) :
    review check_1cb202aeb7f6_7 e cs = .matchesText ↔ applies check_1cb202aeb7f6_7 e cs :=
  matches_iff check_1cb202aeb7f6_7 e cs
example : tests check_1cb202aeb7f6_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第九条（节选）　鼓励开展孤独症儿童关爱服务的交流与合作，借鉴推广国内外先进理念和前沿技术，提升孤独症儿童关爱服务水平。
政策表述与事项
-/
def check_1cb202aeb7f6_9 : Rule := ⟨"", [.encourage], .none, "开展孤独症儿童关爱服务的交流与合作，借鉴推广国内外先进理念和前沿技术，提升孤独症儿童关爱服务水平"⟩
theorem rule_1cb202aeb7f6_9 (e : Evidence) (cs : List Claim) :
    review check_1cb202aeb7f6_9 e cs = .matchesText ↔ applies check_1cb202aeb7f6_9 e cs :=
  matches_iff check_1cb202aeb7f6_9 e cs
example : tests check_1cb202aeb7f6_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十二条（节选）　引导父母或者其他监护人，配合对疑似孤独症的儿童进行筛查诊断；
政策表述与事项
-/
def check_1cb202aeb7f6_12 : Rule := ⟨"", [.guide], .none, "父母或者其他监护人，配合对疑似孤独症的儿童进行筛查诊断"⟩
theorem rule_1cb202aeb7f6_12 (e : Evidence) (cs : List Claim) :
    review check_1cb202aeb7f6_12 e cs = .matchesText ↔ applies check_1cb202aeb7f6_12 e cs :=
  matches_iff check_1cb202aeb7f6_12 e cs
example : tests check_1cb202aeb7f6_12 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十五条（节选）　支持社会力量开办孤独症儿童康复机构，扩大康复服务供给。
政策表述与事项
-/
def check_1cb202aeb7f6_15 : Rule := ⟨"", [.support], .none, "社会力量开办孤独症儿童康复机构，扩大康复服务供给"⟩
theorem rule_1cb202aeb7f6_15 (e : Evidence) (cs : List Claim) :
    review check_1cb202aeb7f6_15 e cs = .matchesText ↔ applies check_1cb202aeb7f6_15 e cs :=
  matches_iff check_1cb202aeb7f6_15 e cs
example : tests check_1cb202aeb7f6_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二十七条（节选）　鼓励采取政府购买服务、政府与社会资本合作等方式，引入社会化运行机制，实现内沟河养护的社会化、专业化。
政策表述与事项
-/
def check_e0bd56d29013_27 : Rule := ⟨"", [.encourage], .none, "采取政府购买服务、政府与社会资本合作等方式，引入社会化运行机制，实现内沟河养护的社会化、专业化"⟩
theorem rule_e0bd56d29013_27 (e : Evidence) (cs : List Claim) :
    review check_e0bd56d29013_27 e cs = .matchesText ↔ applies check_e0bd56d29013_27 e cs :=
  matches_iff check_e0bd56d29013_27 e cs
example : tests check_e0bd56d29013_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第四十一条（节选）　鼓励在环境卫生服务领域引进市场机制，推广先进设备和技术的应用，推进服务的市场化、专业化，提高环境卫生服务的质量和效率。
政策表述与事项
-/
def check_b6387b71898a_41 : Rule := ⟨"", [.encourage], .none, "在环境卫生服务领域引进市场机制，推广先进设备和技术的应用，推进服务的市场化、专业化，提高环境卫生服务的质量和效率"⟩
theorem rule_b6387b71898a_41 (e : Evidence) (cs : List Claim) :
    review check_b6387b71898a_41 e cs = .matchesText ↔ applies check_b6387b71898a_41 e cs :=
  matches_iff check_b6387b71898a_41 e cs
example : tests check_b6387b71898a_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十三条（节选）　鼓励合理利用历史文化名镇名村和传统村落，发挥乡村山海生态、古厝、民俗、非遗、美食等特色资源优势，开展田园观光、休闲健身、农事体验、避暑疗养等乡村文化旅游活动。
政策表述与事项
-/
def check_046eb2027b2f_13 : Rule := ⟨"", [.encourage], .none, "合理利用历史文化名镇名村和传统村落，发挥乡村山海生态、古厝、民俗、非遗、美食等特色资源优势，开展田园观光、休闲健身、农事体验、避暑疗养等乡村文化旅游活动"⟩
theorem rule_046eb2027b2f_13 (e : Evidence) (cs : List Claim) :
    review check_046eb2027b2f_13 e cs = .matchesText ↔ applies check_046eb2027b2f_13 e cs :=
  matches_iff check_046eb2027b2f_13 e cs
example : tests check_046eb2027b2f_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十条（节选）　鼓励各类餐饮业态融合发展，丰富泉州美食内涵。
政策表述与事项
-/
def check_046eb2027b2f_20 : Rule := ⟨"", [.encourage], .none, "各类餐饮业态融合发展，丰富泉州美食内涵"⟩
theorem rule_046eb2027b2f_20 (e : Evidence) (cs : List Claim) :
    review check_046eb2027b2f_20 e cs = .matchesText ↔ applies check_046eb2027b2f_20 e cs :=
  matches_iff check_046eb2027b2f_20 e cs
example : tests check_046eb2027b2f_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第四十一条（节选）　鼓励成立信用服务行业组织，加强行业自律管理，推动制定信用服务相关标准和技术、管理规范，编制、发布行业发展报告。
政策表述与事项
-/
def check_c3f7e276aea0_41 : Rule := ⟨"", [.encourage], .none, "成立信用服务行业组织，加强行业自律管理，推动制定信用服务相关标准和技术、管理规范，编制、发布行业发展报告"⟩
theorem rule_c3f7e276aea0_41 (e : Evidence) (cs : List Claim) :
    review check_c3f7e276aea0_41 e cs = .matchesText ↔ applies check_c3f7e276aea0_41 e cs :=
  matches_iff check_c3f7e276aea0_41 e cs
example : tests check_c3f7e276aea0_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
