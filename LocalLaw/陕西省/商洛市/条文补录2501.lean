import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第六十一条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作委员会应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_00137d7bc0d4_61 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作委员会", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_00137d7bc0d4_61 (e : Evidence) :
    review check_00137d7bc0d4_61 e = .met ↔ fulfilled check_00137d7bc0d4_61 e :=
  met_iff check_00137d7bc0d4_61 e
example : tests check_00137d7bc0d4_61 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第十二条（节选）　城市排水防涝规划范围内的排水设施建设项目以及需要与城市排水设施相连接的新建、改建、扩建工程，在核发建设用地规划许可证时，应当按照管理权限征求城市排水主管部门的意见。
行动与明示依据核对
-/
def check_25738959af5e_12 : Rule := ⟨"城市排水防涝规划范围内的排水设施建设项目以及需要与城市排水设施相连接的新建、改建、扩建工程，在核发建设用地规划许可证时，", .reference, "按照管理权限", "征求城市排水主管部门的意见"⟩
theorem rule_25738959af5e_12 (e : Evidence) :
    review check_25738959af5e_12 e = .met ↔ fulfilled check_25738959af5e_12 e :=
  met_iff check_25738959af5e_12 e
example : tests check_25738959af5e_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第十四条（节选）　建设单位对城市排水管网窨井的设置与建设应当严格执行国家有关技术规范和安全标准，
办理程度核对
-/
def check_25738959af5e_14 : Rule := ⟨"建设单位对城市排水管网窨井的设置与建设", .quality, "严格", "执行国家有关技术规范和安全标准"⟩
theorem rule_25738959af5e_14 (e : Evidence) :
    review check_25738959af5e_14 e = .met ↔ fulfilled check_25738959af5e_14 e :=
  met_iff check_25738959af5e_14 e
example : tests check_25738959af5e_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三十四条（节选）　从事房屋建筑、道路、市政基础设施、矿产资源开发、河道整治及建筑物、构筑物拆除等施工工程、物料运输和堆放以及其他产生扬尘污染的活动，应当依法采取防治扬尘措施。
行动合法性核对
-/
def check_b5e6b62656eb_34 : Rule := ⟨"从事房屋建筑、道路、市政基础设施、矿产资源开发、河道整治及建筑物、构筑物拆除等施工工程、物料运输和堆放以及其他产生扬尘污染的活动，", .lawful, "依法", "采取防治扬尘措施"⟩
theorem rule_b5e6b62656eb_34 (e : Evidence) :
    review check_b5e6b62656eb_34 e = .met ↔ fulfilled check_b5e6b62656eb_34 e :=
  met_iff check_b5e6b62656eb_34 e
example : tests check_b5e6b62656eb_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第十三条（节选）　市、县（区）人民政府应当按照国家海绵城市建设目标以及本市海绵城市专项规划和建设技术标准对老旧城区分期分批进行改造。
行动与明示依据核对
-/
def check_1b6df95c55ff_13 : Rule := ⟨"市、县（区）人民政府", .reference, "按照国家海绵城市建设目标以及本市海绵城市专项规划和建设技术标准", "对老旧城区分期分批进行改造"⟩
theorem rule_1b6df95c55ff_13 (e : Evidence) :
    review check_1b6df95c55ff_13 e = .met ↔ fulfilled check_1b6df95c55ff_13 e :=
  met_iff check_1b6df95c55ff_13 e
example : tests check_1b6df95c55ff_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
