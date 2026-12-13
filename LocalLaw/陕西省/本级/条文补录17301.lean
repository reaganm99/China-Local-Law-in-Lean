import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二条（节选）　本条例所称公共信用信息是指行政机关、司法机关以及行使管理公共事务职能的组织（以下简称有关机关和组织），在履行职责过程中形成的反映企业和个人信用状况的数据和资料。
地方用语在完整释义下的个案归类
-/
def check_dc5012fa6e24_2 : Rule :=
  ⟨"公共信用信息", "行政机关、司法机关以及行使管理公共事务职能的组织（以下简称有关机关和组织），在履行职责过程中形成的反映企业和个人信用状况的数据和资料"⟩
theorem rule_dc5012fa6e24_2 (e : Review) :
    assess check_dc5012fa6e24_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dc5012fa6e24_2.term = .yes ∧
      ((e.description check_dc5012fa6e24_2.meaning = .yes ∧ e.usage check_dc5012fa6e24_2.term = .no) ∨
       (e.description check_dc5012fa6e24_2.meaning = .no ∧ e.usage check_dc5012fa6e24_2.term = .yes)) :=
  conflict_iff check_dc5012fa6e24_2 e
example : tests check_dc5012fa6e24_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第三条（节选）　本条例所称见义勇为人员是指在法定职责、法定义务或者约定义务之外，为保护国家利益、社会公共利益或者他人人身、财产安全，制止正在实施的违法犯罪行为或者在抢险、救灾、救人中表现突出的行为人。
地方用语在完整释义下的个案归类
-/
def check_4ca281ff9f8d_3 : Rule :=
  ⟨"见义勇为人员", "在法定职责、法定义务或者约定义务之外，为保护国家利益、社会公共利益或者他人人身、财产安全，制止正在实施的违法犯罪行为或者在抢险、救灾、救人中表现突出的行为人"⟩
theorem rule_4ca281ff9f8d_3 (e : Review) :
    assess check_4ca281ff9f8d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4ca281ff9f8d_3.term = .yes ∧
      ((e.description check_4ca281ff9f8d_3.meaning = .yes ∧ e.usage check_4ca281ff9f8d_3.term = .no) ∨
       (e.description check_4ca281ff9f8d_3.meaning = .no ∧ e.usage check_4ca281ff9f8d_3.term = .yes)) :=
  conflict_iff check_4ca281ff9f8d_3 e
example : tests check_4ca281ff9f8d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第四十六条（节选）　本办法所称母婴保健服务机构，是指依法取得《医疗机构执业许可证》并获母婴保健技术服务许可的医疗机构。
地方用语在完整释义下的个案归类
-/
def check_9bcc500c60e1_46 : Rule :=
  ⟨"母婴保健服务机构", "依法取得《医疗机构执业许可证》并获母婴保健技术服务许可的医疗机构"⟩
theorem rule_9bcc500c60e1_46 (e : Review) :
    assess check_9bcc500c60e1_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9bcc500c60e1_46.term = .yes ∧
      ((e.description check_9bcc500c60e1_46.meaning = .yes ∧ e.usage check_9bcc500c60e1_46.term = .no) ∨
       (e.description check_9bcc500c60e1_46.meaning = .no ∧ e.usage check_9bcc500c60e1_46.term = .yes)) :=
  conflict_iff check_9bcc500c60e1_46 e
example : tests check_9bcc500c60e1_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三条（节选）　本条例所称延安革命旧址，是指延安市行政区域内已被登记公布为不可移动文物，见证中国共产党团结带领各族人民进行革命历程，反映革命文化的遗址、遗迹、纪念设施。
地方用语在完整释义下的个案归类
-/
def check_d3a5f625d69f_3 : Rule :=
  ⟨"延安革命旧址", "延安市行政区域内已被登记公布为不可移动文物，见证中国共产党团结带领各族人民进行革命历程，反映革命文化的遗址、遗迹、纪念设施"⟩
theorem rule_d3a5f625d69f_3 (e : Review) :
    assess check_d3a5f625d69f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d3a5f625d69f_3.term = .yes ∧
      ((e.description check_d3a5f625d69f_3.meaning = .yes ∧ e.usage check_d3a5f625d69f_3.term = .no) ∨
       (e.description check_d3a5f625d69f_3.meaning = .no ∧ e.usage check_d3a5f625d69f_3.term = .yes)) :=
  conflict_iff check_d3a5f625d69f_3 e
