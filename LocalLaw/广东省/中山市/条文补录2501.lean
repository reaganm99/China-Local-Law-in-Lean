import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第九条（节选）　新建、扩建、改建工程项目应当按照规定建设相应的供水设施，
行动与明示依据核对
-/
def check_16538e860a12_9 : Rule := ⟨"新建、扩建、改建工程项目", .reference, "按照规定", "建设相应的供水设施"⟩
theorem rule_16538e860a12_9 (e : Evidence) :
    review check_16538e860a12_9 e = .met ↔ fulfilled check_16538e860a12_9 e :=
  met_iff check_16538e860a12_9 e
example : tests check_16538e860a12_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第十条（节选）　新建住宅的供水设施应当按照一户一表、水表出户设置的要求进行设计和施工。
行动与明示依据核对
-/
def check_16538e860a12_10 : Rule := ⟨"新建住宅的供水设施", .reference, "按照一户一表、水表出户设置的要求", "进行设计和施工"⟩
theorem rule_16538e860a12_10 (e : Evidence) :
    review check_16538e860a12_10 e = .met ↔ fulfilled check_16538e860a12_10 e :=
  met_iff check_16538e860a12_10 e
example : tests check_16538e860a12_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第十四条（节选）　向水体排放水污染物的企业事业单位和其他生产经营者应当按照规定设置排污口并设立标志牌，
行动与明示依据核对
-/
def check_a0789d8a85d8_14 : Rule := ⟨"向水体排放水污染物的企业事业单位和其他生产经营者", .reference, "按照规定", "设置排污口并设立标志牌"⟩
theorem rule_a0789d8a85d8_14 (e : Evidence) :
    review check_a0789d8a85d8_14 e = .met ↔ fulfilled check_a0789d8a85d8_14 e :=
  met_iff check_a0789d8a85d8_14 e
example : tests check_a0789d8a85d8_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第六条（节选）　广播、电视、报刊、网络等新闻媒体应当积极开展海绵城市公益宣传、科普教育和舆论监督，
办理程度核对
-/
def check_946b43d36635_6 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .quality, "积极", "开展海绵城市公益宣传、科普教育和舆论监督"⟩
theorem rule_946b43d36635_6 (e : Evidence) :
    review check_946b43d36635_6 e = .met ↔ fulfilled check_946b43d36635_6 e :=
  met_iff check_946b43d36635_6 e
example : tests check_946b43d36635_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第十条（节选）　本市新建区域应当全面落实海绵城市专项规划，
办理程度核对
-/
def check_946b43d36635_10 : Rule := ⟨"本市新建区域", .quality, "全面", "落实海绵城市专项规划"⟩
theorem rule_946b43d36635_10 (e : Evidence) :
    review check_946b43d36635_10 e = .met ↔ fulfilled check_946b43d36635_10 e :=
  met_iff check_946b43d36635_10 e
example : tests check_946b43d36635_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
