import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第二条（节选）　自治区行政区域内企业、事业单位、社会组织在职专业技术人员以及专业技术类公务员的继续教育，适用本条例。
地域边界与适用事项比对
-/
def check_57e0f1838940_2 : Rule :=
  ⟨.area, "自治区行政区域内", "企业、事业单位、社会组织在职专业技术人员以及专业技术类公务员的继续教育"⟩
theorem rule_57e0f1838940_2 (e : Evidence) :
    route check_57e0f1838940_2 e = .matches ↔ e.sameVersion = true ∧ gate check_57e0f1838940_2 e = .yes ∧
      e.matter check_57e0f1838940_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_57e0f1838940_2 e
example : tests check_57e0f1838940_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二条（节选）　自治区行政区域内的专利创造、运用、保护、管理、服务及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_eed0a35e25bf_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "专利创造、运用、保护、管理、服务及相关活动"⟩
theorem rule_eed0a35e25bf_2 (e : Evidence) :
    route check_eed0a35e25bf_2 e = .matches ↔ e.sameVersion = true ∧ gate check_eed0a35e25bf_2 e = .yes ∧
      e.matter check_eed0a35e25bf_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_eed0a35e25bf_2 e
example : tests check_eed0a35e25bf_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二条（节选）　本条例适用于自治区行政区域内的人民调解工作。
地域边界与适用事项比对
-/
def check_9d83558788e6_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "人民调解工作"⟩
theorem rule_9d83558788e6_2 (e : Evidence) :
    route check_9d83558788e6_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9d83558788e6_2 e = .yes ∧
      e.matter check_9d83558788e6_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9d83558788e6_2 e
example : tests check_9d83558788e6_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二条（节选）　自治区行政区域内优化营商环境工作，适用本条例。
地域边界与适用事项比对
-/
def check_a23cba3fdac8_2 : Rule :=
  ⟨.area, "自治区行政区域内", "优化营商环境工作"⟩
theorem rule_a23cba3fdac8_2 (e : Evidence) :
    route check_a23cba3fdac8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a23cba3fdac8_2 e = .yes ∧
      e.matter check_a23cba3fdac8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a23cba3fdac8_2 e
example : tests check_a23cba3fdac8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二条（节选）　在自治区行政区域内从事体育工作、体育活动、体育经营的单位、其他组织和个人，适用本条例。
地域边界与适用事项比对
-/
def check_bd907d978046_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事体育工作、体育活动、体育经营的单位、其他组织和个人"⟩
theorem rule_bd907d978046_2 (e : Evidence) :
    route check_bd907d978046_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bd907d978046_2 e = .yes ∧
      e.matter check_bd907d978046_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bd907d978046_2 e
example : tests check_bd907d978046_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三条（节选）　自治区行政区域内行政机关推进政务服务便利化工作，适用本条例。
地域边界与适用事项比对
-/
def check_cd4ddf46377b_3 : Rule :=
  ⟨.area, "自治区行政区域内", "行政机关推进政务服务便利化工作"⟩
theorem rule_cd4ddf46377b_3 (e : Evidence) :
    route check_cd4ddf46377b_3 e = .matches ↔ e.sameVersion = true ∧ gate check_cd4ddf46377b_3 e = .yes ∧
      e.matter check_cd4ddf46377b_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_cd4ddf46377b_3 e
example : tests check_cd4ddf46377b_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第二条（节选）　本条例适用于自治区行政区域内的各级机关、群团组织、国有企事业单位等开展信访工作。
地域边界与适用事项比对
-/
def check_8e0f9d24a332_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "各级机关、群团组织、国有企事业单位等开展信访工作"⟩
theorem rule_8e0f9d24a332_2 (e : Evidence) :
    route check_8e0f9d24a332_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8e0f9d24a332_2 e = .yes ∧
      e.matter check_8e0f9d24a332_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8e0f9d24a332_2 e
example : tests check_8e0f9d24a332_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二条（节选）　本条例适用于自治区行政区域内公共图书馆的建设、运行与服务等活动。
地域边界与适用事项比对
-/
def check_31c23086a215_2 : Rule :=
  ⟨.area, "自治区行政区域内", "公共图书馆的建设、运行与服务等活动"⟩
