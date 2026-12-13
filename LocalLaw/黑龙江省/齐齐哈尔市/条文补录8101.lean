import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十五条（节选）　主任会议、市人民政府、专门委员会或者常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案。
向字限定与同案行为核对
-/
def check_1d64eb3027bf_15 : Rule :=
  ⟨"主任会议、市人民政府、专门委员会或者常务委员会组成人员五人以上联名，", true, .toward, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_1d64eb3027bf_15 (e : Evidence) :
    review check_1d64eb3027bf_15 e = .matched ↔ confirmed check_1d64eb3027bf_15 e :=
  matched_iff check_1d64eb3027bf_15 e
example : tests check_1d64eb3027bf_15 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第十五条（节选）　梅里斯达斡尔族区人民法院和人民检察院保障各民族公民都有使用本民族语言文字进行诉讼的权利，对于需要翻译的诉讼参与人应当为他们提供翻译。
为字限定与同案行为核对
-/
def check_9ebc8a4e6165_15 : Rule :=
  ⟨"梅里斯达斡尔族区人民法院和人民检察院保障各民族公民都有使用本民族语言文字进行诉讼的权利，对于需要翻译的诉讼参与人", false, .forParty, "他们", "提供", "翻译"⟩
theorem rule_9ebc8a4e6165_15 (e : Evidence) :
    review check_9ebc8a4e6165_15 e = .matched ↔ confirmed check_9ebc8a4e6165_15 e :=
  matched_iff check_9ebc8a4e6165_15 e
example : tests check_9ebc8a4e6165_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十六条（节选）　死亡者家属或者单位合法权益受到殡仪服务机构或者工作人员侵害时，可以向当地民政部门投诉，
向字限定与同案行为核对
-/
def check_4c6156388635_16 : Rule :=
  ⟨"死亡者家属或者单位合法权益受到殡仪服务机构或者工作人员侵害时，", true, .toward, "当地民政部门", "投诉", ""⟩
theorem rule_4c6156388635_16 (e : Evidence) :
    review check_4c6156388635_16 e = .matched ↔ confirmed check_4c6156388635_16 e :=
  matched_iff check_4c6156388635_16 e
example : tests check_4c6156388635_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
