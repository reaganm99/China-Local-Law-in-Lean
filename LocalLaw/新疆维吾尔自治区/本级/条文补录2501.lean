import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第五十七条（节选）　自治区应当充分发挥援疆优势，
办理程度核对
-/
def check_bf45ff4b7389_57 : Rule := ⟨"自治区", .quality, "充分", "发挥援疆优势"⟩
theorem rule_bf45ff4b7389_57 (e : Evidence) :
    review check_bf45ff4b7389_57 e = .met ↔ fulfilled check_bf45ff4b7389_57 e :=
  met_iff check_bf45ff4b7389_57 e
example : tests check_bf45ff4b7389_57 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六十三条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草、调研、座谈、论证、听证等工作，
行动时效性核对
-/
def check_a43a4efdddf9_63 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草、调研、座谈、论证、听证等工作"⟩
theorem rule_a43a4efdddf9_63 (e : Evidence) :
    review check_a43a4efdddf9_63 e = .met ↔ fulfilled check_a43a4efdddf9_63 e :=
  met_iff check_a43a4efdddf9_63 e
example : tests check_a43a4efdddf9_63 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十一条（节选）　自治区人民代表大会举行会议，应当合理安排会期和会议日程。
办理程度核对
-/
def check_f8fbae7d799a_21 : Rule := ⟨"自治区人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_f8fbae7d799a_21 (e : Evidence) :
    review check_f8fbae7d799a_21 e = .met ↔ fulfilled check_f8fbae7d799a_21 e :=
  met_iff check_f8fbae7d799a_21 e
example : tests check_f8fbae7d799a_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三十四条（节选）　政务服务、通信、医院、银行、电力、机场、车站、宾馆、饭店、物业服务等各类窗口单位和公共场所应当积极开展民族团结进步宣传教育和创建工作，
办理程度核对
-/
def check_4959a571f2ad_34 : Rule := ⟨"政务服务、通信、医院、银行、电力、机场、车站、宾馆、饭店、物业服务等各类窗口单位和公共场所", .quality, "积极", "开展民族团结进步宣传教育和创建工作"⟩
theorem rule_4959a571f2ad_34 (e : Evidence) :
    review check_4959a571f2ad_34 e = .met ↔ fulfilled check_4959a571f2ad_34 e :=
  met_iff check_4959a571f2ad_34 e
example : tests check_4959a571f2ad_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第五十八条（节选）　县级以上人民政府在制定科学技术重大政策、确定重大科研项目等决策过程中，应当充分听取科学技术人员的意见，
办理程度核对
-/
def check_a983a44f3999_58 : Rule := ⟨"县级以上人民政府在制定科学技术重大政策、确定重大科研项目等决策过程中，", .quality, "充分", "听取科学技术人员的意见"⟩
theorem rule_a983a44f3999_58 (e : Evidence) :
    review check_a983a44f3999_58 e = .met ↔ fulfilled check_a983a44f3999_58 e :=
  met_iff check_a983a44f3999_58 e
example : tests check_a983a44f3999_58 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十七条（节选）　开发区应当依法实施市场准入负面清单和外商投资准入前国民待遇加负面清单制度，
行动合法性核对
-/
def check_8dbf4e1cf7ea_27 : Rule := ⟨"开发区", .lawful, "依法", "实施市场准入负面清单和外商投资准入前国民待遇加负面清单制度"⟩
theorem rule_8dbf4e1cf7ea_27 (e : Evidence) :
    review check_8dbf4e1cf7ea_27 e = .met ↔ fulfilled check_8dbf4e1cf7ea_27 e :=
  met_iff check_8dbf4e1cf7ea_27 e
example : tests check_8dbf4e1cf7ea_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
