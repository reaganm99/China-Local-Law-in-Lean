import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第二十条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_9c19719dea49_20 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_9c19719dea49_20 (e : Evidence) :
    review check_9c19719dea49_20 e = .missing ↔ gap check_9c19719dea49_20 e :=
  gap_iff check_9c19719dea49_20 e
example : tests check_9c19719dea49_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第七条（节选）　在学校、医院、商场、车站等人员聚集区域的周边道路，公安机关交通管理部门应当根据道路交通状况和相关标准规范，设置临停快走区域，
依明示要求办理
-/
def check_107252bc72e6_7 : Rule := ⟨"在学校、医院、商场、车站等人员聚集区域的周边道路，公安机关交通管理部门", .instruction, "根据道路交通状况和相关标准规范", "设置临停快走区域"⟩
theorem rule_107252bc72e6_7 (e : Evidence) :
    review check_107252bc72e6_7 e = .missing ↔ gap check_107252bc72e6_7 e :=
  gap_iff check_107252bc72e6_7 e
example : tests check_107252bc72e6_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第十一条（节选）　农业农村、商务、市场监督管理等主管部门应当按照各自职责，加强对农产品产地、农贸市场和超市等的管理，
依明示要求办理
-/
def check_6b431ce82e03_11 : Rule := ⟨"农业农村、商务、市场监督管理等主管部门", .instruction, "按照各自职责", "加强对农产品产地、农贸市场和超市等的管理"⟩
theorem rule_6b431ce82e03_11 (e : Evidence) :
    review check_6b431ce82e03_11 e = .missing ↔ gap check_6b431ce82e03_11 e :=
  gap_iff check_6b431ce82e03_11 e
example : tests check_6b431ce82e03_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第五条（节选）　市、资江流域县（区）人民政府水利、生态环境、发展和改革、自然资源和规划、工业和信息化、住房和城乡建设、财政、交通运输、农业农村、林业、城市管理等部门应当按照各自职责，做好本行政区域内资江保护工作。
依明示要求办理
-/
def check_3903067399c5_5 : Rule := ⟨"市、资江流域县（区）人民政府水利、生态环境、发展和改革、自然资源和规划、工业和信息化、住房和城乡建设、财政、交通运输、农业农村、林业、城市管理等部门", .instruction, "按照各自职责", "做好本行政区域内资江保护工作"⟩
theorem rule_3903067399c5_5 (e : Evidence) :
    review check_3903067399c5_5 e = .missing ↔ gap check_3903067399c5_5 e :=
  gap_iff check_3903067399c5_5 e
example : tests check_3903067399c5_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三十条（节选）　市、资江流域县（区）人民政府应当按照河湖水系连通修复方案，统筹协调辖区内河湖清淤疏浚工作，
依明示要求办理
-/
def check_3903067399c5_30 : Rule := ⟨"市、资江流域县（区）人民政府", .instruction, "按照河湖水系连通修复方案", "统筹协调辖区内河湖清淤疏浚工作"⟩
theorem rule_3903067399c5_30 (e : Evidence) :
    review check_3903067399c5_30 e = .missing ↔ gap check_3903067399c5_30 e :=
  gap_iff check_3903067399c5_30 e
example : tests check_3903067399c5_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三十三条（节选）　市、资江流域县（区）人民政府应当根据长江流域发展规划、国土空间规划的要求，调整产业结构，
依明示要求办理
-/
def check_3903067399c5_33 : Rule := ⟨"市、资江流域县（区）人民政府", .instruction, "根据长江流域发展规划、国土空间规划的要求", "调整产业结构"⟩
theorem rule_3903067399c5_33 (e : Evidence) :
    review check_3903067399c5_33 e = .missing ↔ gap check_3903067399c5_33 e :=
  gap_iff check_3903067399c5_33 e
example : tests check_3903067399c5_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三十八条（节选）　市、资江流域县（区）人民政府应当按照国家、省关于加强长江流域综合立体交通体系建设的规划要求，完善港口、航道等水运基础设施，
依明示要求办理
-/
def check_3903067399c5_38 : Rule := ⟨"市、资江流域县（区）人民政府", .instruction, "按照国家、省关于加强长江流域综合立体交通体系建设的规划要求", "完善港口、航道等水运基础设施"⟩
theorem rule_3903067399c5_38 (e : Evidence) :
    review check_3903067399c5_38 e = .missing ↔ gap check_3903067399c5_38 e :=
  gap_iff check_3903067399c5_38 e
example : tests check_3903067399c5_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三十九条（节选）　市、资江流域县（区）人民政府应当按照系统推进、广泛参与、突出重点、分类施策的原则，采取回收押金、限制使用易污染不易降解塑料用品、绿色设计、发展公共交通等措施，
依明示要求办理
-/
def check_3903067399c5_39 : Rule := ⟨"市、资江流域县（区）人民政府", .instruction, "按照系统推进、广泛参与、突出重点、分类施策的原则", "采取回收押金、限制使用易污染不易降解塑料用品、绿色设计、发展公共交通等措施"⟩
theorem rule_3903067399c5_39 (e : Evidence) :
    review check_3903067399c5_39 e = .missing ↔ gap check_3903067399c5_39 e :=
  gap_iff check_3903067399c5_39 e
example : tests check_3903067399c5_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