example : tests check_d3a5f625d69f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第二条（节选）　本条例所称清真食品，是指按照回、维吾尔、保安、东乡、哈萨克、撒拉、塔塔尔、乌兹别克、塔吉克、柯尔克孜等少数民族（以下简称回族等少数民族）的清真饮食习俗生产经营的食品。
地方用语在完整释义下的个案归类
-/
def check_20aa1fb37fbd_2 : Rule :=
  ⟨"清真食品", "按照回、维吾尔、保安、东乡、哈萨克、撒拉、塔塔尔、乌兹别克、塔吉克、柯尔克孜等少数民族（以下简称回族等少数民族）的清真饮食习俗生产经营的食品"⟩
theorem rule_20aa1fb37fbd_2 (e : Review) :
    assess check_20aa1fb37fbd_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_20aa1fb37fbd_2.term = .yes ∧
      ((e.description check_20aa1fb37fbd_2.meaning = .yes ∧ e.usage check_20aa1fb37fbd_2.term = .no) ∨
       (e.description check_20aa1fb37fbd_2.meaning = .no ∧ e.usage check_20aa1fb37fbd_2.term = .yes)) :=
  conflict_iff check_20aa1fb37fbd_2 e
example : tests check_20aa1fb37fbd_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第三十七条（节选）　本条例所称病媒生物是指导致人或动物生理机能发生病变的媒介生物，主要包括老鼠、蚊子、苍蝇、蟑螂、臭虫等。
地方用语在完整释义下的个案归类
-/
def check_ac633ebc2004_37 : Rule :=
  ⟨"病媒生物", "导致人或动物生理机能发生病变的媒介生物，主要包括老鼠、蚊子、苍蝇、蟑螂、臭虫等"⟩
theorem rule_ac633ebc2004_37 (e : Review) :
    assess check_ac633ebc2004_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ac633ebc2004_37.term = .yes ∧
      ((e.description check_ac633ebc2004_37.meaning = .yes ∧ e.usage check_ac633ebc2004_37.term = .no) ∨
       (e.description check_ac633ebc2004_37.meaning = .no ∧ e.usage check_ac633ebc2004_37.term = .yes)) :=
  conflict_iff check_ac633ebc2004_37 e
example : tests check_ac633ebc2004_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二条（节选）　本条例所称特种设备是指涉及生命安全、危险性较大的锅炉、压力容器、压力管道、电梯、起重机械、客运索道、大型游乐设施和场（厂）内专用机动车辆。
地方用语在完整释义下的个案归类
-/
def check_0d63188a0bfd_2 : Rule :=
  ⟨"特种设备", "涉及生命安全、危险性较大的锅炉、压力容器、压力管道、电梯、起重机械、客运索道、大型游乐设施和场（厂）内专用机动车辆"⟩
theorem rule_0d63188a0bfd_2 (e : Review) :
    assess check_0d63188a0bfd_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0d63188a0bfd_2.term = .yes ∧
      ((e.description check_0d63188a0bfd_2.meaning = .yes ∧ e.usage check_0d63188a0bfd_2.term = .no) ∨
       (e.description check_0d63188a0bfd_2.meaning = .no ∧ e.usage check_0d63188a0bfd_2.term = .yes)) :=
  conflict_iff check_0d63188a0bfd_2 e
example : tests check_0d63188a0bfd_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普）是指采用易于理解和接受的方式，向公众传播科学技术知识、科学方法和科学思想。
地方用语在完整释义下的个案归类
-/
def check_e3264b2340ff_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "采用易于理解和接受的方式，向公众传播科学技术知识、科学方法和科学思想"⟩
theorem rule_e3264b2340ff_2 (e : Review) :
    assess check_e3264b2340ff_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e3264b2340ff_2.term = .yes ∧
      ((e.description check_e3264b2340ff_2.meaning = .yes ∧ e.usage check_e3264b2340ff_2.term = .no) ∨
       (e.description check_e3264b2340ff_2.meaning = .no ∧ e.usage check_e3264b2340ff_2.term = .yes)) :=
  conflict_iff check_e3264b2340ff_2 e
example : tests check_e3264b2340ff_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第三条（节选）　本条例所称警务辅助人员（以下简称辅警），是指根据公安工作实际需要，面向社会招聘，为公安机关警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_e4fbd3fe73ca_3 : Rule :=
  ⟨"警务辅助人员（以下简称辅警）", "根据公安工作实际需要，面向社会招聘，为公安机关警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_e4fbd3fe73ca_3 (e : Review) :
    assess check_e4fbd3fe73ca_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e4fbd3fe73ca_3.term = .yes ∧
      ((e.description check_e4fbd3fe73ca_3.meaning = .yes ∧ e.usage check_e4fbd3fe73ca_3.term = .no) ∨
       (e.description check_e4fbd3fe73ca_3.meaning = .no ∧ e.usage check_e4fbd3fe73ca_3.term = .yes)) :=
  conflict_iff check_e4fbd3fe73ca_3 e
example : tests check_e4fbd3fe73ca_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
