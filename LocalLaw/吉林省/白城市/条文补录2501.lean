import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当逐步推进农村厕所改造和规范化建设工作。
办理程度核对
-/
def check_b649b4c03e2e_26 : Rule := ⟨"市、县（市、区）人民政府", .quality, "逐步", "推进农村厕所改造和规范化建设工作"⟩
theorem rule_b649b4c03e2e_26 (e : Evidence) :
    review check_b649b4c03e2e_26 e = .met ↔ fulfilled check_b649b4c03e2e_26 e :=
  met_iff check_b649b4c03e2e_26 e
example : tests check_b649b4c03e2e_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第七条（节选）　机关、人民团体、国有企业事业单位应当严格执行公务接待、培训、会议等公务活动用餐管理规定，
办理程度核对
-/
def check_771c1fab33d0_7 : Rule := ⟨"机关、人民团体、国有企业事业单位", .quality, "严格", "执行公务接待、培训、会议等公务活动用餐管理规定"⟩
theorem rule_771c1fab33d0_7 (e : Evidence) :
    review check_771c1fab33d0_7 e = .met ↔ fulfilled check_771c1fab33d0_7 e :=
  met_iff check_771c1fab33d0_7 e
example : tests check_771c1fab33d0_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第二十八条（节选）　机关团体、企事业单位、其他社会组织和公民应当积极支持和配合城市管理执法工作。
办理程度核对
-/
def check_3bc1c66bd82d_28 : Rule := ⟨"机关团体、企事业单位、其他社会组织和公民", .quality, "积极", "支持和配合城市管理执法工作"⟩
theorem rule_3bc1c66bd82d_28 (e : Evidence) :
    review check_3bc1c66bd82d_28 e = .met ↔ fulfilled check_3bc1c66bd82d_28 e :=
  met_iff check_3bc1c66bd82d_28 e
example : tests check_3bc1c66bd82d_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第十五条（节选）　建设单位应当按照批准通过的设计方案进行施工。
行动与明示依据核对
-/
def check_4759872cec30_15 : Rule := ⟨"建设单位", .reference, "按照批准通过的设计方案", "进行施工"⟩
theorem rule_4759872cec30_15 (e : Evidence) :
    review check_4759872cec30_15 e = .met ↔ fulfilled check_4759872cec30_15 e :=
  met_iff check_4759872cec30_15 e
example : tests check_4759872cec30_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第十三条（节选）　居家养老服务场所的建筑设计，应当严格遵守国家关于防火等相关规范和标准。
办理程度核对
-/
def check_9cdedb8abc3d_13 : Rule := ⟨"居家养老服务场所的建筑设计，", .quality, "严格", "遵守国家关于防火等相关规范和标准"⟩
theorem rule_9cdedb8abc3d_13 (e : Evidence) :
    review check_9cdedb8abc3d_13 e = .met ↔ fulfilled check_9cdedb8abc3d_13 e :=
  met_iff check_9cdedb8abc3d_13 e
example : tests check_9cdedb8abc3d_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当积极宣传文明行为和文明行为促进工作，
办理程度核对
-/
def check_54c40e0d3ebe_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为和文明行为促进工作"⟩
theorem rule_54c40e0d3ebe_9 (e : Evidence) :
    review check_54c40e0d3ebe_9 e = .met ↔ fulfilled check_54c40e0d3ebe_9 e :=
  met_iff check_54c40e0d3ebe_9 e
example : tests check_54c40e0d3ebe_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第二十五条（节选）　市、县（市、区）人民政府草原主管部门应当依法加强本行政区域内草原陆生野生动物保护工作。
行动合法性核对
-/
def check_d2b66277f2e8_25 : Rule := ⟨"市、县（市、区）人民政府草原主管部门", .lawful, "依法", "加强本行政区域内草原陆生野生动物保护工作"⟩
theorem rule_d2b66277f2e8_25 (e : Evidence) :
    review check_d2b66277f2e8_25 e = .met ↔ fulfilled check_d2b66277f2e8_25 e :=
  met_iff check_d2b66277f2e8_25 e
example : tests check_d2b66277f2e8_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
