import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二条（节选）　本条例适用于自治区行政区域内乡村振兴促进活动。
地域边界与适用事项比对
-/
def check_c19e42ea53c4_2 : Rule :=
  ⟨.area, "自治区行政区域内", "乡村振兴促进活动"⟩
theorem rule_c19e42ea53c4_2 (e : Evidence) :
    route check_c19e42ea53c4_2 e = .matches ↔ e.sameVersion = true ∧ gate check_c19e42ea53c4_2 e = .yes ∧
      e.matter check_c19e42ea53c4_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c19e42ea53c4_2 e
example : tests check_c19e42ea53c4_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二条（节选）　自治区行政区域内交通运输综合行政执法及其监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_8c9d85b768dd_2 : Rule :=
  ⟨.area, "自治区行政区域内", "交通运输综合行政执法及其监督管理等活动"⟩
theorem rule_8c9d85b768dd_2 (e : Evidence) :
    route check_8c9d85b768dd_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8c9d85b768dd_2 e = .yes ∧
      e.matter check_8c9d85b768dd_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8c9d85b768dd_2 e
example : tests check_8c9d85b768dd_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二条（节选）　本条例适用于自治区行政区域内的人民调解活动。
地域边界与适用事项比对
-/
def check_ccf5c4647fde_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "人民调解活动"⟩
theorem rule_ccf5c4647fde_2 (e : Evidence) :
    route check_ccf5c4647fde_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ccf5c4647fde_2 e = .yes ∧
      e.matter check_ccf5c4647fde_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ccf5c4647fde_2 e
example : tests check_ccf5c4647fde_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二条（节选）　自治区行政区域内发生的价格行为及其监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_3496d91579d0_2 : Rule :=
  ⟨.area, "自治区行政区域内", "发生的价格行为及其监督管理活动"⟩
theorem rule_3496d91579d0_2 (e : Evidence) :
    route check_3496d91579d0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3496d91579d0_2 e = .yes ∧
      e.matter check_3496d91579d0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3496d91579d0_2 e
example : tests check_3496d91579d0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二条（节选）　自治区行政区域内优化营商环境工作适用本条例。
地域边界与适用事项比对
-/
def check_5c38f80eb4a8_2 : Rule :=
  ⟨.area, "自治区行政区域内", "优化营商环境工作"⟩
theorem rule_5c38f80eb4a8_2 (e : Evidence) :
    route check_5c38f80eb4a8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5c38f80eb4a8_2 e = .yes ∧
      e.matter check_5c38f80eb4a8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5c38f80eb4a8_2 e
example : tests check_5c38f80eb4a8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二条（节选）　自治区行政区域内开展体育活动、促进体育发展及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_d998ad322815_2 : Rule :=
  ⟨.area, "自治区行政区域内", "开展体育活动、促进体育发展及其监督管理"⟩
theorem rule_d998ad322815_2 (e : Evidence) :
    route check_d998ad322815_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d998ad322815_2 e = .yes ∧
      e.matter check_d998ad322815_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d998ad322815_2 e
example : tests check_d998ad322815_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二条（节选）　自治区行政区域内供电、用电及其相关管理活动适用本条例。
地域边界与适用事项比对
-/
def check_83a6481c4672_2 : Rule :=
  ⟨.area, "自治区行政区域内", "供电、用电及其相关管理活动"⟩
theorem rule_83a6481c4672_2 (e : Evidence) :
    route check_83a6481c4672_2 e = .matches ↔ e.sameVersion = true ∧ gate check_83a6481c4672_2 e = .yes ∧
      e.matter check_83a6481c4672_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_83a6481c4672_2 e
example : tests check_83a6481c4672_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二条（节选）　本条例适用于自治区行政区域内的科技成果转化及其相关活动。
地域边界与适用事项比对
-/
def check_5b27dbb86639_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "科技成果转化及其相关活动"⟩
theorem rule_5b27dbb86639_2 (e : Evidence) :
    route check_5b27dbb86639_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5b27dbb86639_2 e = .yes ∧
      e.matter check_5b27dbb86639_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5b27dbb86639_2 e
example : tests check_5b27dbb86639_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二条（节选）　本条例适用于自治区行政区域内全民阅读促进、服务和保障等活动。
地域边界与适用事项比对
-/
def check_3627bc34ca93_2 : Rule :=
  ⟨.area, "自治区行政区域内", "全民阅读促进、服务和保障等活动"⟩
theorem rule_3627bc34ca93_2 (e : Evidence) :
    route check_3627bc34ca93_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3627bc34ca93_2 e = .yes ∧
      e.matter check_3627bc34ca93_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3627bc34ca93_2 e
example : tests check_3627bc34ca93_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二条（节选）　本条例适用于自治区行政区域内公共文化服务的提供、保障以及相应的管理等活动。
地域边界与适用事项比对
-/
def check_c500cf2f13d9_2 : Rule :=
  ⟨.area, "自治区行政区域内", "公共文化服务的提供、保障以及相应的管理等活动"⟩
theorem rule_c500cf2f13d9_2 (e : Evidence) :
    route check_c500cf2f13d9_2 e = .matches ↔ e.sameVersion = true ∧ gate check_c500cf2f13d9_2 e = .yes ∧
      e.matter check_c500cf2f13d9_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c500cf2f13d9_2 e
