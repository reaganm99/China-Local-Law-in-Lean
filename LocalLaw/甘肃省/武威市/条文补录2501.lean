import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第十条（节选）　市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_2655412843ea_10 : Rule := ⟨"市人民代表大会有关专门委员会和常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_2655412843ea_10 (e : Evidence) :
    review check_2655412843ea_10 e = .met ↔ fulfilled check_2655412843ea_10 e :=
  met_iff check_2655412843ea_10 e
example : tests check_2655412843ea_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第二十八条（节选）　市、县（区）人民政府应当合理确定产业布局和发展规模，
办理程度核对
-/
def check_ded606e038a1_28 : Rule := ⟨"市、县（区）人民政府", .quality, "合理", "确定产业布局和发展规模"⟩
theorem rule_ded606e038a1_28 (e : Evidence) :
    review check_ded606e038a1_28 e = .met ↔ fulfilled check_ded606e038a1_28 e :=
  met_iff check_ded606e038a1_28 e
example : tests check_ded606e038a1_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第六条（节选）　单位和个人应当积极参与文明行为促进工作，
办理程度核对
-/
def check_1b3c8297760d_6 : Rule := ⟨"单位和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_1b3c8297760d_6 (e : Evidence) :
    review check_1b3c8297760d_6 e = .met ↔ fulfilled check_1b3c8297760d_6 e :=
  met_iff check_1b3c8297760d_6 e
example : tests check_1b3c8297760d_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四条（节选）　开发利用水资源应当优先利用地表水、限制开采地下水、充分利用非常规水。
行动优先性核对
-/
def check_4e54edfe860c_4 : Rule := ⟨"开发利用水资源", .priority, "优先", "利用地表水、限制开采地下水、充分利用非常规水"⟩
theorem rule_4e54edfe860c_4 (e : Evidence) :
    review check_4e54edfe860c_4 e = .met ↔ fulfilled check_4e54edfe860c_4 e :=
  met_iff check_4e54edfe860c_4 e
example : tests check_4e54edfe860c_4 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十一条（节选）　市、县（区）人民政府应当严格实行区域用水总量和强度控制，
办理程度核对
-/
def check_4e54edfe860c_11 : Rule := ⟨"市、县（区）人民政府", .quality, "严格", "实行区域用水总量和强度控制"⟩
theorem rule_4e54edfe860c_11 (e : Evidence) :
    review check_4e54edfe860c_11 e = .met ↔ fulfilled check_4e54edfe860c_11 e :=
  met_iff check_4e54edfe860c_11 e
example : tests check_4e54edfe860c_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十四条（节选）　新建、改建、扩建项目，建设单位应当依法落实节水设施建设责任，
行动合法性核对
-/
def check_4e54edfe860c_24 : Rule := ⟨"新建、改建、扩建项目，建设单位", .lawful, "依法", "落实节水设施建设责任"⟩
theorem rule_4e54edfe860c_24 (e : Evidence) :
    review check_4e54edfe860c_24 e = .met ↔ fulfilled check_4e54edfe860c_24 e :=
  met_iff check_4e54edfe860c_24 e
example : tests check_4e54edfe860c_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三十六条（节选）　国家机关、事业单位、社会团体及其他公共机构应当按照国家标准配备用水计量设施，
行动与明示依据核对
-/
def check_4e54edfe860c_36 : Rule := ⟨"国家机关、事业单位、社会团体及其他公共机构", .reference, "按照国家标准", "配备用水计量设施"⟩
theorem rule_4e54edfe860c_36 (e : Evidence) :
    review check_4e54edfe860c_36 e = .met ↔ fulfilled check_4e54edfe860c_36 e :=
  met_iff check_4e54edfe860c_36 e
example : tests check_4e54edfe860c_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三十九条（节选）　城乡绿化、道路降尘、环境卫生、建筑施工、车辆冲洗以及景观工程等用水应当优先使用非常规水源。
行动优先性核对
-/
def check_4e54edfe860c_39 : Rule := ⟨"城乡绿化、道路降尘、环境卫生、建筑施工、车辆冲洗以及景观工程等用水", .priority, "优先", "使用非常规水源"⟩
theorem rule_4e54edfe860c_39 (e : Evidence) :
    review check_4e54edfe860c_39 e = .met ↔ fulfilled check_4e54edfe860c_39 e :=
  met_iff check_4e54edfe860c_39 e
example : tests check_4e54edfe860c_39 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三十七条（节选）　沙化土地范围内营造的生态公益林，应当逐步纳入森林生态效益补偿范围，
办理程度核对
-/
def check_39c0eee88c4c_37 : Rule := ⟨"沙化土地范围内营造的生态公益林，", .quality, "逐步", "纳入森林生态效益补偿范围"⟩
theorem rule_39c0eee88c4c_37 (e : Evidence) :
    review check_39c0eee88c4c_37 e = .met ↔ fulfilled check_39c0eee88c4c_37 e :=
  met_iff check_39c0eee88c4c_37 e
example : tests check_39c0eee88c4c_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
