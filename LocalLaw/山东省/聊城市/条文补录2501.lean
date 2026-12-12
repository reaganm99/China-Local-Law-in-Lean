import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第十三条（节选）　病残等特殊体质学生的体育科目考核，应当充分考虑其身体状况。
办理程度核对
-/
def check_b5d95046d618_13 : Rule := ⟨"病残等特殊体质学生的体育科目考核，", .quality, "充分", "考虑其身体状况"⟩
theorem rule_b5d95046d618_13 (e : Evidence) :
    review check_b5d95046d618_13 e = .met ↔ fulfilled check_b5d95046d618_13 e :=
  met_iff check_b5d95046d618_13 e
example : tests check_b5d95046d618_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第三十一条（节选）　教育和体育、发展改革、文化和旅游、水行政等部门应当充分利用黄河、京杭大运河、徒骇河、东昌湖、望岳湖等水资源优势，
办理程度核对
-/
def check_b5d95046d618_31 : Rule := ⟨"教育和体育、发展改革、文化和旅游、水行政等部门", .quality, "充分", "利用黄河、京杭大运河、徒骇河、东昌湖、望岳湖等水资源优势"⟩
theorem rule_b5d95046d618_31 (e : Evidence) :
    review check_b5d95046d618_31 e = .met ↔ fulfilled check_b5d95046d618_31 e :=
  met_iff check_b5d95046d618_31 e
example : tests check_b5d95046d618_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第五十条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_8cc1596624e5_50 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_8cc1596624e5_50 (e : Evidence) :
    review check_8cc1596624e5_50 e = .met ↔ fulfilled check_8cc1596624e5_50 e :=
  met_iff check_8cc1596624e5_50 e
example : tests check_8cc1596624e5_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第五十一条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与地方性法规草案起草工作；
行动时效性核对
-/
def check_8cc1596624e5_51 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与地方性法规草案起草工作"⟩
theorem rule_8cc1596624e5_51 (e : Evidence) :
    review check_8cc1596624e5_51 e = .met ↔ fulfilled check_8cc1596624e5_51 e :=
  met_iff check_8cc1596624e5_51 e
example : tests check_8cc1596624e5_51 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十七条（节选）　市、县（市、区）文化和旅游主管部门应当严格控制历史文化名城、名镇、名村等保护对象旅游活动的强度，
办理程度核对
-/
def check_3fcc33cad437_57 : Rule := ⟨"市、县（市、区）文化和旅游主管部门", .quality, "严格", "控制历史文化名城、名镇、名村等保护对象旅游活动的强度"⟩
theorem rule_3fcc33cad437_57 (e : Evidence) :
    review check_3fcc33cad437_57 e = .met ↔ fulfilled check_3fcc33cad437_57 e :=
  met_iff check_3fcc33cad437_57 e
example : tests check_3fcc33cad437_57 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第二十二条（节选）　乡镇（街道）网格化服务管理机构应当按照规定向专职网格员支付劳动报酬，
行动与明示依据核对
-/
def check_2e5a840703cc_22 : Rule := ⟨"乡镇（街道）网格化服务管理机构", .reference, "按照规定", "向专职网格员支付劳动报酬"⟩
theorem rule_2e5a840703cc_22 (e : Evidence) :
    review check_2e5a840703cc_22 e = .met ↔ fulfilled check_2e5a840703cc_22 e :=
  met_iff check_2e5a840703cc_22 e
example : tests check_2e5a840703cc_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当积极组织开展造林绿化，
办理程度核对
-/
def check_f51297b3b9c9_48 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "组织开展造林绿化"⟩
theorem rule_f51297b3b9c9_48 (e : Evidence) :
    review check_f51297b3b9c9_48 e = .met ↔ fulfilled check_f51297b3b9c9_48 e :=
  met_iff check_f51297b3b9c9_48 e
example : tests check_f51297b3b9c9_48 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十三条（节选）　物质文化遗产保护责任人应当依法履行修缮、保养等责任，
行动合法性核对
-/
def check_3f97e241c666_13 : Rule := ⟨"物质文化遗产保护责任人", .lawful, "依法", "履行修缮、保养等责任"⟩
theorem rule_3f97e241c666_13 (e : Evidence) :
    review check_3f97e241c666_13 e = .met ↔ fulfilled check_3f97e241c666_13 e :=
  met_iff check_3f97e241c666_13 e
example : tests check_3f97e241c666_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第十九条（节选）　监护人应当认真履行对未成年人的监护职责和抚养义务，
办理程度核对
-/
def check_fe26c23acc48_19 : Rule := ⟨"监护人", .quality, "认真", "履行对未成年人的监护职责和抚养义务"⟩
theorem rule_fe26c23acc48_19 (e : Evidence) :
    review check_fe26c23acc48_19 e = .met ↔ fulfilled check_fe26c23acc48_19 e :=
  met_iff check_fe26c23acc48_19 e
example : tests check_fe26c23acc48_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第五条（节选）　节约集约利用水资源，应当优先满足城乡居民生活用水需要，
行动优先性核对
-/
def check_6f6df8c23dc0_5 : Rule := ⟨"节约集约利用水资源，", .priority, "优先", "满足城乡居民生活用水需要"⟩
theorem rule_6f6df8c23dc0_5 (e : Evidence) :
    review check_6f6df8c23dc0_5 e = .met ↔ fulfilled check_6f6df8c23dc0_5 e :=
  met_iff check_6f6df8c23dc0_5 e
example : tests check_6f6df8c23dc0_5 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