example : tests check_c500cf2f13d9_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二条（节选）　本条例适用于本自治区行政区域内公证以及与公证有关的活动。
地域边界与适用事项比对
-/
def check_84a55c1379d8_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "公证以及与公证有关的活动"⟩
theorem rule_84a55c1379d8_2 (e : Evidence) :
    route check_84a55c1379d8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_84a55c1379d8_2 e = .yes ∧
      e.matter check_84a55c1379d8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_84a55c1379d8_2 e
example : tests check_84a55c1379d8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二条（节选）　本条例适用于自治区行政区域内国道、省道、县道和乡道的路政管理。
地域边界与适用事项比对
-/
def check_1db3dfbe6d54_2 : Rule :=
  ⟨.area, "自治区行政区域内", "国道、省道、县道和乡道的路政管理"⟩
theorem rule_1db3dfbe6d54_2 (e : Evidence) :
    route check_1db3dfbe6d54_2 e = .matches ↔ e.sameVersion = true ∧ gate check_1db3dfbe6d54_2 e = .yes ∧
      e.matter check_1db3dfbe6d54_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_1db3dfbe6d54_2 e
example : tests check_1db3dfbe6d54_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二条（节选）　本条例适用于自治区行政区域内的养老服务及其监督管理工作。
地域边界与适用事项比对
-/
def check_89febef5e369_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "养老服务及其监督管理工作"⟩
theorem rule_89febef5e369_2 (e : Evidence) :
    route check_89febef5e369_2 e = .matches ↔ e.sameVersion = true ∧ gate check_89febef5e369_2 e = .yes ∧
      e.matter check_89febef5e369_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_89febef5e369_2 e
example : tests check_89febef5e369_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二条（节选）　自治区行政区域内农村公路的规划、建设、养护、管理和运营，适用本条例。
地域边界与适用事项比对
-/
def check_3fc55f51e8dd_2 : Rule :=
  ⟨.area, "自治区行政区域内", "农村公路的规划、建设、养护、管理和运营"⟩
theorem rule_3fc55f51e8dd_2 (e : Evidence) :
    route check_3fc55f51e8dd_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3fc55f51e8dd_2 e = .yes ∧
      e.matter check_3fc55f51e8dd_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3fc55f51e8dd_2 e
example : tests check_3fc55f51e8dd_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第三条（节选）　凡在自治区行政区域内以农村集体经济组织或者村民委员会为发包方与承包者签订的承包合同，均适用本条例。
地域边界与适用事项比对
-/
def check_5a3e4f3f5065_3 : Rule :=
  ⟨.area, "凡在自治区行政区域内", "以农村集体经济组织或者村民委员会为发包方与承包者签订的承包合同"⟩
theorem rule_5a3e4f3f5065_3 (e : Evidence) :
    route check_5a3e4f3f5065_3 e = .matches ↔ e.sameVersion = true ∧ gate check_5a3e4f3f5065_3 e = .yes ∧
      e.matter check_5a3e4f3f5065_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5a3e4f3f5065_3 e
example : tests check_5a3e4f3f5065_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二条（节选）　自治区行政区域内促进创业和就业及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_5f8ced0e476d_2 : Rule :=
  ⟨.area, "自治区行政区域内", "促进创业和就业及其相关活动"⟩
theorem rule_5f8ced0e476d_2 (e : Evidence) :
    route check_5f8ced0e476d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5f8ced0e476d_2 e = .yes ∧
      e.matter check_5f8ced0e476d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5f8ced0e476d_2 e
example : tests check_5f8ced0e476d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二条（节选）　自治区行政区域内国土空间规划的制定、修改、实施以及监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_2621b1950e60_2 : Rule :=
  ⟨.area, "自治区行政区域内", "国土空间规划的制定、修改、实施以及监督管理等活动"⟩
theorem rule_2621b1950e60_2 (e : Evidence) :
    route check_2621b1950e60_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2621b1950e60_2 e = .yes ∧
      e.matter check_2621b1950e60_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2621b1950e60_2 e
example : tests check_2621b1950e60_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二条（节选）　本条例适用于自治区行政区域内土地的保护、开发、利用及其监督管理活动。
地域边界与适用事项比对
-/
def check_ff1f1d0a0ad6_2 : Rule :=
  ⟨.area, "自治区行政区域内", "土地的保护、开发、利用及其监督管理活动"⟩
theorem rule_ff1f1d0a0ad6_2 (e : Evidence) :
    route check_ff1f1d0a0ad6_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ff1f1d0a0ad6_2 e = .yes ∧
      e.matter check_ff1f1d0a0ad6_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ff1f1d0a0ad6_2 e
example : tests check_ff1f1d0a0ad6_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二条（节选）　本条例适用于自治区行政区域内土壤污染防治及相关活动。
地域边界与适用事项比对
-/
def check_92d345c53998_2 : Rule :=
  ⟨.area, "自治区行政区域内", "土壤污染防治及相关活动"⟩
theorem rule_92d345c53998_2 (e : Evidence) :
    route check_92d345c53998_2 e = .matches ↔ e.sameVersion = true ∧ gate check_92d345c53998_2 e = .yes ∧
      e.matter check_92d345c53998_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_92d345c53998_2 e
