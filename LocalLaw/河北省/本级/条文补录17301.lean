import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第三条（节选）　本条例所称公安机关警务辅助人员（以下简称辅警），是指根据公安工作实际需要，面向社会公开招聘，为公安机关警务活动提供辅助支持的非人民警察身份人员，分为文职辅警和勤务辅警。
地方用语在完整释义下的个案归类
-/
def check_b4cb86695b0f_3 : Rule :=
  ⟨"公安机关警务辅助人员（以下简称辅警）", "根据公安工作实际需要，面向社会公开招聘，为公安机关警务活动提供辅助支持的非人民警察身份人员，分为文职辅警和勤务辅警"⟩
theorem rule_b4cb86695b0f_3 (e : Review) :
    assess check_b4cb86695b0f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b4cb86695b0f_3.term = .yes ∧
      ((e.description check_b4cb86695b0f_3.meaning = .yes ∧ e.usage check_b4cb86695b0f_3.term = .no) ∨
       (e.description check_b4cb86695b0f_3.meaning = .no ∧ e.usage check_b4cb86695b0f_3.term = .yes)) :=
  conflict_iff check_b4cb86695b0f_3 e
example : tests check_b4cb86695b0f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十八条（节选）　本条例所称的商业秘密是指不为公众所知悉、能为权利人带来经济利益、具有实用性并经权利人采取保密措施的技术信息和经营信息。
地方用语在完整释义下的个案归类
-/
def check_6cd6b81ec9d7_18 : Rule :=
  ⟨"商业秘密", "不为公众所知悉、能为权利人带来经济利益、具有实用性并经权利人采取保密措施的技术信息和经营信息"⟩
theorem rule_6cd6b81ec9d7_18 (e : Review) :
    assess check_6cd6b81ec9d7_18 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6cd6b81ec9d7_18.term = .yes ∧
      ((e.description check_6cd6b81ec9d7_18.meaning = .yes ∧ e.usage check_6cd6b81ec9d7_18.term = .no) ∨
       (e.description check_6cd6b81ec9d7_18.meaning = .no ∧ e.usage check_6cd6b81ec9d7_18.term = .yes)) :=
  conflict_iff check_6cd6b81ec9d7_18 e
example : tests check_6cd6b81ec9d7_18 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第三条（节选）　本条例所称在职职工教育（以下简称职工教育），是指对机关、团体、企业事业单位除国家公务员以外的其他在职人员进行的思想政治教育、法制教育、国防教育、科学文化教育和技术业务培训。
地方用语在完整释义下的个案归类
-/
def check_5979f53dbc01_3 : Rule :=
  ⟨"在职职工教育（以下简称职工教育）", "对机关、团体、企业事业单位除国家公务员以外的其他在职人员进行的思想政治教育、法制教育、国防教育、科学文化教育和技术业务培训"⟩
theorem rule_5979f53dbc01_3 (e : Review) :
    assess check_5979f53dbc01_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5979f53dbc01_3.term = .yes ∧
      ((e.description check_5979f53dbc01_3.meaning = .yes ∧ e.usage check_5979f53dbc01_3.term = .no) ∨
       (e.description check_5979f53dbc01_3.meaning = .no ∧ e.usage check_5979f53dbc01_3.term = .yes)) :=
  conflict_iff check_5979f53dbc01_3 e
example : tests check_5979f53dbc01_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第二条（节选）　本规定所称京津冀社会保障卡一卡通（以下简称京津冀一卡通），是指在京津冀三地行政区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在人力资源、社会保障、医疗卫生、交通出行、旅游观光、文化体验等方面实现跨省通用、一卡多用，线上线下场景融合发展。
地方用语在完整释义下的个案归类
-/
def check_e02e09e1c7c2_2 : Rule :=
  ⟨"京津冀社会保障卡一卡通（以下简称京津冀一卡通）", "在京津冀三地行政区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在人力资源、社会保障、医疗卫生、交通出行、旅游观光、文化体验等方面实现跨省通用、一卡多用，线上线下场景融合发展"⟩
theorem rule_e02e09e1c7c2_2 (e : Review) :
    assess check_e02e09e1c7c2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e02e09e1c7c2_2.term = .yes ∧
      ((e.description check_e02e09e1c7c2_2.meaning = .yes ∧ e.usage check_e02e09e1c7c2_2.term = .no) ∨
       (e.description check_e02e09e1c7c2_2.meaning = .no ∧ e.usage check_e02e09e1c7c2_2.term = .yes)) :=
  conflict_iff check_e02e09e1c7c2_2 e
example : tests check_e02e09e1c7c2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四十四条（节选）　本条例所称医疗保健机构是指各级妇幼保健机构和卫生行政部门批准从事母婴保健相关业务的医疗机构。
地方用语在完整释义下的个案归类
-/
def check_78aeaaba71f9_44 : Rule :=
  ⟨"医疗保健机构", "各级妇幼保健机构和卫生行政部门批准从事母婴保健相关业务的医疗机构"⟩
theorem rule_78aeaaba71f9_44 (e : Review) :
    assess check_78aeaaba71f9_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_78aeaaba71f9_44.term = .yes ∧
      ((e.description check_78aeaaba71f9_44.meaning = .yes ∧ e.usage check_78aeaaba71f9_44.term = .no) ∨
       (e.description check_78aeaaba71f9_44.meaning = .no ∧ e.usage check_78aeaaba71f9_44.term = .yes)) :=
  conflict_iff check_78aeaaba71f9_44 e
example : tests check_78aeaaba71f9_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第三条（节选）　本条例所称社会信用信息是指可用以识别、分析、判断具有完全民事行为能力的自然人、法人和非法人组织（以下简称信用主体）遵守法律、法规和规章，履行法定义务或者约定义务状况的客观数据和资料，包括公共信用信息和市场信用信息。
地方用语在完整释义下的个案归类
-/
def check_c80fa973b298_3 : Rule :=
  ⟨"社会信用信息", "可用以识别、分析、判断具有完全民事行为能力的自然人、法人和非法人组织（以下简称信用主体）遵守法律、法规和规章，履行法定义务或者约定义务状况的客观数据和资料，包括公共信用信息和市场信用信息"⟩
theorem rule_c80fa973b298_3 (e : Review) :
    assess check_c80fa973b298_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c80fa973b298_3.term = .yes ∧
      ((e.description check_c80fa973b298_3.meaning = .yes ∧ e.usage check_c80fa973b298_3.term = .no) ∨
       (e.description check_c80fa973b298_3.meaning = .no ∧ e.usage check_c80fa973b298_3.term = .yes)) :=
  conflict_iff check_c80fa973b298_3 e
example : tests check_c80fa973b298_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
