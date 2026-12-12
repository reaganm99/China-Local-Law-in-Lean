import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第二十四条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_6ff530eceab7_24 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_6ff530eceab7_24 (e : Evidence) :
    review check_6ff530eceab7_24 e = .refer ↔ directs check_6ff530eceab7_24 e :=
  refer_iff check_6ff530eceab7_24 e
example : tests check_6ff530eceab7_24 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第二条（节选）　地震灾害的防御、减轻和洪水引发的地质灾害的防治，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_90613f378254_2 : Rule := ⟨"地震灾害的防御、减轻和洪水引发的地质灾害的防治，", "法律、法规", "另有规定", .alternative⟩
theorem rule_90613f378254_2 (e : Evidence) :
    review check_90613f378254_2 e = .refer ↔ directs check_90613f378254_2 e :=
  refer_iff check_90613f378254_2 e
example : tests check_90613f378254_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第四十条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_b49acdd4bc7e_40 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_b49acdd4bc7e_40 (e : Evidence) :
    review check_b49acdd4bc7e_40 e = .refer ↔ directs check_b49acdd4bc7e_40 e :=
  refer_iff check_b49acdd4bc7e_40 e
example : tests check_b49acdd4bc7e_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第五十五条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_acc75c4018f7_55 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_acc75c4018f7_55 (e : Evidence) :
    review check_acc75c4018f7_55 e = .refer ↔ directs check_acc75c4018f7_55 e :=
  refer_iff check_acc75c4018f7_55 e
example : tests check_acc75c4018f7_55 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第四十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_f0e6ee2ddbb1_49 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_f0e6ee2ddbb1_49 (e : Evidence) :
    review check_f0e6ee2ddbb1_49 e = .refer ↔ directs check_f0e6ee2ddbb1_49 e :=
  refer_iff check_f0e6ee2ddbb1_49 e
example : tests check_f0e6ee2ddbb1_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第五十四条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_1d37096abfea_54 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_1d37096abfea_54 (e : Evidence) :
    review check_1d37096abfea_54 e = .refer ↔ directs check_1d37096abfea_54 e :=
  refer_iff check_1d37096abfea_54 e
example : tests check_1d37096abfea_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已对法律责任有规定的，从其规定。
责任转致核对
-/
def check_872408d1a3ee_34 : Rule := ⟨"违反本条例规定的行为，", "法律、法规已对法律责任", "有规定", .liability⟩
theorem rule_872408d1a3ee_34 (e : Evidence) :
    review check_872408d1a3ee_34 e = .refer ↔ directs check_872408d1a3ee_34 e :=
  refer_iff check_872408d1a3ee_34 e
example : tests check_872408d1a3ee_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第三十八条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_80f7b6d93112_38 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_80f7b6d93112_38 (e : Evidence) :
    review check_80f7b6d93112_38 e = .refer ↔ directs check_80f7b6d93112_38 e :=
  refer_iff check_80f7b6d93112_38 e
example : tests check_80f7b6d93112_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十九条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_bb8826a2bb84_49 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_bb8826a2bb84_49 (e : Evidence) :
    review check_bb8826a2bb84_49 e = .refer ↔ directs check_bb8826a2bb84_49 e :=
  refer_iff check_bb8826a2bb84_49 e
example : tests check_bb8826a2bb84_49 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已对法律责任作出规定的，从其规定。
责任转致核对
-/
def check_edde271e7cee_28 : Rule := ⟨"违反本条例规定的行为，", "法律、法规已对法律责任", "作出规定", .liability⟩
theorem rule_edde271e7cee_28 (e : Evidence) :
    review check_edde271e7cee_28 e = .refer ↔ directs check_edde271e7cee_28 e :=
  refer_iff check_edde271e7cee_28 e
example : tests check_edde271e7cee_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
