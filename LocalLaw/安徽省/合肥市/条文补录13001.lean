import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十二条（节选）　在已建成或者在建的城市交通干线和轨道交通高架段两侧新建噪声敏感建筑物的，应当根据国家声环境质量标准和民用建筑隔声设计相关标准保留一定的退让距离，退让距离以内区域应当进行绿化或者作为非噪声敏感性应用。
同句分段核对义务与义务
-/
def check_c18dfeedc321_22 : Rule :=
  ⟨⟨"在已建成或者在建的城市交通干线和轨道交通高架段两侧新建噪声敏感建筑物的，", .duty, "根据国家声环境质量标准和民用建筑隔声设计相关标准保留一定的退让距离"⟩, ⟨"退让距离以内区域", .duty, "进行绿化或者作为非噪声敏感性应用"⟩⟩
theorem rule_c18dfeedc321_22 (a b : Evidence) :
    review check_c18dfeedc321_22 a b =
      (interpret check_c18dfeedc321_22.first.mode .yes, interpret check_c18dfeedc321_22.second.mode .yes) ↔
      (a.applies check_c18dfeedc321_22.first = .yes ∧ a.occurrence check_c18dfeedc321_22.first = .yes) ∧
      (b.applies check_c18dfeedc321_22.second = .yes ∧ b.occurrence check_c18dfeedc321_22.second = .yes) :=
  review_iff check_c18dfeedc321_22 a b
example : tests check_c18dfeedc321_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十七条（节选）　供热企业或者热源企业管理人员检查、维护供热设施、进行抢修作业以及室温检测、查表及收费等工作时，应当出示证件，用户应当予以配合。
同句分段核对义务与义务
-/
def check_ee7cbd50941c_37 : Rule :=
  ⟨⟨"供热企业或者热源企业管理人员检查、维护供热设施、进行抢修作业以及室温检测、查表及收费等工作时，", .duty, "出示证件"⟩, ⟨"用户", .duty, "予以配合"⟩⟩
theorem rule_ee7cbd50941c_37 (a b : Evidence) :
    review check_ee7cbd50941c_37 a b =
      (interpret check_ee7cbd50941c_37.first.mode .yes, interpret check_ee7cbd50941c_37.second.mode .yes) ↔
      (a.applies check_ee7cbd50941c_37.first = .yes ∧ a.occurrence check_ee7cbd50941c_37.first = .yes) ∧
      (b.applies check_ee7cbd50941c_37.second = .yes ∧ b.occurrence check_ee7cbd50941c_37.second = .yes) :=
  review_iff check_ee7cbd50941c_37 a b
example : tests check_ee7cbd50941c_37 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第三十二条（节选）　实行排污许可管理的企业事业单位和其他生产经营者，应当依法向生态环境主管部门申请排污许可证，未取得排污许可证的不得排放污染物。
同句分段核对义务与禁止
-/
def check_9dc5c5065217_32 : Rule :=
  ⟨⟨"实行排污许可管理的企业事业单位和其他生产经营者，", .duty, "依法向生态环境主管部门申请排污许可证"⟩, ⟨"未取得排污许可证的", .ban, "排放污染物"⟩⟩
theorem rule_9dc5c5065217_32 (a b : Evidence) :
    review check_9dc5c5065217_32 a b =
      (interpret check_9dc5c5065217_32.first.mode .yes, interpret check_9dc5c5065217_32.second.mode .yes) ↔
      (a.applies check_9dc5c5065217_32.first = .yes ∧ a.occurrence check_9dc5c5065217_32.first = .yes) ∧
      (b.applies check_9dc5c5065217_32.second = .yes ∧ b.occurrence check_9dc5c5065217_32.second = .yes) :=
  review_iff check_9dc5c5065217_32 a b
example : tests check_9dc5c5065217_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
