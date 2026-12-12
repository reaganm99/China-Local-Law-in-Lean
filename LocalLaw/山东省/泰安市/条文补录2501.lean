import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第十二条（节选）　市、县（市）城市规划区范围内具备供热条件的新建民用建筑应当优先使用集中供热。
行动优先性核对
-/
def check_baf467034e26_12 : Rule := ⟨"市、县（市）城市规划区范围内具备供热条件的新建民用建筑", .priority, "优先", "使用集中供热"⟩
theorem rule_baf467034e26_12 (e : Evidence) :
    review check_baf467034e26_12 e = .met ↔ fulfilled check_baf467034e26_12 e :=
  met_iff check_baf467034e26_12 e
example : tests check_baf467034e26_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十三条（节选）　新建居住小区应当合理设置访客、物流配送车辆停车位，
办理程度核对
-/
def check_7604100afbcc_13 : Rule := ⟨"新建居住小区", .quality, "合理", "设置访客、物流配送车辆停车位"⟩
theorem rule_7604100afbcc_13 (e : Evidence) :
    review check_7604100afbcc_13 e = .met ↔ fulfilled check_7604100afbcc_13 e :=
  met_iff check_7604100afbcc_13 e
example : tests check_7604100afbcc_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第十二条（节选）　编制地方立法规划和年度立法计划，应当认真研究代表提出的有关议案、建议，
办理程度核对
-/
def check_deea71102baa_12 : Rule := ⟨"编制地方立法规划和年度立法计划，", .quality, "认真", "研究代表提出的有关议案、建议"⟩
theorem rule_deea71102baa_12 (e : Evidence) :
    review check_deea71102baa_12 e = .met ↔ fulfilled check_deea71102baa_12 e :=
  met_iff check_deea71102baa_12 e
example : tests check_deea71102baa_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第十七条（节选）　新建公园绿地和道路附属绿地应当全面推广海绵城市建设技术应用，
办理程度核对
-/
def check_b2c5ca888163_17 : Rule := ⟨"新建公园绿地和道路附属绿地", .quality, "全面", "推广海绵城市建设技术应用"⟩
theorem rule_b2c5ca888163_17 (e : Evidence) :
    review check_b2c5ca888163_17 e = .met ↔ fulfilled check_b2c5ca888163_17 e :=
  met_iff check_b2c5ca888163_17 e
example : tests check_b2c5ca888163_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当优先发展公共交通，
行动优先性核对
-/
def check_0e8a7e200f7a_21 : Rule := ⟨"市、县（市、区）人民政府", .priority, "优先", "发展公共交通"⟩
theorem rule_0e8a7e200f7a_21 (e : Evidence) :
    review check_0e8a7e200f7a_21 e = .met ↔ fulfilled check_0e8a7e200f7a_21 e :=
  met_iff check_0e8a7e200f7a_21 e
example : tests check_0e8a7e200f7a_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第二十五条（节选）　大汶口遗址保护管理机构、所在地乡镇人民政府应当按照职责维护好遗址公园内的环境。
行动与明示依据核对
-/
def check_99aad82d84eb_25 : Rule := ⟨"大汶口遗址保护管理机构、所在地乡镇人民政府", .reference, "按照职责", "维护好遗址公园内的环境"⟩
theorem rule_99aad82d84eb_25 (e : Evidence) :
    review check_99aad82d84eb_25 e = .met ↔ fulfilled check_99aad82d84eb_25 e :=
  met_iff check_99aad82d84eb_25 e
example : tests check_99aad82d84eb_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当积极开展志愿服务宣传活动，
办理程度核对
-/
def check_bac16612ad55_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "开展志愿服务宣传活动"⟩
theorem rule_bac16612ad55_8 (e : Evidence) :
    review check_bac16612ad55_8 e = .met ↔ fulfilled check_bac16612ad55_8 e :=
  met_iff check_bac16612ad55_8 e
example : tests check_bac16612ad55_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会等团体，应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_b547e52de0d2_6 : Rule := ⟨"工会、共产主义青年团、妇女联合会等团体，", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_b547e52de0d2_6 (e : Evidence) :
    review check_b547e52de0d2_6 e = .met ↔ fulfilled check_b547e52de0d2_6 e :=
  met_iff check_b547e52de0d2_6 e
example : tests check_b547e52de0d2_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十四条（节选）　企业应当积极履行社会责任，
办理程度核对
-/
def check_54774c10cd03_24 : Rule := ⟨"企业", .quality, "积极", "履行社会责任"⟩
theorem rule_54774c10cd03_24 (e : Evidence) :
    review check_54774c10cd03_24 e = .met ↔ fulfilled check_54774c10cd03_24 e :=
  met_iff check_54774c10cd03_24 e
example : tests check_54774c10cd03_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第三十条（节选）　市、县（市、区）人民政府发展和改革、工业和信息化、住房和城乡建设、能源等部门应当根据相应职责保障新型工业化项目基础设施和公共服务设施的配套建设，
行动与明示依据核对
-/
def check_54774c10cd03_30 : Rule := ⟨"市、县（市、区）人民政府发展和改革、工业和信息化、住房和城乡建设、能源等部门", .reference, "根据相应职责", "保障新型工业化项目基础设施和公共服务设施的配套建设"⟩
theorem rule_54774c10cd03_30 (e : Evidence) :
    review check_54774c10cd03_30 e = .met ↔ fulfilled check_54774c10cd03_30 e :=
  met_iff check_54774c10cd03_30 e
example : tests check_54774c10cd03_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