example : tests check_92d345c53998_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二条（节选）　自治区行政区域内地方储备粮计划、储存、轮换、动用和监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_1fdda9137c3d_2 : Rule :=
  ⟨.area, "自治区行政区域内", "地方储备粮计划、储存、轮换、动用和监督管理等活动"⟩
theorem rule_1fdda9137c3d_2 (e : Evidence) :
    route check_1fdda9137c3d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_1fdda9137c3d_2 e = .yes ∧
      e.matter check_1fdda9137c3d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_1fdda9137c3d_2 e
example : tests check_1fdda9137c3d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二条（节选）　自治区行政区域内城镇地下管线的规划、建设、运行维护和管理，适用本条例。
地域边界与适用事项比对
-/
def check_fbf0b50c0bdb_2 : Rule :=
  ⟨.area, "自治区行政区域内", "城镇地下管线的规划、建设、运行维护和管理"⟩
theorem rule_fbf0b50c0bdb_2 (e : Evidence) :
    route check_fbf0b50c0bdb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fbf0b50c0bdb_2 e = .yes ∧
      e.matter check_fbf0b50c0bdb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fbf0b50c0bdb_2 e
example : tests check_fbf0b50c0bdb_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二条（节选）　本条例适用于自治区行政区域内大气污染的防治及其监督管理。
地域边界与适用事项比对
-/
def check_693667c12bda_2 : Rule :=
  ⟨.area, "自治区行政区域内", "大气污染的防治及其监督管理"⟩
theorem rule_693667c12bda_2 (e : Evidence) :
    route check_693667c12bda_2 e = .matches ↔ e.sameVersion = true ∧ gate check_693667c12bda_2 e = .yes ∧
      e.matter check_693667c12bda_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_693667c12bda_2 e
example : tests check_693667c12bda_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二条（节选）　在自治区行政区域内从事奶牛养殖、生鲜乳收购与销售、乳制品生产经营、饲草生产等奶产业发展相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_ebafe9aca48f_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事奶牛养殖、生鲜乳收购与销售、乳制品生产经营、饲草生产等奶产业发展相关活动"⟩
theorem rule_ebafe9aca48f_2 (e : Evidence) :
    route check_ebafe9aca48f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ebafe9aca48f_2 e = .yes ∧
      e.matter check_ebafe9aca48f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ebafe9aca48f_2 e
example : tests check_ebafe9aca48f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二条（节选）　自治区行政区域内的妇女权益保障活动适用本条例。
地域边界与适用事项比对
-/
def check_16696bd43dac_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "妇女权益保障活动"⟩
theorem rule_16696bd43dac_2 (e : Evidence) :
    route check_16696bd43dac_2 e = .matches ↔ e.sameVersion = true ∧ gate check_16696bd43dac_2 e = .yes ∧
      e.matter check_16696bd43dac_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_16696bd43dac_2 e
example : tests check_16696bd43dac_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二条（节选）　本条例适用于自治区行政区域内宗教事务及其管理活动。
地域边界与适用事项比对
-/
def check_cb084507879e_2 : Rule :=
  ⟨.area, "自治区行政区域内", "宗教事务及其管理活动"⟩
theorem rule_cb084507879e_2 (e : Evidence) :
    route check_cb084507879e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_cb084507879e_2 e = .yes ∧
      e.matter check_cb084507879e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_cb084507879e_2 e
example : tests check_cb084507879e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二条（节选）　在自治区行政区域内从事农产品生产经营、监督管理以及其他与农产品质量安全有关的活动，适用本办法。
地域边界与适用事项比对
-/
def check_06422e514f3a_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事农产品生产经营、监督管理以及其他与农产品质量安全有关的活动"⟩
theorem rule_06422e514f3a_2 (e : Evidence) :
    route check_06422e514f3a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_06422e514f3a_2 e = .yes ∧
      e.matter check_06422e514f3a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_06422e514f3a_2 e
example : tests check_06422e514f3a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二条（节选）　本自治区行政区域内的残疾人保障工作,适用本办法。
地域边界与适用事项比对
-/
def check_fba39083c630_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "残疾人保障工作,"⟩
theorem rule_fba39083c630_2 (e : Evidence) :
    route check_fba39083c630_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fba39083c630_2 e = .yes ∧
      e.matter check_fba39083c630_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fba39083c630_2 e
example : tests check_fba39083c630_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第二条（节选）　在自治区行政区域内从事水土保持及其相关活动，适用本办法。
地域边界与适用事项比对
-/
def check_3d1da0e2e8d2_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事水土保持及其相关活动"⟩
theorem rule_3d1da0e2e8d2_2 (e : Evidence) :
    route check_3d1da0e2e8d2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3d1da0e2e8d2_2 e = .yes ∧
      e.matter check_3d1da0e2e8d2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3d1da0e2e8d2_2 e
example : tests check_3d1da0e2e8d2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二条（节选）　凡在自治区行政区域内开发、利用、节约、保护、管理水资源，防治水害，适用本办法。
地域边界与适用事项比对
-/
def check_0422c44dafe8_2 : Rule :=
  ⟨.area, "凡在自治区行政区域内", "开发、利用、节约、保护、管理水资源，防治水害"⟩