theorem rule_31c23086a215_2 (e : Evidence) :
    route check_31c23086a215_2 e = .matches ↔ e.sameVersion = true ∧ gate check_31c23086a215_2 e = .yes ∧
      e.matter check_31c23086a215_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_31c23086a215_2 e
example : tests check_31c23086a215_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二条（节选）　在自治区行政区域内对公路建设工程质量实施监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_296239ff5565_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "对公路建设工程质量实施监督管理"⟩
theorem rule_296239ff5565_2 (e : Evidence) :
    route check_296239ff5565_2 e = .matches ↔ e.sameVersion = true ∧ gate check_296239ff5565_2 e = .yes ∧
      e.matter check_296239ff5565_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_296239ff5565_2 e
example : tests check_296239ff5565_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二条（节选）　本条例适用于自治区行政区域内农村公路的规划、建设、养护、管理和运营及其相关活动。
地域边界与适用事项比对
-/
def check_2cee74f49287_2 : Rule :=
  ⟨.area, "自治区行政区域内", "农村公路的规划、建设、养护、管理和运营及其相关活动"⟩
theorem rule_2cee74f49287_2 (e : Evidence) :
    route check_2cee74f49287_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2cee74f49287_2 e = .yes ∧
      e.matter check_2cee74f49287_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2cee74f49287_2 e
example : tests check_2cee74f49287_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第二条（节选）　自治区行政区域内农田地膜的生产、销售、使用、回收、再利用及其管理，适用本条例。
地域边界与适用事项比对
-/
def check_dc94de050e7d_2 : Rule :=
  ⟨.area, "自治区行政区域内", "农田地膜的生产、销售、使用、回收、再利用及其管理"⟩
theorem rule_dc94de050e7d_2 (e : Evidence) :
    route check_dc94de050e7d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_dc94de050e7d_2 e = .yes ∧
      e.matter check_dc94de050e7d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_dc94de050e7d_2 e
example : tests check_dc94de050e7d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二条（节选）　在自治区行政区域内从事农田水利规划编制、农田水利工程建设和运行维护、农田灌溉和排水及其监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_9c89897a85b7_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事农田水利规划编制、农田水利工程建设和运行维护、农田灌溉和排水及其监督管理等活动"⟩
theorem rule_9c89897a85b7_2 (e : Evidence) :
    route check_9c89897a85b7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9c89897a85b7_2 e = .yes ∧
      e.matter check_9c89897a85b7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9c89897a85b7_2 e
example : tests check_9c89897a85b7_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第二条（节选）　本条例适用于自治区行政区域内的企业、事业单位和民办非企业单位。
地域边界与适用事项比对
-/
def check_fcf4b47e77f3_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "企业、事业单位和民办非企业单位"⟩
theorem rule_fcf4b47e77f3_2 (e : Evidence) :
    route check_fcf4b47e77f3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fcf4b47e77f3_2 e = .yes ∧
      e.matter check_fcf4b47e77f3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fcf4b47e77f3_2 e
example : tests check_fcf4b47e77f3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二条（节选）　自治区行政区域内历史文化名城和街区、历史建筑的确定、规划、保护和利用，适用本条例。
地域边界与适用事项比对
-/
def check_db524b3a98be_2 : Rule :=
  ⟨.area, "自治区行政区域内", "历史文化名城和街区、历史建筑的确定、规划、保护和利用"⟩
theorem rule_db524b3a98be_2 (e : Evidence) :
    route check_db524b3a98be_2 e = .matches ↔ e.sameVersion = true ∧ gate check_db524b3a98be_2 e = .yes ∧
      e.matter check_db524b3a98be_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_db524b3a98be_2 e
example : tests check_db524b3a98be_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二条（节选）　在自治区行政区域内去极端化适用本条例。
地域边界与适用事项比对
-/
def check_5d58f533b518_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "去极端化"⟩
theorem rule_5d58f533b518_2 (e : Evidence) :
    route check_5d58f533b518_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5d58f533b518_2 e = .yes ∧
      e.matter check_5d58f533b518_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5d58f533b518_2 e
example : tests check_5d58f533b518_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二条（节选）　自治区行政区域内促进口岸经济发展工作以及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_a60e4d438bfa_2 : Rule :=
  ⟨.area, "自治区行政区域内", "促进口岸经济发展工作以及相关活动"⟩
