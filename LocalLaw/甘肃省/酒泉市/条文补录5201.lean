import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第二十条（节选）　城市绿地需要办理建设用地使用权、林木及绿化设施所有权等权属和其他法定事项登记的，依照有关法律、法规的规定办理。
两类引用要求核对
-/
def check_bd3a2edd12a5_20 : Rule :=
  ⟨"城市绿地需要办理建设用地使用权、林木及绿化设施所有权等权属和其他法定事项登记的，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_bd3a2edd12a5_20 (e : Evidence) :
    review check_bd3a2edd12a5_20 e = .conforms ↔ aligned check_bd3a2edd12a5_20 e :=
  aligned_iff check_bd3a2edd12a5_20 e
example : tests check_bd3a2edd12a5_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第十八条（节选）　电动车的变更、转让、抵押、注销登记，按照相关法律、法规的规定办理。
两类引用要求核对
-/
def check_dd769864939c_18 : Rule :=
  ⟨"电动车的变更、转让、抵押、注销登记，", "按照相关法律、法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_dd769864939c_18 (e : Evidence) :
    review check_dd769864939c_18 e = .conforms ↔ aligned check_dd769864939c_18 e :=
  aligned_iff check_dd769864939c_18 e
example : tests check_dd769864939c_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
