import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第二条（节选）　污水排放依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_7a56283a42de_2 : Rule :=
  ⟨"污水排放", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_7a56283a42de_2 (e : Evidence) :
    review check_7a56283a42de_2 e = .conforms ↔ aligned check_7a56283a42de_2 e :=
  aligned_iff check_7a56283a42de_2 e
example : tests check_7a56283a42de_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第三十五条（节选）　县级人民政府名木古树主管部门根据法律法规的规定及当地实际情况，逐一划定名木古树大树保护范围，设置必要保护设施。
两类引用要求核对
-/
def check_95a3f9332520_35 : Rule :=
  ⟨"县级人民政府名木古树主管部门", "根据法律法规的规定", .laws, (some .regulations), "及当地实际情况，逐一划定名木古树大树保护范围，设置必要保护设施"⟩
theorem rule_95a3f9332520_35 (e : Evidence) :
    review check_95a3f9332520_35 e = .conforms ↔ aligned check_95a3f9332520_35 e :=
  aligned_iff check_95a3f9332520_35 e
example : tests check_95a3f9332520_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第十七条（节选）　无法实施原址保护，必须迁移异地保护或者拆除的，应当报原核定公布的人民政府依照有关法律、法规规定批准。
两类引用要求核对
-/
def check_f9e301db3516_17 : Rule :=
  ⟨"无法实施原址保护，必须迁移异地保护或者拆除的，应当报原核定公布的人民政府", "依照有关法律、法规规定", .laws, (some .regulations), "批准"⟩
theorem rule_f9e301db3516_17 (e : Evidence) :
    review check_f9e301db3516_17 e = .conforms ↔ aligned check_f9e301db3516_17 e :=
  aligned_iff check_f9e301db3516_17 e
example : tests check_f9e301db3516_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
