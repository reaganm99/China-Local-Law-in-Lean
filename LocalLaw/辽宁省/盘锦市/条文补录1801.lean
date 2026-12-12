import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第二十九条（节选）　市、县（区）人民政府应当根据城市容貌和环境卫生专项规划要求，合理设置城市生活垃圾处理、建筑垃圾消纳等环境卫生公共设施。
依明示要求办理
-/
def check_7431e7d7edf4_29 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据城市容貌和环境卫生专项规划要求", "合理设置城市生活垃圾处理、建筑垃圾消纳等环境卫生公共设施"⟩
theorem rule_7431e7d7edf4_29 (e : Evidence) :
    review check_7431e7d7edf4_29 e = .missing ↔ gap check_7431e7d7edf4_29 e :=
  gap_iff check_7431e7d7edf4_29 e
example : tests check_7431e7d7edf4_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第十七条（节选）　市、县（区）住房和城乡建设行政主管部门应当按照规定，建立绿化建设、勘察、设计、施工、监理、养护等单位和从业人员的信用评价和违法失信名单制度。
依明示要求办理
-/
def check_31bcd5be220a_17 : Rule := ⟨"市、县（区）住房和城乡建设行政主管部门", .instruction, "按照规定", "建立绿化建设、勘察、设计、施工、监理、养护等单位和从业人员的信用评价和违法失信名单制度"⟩
theorem rule_31bcd5be220a_17 (e : Evidence) :
    review check_31bcd5be220a_17 e = .missing ↔ gap check_31bcd5be220a_17 e :=
  gap_iff check_31bcd5be220a_17 e
example : tests check_31bcd5be220a_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第九条（节选）　未达到大气环境质量标准的县（区）人民政府，应当按照市大气环境质量限期达标规划要求，制定并向社会公布本地区大气环境质量限期达标计划。
依明示要求办理
-/
def check_cd7a6bbd4b11_9 : Rule := ⟨"未达到大气环境质量标准的县（区）人民政府，", .instruction, "按照市大气环境质量限期达标规划要求", "制定并向社会公布本地区大气环境质量限期达标计划"⟩
theorem rule_cd7a6bbd4b11_9 (e : Evidence) :
    review check_cd7a6bbd4b11_9 e = .missing ↔ gap check_cd7a6bbd4b11_9 e :=
  gap_iff check_cd7a6bbd4b11_9 e
example : tests check_cd7a6bbd4b11_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十三条（节选）　市生态环境主管部门依法确定的重点排污单位，应当按照国家和省有关规定和监测规范，安装使用大气污染物排放自动在线监测设备，
依明示要求办理
-/
def check_cd7a6bbd4b11_13 : Rule := ⟨"市生态环境主管部门依法确定的重点排污单位，", .instruction, "按照国家和省有关规定和监测规范", "安装使用大气污染物排放自动在线监测设备"⟩
theorem rule_cd7a6bbd4b11_13 (e : Evidence) :
    review check_cd7a6bbd4b11_13 e = .missing ↔ gap check_cd7a6bbd4b11_13 e :=
  gap_iff check_cd7a6bbd4b11_13 e
example : tests check_cd7a6bbd4b11_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
