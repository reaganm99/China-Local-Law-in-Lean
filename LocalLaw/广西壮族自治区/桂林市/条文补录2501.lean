import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第十七条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会应当提前参与有关方面的立法项目的调研、起草、论证等相关工作，
行动时效性核对
-/
def check_fdd75db03942_17 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作委员会", .timing, "提前", "参与有关方面的立法项目的调研、起草、论证等相关工作"⟩
theorem rule_fdd75db03942_17 (e : Evidence) :
    review check_fdd75db03942_17 e = .met ↔ fulfilled check_fdd75db03942_17 e :=
  met_iff check_fdd75db03942_17 e
example : tests check_fdd75db03942_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第十二条（节选）　市和县（市）人民政府住房城乡建设、城市管理、林业和园林、交通运输、水利等部门应当按照各自职责将海绵城市建设内容纳入工程质量监督范围，
行动与明示依据核对
-/
def check_a67b02c10b18_12 : Rule := ⟨"市和县（市）人民政府住房城乡建设、城市管理、林业和园林、交通运输、水利等部门", .reference, "按照各自职责", "将海绵城市建设内容纳入工程质量监督范围"⟩
theorem rule_a67b02c10b18_12 (e : Evidence) :
    review check_a67b02c10b18_12 e = .met ↔ fulfilled check_a67b02c10b18_12 e :=
  met_iff check_a67b02c10b18_12 e
example : tests check_a67b02c10b18_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第十条（节选）　市、县级人民政府文物行政主管部门应当根据石刻保护的需要编制保护规划，
行动与明示依据核对
-/
def check_3054a57c1cae_10 : Rule := ⟨"市、县级人民政府文物行政主管部门", .reference, "根据石刻保护的需要", "编制保护规划"⟩
theorem rule_3054a57c1cae_10 (e : Evidence) :
    review check_3054a57c1cae_10 e = .met ↔ fulfilled check_3054a57c1cae_10 e :=
  met_iff check_3054a57c1cae_10 e
example : tests check_3054a57c1cae_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第六条（节选）　市、县级人民政府应当依法建立健全红军长征湘江战役红色资源巡查制度和保护责任人制度，
行动合法性核对
-/
def check_dc4a1faa0598_6 : Rule := ⟨"市、县级人民政府", .lawful, "依法", "建立健全红军长征湘江战役红色资源巡查制度和保护责任人制度"⟩
theorem rule_dc4a1faa0598_6 (e : Evidence) :
    review check_dc4a1faa0598_6 e = .met ↔ fulfilled check_dc4a1faa0598_6 e :=
  met_iff check_dc4a1faa0598_6 e
example : tests check_dc4a1faa0598_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第五条（节选）　市人民政府对青狮潭水库饮用水水源保护负总责，灵川县人民政府按照属地管理原则对青狮潭水库饮用水水源保护相关工作负责，饮用水水源保护区范围内的乡镇人民政府应当依法做好本行政区域内饮用水水源保护的相关工作。
行动合法性核对
-/
def check_d6a1c16629ae_5 : Rule := ⟨"市人民政府对青狮潭水库饮用水水源保护负总责，灵川县人民政府按照属地管理原则对青狮潭水库饮用水水源保护相关工作负责，饮用水水源保护区范围内的乡镇人民政府", .lawful, "依法", "做好本行政区域内饮用水水源保护的相关工作"⟩
theorem rule_d6a1c16629ae_5 (e : Evidence) :
    review check_d6a1c16629ae_5 e = .met ↔ fulfilled check_d6a1c16629ae_5 e :=
  met_iff check_d6a1c16629ae_5 e
example : tests check_d6a1c16629ae_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
