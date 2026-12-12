import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第九条（节选）　市、县两级农业农村、林业、市场监督管理等部门应当逐步建立统一的人参种植、加工、仓储、流通的全过程质量可追溯体系。
办理程度核对
-/
def check_85df2b7f3237_9 : Rule := ⟨"市、县两级农业农村、林业、市场监督管理等部门", .quality, "逐步", "建立统一的人参种植、加工、仓储、流通的全过程质量可追溯体系"⟩
theorem rule_85df2b7f3237_9 (e : Evidence) :
    review check_85df2b7f3237_9 e = .met ↔ fulfilled check_85df2b7f3237_9 e :=
  met_iff check_85df2b7f3237_9 e
example : tests check_85df2b7f3237_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第七条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_cad2e06e1f75_7 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_cad2e06e1f75_7 (e : Evidence) :
    review check_cad2e06e1f75_7 e = .met ↔ fulfilled check_cad2e06e1f75_7 e :=
  met_iff check_cad2e06e1f75_7 e
example : tests check_cad2e06e1f75_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第二十七条（节选）　市、县两级人民政府物业主管部门应当逐步建立业主决策信息平台，
办理程度核对
-/
def check_60b93c32470a_27 : Rule := ⟨"市、县两级人民政府物业主管部门", .quality, "逐步", "建立业主决策信息平台"⟩
theorem rule_60b93c32470a_27 (e : Evidence) :
    review check_60b93c32470a_27 e = .met ↔ fulfilled check_60b93c32470a_27 e :=
  met_iff check_60b93c32470a_27 e
example : tests check_60b93c32470a_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第十七条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与法规草案起草工作。
行动时效性核对
-/
def check_1eeca84e8c15_17 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_1eeca84e8c15_17 (e : Evidence) :
    review check_1eeca84e8c15_17 e = .met ↔ fulfilled check_1eeca84e8c15_17 e :=
  met_iff check_1eeca84e8c15_17 e
example : tests check_1eeca84e8c15_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第二十三条（节选）　临时建设应当按照批准的内容建设和使用，
行动与明示依据核对
-/
def check_b6e1b55a61ba_23 : Rule := ⟨"临时建设", .reference, "按照批准的内容", "建设和使用"⟩
theorem rule_b6e1b55a61ba_23 (e : Evidence) :
    review check_b6e1b55a61ba_23 e = .met ↔ fulfilled check_b6e1b55a61ba_23 e :=
  met_iff check_b6e1b55a61ba_23 e
example : tests check_b6e1b55a61ba_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第十三条（节选）　责任人应当按照规定的要求履行维护市容和环境卫生义务。
行动与明示依据核对
-/
def check_9af5cc345bba_13 : Rule := ⟨"责任人", .reference, "按照规定的要求", "履行维护市容和环境卫生义务"⟩
theorem rule_9af5cc345bba_13 (e : Evidence) :
    review check_9af5cc345bba_13 e = .met ↔ fulfilled check_9af5cc345bba_13 e :=
  met_iff check_9af5cc345bba_13 e
example : tests check_9af5cc345bba_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第三十一条（节选）　市、县两级人民政府应当严格执行湿地保护与修复规划，
办理程度核对
-/
def check_8f5c0d76b74b_31 : Rule := ⟨"市、县两级人民政府", .quality, "严格", "执行湿地保护与修复规划"⟩
theorem rule_8f5c0d76b74b_31 (e : Evidence) :
    review check_8f5c0d76b74b_31 e = .met ↔ fulfilled check_8f5c0d76b74b_31 e :=
  met_iff check_8f5c0d76b74b_31 e
example : tests check_8f5c0d76b74b_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十三条（节选）　机关、企事业单位、社会团体等驻社区单位应当积极履行社区服务责任，
办理程度核对
-/
def check_4c18786bd49a_33 : Rule := ⟨"机关、企事业单位、社会团体等驻社区单位", .quality, "积极", "履行社区服务责任"⟩
theorem rule_4c18786bd49a_33 (e : Evidence) :
    review check_4c18786bd49a_33 e = .met ↔ fulfilled check_4c18786bd49a_33 e :=
  met_iff check_4c18786bd49a_33 e
example : tests check_4c18786bd49a_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
