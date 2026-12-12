import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第八条（节选）　人大代表联络站标识标牌的设置规范由市人大常委会代表工作机构制定。
制定编制主体
-/
def check_599152f2ac93_8 : Rule := ⟨"人大代表联络站标识标牌的设置规范", "市人大常委会代表工作机构", .prepare, "制定", false, false⟩
theorem rule_599152f2ac93_8 (e : Evidence) :
    review check_599152f2ac93_8 e = .missing ↔ gap check_599152f2ac93_8 e :=
  gap_iff check_599152f2ac93_8 e
example : tests check_599152f2ac93_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第十一条（节选）　市历史文化街区的申报、批准的条件，由市人民政府确定并公布。
决定审批主体
-/
def check_4b0f51f78fb4_11 : Rule := ⟨"市历史文化街区的申报、批准的条件，", "市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_4b0f51f78fb4_11 (e : Evidence) :
    review check_4b0f51f78fb4_11 e = .missing ↔ gap check_4b0f51f78fb4_11 e :=
  gap_iff check_4b0f51f78fb4_11 e
example : tests check_4b0f51f78fb4_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第六条（节选）　跨行政区域的，由共同的上一级市容环境卫生主管部门确定。
决定审批主体
-/
def check_982e4f2c8726_6 : Rule := ⟨"跨行政区域的，", "共同的上一级市容环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_982e4f2c8726_6 (e : Evidence) :
    review check_982e4f2c8726_6 e = .missing ↔ gap check_982e4f2c8726_6 e :=
  gap_iff check_982e4f2c8726_6 e
example : tests check_982e4f2c8726_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第四十八条（节选）　社会服务的具体实施办法，由市人民政府制定并公布。
制定编制主体
-/
def check_96feec3a0e45_48 : Rule := ⟨"社会服务的具体实施办法，", "市人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_96feec3a0e45_48 (e : Evidence) :
    review check_96feec3a0e45_48 e = .missing ↔ gap check_96feec3a0e45_48 e :=
  gap_iff check_96feec3a0e45_48 e
example : tests check_96feec3a0e45_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第三十九条（节选）　老旧住宅区的范围由市、县（市、区）人民政府确定。
决定审批主体
-/
def check_40bd46e35bce_39 : Rule := ⟨"老旧住宅区的范围", "市、县（市、区）人民政府", .decide, "确定", false, false⟩
theorem rule_40bd46e35bce_39 (e : Evidence) :
    review check_40bd46e35bce_39 e = .missing ↔ gap check_40bd46e35bce_39 e :=
  gap_iff check_40bd46e35bce_39 e
example : tests check_40bd46e35bce_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
