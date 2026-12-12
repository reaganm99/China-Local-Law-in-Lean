import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十二条（节选）　市人民政府应当根据省人民政府下达的地下水取用水总量控制和水位控制指标，制定县（市、区）地下水取用水总量控制和水位控制指标。
遵照依据核对
-/
def check_399ec06182be_12 : Rule := ⟨"市人民政府", .source, "根据", "省人民政府下达的地下水取用水总量控制和水位控制指标", "制定县（市、区）地下水取用水总量控制和水位控制指标"⟩
theorem rule_399ec06182be_12 (e : Evidence) :
    review check_399ec06182be_12 e = .met ↔ fulfilled check_399ec06182be_12 e :=
  met_iff check_399ec06182be_12 e
example : tests check_399ec06182be_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第八条（节选）　市、县（市）排水主管部门应当根据降雨规律、暴雨内涝风险等因素，编制内涝防治专项规划，
遵照依据核对
-/
def check_7cad9ed62e72_8 : Rule := ⟨"市、县（市）排水主管部门", .source, "根据", "降雨规律、暴雨内涝风险等因素", "编制内涝防治专项规划"⟩
theorem rule_7cad9ed62e72_8 (e : Evidence) :
    review check_7cad9ed62e72_8 e = .met ↔ fulfilled check_7cad9ed62e72_8 e :=
  met_iff check_7cad9ed62e72_8 e
example : tests check_7cad9ed62e72_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第十一条（节选）　旧城区应当按照城市总体规划和排水与污水处理规划要求，有计划地实施雨水、污水分流改造。
遵照依据核对
-/
def check_7cad9ed62e72_11 : Rule := ⟨"旧城区", .source, "按照", "城市总体规划和排水与污水处理规划要求", "有计划地实施雨水、污水分流改造"⟩
theorem rule_7cad9ed62e72_11 (e : Evidence) :
    review check_7cad9ed62e72_11 e = .met ↔ fulfilled check_7cad9ed62e72_11 e :=
  met_iff check_7cad9ed62e72_11 e
example : tests check_7cad9ed62e72_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第十六条（节选）　城市高压电线下适宜绿化的空地，应当按照规范要求实施绿化。
遵照依据核对
-/
def check_a46551985046_16 : Rule := ⟨"城市高压电线下适宜绿化的空地，", .source, "按照", "规范要求", "实施绿化"⟩
theorem rule_a46551985046_16 (e : Evidence) :
    review check_a46551985046_16 e = .met ↔ fulfilled check_a46551985046_16 e :=
  met_iff check_a46551985046_16 e
example : tests check_a46551985046_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第二十条（节选）　有关单位和个人必须按照规划确定的绿地进行绿化建设，
遵照依据核对
-/
def check_a46551985046_20 : Rule := ⟨"有关单位和个人", .source, "按照", "规划", "确定的绿地进行绿化建设"⟩
theorem rule_a46551985046_20 (e : Evidence) :
    review check_a46551985046_20 e = .met ↔ fulfilled check_a46551985046_20 e :=
  met_iff check_a46551985046_20 e
example : tests check_a46551985046_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十七条（节选）　市和县（市、区）人民政府，阜阳经济技术开发区、阜合现代产业园区管理委员会应当采取措施，鼓励生产、销售企业回收废旧有害物品，
明示途径核对
-/
def check_3e9bab3be2d2_17 : Rule := ⟨"市和县（市、区）人民政府，阜阳经济技术开发区、阜合现代产业园区管理委员会", .means, "采取", "措施", "鼓励生产、销售企业回收废旧有害物品"⟩
theorem rule_3e9bab3be2d2_17 (e : Evidence) :
    review check_3e9bab3be2d2_17 e = .met ↔ fulfilled check_3e9bab3be2d2_17 e :=
  met_iff check_3e9bab3be2d2_17 e
example : tests check_3e9bab3be2d2_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第五条（节选）　市、县（市、区）人民政府及其有关部门、电梯使用单位、学校和新闻媒体等应当采取多种形式，加强电梯安全知识的宣传教育，
明示途径核对
-/
def check_c3bd49e4f748_5 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、电梯使用单位、学校和新闻媒体等", .means, "采取", "多种形式", "加强电梯安全知识的宣传教育"⟩
theorem rule_c3bd49e4f748_5 (e : Evidence) :
    review check_c3bd49e4f748_5 e = .met ↔ fulfilled check_c3bd49e4f748_5 e :=
  met_iff check_c3bd49e4f748_5 e
example : tests check_c3bd49e4f748_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
