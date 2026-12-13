import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第二条（节选）　本条例所称农村人居环境治理是指以农村分散式饮用水治理、农村生活垃圾和生活污水治理、农业废弃物治理、村容村貌治理为主要内容，对农村人居环境进行规划、建设、管理和监督的活动。
定义的属类与限定语核对
-/
def check_6b618fdf92f3_2 : Rule :=
  ⟨"农村人居环境治理", "以农村分散式饮用水治理、农村生活垃圾和生活污水治理、农业废弃物治理、村容村貌治理为主要内容，对农村人居环境进行规划、建设、管理和监督", "活动", []⟩
theorem rule_6b618fdf92f3_2 (e : Evidence) :
    review check_6b618fdf92f3_2 e = .matched ↔ fits check_6b618fdf92f3_2 e :=
  matched_iff check_6b618fdf92f3_2 e
example : tests check_6b618fdf92f3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第三十一条（节选）　本条例所称招牌设置，是指在经营（办公）地建（构）筑物及其附属设施上，设置用于表示名称、字号、商号的标牌、标志、灯箱、霓虹灯、字体符号的行为。
定义的属类与限定语核对
-/
def check_76429ab315e3_31 : Rule :=
  ⟨"招牌设置", "在经营（办公）地建（构）筑物及其附属设施上，设置用于表示名称、字号、商号的标牌、标志、灯箱、霓虹灯、字体符号", "行为", []⟩
theorem rule_76429ab315e3_31 (e : Evidence) :
    review check_76429ab315e3_31 e = .matched ↔ fits check_76429ab315e3_31 e :=
  matched_iff check_76429ab315e3_31 e
example : tests check_76429ab315e3_31 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_660871b695af_2 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_660871b695af_2 (e : Evidence) :
    review check_660871b695af_2 e = .matched ↔ fits check_660871b695af_2 e :=
  matched_iff check_660871b695af_2 e
example : tests check_660871b695af_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二条（节选）　本条例所称社区，是指设立居民委员会的区域。
定义的属类与限定语核对
-/
def check_e431ec3760cc_2 : Rule :=
  ⟨"社区", "设立居民委员会", "区域", []⟩
theorem rule_e431ec3760cc_2 (e : Evidence) :
    review check_e431ec3760cc_2 e = .matched ↔ fits check_e431ec3760cc_2 e :=
  matched_iff check_e431ec3760cc_2 e
example : tests check_e431ec3760cc_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
