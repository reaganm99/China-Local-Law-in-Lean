import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十条（节选）　市、旗（市、区）人民政府有关部门应当根据乡村的人口密度、自然环境和经济条件，科学确定乡村生活污水处理模式，
根据实际情况办理
-/
def check_23f7c63f326b_40 : Rule := ⟨"市、旗（市、区）人民政府有关部门", .circumstance, "根据乡村的人口密度、自然环境和经济条件", "科学确定乡村生活污水处理模式"⟩
theorem rule_23f7c63f326b_40 (e : Evidence) :
    review check_23f7c63f326b_40 e = .missing ↔ gap check_23f7c63f326b_40 e :=
  gap_iff check_23f7c63f326b_40 e
example : tests check_23f7c63f326b_40 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十九条（节选）　旗（市、区）人民政府应当按照统筹规划、合理布局的原则，组织建设病死动物无害化处理公共设施，
依明示要求办理
-/
def check_23f7c63f326b_49 : Rule := ⟨"旗（市、区）人民政府", .instruction, "按照统筹规划、合理布局的原则", "组织建设病死动物无害化处理公共设施"⟩
theorem rule_23f7c63f326b_49 (e : Evidence) :
    review check_23f7c63f326b_49 e = .missing ↔ gap check_23f7c63f326b_49 e :=
  gap_iff check_23f7c63f326b_49 e
example : tests check_23f7c63f326b_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第十三条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家、自治区有关规定和监测规范要求，安装、使用、维护大气污染物排放自动监测、监控设备，
依明示要求办理
-/
def check_41f11edd2e60_13 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .instruction, "按照国家、自治区有关规定和监测规范要求", "安装、使用、维护大气污染物排放自动监测、监控设备"⟩
theorem rule_41f11edd2e60_13 (e : Evidence) :
    review check_41f11edd2e60_13 e = .missing ↔ gap check_41f11edd2e60_13 e :=
  gap_iff check_41f11edd2e60_13 e
example : tests check_41f11edd2e60_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第六条（节选）　市、旗（市、区）有关部门、人民团体和具有管理公共事务职能的组织应当按照各自职责，共同做好文明行为促进工作。
依明示要求办理
-/
def check_f609c299a580_6 : Rule := ⟨"市、旗（市、区）有关部门、人民团体和具有管理公共事务职能的组织", .instruction, "按照各自职责", "共同做好文明行为促进工作"⟩
theorem rule_f609c299a580_6 (e : Evidence) :
    review check_f609c299a580_6 e = .missing ↔ gap check_f609c299a580_6 e :=
  gap_iff check_f609c299a580_6 e
example : tests check_f609c299a580_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三十条（节选）　政府投资建设的公园、广场等公共场所和设施，其管理单位应当根据文明行为促进工作规划和计划要求，建立道德名人园、文明模范墙等，
依明示要求办理
-/
def check_f609c299a580_30 : Rule := ⟨"政府投资建设的公园、广场等公共场所和设施，其管理单位", .instruction, "根据文明行为促进工作规划和计划要求", "建立道德名人园、文明模范墙等"⟩
theorem rule_f609c299a580_30 (e : Evidence) :
    review check_f609c299a580_30 e = .missing ↔ gap check_f609c299a580_30 e :=
  gap_iff check_f609c299a580_30 e
example : tests check_f609c299a580_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三十一条（节选）　市、旗（市、区）人民政府应当按照重点治理工作方案要求，建立健全综合整治工作机制和查处协调联动机制，
依明示要求办理
-/
def check_f609c299a580_31 : Rule := ⟨"市、旗（市、区）人民政府", .instruction, "按照重点治理工作方案要求", "建立健全综合整治工作机制和查处协调联动机制"⟩
theorem rule_f609c299a580_31 (e : Evidence) :
    review check_f609c299a580_31 e = .missing ↔ gap check_f609c299a580_31 e :=
  gap_iff check_f609c299a580_31 e
example : tests check_f609c299a580_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
