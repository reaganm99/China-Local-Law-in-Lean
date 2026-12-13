import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第三条（节选）　本条例所称冰雪运动，是指以冰雪为载体，开展的竞技、健身、教育、表演和休闲娱乐等体育活动。
本法规术语与完整定义的双向比对
-/
def check_f34730251f66_3 : Rule :=
  ⟨"冰雪运动", "以冰雪为载体，开展的竞技、健身、教育、表演和休闲娱乐等体育活动"⟩
theorem rule_f34730251f66_3 (e : Review) :
    assess check_f34730251f66_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f34730251f66_3.term = .yes ∧
      ((e.description check_f34730251f66_3.meaning = .yes ∧ e.usage check_f34730251f66_3.term = .no) ∨
       (e.description check_f34730251f66_3.meaning = .no ∧ e.usage check_f34730251f66_3.term = .yes)) :=
  conflict_iff check_f34730251f66_3 e
example : tests check_f34730251f66_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第三条（节选）　本条例所称城市道路，是指城市内供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_764f5b15458f_3 : Rule :=
  ⟨"城市道路", "城市内供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施"⟩
theorem rule_764f5b15458f_3 (e : Review) :
    assess check_764f5b15458f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_764f5b15458f_3.term = .yes ∧
      ((e.description check_764f5b15458f_3.meaning = .yes ∧ e.usage check_764f5b15458f_3.term = .no) ∨
       (e.description check_764f5b15458f_3.meaning = .no ∧ e.usage check_764f5b15458f_3.term = .yes)) :=
  conflict_iff check_764f5b15458f_3 e
example : tests check_764f5b15458f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第三条（节选）　本条例所称居家养老服务设施，是指区域性居家养老服务中心、日间照料中心、社区养老服务驿站、农村互助养老服务站等为老年人提供居家养老服务的场所及附属设施。
本法规术语与完整定义的双向比对
-/
def check_4e8c88a4fc02_3 : Rule :=
  ⟨"居家养老服务设施", "区域性居家养老服务中心、日间照料中心、社区养老服务驿站、农村互助养老服务站等为老年人提供居家养老服务的场所及附属设施"⟩
theorem rule_4e8c88a4fc02_3 (e : Review) :
    assess check_4e8c88a4fc02_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4e8c88a4fc02_3.term = .yes ∧
      ((e.description check_4e8c88a4fc02_3.meaning = .yes ∧ e.usage check_4e8c88a4fc02_3.term = .no) ∨
       (e.description check_4e8c88a4fc02_3.meaning = .no ∧ e.usage check_4e8c88a4fc02_3.term = .yes)) :=
  conflict_iff check_4e8c88a4fc02_3 e
example : tests check_4e8c88a4fc02_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第三条（节选）　本规定所称房屋建筑工程，是指各类房屋建筑及其附属设施和与其配套的线路、管道、设备安装、居住区庭院配套工程以及建筑装修工程。
本法规术语与完整定义的双向比对
-/
def check_8b7cb6ae18ec_3 : Rule :=
  ⟨"房屋建筑工程", "各类房屋建筑及其附属设施和与其配套的线路、管道、设备安装、居住区庭院配套工程以及建筑装修工程"⟩
theorem rule_8b7cb6ae18ec_3 (e : Review) :
    assess check_8b7cb6ae18ec_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8b7cb6ae18ec_3.term = .yes ∧
      ((e.description check_8b7cb6ae18ec_3.meaning = .yes ∧ e.usage check_8b7cb6ae18ec_3.term = .no) ∨
       (e.description check_8b7cb6ae18ec_3.meaning = .no ∧ e.usage check_8b7cb6ae18ec_3.term = .yes)) :=
  conflict_iff check_8b7cb6ae18ec_3 e
example : tests check_8b7cb6ae18ec_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称社会信用主体），在社会和经济活动中履行法定义务、约定义务的行为和状态。
本法规术语与完整定义的双向比对
-/
def check_94544702489d_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称社会信用主体），在社会和经济活动中履行法定义务、约定义务的行为和状态"⟩
theorem rule_94544702489d_3 (e : Review) :
    assess check_94544702489d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_94544702489d_3.term = .yes ∧
      ((e.description check_94544702489d_3.meaning = .yes ∧ e.usage check_94544702489d_3.term = .no) ∨
       (e.description check_94544702489d_3.meaning = .no ∧ e.usage check_94544702489d_3.term = .yes)) :=
  conflict_iff check_94544702489d_3 e
example : tests check_94544702489d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第三条（节选）　本条例所称违法建设，是指违反城乡规划管理法律、法规规定的建设行为及形成的建筑物、构筑物。
本法规术语与完整定义的双向比对
-/
def check_348b32b5451e_3 : Rule :=
  ⟨"违法建设", "违反城乡规划管理法律、法规规定的建设行为及形成的建筑物、构筑物"⟩
theorem rule_348b32b5451e_3 (e : Review) :
    assess check_348b32b5451e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_348b32b5451e_3.term = .yes ∧
      ((e.description check_348b32b5451e_3.meaning = .yes ∧ e.usage check_348b32b5451e_3.term = .no) ∨
       (e.description check_348b32b5451e_3.meaning = .no ∧ e.usage check_348b32b5451e_3.term = .yes)) :=
  conflict_iff check_348b32b5451e_3 e
example : tests check_348b32b5451e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
