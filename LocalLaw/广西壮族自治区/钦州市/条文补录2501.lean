import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第十四条（节选）　新建国家机关、学校、医院、文化体育场所等公共建筑及新建的高架桥、人行天桥、道路围栏等市政公用设施，适宜立体绿化的，应当按照相关标准实施立体绿化。
行动与明示依据核对
-/
def check_e36e2f459f74_14 : Rule := ⟨"新建国家机关、学校、医院、文化体育场所等公共建筑及新建的高架桥、人行天桥、道路围栏等市政公用设施，适宜立体绿化的，", .reference, "按照相关标准", "实施立体绿化"⟩
theorem rule_e36e2f459f74_14 (e : Evidence) :
    review check_e36e2f459f74_14 e = .met ↔ fulfilled check_e36e2f459f74_14 e :=
  met_iff check_e36e2f459f74_14 e
example : tests check_e36e2f459f74_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第六条（节选）　发展和改革、财政、自然资源、应急管理、城市管理行政执法等主管部门，应当按照各自职责做好历史文化街区的保护管理工作。
行动与明示依据核对
-/
def check_c2d1111a3d47_6 : Rule := ⟨"发展和改革、财政、自然资源、应急管理、城市管理行政执法等主管部门，", .reference, "按照各自职责", "做好历史文化街区的保护管理工作"⟩
theorem rule_c2d1111a3d47_6 (e : Evidence) :
    review check_c2d1111a3d47_6 e = .met ↔ fulfilled check_c2d1111a3d47_6 e :=
  met_iff check_c2d1111a3d47_6 e
example : tests check_c2d1111a3d47_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第二十一条（节选）　历史建筑的保护责任人应当按照保护规划和保护图则的要求进行维护修缮，
行动与明示依据核对
-/
def check_c2d1111a3d47_21 : Rule := ⟨"历史建筑的保护责任人", .reference, "按照保护规划和保护图则的要求", "进行维护修缮"⟩
theorem rule_c2d1111a3d47_21 (e : Evidence) :
    review check_c2d1111a3d47_21 e = .met ↔ fulfilled check_c2d1111a3d47_21 e :=
  met_iff check_c2d1111a3d47_21 e
example : tests check_c2d1111a3d47_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第二十四条（节选）　采矿权人停办、关闭坭兴陶土开采点，应当依法做好开采点安全、水土保持、土地复垦、植被恢复等环境保护工作。
行动合法性核对
-/
def check_5dae1cc927b7_24 : Rule := ⟨"采矿权人停办、关闭坭兴陶土开采点，", .lawful, "依法", "做好开采点安全、水土保持、土地复垦、植被恢复等环境保护工作"⟩
theorem rule_5dae1cc927b7_24 (e : Evidence) :
    review check_5dae1cc927b7_24 e = .met ↔ fulfilled check_5dae1cc927b7_24 e :=
  met_iff check_5dae1cc927b7_24 e
example : tests check_5dae1cc927b7_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十六条（节选）　有关的专门委员会、常务委员会法制工作机构应当提前参与有关法规草案的调研、起草、论证等相关工作，
行动时效性核对
-/
def check_43791976b6d3_16 : Rule := ⟨"有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关法规草案的调研、起草、论证等相关工作"⟩
theorem rule_43791976b6d3_16 (e : Evidence) :
    review check_43791976b6d3_16 e = .met ↔ fulfilled check_43791976b6d3_16 e :=
  met_iff check_43791976b6d3_16 e
example : tests check_43791976b6d3_16 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十九条（节选）　根据立法计划安排提请常务委员会审议的法规案，提案人应当按照立法计划确定的时间提请常务委员会审议，
行动与明示依据核对
-/
def check_43791976b6d3_19 : Rule := ⟨"根据立法计划安排提请常务委员会审议的法规案，提案人", .reference, "按照立法计划", "确定的时间提请常务委员会审议"⟩
theorem rule_43791976b6d3_19 (e : Evidence) :
    review check_43791976b6d3_19 e = .met ↔ fulfilled check_43791976b6d3_19 e :=
  met_iff check_43791976b6d3_19 e
example : tests check_43791976b6d3_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第五条（节选）　考评单位应当根据年度绩效考评工作方案开展绩效考评，
行动与明示依据核对
-/
def check_92d9d18e5196_5 : Rule := ⟨"考评单位", .reference, "根据年度绩效考评工作方案", "开展绩效考评"⟩
theorem rule_92d9d18e5196_5 (e : Evidence) :
    review check_92d9d18e5196_5 e = .met ↔ fulfilled check_92d9d18e5196_5 e :=
  met_iff check_92d9d18e5196_5 e
example : tests check_92d9d18e5196_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第十三条（节选）　年度绩效目标确定后，因重大决策调整、不可抗力等因素确需调整的，考评单位、责任单位应当按照程序报请批准。
行动与明示依据核对
-/
def check_92d9d18e5196_13 : Rule := ⟨"年度绩效目标确定后，因重大决策调整、不可抗力等因素确需调整的，考评单位、责任单位", .reference, "按照程序", "报请批准"⟩
theorem rule_92d9d18e5196_13 (e : Evidence) :
    review check_92d9d18e5196_13 e = .met ↔ fulfilled check_92d9d18e5196_13 e :=
  met_iff check_92d9d18e5196_13 e
example : tests check_92d9d18e5196_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
