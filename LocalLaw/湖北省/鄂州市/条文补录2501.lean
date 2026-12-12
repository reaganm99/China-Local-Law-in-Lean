import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第十八条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_0e62c40738f6_18 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_0e62c40738f6_18 (e : Evidence) :
    review check_0e62c40738f6_18 e = .met ↔ fulfilled check_0e62c40738f6_18 e :=
  met_iff check_0e62c40738f6_18 e
example : tests check_0e62c40738f6_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第六条（节选）　户外广告设置应当根据统一规划、合理布局、总量控制的原则编制专项规划，
行动与明示依据核对
-/
def check_4cf09c1a358b_6 : Rule := ⟨"户外广告设置", .reference, "根据统一规划、合理布局、总量控制的原则", "编制专项规划"⟩
theorem rule_4cf09c1a358b_6 (e : Evidence) :
    review check_4cf09c1a358b_6 e = .met ↔ fulfilled check_4cf09c1a358b_6 e :=
  met_iff check_4cf09c1a358b_6 e
example : tests check_4cf09c1a358b_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第六条（节选）　国家机关、企业事业单位和社会组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_abfb1bdaf2ed_6 : Rule := ⟨"国家机关、企业事业单位和社会组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_abfb1bdaf2ed_6 (e : Evidence) :
    review check_abfb1bdaf2ed_6 e = .met ↔ fulfilled check_abfb1bdaf2ed_6 e :=
  met_iff check_abfb1bdaf2ed_6 e
example : tests check_abfb1bdaf2ed_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第三十条（节选）　报纸、广播、电视、网络等公共媒体应当积极宣传社会文明建设，
办理程度核对
-/
def check_abfb1bdaf2ed_30 : Rule := ⟨"报纸、广播、电视、网络等公共媒体", .quality, "积极", "宣传社会文明建设"⟩
theorem rule_abfb1bdaf2ed_30 (e : Evidence) :
    review check_abfb1bdaf2ed_30 e = .met ↔ fulfilled check_abfb1bdaf2ed_30 e :=
  met_iff check_abfb1bdaf2ed_30 e
example : tests check_abfb1bdaf2ed_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十九条（节选）　湖长应当按照规定对责任湖泊进行巡查，
行动与明示依据核对
-/
def check_2def3514f422_39 : Rule := ⟨"湖长", .reference, "按照规定", "对责任湖泊进行巡查"⟩
theorem rule_2def3514f422_39 (e : Evidence) :
    review check_2def3514f422_39 e = .met ↔ fulfilled check_2def3514f422_39 e :=
  met_iff check_2def3514f422_39 e
example : tests check_2def3514f422_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第四十条（节选）　市、区人民政府应当全面实施湖泊保护工作年度目标考核制度。
办理程度核对
-/
def check_2def3514f422_40 : Rule := ⟨"市、区人民政府", .quality, "全面", "实施湖泊保护工作年度目标考核制度"⟩
theorem rule_2def3514f422_40 (e : Evidence) :
    review check_2def3514f422_40 e = .met ↔ fulfilled check_2def3514f422_40 e :=
  met_iff check_2def3514f422_40 e
example : tests check_2def3514f422_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
