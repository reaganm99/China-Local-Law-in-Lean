import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第十四条（节选）　市、县（区）人民政府有关部门应当充分运用互联网、大数据等技术手段，
办理程度核对
-/
def check_6504949c0f4e_14 : Rule := ⟨"市、县（区）人民政府有关部门", .quality, "充分", "运用互联网、大数据等技术手段"⟩
theorem rule_6504949c0f4e_14 (e : Evidence) :
    review check_6504949c0f4e_14 e = .met ↔ fulfilled check_6504949c0f4e_14 e :=
  met_iff check_6504949c0f4e_14 e
example : tests check_6504949c0f4e_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第十六条（节选）　市、埇桥区人民政府农业农村、市场监督管理等部门应当依法建立夹沟香稻米生产经营者信用记录，
行动合法性核对
-/
def check_5457261f9b26_16 : Rule := ⟨"市、埇桥区人民政府农业农村、市场监督管理等部门", .lawful, "依法", "建立夹沟香稻米生产经营者信用记录"⟩
theorem rule_5457261f9b26_16 (e : Evidence) :
    review check_5457261f9b26_16 e = .met ↔ fulfilled check_5457261f9b26_16 e :=
  met_iff check_5457261f9b26_16 e
example : tests check_5457261f9b26_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十一条（节选）　对现有不透景围墙，应当逐步予以改造，
办理程度核对
-/
def check_14f988fc7124_11 : Rule := ⟨"对现有不透景围墙，", .quality, "逐步", "予以改造"⟩
theorem rule_14f988fc7124_11 (e : Evidence) :
    review check_14f988fc7124_11 e = .met ↔ fulfilled check_14f988fc7124_11 e :=
  met_iff check_14f988fc7124_11 e
example : tests check_14f988fc7124_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十九条（节选）　应当合理控制亮度，
办理程度核对
-/
def check_14f988fc7124_19 : Rule := ⟨"", .quality, "合理", "控制亮度"⟩
theorem rule_14f988fc7124_19 (e : Evidence) :
    review check_14f988fc7124_19 e = .met ↔ fulfilled check_14f988fc7124_19 e :=
  met_iff check_14f988fc7124_19 e
example : tests check_14f988fc7124_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十九条（节选）　城市管理行政主管部门应当认真研究公众提出的意见，
办理程度核对
-/
def check_14f988fc7124_29 : Rule := ⟨"城市管理行政主管部门", .quality, "认真", "研究公众提出的意见"⟩
theorem rule_14f988fc7124_29 (e : Evidence) :
    review check_14f988fc7124_29 e = .met ↔ fulfilled check_14f988fc7124_29 e :=
  met_iff check_14f988fc7124_29 e
example : tests check_14f988fc7124_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第八条（节选）　报刊、广播、电视、网络等媒体应当积极宣传文明行为、倡导文明理念，
办理程度核对
-/
def check_144c768c5c3d_8 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为、倡导文明理念"⟩
theorem rule_144c768c5c3d_8 (e : Evidence) :
    review check_144c768c5c3d_8 e = .met ↔ fulfilled check_144c768c5c3d_8 e :=
  met_iff check_144c768c5c3d_8 e
example : tests check_144c768c5c3d_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第十五条（节选）　市、埇桥区人民政府及其有关部门应当依法保障符离集烧鸡产业用地合理需求，
行动合法性核对
-/
def check_0f1cb2e3f6ed_15 : Rule := ⟨"市、埇桥区人民政府及其有关部门", .lawful, "依法", "保障符离集烧鸡产业用地合理需求"⟩
theorem rule_0f1cb2e3f6ed_15 (e : Evidence) :
    review check_0f1cb2e3f6ed_15 e = .met ↔ fulfilled check_0f1cb2e3f6ed_15 e :=
  met_iff check_0f1cb2e3f6ed_15 e
example : tests check_0f1cb2e3f6ed_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第六条（节选）　对存在安全隐患的采石场应当优先进行安全隐患治理。
行动优先性核对
-/
def check_5c8d379578ef_6 : Rule := ⟨"对存在安全隐患的采石场", .priority, "优先", "进行安全隐患治理"⟩
theorem rule_5c8d379578ef_6 (e : Evidence) :
    review check_5c8d379578ef_6 e = .met ↔ fulfilled check_5c8d379578ef_6 e :=
  met_iff check_5c8d379578ef_6 e
example : tests check_5c8d379578ef_6 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第十四条（节选）　饮用水水源地应当充分考虑水资源调查评价结果、环境承载能力和经济社会发展需要等因素，
办理程度核对
-/
def check_3287b0b949c7_14 : Rule := ⟨"饮用水水源地", .quality, "充分", "考虑水资源调查评价结果、环境承载能力和经济社会发展需要等因素"⟩
theorem rule_3287b0b949c7_14 (e : Evidence) :
    review check_3287b0b949c7_14 e = .met ↔ fulfilled check_3287b0b949c7_14 e :=
  met_iff check_3287b0b949c7_14 e
example : tests check_3287b0b949c7_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第五条（节选）　市、县（区）人民政府应当按照国家、省规定的标准将高标准农田建设补助资金纳入本级财政预算。
行动与明示依据核对
-/
def check_0245da39adc3_5 : Rule := ⟨"市、县（区）人民政府", .reference, "按照国家、省规定的标准", "将高标准农田建设补助资金纳入本级财政预算"⟩
theorem rule_0245da39adc3_5 (e : Evidence) :
    review check_0245da39adc3_5 e = .met ↔ fulfilled check_0245da39adc3_5 e :=
  met_iff check_0245da39adc3_5 e
example : tests check_0245da39adc3_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
