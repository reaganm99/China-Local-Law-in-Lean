import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第八条（节选）　由政府有关部门起草法规的，市人民代表大会有关专门委员会和常务委员会工作机构应当提前参与调研、讨论、论证，
行动时效性核对
-/
def check_fd452a2f425b_8 : Rule := ⟨"由政府有关部门起草法规的，市人民代表大会有关专门委员会和常务委员会工作机构", .timing, "提前", "参与调研、讨论、论证"⟩
theorem rule_fd452a2f425b_8 (e : Evidence) :
    review check_fd452a2f425b_8 e = .met ↔ fulfilled check_fd452a2f425b_8 e :=
  met_iff check_fd452a2f425b_8 e
example : tests check_fd452a2f425b_8 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第九条（节选）　城乡规划的编制应当依法确定规划的强制性内容。
行动合法性核对
-/
def check_8f1c9dab5d9a_9 : Rule := ⟨"城乡规划的编制", .lawful, "依法", "确定规划的强制性内容"⟩
theorem rule_8f1c9dab5d9a_9 (e : Evidence) :
    review check_8f1c9dab5d9a_9 e = .met ↔ fulfilled check_8f1c9dab5d9a_9 e :=
  met_iff check_8f1c9dab5d9a_9 e
example : tests check_8f1c9dab5d9a_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第十五条（节选）　县（区）人民政府和镇人民政府、街道办事处应当按照要求建设养老服务中心，
行动与明示依据核对
-/
def check_3ac151d1dd43_15 : Rule := ⟨"县（区）人民政府和镇人民政府、街道办事处", .reference, "按照要求", "建设养老服务中心"⟩
theorem rule_3ac151d1dd43_15 (e : Evidence) :
    review check_3ac151d1dd43_15 e = .met ↔ fulfilled check_3ac151d1dd43_15 e :=
  met_iff check_3ac151d1dd43_15 e
example : tests check_3ac151d1dd43_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第十九条（节选）　因住宅内装饰装修活动造成相邻住宅的管道堵塞、渗透水、停水停电、物品损坏、外立面损坏等,应当依法给予修复和赔偿。
行动合法性核对
-/
def check_0ce9a52758d8_19 : Rule := ⟨"因住宅内装饰装修活动造成相邻住宅的管道堵塞、渗透水、停水停电、物品损坏、外立面损坏等,", .lawful, "依法", "给予修复和赔偿"⟩
theorem rule_0ce9a52758d8_19 (e : Evidence) :
    review check_0ce9a52758d8_19 e = .met ↔ fulfilled check_0ce9a52758d8_19 e :=
  met_iff check_0ce9a52758d8_19 e
example : tests check_0ce9a52758d8_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第二十四条（节选）　市场监督管理部门应当依法履行户外广告发布内容的监督管理职责。
行动合法性核对
-/
def check_5ccb4ed885ae_24 : Rule := ⟨"市场监督管理部门", .lawful, "依法", "履行户外广告发布内容的监督管理职责"⟩
theorem rule_5ccb4ed885ae_24 (e : Evidence) :
    review check_5ccb4ed885ae_24 e = .met ↔ fulfilled check_5ccb4ed885ae_24 e :=
  met_iff check_5ccb4ed885ae_24 e
example : tests check_5ccb4ed885ae_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十六条（节选）　依法在淮海战役不可移动红色物质资源建设控制地带内进行工程建设的，应当合理控制建设规模、建筑高度，
办理程度核对
-/
def check_d47625cdd606_16 : Rule := ⟨"依法在淮海战役不可移动红色物质资源建设控制地带内进行工程建设的，", .quality, "合理", "控制建设规模、建筑高度"⟩
theorem rule_d47625cdd606_16 (e : Evidence) :
    review check_d47625cdd606_16 e = .met ↔ fulfilled check_d47625cdd606_16 e :=
  met_iff check_d47625cdd606_16 e
example : tests check_d47625cdd606_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第三十八条（节选）　管护责任单位和责任人应当切实履行管护责任，
办理程度核对
-/
def check_846c0842bf23_38 : Rule := ⟨"管护责任单位和责任人", .quality, "切实", "履行管护责任"⟩
theorem rule_846c0842bf23_38 (e : Evidence) :
    review check_846c0842bf23_38 e = .met ↔ fulfilled check_846c0842bf23_38 e :=
  met_iff check_846c0842bf23_38 e
example : tests check_846c0842bf23_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
