import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四十条（节选）　市、县（市、区）人民政府应当逐步开展长期护理保障工作，
办理程度核对
-/
def check_63739f6a5d7f_40 : Rule := ⟨"市、县（市、区）人民政府", .quality, "逐步", "开展长期护理保障工作"⟩
theorem rule_63739f6a5d7f_40 (e : Evidence) :
    review check_63739f6a5d7f_40 e = .met ↔ fulfilled check_63739f6a5d7f_40 e :=
  met_iff check_63739f6a5d7f_40 e
example : tests check_63739f6a5d7f_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十三条（节选）　市、县（市、区）人民政府应当按照国家规定支持公立基层医疗卫生机构实行符合行业特点的岗位绩效工资制度。
行动与明示依据核对
-/
def check_e566fd6e885a_13 : Rule := ⟨"市、县（市、区）人民政府", .reference, "按照国家规定", "支持公立基层医疗卫生机构实行符合行业特点的岗位绩效工资制度"⟩
theorem rule_e566fd6e885a_13 (e : Evidence) :
    review check_e566fd6e885a_13 e = .met ↔ fulfilled check_e566fd6e885a_13 e :=
  met_iff check_e566fd6e885a_13 e
example : tests check_e566fd6e885a_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第十九条（节选）　列为全国重点文物保护单位的古堡所有人、管理使用人应当依法建立专职消防队，
行动合法性核对
-/
def check_ac4325271650_19 : Rule := ⟨"列为全国重点文物保护单位的古堡所有人、管理使用人", .lawful, "依法", "建立专职消防队"⟩
theorem rule_ac4325271650_19 (e : Evidence) :
    review check_ac4325271650_19 e = .met ↔ fulfilled check_ac4325271650_19 e :=
  met_iff check_ac4325271650_19 e
example : tests check_ac4325271650_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第五条（节选）　市、县（市、区）人民政府及其行政管理部门、乡（镇）人民政府、街道办事处应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_e810d1c5a589_5 : Rule := ⟨"市、县（市、区）人民政府及其行政管理部门、乡（镇）人民政府、街道办事处", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_e810d1c5a589_5 (e : Evidence) :
    review check_e810d1c5a589_5 e = .met ↔ fulfilled check_e810d1c5a589_5 e :=
  met_iff check_e810d1c5a589_5 e
example : tests check_e810d1c5a589_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第二十四条（节选）　进村道路、村庄道路连接线应当按照公路工程技术标准进行建设和改造，
行动与明示依据核对
-/
def check_f1fafba5e8d3_24 : Rule := ⟨"进村道路、村庄道路连接线", .reference, "按照公路工程技术标准", "进行建设和改造"⟩
theorem rule_f1fafba5e8d3_24 (e : Evidence) :
    review check_f1fafba5e8d3_24 e = .met ↔ fulfilled check_f1fafba5e8d3_24 e :=
  met_iff check_f1fafba5e8d3_24 e
example : tests check_f1fafba5e8d3_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第二十九条（节选）　市、县（市、区）人民政府有关部门及其工作人员在民宿经营监督管理工作中应当严格规范公正文明执法，
办理程度核对
-/
def check_2f93ba61a67d_29 : Rule := ⟨"市、县（市、区）人民政府有关部门及其工作人员在民宿经营监督管理工作中", .quality, "严格", "规范公正文明执法"⟩
theorem rule_2f93ba61a67d_29 (e : Evidence) :
    review check_2f93ba61a67d_29 e = .met ↔ fulfilled check_2f93ba61a67d_29 e :=
  met_iff check_2f93ba61a67d_29 e
example : tests check_2f93ba61a67d_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当依法提出饮用水水源保护区划定方案，
行动合法性核对
-/
def check_597826c4111f_21 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "提出饮用水水源保护区划定方案"⟩
theorem rule_597826c4111f_21 (e : Evidence) :
    review check_597826c4111f_21 e = .met ↔ fulfilled check_597826c4111f_21 e :=
  met_iff check_597826c4111f_21 e
example : tests check_597826c4111f_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第十五条（节选）　湿地公园内的古村落、宗教寺庙、遗迹遗址、特色建筑、石雕石刻等文化资源，应当依法予以保护。
行动合法性核对
-/
def check_2b42f313ba9f_15 : Rule := ⟨"湿地公园内的古村落、宗教寺庙、遗迹遗址、特色建筑、石雕石刻等文化资源，", .lawful, "依法", "予以保护"⟩
theorem rule_2b42f313ba9f_15 (e : Evidence) :
    review check_2b42f313ba9f_15 e = .met ↔ fulfilled check_2b42f313ba9f_15 e :=
  met_iff check_2b42f313ba9f_15 e
example : tests check_2b42f313ba9f_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第十八条（节选）　市、县（市、区）人民政府组织开展湿地保护与修复，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_2b42f313ba9f_18 : Rule := ⟨"市、县（市、区）人民政府组织开展湿地保护与修复，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_2b42f313ba9f_18 (e : Evidence) :
    review check_2b42f313ba9f_18 e = .met ↔ fulfilled check_2b42f313ba9f_18 e :=
  met_iff check_2b42f313ba9f_18 e
example : tests check_2b42f313ba9f_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第四十八条（节选）　供电、供水、供热、供气、通信、有线电视等专业经营单位，应当依法承担物业管理区域内相关管线和设施设备的维修、养护的责任和费用。
行动合法性核对
-/
def check_c1de956f4ed7_48 : Rule := ⟨"供电、供水、供热、供气、通信、有线电视等专业经营单位，", .lawful, "依法", "承担物业管理区域内相关管线和设施设备的维修、养护的责任和费用"⟩
theorem rule_c1de956f4ed7_48 (e : Evidence) :
    review check_c1de956f4ed7_48 e = .met ↔ fulfilled check_c1de956f4ed7_48 e :=
  met_iff check_c1de956f4ed7_48 e
example : tests check_c1de956f4ed7_48 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第二十四条（节选）　车站、轨道交通站、行人过街设施、机场等公众聚集场所的电梯，电梯使用单位应当优先委托电梯制造单位实施维护保养，
行动优先性核对
-/
def check_902c95b2f951_24 : Rule := ⟨"车站、轨道交通站、行人过街设施、机场等公众聚集场所的电梯，电梯使用单位", .priority, "优先", "委托电梯制造单位实施维护保养"⟩
theorem rule_902c95b2f951_24 (e : Evidence) :
    review check_902c95b2f951_24 e = .met ↔ fulfilled check_902c95b2f951_24 e :=
  met_iff check_902c95b2f951_24 e
example : tests check_902c95b2f951_24 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
