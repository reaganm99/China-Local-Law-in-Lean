import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二条（节选）　本条例所称辅警，是指纳入核定的用人额度管理并面向社会公开招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_5a79a9060513_2 : Rule :=
  ⟨"辅警", "纳入核定的用人额度管理并面向社会公开招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_5a79a9060513_2 (e : Review) :
    assess check_5a79a9060513_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5a79a9060513_2.term = .yes ∧
      ((e.description check_5a79a9060513_2.meaning = .yes ∧ e.usage check_5a79a9060513_2.term = .no) ∨
       (e.description check_5a79a9060513_2.meaning = .no ∧ e.usage check_5a79a9060513_2.term = .yes)) :=
  conflict_iff check_5a79a9060513_2 e
example : tests check_5a79a9060513_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第二条（节选）　本条例所称古生物化石（以下简称化石），是指地质时期形成并赋存于地层中的动物、植物等遗体化石或遗迹化石。
地方用语在完整释义下的个案归类
-/
def check_936531c486b1_2 : Rule :=
  ⟨"古生物化石（以下简称化石）", "地质时期形成并赋存于地层中的动物、植物等遗体化石或遗迹化石"⟩
theorem rule_936531c486b1_2 (e : Review) :
    assess check_936531c486b1_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_936531c486b1_2.term = .yes ∧
      ((e.description check_936531c486b1_2.meaning = .yes ∧ e.usage check_936531c486b1_2.term = .no) ∨
       (e.description check_936531c486b1_2.meaning = .no ∧ e.usage check_936531c486b1_2.term = .yes)) :=
  conflict_iff check_936531c486b1_2 e
example : tests check_936531c486b1_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二条（节选）　本条例所称的见义勇为人员，是指不负有法定职责、法定义务，为保护国家利益、社会公共利益或者他人的人身、财产安全，制止正在实施的违法犯罪行为或者在抢险、救灾、救人等活动中表现突出的公民。
地方用语在完整释义下的个案归类
-/
def check_d780a4c143d3_2 : Rule :=
  ⟨"见义勇为人员", "不负有法定职责、法定义务，为保护国家利益、社会公共利益或者他人的人身、财产安全，制止正在实施的违法犯罪行为或者在抢险、救灾、救人等活动中表现突出的公民"⟩
theorem rule_d780a4c143d3_2 (e : Review) :
    assess check_d780a4c143d3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d780a4c143d3_2.term = .yes ∧
      ((e.description check_d780a4c143d3_2.meaning = .yes ∧ e.usage check_d780a4c143d3_2.term = .no) ∨
       (e.description check_d780a4c143d3_2.meaning = .no ∧ e.usage check_d780a4c143d3_2.term = .yes)) :=
  conflict_iff check_d780a4c143d3_2 e
example : tests check_d780a4c143d3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第二条（节选）　本条例所称机动车污染，是指机动车排放的污染物对大气环境所造成的污染。
地方用语在完整释义下的个案归类
-/
def check_0d77b392756f_2 : Rule :=
  ⟨"机动车污染", "机动车排放的污染物对大气环境所造成的污染"⟩
theorem rule_0d77b392756f_2 (e : Review) :
    assess check_0d77b392756f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0d77b392756f_2.term = .yes ∧
      ((e.description check_0d77b392756f_2.meaning = .yes ∧ e.usage check_0d77b392756f_2.term = .no) ∨
       (e.description check_0d77b392756f_2.meaning = .no ∧ e.usage check_0d77b392756f_2.term = .yes)) :=
  conflict_iff check_0d77b392756f_2 e
example : tests check_0d77b392756f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十七条（节选）　本条例所称的医疗保健机构，是指各级妇幼保健机构和符合国家规定经登记取得《医疗机构执业许可证》的医疗机构。
地方用语在完整释义下的个案归类
-/
def check_e4c371b8f299_47 : Rule :=
  ⟨"医疗保健机构", "各级妇幼保健机构和符合国家规定经登记取得《医疗机构执业许可证》的医疗机构"⟩
