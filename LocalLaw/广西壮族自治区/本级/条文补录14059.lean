import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第四条（节选）　调解、处理土地山林水利权属纠纷实行属地管理、分级负责、先行调解、有利于生产生活、有利于经营管理、有利于社会和谐稳定的原则。
多项原则分项复核
-/
def check_edea94233596_4 : Rule :=
  ⟨"调解、处理土地山林水利权属纠纷", "实行", "属地管理", "分级负责", ["先行调解", "有利于生产生活", "有利于经营管理", "有利于社会和谐稳定"]⟩
theorem rule_edea94233596_4 (e : Evidence) :
    review check_edea94233596_4 e = .met ↔ confirmed check_edea94233596_4 e :=
  met_iff check_edea94233596_4 e
example : tests check_edea94233596_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十三条（节选）　自治区按照统筹规划、分级负责、统一调配、资源共享的原则，
多项原则分项复核
-/
def check_1f21668d2bba_23 : Rule :=
  ⟨"自治区", "按照", "统筹规划", "分级负责", ["统一调配", "资源共享"]⟩
theorem rule_1f21668d2bba_23 (e : Evidence) :
    review check_1f21668d2bba_23 e = .met ↔ confirmed check_1f21668d2bba_23 e :=
  met_iff check_1f21668d2bba_23 e
example : tests check_1f21668d2bba_23 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十一条（节选）　国家或者相关行业未制定节能标准的，自治区标准化主管部门或者住房和城乡建设主管部门按照技术先进、经济合理的原则，
并列原则分项复核
-/
def check_42a2ead5104d_11 : Rule :=
  ⟨"国家或者相关行业未制定节能标准的，自治区标准化主管部门或者住房和城乡建设主管部门", "按照", "技术先进", "经济合理", []⟩
theorem rule_42a2ead5104d_11 (e : Evidence) :
    review check_42a2ead5104d_11 e = .met ↔ confirmed check_42a2ead5104d_11 e :=
  met_iff check_42a2ead5104d_11 e
example : tests check_42a2ead5104d_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当鼓励和引导居住在深山、石山、高寒、荒漠化、地方病多发、地质灾害频发等生存环境差、不具备基本发展条件，以及生态环境脆弱、限制或者禁止开发地区的贫困户，按照科学规划、群众自愿、积极稳妥的原则，
多项原则分项复核
-/
def check_cc06983fe49c_24 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当鼓励和引导居住在深山、石山、高寒、荒漠化、地方病多发、地质灾害频发等生存环境差、不具备基本发展条件，以及生态环境脆弱、限制或者禁止开发地区的贫困户，", "按照", "科学规划", "群众自愿", ["积极稳妥"]⟩
theorem rule_cc06983fe49c_24 (e : Evidence) :
    review check_cc06983fe49c_24 e = .met ↔ confirmed check_cc06983fe49c_24 e :=
  met_iff check_cc06983fe49c_24 e
example : tests check_cc06983fe49c_24 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三条（节选）　艾滋病防治工作坚持依法防治、科学防治、预防为主、防治结合的原则，
多项原则分项复核
-/
def check_6bd0c9510954_3 : Rule :=
  ⟨"艾滋病防治工作", "坚持", "依法防治", "科学防治", ["预防为主", "防治结合"]⟩
theorem rule_6bd0c9510954_3 (e : Evidence) :
    review check_6bd0c9510954_3 e = .met ↔ confirmed check_6bd0c9510954_3 e :=
  met_iff check_6bd0c9510954_3 e
example : tests check_6bd0c9510954_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
