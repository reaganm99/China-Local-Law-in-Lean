import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第四条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_1f3ec6511c3a_4 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_1f3ec6511c3a_4 (e : Evidence) :
    review check_1f3ec6511c3a_4 e = .missing ↔ gap check_1f3ec6511c3a_4 e :=
  gap_iff check_1f3ec6511c3a_4 e
example : tests check_1f3ec6511c3a_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第二十四条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_1f3ec6511c3a_24 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_1f3ec6511c3a_24 (e : Evidence) :
    review check_1f3ec6511c3a_24 e = .missing ↔ gap check_1f3ec6511c3a_24 e :=
  gap_iff check_1f3ec6511c3a_24 e
example : tests check_1f3ec6511c3a_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十一条（节选）　区域评估费用由实施评估的区域管理机构承担。
办理管理主体
-/
def check_61756dabb70e_11 : Rule := ⟨"区域评估费用", "实施评估的区域管理机构", .administer, "承担", false, false⟩
theorem rule_61756dabb70e_11 (e : Evidence) :
    review check_61756dabb70e_11 e = .missing ↔ gap check_61756dabb70e_11 e :=
  gap_iff check_61756dabb70e_11 e
example : tests check_61756dabb70e_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第二十七条（节选）　老旧小区未配建物业服务用房的，由街道办事处、乡镇人民政府统筹解决。
组织实施主体
-/
def check_d5f2004d02a6_27 : Rule := ⟨"老旧小区未配建物业服务用房的，", "街道办事处、乡镇人民政府", .organize, "统筹解决", false, false⟩
theorem rule_d5f2004d02a6_27 (e : Evidence) :
    review check_d5f2004d02a6_27 e = .missing ↔ gap check_d5f2004d02a6_27 e :=
  gap_iff check_d5f2004d02a6_27 e
example : tests check_d5f2004d02a6_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第二十八条（节选）　农村村民住房建设施工合同示范文本由住房城乡建设部门制定。
制定编制主体
-/
def check_ae117bee136b_28 : Rule := ⟨"农村村民住房建设施工合同示范文本", "住房城乡建设部门", .prepare, "制定", false, false⟩
theorem rule_ae117bee136b_28 (e : Evidence) :
    review check_ae117bee136b_28 e = .missing ↔ gap check_ae117bee136b_28 e :=
  gap_iff check_ae117bee136b_28 e
example : tests check_ae117bee136b_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第七条（节选）　其他不能确定责任人的区域，由县、区人民政府确定；
决定审批主体
-/
def check_258bd5866c6b_7 : Rule := ⟨"其他不能确定责任人的区域，", "县、区人民政府", .decide, "确定", false, false⟩
theorem rule_258bd5866c6b_7 (e : Evidence) :
    review check_258bd5866c6b_7 e = .missing ↔ gap check_258bd5866c6b_7 e :=
  gap_iff check_258bd5866c6b_7 e
example : tests check_258bd5866c6b_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第十八条（节选）　在青通河、九华河、秋浦河、黄湓河干流河道采砂的，由市人民政府水行政主管部门实施许可；
组织实施主体
-/
def check_5d04df693b27_18 : Rule := ⟨"在青通河、九华河、秋浦河、黄湓河干流河道采砂的，", "市人民政府水行政主管部门", .organize, "实施许可", false, false⟩
theorem rule_5d04df693b27_18 (e : Evidence) :
    review check_5d04df693b27_18 e = .missing ↔ gap check_5d04df693b27_18 e :=
  gap_iff check_5d04df693b27_18 e
example : tests check_5d04df693b27_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