theorem rule_a60e4d438bfa_2 (e : Evidence) :
    route check_a60e4d438bfa_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a60e4d438bfa_2 e = .yes ∧
      e.matter check_a60e4d438bfa_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a60e4d438bfa_2 e
example : tests check_a60e4d438bfa_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二条（节选）　自治区行政区域内司法鉴定机构、司法鉴定人从事司法鉴定活动及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_4a59f2d6ac94_2 : Rule :=
  ⟨.area, "自治区行政区域内", "司法鉴定机构、司法鉴定人从事司法鉴定活动及其监督管理"⟩
theorem rule_4a59f2d6ac94_2 (e : Evidence) :
    route check_4a59f2d6ac94_2 e = .matches ↔ e.sameVersion = true ∧ gate check_4a59f2d6ac94_2 e = .yes ∧
      e.matter check_4a59f2d6ac94_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_4a59f2d6ac94_2 e
example : tests check_4a59f2d6ac94_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二条（节选）　自治区行政区域内坎儿井的保护、传承和利用等活动，适用本条例。
地域边界与适用事项比对
-/
def check_b4af8d981ad3_2 : Rule :=
  ⟨.area, "自治区行政区域内", "坎儿井的保护、传承和利用等活动"⟩
theorem rule_b4af8d981ad3_2 (e : Evidence) :
    route check_b4af8d981ad3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b4af8d981ad3_2 e = .yes ∧
      e.matter check_b4af8d981ad3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b4af8d981ad3_2 e
example : tests check_b4af8d981ad3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二条（节选）　自治区城市规划区内国有土地上的房屋权属登记，适用本条例。
地域边界与适用事项比对
-/
def check_9305dbd0e8f0_2 : Rule :=
  ⟨.area, "自治区城市规划区内", "国有土地上的房屋权属登记"⟩
theorem rule_9305dbd0e8f0_2 (e : Evidence) :
    route check_9305dbd0e8f0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9305dbd0e8f0_2 e = .yes ∧
      e.matter check_9305dbd0e8f0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9305dbd0e8f0_2 e
example : tests check_9305dbd0e8f0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二条（节选）　在自治区行政区域内从事城镇供热规划、设计、建设、经营、维护、用热以及相关监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_ce80f8961a30_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事城镇供热规划、设计、建设、经营、维护、用热以及相关监督管理活动"⟩
theorem rule_ce80f8961a30_2 (e : Evidence) :
    route check_ce80f8961a30_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ce80f8961a30_2 e = .yes ∧
      e.matter check_ce80f8961a30_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ce80f8961a30_2 e
example : tests check_ce80f8961a30_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二条（节选）　本条例适用于自治区行政区域内城镇生活垃圾的管理活动。
地域边界与适用事项比对
-/
def check_75d4392dc205_2 : Rule :=
  ⟨.area, "自治区行政区域内", "城镇生活垃圾的管理活动"⟩
theorem rule_75d4392dc205_2 (e : Evidence) :
    route check_75d4392dc205_2 e = .matches ↔ e.sameVersion = true ∧ gate check_75d4392dc205_2 e = .yes ∧
      e.matter check_75d4392dc205_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_75d4392dc205_2 e
example : tests check_75d4392dc205_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二条（节选）　本条例适用于自治区行政区域内大气污染防治及其监督管理活动。
地域边界与适用事项比对
-/
def check_651d17aa03ad_2 : Rule :=
  ⟨.area, "自治区行政区域内", "大气污染防治及其监督管理活动"⟩
theorem rule_651d17aa03ad_2 (e : Evidence) :
    route check_651d17aa03ad_2 e = .matches ↔ e.sameVersion = true ∧ gate check_651d17aa03ad_2 e = .yes ∧
      e.matter check_651d17aa03ad_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_651d17aa03ad_2 e
example : tests check_651d17aa03ad_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二条（节选）　自治区行政区域内的宗教事务及相关活动适用本条例。
地域边界与适用事项比对
-/
def check_bffa01816302_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "宗教事务及相关活动"⟩
theorem rule_bffa01816302_2 (e : Evidence) :
    route check_bffa01816302_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bffa01816302_2 e = .yes ∧
      e.matter check_bffa01816302_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bffa01816302_2 e
