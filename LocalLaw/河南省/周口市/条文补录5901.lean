import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第三条（节选）　城市绿化应当坚持以人为本、生态优先、科学规划、因地制宜、政府主导、共建共享的原则。
多项原则分项复核
-/
def check_c638dae2c9b7_3 : Rule :=
  ⟨"城市绿化应当", "坚持", "以人为本", "生态优先", ["科学规划", "因地制宜", "政府主导", "共建共享"]⟩
theorem rule_c638dae2c9b7_3 (e : Evidence) :
    review check_c638dae2c9b7_3 e = .met ↔ confirmed check_c638dae2c9b7_3 e :=
  met_iff check_c638dae2c9b7_3 e
example : tests check_c638dae2c9b7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第三条（节选）　水资源管理应当坚持统筹兼顾、全面规划、节水优先、综合利用、系统治理原则，
多项原则分项复核
-/
def check_15da487a9699_3 : Rule :=
  ⟨"水资源管理应当", "坚持", "统筹兼顾", "全面规划", ["节水优先", "综合利用", "系统治理"]⟩
theorem rule_15da487a9699_3 (e : Evidence) :
    review check_15da487a9699_3 e = .met ↔ confirmed check_15da487a9699_3 e :=
  met_iff check_15da487a9699_3 e
example : tests check_15da487a9699_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第四条（节选）　电梯安全管理工作应当坚持安全第一、预防为主、多元共治、便民高效的原则，
多项原则分项复核
-/
def check_088736a29cc9_4 : Rule :=
  ⟨"电梯安全管理工作应当", "坚持", "安全第一", "预防为主", ["多元共治", "便民高效"]⟩
theorem rule_088736a29cc9_4 (e : Evidence) :
    review check_088736a29cc9_4 e = .met ↔ confirmed check_088736a29cc9_4 e :=
  met_iff check_088736a29cc9_4 e
example : tests check_088736a29cc9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十七条（节选）　乡镇人民政府按照责权一致、责能一致原则，
并列原则分项复核
-/
def check_04415d1bb956_27 : Rule :=
  ⟨"乡镇人民政府", "按照", "责权一致", "责能一致", []⟩
theorem rule_04415d1bb956_27 (e : Evidence) :
    review check_04415d1bb956_27 e = .met ↔ confirmed check_04415d1bb956_27 e :=
  met_iff check_04415d1bb956_27 e
example : tests check_04415d1bb956_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四条（节选）　农高区的发展促进，应当全面贯彻新发展理念，坚持党委领导、政府统筹、创新驱动、产业集聚、融合发展、突出特色的原则，
多项原则分项复核
-/
def check_35dabc10bc83_4 : Rule :=
  ⟨"农高区的发展促进，应当全面贯彻新发展理念，", "坚持", "党委领导", "政府统筹", ["创新驱动", "产业集聚", "融合发展", "突出特色"]⟩
theorem rule_35dabc10bc83_4 (e : Evidence) :
    review check_35dabc10bc83_4 e = .met ↔ confirmed check_35dabc10bc83_4 e :=
  met_iff check_35dabc10bc83_4 e
example : tests check_35dabc10bc83_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
