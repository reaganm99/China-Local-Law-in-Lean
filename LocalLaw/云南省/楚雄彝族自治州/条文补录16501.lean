import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十二条（节选）　不动产登记机构不得为违法建（构）筑物办理不动产产权登记，任何单位和个人不得出租、利用违法建（构）筑物作为生活、生产经营场所。
并列分句核对禁止与禁止
-/
def check_64ed5c446ae3_52 : Rule :=
  ⟨⟨"不动产登记机构", .ban, "为违法建（构）筑物办理不动产产权登记"⟩, ⟨"任何单位和个人", .ban, "出租、利用违法建（构）筑物作为生活、生产经营场所"⟩⟩
theorem rule_64ed5c446ae3_52 (a b : Evidence) :
    review check_64ed5c446ae3_52 a b =
      (interpret check_64ed5c446ae3_52.first.mode .yes, interpret check_64ed5c446ae3_52.second.mode .yes) ↔
      (a.applies check_64ed5c446ae3_52.first = .yes ∧ a.occurrence check_64ed5c446ae3_52.first = .yes) ∧
      (b.applies check_64ed5c446ae3_52.second = .yes ∧ b.occurrence check_64ed5c446ae3_52.second = .yes) :=
  review_iff check_64ed5c446ae3_52 a b
example : tests check_64ed5c446ae3_52 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