example : tests check_bffa01816302_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二条（节选）　本办法适用于自治区行政区域内促进中小企业发展的活动。
地域边界与适用事项比对
-/
def check_161f631e2ab9_2 : Rule :=
  ⟨.area, "自治区行政区域内", "促进中小企业发展的活动"⟩
theorem rule_161f631e2ab9_2 (e : Evidence) :
    route check_161f631e2ab9_2 e = .matches ↔ e.sameVersion = true ∧ gate check_161f631e2ab9_2 e = .yes ∧
      e.matter check_161f631e2ab9_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_161f631e2ab9_2 e
example : tests check_161f631e2ab9_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二条（节选）　本办法适用于自治区行政区域内科技成果转化及其相关活动。
地域边界与适用事项比对
-/
def check_949a73e321a1_2 : Rule :=
  ⟨.area, "自治区行政区域内", "科技成果转化及其相关活动"⟩
theorem rule_949a73e321a1_2 (e : Evidence) :
    route check_949a73e321a1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_949a73e321a1_2 e = .yes ∧
      e.matter check_949a73e321a1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_949a73e321a1_2 e
example : tests check_949a73e321a1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二条（节选）　在自治区行政区域内从事农产品生产、经营以及与农产品质量安全相关的活动，适用本办法。
地域边界与适用事项比对
-/
def check_45f2a7fda67e_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事农产品生产、经营以及与农产品质量安全相关的活动"⟩
theorem rule_45f2a7fda67e_2 (e : Evidence) :
    route check_45f2a7fda67e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_45f2a7fda67e_2 e = .yes ∧
      e.matter check_45f2a7fda67e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_45f2a7fda67e_2 e
example : tests check_45f2a7fda67e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二条（节选）　本办法适用于自治区行政区域内农民专业合作社的设立、运行以及相关指导、扶持和服务等活动。
地域边界与适用事项比对
-/
def check_1bb28c7ffae0_2 : Rule :=
  ⟨.area, "自治区行政区域内", "农民专业合作社的设立、运行以及相关指导、扶持和服务等活动"⟩
theorem rule_1bb28c7ffae0_2 (e : Evidence) :
    route check_1bb28c7ffae0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_1bb28c7ffae0_2 e = .yes ∧
      e.matter check_1bb28c7ffae0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_1bb28c7ffae0_2 e
example : tests check_1bb28c7ffae0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二条（节选）　本办法适用于自治区行政区域内的国家安全工作和涉及国家安全的活动。
地域边界与适用事项比对
-/
def check_3eae60db6476_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "国家安全工作和涉及国家安全的活动"⟩
theorem rule_3eae60db6476_2 (e : Evidence) :
    route check_3eae60db6476_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3eae60db6476_2 e = .yes ∧
      e.matter check_3eae60db6476_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3eae60db6476_2 e
example : tests check_3eae60db6476_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二条（节选）　自治区行政区域内促进就业及其相关服务管理活动，适用本办法。
地域边界与适用事项比对
-/
def check_b55d1ba6d076_2 : Rule :=
  ⟨.area, "自治区行政区域内", "促进就业及其相关服务管理活动"⟩
theorem rule_b55d1ba6d076_2 (e : Evidence) :
    route check_b55d1ba6d076_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b55d1ba6d076_2 e = .yes ∧
      e.matter check_b55d1ba6d076_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b55d1ba6d076_2 e
example : tests check_b55d1ba6d076_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二条（节选）　本办法适用于自治区行政区域内文物的保护、管理和利用。
地域边界与适用事项比对
-/
def check_65f87b0c8753_2 : Rule :=
  ⟨.area, "自治区行政区域内", "文物的保护、管理和利用"⟩
theorem rule_65f87b0c8753_2 (e : Evidence) :
    route check_65f87b0c8753_2 e = .matches ↔ e.sameVersion = true ∧ gate check_65f87b0c8753_2 e = .yes ∧
      e.matter check_65f87b0c8753_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_65f87b0c8753_2 e
example : tests check_65f87b0c8753_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二条（节选）　自治区行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动，适用本办法。
地域边界与适用事项比对
-/
def check_0a95932082e7_2 : Rule :=
  ⟨.area, "自治区行政区域内", "从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动"⟩
