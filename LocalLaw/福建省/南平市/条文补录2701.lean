import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第八条（节选）　停车场的规划建设应当与城市公共交通设置相衔接。
衔接关系核对
-/
def check_c885bab9d078_8 : Rule := ⟨"停车场的规划建设", .relation, "与", "城市公共交通设置", "相衔接"⟩
theorem rule_c885bab9d078_8 (e : Evidence) :
    review check_c885bab9d078_8 e = .met ↔ fulfilled check_c885bab9d078_8 e :=
  met_iff check_c885bab9d078_8 e
example : tests check_c885bab9d078_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第十一条（节选）　城市绿地养护责任人应当按照国家、省绿地养护技术规范，对城市绿地进行养护。
遵照依据核对
-/
def check_fb5617368fec_11 : Rule := ⟨"城市绿地养护责任人", .source, "按照", "国家、省绿地养护技术规范", "对城市绿地进行养护"⟩
theorem rule_fb5617368fec_11 (e : Evidence) :
    review check_fb5617368fec_11 e = .met ↔ fulfilled check_fb5617368fec_11 e :=
  met_iff check_fb5617368fec_11 e
example : tests check_fb5617368fec_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十四条（节选）　历史建筑的利用应当与其历史价值、内部结构相适应，
适应关系核对
-/
def check_9db674fea313_34 : Rule := ⟨"历史建筑的利用", .relation, "与", "其历史价值、内部结构", "相适应"⟩
theorem rule_9db674fea313_34 (e : Evidence) :
    review check_9db674fea313_34 e = .met ↔ fulfilled check_9db674fea313_34 e :=
  met_iff check_9db674fea313_34 e
example : tests check_9db674fea313_34 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第四条（节选）　市属各类开发区、工业园区等管理机构应当按照市人民政府的要求，参照县（市、区）人民政府的责任分工，
遵照依据核对
-/
def check_fe51e9f285c0_4 : Rule := ⟨"市属各类开发区、工业园区等管理机构", .source, "按照", "市人民政府的要求", "参照县（市、区）人民政府的责任分工"⟩
theorem rule_fe51e9f285c0_4 (e : Evidence) :
    review check_fe51e9f285c0_4 e = .met ↔ fulfilled check_fe51e9f285c0_4 e :=
  met_iff check_fe51e9f285c0_4 e
example : tests check_fe51e9f285c0_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第十五条（节选）　市人民政府应当结合实际，制定革命旧址认护的具体办法。
结合情形核对
-/
def check_d39b0398f916_15 : Rule := ⟨"市人民政府", .circumstance, "结合", "实际", "制定革命旧址认护的具体办法"⟩
theorem rule_d39b0398f916_15 (e : Evidence) :
    review check_d39b0398f916_15 e = .met ↔ fulfilled check_d39b0398f916_15 e :=
  met_iff check_d39b0398f916_15 e
example : tests check_d39b0398f916_15 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第八条（节选）　饮用水水源选址应当与水功能区划、水环境功能区划相衔接，
衔接关系核对
-/
def check_a11bec652210_8 : Rule := ⟨"饮用水水源选址", .relation, "与", "水功能区划、水环境功能区划", "相衔接"⟩
theorem rule_a11bec652210_8 (e : Evidence) :
    review check_a11bec652210_8 e = .met ↔ fulfilled check_a11bec652210_8 e :=
  met_iff check_a11bec652210_8 e
example : tests check_a11bec652210_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
