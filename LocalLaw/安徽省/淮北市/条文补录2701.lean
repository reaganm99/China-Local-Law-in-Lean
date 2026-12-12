import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第四条（节选）　市、县（区）人民政府和有关部门应当按照长三角区域一体化发展规划要求，围绕淮海经济区协同发展主题，
遵照依据核对
-/
def check_10063d1d9c6d_4 : Rule := ⟨"市、县（区）人民政府和有关部门", .source, "按照", "长三角区域一体化发展规划要求", "围绕淮海经济区协同发展主题"⟩
theorem rule_10063d1d9c6d_4 (e : Evidence) :
    review check_10063d1d9c6d_4 e = .met ↔ fulfilled check_10063d1d9c6d_4 e :=
  met_iff check_10063d1d9c6d_4 e
example : tests check_10063d1d9c6d_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第二十六条（节选）　新建、改建、扩建城市道路工程应当根据功能需求同步规划建设地下综合管廊，
遵照依据核对
-/
def check_8f1c9dab5d9a_26 : Rule := ⟨"新建、改建、扩建城市道路工程", .source, "根据", "功能需求同步规划", "建设地下综合管廊"⟩
theorem rule_8f1c9dab5d9a_26 (e : Evidence) :
    review check_8f1c9dab5d9a_26 e = .met ↔ fulfilled check_8f1c9dab5d9a_26 e :=
  met_iff check_8f1c9dab5d9a_26 e
example : tests check_8f1c9dab5d9a_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十九条（节选）　市、县（区）人民政府及其有关部门、淮海战役红色资源相关管理单位应当按照淮海战役红色资源保护的实际需要，加强专业人员培养和队伍建设，
遵照依据核对
-/
def check_d47625cdd606_39 : Rule := ⟨"市、县（区）人民政府及其有关部门、淮海战役红色资源相关管理单位", .source, "按照", "淮海战役红色资源保护的实际需要", "加强专业人员培养和队伍建设"⟩
theorem rule_d47625cdd606_39 (e : Evidence) :
    review check_d47625cdd606_39 e = .met ↔ fulfilled check_d47625cdd606_39 e :=
  met_iff check_d47625cdd606_39 e
example : tests check_d47625cdd606_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第十七条（节选）　管理、使用单位应当按照规划用途使用非机动车公共停车场所及设施。
遵照依据核对
-/
def check_b6fb4ffae0f5_17 : Rule := ⟨"管理、使用单位", .source, "按照", "规划用途", "使用非机动车公共停车场所及设施"⟩
theorem rule_b6fb4ffae0f5_17 (e : Evidence) :
    review check_b6fb4ffae0f5_17 e = .met ↔ fulfilled check_b6fb4ffae0f5_17 e :=
  met_iff check_b6fb4ffae0f5_17 e
example : tests check_b6fb4ffae0f5_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
