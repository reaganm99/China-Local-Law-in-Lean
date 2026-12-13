import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第三条（节选）　本条例所称全民健身场地设施，是指公共体育场地设施和其他用于开展全民健身活动的建筑物、场地和设备，包括学校体育场地设施、经营性体育场地设施、居民住宅区内的体育场地设施和国家机关、社会团体、企事业单位内部的体育场地设施等。
本法规术语与完整定义的双向比对
-/
def check_3d0e9796345c_3 : Rule :=
  ⟨"全民健身场地设施", "公共体育场地设施和其他用于开展全民健身活动的建筑物、场地和设备，包括学校体育场地设施、经营性体育场地设施、居民住宅区内的体育场地设施和国家机关、社会团体、企事业单位内部的体育场地设施等"⟩
theorem rule_3d0e9796345c_3 (e : Review) :
    assess check_3d0e9796345c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3d0e9796345c_3.term = .yes ∧
      ((e.description check_3d0e9796345c_3.meaning = .yes ∧ e.usage check_3d0e9796345c_3.term = .no) ∨
       (e.description check_3d0e9796345c_3.meaning = .no ∧ e.usage check_3d0e9796345c_3.term = .yes)) :=
  conflict_iff check_3d0e9796345c_3 e
example : tests check_3d0e9796345c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三条（节选）　本条例所称公共交通，是指在本市中心城市以及中心城市通往周边乡镇（村）、各县（市、区）之间、各县（市）行政区域内，运用公共交通工具以及有关设施，为公众提供基本出行服务的社会公益性事业。
本法规术语与完整定义的双向比对
-/
def check_efc1c5e5ae5d_3 : Rule :=
  ⟨"公共交通", "在本市中心城市以及中心城市通往周边乡镇（村）、各县（市、区）之间、各县（市）行政区域内，运用公共交通工具以及有关设施，为公众提供基本出行服务的社会公益性事业"⟩
theorem rule_efc1c5e5ae5d_3 (e : Review) :
    assess check_efc1c5e5ae5d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_efc1c5e5ae5d_3.term = .yes ∧
      ((e.description check_efc1c5e5ae5d_3.meaning = .yes ∧ e.usage check_efc1c5e5ae5d_3.term = .no) ∨
       (e.description check_efc1c5e5ae5d_3.meaning = .no ∧ e.usage check_efc1c5e5ae5d_3.term = .yes)) :=
  conflict_iff check_efc1c5e5ae5d_3 e
example : tests check_efc1c5e5ae5d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第三条（节选）　本条例所称太行古堡群，是指本市行政区域内历史上形成的独具特色的具有防御和生产生活等功能的古堡建筑的总称，包括古寨、城门、城墙、堡内民居、街巷、祠堂、庙宇、古地道、古藏兵洞、古井、古磨、匾额、碑刻等建筑物与构筑物。
本法规术语与完整定义的双向比对
-/
def check_ac4325271650_3 : Rule :=
  ⟨"太行古堡群", "本市行政区域内历史上形成的独具特色的具有防御和生产生活等功能的古堡建筑的总称，包括古寨、城门、城墙、堡内民居、街巷、祠堂、庙宇、古地道、古藏兵洞、古井、古磨、匾额、碑刻等建筑物与构筑物"⟩
theorem rule_ac4325271650_3 (e : Review) :
    assess check_ac4325271650_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ac4325271650_3.term = .yes ∧
      ((e.description check_ac4325271650_3.meaning = .yes ∧ e.usage check_ac4325271650_3.term = .no) ∨
       (e.description check_ac4325271650_3.meaning = .no ∧ e.usage check_ac4325271650_3.term = .yes)) :=
  conflict_iff check_ac4325271650_3 e
example : tests check_ac4325271650_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第三条（节选）　本条例所称停车场，是指供各类机动车停放的场所，包括公共停车场、专用停车场、道路临时停车泊位。
本法规术语与完整定义的双向比对
-/
def check_75f9b2eea2da_3 : Rule :=
  ⟨"停车场", "供各类机动车停放的场所，包括公共停车场、专用停车场、道路临时停车泊位"⟩
theorem rule_75f9b2eea2da_3 (e : Review) :
    assess check_75f9b2eea2da_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_75f9b2eea2da_3.term = .yes ∧
      ((e.description check_75f9b2eea2da_3.meaning = .yes ∧ e.usage check_75f9b2eea2da_3.term = .no) ∨
       (e.description check_75f9b2eea2da_3.meaning = .no ∧ e.usage check_75f9b2eea2da_3.term = .yes)) :=
  conflict_iff check_75f9b2eea2da_3 e
example : tests check_75f9b2eea2da_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
