import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六十九条（节选）　市人民代表大会有关专门委员会或者常务委员会有关工作机构，办理或者处理人民群众提出的申诉和意见，应当在三个月内作出答复。
在字限定与同案行为核对
-/
def check_d204bd00ac2f_69 : Rule :=
  ⟨"市人民代表大会有关专门委员会或者常务委员会有关工作机构，办理或者处理人民群众提出的申诉和意见，", false, .setting, "三个月内", "作出", "答复"⟩
theorem rule_d204bd00ac2f_69 (e : Evidence) :
    review check_d204bd00ac2f_69 e = .matched ↔ confirmed check_d204bd00ac2f_69 e :=
  matched_iff check_d204bd00ac2f_69 e
example : tests check_d204bd00ac2f_69 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十一条（节选）　市人民政府、市中级人民法院和市人民检察院，可以向市人民代表大会常务委员会提出对本条例第七十条所列国家机关工作人员的撤职案。
向字限定与同案行为核对
-/
def check_d204bd00ac2f_71 : Rule :=
  ⟨"市人民政府、市中级人民法院和市人民检察院，", true, .toward, "市人民代表大会常务委员会", "提出", "对本条例第七十条所列国家机关工作人员的撤职案"⟩
theorem rule_d204bd00ac2f_71 (e : Evidence) :
    review check_d204bd00ac2f_71 e = .matched ↔ confirmed check_d204bd00ac2f_71 e :=
  matched_iff check_d204bd00ac2f_71 e
example : tests check_d204bd00ac2f_71 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第九条（节选）　自建房人应当在自建房屋项目开工前确定设计图，
在字限定与同案行为核对
-/
def check_ffef50bce652_9 : Rule :=
  ⟨"自建房人", false, .setting, "自建房屋项目开工前", "确定", "设计图"⟩
theorem rule_ffef50bce652_9 (e : Evidence) :
    review check_ffef50bce652_9 e = .matched ↔ confirmed check_ffef50bce652_9 e :=
  matched_iff check_ffef50bce652_9 e
example : tests check_ffef50bce652_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十二条（节选）　修编控制性详细规划的，应当对修编的必要性进行论证，
对字限定与同案行为核对
-/
def check_f61218c63b89_62 : Rule :=
  ⟨"修编控制性详细规划的，", false, .regarding, "修编的必要性", "进行", "论证"⟩
theorem rule_f61218c63b89_62 (e : Evidence) :
    review check_f61218c63b89_62 e = .matched ↔ confirmed check_f61218c63b89_62 e :=
  matched_iff check_f61218c63b89_62 e
example : tests check_f61218c63b89_62 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第二十三条（节选）　商务、文化和旅游、城市管理等部门，应当将文明服务纳入行业服务标准，
将字限定与同案行为核对
-/
def check_bfb042dda410_23 : Rule :=
  ⟨"商务、文化和旅游、城市管理等部门，", false, .object, "文明服务", "纳入", "行业服务标准"⟩
theorem rule_bfb042dda410_23 (e : Evidence) :
    review check_bfb042dda410_23 e = .matched ↔ confirmed check_bfb042dda410_23 e :=
  matched_iff check_bfb042dda410_23 e
example : tests check_bfb042dda410_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第十三条（节选）　档案馆应当与有关单位建立合作共享机制，
与字限定与同案行为核对
-/
def check_ce4ce292a7cb_13 : Rule :=
  ⟨"档案馆", false, .withParty, "有关单位", "建立", "合作共享机制"⟩
theorem rule_ce4ce292a7cb_13 (e : Evidence) :
    review check_ce4ce292a7cb_13 e = .matched ↔ confirmed check_ce4ce292a7cb_13 e :=
  matched_iff check_ce4ce292a7cb_13 e
example : tests check_ce4ce292a7cb_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第十七条（节选）　生态环境主管部门和有关监督管理部门，应当对管辖范围内饮用水水源保护进行监督检查，
对字限定与同案行为核对
-/
def check_c27d2bfe9133_17 : Rule :=
  ⟨"生态环境主管部门和有关监督管理部门，", false, .regarding, "管辖范围内饮用水水源保护", "进行", "监督检查"⟩
theorem rule_c27d2bfe9133_17 (e : Evidence) :
    review check_c27d2bfe9133_17 e = .matched ↔ confirmed check_c27d2bfe9133_17 e :=
  matched_iff check_c27d2bfe9133_17 e
example : tests check_c27d2bfe9133_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
