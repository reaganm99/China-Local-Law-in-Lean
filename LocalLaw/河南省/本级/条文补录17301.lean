import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第三条（节选）　本条例所称人工影响天气，是指为避免或者减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨、增雪、防雹、防霜、消雨、消雾等目的的活动。
地方用语在完整释义下的个案归类
-/
def check_8d38401746cb_3 : Rule :=
  ⟨"人工影响天气", "为避免或者减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨、增雪、防雹、防霜、消雨、消雾等目的的活动"⟩
theorem rule_8d38401746cb_3 (e : Review) :
    assess check_8d38401746cb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8d38401746cb_3.term = .yes ∧
      ((e.description check_8d38401746cb_3.meaning = .yes ∧ e.usage check_8d38401746cb_3.term = .no) ∨
       (e.description check_8d38401746cb_3.meaning = .no ∧ e.usage check_8d38401746cb_3.term = .yes)) :=
  conflict_iff check_8d38401746cb_3 e
example : tests check_8d38401746cb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第十五条（节选）　本条所称商业秘密，是指不为公众所知悉、能为权利人带来经济利益、具有实用性并经权利人采取保密措施的技术信息和经营信息。
地方用语在完整释义下的个案归类
-/
def check_3f887d66067d_15 : Rule :=
  ⟨"商业秘密", "不为公众所知悉、能为权利人带来经济利益、具有实用性并经权利人采取保密措施的技术信息和经营信息"⟩
theorem rule_3f887d66067d_15 (e : Review) :
    assess check_3f887d66067d_15 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f887d66067d_15.term = .yes ∧
      ((e.description check_3f887d66067d_15.meaning = .yes ∧ e.usage check_3f887d66067d_15.term = .no) ∨
       (e.description check_3f887d66067d_15.meaning = .no ∧ e.usage check_3f887d66067d_15.term = .yes)) :=
  conflict_iff check_3f887d66067d_15 e
example : tests check_3f887d66067d_15 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三条（节选）　本办法所称农产品质量安全，是指农产品质量符合保障人的健康、安全的要求。
地方用语在完整释义下的个案归类
-/
def check_b94ffa642ef2_3 : Rule :=
  ⟨"农产品质量安全", "农产品质量符合保障人的健康、安全的要求"⟩
theorem rule_b94ffa642ef2_3 (e : Review) :
    assess check_b94ffa642ef2_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b94ffa642ef2_3.term = .yes ∧
      ((e.description check_b94ffa642ef2_3.meaning = .yes ∧ e.usage check_b94ffa642ef2_3.term = .no) ∨
       (e.description check_b94ffa642ef2_3.meaning = .no ∧ e.usage check_b94ffa642ef2_3.term = .yes)) :=
  conflict_iff check_b94ffa642ef2_3 e
example : tests check_b94ffa642ef2_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第三条（节选）　本办法所称动物，是指家畜家禽和人工饲养、合法捕获的其他动物。
地方用语在完整释义下的个案归类
-/
def check_7cfaf9c5b680_3 : Rule :=
  ⟨"动物", "家畜家禽和人工饲养、合法捕获的其他动物"⟩
theorem rule_7cfaf9c5b680_3 (e : Review) :
    assess check_7cfaf9c5b680_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7cfaf9c5b680_3.term = .yes ∧
      ((e.description check_7cfaf9c5b680_3.meaning = .yes ∧ e.usage check_7cfaf9c5b680_3.term = .no) ∨
       (e.description check_7cfaf9c5b680_3.meaning = .no ∧ e.usage check_7cfaf9c5b680_3.term = .yes)) :=
  conflict_iff check_7cfaf9c5b680_3 e
example : tests check_7cfaf9c5b680_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第三条（节选）　本办法所称野生动物制品，是指野生动物的任何部分及其衍生物。
地方用语在完整释义下的个案归类
-/
def check_e509b97f3bfb_3 : Rule :=
  ⟨"野生动物制品", "野生动物的任何部分及其衍生物"⟩
theorem rule_e509b97f3bfb_3 (e : Review) :
    assess check_e509b97f3bfb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e509b97f3bfb_3.term = .yes ∧
      ((e.description check_e509b97f3bfb_3.meaning = .yes ∧ e.usage check_e509b97f3bfb_3.term = .no) ∨
       (e.description check_e509b97f3bfb_3.meaning = .no ∧ e.usage check_e509b97f3bfb_3.term = .yes)) :=
  conflict_iff check_e509b97f3bfb_3 e
example : tests check_e509b97f3bfb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第三条（节选）　本条例所称湿地，是指常年或者季节性积水地带、水域，包括沼泽湿地、湖泊湿地、河流湿地等自然湿地，以及重点保护野生动物栖息地、野生植物原生地和生物多样性等人工湿地。
地方用语在完整释义下的个案归类
-/
def check_759913f3cad4_3 : Rule :=
  ⟨"湿地", "常年或者季节性积水地带、水域，包括沼泽湿地、湖泊湿地、河流湿地等自然湿地，以及重点保护野生动物栖息地、野生植物原生地和生物多样性等人工湿地"⟩
