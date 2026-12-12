import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十三条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_e0cec71978f7_23 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_e0cec71978f7_23 (e : Evidence) :
    review check_e0cec71978f7_23 e = .met ↔ fulfilled check_e0cec71978f7_23 e :=
  met_iff check_e0cec71978f7_23 e
example : tests check_e0cec71978f7_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十六条（节选）　有关专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草、调研、座谈、论证、听证等工作，
行动时效性核对
-/
def check_6a70113aa015_56 : Rule := ⟨"有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草、调研、座谈、论证、听证等工作"⟩
theorem rule_6a70113aa015_56 (e : Evidence) :
    review check_6a70113aa015_56 e = .met ↔ fulfilled check_6a70113aa015_56 e :=
  met_iff check_6a70113aa015_56 e
example : tests check_6a70113aa015_56 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文节选
第三条（节选）　村（社区）应当依法将移风易俗纳入村规民约（居民公约），
行动合法性核对
-/
def check_80b63f73ca76_3 : Rule := ⟨"村（社区）", .lawful, "依法", "将移风易俗纳入村规民约（居民公约）"⟩
theorem rule_80b63f73ca76_3 (e : Evidence) :
    review check_80b63f73ca76_3 e = .met ↔ fulfilled check_80b63f73ca76_3 e :=
  met_iff check_80b63f73ca76_3 e
example : tests check_80b63f73ca76_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第十四条（节选）　葡萄干生产企业应当按照食品安全国家标准使用食品添加剂，
行动与明示依据核对
-/
def check_c22d4a6dd07b_14 : Rule := ⟨"葡萄干生产企业", .reference, "按照食品安全国家标准", "使用食品添加剂"⟩
theorem rule_c22d4a6dd07b_14 (e : Evidence) :
    review check_c22d4a6dd07b_14 e = .met ↔ fulfilled check_c22d4a6dd07b_14 e :=
  met_iff check_c22d4a6dd07b_14 e
example : tests check_c22d4a6dd07b_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
