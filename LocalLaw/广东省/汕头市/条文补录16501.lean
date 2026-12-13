import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第二十一条（节选）　在学校、机关、科研单位、住宅区和医院附近的街道、广场、公园等公共场所进行体育锻炼、娱乐、集会、促销等活动，应当控制音量，采取其他有效措施降低噪声，不得对周围环境造成噪声污染。
并列分句核对义务与禁止
-/
def check_5c10fbd45c80_21 : Rule :=
  ⟨⟨"在学校、机关、科研单位、住宅区和医院附近的街道、广场、公园等公共场所进行体育锻炼、娱乐、集会、促销等活动，", .duty, "控制音量，采取其他有效措施降低噪声"⟩, ⟨"", .ban, "对周围环境造成噪声污染"⟩⟩
theorem rule_5c10fbd45c80_21 (a b : Evidence) :
    review check_5c10fbd45c80_21 a b =
      (interpret check_5c10fbd45c80_21.first.mode .yes, interpret check_5c10fbd45c80_21.second.mode .yes) ↔
      (a.applies check_5c10fbd45c80_21.first = .yes ∧ a.occurrence check_5c10fbd45c80_21.first = .yes) ∧
      (b.applies check_5c10fbd45c80_21.second = .yes ∧ b.occurrence check_5c10fbd45c80_21.second = .yes) :=
  review_iff check_5c10fbd45c80_21 a b
example : tests check_5c10fbd45c80_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
