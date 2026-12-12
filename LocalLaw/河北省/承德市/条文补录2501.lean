import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十二条（节选）　市、县级人民政府应当积极推动乡村旅游数字化建设和电子商务平台打造，
办理程度核对
-/
def check_3a90b009dca9_12 : Rule := ⟨"市、县级人民政府", .quality, "积极", "推动乡村旅游数字化建设和电子商务平台打造"⟩
theorem rule_3a90b009dca9_12 (e : Evidence) :
    review check_3a90b009dca9_12 e = .met ↔ fulfilled check_3a90b009dca9_12 e :=
  met_iff check_3a90b009dca9_12 e
example : tests check_3a90b009dca9_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第七条（节选）　编制立法规划和制定年度立法计划，应当认真研究市人民代表大会代表议案和各方建议，
办理程度核对
-/
def check_76f97ed2bf2d_7 : Rule := ⟨"编制立法规划和制定年度立法计划，", .quality, "认真", "研究市人民代表大会代表议案和各方建议"⟩
theorem rule_76f97ed2bf2d_7 (e : Evidence) :
    review check_76f97ed2bf2d_7 e = .met ↔ fulfilled check_76f97ed2bf2d_7 e :=
  met_iff check_76f97ed2bf2d_7 e
example : tests check_76f97ed2bf2d_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十二条（节选）　用途变更为住宅、公共管理与公共服务用地的，变更前应当按照规定进行土壤污染状况调查。
行动与明示依据核对
-/
def check_4d5eaad957ba_22 : Rule := ⟨"用途变更为住宅、公共管理与公共服务用地的，变更前", .reference, "按照规定", "进行土壤污染状况调查"⟩
theorem rule_4d5eaad957ba_22 (e : Evidence) :
    review check_4d5eaad957ba_22 e = .met ↔ fulfilled check_4d5eaad957ba_22 e :=
  met_iff check_4d5eaad957ba_22 e
example : tests check_4d5eaad957ba_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第八条（节选）　国家机关、人民团体、企业事业单位、新闻媒体等应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_c6a337a87b6d_8 : Rule := ⟨"国家机关、人民团体、企业事业单位、新闻媒体等", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_c6a337a87b6d_8 (e : Evidence) :
    review check_c6a337a87b6d_8 e = .met ↔ fulfilled check_c6a337a87b6d_8 e :=
  met_iff check_c6a337a87b6d_8 e
example : tests check_c6a337a87b6d_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第二十二条（节选）　市、县级人民政府及其相关部门应当依法履行职责，
行动合法性核对
-/
def check_c6a337a87b6d_22 : Rule := ⟨"市、县级人民政府及其相关部门", .lawful, "依法", "履行职责"⟩
theorem rule_c6a337a87b6d_22 (e : Evidence) :
    review check_c6a337a87b6d_22 e = .met ↔ fulfilled check_c6a337a87b6d_22 e :=
  met_iff check_c6a337a87b6d_22 e
example : tests check_c6a337a87b6d_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第七条（节选）　市、县（市、区）人民政府应当积极采取措施，
办理程度核对
-/
def check_6aecc2db863b_7 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "采取措施"⟩
theorem rule_6aecc2db863b_7 (e : Evidence) :
    review check_6aecc2db863b_7 e = .met ↔ fulfilled check_6aecc2db863b_7 e :=
  met_iff check_6aecc2db863b_7 e
example : tests check_6aecc2db863b_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第十一条（节选）　企业事业单位和其他生产经营者使用锅炉的，应当严格执行环境影响评价及环境保护标准相关要求，
办理程度核对
-/
def check_6aecc2db863b_11 : Rule := ⟨"企业事业单位和其他生产经营者使用锅炉的，", .quality, "严格", "执行环境影响评价及环境保护标准相关要求"⟩
theorem rule_6aecc2db863b_11 (e : Evidence) :
    review check_6aecc2db863b_11 e = .met ↔ fulfilled check_6aecc2db863b_11 e :=
  met_iff check_6aecc2db863b_11 e
example : tests check_6aecc2db863b_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第三十一条（节选）　市、县（市、区）人民代表大会及其常务委员会应当依法对文明行为促进工作进行监督，
行动合法性核对
-/
def check_f63ef00251ed_31 : Rule := ⟨"市、县（市、区）人民代表大会及其常务委员会", .lawful, "依法", "对文明行为促进工作进行监督"⟩
theorem rule_f63ef00251ed_31 (e : Evidence) :
    review check_f63ef00251ed_31 e = .met ↔ fulfilled check_f63ef00251ed_31 e :=
  met_iff check_f63ef00251ed_31 e
example : tests check_f63ef00251ed_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第十九条（节选）　市、县级人民政府应当按照职责分工建立林长制、河湖长制协作机制，
行动与明示依据核对
-/
def check_b1d9a93b99b6_19 : Rule := ⟨"市、县级人民政府", .reference, "按照职责分工", "建立林长制、河湖长制协作机制"⟩
theorem rule_b1d9a93b99b6_19 (e : Evidence) :
    review check_b1d9a93b99b6_19 e = .met ↔ fulfilled check_b1d9a93b99b6_19 e :=
  met_iff check_b1d9a93b99b6_19 e
example : tests check_b1d9a93b99b6_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第六条（节选）　其他有关部门和人民法院、人民检察院等应当按照各自职责做好社会信用的相关工作。
行动与明示依据核对
-/
def check_c9bfc578c8ab_6 : Rule := ⟨"其他有关部门和人民法院、人民检察院等", .reference, "按照各自职责", "做好社会信用的相关工作"⟩
theorem rule_c9bfc578c8ab_6 (e : Evidence) :
    review check_c9bfc578c8ab_6 e = .met ↔ fulfilled check_c9bfc578c8ab_6 e :=
  met_iff check_c9bfc578c8ab_6 e
example : tests check_c9bfc578c8ab_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
