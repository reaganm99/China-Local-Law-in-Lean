import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第十五条（节选）　既有住宅未达到水表出户、一户一表、抄表到户要求的，由市、县（市、区）人民政府制定改造计划并组织实施；
制定编制主体
-/
def check_5800c291cb21_15 : Rule := ⟨"既有住宅未达到水表出户、一户一表、抄表到户要求的，", "市、县（市、区）人民政府", .prepare, "制定改造计划并组织实施", false, false⟩
theorem rule_5800c291cb21_15 (e : Evidence) :
    review check_5800c291cb21_15 e = .missing ↔ gap check_5800c291cb21_15 e :=
  gap_iff check_5800c291cb21_15 e
example : tests check_5800c291cb21_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第十八条（节选）　城市绿化补偿金标准，由政府价格主管部门制定，
制定编制主体
-/
def check_2d6f0502d85c_18 : Rule := ⟨"城市绿化补偿金标准，", "政府价格主管部门", .prepare, "制定", false, false⟩
theorem rule_2d6f0502d85c_18 (e : Evidence) :
    review check_2d6f0502d85c_18 e = .missing ↔ gap check_2d6f0502d85c_18 e :=
  gap_iff check_2d6f0502d85c_18 e
example : tests check_2d6f0502d85c_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第二十一条（节选）　责任不明确的绿地由城市绿化主管部门负责。
办理管理主体
-/
def check_2d6f0502d85c_21 : Rule := ⟨"责任不明确的绿地", "城市绿化主管部门", .administer, "负责", false, false⟩
theorem rule_2d6f0502d85c_21 (e : Evidence) :
    review check_2d6f0502d85c_21 e = .missing ↔ gap check_2d6f0502d85c_21 e :=
  gap_iff check_2d6f0502d85c_21 e
example : tests check_2d6f0502d85c_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第二十三条（节选）　物业管理委员会由街道办事处、乡（镇）人民政府负责组织成立，
办理管理主体
-/
def check_c1de956f4ed7_23 : Rule := ⟨"物业管理委员会", "街道办事处、乡（镇）人民政府", .administer, "负责组织成立", false, false⟩
theorem rule_c1de956f4ed7_23 (e : Evidence) :
    review check_c1de956f4ed7_23 e = .missing ↔ gap check_c1de956f4ed7_23 e :=
  gap_iff check_c1de956f4ed7_23 e
example : tests check_c1de956f4ed7_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第二十五条（节选）　物业管理委员会组建、运行的具体办法，由市人民政府另行制定。
制定编制主体
-/
def check_c1de956f4ed7_25 : Rule := ⟨"物业管理委员会组建、运行的具体办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_c1de956f4ed7_25 (e : Evidence) :
    review check_c1de956f4ed7_25 e = .missing ↔ gap check_c1de956f4ed7_25 e :=
  gap_iff check_c1de956f4ed7_25 e
example : tests check_c1de956f4ed7_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十一条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_f9da8cd4ec11_21 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f9da8cd4ec11_21 (e : Evidence) :
    review check_f9da8cd4ec11_21 e = .missing ↔ gap check_f9da8cd4ec11_21 e :=
  gap_iff check_f9da8cd4ec11_21 e
example : tests check_f9da8cd4ec11_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第三十七条（节选）　城市化管理区域内产生的生活垃圾，由生活垃圾分类管理部门组织相关单位分类收集、运输。
组织实施主体
-/
def check_f9da8cd4ec11_37 : Rule := ⟨"城市化管理区域内产生的生活垃圾，", "生活垃圾分类管理部门", .organize, "组织相关单位分类收集、运输", false, false⟩
theorem rule_f9da8cd4ec11_37 (e : Evidence) :
    review check_f9da8cd4ec11_37 e = .missing ↔ gap check_f9da8cd4ec11_37 e :=
  gap_iff check_f9da8cd4ec11_37 e
example : tests check_f9da8cd4ec11_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第二十三条（节选）　居民住宅区剩余电力容量不满足充电基础设施建设，变压器为公共变压器的，由供电企业负责电力增容改造；
办理管理主体
-/
def check_9fda3f706ca9_23 : Rule := ⟨"居民住宅区剩余电力容量不满足充电基础设施建设，变压器为公共变压器的，", "供电企业", .administer, "负责电力增容改造", false, false⟩
theorem rule_9fda3f706ca9_23 (e : Evidence) :
    review check_9fda3f706ca9_23 e = .missing ↔ gap check_9fda3f706ca9_23 e :=
  gap_iff check_9fda3f706ca9_23 e
example : tests check_9fda3f706ca9_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
