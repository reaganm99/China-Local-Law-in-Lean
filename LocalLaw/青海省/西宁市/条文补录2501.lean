import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第八条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_7e740532c39c_8 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_7e740532c39c_8 (e : Evidence) :
    review check_7e740532c39c_8 e = .met ↔ fulfilled check_7e740532c39c_8 e :=
  met_iff check_7e740532c39c_8 e
example : tests check_7e740532c39c_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第十条（节选）　城市绿地系统规划应当按照均衡发展的原则确定绿化目标和布局，
行动与明示依据核对
-/
def check_1afd785b7837_10 : Rule := ⟨"城市绿地系统规划", .reference, "按照均衡发展的原则", "确定绿化目标和布局"⟩
theorem rule_1afd785b7837_10 (e : Evidence) :
    review check_1afd785b7837_10 e = .met ↔ fulfilled check_1afd785b7837_10 e :=
  met_iff check_1afd785b7837_10 e
example : tests check_1afd785b7837_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第三十一条（节选）　垃圾处理实行经营性收费，产生垃圾的单位和个人应当按照垃圾处理收费标准缴纳垃圾处理费。
行动与明示依据核对
-/
def check_c1b654bc03ab_31 : Rule := ⟨"垃圾处理实行经营性收费，产生垃圾的单位和个人", .reference, "按照垃圾处理收费标准", "缴纳垃圾处理费"⟩
theorem rule_c1b654bc03ab_31 (e : Evidence) :
    review check_c1b654bc03ab_31 e = .met ↔ fulfilled check_c1b654bc03ab_31 e :=
  met_iff check_c1b654bc03ab_31 e
example : tests check_c1b654bc03ab_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第十一条（节选）　需要进行地震安全性评价的建设工程，应当严格执行国家地震安全性评价的技术规范，
办理程度核对
-/
def check_1d9a8cfb5862_11 : Rule := ⟨"需要进行地震安全性评价的建设工程，", .quality, "严格", "执行国家地震安全性评价的技术规范"⟩
theorem rule_1d9a8cfb5862_11 (e : Evidence) :
    review check_1d9a8cfb5862_11 e = .met ↔ fulfilled check_1d9a8cfb5862_11 e :=
  met_iff check_1d9a8cfb5862_11 e
example : tests check_1d9a8cfb5862_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第十四条（节选）　地震安全性评价单位，应当依照国家有关技术规范进行地震安全性评价工作，
行动与明示依据核对
-/
def check_1d9a8cfb5862_14 : Rule := ⟨"地震安全性评价单位，", .reference, "依照国家有关技术规范", "进行地震安全性评价工作"⟩
theorem rule_1d9a8cfb5862_14 (e : Evidence) :
    review check_1d9a8cfb5862_14 e = .met ↔ fulfilled check_1d9a8cfb5862_14 e :=
  met_iff check_1d9a8cfb5862_14 e
example : tests check_1d9a8cfb5862_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十三条（节选）　环境受到污染，影响公众健康和环境安全时，应当依法公布预警信息，
行动合法性核对
-/
def check_1445905ad4fa_23 : Rule := ⟨"环境受到污染，影响公众健康和环境安全时，", .lawful, "依法", "公布预警信息"⟩
theorem rule_1445905ad4fa_23 (e : Evidence) :
    review check_1445905ad4fa_23 e = .met ↔ fulfilled check_1445905ad4fa_23 e :=
  met_iff check_1445905ad4fa_23 e
example : tests check_1445905ad4fa_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第八条（节选）　建设殡葬设施应当依法办理征地、用地等有关手续。
行动合法性核对
-/
def check_907ec1880fad_8 : Rule := ⟨"建设殡葬设施", .lawful, "依法", "办理征地、用地等有关手续"⟩
theorem rule_907ec1880fad_8 (e : Evidence) :
    review check_907ec1880fad_8 e = .met ↔ fulfilled check_907ec1880fad_8 e :=
  met_iff check_907ec1880fad_8 e
example : tests check_907ec1880fad_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十三条（节选）　工业企业生产、城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，应当优先使用符合要求的再生水。
行动优先性核对
-/
def check_6ace1ba4279a_13 : Rule := ⟨"工业企业生产、城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，", .priority, "优先", "使用符合要求的再生水"⟩
theorem rule_6ace1ba4279a_13 (e : Evidence) :
    review check_6ace1ba4279a_13 e = .met ↔ fulfilled check_6ace1ba4279a_13 e :=
  met_iff check_6ace1ba4279a_13 e
example : tests check_6ace1ba4279a_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第七条（节选）　物业服务人依法执行政府实施的应急处置措施和其他管理措施，业主应当依法予以配合。
行动合法性核对
-/
def check_0e50ab69a8e7_7 : Rule := ⟨"物业服务人依法执行政府实施的应急处置措施和其他管理措施，业主", .lawful, "依法", "予以配合"⟩
theorem rule_0e50ab69a8e7_7 (e : Evidence) :
    review check_0e50ab69a8e7_7 e = .met ↔ fulfilled check_0e50ab69a8e7_7 e :=
  met_iff check_0e50ab69a8e7_7 e
example : tests check_0e50ab69a8e7_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十八条（节选）　市、县（区）人民政府应当优先发展绿色公共交通，
行动优先性核对
-/
def check_666ea80f18bf_28 : Rule := ⟨"市、县（区）人民政府", .priority, "优先", "发展绿色公共交通"⟩
theorem rule_666ea80f18bf_28 (e : Evidence) :
    review check_666ea80f18bf_28 e = .met ↔ fulfilled check_666ea80f18bf_28 e :=
  met_iff check_666ea80f18bf_28 e
example : tests check_666ea80f18bf_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第六条（节选）　餐厨垃圾收集、运输和处置实行有偿服务，餐厨垃圾产生单位应当按规定交纳餐厨垃圾处理费。
行动与明示依据核对
-/
def check_d4c7f8dc6bba_6 : Rule := ⟨"餐厨垃圾收集、运输和处置实行有偿服务，餐厨垃圾产生单位", .reference, "按规定", "交纳餐厨垃圾处理费"⟩
theorem rule_d4c7f8dc6bba_6 (e : Evidence) :
    review check_d4c7f8dc6bba_6 e = .met ↔ fulfilled check_d4c7f8dc6bba_6 e :=
  met_iff check_d4c7f8dc6bba_6 e
example : tests check_d4c7f8dc6bba_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