theorem rule_759913f3cad4_3 (e : Review) :
    assess check_759913f3cad4_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_759913f3cad4_3.term = .yes ∧
      ((e.description check_759913f3cad4_3.meaning = .yes ∧ e.usage check_759913f3cad4_3.term = .no) ∨
       (e.description check_759913f3cad4_3.meaning = .no ∧ e.usage check_759913f3cad4_3.term = .yes)) :=
  conflict_iff check_759913f3cad4_3 e
example : tests check_759913f3cad4_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普）是指以公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神。
地方用语在完整释义下的个案归类
-/
def check_0f80bf35f19a_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "以公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神"⟩
theorem rule_0f80bf35f19a_2 (e : Review) :
    assess check_0f80bf35f19a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0f80bf35f19a_2.term = .yes ∧
      ((e.description check_0f80bf35f19a_2.meaning = .yes ∧ e.usage check_0f80bf35f19a_2.term = .no) ∨
       (e.description check_0f80bf35f19a_2.meaning = .no ∧ e.usage check_0f80bf35f19a_2.term = .yes)) :=
  conflict_iff check_0f80bf35f19a_2 e
example : tests check_0f80bf35f19a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二条（节选）　本条例所称职业病是指国家规定的在劳动过程中接触职业危害因素引起的疾病。
地方用语在完整释义下的个案归类
-/
def check_4b98b7353f48_2 : Rule :=
  ⟨"职业病", "国家规定的在劳动过程中接触职业危害因素引起的疾病"⟩
theorem rule_4b98b7353f48_2 (e : Review) :
    assess check_4b98b7353f48_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4b98b7353f48_2.term = .yes ∧
      ((e.description check_4b98b7353f48_2.meaning = .yes ∧ e.usage check_4b98b7353f48_2.term = .no) ∨
       (e.description check_4b98b7353f48_2.meaning = .no ∧ e.usage check_4b98b7353f48_2.term = .yes)) :=
  conflict_iff check_4b98b7353f48_2 e
example : tests check_4b98b7353f48_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第三条（节选）　本条例所称能源，是指煤炭、石油、天然气、生物质能和电力、热力以及其他直接或者通过加工、转换而取得有用能的各种资源。
地方用语在完整释义下的个案归类
-/
def check_2c3736ee30c7_3 : Rule :=
  ⟨"能源", "煤炭、石油、天然气、生物质能和电力、热力以及其他直接或者通过加工、转换而取得有用能的各种资源"⟩
theorem rule_2c3736ee30c7_3 (e : Review) :
    assess check_2c3736ee30c7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2c3736ee30c7_3.term = .yes ∧
      ((e.description check_2c3736ee30c7_3.meaning = .yes ∧ e.usage check_2c3736ee30c7_3.term = .no) ∨
       (e.description check_2c3736ee30c7_3.meaning = .no ∧ e.usage check_2c3736ee30c7_3.term = .yes)) :=
  conflict_iff check_2c3736ee30c7_3 e
example : tests check_2c3736ee30c7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第三条（节选）　本条例所称见义勇为，是指非因法定职责、法定义务或者约定义务，为保护国家利益、社会公共利益或者他人人身、财产安全，挺身而出，制止正在发生的违法犯罪行为或者救人、抢险、救灾的合法行为。
地方用语在完整释义下的个案归类
-/
def check_2ddc3bb664dd_3 : Rule :=
  ⟨"见义勇为", "非因法定职责、法定义务或者约定义务，为保护国家利益、社会公共利益或者他人人身、财产安全，挺身而出，制止正在发生的违法犯罪行为或者救人、抢险、救灾的合法行为"⟩
theorem rule_2ddc3bb664dd_3 (e : Review) :
    assess check_2ddc3bb664dd_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2ddc3bb664dd_3.term = .yes ∧
      ((e.description check_2ddc3bb664dd_3.meaning = .yes ∧ e.usage check_2ddc3bb664dd_3.term = .no) ∨
       (e.description check_2ddc3bb664dd_3.meaning = .no ∧ e.usage check_2ddc3bb664dd_3.term = .yes)) :=
  conflict_iff check_2ddc3bb664dd_3 e
example : tests check_2ddc3bb664dd_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第三条（节选）　本条例所称警务辅助人员（以下简称辅警），是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份的人员。
地方用语在完整释义下的个案归类
-/
def check_7a31d4aad759_3 : Rule :=
  ⟨"警务辅助人员（以下简称辅警）", "根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份的人员"⟩
theorem rule_7a31d4aad759_3 (e : Review) :
    assess check_7a31d4aad759_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7a31d4aad759_3.term = .yes ∧
      ((e.description check_7a31d4aad759_3.meaning = .yes ∧ e.usage check_7a31d4aad759_3.term = .no) ∨
       (e.description check_7a31d4aad759_3.meaning = .no ∧ e.usage check_7a31d4aad759_3.term = .yes)) :=
  conflict_iff check_7a31d4aad759_3 e
example : tests check_7a31d4aad759_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
