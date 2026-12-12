import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第三十七条（节选）　分类投放、收集的标准和方法，由市城乡容貌和环境卫生行政主管部门制定并予以公告。
制定编制主体
-/
def check_7431e7d7edf4_37 : Rule := ⟨"分类投放、收集的标准和方法，", "市城乡容貌和环境卫生行政主管部门", .prepare, "制定并予以公告", false, false⟩
theorem rule_7431e7d7edf4_37 (e : Evidence) :
    review check_7431e7d7edf4_37 e = .missing ↔ gap check_7431e7d7edf4_37 e :=
  gap_iff check_7431e7d7edf4_37 e
example : tests check_7431e7d7edf4_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五十八条（节选）　主要街路和重点地区、城市标志性建筑、主次干道沿线建筑、景观河道的范围由市人民政府确定并公布。
决定审批主体
-/
def check_7431e7d7edf4_58 : Rule := ⟨"主要街路和重点地区、城市标志性建筑、主次干道沿线建筑、景观河道的范围", "市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_7431e7d7edf4_58 (e : Evidence) :
    review check_7431e7d7edf4_58 e = .missing ↔ gap check_7431e7d7edf4_58 e :=
  gap_iff check_7431e7d7edf4_58 e
example : tests check_7431e7d7edf4_58 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第十二条（节选）　湿地保护专家咨询机构的具体工作由市林业行政主管部门负责组织。
办理管理主体
-/
def check_5cacc39e9402_12 : Rule := ⟨"湿地保护专家咨询机构的具体工作", "市林业行政主管部门", .administer, "负责组织", false, false⟩
theorem rule_5cacc39e9402_12 (e : Evidence) :
    review check_5cacc39e9402_12 e = .missing ↔ gap check_5cacc39e9402_12 e :=
  gap_iff check_5cacc39e9402_12 e
example : tests check_5cacc39e9402_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第八条（节选）　新建物业首次业主大会会议的筹备经费由建设单位承担。
办理管理主体
-/
def check_7ec2117abf3f_8 : Rule := ⟨"新建物业首次业主大会会议的筹备经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_7ec2117abf3f_8 (e : Evidence) :
    review check_7ec2117abf3f_8 e = .missing ↔ gap check_7ec2117abf3f_8 e :=
  gap_iff check_7ec2117abf3f_8 e
example : tests check_7ec2117abf3f_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第三十条（节选）　市城市节约用水管理部门管理范围内的行政处罚由市城市管理行政执法部门实施。
组织实施主体
-/
def check_53638b5fc022_30 : Rule := ⟨"市城市节约用水管理部门管理范围内的行政处罚", "市城市管理行政执法部门", .organize, "实施", false, false⟩
theorem rule_53638b5fc022_30 (e : Evidence) :
    review check_53638b5fc022_30 e = .missing ↔ gap check_53638b5fc022_30 e :=
  gap_iff check_53638b5fc022_30 e
example : tests check_53638b5fc022_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