theorem rule_0422c44dafe8_2 (e : Evidence) :
    route check_0422c44dafe8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0422c44dafe8_2 e = .yes ∧
      e.matter check_0422c44dafe8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0422c44dafe8_2 e
example : tests check_0422c44dafe8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二条（节选）　在自治区行政区域内从事节约能源（以下简称节能）和相关管理活动，适用本办法。
地域边界与适用事项比对
-/
def check_cc38368cd389_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事节约能源（以下简称节能）和相关管理活动"⟩
theorem rule_cc38368cd389_2 (e : Evidence) :
    route check_cc38368cd389_2 e = .matches ↔ e.sameVersion = true ∧ gate check_cc38368cd389_2 e = .yes ∧
      e.matter check_cc38368cd389_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_cc38368cd389_2 e
example : tests check_cc38368cd389_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二条（节选）　在自治区行政区域内开展审计监督活动，适用本条例。
地域边界与适用事项比对
-/
def check_4fb2fbdb2a09_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "开展审计监督活动"⟩
theorem rule_4fb2fbdb2a09_2 (e : Evidence) :
    route check_4fb2fbdb2a09_2 e = .matches ↔ e.sameVersion = true ∧ gate check_4fb2fbdb2a09_2 e = .yes ∧
      e.matter check_4fb2fbdb2a09_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_4fb2fbdb2a09_2 e
example : tests check_4fb2fbdb2a09_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二条（节选）　自治区行政区域内从事家庭服务业及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_0a83b2fe9373_2 : Rule :=
  ⟨.area, "自治区行政区域内", "从事家庭服务业及其相关活动"⟩
theorem rule_0a83b2fe9373_2 (e : Evidence) :
    route check_0a83b2fe9373_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0a83b2fe9373_2 e = .yes ∧
      e.matter check_0a83b2fe9373_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0a83b2fe9373_2 e
example : tests check_0a83b2fe9373_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二条（节选）　本条例适用于自治区行政区域内岩画的保护、管理、研究和合理利用活动。
地域边界与适用事项比对
-/
def check_67b64eb1b442_2 : Rule :=
  ⟨.area, "自治区行政区域内", "岩画的保护、管理、研究和合理利用活动"⟩
theorem rule_67b64eb1b442_2 (e : Evidence) :
    route check_67b64eb1b442_2 e = .matches ↔ e.sameVersion = true ∧ gate check_67b64eb1b442_2 e = .yes ∧
      e.matter check_67b64eb1b442_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_67b64eb1b442_2 e
example : tests check_67b64eb1b442_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二条（节选）　在自治区行政区域内从事建设工程造价及其监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_dc8ed44634e3_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事建设工程造价及其监督管理活动"⟩
theorem rule_dc8ed44634e3_2 (e : Evidence) :
    route check_dc8ed44634e3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_dc8ed44634e3_2 e = .yes ∧
      e.matter check_dc8ed44634e3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_dc8ed44634e3_2 e
example : tests check_dc8ed44634e3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二条（节选）　自治区行政区域内引黄古灌区世界灌溉工程遗产的保护、传承和利用活动，适用本条例。
地域边界与适用事项比对
-/
def check_12ea20c4d814_2 : Rule :=
  ⟨.area, "自治区行政区域内", "引黄古灌区世界灌溉工程遗产的保护、传承和利用活动"⟩
theorem rule_12ea20c4d814_2 (e : Evidence) :
    route check_12ea20c4d814_2 e = .matches ↔ e.sameVersion = true ∧ gate check_12ea20c4d814_2 e = .yes ∧
      e.matter check_12ea20c4d814_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_12ea20c4d814_2 e
example : tests check_12ea20c4d814_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二条（节选）　本条例适用于在自治区行政区域内开展的志愿服务以及与志愿服务有关的活动。
地域边界与适用事项比对
-/
def check_2ee503995010_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "开展的志愿服务以及与志愿服务有关的活动"⟩
theorem rule_2ee503995010_2 (e : Evidence) :
    route check_2ee503995010_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2ee503995010_2 e = .yes ∧
      e.matter check_2ee503995010_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2ee503995010_2 e
example : tests check_2ee503995010_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二条（节选）　在自治区行政区域内进行抗旱防汛及其相关监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_d4cfe08f06ad_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "进行抗旱防汛及其相关监督管理活动"⟩
theorem rule_d4cfe08f06ad_2 (e : Evidence) :
    route check_d4cfe08f06ad_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d4cfe08f06ad_2 e = .yes ∧
      e.matter check_d4cfe08f06ad_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d4cfe08f06ad_2 e
example : tests check_d4cfe08f06ad_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第二条（节选）　自治区行政区域内政府非税收入的管理适用本条例。
地域边界与适用事项比对
-/
def check_fbc7bc9088fc_2 : Rule :=
  ⟨.area, "自治区行政区域内", "政府非税收入的管理"⟩
theorem rule_fbc7bc9088fc_2 (e : Evidence) :
    route check_fbc7bc9088fc_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fbc7bc9088fc_2 e = .yes ∧
      e.matter check_fbc7bc9088fc_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fbc7bc9088fc_2 e
