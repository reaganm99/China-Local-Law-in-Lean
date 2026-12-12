import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第十九条（节选）　中小学校调整后的富余资产和闲置校区应当优先设立幼儿园。
行动优先性核对
-/
def check_190ef75e96d2_19 : Rule := ⟨"中小学校调整后的富余资产和闲置校区", .priority, "优先", "设立幼儿园"⟩
theorem rule_190ef75e96d2_19 (e : Evidence) :
    review check_190ef75e96d2_19 e = .met ↔ fulfilled check_190ef75e96d2_19 e :=
  met_iff check_190ef75e96d2_19 e
example : tests check_190ef75e96d2_19 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第三十条（节选）　工程建设项目招标投标、土地使用权和矿业权出让、国有产权交易、政府采购等，以及适合以市场化方式配置的自然资源、资产股权、环境权等各类公共资源应当依法纳入公共资源交易平台进行交易。
行动合法性核对
-/
def check_17ce3eecf48b_30 : Rule := ⟨"工程建设项目招标投标、土地使用权和矿业权出让、国有产权交易、政府采购等，以及适合以市场化方式配置的自然资源、资产股权、环境权等各类公共资源", .lawful, "依法", "纳入公共资源交易平台进行交易"⟩
theorem rule_17ce3eecf48b_30 (e : Evidence) :
    review check_17ce3eecf48b_30 e = .met ↔ fulfilled check_17ce3eecf48b_30 e :=
  met_iff check_17ce3eecf48b_30 e
example : tests check_17ce3eecf48b_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第十六条（节选）　收费标准应当充分听取社会公众意见，
办理程度核对
-/
def check_076b07001083_16 : Rule := ⟨"收费标准", .quality, "充分", "听取社会公众意见"⟩
theorem rule_076b07001083_16 (e : Evidence) :
    review check_076b07001083_16 e = .met ↔ fulfilled check_076b07001083_16 e :=
  met_iff check_076b07001083_16 e
example : tests check_076b07001083_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第三十一条（节选）　垃圾消纳、中转场所应当按照规定设置遮挡围墙和车辆清洗设施，
行动与明示依据核对
-/
def check_3e99cd823179_31 : Rule := ⟨"垃圾消纳、中转场所", .reference, "按照规定", "设置遮挡围墙和车辆清洗设施"⟩
theorem rule_3e99cd823179_31 (e : Evidence) :
    review check_3e99cd823179_31 e = .met ↔ fulfilled check_3e99cd823179_31 e :=
  met_iff check_3e99cd823179_31 e
example : tests check_3e99cd823179_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第七条（节选）　各级人民政府对在大气污染防治中做出突出贡献的单位和个人应当依法给予表彰奖励。
行动合法性核对
-/
def check_3c1549533e0f_7 : Rule := ⟨"各级人民政府对在大气污染防治中做出突出贡献的单位和个人", .lawful, "依法", "给予表彰奖励"⟩
theorem rule_3c1549533e0f_7 (e : Evidence) :
    review check_3c1549533e0f_7 e = .met ↔ fulfilled check_3c1549533e0f_7 e :=
  met_iff check_3c1549533e0f_7 e
example : tests check_3c1549533e0f_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十条（节选）　市、县（市）、区人民政府应当科学合理安排用地，
办理程度核对
-/
def check_16e515d3cf45_10 : Rule := ⟨"市、县（市）、区人民政府", .quality, "科学合理", "安排用地"⟩
theorem rule_16e515d3cf45_10 (e : Evidence) :
    review check_16e515d3cf45_10 e = .met ↔ fulfilled check_16e515d3cf45_10 e :=
  met_iff check_16e515d3cf45_10 e
example : tests check_16e515d3cf45_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十八条（节选）　市、县（市、区）人民政府应当全面实施河长制，
办理程度核对
-/
def check_1626f539fee1_18 : Rule := ⟨"市、县（市、区）人民政府", .quality, "全面", "实施河长制"⟩
theorem rule_1626f539fee1_18 (e : Evidence) :
    review check_1626f539fee1_18 e = .met ↔ fulfilled check_1626f539fee1_18 e :=
  met_iff check_1626f539fee1_18 e
example : tests check_1626f539fee1_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
