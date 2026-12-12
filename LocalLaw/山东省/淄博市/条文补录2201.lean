import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第二十三条（节选）　未能达成协议的，由市专利管理部门依法处理。
办理管理主体
-/
def check_c70014a067ec_23 : Rule := ⟨"未能达成协议的，", "市专利管理部门", .administer, "处理", true, false⟩
theorem rule_c70014a067ec_23 (e : Evidence) :
    review check_c70014a067ec_23 e = .missing ↔ gap check_c70014a067ec_23 e :=
  gap_iff check_c70014a067ec_23 e
example : tests check_c70014a067ec_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第二十二条（节选）　在省人民政府的规定出台前，由市人民政府规定。
制定编制主体
-/
def check_be37a6e5850b_22 : Rule := ⟨"在省人民政府的规定出台前，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_be37a6e5850b_22 (e : Evidence) :
    review check_be37a6e5850b_22 e = .missing ↔ gap check_be37a6e5850b_22 e :=
  gap_iff check_be37a6e5850b_22 e
example : tests check_be37a6e5850b_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第三十条（节选）　站牌标准由市交通行政主管部门确定。
决定审批主体
-/
def check_84ff438e164a_30 : Rule := ⟨"站牌标准", "市交通行政主管部门", .decide, "确定", false, false⟩
theorem rule_84ff438e164a_30 (e : Evidence) :
    review check_84ff438e164a_30 e = .missing ↔ gap check_84ff438e164a_30 e :=
  gap_iff check_84ff438e164a_30 e
example : tests check_84ff438e164a_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二十条（节选）　规划的封山育林区由区县人民政府发布封山育林公告,设立封山育林标志,按照每500亩左右一名护林员、一处护林房的标准,安排护林员,建设护林房,落实管护资金。
公告发布主体
-/
def check_4eb250060ce2_20 : Rule := ⟨"规划的封山育林区", "区县人民政府", .publish, "发布封山育林公告,设立封山育林标志,按照每500亩左右一名护林员、一处护林房的标准,安排护林员,建设护林房,落实管护资金", false, false⟩
theorem rule_4eb250060ce2_20 (e : Evidence) :
    review check_4eb250060ce2_20 e = .missing ↔ gap check_4eb250060ce2_20 e :=
  gap_iff check_4eb250060ce2_20 e
example : tests check_4eb250060ce2_20 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二十七条（节选）　农村适龄公民由乡镇人民政府组织参加义务植树。
组织实施主体
-/
def check_4eb250060ce2_27 : Rule := ⟨"农村适龄公民", "乡镇人民政府", .organize, "组织参加义务植树", false, false⟩
theorem rule_4eb250060ce2_27 (e : Evidence) :
    review check_4eb250060ce2_27 e = .missing ↔ gap check_4eb250060ce2_27 e :=
  gap_iff check_4eb250060ce2_27 e
example : tests check_4eb250060ce2_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第四条（节选）　城乡规划委员会的产生、任期和议事规则由本级人民政府规定。
制定编制主体
-/
def check_06f1855bafa6_4 : Rule := ⟨"城乡规划委员会的产生、任期和议事规则", "本级人民政府", .prepare, "规定", false, false⟩
theorem rule_06f1855bafa6_4 (e : Evidence) :
    review check_06f1855bafa6_4 e = .missing ↔ gap check_06f1855bafa6_4 e :=
  gap_iff check_06f1855bafa6_4 e
example : tests check_06f1855bafa6_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第十七条（节选）　无土地后备资源的，由市人民政府组织异地开垦。
组织实施主体
-/
def check_ec16154cc421_17 : Rule := ⟨"无土地后备资源的，", "市人民政府", .organize, "组织异地开垦", false, false⟩
theorem rule_ec16154cc421_17 (e : Evidence) :
    review check_ec16154cc421_17 e = .missing ↔ gap check_ec16154cc421_17 e :=
  gap_iff check_ec16154cc421_17 e
example : tests check_ec16154cc421_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第三十二条（节选）　林木价值的计算结果、评估结果，由区、县以上林业行政主管部门确认。
决定审批主体
-/
def check_bba5986f57b5_32 : Rule := ⟨"林木价值的计算结果、评估结果，", "区、县以上林业行政主管部门", .decide, "确认", false, false⟩
theorem rule_bba5986f57b5_32 (e : Evidence) :
    review check_bba5986f57b5_32 e = .missing ↔ gap check_bba5986f57b5_32 e :=
  gap_iff check_bba5986f57b5_32 e
example : tests check_bba5986f57b5_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第二十七条（节选）　未约定的，计量装置前（含计量装置）燃气设施的维护和更新，由燃气经营企业负责；
办理管理主体
-/
def check_01e3bef050d1_27 : Rule := ⟨"未约定的，计量装置前（含计量装置）燃气设施的维护和更新，", "燃气经营企业", .administer, "负责", false, false⟩
theorem rule_01e3bef050d1_27 (e : Evidence) :
    review check_01e3bef050d1_27 e = .missing ↔ gap check_01e3bef050d1_27 e :=
  gap_iff check_01e3bef050d1_27 e
example : tests check_01e3bef050d1_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第十二条（节选）　住宅小区内配建车辆充电设施和电动自行车、自行车停放场所的具体办法，由市人民政府制定。
制定编制主体
-/
def check_a19fcb1ab656_12 : Rule := ⟨"住宅小区内配建车辆充电设施和电动自行车、自行车停放场所的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_a19fcb1ab656_12 (e : Evidence) :
    review check_a19fcb1ab656_12 e = .missing ↔ gap check_a19fcb1ab656_12 e :=
  gap_iff check_a19fcb1ab656_12 e
example : tests check_a19fcb1ab656_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第三十八条（节选）　物业管理委员会由街道办事处、镇人民政府组织成立。
组织实施主体
-/
def check_a19fcb1ab656_38 : Rule := ⟨"物业管理委员会", "街道办事处、镇人民政府", .organize, "组织成立", false, false⟩
theorem rule_a19fcb1ab656_38 (e : Evidence) :
    review check_a19fcb1ab656_38 e = .missing ↔ gap check_a19fcb1ab656_38 e :=
  gap_iff check_a19fcb1ab656_38 e
example : tests check_a19fcb1ab656_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十条（节选）　具体办法由市人民政府文化和旅游部门制定，
制定编制主体
-/
def check_d51f1da6bd51_10 : Rule := ⟨"具体办法", "市人民政府文化和旅游部门", .prepare, "制定", false, false⟩
theorem rule_d51f1da6bd51_10 (e : Evidence) :
    review check_d51f1da6bd51_10 e = .missing ↔ gap check_d51f1da6bd51_10 e :=
  gap_iff check_d51f1da6bd51_10 e
example : tests check_d51f1da6bd51_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
