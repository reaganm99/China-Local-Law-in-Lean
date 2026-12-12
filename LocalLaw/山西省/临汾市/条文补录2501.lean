import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第十条（节选）　市人民代表大会举行会议应当合理安排会期、议程和日程，
办理程度核对
-/
def check_b6a7b4277352_10 : Rule := ⟨"市人民代表大会举行会议", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_b6a7b4277352_10 (e : Evidence) :
    review check_b6a7b4277352_10 e = .met ↔ fulfilled check_b6a7b4277352_10 e :=
  met_iff check_b6a7b4277352_10 e
example : tests check_b6a7b4277352_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第四十一条（节选）　在农村环境卫生综合治理规划区内从事建设活动，应当依法办理规划许可证。
行动合法性核对
-/
def check_d2161f2e7789_41 : Rule := ⟨"在农村环境卫生综合治理规划区内从事建设活动，", .lawful, "依法", "办理规划许可证"⟩
theorem rule_d2161f2e7789_41 (e : Evidence) :
    review check_d2161f2e7789_41 e = .met ↔ fulfilled check_d2161f2e7789_41 e :=
  met_iff check_d2161f2e7789_41 e
example : tests check_d2161f2e7789_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十一条（节选）　市人民代表大会专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_832ca0ef4d41_21 : Rule := ⟨"市人民代表大会专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_832ca0ef4d41_21 (e : Evidence) :
    review check_832ca0ef4d41_21 e = .met ↔ fulfilled check_832ca0ef4d41_21 e :=
  met_iff check_832ca0ef4d41_21 e
example : tests check_832ca0ef4d41_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第四十二条（节选）　其他文物建筑应当按规定建立微型消防站，
行动与明示依据核对
-/
def check_ba257292c685_42 : Rule := ⟨"其他文物建筑", .reference, "按规定", "建立微型消防站"⟩
theorem rule_ba257292c685_42 (e : Evidence) :
    review check_ba257292c685_42 e = .met ↔ fulfilled check_ba257292c685_42 e :=
  met_iff check_ba257292c685_42 e
example : tests check_ba257292c685_42 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第九条（节选）　生产建设单位在区域内开办可能造成水土流失的生产建设项目，应当依法编制水土保持方案，
行动合法性核对
-/
def check_0653bb47e2a6_9 : Rule := ⟨"生产建设单位在区域内开办可能造成水土流失的生产建设项目，", .lawful, "依法", "编制水土保持方案"⟩
theorem rule_0653bb47e2a6_9 (e : Evidence) :
    review check_0653bb47e2a6_9 e = .met ↔ fulfilled check_0653bb47e2a6_9 e :=
  met_iff check_0653bb47e2a6_9 e
example : tests check_0653bb47e2a6_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第三十一条（节选）　区域内用水单位应当严格执行国家、省制定的强制性用水定额，
办理程度核对
-/
def check_0653bb47e2a6_31 : Rule := ⟨"区域内用水单位", .quality, "严格", "执行国家、省制定的强制性用水定额"⟩
theorem rule_0653bb47e2a6_31 (e : Evidence) :
    review check_0653bb47e2a6_31 e = .met ↔ fulfilled check_0653bb47e2a6_31 e :=
  met_iff check_0653bb47e2a6_31 e
example : tests check_0653bb47e2a6_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第六条（节选）　燃煤生产、加工、储运、购销、使用单位和个人应当依法履行燃煤污染防治义务，
行动合法性核对
-/
def check_80641606b31d_6 : Rule := ⟨"燃煤生产、加工、储运、购销、使用单位和个人", .lawful, "依法", "履行燃煤污染防治义务"⟩
theorem rule_80641606b31d_6 (e : Evidence) :
    review check_80641606b31d_6 e = .met ↔ fulfilled check_80641606b31d_6 e :=
  met_iff check_80641606b31d_6 e
example : tests check_80641606b31d_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第十二条（节选）　文联、社科联、科协和有关行业协会、学会等组织应当积极参与非物质文化遗产保护活动，
办理程度核对
-/
def check_b15b918371c3_12 : Rule := ⟨"文联、社科联、科协和有关行业协会、学会等组织", .quality, "积极", "参与非物质文化遗产保护活动"⟩
theorem rule_b15b918371c3_12 (e : Evidence) :
    review check_b15b918371c3_12 e = .met ↔ fulfilled check_b15b918371c3_12 e :=
  met_iff check_b15b918371c3_12 e
example : tests check_b15b918371c3_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