example : tests check_fbc7bc9088fc_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第三条（节选）　本自治区行政区域内从事散装水泥、预拌混凝土、预拌砂浆的生产、运输、贮存、使用和监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_d29709da019b_3 : Rule :=
  ⟨.area, "本自治区行政区域内", "从事散装水泥、预拌混凝土、预拌砂浆的生产、运输、贮存、使用和监督管理活动"⟩
theorem rule_d29709da019b_3 (e : Evidence) :
    route check_d29709da019b_3 e = .matches ↔ e.sameVersion = true ∧ gate check_d29709da019b_3 e = .yes ∧
      e.matter check_d29709da019b_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d29709da019b_3 e
example : tests check_d29709da019b_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二条（节选）　自治区行政区域内的数据资源管理、流通交易、发展应用和安全保障等活动，适用本条例。
地域边界与适用事项比对
-/
def check_a517d136b85e_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "数据资源管理、流通交易、发展应用和安全保障等活动"⟩
theorem rule_a517d136b85e_2 (e : Evidence) :
    route check_a517d136b85e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a517d136b85e_2 e = .yes ∧
      e.matter check_a517d136b85e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a517d136b85e_2 e
example : tests check_a517d136b85e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第二条（节选）　本条例适用于自治区行政区域内机动车和非道路移动机械排放污染防治及其监督管理。
地域边界与适用事项比对
-/
def check_5131b4984288_2 : Rule :=
  ⟨.area, "自治区行政区域内", "机动车和非道路移动机械排放污染防治及其监督管理"⟩
theorem rule_5131b4984288_2 (e : Evidence) :
    route check_5131b4984288_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5131b4984288_2 e = .yes ∧
      e.matter check_5131b4984288_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5131b4984288_2 e
example : tests check_5131b4984288_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二条（节选）　在自治区行政区域内从事枸杞种植、生产、加工、销售以及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_acb9fa39af93_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事枸杞种植、生产、加工、销售以及相关活动"⟩
theorem rule_acb9fa39af93_2 (e : Evidence) :
    route check_acb9fa39af93_2 e = .matches ↔ e.sameVersion = true ∧ gate check_acb9fa39af93_2 e = .yes ∧
      e.matter check_acb9fa39af93_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_acb9fa39af93_2 e
example : tests check_acb9fa39af93_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二条（节选）　本行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_ebb54f093d10_2 : Rule :=
  ⟨.area, "本行政区域内", "从事档案收集、整理、保护、利用及其监督管理活动"⟩
theorem rule_ebb54f093d10_2 (e : Evidence) :
    route check_ebb54f093d10_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ebb54f093d10_2 e = .yes ∧
      e.matter check_ebb54f093d10_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ebb54f093d10_2 e
example : tests check_ebb54f093d10_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二条（节选）　本条例适用于自治区行政区域内促进民营经济发展工作。
地域边界与适用事项比对
-/
def check_dd13725a4479_2 : Rule :=
  ⟨.area, "自治区行政区域内", "促进民营经济发展工作"⟩
theorem rule_dd13725a4479_2 (e : Evidence) :
    route check_dd13725a4479_2 e = .matches ↔ e.sameVersion = true ∧ gate check_dd13725a4479_2 e = .yes ∧
      e.matter check_dd13725a4479_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_dd13725a4479_2 e
example : tests check_dd13725a4479_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二条（节选）　本条例适用于自治区行政区域内河流、湖泊、沟渠、水库等地表水体以及地下水体的污染防治。
地域边界与适用事项比对
-/
def check_5481e0afd7a1_2 : Rule :=
  ⟨.area, "自治区行政区域内", "河流、湖泊、沟渠、水库等地表水体以及地下水体的污染防治"⟩
theorem rule_5481e0afd7a1_2 (e : Evidence) :
    route check_5481e0afd7a1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5481e0afd7a1_2 e = .yes ∧
      e.matter check_5481e0afd7a1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5481e0afd7a1_2 e
example : tests check_5481e0afd7a1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二条（节选）　在自治区行政区域内保护、开发、利用、节约和管理水资源，适用本条例。
地域边界与适用事项比对
-/
def check_6c459d7cdb52_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "保护、开发、利用、节约和管理水资源"⟩
theorem rule_6c459d7cdb52_2 (e : Evidence) :
    route check_6c459d7cdb52_2 e = .matches ↔ e.sameVersion = true ∧ gate check_6c459d7cdb52_2 e = .yes ∧
      e.matter check_6c459d7cdb52_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_6c459d7cdb52_2 e
example : tests check_6c459d7cdb52_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二条（节选）　本条例适用于自治区行政区域内生产经营活动中污染物的排放及其监督管理活动。
地域边界与适用事项比对
-/
def check_bed5e5192b3f_2 : Rule :=
  ⟨.area, "自治区行政区域内", "生产经营活动中污染物的排放及其监督管理活动"⟩
theorem rule_bed5e5192b3f_2 (e : Evidence) :
    route check_bed5e5192b3f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bed5e5192b3f_2 e = .yes ∧
      e.matter check_bed5e5192b3f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bed5e5192b3f_2 e
example : tests check_bed5e5192b3f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二条（节选）　本条例适用于自治区行政区域内河流、湖泊、水库、塘坝、人工水道及其水域岸线（以下统称河湖）的管理和保护活动。
地域边界与适用事项比对
-/
def check_2bc87f90eaa3_2 : Rule :=
  ⟨.area, "自治区行政区域内", "河流、湖泊、水库、塘坝、人工水道及其水域岸线（以下统称河湖）的管理和保护活动"⟩
