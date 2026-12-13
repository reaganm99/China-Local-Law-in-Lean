import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第六条（节选）　村民委员会成员中，应当有妇女成员，多民族村民居住的村应当有人数较少的民族的成员。
同句分段核对义务与义务
-/
def check_496b186005d9_6 : Rule :=
  ⟨⟨"村民委员会成员中，", .duty, "有妇女成员"⟩, ⟨"多民族村民居住的村", .duty, "有人数较少的民族的成员"⟩⟩
theorem rule_496b186005d9_6 (a b : Evidence) :
    review check_496b186005d9_6 a b =
      (interpret check_496b186005d9_6.first.mode .yes, interpret check_496b186005d9_6.second.mode .yes) ↔
      (a.applies check_496b186005d9_6.first = .yes ∧ a.occurrence check_496b186005d9_6.first = .yes) ∧
      (b.applies check_496b186005d9_6.second = .yes ∧ b.occurrence check_496b186005d9_6.second = .yes) :=
  review_iff check_496b186005d9_6 a b
example : tests check_496b186005d9_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第四十二条（节选）　对经济困难或者其他原因确需法律援助或者司法救助的残疾人和贫困残疾人家庭，当地法律援助机构应当依法提供法律援助，受理案件的人民法院应当依法给予司法救助。
同句分段核对义务与义务
-/
def check_1f7b732711b3_42 : Rule :=
  ⟨⟨"对经济困难或者其他原因确需法律援助或者司法救助的残疾人和贫困残疾人家庭，当地法律援助机构", .duty, "依法提供法律援助"⟩, ⟨"受理案件的人民法院", .duty, "依法给予司法救助"⟩⟩
theorem rule_1f7b732711b3_42 (a b : Evidence) :
    review check_1f7b732711b3_42 a b =
      (interpret check_1f7b732711b3_42.first.mode .yes, interpret check_1f7b732711b3_42.second.mode .yes) ↔
      (a.applies check_1f7b732711b3_42.first = .yes ∧ a.occurrence check_1f7b732711b3_42.first = .yes) ∧
      (b.applies check_1f7b732711b3_42.second = .yes ∧ b.occurrence check_1f7b732711b3_42.second = .yes) :=
  review_iff check_1f7b732711b3_42 a b
example : tests check_1f7b732711b3_42 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第二十四条（节选）　国家安全机关开展监督检查，不得妨碍有关单位和人员正常的生产经营活动，有关单位和人员应当提供协助和便利条件。
同句分段核对禁止与义务
-/
def check_7d93b769f2d4_24 : Rule :=
  ⟨⟨"国家安全机关开展监督检查，", .ban, "妨碍有关单位和人员正常的生产经营活动"⟩, ⟨"有关单位和人员", .duty, "提供协助和便利条件"⟩⟩
theorem rule_7d93b769f2d4_24 (a b : Evidence) :
    review check_7d93b769f2d4_24 a b =
      (interpret check_7d93b769f2d4_24.first.mode .yes, interpret check_7d93b769f2d4_24.second.mode .yes) ↔
      (a.applies check_7d93b769f2d4_24.first = .yes ∧ a.occurrence check_7d93b769f2d4_24.first = .yes) ∧
      (b.applies check_7d93b769f2d4_24.second = .yes ∧ b.occurrence check_7d93b769f2d4_24.second = .yes) :=
  review_iff check_7d93b769f2d4_24 a b
example : tests check_7d93b769f2d4_24 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
