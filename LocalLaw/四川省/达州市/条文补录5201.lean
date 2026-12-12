import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第九条（节选）　市、县级人民政府对在传统村落保护与利用工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_d2db3588535e_9 : Rule :=
  ⟨"市、县级人民政府对在传统村落保护与利用工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_d2db3588535e_9 (e : Evidence) :
    review check_d2db3588535e_9 e = .conforms ↔ aligned check_d2db3588535e_9 e :=
  aligned_iff check_d2db3588535e_9 e
example : tests check_d2db3588535e_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第十二条（节选）　鼓励投资建设公共停车场，市、县级人民政府按照国家规定在资金、土地、便民设施建设等方面给予支持。
单类引用要求核对
-/
def check_845971afebf1_12 : Rule :=
  ⟨"鼓励投资建设公共停车场，市、县级人民政府", "按照国家规定", .national, none, "在资金、土地、便民设施建设等方面给予支持"⟩
theorem rule_845971afebf1_12 (e : Evidence) :
    review check_845971afebf1_12 e = .conforms ↔ aligned check_845971afebf1_12 e :=
  aligned_iff check_845971afebf1_12 e
example : tests check_845971afebf1_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十一条（节选）　集中式饮用水水源保护区的划定和调整，按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_2e4ec1da35e5_11 : Rule :=
  ⟨"集中式饮用水水源保护区的划定和调整，", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_2e4ec1da35e5_11 (e : Evidence) :
    review check_2e4ec1da35e5_11 e = .conforms ↔ aligned check_2e4ec1da35e5_11 e :=
  aligned_iff check_2e4ec1da35e5_11 e
example : tests check_2e4ec1da35e5_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
