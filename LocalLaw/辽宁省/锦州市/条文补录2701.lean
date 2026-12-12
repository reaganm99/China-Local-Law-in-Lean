import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第十九条（节选）　起草人应当根据年度立法项目进度安排，
遵照依据核对
-/
def check_66e50e816a9c_19 : Rule := ⟨"起草人", .source, "根据", "年度立法项目进度", "安排"⟩
theorem rule_66e50e816a9c_19 (e : Evidence) :
    review check_66e50e816a9c_19 e = .met ↔ fulfilled check_66e50e816a9c_19 e :=
  met_iff check_66e50e816a9c_19 e
example : tests check_66e50e816a9c_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第四十八条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构、办事机构，应当根据法规草案的内容，将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
遵照依据核对
-/
def check_66e50e816a9c_48 : Rule := ⟨"法制委员会、有关的专门委员会和常务委员会工作机构、办事机构，", .source, "根据", "法规草案的内容", "将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见"⟩
theorem rule_66e50e816a9c_48 (e : Evidence) :
    review check_66e50e816a9c_48 e = .met ↔ fulfilled check_66e50e816a9c_48 e :=
  met_iff check_66e50e816a9c_48 e
example : tests check_66e50e816a9c_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第十三条（节选）　市、沿海县级人民政府应当按照法律、法规和国家、本省的有关规定，规范用海、用地管理。
遵照依据核对
-/
def check_305e53522c2a_13 : Rule := ⟨"市、沿海县级人民政府", .source, "按照", "法律、法规和国家、本省的有关规定", "规范用海、用地管理"⟩
theorem rule_305e53522c2a_13 (e : Evidence) :
    review check_305e53522c2a_13 e = .met ↔ fulfilled check_305e53522c2a_13 e :=
  met_iff check_305e53522c2a_13 e
example : tests check_305e53522c2a_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