theorem rule_0a95932082e7_2 (e : Evidence) :
    route check_0a95932082e7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0a95932082e7_2 e = .yes ∧
      e.matter check_0a95932082e7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0a95932082e7_2 e
example : tests check_0a95932082e7_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二条（节选）　在自治区行政区域内开发、利用、节约、保护、管理水资源，防治水害，适用本办法。
地域边界与适用事项比对
-/
def check_c4b4ccb13a8e_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "开发、利用、节约、保护、管理水资源，防治水害"⟩
theorem rule_c4b4ccb13a8e_2 (e : Evidence) :
    route check_c4b4ccb13a8e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_c4b4ccb13a8e_2 e = .yes ∧
      e.matter check_c4b4ccb13a8e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c4b4ccb13a8e_2 e
example : tests check_c4b4ccb13a8e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二条（节选）　在自治区行政区域内从事煤炭生产、经营活动及其监督管理，适用本办法。
地域边界与适用事项比对
-/
def check_c204dc3959b8_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事煤炭生产、经营活动及其监督管理"⟩
theorem rule_c204dc3959b8_2 (e : Evidence) :
    route check_c204dc3959b8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_c204dc3959b8_2 e = .yes ∧
      e.matter check_c204dc3959b8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c204dc3959b8_2 e
example : tests check_c204dc3959b8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二条（节选）　在自治区行政区域内进行节约能源（以下简称节能）管理，生产、使用能源和开发、利用节能技术等活动，适用本办法。
地域边界与适用事项比对
-/
def check_9c5d8ecfc70d_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "进行节约能源（以下简称节能）管理，生产、使用能源和开发、利用节能技术等活动"⟩
theorem rule_9c5d8ecfc70d_2 (e : Evidence) :
    route check_9c5d8ecfc70d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9c5d8ecfc70d_2 e = .yes ∧
      e.matter check_9c5d8ecfc70d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9c5d8ecfc70d_2 e
example : tests check_9c5d8ecfc70d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二条（节选）　自治区行政区域内家庭教育的实施、指导、支持、服务等活动，适用本条例。
地域边界与适用事项比对
-/
def check_fc88c3d63b66_2 : Rule :=
  ⟨.area, "自治区行政区域内", "家庭教育的实施、指导、支持、服务等活动"⟩
theorem rule_fc88c3d63b66_2 (e : Evidence) :
    route check_fc88c3d63b66_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fc88c3d63b66_2 e = .yes ∧
      e.matter check_fc88c3d63b66_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fc88c3d63b66_2 e
example : tests check_fc88c3d63b66_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三条（节选）　自治区行政区域内平安建设工作，适用本条例。
地域边界与适用事项比对
-/
def check_3daff42bd4b6_3 : Rule :=
  ⟨.area, "自治区行政区域内", "平安建设工作"⟩
theorem rule_3daff42bd4b6_3 (e : Evidence) :
    route check_3daff42bd4b6_3 e = .matches ↔ e.sameVersion = true ∧ gate check_3daff42bd4b6_3 e = .yes ∧
      e.matter check_3daff42bd4b6_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3daff42bd4b6_3 e
example : tests check_3daff42bd4b6_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二条（节选）　在自治区行政区域内数据基础设施建设、资源管理、流通、开发应用以及安全管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_2f1dadf24251_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "数据基础设施建设、资源管理、流通、开发应用以及安全管理等活动"⟩
theorem rule_2f1dadf24251_2 (e : Evidence) :
    route check_2f1dadf24251_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2f1dadf24251_2 e = .yes ∧
      e.matter check_2f1dadf24251_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2f1dadf24251_2 e
example : tests check_2f1dadf24251_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二条（节选）　本条例适用于自治区行政区域内促进旅游业发展的规划引导、产业扶持、业态培育和服务管理等活动。
地域边界与适用事项比对
-/
def check_75d03c0d81c4_2 : Rule :=
  ⟨.area, "自治区行政区域内", "促进旅游业发展的规划引导、产业扶持、业态培育和服务管理等活动"⟩
