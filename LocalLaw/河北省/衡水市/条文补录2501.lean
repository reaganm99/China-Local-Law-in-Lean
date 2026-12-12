import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第二十条（节选）　城市绿化、道路清扫、车辆冲洗、建筑施工、人工水景、水上娱乐项目、人工造雪以及生态景观等用水，应当优先使用符合要求的再生水。
行动优先性核对
-/
def check_c03a27a1bde6_20 : Rule := ⟨"城市绿化、道路清扫、车辆冲洗、建筑施工、人工水景、水上娱乐项目、人工造雪以及生态景观等用水，", .priority, "优先", "使用符合要求的再生水"⟩
theorem rule_c03a27a1bde6_20 (e : Evidence) :
    review check_c03a27a1bde6_20 e = .met ↔ fulfilled check_c03a27a1bde6_20 e :=
  met_iff check_c03a27a1bde6_20 e
example : tests check_c03a27a1bde6_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第十八条（节选）　新建居民住宅应当按照一户一表、水表出户、计量到户的要求进行设计和建设。
行动与明示依据核对
-/
def check_08883c70dd4b_18 : Rule := ⟨"新建居民住宅", .reference, "按照一户一表、水表出户、计量到户的要求", "进行设计和建设"⟩
theorem rule_08883c70dd4b_18 (e : Evidence) :
    review check_08883c70dd4b_18 e = .met ↔ fulfilled check_08883c70dd4b_18 e :=
  met_iff check_08883c70dd4b_18 e
example : tests check_08883c70dd4b_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第十九条（节选）　新建居民住宅，结算水表用水端以前的城市供水设施，建设单位应当依法移交供水单位统一管理维护。
行动合法性核对
-/
def check_08883c70dd4b_19 : Rule := ⟨"新建居民住宅，结算水表用水端以前的城市供水设施，建设单位", .lawful, "依法", "移交供水单位统一管理维护"⟩
theorem rule_08883c70dd4b_19 (e : Evidence) :
    review check_08883c70dd4b_19 e = .met ↔ fulfilled check_08883c70dd4b_19 e :=
  met_iff check_08883c70dd4b_19 e
example : tests check_08883c70dd4b_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第四十三条（节选）　市政、绿化、景观、环卫等城市公用事业用水，应当优先使用再生水和雨水，
行动优先性核对
-/
def check_08883c70dd4b_43 : Rule := ⟨"市政、绿化、景观、环卫等城市公用事业用水，", .priority, "优先", "使用再生水和雨水"⟩
theorem rule_08883c70dd4b_43 (e : Evidence) :
    review check_08883c70dd4b_43 e = .met ↔ fulfilled check_08883c70dd4b_43 e :=
  met_iff check_08883c70dd4b_43 e
example : tests check_08883c70dd4b_43 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第十五条（节选）　相关部门和排污单位应当严格落实应急响应措施。
办理程度核对
-/
def check_9eefe054f758_15 : Rule := ⟨"相关部门和排污单位", .quality, "严格", "落实应急响应措施"⟩
theorem rule_9eefe054f758_15 (e : Evidence) :
    review check_9eefe054f758_15 e = .met ↔ fulfilled check_9eefe054f758_15 e :=
  met_iff check_9eefe054f758_15 e
example : tests check_9eefe054f758_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第三十一条（节选）　市、县（市、区）人民代表大会及其常务委员会应当依法对文明行为促进工作进行监督，
行动合法性核对
-/
def check_a072fd6734b9_31 : Rule := ⟨"市、县（市、区）人民代表大会及其常务委员会", .lawful, "依法", "对文明行为促进工作进行监督"⟩
theorem rule_a072fd6734b9_31 (e : Evidence) :
    review check_a072fd6734b9_31 e = .met ↔ fulfilled check_a072fd6734b9_31 e :=
  met_iff check_a072fd6734b9_31 e
example : tests check_a072fd6734b9_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第五条（节选）　发展改革、财政、数据和政务服务、自然资源和规划、住房城乡建设、水行政、生态环境、交通运输、气象、园林等相关部门和单位，应当按照各自职责做好海绵城市建设管理相关工作。
行动与明示依据核对
-/
def check_a9f786702985_5 : Rule := ⟨"发展改革、财政、数据和政务服务、自然资源和规划、住房城乡建设、水行政、生态环境、交通运输、气象、园林等相关部门和单位，", .reference, "按照各自职责", "做好海绵城市建设管理相关工作"⟩
theorem rule_a9f786702985_5 (e : Evidence) :
    review check_a9f786702985_5 e = .met ↔ fulfilled check_a9f786702985_5 e :=
  met_iff check_a9f786702985_5 e
example : tests check_a9f786702985_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第二十九条（节选）　市、县级人民政府应当合理确定工业发展布局和规模，
办理程度核对
-/
def check_3c866d3e024b_29 : Rule := ⟨"市、县级人民政府", .quality, "合理", "确定工业发展布局和规模"⟩
theorem rule_3c866d3e024b_29 (e : Evidence) :
    review check_3c866d3e024b_29 e = .met ↔ fulfilled check_3c866d3e024b_29 e :=
  met_iff check_3c866d3e024b_29 e
example : tests check_3c866d3e024b_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第四十四条（节选）　城市环境卫生、建筑施工、道路喷洒等市政用水，应当优先使用再生水。
行动优先性核对
-/
def check_3c866d3e024b_44 : Rule := ⟨"城市环境卫生、建筑施工、道路喷洒等市政用水，", .priority, "优先", "使用再生水"⟩
theorem rule_3c866d3e024b_44 (e : Evidence) :
    review check_3c866d3e024b_44 e = .met ↔ fulfilled check_3c866d3e024b_44 e :=
  met_iff check_3c866d3e024b_44 e
example : tests check_3c866d3e024b_44 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
