import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第三条（节选）　本规则所称代表建议办理，是指代表在市人民代表大会会议期间和闭会期间以书面形式，向市人民代表大会及其常务委员会提出对各方面工作的建议、批评、意见，交由各级国家机关和组织认真研究办理并按规定时限答复。
本法规术语与完整定义的双向比对
-/
def check_03b132b1d4ce_3 : Rule :=
  ⟨"代表建议办理", "代表在市人民代表大会会议期间和闭会期间以书面形式，向市人民代表大会及其常务委员会提出对各方面工作的建议、批评、意见，交由各级国家机关和组织认真研究办理并按规定时限答复"⟩
theorem rule_03b132b1d4ce_3 (e : Review) :
    assess check_03b132b1d4ce_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_03b132b1d4ce_3.term = .yes ∧
      ((e.description check_03b132b1d4ce_3.meaning = .yes ∧ e.usage check_03b132b1d4ce_3.term = .no) ∨
       (e.description check_03b132b1d4ce_3.meaning = .no ∧ e.usage check_03b132b1d4ce_3.term = .yes)) :=
  conflict_iff check_03b132b1d4ce_3 e
example : tests check_03b132b1d4ce_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二条（节选）　本条例所称城市排水，是指对城市的污水、废水、降水的接纳、输送、处理和排放。
本法规术语与完整定义的双向比对
-/
def check_50a753d7c8bd_2 : Rule :=
  ⟨"城市排水", "对城市的污水、废水、降水的接纳、输送、处理和排放"⟩
theorem rule_50a753d7c8bd_2 (e : Review) :
    assess check_50a753d7c8bd_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_50a753d7c8bd_2.term = .yes ∧
      ((e.description check_50a753d7c8bd_2.meaning = .yes ∧ e.usage check_50a753d7c8bd_2.term = .no) ∨
       (e.description check_50a753d7c8bd_2.meaning = .no ∧ e.usage check_50a753d7c8bd_2.term = .yes)) :=
  conflict_iff check_50a753d7c8bd_2 e
example : tests check_50a753d7c8bd_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第三条（节选）　本条例所称城市道路照明设施，是指依附于城市道路设置的路灯及专用变电站、变压器、配电室、配电箱、开关、地上地下管线、工作井等照明附属设施。
本法规术语与完整定义的双向比对
-/
def check_8486c41c8afe_3 : Rule :=
  ⟨"城市道路照明设施", "依附于城市道路设置的路灯及专用变电站、变压器、配电室、配电箱、开关、地上地下管线、工作井等照明附属设施"⟩
theorem rule_8486c41c8afe_3 (e : Review) :
    assess check_8486c41c8afe_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8486c41c8afe_3.term = .yes ∧
      ((e.description check_8486c41c8afe_3.meaning = .yes ∧ e.usage check_8486c41c8afe_3.term = .no) ∨
       (e.description check_8486c41c8afe_3.meaning = .no ∧ e.usage check_8486c41c8afe_3.term = .yes)) :=
  conflict_iff check_8486c41c8afe_3 e
example : tests check_8486c41c8afe_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第二条（节选）　本条例所称城市道路，是指城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_5263dfcf94ea_2 : Rule :=
  ⟨"城市道路", "城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施"⟩
theorem rule_5263dfcf94ea_2 (e : Review) :
    assess check_5263dfcf94ea_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5263dfcf94ea_2.term = .yes ∧
      ((e.description check_5263dfcf94ea_2.meaning = .yes ∧ e.usage check_5263dfcf94ea_2.term = .no) ∨
       (e.description check_5263dfcf94ea_2.meaning = .no ∧ e.usage check_5263dfcf94ea_2.term = .yes)) :=
  conflict_iff check_5263dfcf94ea_2 e
example : tests check_5263dfcf94ea_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
