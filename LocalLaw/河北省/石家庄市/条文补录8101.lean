import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第二十三条（节选）　市发展和改革、商务等部门应当与海关健全合作机制，
与字限定与同案行为核对
-/
def check_cc0a9c3d7703_23 : Rule :=
  ⟨"市发展和改革、商务等部门", false, .withParty, "海关健全", "合作", "机制"⟩
theorem rule_cc0a9c3d7703_23 (e : Evidence) :
    review check_cc0a9c3d7703_23 e = .matched ↔ confirmed check_cc0a9c3d7703_23 e :=
  matched_iff check_cc0a9c3d7703_23 e
example : tests check_cc0a9c3d7703_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十三条（节选）　自然资源和规划、住房和城乡建设等部门应当与税务部门加强协作，
与字限定与同案行为核对
-/
def check_cc0a9c3d7703_33 : Rule :=
  ⟨"自然资源和规划、住房和城乡建设等部门", false, .withParty, "税务部门", "加强", "协作"⟩
theorem rule_cc0a9c3d7703_33 (e : Evidence) :
    review check_cc0a9c3d7703_33 e = .matched ↔ confirmed check_cc0a9c3d7703_33 e :=
  matched_iff check_cc0a9c3d7703_33 e
example : tests check_cc0a9c3d7703_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第五十九条（节选）　有关部门应当对不守诚信的单位依法进行查处并公布。
对字限定与同案行为核对
-/
def check_c9f8eb2faa87_59 : Rule :=
  ⟨"有关部门", false, .regarding, "不守诚信的单位", "依法进行", "查处并公布"⟩
theorem rule_c9f8eb2faa87_59 (e : Evidence) :
    review check_c9f8eb2faa87_59 e = .matched ↔ confirmed check_c9f8eb2faa87_59 e :=
  matched_iff check_c9f8eb2faa87_59 e
example : tests check_c9f8eb2faa87_59 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第十八条（节选）　再生水供水企业应当与用户签订供水合同，
与字限定与同案行为核对
-/
def check_c434f227a4e4_18 : Rule :=
  ⟨"再生水供水企业", false, .withParty, "用户", "签订", "供水合同"⟩
theorem rule_c434f227a4e4_18 (e : Evidence) :
    review check_c434f227a4e4_18 e = .matched ↔ confirmed check_c434f227a4e4_18 e :=
  matched_iff check_c434f227a4e4_18 e
example : tests check_c434f227a4e4_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第三十三条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_675c1008128c_33 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_675c1008128c_33 (e : Evidence) :
    review check_675c1008128c_33 e = .matched ↔ confirmed check_675c1008128c_33 e :=
  matched_iff check_675c1008128c_33 e
example : tests check_675c1008128c_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
