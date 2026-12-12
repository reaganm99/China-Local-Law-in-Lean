import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第二十五条（节选）　监事应当按照业主大会议事规则规定的程序和方式履行监督职责。
遵照依据核对
-/
def check_d7f796a17a9e_25 : Rule := ⟨"监事", .source, "按照", "业主大会议事规则规定的程序和方式", "履行监督职责"⟩
theorem rule_d7f796a17a9e_25 (e : Evidence) :
    review check_d7f796a17a9e_25 e = .met ↔ fulfilled check_d7f796a17a9e_25 e :=
  met_iff check_d7f796a17a9e_25 e
example : tests check_d7f796a17a9e_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第十五条（节选）　农村公路在急弯、陡坡、连续下坡、视距不良、干道接口处和路侧险要的路段，应当按照国家公路工程技术标准的要求设置防护和警示设施。
遵照依据核对
-/
def check_55469f52a95f_15 : Rule := ⟨"农村公路在急弯、陡坡、连续下坡、视距不良、干道接口处和路侧险要的路段，", .source, "按照", "国家公路工程技术标准的要求", "设置防护和警示设施"⟩
theorem rule_55469f52a95f_15 (e : Evidence) :
    review check_55469f52a95f_15 e = .met ↔ fulfilled check_55469f52a95f_15 e :=
  met_iff check_55469f52a95f_15 e
example : tests check_55469f52a95f_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第四十三条（节选）　辖市（区）人民政府、镇人民政府、街道办事处应当结合物价增长、养护公路里程增加和公共财政能力增强等因素，保障农村公路日常管理、装备配备和设施维护等经费。
结合情形核对
-/
def check_55469f52a95f_43 : Rule := ⟨"辖市（区）人民政府、镇人民政府、街道办事处", .circumstance, "结合", "物价增长、养护公路里程增加和公共财政能力增强等因素", "保障农村公路日常管理、装备配备和设施维护等经费"⟩
theorem rule_55469f52a95f_43 (e : Evidence) :
    review check_55469f52a95f_43 e = .met ↔ fulfilled check_55469f52a95f_43 e :=
  met_iff check_55469f52a95f_43 e
example : tests check_55469f52a95f_43 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第十二条（节选）　城市交通、水行政、市政、绿化、消防、人防等其他专业规划应当与保护规划相协调。
协调关系核对
-/
def check_cb9e1d1b3a21_12 : Rule := ⟨"城市交通、水行政、市政、绿化、消防、人防等其他专业规划", .relation, "与", "保护规划", "相协调"⟩
theorem rule_cb9e1d1b3a21_12 (e : Evidence) :
    review check_cb9e1d1b3a21_12 e = .met ↔ fulfilled check_cb9e1d1b3a21_12 e :=
  met_iff check_cb9e1d1b3a21_12 e
example : tests check_cb9e1d1b3a21_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十二条（节选）　历史文化名城保护利用应当与其历史价值、艺术价值、科学价值、社会价值和文化价值相适应，
适应关系核对
-/
def check_cb9e1d1b3a21_32 : Rule := ⟨"历史文化名城保护利用", .relation, "与", "其历史价值、艺术价值、科学价值、社会价值和文化价值", "相适应"⟩
theorem rule_cb9e1d1b3a21_32 (e : Evidence) :
    review check_cb9e1d1b3a21_32 e = .met ↔ fulfilled check_cb9e1d1b3a21_32 e :=
  met_iff check_cb9e1d1b3a21_32 e
example : tests check_cb9e1d1b3a21_32 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第九条（节选）　受托方应当依照有关法律、法规的规定和合同约定履行污染防治要求，
遵照依据核对
-/
def check_422cbb0e73f5_9 : Rule := ⟨"受托方", .source, "依照", "有关法律、法规的规定和合同约定", "履行污染防治要求"⟩
theorem rule_422cbb0e73f5_9 (e : Evidence) :
    review check_422cbb0e73f5_9 e = .met ↔ fulfilled check_422cbb0e73f5_9 e :=
  met_iff check_422cbb0e73f5_9 e
example : tests check_422cbb0e73f5_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第十八条（节选）　市、辖市（区）人民政府应当采取措施，加强非物质文化遗产保护工作的队伍建设，
明示途径核对
-/
def check_7da007a04c20_18 : Rule := ⟨"市、辖市（区）人民政府", .means, "采取", "措施", "加强非物质文化遗产保护工作的队伍建设"⟩
theorem rule_7da007a04c20_18 (e : Evidence) :
    review check_7da007a04c20_18 e = .met ↔ fulfilled check_7da007a04c20_18 e :=
  met_iff check_7da007a04c20_18 e
example : tests check_7da007a04c20_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
