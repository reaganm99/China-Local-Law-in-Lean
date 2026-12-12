import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第十七条（节选）　商品生产经营者应当严格执行限制商品过度包装的强制性标准，
办理程度核对
-/
def check_8aaffd0a314c_17 : Rule := ⟨"商品生产经营者", .quality, "严格", "执行限制商品过度包装的强制性标准"⟩
theorem rule_8aaffd0a314c_17 (e : Evidence) :
    review check_8aaffd0a314c_17 e = .met ↔ fulfilled check_8aaffd0a314c_17 e :=
  met_iff check_8aaffd0a314c_17 e
example : tests check_8aaffd0a314c_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第十三条（节选）　建筑垃圾应当按照核准范围和要求进行处置。
行动与明示依据核对
-/
def check_66e083786c55_13 : Rule := ⟨"建筑垃圾", .reference, "按照核准范围和要求", "进行处置"⟩
theorem rule_66e083786c55_13 (e : Evidence) :
    review check_66e083786c55_13 e = .met ↔ fulfilled check_66e083786c55_13 e :=
  met_iff check_66e083786c55_13 e
example : tests check_66e083786c55_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第十六条（节选）　城市道路、建（构）筑物和设施应当按照照明设施规划和技术规范设置照明设施。
行动与明示依据核对
-/
def check_66e083786c55_16 : Rule := ⟨"城市道路、建（构）筑物和设施", .reference, "按照照明设施规划和技术规范", "设置照明设施"⟩
theorem rule_66e083786c55_16 (e : Evidence) :
    review check_66e083786c55_16 e = .met ↔ fulfilled check_66e083786c55_16 e :=
  met_iff check_66e083786c55_16 e
example : tests check_66e083786c55_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第六条（节选）　企业事业单位、其他社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_7e89b130f6b0_6 : Rule := ⟨"企业事业单位、其他社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_7e89b130f6b0_6 (e : Evidence) :
    review check_7e89b130f6b0_6 e = .met ↔ fulfilled check_7e89b130f6b0_6 e :=
  met_iff check_7e89b130f6b0_6 e
example : tests check_7e89b130f6b0_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第十三条（节选）　依照法律规定实行排污许可管理的企业事业单位和其他生产经营者，应当依法申请取得排污许可证，
行动合法性核对
-/
def check_05e1837b6982_13 : Rule := ⟨"依照法律规定实行排污许可管理的企业事业单位和其他生产经营者，", .lawful, "依法", "申请取得排污许可证"⟩
theorem rule_05e1837b6982_13 (e : Evidence) :
    review check_05e1837b6982_13 e = .met ↔ fulfilled check_05e1837b6982_13 e :=
  met_iff check_05e1837b6982_13 e
example : tests check_05e1837b6982_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第二十五条（节选）　低于Ⅲ类的应当逐步改善、提高水质。
办理程度核对
-/
def check_05e1837b6982_25 : Rule := ⟨"低于Ⅲ类的", .quality, "逐步", "改善、提高水质"⟩
theorem rule_05e1837b6982_25 (e : Evidence) :
    review check_05e1837b6982_25 e = .met ↔ fulfilled check_05e1837b6982_25 e :=
  met_iff check_05e1837b6982_25 e
example : tests check_05e1837b6982_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十二条（节选）　市、县（区）人民政府应当合理安排、布局农村饮用水水源，
办理程度核对
-/
def check_c3ea6ddcb00c_12 : Rule := ⟨"市、县（区）人民政府", .quality, "合理", "安排、布局农村饮用水水源"⟩
theorem rule_c3ea6ddcb00c_12 (e : Evidence) :
    review check_c3ea6ddcb00c_12 e = .met ↔ fulfilled check_c3ea6ddcb00c_12 e :=
  met_iff check_c3ea6ddcb00c_12 e
example : tests check_c3ea6ddcb00c_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第三十条（节选）　市、县（区）生态环境、水行政、住房和城乡建设等有关部门和饮用水水资源保护管理机构，应当按照各自职责建立健全巡查制度，
行动与明示依据核对
-/
def check_c3ea6ddcb00c_30 : Rule := ⟨"市、县（区）生态环境、水行政、住房和城乡建设等有关部门和饮用水水资源保护管理机构，", .reference, "按照各自职责", "建立健全巡查制度"⟩
theorem rule_c3ea6ddcb00c_30 (e : Evidence) :
    review check_c3ea6ddcb00c_30 e = .met ↔ fulfilled check_c3ea6ddcb00c_30 e :=
  met_iff check_c3ea6ddcb00c_30 e
example : tests check_c3ea6ddcb00c_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
