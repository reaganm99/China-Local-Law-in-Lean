import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第七条（节选）　市、县（市）区人民政府应当合理建设乡村生活垃圾收集、转运和处置设施，
办理程度核对
-/
def check_89e75b2d1ba3_7 : Rule := ⟨"市、县（市）区人民政府", .quality, "合理", "建设乡村生活垃圾收集、转运和处置设施"⟩
theorem rule_89e75b2d1ba3_7 (e : Evidence) :
    review check_89e75b2d1ba3_7 e = .met ↔ fulfilled check_89e75b2d1ba3_7 e :=
  met_iff check_89e75b2d1ba3_7 e
example : tests check_89e75b2d1ba3_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第八条（节选）　城市绿化规划与建设应当充分利用本地自然和人文条件，
办理程度核对
-/
def check_3161adc50523_8 : Rule := ⟨"城市绿化规划与建设", .quality, "充分", "利用本地自然和人文条件"⟩
theorem rule_3161adc50523_8 (e : Evidence) :
    review check_3161adc50523_8 e = .met ↔ fulfilled check_3161adc50523_8 e :=
  met_iff check_3161adc50523_8 e
example : tests check_3161adc50523_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第十四条（节选）　建设单位应当按照批准的设计方案进行施工。
行动与明示依据核对
-/
def check_3161adc50523_14 : Rule := ⟨"建设单位", .reference, "按照批准的设计方案", "进行施工"⟩
theorem rule_3161adc50523_14 (e : Evidence) :
    review check_3161adc50523_14 e = .met ↔ fulfilled check_3161adc50523_14 e :=
  met_iff check_3161adc50523_14 e
example : tests check_3161adc50523_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第三条（节选）　住房和城乡建设、发展改革、自然资源、市场监管、应急管理、人防、城管等主管部门以及街道办事处、居民委员会等，应当依法履行物业管理监督职责。
行动合法性核对
-/
def check_b7b2a3de0bfb_3 : Rule := ⟨"住房和城乡建设、发展改革、自然资源、市场监管、应急管理、人防、城管等主管部门以及街道办事处、居民委员会等，", .lawful, "依法", "履行物业管理监督职责"⟩
theorem rule_b7b2a3de0bfb_3 (e : Evidence) :
    review check_b7b2a3de0bfb_3 e = .met ↔ fulfilled check_b7b2a3de0bfb_3 e :=
  met_iff check_b7b2a3de0bfb_3 e
example : tests check_b7b2a3de0bfb_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第六条（节选）　水行政主管部门是河道管理的主管部门，应当依法编制河道保护与治理规划、采砂规划和年度采砂计划，
行动合法性核对
-/
def check_88d1553d1381_6 : Rule := ⟨"水行政主管部门是河道管理的主管部门，", .lawful, "依法", "编制河道保护与治理规划、采砂规划和年度采砂计划"⟩
theorem rule_88d1553d1381_6 (e : Evidence) :
    review check_88d1553d1381_6 e = .met ↔ fulfilled check_88d1553d1381_6 e :=
  met_iff check_88d1553d1381_6 e
example : tests check_88d1553d1381_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第九条（节选）　新城区（包括城市新区、各类园区、成片开发区）应当全面落实海绵城市建设要求。
办理程度核对
-/
def check_15444477d86f_9 : Rule := ⟨"新城区（包括城市新区、各类园区、成片开发区）", .quality, "全面", "落实海绵城市建设要求"⟩
theorem rule_15444477d86f_9 (e : Evidence) :
    review check_15444477d86f_9 e = .met ↔ fulfilled check_15444477d86f_9 e :=
  met_iff check_15444477d86f_9 e
example : tests check_15444477d86f_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第十二条（节选）　在辽河流域河道管理范围内从事水利工程和其他工程建设的，应当严格落实环保措施，
办理程度核对
-/
def check_de4a95e35f95_12 : Rule := ⟨"在辽河流域河道管理范围内从事水利工程和其他工程建设的，", .quality, "严格", "落实环保措施"⟩
theorem rule_de4a95e35f95_12 (e : Evidence) :
    review check_de4a95e35f95_12 e = .met ↔ fulfilled check_de4a95e35f95_12 e :=
  met_iff check_de4a95e35f95_12 e
example : tests check_de4a95e35f95_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