theorem rule_2bc87f90eaa3_2 (e : Evidence) :
    route check_2bc87f90eaa3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2bc87f90eaa3_2 e = .yes ∧
      e.matter check_2bc87f90eaa3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2bc87f90eaa3_2 e
example : tests check_2bc87f90eaa3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二条（节选）　自治区行政区域内开展的爱国卫生及其监督管理工作，适用本条例。
地域边界与适用事项比对
-/
def check_7927c0488fde_2 : Rule :=
  ⟨.area, "自治区行政区域内", "开展的爱国卫生及其监督管理工作"⟩
theorem rule_7927c0488fde_2 (e : Evidence) :
    route check_7927c0488fde_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7927c0488fde_2 e = .yes ∧
      e.matter check_7927c0488fde_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7927c0488fde_2 e
example : tests check_7927c0488fde_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二条（节选）　本条例适用于自治区行政区域内物业服务及其监督管理活动。
地域边界与适用事项比对
-/
def check_165598f092ac_2 : Rule :=
  ⟨.area, "自治区行政区域内", "物业服务及其监督管理活动"⟩
theorem rule_165598f092ac_2 (e : Evidence) :
    route check_165598f092ac_2 e = .matches ↔ e.sameVersion = true ∧ gate check_165598f092ac_2 e = .yes ∧
      e.matter check_165598f092ac_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_165598f092ac_2 e
example : tests check_165598f092ac_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二条（节选）　自治区行政区域内生态保护红线的划定、保护和管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_b3316b2921b1_2 : Rule :=
  ⟨.area, "自治区行政区域内", "生态保护红线的划定、保护和管理等活动"⟩
theorem rule_b3316b2921b1_2 (e : Evidence) :
    route check_b3316b2921b1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b3316b2921b1_2 e = .yes ∧
      e.matter check_b3316b2921b1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b3316b2921b1_2 e
example : tests check_b3316b2921b1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二条（节选）　本条例适用于自治区行政区域内的污染防治、生态保护、绿色低碳发展等生态环境保护相关活动。
地域边界与适用事项比对
-/
def check_9caedf8acae3_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "污染防治、生态保护、绿色低碳发展等生态环境保护相关活动"⟩
theorem rule_9caedf8acae3_2 (e : Evidence) :
    route check_9caedf8acae3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9caedf8acae3_2 e = .yes ∧
      e.matter check_9caedf8acae3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9caedf8acae3_2 e
example : tests check_9caedf8acae3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二条（节选）　自治区行政区域内开展生态环境教育活动，适用本条例。
地域边界与适用事项比对
-/
def check_7edd445f21b1_2 : Rule :=
  ⟨.area, "自治区行政区域内", "开展生态环境教育活动"⟩
theorem rule_7edd445f21b1_2 (e : Evidence) :
    route check_7edd445f21b1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7edd445f21b1_2 e = .yes ∧
      e.matter check_7edd445f21b1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7edd445f21b1_2 e
example : tests check_7edd445f21b1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二条（节选）　在自治区行政区域内从事集中式供水、二次供水、管道直饮水、现制现售饮用水和涉及饮用水卫生安全的产品（以下简称涉水产品）的生产经营及其卫生监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_ab2880f1a728_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事集中式供水、二次供水、管道直饮水、现制现售饮用水和涉及饮用水卫生安全的产品（以下简称涉水产品）的生产经营及其卫生监督管理活动"⟩
theorem rule_ab2880f1a728_2 (e : Evidence) :
    route check_ab2880f1a728_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ab2880f1a728_2 e = .yes ∧
      e.matter check_ab2880f1a728_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ab2880f1a728_2 e
example : tests check_ab2880f1a728_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二条（节选）　自治区行政区域内电动自行车的销售、登记、通行、停放、充电等环节的监督管理，适用本规定。
地域边界与适用事项比对
-/
def check_780393bb079a_2 : Rule :=
  ⟨.area, "自治区行政区域内", "电动自行车的销售、登记、通行、停放、充电等环节的监督管理"⟩
theorem rule_780393bb079a_2 (e : Evidence) :
    route check_780393bb079a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_780393bb079a_2 e = .yes ∧
      e.matter check_780393bb079a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_780393bb079a_2 e
example : tests check_780393bb079a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第二条（节选）　本条例适用于自治区行政区域内眼角膜捐献的登记、接收、分配、使用及其管理活动。
地域边界与适用事项比对
-/
def check_e5bb3bfddc0f_2 : Rule :=
  ⟨.area, "自治区行政区域内", "眼角膜捐献的登记、接收、分配、使用及其管理活动"⟩
theorem rule_e5bb3bfddc0f_2 (e : Evidence) :
    route check_e5bb3bfddc0f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e5bb3bfddc0f_2 e = .yes ∧
      e.matter check_e5bb3bfddc0f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e5bb3bfddc0f_2 e
example : tests check_e5bb3bfddc0f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二条（节选）　自治区行政区域内知识产权保护及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_34823ee79c50_2 : Rule :=
  ⟨.area, "自治区行政区域内", "知识产权保护及相关活动"⟩
