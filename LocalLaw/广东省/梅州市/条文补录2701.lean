import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十五条（节选）　市、县级人民政府及其有关部门应当通过加强预算管理、审计监督、严格责任追究等措施，建立防范和治理国家机关、事业单位拖欠经营主体账款的长效机制和约束惩戒机制。
明示途径核对
-/
def check_0d0b2a2cfba9_15 : Rule := ⟨"市、县级人民政府及其有关部门", .means, "通过", "加强预算管理、审计监督、严格责任追究等措施", "建立防范和治理国家机关、事业单位拖欠经营主体账款的长效机制和约束惩戒机制"⟩
theorem rule_0d0b2a2cfba9_15 (e : Evidence) :
    review check_0d0b2a2cfba9_15 e = .met ↔ fulfilled check_0d0b2a2cfba9_15 e :=
  met_iff check_0d0b2a2cfba9_15 e
example : tests check_0d0b2a2cfba9_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十九条（节选）　市、县级人民政府环境卫生主管部门应当结合农村生活垃圾管理的目标和任务要求，建立健全农村生活垃圾管理监管制度，
结合情形核对
-/
def check_cf4c0f4f1741_29 : Rule := ⟨"市、县级人民政府环境卫生主管部门", .circumstance, "结合", "农村生活垃圾管理的目标和任务要求", "建立健全农村生活垃圾管理监管制度"⟩
theorem rule_cf4c0f4f1741_29 (e : Evidence) :
    review check_cf4c0f4f1741_29 e = .met ↔ fulfilled check_cf4c0f4f1741_29 e :=
  met_iff check_cf4c0f4f1741_29 e
example : tests check_cf4c0f4f1741_29 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第十八条（节选）　客家围龙屋保护规划应当与国土空间规划、历史文化名城名镇名村保护规划、传统村落保护发展规划、区域旅游发展规划等相衔接。
衔接关系核对
-/
def check_45641bf89798_18 : Rule := ⟨"客家围龙屋保护规划", .relation, "与", "国土空间规划、历史文化名城名镇名村保护规划、传统村落保护发展规划、区域旅游发展规划等", "相衔接"⟩
theorem rule_45641bf89798_18 (e : Evidence) :
    review check_45641bf89798_18 e = .met ↔ fulfilled check_45641bf89798_18 e :=
  met_iff check_45641bf89798_18 e
example : tests check_45641bf89798_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十一条（节选）　客家围龙屋保护利用应当与其历史、艺术、科学、文化和社会价值相适应，
适应关系核对
-/
def check_45641bf89798_21 : Rule := ⟨"客家围龙屋保护利用", .relation, "与", "其历史、艺术、科学、文化和社会价值", "相适应"⟩
theorem rule_45641bf89798_21 (e : Evidence) :
    review check_45641bf89798_21 e = .met ↔ fulfilled check_45641bf89798_21 e :=
  met_iff check_45641bf89798_21 e
example : tests check_45641bf89798_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第九条（节选）　各级人民政府以及有关部门、企业事业单位等应当采取多种形式，宣传普及暴雨灾害相关法律法规和防御知识，
明示途径核对
-/
def check_4ea2c4fcaf04_9 : Rule := ⟨"各级人民政府以及有关部门、企业事业单位等", .means, "采取", "多种形式", "宣传普及暴雨灾害相关法律法规和防御知识"⟩
theorem rule_4ea2c4fcaf04_9 (e : Evidence) :
    review check_4ea2c4fcaf04_9 e = .met ↔ fulfilled check_4ea2c4fcaf04_9 e :=
  met_iff check_4ea2c4fcaf04_9 e
example : tests check_4ea2c4fcaf04_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