theorem rule_75d03c0d81c4_2 (e : Evidence) :
    route check_75d03c0d81c4_2 e = .matches ↔ e.sameVersion = true ∧ gate check_75d03c0d81c4_2 e = .yes ∧
      e.matter check_75d03c0d81c4_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_75d03c0d81c4_2 e
example : tests check_75d03c0d81c4_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二条（节选）　自治区行政区域内棉花种植、采收、收购、加工、销售、承储等生产经营活动及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_f236b964ad48_2 : Rule :=
  ⟨.area, "自治区行政区域内", "棉花种植、采收、收购、加工、销售、承储等生产经营活动及其监督管理"⟩
theorem rule_f236b964ad48_2 (e : Evidence) :
    route check_f236b964ad48_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f236b964ad48_2 e = .yes ∧
      e.matter check_f236b964ad48_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f236b964ad48_2 e
example : tests check_f236b964ad48_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二条（节选）　自治区行政区域内民族团结进步事业各项工作适用本条例。
地域边界与适用事项比对
-/
def check_8a20a2d4bd7c_2 : Rule :=
  ⟨.area, "自治区行政区域内", "民族团结进步事业各项工作"⟩
theorem rule_8a20a2d4bd7c_2 (e : Evidence) :
    route check_8a20a2d4bd7c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8a20a2d4bd7c_2 e = .yes ∧
      e.matter check_8a20a2d4bd7c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8a20a2d4bd7c_2 e
example : tests check_8a20a2d4bd7c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二条（节选）　在自治区行政区域内从事气候资源保护和开发利用等活动，适用本条例。
地域边界与适用事项比对
-/
def check_23e9330b4222_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事气候资源保护和开发利用等活动"⟩
theorem rule_23e9330b4222_2 (e : Evidence) :
    route check_23e9330b4222_2 e = .matches ↔ e.sameVersion = true ∧ gate check_23e9330b4222_2 e = .yes ∧
      e.matter check_23e9330b4222_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_23e9330b4222_2 e
example : tests check_23e9330b4222_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二条（节选）　本条例适用于自治区行政区域内法治宣传教育活动。
地域边界与适用事项比对
-/
def check_ac328a986f09_2 : Rule :=
  ⟨.area, "自治区行政区域内", "法治宣传教育活动"⟩
theorem rule_ac328a986f09_2 (e : Evidence) :
    route check_ac328a986f09_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ac328a986f09_2 e = .yes ∧
      e.matter check_ac328a986f09_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ac328a986f09_2 e
example : tests check_ac328a986f09_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二条（节选）　在自治区行政区域内开展爱国卫生及其监督管理工作，适用本条例。
地域边界与适用事项比对
-/
def check_a50b22545b23_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "开展爱国卫生及其监督管理工作"⟩
theorem rule_a50b22545b23_2 (e : Evidence) :
    route check_a50b22545b23_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a50b22545b23_2 e = .yes ∧
      e.matter check_a50b22545b23_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a50b22545b23_2 e
example : tests check_a50b22545b23_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第二条（节选）　本条例适用于自治区行政区域内玛纳斯非物质文化遗产的保护、利用和管理。
地域边界与适用事项比对
-/
def check_f1681b35eb3d_2 : Rule :=
  ⟨.area, "自治区行政区域内", "玛纳斯非物质文化遗产的保护、利用和管理"⟩
theorem rule_f1681b35eb3d_2 (e : Evidence) :
    route check_f1681b35eb3d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f1681b35eb3d_2 e = .yes ∧
      e.matter check_f1681b35eb3d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f1681b35eb3d_2 e
example : tests check_f1681b35eb3d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三条（节选）　本条例适用于自治区行政区域内的环境保护以及相关监督管理活动。
地域边界与适用事项比对
-/
def check_b58c4cce1097_3 : Rule :=
  ⟨.area, "自治区行政区域内的", "环境保护以及相关监督管理活动"⟩
theorem rule_b58c4cce1097_3 (e : Evidence) :
    route check_b58c4cce1097_3 e = .matches ↔ e.sameVersion = true ∧ gate check_b58c4cce1097_3 e = .yes ∧
      e.matter check_b58c4cce1097_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b58c4cce1097_3 e
