import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十七条（节选）　市人大常委会根据立法工作需要，按照专业门类健全、知识结构合理、人员规模适度的原则，
多项原则分项复核
-/
def check_79d7e9ae22cb_77 : Rule :=
  ⟨"市人大常委会根据立法工作需要，", "按照", "专业门类健全", "知识结构合理", ["人员规模适度"]⟩
theorem rule_79d7e9ae22cb_77 (e : Evidence) :
    review check_79d7e9ae22cb_77 e = .met ↔ confirmed check_79d7e9ae22cb_77 e :=
  met_iff check_79d7e9ae22cb_77 e
example : tests check_79d7e9ae22cb_77 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第三条（节选）　名城保护遵循整体规划、保护优先、科学管理、合理利用、协调发展的原则。
多项原则分项复核
-/
def check_0fee583408cd_3 : Rule :=
  ⟨"名城保护", "遵循", "整体规划", "保护优先", ["科学管理", "合理利用", "协调发展"]⟩
theorem rule_0fee583408cd_3 (e : Evidence) :
    review check_0fee583408cd_3 e = .met ↔ confirmed check_0fee583408cd_3 e :=
  met_iff check_0fee583408cd_3 e
example : tests check_0fee583408cd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第四条（节选）　红色资源保护利用坚持中国共产党的领导，坚持尊重史实、科学认定、严格保护、传承优先、有效利用的原则，
多项原则分项复核
-/
def check_aa0101900a5b_4 : Rule :=
  ⟨"红色资源保护利用坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["严格保护", "传承优先", "有效利用"]⟩
theorem rule_aa0101900a5b_4 (e : Evidence) :
    review check_aa0101900a5b_4 e = .met ↔ confirmed check_aa0101900a5b_4 e :=
  met_iff check_aa0101900a5b_4 e
example : tests check_aa0101900a5b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