theorem rule_e4c371b8f299_47 (e : Review) :
    assess check_e4c371b8f299_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e4c371b8f299_47.term = .yes ∧
      ((e.description check_e4c371b8f299_47.meaning = .yes ∧ e.usage check_e4c371b8f299_47.term = .no) ∨
       (e.description check_e4c371b8f299_47.meaning = .no ∧ e.usage check_e4c371b8f299_47.term = .yes)) :=
  conflict_iff check_e4c371b8f299_47 e
example : tests check_e4c371b8f299_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第二条（节选）　本条例所称涉案物品，是指赃物、罚没物、纠纷物。
地方用语在完整释义下的个案归类
-/
def check_a171c15d6162_2 : Rule :=
  ⟨"涉案物品", "赃物、罚没物、纠纷物"⟩
theorem rule_a171c15d6162_2 (e : Review) :
    assess check_a171c15d6162_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a171c15d6162_2.term = .yes ∧
      ((e.description check_a171c15d6162_2.meaning = .yes ∧ e.usage check_a171c15d6162_2.term = .no) ∨
       (e.description check_a171c15d6162_2.meaning = .no ∧ e.usage check_a171c15d6162_2.term = .yes)) :=
  conflict_iff check_a171c15d6162_2 e
example : tests check_a171c15d6162_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第二条（节选）　本条例所称畜禽产品，是指人工饲养且用于食用的畜禽及其初级产品。
地方用语在完整释义下的个案归类
-/
def check_95a90ad40c50_2 : Rule :=
  ⟨"畜禽产品", "人工饲养且用于食用的畜禽及其初级产品"⟩
theorem rule_95a90ad40c50_2 (e : Review) :
    assess check_95a90ad40c50_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_95a90ad40c50_2.term = .yes ∧
      ((e.description check_95a90ad40c50_2.meaning = .yes ∧ e.usage check_95a90ad40c50_2.term = .no) ∨
       (e.description check_95a90ad40c50_2.meaning = .no ∧ e.usage check_95a90ad40c50_2.term = .yes)) :=
  conflict_iff check_95a90ad40c50_2 e
example : tests check_95a90ad40c50_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第二条（节选）　本条例所称行政审批中介服务（以下简称中介服务）是指企业、事业单位、社会组织等机构（以下简称中介服务机构）接受委托人委托开展的作为行政审批条件的有偿服务。
地方用语在完整释义下的个案归类
-/
def check_01a393f85d34_2 : Rule :=
  ⟨"行政审批中介服务（以下简称中介服务）", "企业、事业单位、社会组织等机构（以下简称中介服务机构）接受委托人委托开展的作为行政审批条件的有偿服务"⟩
theorem rule_01a393f85d34_2 (e : Review) :
    assess check_01a393f85d34_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_01a393f85d34_2.term = .yes ∧
      ((e.description check_01a393f85d34_2.meaning = .yes ∧ e.usage check_01a393f85d34_2.term = .no) ∨
       (e.description check_01a393f85d34_2.meaning = .no ∧ e.usage check_01a393f85d34_2.term = .yes)) :=
  conflict_iff check_01a393f85d34_2 e
example : tests check_01a393f85d34_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第二条（节选）　本条例所称财政监督，是指省、市、县（含县级市、区）人民政府财政部门（以下简称财政部门）依法对涉及财政、财务、会计管理事项的单位或者个人进行的监督检查。
地方用语在完整释义下的个案归类
-/
def check_3a5c9980dd4d_2 : Rule :=
  ⟨"财政监督", "省、市、县（含县级市、区）人民政府财政部门（以下简称财政部门）依法对涉及财政、财务、会计管理事项的单位或者个人进行的监督检查"⟩
theorem rule_3a5c9980dd4d_2 (e : Review) :
    assess check_3a5c9980dd4d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a5c9980dd4d_2.term = .yes ∧
      ((e.description check_3a5c9980dd4d_2.meaning = .yes ∧ e.usage check_3a5c9980dd4d_2.term = .no) ∨
       (e.description check_3a5c9980dd4d_2.meaning = .no ∧ e.usage check_3a5c9980dd4d_2.term = .yes)) :=
  conflict_iff check_3a5c9980dd4d_2 e
example : tests check_3a5c9980dd4d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
