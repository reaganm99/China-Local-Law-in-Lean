import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第三条（节选）　体育设施建设和管理应当坚持科学规划、服务公众、建管并举、保障安全的原则，
多项原则分项复核
-/
def check_00e1b4ab477f_3 : Rule :=
  ⟨"体育设施建设和管理应当", "坚持", "科学规划", "服务公众", ["建管并举", "保障安全"]⟩
theorem rule_00e1b4ab477f_3 (e : Evidence) :
    review check_00e1b4ab477f_3 e = .met ↔ confirmed check_00e1b4ab477f_3 e :=
  met_iff check_00e1b4ab477f_3 e
example : tests check_00e1b4ab477f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第三条（节选）　供热用热遵循统筹规划、政府引导、企业经营、用户自愿、保障安全、节能环保的原则。
多项原则分项复核
-/
def check_16409ff17925_3 : Rule :=
  ⟨"供热用热", "遵循", "统筹规划", "政府引导", ["企业经营", "用户自愿", "保障安全", "节能环保"]⟩
theorem rule_16409ff17925_3 (e : Evidence) :
    review check_16409ff17925_3 e = .met ↔ confirmed check_16409ff17925_3 e :=
  met_iff check_16409ff17925_3 e
example : tests check_16409ff17925_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第四条（节选）　制定和实施城乡规划，应当坚持以人民为中心，统筹实施新型城镇化战略与乡村振兴战略，体现地域文化、特色文化、民族文化，坚持生态优先、绿色发展、因地制宜、合理布局、节约用地、集约发展和先规划后建设的原则。
多项原则分项复核
-/
def check_2022ca70e534_4 : Rule :=
  ⟨"制定和实施城乡规划，应当坚持以人民为中心，统筹实施新型城镇化战略与乡村振兴战略，体现地域文化、特色文化、民族文化，", "坚持", "生态优先", "绿色发展", ["因地制宜", "合理布局", "节约用地", "集约发展和先规划后建设"]⟩
theorem rule_2022ca70e534_4 (e : Evidence) :
    review check_2022ca70e534_4 e = .met ↔ confirmed check_2022ca70e534_4 e :=
  met_iff check_2022ca70e534_4 e
example : tests check_2022ca70e534_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第二十条（节选）　织金县人民政府按照自愿、公平、合法的原则，
多项原则分项复核
-/
def check_3ce9f09745cc_20 : Rule :=
  ⟨"织金县人民政府", "按照", "自愿", "公平", ["合法"]⟩
theorem rule_3ce9f09745cc_20 (e : Evidence) :
    review check_3ce9f09745cc_20 e = .met ↔ confirmed check_3ce9f09745cc_20 e :=
  met_iff check_3ce9f09745cc_20 e
example : tests check_3ce9f09745cc_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
