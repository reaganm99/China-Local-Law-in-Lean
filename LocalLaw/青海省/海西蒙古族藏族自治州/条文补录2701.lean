import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第十一条（节选）　立法建议应当采用书面形式，主要内容包括项目名称，
明示途径核对
-/
def check_8d757626c2e2_11 : Rule := ⟨"立法建议", .means, "采用", "书面形式", "主要内容包括项目名称"⟩
theorem rule_8d757626c2e2_11 (e : Evidence) :
    review check_8d757626c2e2_11 e = .met ↔ fulfilled check_8d757626c2e2_11 e :=
  met_iff check_8d757626c2e2_11 e
example : tests check_8d757626c2e2_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第五十二条（节选）　对自治条例、单行条例、地方性法规，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_8d757626c2e2_52 : Rule := ⟨"对自治条例、单行条例、地方性法规，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_8d757626c2e2_52 (e : Evidence) :
    review check_8d757626c2e2_52 e = .met ↔ fulfilled check_8d757626c2e2_52 e :=
  met_iff check_8d757626c2e2_52 e
example : tests check_8d757626c2e2_52 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第八条（节选）　州、市（县、行委）国民经济和社会发展规划、城市总体规划、工业园区规划以及涉及利用水资源的产业发展规划的编制，重大建设项目的布局，应当与本行政区域内水资源条件和防洪能力相适应。
适应关系核对
-/
def check_0c97cf09bbbb_8 : Rule := ⟨"州、市（县、行委）国民经济和社会发展规划、城市总体规划、工业园区规划以及涉及利用水资源的产业发展规划的编制，重大建设项目的布局，", .relation, "与", "本行政区域内水资源条件和防洪能力", "相适应"⟩
theorem rule_0c97cf09bbbb_8 (e : Evidence) :
    review check_0c97cf09bbbb_8 e = .met ↔ fulfilled check_0c97cf09bbbb_8 e :=
  met_iff check_0c97cf09bbbb_8 e
example : tests check_0c97cf09bbbb_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二十二条（节选）　州、市（县）、乡（镇）人民政府、行委应当采取措施，保护自然植被，
明示途径核对
-/
def check_0c97cf09bbbb_22 : Rule := ⟨"州、市（县）、乡（镇）人民政府、行委", .means, "采取", "措施", "保护自然植被"⟩
theorem rule_0c97cf09bbbb_22 (e : Evidence) :
    review check_0c97cf09bbbb_22 e = .met ↔ fulfilled check_0c97cf09bbbb_22 e :=
  met_iff check_0c97cf09bbbb_22 e
example : tests check_0c97cf09bbbb_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第八条（节选）　州、县（市）人民政府、大柴旦行委及有关部门应当采取多种形式，广泛宣传生态旅游相关法律法规和政策，
明示途径核对
-/
def check_4c63a627c2ee_8 : Rule := ⟨"州、县（市）人民政府、大柴旦行委及有关部门", .means, "采取", "多种形式", "广泛宣传生态旅游相关法律法规和政策"⟩
theorem rule_4c63a627c2ee_8 (e : Evidence) :
    review check_4c63a627c2ee_8 e = .met ↔ fulfilled check_4c63a627c2ee_8 e :=
  met_iff check_4c63a627c2ee_8 e
example : tests check_4c63a627c2ee_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十五条（节选）　生态旅游高质量发展规划应当与国土空间规划、生态环境保护等专项规划相衔接。
衔接关系核对
-/
def check_4c63a627c2ee_15 : Rule := ⟨"生态旅游高质量发展规划", .relation, "与", "国土空间规划、生态环境保护等专项规划", "相衔接"⟩
theorem rule_4c63a627c2ee_15 (e : Evidence) :
    review check_4c63a627c2ee_15 e = .met ↔ fulfilled check_4c63a627c2ee_15 e :=
  met_iff check_4c63a627c2ee_15 e
example : tests check_4c63a627c2ee_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第七条（节选）　新闻媒体应当通过先进事迹报道、典型案例曝光等方式开展移风易俗宣传工作，
明示途径核对
-/
def check_23e49bfa13ee_7 : Rule := ⟨"新闻媒体", .means, "通过", "先进事迹报道、典型案例曝光等方式", "开展移风易俗宣传工作"⟩
theorem rule_23e49bfa13ee_7 (e : Evidence) :
    review check_23e49bfa13ee_7 e = .met ↔ fulfilled check_23e49bfa13ee_7 e :=
  met_iff check_23e49bfa13ee_7 e
example : tests check_23e49bfa13ee_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