example : tests check_b58c4cce1097_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第二条（节选）　本规定适用于自治区行政区域内对依法取得矿产资源勘查许可证的探矿权人勘查投入的监督管理。
地域边界与适用事项比对
-/
def check_55eebc574f1b_2 : Rule :=
  ⟨.area, "自治区行政区域内", "对依法取得矿产资源勘查许可证的探矿权人勘查投入的监督管理"⟩
theorem rule_55eebc574f1b_2 (e : Evidence) :
    route check_55eebc574f1b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_55eebc574f1b_2 e = .yes ∧
      e.matter check_55eebc574f1b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_55eebc574f1b_2 e
example : tests check_55eebc574f1b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二条（节选）　自治区行政区域内科学技术协会（以下简称科协）的组织建设、工作开展以及相关服务保障等活动适用本条例。
地域边界与适用事项比对
-/
def check_ea2f880d44ee_2 : Rule :=
  ⟨.area, "自治区行政区域内", "科学技术协会（以下简称科协）的组织建设、工作开展以及相关服务保障等活动"⟩
theorem rule_ea2f880d44ee_2 (e : Evidence) :
    route check_ea2f880d44ee_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ea2f880d44ee_2 e = .yes ∧
      e.matter check_ea2f880d44ee_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ea2f880d44ee_2 e
example : tests check_ea2f880d44ee_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第三条（节选）　在自治区行政区域内开展科普工作，适用本条例。
地域边界与适用事项比对
-/
def check_48693efb5448_3 : Rule :=
  ⟨.area, "在自治区行政区域内", "开展科普工作"⟩
theorem rule_48693efb5448_3 (e : Evidence) :
    route check_48693efb5448_3 e = .matches ↔ e.sameVersion = true ∧ gate check_48693efb5448_3 e = .yes ∧
      e.matter check_48693efb5448_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_48693efb5448_3 e
example : tests check_48693efb5448_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二条（节选）　自治区行政区域内网络文明建设以及相关服务管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_d5b18d4c8fee_2 : Rule :=
  ⟨.area, "自治区行政区域内", "网络文明建设以及相关服务管理活动"⟩
theorem rule_d5b18d4c8fee_2 (e : Evidence) :
    route check_d5b18d4c8fee_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d5b18d4c8fee_2 e = .yes ∧
      e.matter check_d5b18d4c8fee_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d5b18d4c8fee_2 e
example : tests check_d5b18d4c8fee_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三条（节选）　本条例适用于自治区行政区域内老年人权益保障及其有关工作。
地域边界与适用事项比对
-/
def check_5483536fd485_3 : Rule :=
  ⟨.area, "自治区行政区域内", "老年人权益保障及其有关工作"⟩
theorem rule_5483536fd485_3 (e : Evidence) :
    route check_5483536fd485_3 e = .matches ↔ e.sameVersion = true ∧ gate check_5483536fd485_3 e = .yes ∧
      e.matter check_5483536fd485_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5483536fd485_3 e
example : tests check_5483536fd485_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二条（节选）　本条例适用于自治区行政区域内的企业事业单位及社会组织。
地域边界与适用事项比对
-/
def check_f5bd4de48afe_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "企业事业单位及社会组织"⟩
theorem rule_f5bd4de48afe_2 (e : Evidence) :
    route check_f5bd4de48afe_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f5bd4de48afe_2 e = .yes ∧
      e.matter check_f5bd4de48afe_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f5bd4de48afe_2 e
example : tests check_f5bd4de48afe_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二条（节选）　本条例适用于自治区行政区域内艾滋病防治及其监督管理工作。
地域边界与适用事项比对
-/
def check_ff72401dd178_2 : Rule :=
  ⟨.area, "自治区行政区域内", "艾滋病防治及其监督管理工作"⟩
theorem rule_ff72401dd178_2 (e : Evidence) :
    route check_ff72401dd178_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ff72401dd178_2 e = .yes ∧
      e.matter check_ff72401dd178_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ff72401dd178_2 e
example : tests check_ff72401dd178_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二条（节选）　本条例适用于自治区行政区域内的行政执法监督工作。
地域边界与适用事项比对
-/
def check_a1852eeacfb2_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "行政执法监督工作"⟩
theorem rule_a1852eeacfb2_2 (e : Evidence) :
    route check_a1852eeacfb2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a1852eeacfb2_2 e = .yes ∧
      e.matter check_a1852eeacfb2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a1852eeacfb2_2 e
