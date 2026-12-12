import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第六十七条（节选）　市人民政府制定的规章的备案审查，按照相关法律、法规的规定执行。
两类引用要求核对
-/
def check_f9df89fcc933_67 : Rule :=
  ⟨"市人民政府制定的规章的备案审查，", "按照相关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_f9df89fcc933_67 (e : Evidence) :
    review check_f9df89fcc933_67 e = .conforms ↔ aligned check_f9df89fcc933_67 e :=
  aligned_iff check_f9df89fcc933_67 e
example : tests check_f9df89fcc933_67 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十五条（节选）　依法应当实行招标的城镇绿化工程，按照国家和省有关规定进行招标。
两类引用要求核对
-/
def check_b6151985deb4_15 : Rule :=
  ⟨"依法应当实行招标的城镇绿化工程，", "按照国家和省有关规定", .national, (some .provincial), "进行招标"⟩
theorem rule_b6151985deb4_15 (e : Evidence) :
    review check_b6151985deb4_15 e = .conforms ↔ aligned check_b6151985deb4_15 e :=
  aligned_iff check_b6151985deb4_15 e
example : tests check_b6151985deb4_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第二十一条（节选）　基金的提取、管理和使用等按照国家和省有关规定执行。
两类引用要求核对
-/
def check_4e0bb8463de4_21 : Rule :=
  ⟨"基金的提取、管理和使用等", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_4e0bb8463de4_21 (e : Evidence) :
    review check_4e0bb8463de4_21 e = .conforms ↔ aligned check_4e0bb8463de4_21 e :=
  aligned_iff check_4e0bb8463de4_21 e
example : tests check_4e0bb8463de4_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四十八条（节选）　从事技术开发、技术转让、技术咨询、技术服务活动的，按照国家规定享受税收优惠。
单类引用要求核对
-/
def check_fa3276c16b72_48 : Rule :=
  ⟨"从事技术开发、技术转让、技术咨询、技术服务活动的，", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_fa3276c16b72_48 (e : Evidence) :
    review check_fa3276c16b72_48 e = .conforms ↔ aligned check_fa3276c16b72_48 e :=
  aligned_iff check_fa3276c16b72_48 e
example : tests check_fa3276c16b72_48 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第十九条（节选）　高新技术企业的认定、审批及有关政策，按照国家和省的规定执行。
两类引用要求核对
-/
def check_6d29969ce931_19 : Rule :=
  ⟨"高新技术企业的认定、审批及有关政策，", "按照国家和省的规定", .national, (some .provincial), "执行"⟩
theorem rule_6d29969ce931_19 (e : Evidence) :
    review check_6d29969ce931_19 e = .conforms ↔ aligned check_6d29969ce931_19 e :=
  aligned_iff check_6d29969ce931_19 e
example : tests check_6d29969ce931_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
