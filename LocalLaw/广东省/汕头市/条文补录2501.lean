import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第十条（节选）　市人民代表大会专门委员会、市人大常委会工作机构应当认真研究各方面意见；
办理程度核对
-/
def check_a3f05af6d4be_10 : Rule := ⟨"市人民代表大会专门委员会、市人大常委会工作机构", .quality, "认真", "研究各方面意见"⟩
theorem rule_a3f05af6d4be_10 (e : Evidence) :
    review check_a3f05af6d4be_10 e = .met ↔ fulfilled check_a3f05af6d4be_10 e :=
  met_iff check_a3f05af6d4be_10 e
example : tests check_a3f05af6d4be_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_bc010170df86_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_bc010170df86_5 (e : Evidence) :
    review check_bc010170df86_5 e = .met ↔ fulfilled check_bc010170df86_5 e :=
  met_iff check_bc010170df86_5 e
example : tests check_bc010170df86_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十一条（节选）　市、区（县）人民政府应当优先安排并足额拨付资金，
行动优先性核对
-/
def check_807c81afc841_11 : Rule := ⟨"市、区（县）人民政府", .priority, "优先", "安排并足额拨付资金"⟩
theorem rule_807c81afc841_11 (e : Evidence) :
    review check_807c81afc841_11 e = .met ↔ fulfilled check_807c81afc841_11 e :=
  met_iff check_807c81afc841_11 e
example : tests check_807c81afc841_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十八条（节选）　各级人民政府及其财政、审计、监察、价格和教育等行政主管部门，应当按照各自职责加强对基础教育经费筹措、使用和管理情况的监督检查。
行动与明示依据核对
-/
def check_807c81afc841_18 : Rule := ⟨"各级人民政府及其财政、审计、监察、价格和教育等行政主管部门，", .reference, "按照各自职责", "加强对基础教育经费筹措、使用和管理情况的监督检查"⟩
theorem rule_807c81afc841_18 (e : Evidence) :
    review check_807c81afc841_18 e = .met ↔ fulfilled check_807c81afc841_18 e :=
  met_iff check_807c81afc841_18 e
example : tests check_807c81afc841_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第十一条（节选）　旅游资源开发者和旅游景区（点）管理者，应当按照专项旅游资源开发保护方案做好旅游资源的保护工作。
行动与明示依据核对
-/
def check_80080adb45c9_11 : Rule := ⟨"旅游资源开发者和旅游景区（点）管理者，", .reference, "按照专项旅游资源开发保护方案", "做好旅游资源的保护工作"⟩
theorem rule_80080adb45c9_11 (e : Evidence) :
    review check_80080adb45c9_11 e = .met ↔ fulfilled check_80080adb45c9_11 e :=
  met_iff check_80080adb45c9_11 e
example : tests check_80080adb45c9_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第十三条（节选）　旅游资源开发建设项目应当依法进行环境影响评价。
行动合法性核对
-/
def check_80080adb45c9_13 : Rule := ⟨"旅游资源开发建设项目", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_80080adb45c9_13 (e : Evidence) :
    review check_80080adb45c9_13 e = .met ↔ fulfilled check_80080adb45c9_13 e :=
  met_iff check_80080adb45c9_13 e
example : tests check_80080adb45c9_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第三条（节选）　殡葬管理工作应当全面实行火葬，
办理程度核对
-/
def check_f739e30f605d_3 : Rule := ⟨"殡葬管理工作", .quality, "全面", "实行火葬"⟩
theorem rule_f739e30f605d_3 (e : Evidence) :
    review check_f739e30f605d_3 e = .met ↔ fulfilled check_f739e30f605d_3 e :=
  met_iff check_f739e30f605d_3 e
example : tests check_f739e30f605d_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第六条（节选）　练江流域各级河长应当依法履行河长职责，
行动合法性核对
-/
def check_1a86ba00de2b_6 : Rule := ⟨"练江流域各级河长", .lawful, "依法", "履行河长职责"⟩
theorem rule_1a86ba00de2b_6 (e : Evidence) :
    review check_1a86ba00de2b_6 e = .met ↔ fulfilled check_1a86ba00de2b_6 e :=
  met_iff check_1a86ba00de2b_6 e
example : tests check_1a86ba00de2b_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第十七条（节选）　练江流域内的区城镇排水与污水处理主管部门和镇人民政府（街道办事处）应当按职责加强对辖区内管网和污水处理设施运营的规范化管理，
行动与明示依据核对
-/
def check_1a86ba00de2b_17 : Rule := ⟨"练江流域内的区城镇排水与污水处理主管部门和镇人民政府（街道办事处）", .reference, "按职责", "加强对辖区内管网和污水处理设施运营的规范化管理"⟩
theorem rule_1a86ba00de2b_17 (e : Evidence) :
    review check_1a86ba00de2b_17 e = .met ↔ fulfilled check_1a86ba00de2b_17 e :=
  met_iff check_1a86ba00de2b_17 e
example : tests check_1a86ba00de2b_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第九条（节选）　供电企业和用户应当根据平等自愿、协商一致的原则签订供用电合同，
行动与明示依据核对
-/
def check_a2babab9d3f5_9 : Rule := ⟨"供电企业和用户", .reference, "根据平等自愿、协商一致的原则", "签订供用电合同"⟩
theorem rule_a2babab9d3f5_9 (e : Evidence) :
    review check_a2babab9d3f5_9 e = .met ↔ fulfilled check_a2babab9d3f5_9 e :=
  met_iff check_a2babab9d3f5_9 e
example : tests check_a2babab9d3f5_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
