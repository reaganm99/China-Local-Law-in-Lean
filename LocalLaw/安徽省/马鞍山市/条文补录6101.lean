import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第二十六条（节选）　市、县（区）人民政府和开发区（园区）管委会应当为海绵城市建设管理提供支持和保障：（一）统筹安排海绵城市建设资金，鼓励社会资本参与海绵城市建设管理活动；（二）加强海绵城市专业人才队伍建设，开展行业培训、技术交流等活动；
列举前两项分别核对
-/
def check_b3a2da714978_26 : Rule :=
  ⟨"市、县（区）人民政府和开发区（园区）管委会应当为海绵城市建设管理提供支持和保障", .must, "统筹安排海绵城市建设资金，鼓励社会资本参与海绵城市建设管理活动", "加强海绵城市专业人才队伍建设，开展行业培训、技术交流等活动"⟩
theorem rule_b3a2da714978_26 (e : Evidence) (i : Position) :
    review check_b3a2da714978_26 e i = .fulfilled ↔
    e.applies check_b3a2da714978_26 i (words check_b3a2da714978_26 i) = .yes ∧
    e.fact check_b3a2da714978_26 i (words check_b3a2da714978_26 i) = .yes :=
  positive_iff check_b3a2da714978_26 e i
example : tests check_b3a2da714978_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第三十条（节选）　市场监督管理部门应当对下列电梯实施重点安全监督检查：（一）公众聚集场所使用的；（二）近二年发生过电梯安全事故的；
列举前两项分别核对
-/
def check_65c545c4f346_30 : Rule :=
  ⟨"市场监督管理部门应当对下列电梯实施重点安全监督检查", .must, "公众聚集场所使用的", "近二年发生过电梯安全事故的"⟩
theorem rule_65c545c4f346_30 (e : Evidence) (i : Position) :
    review check_65c545c4f346_30 e i = .fulfilled ↔
    e.applies check_65c545c4f346_30 i (words check_65c545c4f346_30 i) = .yes ∧
    e.fact check_65c545c4f346_30 i (words check_65c545c4f346_30 i) = .yes :=
  positive_iff check_65c545c4f346_30 e i
example : tests check_65c545c4f346_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
