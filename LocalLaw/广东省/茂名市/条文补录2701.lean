import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第二十四条（节选）　运输已屠宰牲畜应当采取遮闭、包扎等措施，防止沿途裸露、遗洒、滴漏。
明示途径核对
-/
def check_7b314c82ae9d_24 : Rule := ⟨"运输已屠宰牲畜", .means, "采取", "遮闭、包扎等措施", "防止沿途裸露、遗洒、滴漏"⟩
theorem rule_7b314c82ae9d_24 (e : Evidence) :
    review check_7b314c82ae9d_24 e = .met ↔ fulfilled check_7b314c82ae9d_24 e :=
  met_iff check_7b314c82ae9d_24 e
example : tests check_7b314c82ae9d_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第二十五条（节选）　周边新建建筑应当与原有建筑风格相协调。
协调关系核对
-/
def check_666a5303770d_25 : Rule := ⟨"周边新建建筑", .relation, "与", "原有建筑风格", "相协调"⟩
theorem rule_666a5303770d_25 (e : Evidence) :
    review check_666a5303770d_25 e = .met ↔ fulfilled check_666a5303770d_25 e :=
  met_iff check_666a5303770d_25 e
example : tests check_666a5303770d_25 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十五条（节选）　畜禽养殖污染防治规划应当与畜牧业发展规划相衔接，
衔接关系核对
-/
def check_4f70fd66c3ac_15 : Rule := ⟨"畜禽养殖污染防治规划", .relation, "与", "畜牧业发展规划", "相衔接"⟩
theorem rule_4f70fd66c3ac_15 (e : Evidence) :
    review check_4f70fd66c3ac_15 e = .met ↔ fulfilled check_4f70fd66c3ac_15 e :=
  met_iff check_4f70fd66c3ac_15 e
example : tests check_4f70fd66c3ac_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第二十四条（节选）　生态环境、水行政主管部门应当采取措施加强对生态公园水资源的保护，
明示途径核对
-/
def check_1bec510dfbeb_24 : Rule := ⟨"生态环境、水行政主管部门", .means, "采取", "措施", "加强对生态公园水资源的保护"⟩
theorem rule_1bec510dfbeb_24 (e : Evidence) :
    review check_1bec510dfbeb_24 e = .met ↔ fulfilled check_1bec510dfbeb_24 e :=
  met_iff check_1bec510dfbeb_24 e
example : tests check_1bec510dfbeb_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
