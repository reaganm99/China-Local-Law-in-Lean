import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_75b84e53d7f9_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_75b84e53d7f9_5 (e : Evidence) :
    review check_75b84e53d7f9_5 e = .met ↔ fulfilled check_75b84e53d7f9_5 e :=
  met_iff check_75b84e53d7f9_5 e
example : tests check_75b84e53d7f9_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三条（节选）　市人民代表大会代表（以下简称市人大代表）在出席市人民代表大会会议时，应当依法履行代表职务，
行动合法性核对
-/
def check_6dfd6f3d15ff_3 : Rule := ⟨"市人民代表大会代表（以下简称市人大代表）在出席市人民代表大会会议时，", .lawful, "依法", "履行代表职务"⟩
theorem rule_6dfd6f3d15ff_3 (e : Evidence) :
    review check_6dfd6f3d15ff_3 e = .met ↔ fulfilled check_6dfd6f3d15ff_3 e :=
  met_iff check_6dfd6f3d15ff_3 e
example : tests check_6dfd6f3d15ff_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第九条（节选）　农村自建房应当严格控制切坡选址。
办理程度核对
-/
def check_32cec86be6e9_9 : Rule := ⟨"农村自建房", .quality, "严格", "控制切坡选址"⟩
theorem rule_32cec86be6e9_9 (e : Evidence) :
    review check_32cec86be6e9_9 e = .met ↔ fulfilled check_32cec86be6e9_9 e :=
  met_iff check_32cec86be6e9_9 e
example : tests check_32cec86be6e9_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十一条（节选）　市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构应当提前参与有关法规草案的起草、调研、论证和修改工作。
行动时效性核对
-/
def check_c616770fb9e7_21 : Rule := ⟨"市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构", .timing, "提前", "参与有关法规草案的起草、调研、论证和修改工作"⟩
theorem rule_c616770fb9e7_21 (e : Evidence) :
    review check_c616770fb9e7_21 e = .met ↔ fulfilled check_c616770fb9e7_21 e :=
  met_iff check_c616770fb9e7_21 e
example : tests check_c616770fb9e7_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第二十一条（节选）　制作出版物、音像制品、电影、电视剧（节目），需拍摄佛宫寺释迦塔文物的，应当依法办理相关手续，
行动合法性核对
-/
def check_f3dfb5f6dd55_21 : Rule := ⟨"制作出版物、音像制品、电影、电视剧（节目），需拍摄佛宫寺释迦塔文物的，", .lawful, "依法", "办理相关手续"⟩
theorem rule_f3dfb5f6dd55_21 (e : Evidence) :
    review check_f3dfb5f6dd55_21 e = .met ↔ fulfilled check_f3dfb5f6dd55_21 e :=
  met_iff check_f3dfb5f6dd55_21 e
example : tests check_f3dfb5f6dd55_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第四条（节选）　开发区管理机构应当按照职责做好开发区内扬尘污染防治工作。
行动与明示依据核对
-/
def check_3aa44e4adc25_4 : Rule := ⟨"开发区管理机构", .reference, "按照职责", "做好开发区内扬尘污染防治工作"⟩
theorem rule_3aa44e4adc25_4 (e : Evidence) :
    review check_3aa44e4adc25_4 e = .met ↔ fulfilled check_3aa44e4adc25_4 e :=
  met_iff check_3aa44e4adc25_4 e
example : tests check_3aa44e4adc25_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第七条（节选）　公民、法人和其他组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_6584c37034c1_7 : Rule := ⟨"公民、法人和其他组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_6584c37034c1_7 (e : Evidence) :
    review check_6584c37034c1_7 e = .met ↔ fulfilled check_6584c37034c1_7 e :=
  met_iff check_6584c37034c1_7 e
example : tests check_6584c37034c1_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当依法实施生态修复与保护工程，
行动合法性核对
-/
def check_adbd0f335c7d_21 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "实施生态修复与保护工程"⟩
theorem rule_adbd0f335c7d_21 (e : Evidence) :
    review check_adbd0f335c7d_21 e = .met ↔ fulfilled check_adbd0f335c7d_21 e :=
  met_iff check_adbd0f335c7d_21 e
example : tests check_adbd0f335c7d_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第十七条（节选）　县（市、区）人民政府林业草原主管部门应当依法制定禁牧专项规划，
行动合法性核对
-/
def check_dc6d3b0dbf17_17 : Rule := ⟨"县（市、区）人民政府林业草原主管部门", .lawful, "依法", "制定禁牧专项规划"⟩
theorem rule_dc6d3b0dbf17_17 (e : Evidence) :
    review check_dc6d3b0dbf17_17 e = .met ↔ fulfilled check_dc6d3b0dbf17_17 e :=
  met_iff check_dc6d3b0dbf17_17 e
example : tests check_dc6d3b0dbf17_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第二十一条（节选）　从事矿产资源勘查和开采的矿业权人应当依法编制、实施矿山生态环境保护与恢复治理方案，
行动合法性核对
-/
def check_dc6d3b0dbf17_21 : Rule := ⟨"从事矿产资源勘查和开采的矿业权人", .lawful, "依法", "编制、实施矿山生态环境保护与恢复治理方案"⟩
theorem rule_dc6d3b0dbf17_21 (e : Evidence) :
    review check_dc6d3b0dbf17_21 e = .met ↔ fulfilled check_dc6d3b0dbf17_21 e :=
  met_iff check_dc6d3b0dbf17_21 e
example : tests check_dc6d3b0dbf17_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当严格执行经省人民政府批准的年森林采伐限额，
办理程度核对
-/
def check_dc6d3b0dbf17_26 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .quality, "严格", "执行经省人民政府批准的年森林采伐限额"⟩
theorem rule_dc6d3b0dbf17_26 (e : Evidence) :
    review check_dc6d3b0dbf17_26 e = .met ↔ fulfilled check_dc6d3b0dbf17_26 e :=
  met_iff check_dc6d3b0dbf17_26 e
example : tests check_dc6d3b0dbf17_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十四条（节选）　对长城及古堡进行保护维修，应当依法办理审批手续，
行动合法性核对
-/
def check_daef48505913_14 : Rule := ⟨"对长城及古堡进行保护维修，", .lawful, "依法", "办理审批手续"⟩
theorem rule_daef48505913_14 (e : Evidence) :
    review check_daef48505913_14 e = .met ↔ fulfilled check_daef48505913_14 e :=
  met_iff check_daef48505913_14 e
example : tests check_daef48505913_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
