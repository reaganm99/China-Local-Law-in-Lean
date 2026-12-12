import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第六十七条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_4aa6790e2e10_67 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_4aa6790e2e10_67 (e : Evidence) :
    review check_4aa6790e2e10_67 e = .met ↔ fulfilled check_4aa6790e2e10_67 e :=
  met_iff check_4aa6790e2e10_67 e
example : tests check_4aa6790e2e10_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五十四条（节选）　街道办事处对本区域内的违法建设行为，应当予以制止并配合城市管理综合执法部门依法处理。
并列行为核对
-/
def check_bfe44ea86808_54 : Rule := ⟨"街道办事处对本区域内的违法建设行为，", "予以制止", .none, "配合城市管理综合执法部门依法处理"⟩
theorem rule_bfe44ea86808_54 (e : Evidence) :
    review check_bfe44ea86808_54 e = .met ↔ fulfilled check_bfe44ea86808_54 e :=
  met_iff check_bfe44ea86808_54 e
example : tests check_bfe44ea86808_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十二条（节选）　县(市)区教育行政部门应当按照省教育主管部门制定的幼儿园按质定级分类管理办法，对属地幼儿园进行评估定级，并向社会公示幼儿园定级结果。
并列公开核对
-/
def check_fc7537a5f477_12 : Rule := ⟨"县(市)区教育行政部门", "按照省教育主管部门制定的幼儿园按质定级分类管理办法，对属地幼儿园进行评估定级", .audience "向社会", "公示幼儿园定级结果"⟩
theorem rule_fc7537a5f477_12 (e : Evidence) :
    review check_fc7537a5f477_12 e = .met ↔ fulfilled check_fc7537a5f477_12 e :=
  met_iff check_fc7537a5f477_12 e
example : tests check_fc7537a5f477_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第十五条（节选）　单位、家庭和个人应当减少生活垃圾产生，履行生活垃圾分类投放义务，并承担生活垃圾产生者责任。
并列行为核对
-/
def check_83e6d764a761_15 : Rule := ⟨"单位、家庭和个人", "减少生活垃圾产生，履行生活垃圾分类投放义务", .none, "承担生活垃圾产生者责任"⟩
theorem rule_83e6d764a761_15 (e : Evidence) :
    review check_83e6d764a761_15 e = .met ↔ fulfilled check_83e6d764a761_15 e :=
  met_iff check_83e6d764a761_15 e
example : tests check_83e6d764a761_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
