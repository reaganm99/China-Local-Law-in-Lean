import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第九条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_75f964af02f9_9 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_75f964af02f9_9 (e : Evidence) :
    review check_75f964af02f9_9 e = .met ↔ fulfilled check_75f964af02f9_9 e :=
  met_iff check_75f964af02f9_9 e
example : tests check_75f964af02f9_9 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第二十二条（节选）　对在网格化服务管理工作中做出突出贡献的单位和个人，应当按照规定给予褒扬和奖励。
行动与明示依据核对
-/
def check_e11cdba5adc5_22 : Rule := ⟨"对在网格化服务管理工作中做出突出贡献的单位和个人，", .reference, "按照规定", "给予褒扬和奖励"⟩
theorem rule_e11cdba5adc5_22 (e : Evidence) :
    review check_e11cdba5adc5_22 e = .met ↔ fulfilled check_e11cdba5adc5_22 e :=
  met_iff check_e11cdba5adc5_22 e
example : tests check_e11cdba5adc5_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第三条（节选）　市、县（市、区）人民政府及其工作部门，镇人民政府、街道办事处应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_93a09c89a283_3 : Rule := ⟨"市、县（市、区）人民政府及其工作部门，镇人民政府、街道办事处", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_93a09c89a283_3 (e : Evidence) :
    review check_93a09c89a283_3 e = .met ↔ fulfilled check_93a09c89a283_3 e :=
  met_iff check_93a09c89a283_3 e
example : tests check_93a09c89a283_3 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第十条（节选）　西塘古镇核心保护范围内的历史建筑和传统风貌建筑实施原址保护，其维护和修缮应当优先使用原构件、传统材料和工艺，
行动优先性核对
-/
def check_91d68ef1e1d6_10 : Rule := ⟨"西塘古镇核心保护范围内的历史建筑和传统风貌建筑实施原址保护，其维护和修缮", .priority, "优先", "使用原构件、传统材料和工艺"⟩
theorem rule_91d68ef1e1d6_10 (e : Evidence) :
    review check_91d68ef1e1d6_10 e = .met ↔ fulfilled check_91d68ef1e1d6_10 e :=
  met_iff check_91d68ef1e1d6_10 e
example : tests check_91d68ef1e1d6_10 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