example : tests check_a1852eeacfb2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二条（节选）　本条例适用于自治区行政区域内产品质量、工程质量和服务质量的促进活动。
地域边界与适用事项比对
-/
def check_a65e1a4bdf0d_2 : Rule :=
  ⟨.area, "自治区行政区域内", "产品质量、工程质量和服务质量的促进活动"⟩
theorem rule_a65e1a4bdf0d_2 (e : Evidence) :
    route check_a65e1a4bdf0d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a65e1a4bdf0d_2 e = .yes ∧
      e.matter check_a65e1a4bdf0d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a65e1a4bdf0d_2 e
example : tests check_a65e1a4bdf0d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二条（节选）　自治区行政区域内邮政业规划、建设、服务、安全保障和监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_2a37d639f7de_2 : Rule :=
  ⟨.area, "自治区行政区域内", "邮政业规划、建设、服务、安全保障和监督管理"⟩
theorem rule_2a37d639f7de_2 (e : Evidence) :
    route check_2a37d639f7de_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2a37d639f7de_2 e = .yes ∧
      e.matter check_2a37d639f7de_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2a37d639f7de_2 e
example : tests check_2a37d639f7de_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第二条（节选）　自治区行政区域内防范和惩治网络传播虚假信息活动，适用本条例。
地域边界与适用事项比对
-/
def check_9f36dea8153e_2 : Rule :=
  ⟨.area, "自治区行政区域内", "防范和惩治网络传播虚假信息活动"⟩
theorem rule_9f36dea8153e_2 (e : Evidence) :
    route check_9f36dea8153e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9f36dea8153e_2 e = .yes ∧
      e.matter check_9f36dea8153e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9f36dea8153e_2 e
example : tests check_9f36dea8153e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二条（节选）　自治区行政区域内的企业、事业单位、社会组织（以下统称用人单位）和与之形成劳动关系的职工（以下统称职工方）开展集体协商及其监督检查和争议处理，适用本条例。
地域边界与适用事项比对
-/
def check_505ecf508649_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "企业、事业单位、社会组织（以下统称用人单位）和与之形成劳动关系的职工（以下统称职工方）开展集体协商及其监督检查和争议处理"⟩
theorem rule_505ecf508649_2 (e : Evidence) :
    route check_505ecf508649_2 e = .matches ↔ e.sameVersion = true ∧ gate check_505ecf508649_2 e = .yes ∧
      e.matter check_505ecf508649_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_505ecf508649_2 e
example : tests check_505ecf508649_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二条（节选）　本条例适用于自治区行政区域内的私营企业、外商投资企业（以下简称企业）及其工会组织。
地域边界与适用事项比对
-/
def check_f13fb516ab1d_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "私营企业、外商投资企业（以下简称企业）及其工会组织"⟩
theorem rule_f13fb516ab1d_2 (e : Evidence) :
    route check_f13fb516ab1d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f13fb516ab1d_2 e = .yes ∧
      e.matter check_f13fb516ab1d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f13fb516ab1d_2 e
example : tests check_f13fb516ab1d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二条（节选）　本条例适用于自治区行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营及其监督管理活动。
地域边界与适用事项比对
-/
def check_60dd0b435128_2 : Rule :=
  ⟨.area, "自治区行政区域内", "食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营及其监督管理活动"⟩
theorem rule_60dd0b435128_2 (e : Evidence) :
    route check_60dd0b435128_2 e = .matches ↔ e.sameVersion = true ∧ gate check_60dd0b435128_2 e = .yes ∧
      e.matter check_60dd0b435128_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_60dd0b435128_2 e
example : tests check_60dd0b435128_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二条（节选）　自治区行政区域内高速公路的规划、建设、养护、运营、使用、管理和服务及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_da3c012ad40b_2 : Rule :=
  ⟨.area, "自治区行政区域内", "高速公路的规划、建设、养护、运营、使用、管理和服务及其相关活动"⟩
theorem rule_da3c012ad40b_2 (e : Evidence) :
    route check_da3c012ad40b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_da3c012ad40b_2 e = .yes ∧
      e.matter check_da3c012ad40b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_da3c012ad40b_2 e
example : tests check_da3c012ad40b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
