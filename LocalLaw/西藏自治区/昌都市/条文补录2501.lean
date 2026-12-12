import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第十九条（节选）　法制工作委员会和有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规起草工作，
行动时效性核对
-/
def check_b1817d99a17d_19 : Rule := ⟨"法制工作委员会和有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规起草工作"⟩
theorem rule_b1817d99a17d_19 (e : Evidence) :
    review check_b1817d99a17d_19 e = .met ↔ fulfilled check_b1817d99a17d_19 e :=
  met_iff check_b1817d99a17d_19 e
example : tests check_b1817d99a17d_19 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第二十条（节选）　起草与市场主体生产经营活动密切相关的地方性法规草案，应当充分听取市场主体、行业协会、商会的意见。
办理程度核对
-/
def check_b1817d99a17d_20 : Rule := ⟨"起草与市场主体生产经营活动密切相关的地方性法规草案，", .quality, "充分", "听取市场主体、行业协会、商会的意见"⟩
theorem rule_b1817d99a17d_20 (e : Evidence) :
    review check_b1817d99a17d_20 e = .met ↔ fulfilled check_b1817d99a17d_20 e :=
  met_iff check_b1817d99a17d_20 e
example : tests check_b1817d99a17d_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第二十四条（节选）　市人民代表大会代表应当认真研究地方性法规草案，
办理程度核对
-/
def check_b1817d99a17d_24 : Rule := ⟨"市人民代表大会代表", .quality, "认真", "研究地方性法规草案"⟩
theorem rule_b1817d99a17d_24 (e : Evidence) :
    review check_b1817d99a17d_24 e = .met ↔ fulfilled check_b1817d99a17d_24 e :=
  met_iff check_b1817d99a17d_24 e
example : tests check_b1817d99a17d_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第三十四条（节选）　洗车场所应当按照环保要求设置沉砂池、排水管道等设施，
行动与明示依据核对
-/
def check_aca150766727_34 : Rule := ⟨"洗车场所", .reference, "按照环保要求", "设置沉砂池、排水管道等设施"⟩
theorem rule_aca150766727_34 (e : Evidence) :
    review check_aca150766727_34 e = .met ↔ fulfilled check_aca150766727_34 e :=
  met_iff check_aca150766727_34 e
example : tests check_aca150766727_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四十四条（节选）　宾馆、饭店、餐馆、机关、团体、学校、宗教场所和企事业单位应当按照要求设置餐厨垃圾的收集、贮存设施。
行动与明示依据核对
-/
def check_aca150766727_44 : Rule := ⟨"宾馆、饭店、餐馆、机关、团体、学校、宗教场所和企事业单位", .reference, "按照要求", "设置餐厨垃圾的收集、贮存设施"⟩
theorem rule_aca150766727_44 (e : Evidence) :
    review check_aca150766727_44 e = .met ↔ fulfilled check_aca150766727_44 e :=
  met_iff check_aca150766727_44 e
example : tests check_aca150766727_44 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四十六条（节选）　单位和个人应当按照规定缴纳生活垃圾处理费和建筑垃圾处置费，
行动与明示依据核对
-/
def check_aca150766727_46 : Rule := ⟨"单位和个人", .reference, "按照规定", "缴纳生活垃圾处理费和建筑垃圾处置费"⟩
theorem rule_aca150766727_46 (e : Evidence) :
    review check_aca150766727_46 e = .met ↔ fulfilled check_aca150766727_46 e :=
  met_iff check_aca150766727_46 e
example : tests check_aca150766727_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第二十条（节选）　爱卫会成员单位应当依法对本辖区内、本系统和本单位所承担的爱国卫生工作的责任机关、企事业单位、社区、居委会、商户等进行监督检查，
行动合法性核对
-/
def check_3f81fb051c07_20 : Rule := ⟨"爱卫会成员单位", .lawful, "依法", "对本辖区内、本系统和本单位所承担的爱国卫生工作的责任机关、企事业单位、社区、居委会、商户等进行监督检查"⟩
theorem rule_3f81fb051c07_20 (e : Evidence) :
    review check_3f81fb051c07_20 e = .met ↔ fulfilled check_3f81fb051c07_20 e :=
  met_iff check_3f81fb051c07_20 e
example : tests check_3f81fb051c07_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