theorem rule_34823ee79c50_2 (e : Evidence) :
    route check_34823ee79c50_2 e = .matches ↔ e.sameVersion = true ∧ gate check_34823ee79c50_2 e = .yes ∧
      e.matter check_34823ee79c50_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_34823ee79c50_2 e
example : tests check_34823ee79c50_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二条（节选）　在自治区行政区域内开展社会保障资金审计监督活动，适用本条例。
地域边界与适用事项比对
-/
def check_4cfc2a16b61d_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "开展社会保障资金审计监督活动"⟩
theorem rule_4cfc2a16b61d_2 (e : Evidence) :
    route check_4cfc2a16b61d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_4cfc2a16b61d_2 e = .yes ∧
      e.matter check_4cfc2a16b61d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_4cfc2a16b61d_2 e
example : tests check_4cfc2a16b61d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第二条（节选）　自治区行政区域内的国家机关、企业事业单位、社会团体以及其他组织和公民，开展社会科学普及活动，适用本条例。
地域边界与适用事项比对
-/
def check_5f8f937f020a_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "国家机关、企业事业单位、社会团体以及其他组织和公民，开展社会科学普及活动"⟩
theorem rule_5f8f937f020a_2 (e : Evidence) :
    route check_5f8f937f020a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5f8f937f020a_2 e = .yes ∧
      e.matter check_5f8f937f020a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5f8f937f020a_2 e
example : tests check_5f8f937f020a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第二条（节选）　自治区行政区域内的禁牧封育活动，适用本条例。
地域边界与适用事项比对
-/
def check_bc0cb4762cbd_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "禁牧封育活动"⟩
theorem rule_bc0cb4762cbd_2 (e : Evidence) :
    route check_bc0cb4762cbd_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bc0cb4762cbd_2 e = .yes ∧
      e.matter check_bc0cb4762cbd_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bc0cb4762cbd_2 e
example : tests check_bc0cb4762cbd_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二条（节选）　本条例适用于自治区行政区域内的科学技术普及工作以及相关活动。
地域边界与适用事项比对
-/
def check_01dabb1abfae_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "科学技术普及工作以及相关活动"⟩
theorem rule_01dabb1abfae_2 (e : Evidence) :
    route check_01dabb1abfae_2 e = .matches ↔ e.sameVersion = true ∧ gate check_01dabb1abfae_2 e = .yes ∧
      e.matter check_01dabb1abfae_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_01dabb1abfae_2 e
example : tests check_01dabb1abfae_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二条（节选）　在本自治区行政区域内开展科学技术进步及其服务和管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_898d4aa30c8c_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "开展科学技术进步及其服务和管理等活动"⟩
theorem rule_898d4aa30c8c_2 (e : Evidence) :
    route check_898d4aa30c8c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_898d4aa30c8c_2 e = .yes ∧
      e.matter check_898d4aa30c8c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_898d4aa30c8c_2 e
example : tests check_898d4aa30c8c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二条（节选）　在自治区行政区域内从事与绿色建筑相关的规划、设计、建设、运营、改造、评价等活动及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_91cf92da8b5d_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事与绿色建筑相关的规划、设计、建设、运营、改造、评价等活动及其监督管理"⟩
theorem rule_91cf92da8b5d_2 (e : Evidence) :
    route check_91cf92da8b5d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_91cf92da8b5d_2 e = .yes ∧
      e.matter check_91cf92da8b5d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_91cf92da8b5d_2 e
example : tests check_91cf92da8b5d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二条（节选）　本条例适用于自治区行政区域内老年人权益保障以及相关工作。
地域边界与适用事项比对
-/
def check_3a8c87355fcf_2 : Rule :=
  ⟨.area, "自治区行政区域内", "老年人权益保障以及相关工作"⟩
theorem rule_3a8c87355fcf_2 (e : Evidence) :
    route check_3a8c87355fcf_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3a8c87355fcf_2 e = .yes ∧
      e.matter check_3a8c87355fcf_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3a8c87355fcf_2 e
example : tests check_3a8c87355fcf_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二条（节选）　自治区行政区域内节约用水（以下简称节水）及其监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_fb7cbc8ec7c5_2 : Rule :=
  ⟨.area, "自治区行政区域内", "节约用水（以下简称节水）及其监督管理活动"⟩
theorem rule_fb7cbc8ec7c5_2 (e : Evidence) :
    route check_fb7cbc8ec7c5_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fb7cbc8ec7c5_2 e = .yes ∧
      e.matter check_fb7cbc8ec7c5_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fb7cbc8ec7c5_2 e
example : tests check_fb7cbc8ec7c5_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二条（节选）　在本自治区行政区域内，公民、法人或者其他组织认为行政机关的行政行为侵犯其合法权益，向行政复议机关提出行政复议申请，行政复议机关依法办理行政复议案件，适用本条例。
地域边界与适用事项比对
-/
def check_df8f935d28cb_2 : Rule :=
  ⟨.area, "在本自治区行政区域内，", "公民、法人或者其他组织认为行政机关的行政行为侵犯其合法权益，向行政复议机关提出行政复议申请，行政复议机关依法办理行政复议案件"⟩
theorem rule_df8f935d28cb_2 (e : Evidence) :
    route check_df8f935d28cb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_df8f935d28cb_2 e = .yes ∧
      e.matter check_df8f935d28cb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_df8f935d28cb_2 e
