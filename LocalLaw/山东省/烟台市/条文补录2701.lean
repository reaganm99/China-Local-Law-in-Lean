import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第三十九条（节选）　政府投资建设的位于学校和幼儿园出入口附近的公共停车场，应当依据学生和学龄前儿童上学放学时间，确定合理时段向接送车辆免费开放。
遵照依据核对
-/
def check_1bd7a1e7e2e0_39 : Rule := ⟨"政府投资建设的位于学校和幼儿园出入口附近的公共停车场，", .source, "依据", "学生和学龄前儿童上学放学时间", "确定合理时段向接送车辆免费开放"⟩
theorem rule_1bd7a1e7e2e0_39 (e : Evidence) :
    review check_1bd7a1e7e2e0_39 e = .met ↔ fulfilled check_1bd7a1e7e2e0_39 e :=
  met_iff check_1bd7a1e7e2e0_39 e
example : tests check_1bd7a1e7e2e0_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十五条（节选）　报刊、电台、电视台和网站等媒体，应当通过设置专栏、推介优秀读物、普及阅读知识等方式，提供全民阅读信息服务，
明示途径核对
-/
def check_0c6c2b6f14c4_45 : Rule := ⟨"报刊、电台、电视台和网站等媒体，", .means, "通过", "设置专栏、推介优秀读物、普及阅读知识等方式", "提供全民阅读信息服务"⟩
theorem rule_0c6c2b6f14c4_45 (e : Evidence) :
    review check_0c6c2b6f14c4_45 e = .met ↔ fulfilled check_0c6c2b6f14c4_45 e :=
  met_iff check_0c6c2b6f14c4_45 e
example : tests check_0c6c2b6f14c4_45 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第五十六条（节选）　市、区（市）人民政府及其有关部门应当按照各自职责和有关规定，对公办养老机构和接受财政补贴的养老服务组织的财务状况，
遵照依据核对
-/
def check_bd1639866ec0_56 : Rule := ⟨"市、区（市）人民政府及其有关部门", .source, "按照", "各自职责和有关规定", "对公办养老机构和接受财政补贴的养老服务组织的财务状况"⟩
theorem rule_bd1639866ec0_56 (e : Evidence) :
    review check_bd1639866ec0_56 e = .met ↔ fulfilled check_bd1639866ec0_56 e :=
  met_iff check_bd1639866ec0_56 e
example : tests check_bd1639866ec0_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十条（节选）　邻近山体建筑物的选址、布局、造型、风格、色调、高度，应当与山体景观、城乡风貌和生态环境相协调。
协调关系核对
-/
def check_7fc810291c8b_20 : Rule := ⟨"邻近山体建筑物的选址、布局、造型、风格、色调、高度，", .relation, "与", "山体景观、城乡风貌和生态环境", "相协调"⟩
theorem rule_7fc810291c8b_20 (e : Evidence) :
    review check_7fc810291c8b_20 e = .met ↔ fulfilled check_7fc810291c8b_20 e :=
  met_iff check_7fc810291c8b_20 e
example : tests check_7fc810291c8b_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五十条（节选）　新建、改建、扩建工程建设项目，建设、设计等相关单位应当按照有关标准和规范，配套数字基础设施相关建设内容，
遵照依据核对
-/
def check_2e22afbcfe0a_50 : Rule := ⟨"新建、改建、扩建工程建设项目，建设、设计等相关单位", .source, "按照", "有关标准和规范", "配套数字基础设施相关建设内容"⟩
theorem rule_2e22afbcfe0a_50 (e : Evidence) :
    review check_2e22afbcfe0a_50 e = .met ↔ fulfilled check_2e22afbcfe0a_50 e :=
  met_iff check_2e22afbcfe0a_50 e
example : tests check_2e22afbcfe0a_50 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第十九条（节选）　船舶修造企业应当采取安全保障措施，为在修、待修以及试航船舶、海上设施提供安全水域停泊，
明示途径核对
-/
def check_f8f28f0c95a6_19 : Rule := ⟨"船舶修造企业", .means, "采取", "安全保障措施", "为在修、待修以及试航船舶、海上设施提供安全水域停泊"⟩
theorem rule_f8f28f0c95a6_19 (e : Evidence) :
    review check_f8f28f0c95a6_19 e = .met ↔ fulfilled check_f8f28f0c95a6_19 e :=
  met_iff check_f8f28f0c95a6_19 e
example : tests check_f8f28f0c95a6_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第十二条（节选）　海洋牧场平台应当按照规定的用途使用，
遵照依据核对
-/
def check_2775d25e9fc9_12 : Rule := ⟨"海洋牧场平台", .source, "按照", "规定的用途", "使用"⟩
theorem rule_2775d25e9fc9_12 (e : Evidence) :
    review check_2775d25e9fc9_12 e = .met ↔ fulfilled check_2775d25e9fc9_12 e :=
  met_iff check_2775d25e9fc9_12 e
example : tests check_2775d25e9fc9_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
