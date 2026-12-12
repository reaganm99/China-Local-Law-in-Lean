import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第三条（节选）　中小学校、幼儿园规划建设，应当贯彻教育优先发展理念，坚持政府主导、科学规划、统筹建设、依法管理原则，
多项原则分项复核
-/
def check_1854fdbb75aa_3 : Rule :=
  ⟨"中小学校、幼儿园规划建设，应当贯彻教育优先发展理念，", "坚持", "政府主导", "科学规划", ["统筹建设", "依法管理"]⟩
theorem rule_1854fdbb75aa_3 (e : Evidence) :
    review check_1854fdbb75aa_3 e = .met ↔ confirmed check_1854fdbb75aa_3 e :=
  met_iff check_1854fdbb75aa_3 e
example : tests check_1854fdbb75aa_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第三条（节选）　南海泉域水资源保护坚持科学规划、绿色发展、系统治理、保障安全的原则。
多项原则分项复核
-/
def check_fb2c2dd231f7_3 : Rule :=
  ⟨"南海泉域水资源保护", "坚持", "科学规划", "绿色发展", ["系统治理", "保障安全"]⟩
theorem rule_fb2c2dd231f7_3 (e : Evidence) :
    review check_fb2c2dd231f7_3 e = .met ↔ confirmed check_fb2c2dd231f7_3 e :=
  met_iff check_fb2c2dd231f7_3 e
example : tests check_fb2c2dd231f7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第三条（节选）　小型生产经营场所消防安全管理工作坚持人民至上、生命至上，贯彻预防为主、防消结合的方针，按照政府统一领导、属地管理、部门监管、单位负责、综合治理的原则，
多项原则分项复核
-/
def check_ed58b16a7439_3 : Rule :=
  ⟨"小型生产经营场所消防安全管理工作坚持人民至上、生命至上，贯彻预防为主、防消结合的方针，", "按照", "政府统一领导", "属地管理", ["部门监管", "单位负责", "综合治理"]⟩
theorem rule_ed58b16a7439_3 (e : Evidence) :
    review check_ed58b16a7439_3 e = .met ↔ confirmed check_ed58b16a7439_3 e :=
  met_iff check_ed58b16a7439_3 e
example : tests check_ed58b16a7439_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第四条（节选）　餐厨垃圾管理坚持减量化、资源化、无害化的原则，
多项原则分项复核
-/
def check_e2ec6d5a174b_4 : Rule :=
  ⟨"餐厨垃圾管理", "坚持", "减量化", "资源化", ["无害化"]⟩
theorem rule_e2ec6d5a174b_4 (e : Evidence) :
    review check_e2ec6d5a174b_4 e = .met ↔ confirmed check_e2ec6d5a174b_4 e :=
  met_iff check_e2ec6d5a174b_4 e
example : tests check_e2ec6d5a174b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
