import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第十条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_e85621a53e60_10 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_e85621a53e60_10 (e : Evidence) :
    review check_e85621a53e60_10 e = .met ↔ fulfilled check_e85621a53e60_10 e :=
  met_iff check_e85621a53e60_10 e
example : tests check_e85621a53e60_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第八条（节选）　报刊、广播电视、网络等媒体应当积极开展文明建设宣传和舆论监督，
办理程度核对
-/
def check_5a029a726531_8 : Rule := ⟨"报刊、广播电视、网络等媒体", .quality, "积极", "开展文明建设宣传和舆论监督"⟩
theorem rule_5a029a726531_8 (e : Evidence) :
    review check_5a029a726531_8 e = .met ↔ fulfilled check_5a029a726531_8 e :=
  met_iff check_5a029a726531_8 e
example : tests check_5a029a726531_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第十七条（节选）　单位、个人应当严格执行水污染防治相关法律法规，
办理程度核对
-/
def check_5a029a726531_17 : Rule := ⟨"单位、个人", .quality, "严格", "执行水污染防治相关法律法规"⟩
theorem rule_5a029a726531_17 (e : Evidence) :
    review check_5a029a726531_17 e = .met ↔ fulfilled check_5a029a726531_17 e :=
  met_iff check_5a029a726531_17 e
example : tests check_5a029a726531_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第十八条（节选）　单位、个人应当积极参与义务植树等爱绿护绿活动，
办理程度核对
-/
def check_5a029a726531_18 : Rule := ⟨"单位、个人", .quality, "积极", "参与义务植树等爱绿护绿活动"⟩
theorem rule_5a029a726531_18 (e : Evidence) :
    review check_5a029a726531_18 e = .met ↔ fulfilled check_5a029a726531_18 e :=
  met_iff check_5a029a726531_18 e
example : tests check_5a029a726531_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第七条（节选）　古建筑群管理使用单位应当依法接受古建筑群所在地文物行政部门的指导和监督，
行动合法性核对
-/
def check_9e6c0abf6ecb_7 : Rule := ⟨"古建筑群管理使用单位", .lawful, "依法", "接受古建筑群所在地文物行政部门的指导和监督"⟩
theorem rule_9e6c0abf6ecb_7 (e : Evidence) :
    review check_9e6c0abf6ecb_7 e = .met ↔ fulfilled check_9e6c0abf6ecb_7 e :=
  met_iff check_9e6c0abf6ecb_7 e
example : tests check_9e6c0abf6ecb_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第九条（节选）　市、县（市、区）人民政府应当严格执行饮用水水源保护区管理规定，
办理程度核对
-/
def check_c55f873407d4_9 : Rule := ⟨"市、县（市、区）人民政府", .quality, "严格", "执行饮用水水源保护区管理规定"⟩
theorem rule_c55f873407d4_9 (e : Evidence) :
    review check_c55f873407d4_9 e = .met ↔ fulfilled check_c55f873407d4_9 e :=
  met_iff check_c55f873407d4_9 e
example : tests check_c55f873407d4_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十条（节选）　城市新建、扩建、改建工程项目和开发住宅区项目，应当依法实施配套绿化建设，
行动合法性核对
-/
def check_c55f873407d4_30 : Rule := ⟨"城市新建、扩建、改建工程项目和开发住宅区项目，", .lawful, "依法", "实施配套绿化建设"⟩
theorem rule_c55f873407d4_30 (e : Evidence) :
    review check_c55f873407d4_30 e = .met ↔ fulfilled check_c55f873407d4_30 e :=
  met_iff check_c55f873407d4_30 e
example : tests check_c55f873407d4_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第十二条（节选）　持卡人应当妥善保管社会保障卡及其密码，
办理程度核对
-/
def check_60a17cdb9197_12 : Rule := ⟨"持卡人", .quality, "妥善", "保管社会保障卡及其密码"⟩
theorem rule_60a17cdb9197_12 (e : Evidence) :
    review check_60a17cdb9197_12 e = .met ↔ fulfilled check_60a17cdb9197_12 e :=
  met_iff check_60a17cdb9197_12 e
example : tests check_60a17cdb9197_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
