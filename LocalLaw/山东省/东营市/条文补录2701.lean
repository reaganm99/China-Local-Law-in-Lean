import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第十条（节选）　自然资源和规划部门组织编制详细规划时，应当根据国土空间总体规划，预留体育场地设施建设用地，
遵照依据核对
-/
def check_0bd4a23a317b_10 : Rule := ⟨"自然资源和规划部门组织编制详细规划时，", .source, "根据", "国土空间总体规划", "预留体育场地设施建设用地"⟩
theorem rule_0bd4a23a317b_10 (e : Evidence) :
    review check_0bd4a23a317b_10 e = .met ↔ fulfilled check_0bd4a23a317b_10 e :=
  met_iff check_0bd4a23a317b_10 e
example : tests check_0bd4a23a317b_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第五条（节选）　应当依照法定的权限和程序，从国家整体利益出发，
遵照依据核对
-/
def check_797c8ad1598d_5 : Rule := ⟨"", .source, "依照", "法定的权限和程序", "从国家整体利益出发"⟩
theorem rule_797c8ad1598d_5 (e : Evidence) :
    review check_797c8ad1598d_5 e = .met ↔ fulfilled check_797c8ad1598d_5 e :=
  met_iff check_797c8ad1598d_5 e
example : tests check_797c8ad1598d_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第二十九条（节选）　废旧物资回收企业和个体经营者，应当采取围墙、硬质围挡、遮盖等措施，保持收储场所整洁，
明示途径核对
-/
def check_3d281de1720f_29 : Rule := ⟨"废旧物资回收企业和个体经营者，", .means, "采取", "围墙、硬质围挡、遮盖等措施", "保持收储场所整洁"⟩
theorem rule_3d281de1720f_29 (e : Evidence) :
    review check_3d281de1720f_29 e = .met ↔ fulfilled check_3d281de1720f_29 e :=
  met_iff check_3d281de1720f_29 e
example : tests check_3d281de1720f_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第三十二条（节选）　照明设施的设置应当与周边环境相协调，
协调关系核对
-/
def check_3d281de1720f_32 : Rule := ⟨"照明设施的设置", .relation, "与", "周边环境", "相协调"⟩
theorem rule_3d281de1720f_32 (e : Evidence) :
    review check_3d281de1720f_32 e = .met ↔ fulfilled check_3d281de1720f_32 e :=
  met_iff check_3d281de1720f_32 e
example : tests check_3d281de1720f_32 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第七条（节选）　排放大气污染物的单位和个人应当采取有效措施，防止、减少大气污染，
明示途径核对
-/
def check_68710c08cc61_7 : Rule := ⟨"排放大气污染物的单位和个人", .means, "采取", "有效措施", "防止、减少大气污染"⟩
theorem rule_68710c08cc61_7 (e : Evidence) :
    review check_68710c08cc61_7 e = .met ↔ fulfilled check_68710c08cc61_7 e :=
  met_iff check_68710c08cc61_7 e
example : tests check_68710c08cc61_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十二条（节选）　海岸带保护规划应当根据海岸带生态环境和资源承载力、开发利用现状及经济社会发展需要，将海岸带划分为重点保护区和一般保护区，
遵照依据核对
-/
def check_1613ce2759a8_12 : Rule := ⟨"海岸带保护规划", .source, "根据", "海岸带生态环境和资源承载力、开发利用现状及经济社会发展需要", "将海岸带划分为重点保护区和一般保护区"⟩
theorem rule_1613ce2759a8_12 (e : Evidence) :
    review check_1613ce2759a8_12 e = .met ↔ fulfilled check_1613ce2759a8_12 e :=
  met_iff check_1613ce2759a8_12 e
example : tests check_1613ce2759a8_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第二十二条（节选）　畜禽养殖专业户、散养户应当采取必要的污染防治措施，妥善处理畜禽养殖废弃物，
明示途径核对
-/
def check_1613ce2759a8_22 : Rule := ⟨"畜禽养殖专业户、散养户", .means, "采取", "必要的污染防治措施", "妥善处理畜禽养殖废弃物"⟩
theorem rule_1613ce2759a8_22 (e : Evidence) :
    review check_1613ce2759a8_22 e = .met ↔ fulfilled check_1613ce2759a8_22 e :=
  met_iff check_1613ce2759a8_22 e
example : tests check_1613ce2759a8_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第三十条（节选）　市、县（区）人民政府应当采取有效措施，落实湿地面积总量管控制度，
明示途径核对
-/
def check_68bcc2768834_30 : Rule := ⟨"市、县（区）人民政府", .means, "采取", "有效措施", "落实湿地面积总量管控制度"⟩
theorem rule_68bcc2768834_30 (e : Evidence) :
    review check_68bcc2768834_30 e = .met ↔ fulfilled check_68bcc2768834_30 e :=
  met_iff check_68bcc2768834_30 e
example : tests check_68bcc2768834_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第二十二条（节选）　市、县（区）、乡镇人民政府应当按照事权和支出责任相适应的要求，将网格化服务管理工作经费纳入同级财政预算。
遵照依据核对
-/
def check_cec95c5852a0_22 : Rule := ⟨"市、县（区）、乡镇人民政府", .source, "按照", "事权和支出责任相适应的要求", "将网格化服务管理工作经费纳入同级财政预算"⟩
theorem rule_cec95c5852a0_22 (e : Evidence) :
    review check_cec95c5852a0_22 e = .met ↔ fulfilled check_cec95c5852a0_22 e :=
  met_iff check_cec95c5852a0_22 e
example : tests check_cec95c5852a0_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二十七条（节选）　市、县（区）人民政府水行政主管部门和其他有关部门应当按照各自职责，对供水、用水单位用水情况进行监督检查，
遵照依据核对
-/
def check_106482520aac_27 : Rule := ⟨"市、县（区）人民政府水行政主管部门和其他有关部门", .source, "按照", "各自职责", "对供水、用水单位用水情况进行监督检查"⟩
theorem rule_106482520aac_27 (e : Evidence) :
    review check_106482520aac_27 e = .met ↔ fulfilled check_106482520aac_27 e :=
  met_iff check_106482520aac_27 e
example : tests check_106482520aac_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
