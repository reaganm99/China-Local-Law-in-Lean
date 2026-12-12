import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第四条（节选）　村（居）民委员会应当积极支持和参与共富工坊建设，引导当地富余劳动力、低收入群体到共富工坊就业创业。
村居委员会职责
-/
def check_b7a5371a28f7_4 : Rule := ⟨.committees, "村（居）民委员会", "积极支持和参与共富工坊建设，引导当地富余劳动力、低收入群体到共富工坊就业创业", false⟩
theorem rule_b7a5371a28f7_4 (xs : List Entry) :
    review check_b7a5371a28f7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7a5371a28f7_4 x :=
  witness _ _
example : tests check_b7a5371a28f7_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当依法做好养犬管理相关工作，负责辖区内流浪犬只的控制和处置。
乡镇和街道职责
-/
def check_de02767fde9a_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法做好养犬管理相关工作，负责辖区内流浪犬只的控制和处置", false⟩
theorem rule_de02767fde9a_7 (xs : List Entry) :
    review check_de02767fde9a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de02767fde9a_7 x :=
  witness _ _
example : tests check_de02767fde9a_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第九条（节选）　村（居）民委员会应当依法调解养犬纠纷。
村居委员会职责
-/
def check_de02767fde9a_9 : Rule := ⟨.committees, "村（居）民委员会", "依法调解养犬纠纷", false⟩
theorem rule_de02767fde9a_9 (xs : List Entry) :
    review check_de02767fde9a_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de02767fde9a_9 x :=
  witness _ _
example : tests check_de02767fde9a_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第十七条（节选）　乡（镇）人民政府、街道办事处应当每季度对居住出租房屋安全状况至少检查一次，并建立检查台账，如实记录检查和隐患处置情况。
乡镇和街道职责
-/
def check_b2492acd9a8e_17 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "每季度对居住出租房屋安全状况至少检查一次，并建立检查台账，如实记录检查和隐患处置情况", false⟩
theorem rule_b2492acd9a8e_17 (xs : List Entry) :
    review check_b2492acd9a8e_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2492acd9a8e_17 x :=
  witness _ _
example : tests check_b2492acd9a8e_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处应当按照辖区内老年人口数量落实工作力量，指导居民委员会、村民委员会开展居家养老服务，协助做好居家养老服务的监督管理工作。
乡镇和街道职责
-/
def check_173307afd12c_36 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照辖区内老年人口数量落实工作力量，指导居民委员会、村民委员会开展居家养老服务，协助做好居家养老服务的监督管理工作", false⟩
theorem rule_173307afd12c_36 (xs : List Entry) :
    review check_173307afd12c_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_173307afd12c_36 x :=
  witness _ _
example : tests check_173307afd12c_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第五条（节选）　村（居）民委员会应当加强对文明行为的宣传和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_25db63ff0069_5 : Rule := ⟨.committees, "村（居）民委员会", "加强对文明行为的宣传和引导，协助做好文明行为促进工作", false⟩
theorem rule_25db63ff0069_5 (xs : List Entry) :
    review check_25db63ff0069_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25db63ff0069_5 x :=
  witness _ _
example : tests check_25db63ff0069_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第十条（节选）　任何单位和个人不得损毁、涂改或者擅自移动地理界标、警示标志、隔离防护和视频监控设施。
普遍禁止
-/
def check_b34c6488b7fd_10 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动地理界标、警示标志、隔离防护和视频监控设施", true⟩
theorem rule_b34c6488b7fd_10 (xs : List Entry) :
    review check_b34c6488b7fd_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b34c6488b7fd_10 x :=
  witness _ _
example : tests check_b34c6488b7fd_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
