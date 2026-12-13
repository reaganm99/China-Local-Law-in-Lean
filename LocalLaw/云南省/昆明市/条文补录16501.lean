import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第四十一条（节选）　公共汽车客运管理机构实施监督检查，不得妨碍公共汽车客运经营者正常的运营活动，不得徇私舞弊、乱收费、乱罚款。
并列分句核对禁止与禁止
-/
def check_d63762267307_41 : Rule :=
  ⟨⟨"公共汽车客运管理机构实施监督检查，", .ban, "妨碍公共汽车客运经营者正常的运营活动"⟩, ⟨"", .ban, "徇私舞弊、乱收费、乱罚款"⟩⟩
theorem rule_d63762267307_41 (a b : Evidence) :
    review check_d63762267307_41 a b =
      (interpret check_d63762267307_41.first.mode .yes, interpret check_d63762267307_41.second.mode .yes) ↔
      (a.applies check_d63762267307_41.first = .yes ∧ a.occurrence check_d63762267307_41.first = .yes) ∧
      (b.applies check_d63762267307_41.second = .yes ∧ b.occurrence check_d63762267307_41.second = .yes) :=
  review_iff check_d63762267307_41 a b
example : tests check_d63762267307_41 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