example : tests check_df8f935d28cb_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二条（节选）　本条例适用于自治区行政区域内见义勇为人员的奖励和保护。
地域边界与适用事项比对
-/
def check_d13b2347e786_2 : Rule :=
  ⟨.area, "自治区行政区域内", "见义勇为人员的奖励和保护"⟩
theorem rule_d13b2347e786_2 (e : Evidence) :
    route check_d13b2347e786_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d13b2347e786_2 e = .yes ∧
      e.matter check_d13b2347e786_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d13b2347e786_2 e
example : tests check_d13b2347e786_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二条（节选）　自治区行政区域内对计算机信息系统的安全保护，适用本条例。
地域边界与适用事项比对
-/
def check_9eda0f7342eb_2 : Rule :=
  ⟨.area, "自治区行政区域内", "对计算机信息系统的安全保护"⟩
theorem rule_9eda0f7342eb_2 (e : Evidence) :
    route check_9eda0f7342eb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9eda0f7342eb_2 e = .yes ∧
      e.matter check_9eda0f7342eb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9eda0f7342eb_2 e
example : tests check_9eda0f7342eb_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二条（节选）　自治区行政区域内邮政规划、建设、服务、快递和监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_4014c059d9c5_2 : Rule :=
  ⟨.area, "自治区行政区域内", "邮政规划、建设、服务、快递和监督管理"⟩
theorem rule_4014c059d9c5_2 (e : Evidence) :
    route check_4014c059d9c5_2 e = .matches ↔ e.sameVersion = true ∧ gate check_4014c059d9c5_2 e = .yes ∧
      e.matter check_4014c059d9c5_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_4014c059d9c5_2 e
example : tests check_4014c059d9c5_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二条（节选）　本条例适用于自治区行政区域内长城的保护、利用及其监督管理活动。
地域边界与适用事项比对
-/
def check_0653c7d0b8f3_2 : Rule :=
  ⟨.area, "自治区行政区域内", "长城的保护、利用及其监督管理活动"⟩
theorem rule_0653c7d0b8f3_2 (e : Evidence) :
    route check_0653c7d0b8f3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0653c7d0b8f3_2 e = .yes ∧
      e.matter check_0653c7d0b8f3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0653c7d0b8f3_2 e
example : tests check_0653c7d0b8f3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二条（节选）　在自治区行政区域内从事土地沙化的预防、沙化土地的治理和利用以及监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_e821804081ee_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事土地沙化的预防、沙化土地的治理和利用以及监督管理活动"⟩
theorem rule_e821804081ee_2 (e : Evidence) :
    route check_e821804081ee_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e821804081ee_2 e = .yes ∧
      e.matter check_e821804081ee_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e821804081ee_2 e
example : tests check_e821804081ee_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二条（节选）　在自治区行政区域内从事防震减灾活动，适用本条例。
地域边界与适用事项比对
-/
def check_32d46db29ecb_2 : Rule :=
  ⟨.area, "在自治区行政区域内", "从事防震减灾活动"⟩
theorem rule_32d46db29ecb_2 (e : Evidence) :
    route check_32d46db29ecb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_32d46db29ecb_2 e = .yes ∧
      e.matter check_32d46db29ecb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_32d46db29ecb_2 e
example : tests check_32d46db29ecb_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二条（节选）　自治区行政区域内非物质文化遗产的调查、认定、记录、建档等保存和传承、传播等保护活动，适用本条例。
地域边界与适用事项比对
-/
def check_a37e4e8b3cfc_2 : Rule :=
  ⟨.area, "自治区行政区域内", "非物质文化遗产的调查、认定、记录、建档等保存和传承、传播等保护活动"⟩
theorem rule_a37e4e8b3cfc_2 (e : Evidence) :
    route check_a37e4e8b3cfc_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a37e4e8b3cfc_2 e = .yes ∧
      e.matter check_a37e4e8b3cfc_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a37e4e8b3cfc_2 e
example : tests check_a37e4e8b3cfc_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二条（节选）　本条例适用于自治区行政区域内县级以上各级人民代表大会及其常务委员会对预算的审查监督。
地域边界与适用事项比对
-/
def check_8df3b1e7bbc7_2 : Rule :=
  ⟨.area, "自治区行政区域内", "县级以上各级人民代表大会及其常务委员会对预算的审查监督"⟩
theorem rule_8df3b1e7bbc7_2 (e : Evidence) :
    route check_8df3b1e7bbc7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8df3b1e7bbc7_2 e = .yes ∧
      e.matter check_8df3b1e7bbc7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8df3b1e7bbc7_2 e
example : tests check_8df3b1e7bbc7_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二条（节选）　本条例适用于自治区行政区域内预防接种及其监督管理活动。
地域边界与适用事项比对
-/
def check_e7c441122edf_2 : Rule :=
  ⟨.area, "自治区行政区域内", "预防接种及其监督管理活动"⟩
theorem rule_e7c441122edf_2 (e : Evidence) :
    route check_e7c441122edf_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e7c441122edf_2 e = .yes ∧
      e.matter check_e7c441122edf_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e7c441122edf_2 e
example : tests check_e7c441122edf_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
