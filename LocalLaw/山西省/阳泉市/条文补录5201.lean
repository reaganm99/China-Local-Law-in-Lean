import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第二十三条（节选）　单位管界内的防护绿地，由单位按照国家有关规定管理；
单类引用要求核对
-/
def check_6b9dbf899700_23 : Rule :=
  ⟨"单位管界内的防护绿地，由单位", "按照国家有关规定", .national, none, "管理"⟩
theorem rule_6b9dbf899700_23 (e : Evidence) :
    review check_6b9dbf899700_23 e = .conforms ↔ aligned check_6b9dbf899700_23 e :=
  aligned_iff check_6b9dbf899700_23 e
example : tests check_6b9dbf899700_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十六条（节选）　在用机动车应当按照国家有关规定，由机动车排放检验机构定期对其进行排放检验。
单类引用要求核对
-/
def check_e7df511470a1_26 : Rule :=
  ⟨"在用机动车应当", "按照国家有关规定", .national, none, "由机动车排放检验机构定期对其进行排放检验"⟩
theorem rule_e7df511470a1_26 (e : Evidence) :
    review check_e7df511470a1_26 e = .conforms ↔ aligned check_e7df511470a1_26 e :=
  aligned_iff check_e7df511470a1_26 e
example : tests check_e7df511470a1_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第二十二条（节选）　对在非物质文化遗产保护工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_3fc70492ab2d_22 : Rule :=
  ⟨"对在非物质文化遗产保护工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_3fc70492ab2d_22 (e : Evidence) :
    review check_3fc70492ab2d_22 e = .conforms ↔ aligned check_3fc70492ab2d_22 e :=
  aligned_iff check_3fc70492ab2d_22 e
example : tests check_3fc70492ab2d_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
