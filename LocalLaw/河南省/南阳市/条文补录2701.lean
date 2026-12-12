import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第八条（节选）　中小学校、幼儿园布局规划应当根据教育事业发展规划、国土空间规划，综合考虑居住人口容量、结构分布及交通环境、现有教育资源和城镇化进程等因素编制。
遵照依据核对
-/
def check_190ef75e96d2_8 : Rule := ⟨"中小学校、幼儿园布局规划", .source, "根据", "教育事业发展规划、国土空间规划", "综合考虑居住人口容量、结构分布及交通环境、现有教育资源和城镇化进程等因素编制"⟩
theorem rule_190ef75e96d2_8 (e : Evidence) :
    review check_190ef75e96d2_8 e = .met ↔ fulfilled check_190ef75e96d2_8 e :=
  met_iff check_190ef75e96d2_8 e
example : tests check_190ef75e96d2_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第六条（节选）　相关专项规划应当与工业用地控制线相协调，
协调关系核对
-/
def check_e2f170ec8502_6 : Rule := ⟨"相关专项规划", .relation, "与", "工业用地控制线", "相协调"⟩
theorem rule_e2f170ec8502_6 (e : Evidence) :
    review check_e2f170ec8502_6 e = .met ↔ fulfilled check_e2f170ec8502_6 e :=
  met_iff check_e2f170ec8502_6 e
example : tests check_e2f170ec8502_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第八条（节选）　自然资源和规划部门应当按照公共停车场专项规划和年度建设计划，将土地供应纳入建设用地供应计划，
遵照依据核对
-/
def check_076b07001083_8 : Rule := ⟨"自然资源和规划部门", .source, "按照", "公共停车场专项规划和年度建设计划", "将土地供应纳入建设用地供应计划"⟩
theorem rule_076b07001083_8 (e : Evidence) :
    review check_076b07001083_8 e = .met ↔ fulfilled check_076b07001083_8 e :=
  met_iff check_076b07001083_8 e
example : tests check_076b07001083_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第三十二条（节选）　垃圾处理收费应当按照国家和省有关规定执行，
遵照依据核对
-/
def check_3e99cd823179_32 : Rule := ⟨"垃圾处理收费", .source, "按照", "国家和省有关规定", "执行"⟩
theorem rule_3e99cd823179_32 (e : Evidence) :
    review check_3e99cd823179_32 e = .met ↔ fulfilled check_3e99cd823179_32 e :=
  met_iff check_3e99cd823179_32 e
example : tests check_3e99cd823179_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当采取有效措施保护土壤环境，
明示途径核对
-/
def check_1626f539fee1_22 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "有效措施", "保护土壤环境"⟩
theorem rule_1626f539fee1_22 (e : Evidence) :
    review check_1626f539fee1_22 e = .met ↔ fulfilled check_1626f539fee1_22 e :=
  met_iff check_1626f539fee1_22 e
example : tests check_1626f539fee1_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当按照生态保护优先的原则，合理控制矿产资源开发，
遵照依据核对
-/
def check_1626f539fee1_23 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "生态保护优先的原则", "合理控制矿产资源开发"⟩
theorem rule_1626f539fee1_23 (e : Evidence) :
    review check_1626f539fee1_23 e = .met ↔ fulfilled check_1626f539fee1_23 e :=
  met_iff check_1626f539fee1_23 e
example : tests check_1626f539fee1_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
