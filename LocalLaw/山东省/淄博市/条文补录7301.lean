import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第二条（节选）　本条例所称信息化，是指开发利用信息资源，加快发展信息产业，在国民经济和社会活动各领域广泛推广应用信息技术的过程。
定义的属类与限定语核对
-/
def check_a29dac7b1305_2 : Rule :=
  ⟨"信息化", "开发利用信息资源，加快发展信息产业，在国民经济和社会活动各领域广泛推广应用信息技术", "过程", []⟩
theorem rule_a29dac7b1305_2 (e : Evidence) :
    review check_a29dac7b1305_2 e = .matched ↔ fits check_a29dac7b1305_2 e :=
  matched_iff check_a29dac7b1305_2 e
example : tests check_a29dac7b1305_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二条（节选）　本条例所称全域公园城市，是指以新发展理念为统领，以公园形态为基底，生态生活生产空间有机融合，生态价值、人文价值、经济价值、美学价值等多元价值持续增值，全域一体化发展的现代化城市。
定义的属类与限定语核对
-/
def check_4e77e667146b_2 : Rule :=
  ⟨"全域公园城市", "以新发展理念为统领，以公园形态为基底，生态生活生产空间有机融合，生态价值、人文价值、经济价值、美学价值等多元价值持续增值，全域一体化发展", "现代化城市", []⟩
theorem rule_4e77e667146b_2 (e : Evidence) :
    review check_4e77e667146b_2 e = .matched ↔ fits check_4e77e667146b_2 e :=
  matched_iff check_4e77e667146b_2 e
example : tests check_4e77e667146b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第三十七条（节选）　本条例所称城市绿线，是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_367c357a3d58_37 : Rule :=
  ⟨"城市绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_367c357a3d58_37 (e : Evidence) :
    review check_367c357a3d58_37 e = .matched ↔ fits check_367c357a3d58_37 e :=
  matched_iff check_367c357a3d58_37 e
example : tests check_367c357a3d58_37 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第二条（节选）　本办法所称基本农田保护区，是指为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定的特定保护区域。
定义的属类与限定语核对
-/
def check_ec16154cc421_2 : Rule :=
  ⟨"基本农田保护区", "为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定", "特定保护区域", []⟩
theorem rule_ec16154cc421_2 (e : Evidence) :
    review check_ec16154cc421_2 e = .matched ↔ fits check_ec16154cc421_2 e :=
  matched_iff check_ec16154cc421_2 e
example : tests check_ec16154cc421_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿服务组织和志愿者自愿、无偿地帮助他人和服务社会的公益性活动。
定义的属类与限定语核对
-/
def check_f9c9473f78d8_3 : Rule :=
  ⟨"志愿服务", "志愿服务组织和志愿者自愿、无偿地帮助他人和服务社会", "公益性活动", []⟩
theorem rule_f9c9473f78d8_3 (e : Evidence) :
    review check_f9c9473f78d8_3 e = .matched ↔ fits check_f9c9473f78d8_3 e :=
  matched_iff check_f9c9473f78d8_3 e
example : tests check_f9c9473f78d8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第三条（节选）　本条例所称户外广告设置，是指单位或者个人利用公共、自有或者他人所有的建筑物、市政设施、场地、道路等载体，设立户外电子显示牌(屏)、广告牌、灯箱、霓虹灯、招贴栏、充气物、彩旗、条幅、实物模型等设施（以下统称户外广告设施）发布广告的行为。
定义的属类与限定语核对
-/
def check_1c37f3c31ecf_3 : Rule :=
  ⟨"户外广告设置", "单位或者个人利用公共、自有或者他人所有的建筑物、市政设施、场地、道路等载体，设立户外电子显示牌(屏)、广告牌、灯箱、霓虹灯、招贴栏、充气物、彩旗、条幅、实物模型等设施（以下统称户外广告设施）发布广告", "行为", []⟩
theorem rule_1c37f3c31ecf_3 (e : Evidence) :
    review check_1c37f3c31ecf_3 e = .matched ↔ fits check_1c37f3c31ecf_3 e :=
  matched_iff check_1c37f3c31ecf_3 e
example : tests check_1c37f3c31ecf_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第三条（节选）　本条例所称民用建筑节能，是指在保证民用建筑使用功能和室内冷、热环境质量的前提下，降低其使用过程中能源消耗的活动。
定义的属类与限定语核对
-/
def check_9dc7230bb69a_3 : Rule :=
  ⟨"民用建筑节能", "在保证民用建筑使用功能和室内冷、热环境质量的前提下，降低其使用过程中能源消耗", "活动", []⟩
theorem rule_9dc7230bb69a_3 (e : Evidence) :
    review check_9dc7230bb69a_3 e = .matched ↔ fits check_9dc7230bb69a_3 e :=
  matched_iff check_9dc7230bb69a_3 e
example : tests check_9dc7230bb69a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第二条（节选）　本规定所称油区，是指经国家批准的进行石油、天然气资源勘探、开采的县级行政区域。
定义的属类与限定语核对
-/
def check_cf3ea7570375_2 : Rule :=
  ⟨"油区", "经国家批准的进行石油、天然气资源勘探、开采", "县级行政区域", []⟩
theorem rule_cf3ea7570375_2 (e : Evidence) :
    review check_cf3ea7570375_2 e = .matched ↔ fits check_cf3ea7570375_2 e :=
  matched_iff check_cf3ea7570375_2 e
example : tests check_cf3ea7570375_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第二条（节选）　本条例所称物业管理，是指业主通过共同决定委托物业服务人或者自行管理的形式，对物业服务区域内的建筑物、构筑物及其配套设施设备和相关场地进行维修、养护、管理，维护物业服务区域内的环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_a19fcb1ab656_2 : Rule :=
  ⟨"物业管理", "业主通过共同决定委托物业服务人或者自行管理的形式，对物业服务区域内的建筑物、构筑物及其配套设施设备和相关场地进行维修、养护、管理，维护物业服务区域内的环境卫生和相关秩序", "活动", []⟩
theorem rule_a19fcb1ab656_2 (e : Evidence) :
    review check_a19fcb1ab656_2 e = .matched ↔ fits check_a19fcb1ab656_2 e :=
  matched_iff check_a19fcb1ab656_2 e
example : tests check_a19fcb1ab656_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第二条（节选）　本条例所称源头水保护区，是指水库大坝以上徐家庄河、草埠河、沂河、南岩河、高村河水系所包含的区域。
定义的属类与限定语核对
-/
def check_4acb9d271eeb_2 : Rule :=
  ⟨"源头水保护区", "水库大坝以上徐家庄河、草埠河、沂河、南岩河、高村河水系所包含", "区域", []⟩
theorem rule_4acb9d271eeb_2 (e : Evidence) :
    review check_4acb9d271eeb_2 e = .matched ↔ fits check_4acb9d271eeb_2 e :=
  matched_iff check_4acb9d271eeb_2 e
example : tests check_4acb9d271eeb_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
