import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第三条（节选）　乡村环境卫生管理工作应当与建设贯彻新发展理念示范区相协调，
协调关系核对
-/
def check_a2992bc77491_3 : Rule := ⟨"乡村环境卫生管理工作", .relation, "与", "建设贯彻新发展理念示范区", "相协调"⟩
theorem rule_a2992bc77491_3 (e : Evidence) :
    review check_a2992bc77491_3 e = .met ↔ fulfilled check_a2992bc77491_3 e :=
  met_iff check_a2992bc77491_3 e
example : tests check_a2992bc77491_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第六条（节选）　县级以上人民政府应当按照国家对公共体育设施用地定额指标的规定，将公共体育设施建设纳入国土空间总体规划，
遵照依据核对
-/
def check_00e1b4ab477f_6 : Rule := ⟨"县级以上人民政府", .source, "按照", "国家对公共体育设施用地定额指标的规定", "将公共体育设施建设纳入国土空间总体规划"⟩
theorem rule_00e1b4ab477f_6 (e : Evidence) :
    review check_00e1b4ab477f_6 e = .met ↔ fulfilled check_00e1b4ab477f_6 e :=
  met_iff check_00e1b4ab477f_6 e
example : tests check_00e1b4ab477f_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第九条（节选）　新建、改建、扩建居民住宅区，应当按照国家和省的有关规定，规划和建设相应的体育设施。
遵照依据核对
-/
def check_00e1b4ab477f_9 : Rule := ⟨"新建、改建、扩建居民住宅区，", .source, "按照", "国家和省的有关规定", "规划和建设相应的体育设施"⟩
theorem rule_00e1b4ab477f_9 (e : Evidence) :
    review check_00e1b4ab477f_9 e = .met ↔ fulfilled check_00e1b4ab477f_9 e :=
  met_iff check_00e1b4ab477f_9 e
example : tests check_00e1b4ab477f_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第四条（节选）　文明行为促进工作应当与建设贯彻新发展理念示范区相符合，
符合关系核对
-/
def check_4000e221409e_4 : Rule := ⟨"文明行为促进工作", .relation, "与", "建设贯彻新发展理念示范区", "相符合"⟩
theorem rule_4000e221409e_4 (e : Evidence) :
    review check_4000e221409e_4 e = .met ↔ fulfilled check_4000e221409e_4 e :=
  met_iff check_4000e221409e_4 e
example : tests check_4000e221409e_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第十条（节选）　海绵城市建设专项规划应当与国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等专项规划相衔接，
衔接关系核对
-/
def check_fa3347508eea_10 : Rule := ⟨"海绵城市建设专项规划", .relation, "与", "国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等专项规划", "相衔接"⟩
theorem rule_fa3347508eea_10 (e : Evidence) :
    review check_fa3347508eea_10 e = .met ↔ fulfilled check_fa3347508eea_10 e :=
  met_iff check_fa3347508eea_10 e
example : tests check_fa3347508eea_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第十五条（节选）　风景名胜区内的建筑物、构筑物的布局、外观结构、高度、体量、色彩等，应当与生态环境、自然景观和民族特色相协调。
协调关系核对
-/
def check_8682d7e20e7c_15 : Rule := ⟨"风景名胜区内的建筑物、构筑物的布局、外观结构、高度、体量、色彩等，", .relation, "与", "生态环境、自然景观和民族特色", "相协调"⟩
theorem rule_8682d7e20e7c_15 (e : Evidence) :
    review check_8682d7e20e7c_15 e = .met ↔ fulfilled check_8682d7e20e7c_15 e :=
  met_iff check_8682d7e20e7c_15 e
example : tests check_8682d7e20e7c_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第三十五条（节选）　饮用水水源二级保护区内已建成的农村居民住房、畜圈等建筑物、构筑物，县级人民政府应当采取有效措施防止污染饮用水水源。
明示途径核对
-/
def check_c65d18a93cf7_35 : Rule := ⟨"饮用水水源二级保护区内已建成的农村居民住房、畜圈等建筑物、构筑物，县级人民政府", .means, "采取", "有效措施", "防止污染饮用水水源"⟩
theorem rule_c65d18a93cf7_35 (e : Evidence) :
    review check_c65d18a93cf7_35 e = .met ↔ fulfilled check_c65d18a93cf7_35 e :=
  met_iff check_c65d18a93cf7_35 e
example : tests check_c65d18a93cf7_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
