import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二条（节选）　法律、行政法规和国家有关规定对优化营商环境相关工作另有规定的，依照其规定。
完整前件与适用依据分支
-/
def check_d525f3e32ae3_2 : Rule :=
  ⟨"法律、行政法规和国家有关规定对优化营商环境相关工作另有规定的", "依照其规定", .referral⟩
theorem rule_d525f3e32ae3_2 (e : Evidence) :
    applyRule check_d525f3e32ae3_2 e = result check_d525f3e32ae3_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d525f3e32ae3_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d525f3e32ae3_2.response = .yes :=
  triggered_iff check_d525f3e32ae3_2 e
example : tests check_d525f3e32ae3_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第九十四条（节选）　公用企事业单位工作人员勒拿卡要、刁难市场主体的，由其所在单位给予处分。
完整前件与指定办理分支
-/
def check_d525f3e32ae3_94 : Rule :=
  ⟨"公用企事业单位工作人员勒拿卡要、刁难市场主体的", "由其所在单位给予处分", .assignment⟩
theorem rule_d525f3e32ae3_94 (e : Evidence) :
    applyRule check_d525f3e32ae3_94 e = result check_d525f3e32ae3_94.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d525f3e32ae3_94.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d525f3e32ae3_94.response = .yes :=
  triggered_iff check_d525f3e32ae3_94 e
example : tests check_d525f3e32ae3_94 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第二十五条（节选）　在业主委员会履职的一个任期内，出现业主委员会成员经递补，人数仍不足总数二分之一等无法正常履行职责或者拒不履行职责的情况，以及对业主委员会工作年度测评连续两年不合格的，物业所在地街道办事处或者乡镇人民政府应当组织召开业主大会临时会议，重新选举业主委员会。
完整前件与应办分支
-/
def check_e2ed5c52b1e0_25 : Rule :=
  ⟨"在业主委员会履职的一个任期内，出现业主委员会成员经递补，人数仍不足总数二分之一等无法正常履行职责或者拒不履行职责的情况，以及对业主委员会工作年度测评连续两年不合格的", "物业所在地街道办事处或者乡镇人民政府应当组织召开业主大会临时会议，重新选举业主委员会", .duty⟩
theorem rule_e2ed5c52b1e0_25 (e : Evidence) :
    applyRule check_e2ed5c52b1e0_25 e = result check_e2ed5c52b1e0_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2ed5c52b1e0_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2ed5c52b1e0_25.response = .yes :=
  triggered_iff check_e2ed5c52b1e0_25 e
example : tests check_e2ed5c52b1e0_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六十七条（节选）　县级以上人民政府、有关部门及其工作人员不履行职责、不落实本条例规定的大数据发展应用促进措施的，由有权机关给予相应处分。
完整前件与指定办理分支
-/
def check_c60da1b0126d_67 : Rule :=
  ⟨"县级以上人民政府、有关部门及其工作人员不履行职责、不落实本条例规定的大数据发展应用促进措施的", "由有权机关给予相应处分", .assignment⟩
theorem rule_c60da1b0126d_67 (e : Evidence) :
    applyRule check_c60da1b0126d_67 e = result check_c60da1b0126d_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c60da1b0126d_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c60da1b0126d_67.response = .yes :=
  triggered_iff check_c60da1b0126d_67 e
example : tests check_c60da1b0126d_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第三十八条（节选）　农业行政主管部门发现有违反本条例第十七条、第十八条、第二十一条规定行为的，有权制止并及时告知有关部门依法查处。
完整前件与行权分支
-/
def check_fbffbd5cd8bd_38 : Rule :=
  ⟨"农业行政主管部门发现有违反本条例第十七条、第十八条、第二十一条规定行为的", "有权制止并及时告知有关部门依法查处", .right⟩
theorem rule_fbffbd5cd8bd_38 (e : Evidence) :
    applyRule check_fbffbd5cd8bd_38 e = result check_fbffbd5cd8bd_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbffbd5cd8bd_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbffbd5cd8bd_38.response = .yes :=
  triggered_iff check_fbffbd5cd8bd_38 e
example : tests check_fbffbd5cd8bd_38 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第五十三条（节选）　法律、行政法规、省级地方性法规和国家另有规定的，依照其规定执行。
完整前件与适用依据分支
-/
def check_afcbd31cdcbd_53 : Rule :=
  ⟨"法律、行政法规、省级地方性法规和国家另有规定的", "依照其规定执行", .referral⟩
theorem rule_afcbd31cdcbd_53 (e : Evidence) :
    applyRule check_afcbd31cdcbd_53 e = result check_afcbd31cdcbd_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_afcbd31cdcbd_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_afcbd31cdcbd_53.response = .yes :=
  triggered_iff check_afcbd31cdcbd_53 e
example : tests check_afcbd31cdcbd_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十九条（节选）　县级以上各级人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，由省人民代表大会常务委员会向全国人民代表大会常务委员会提出审查请求。
完整前件与指定办理分支
-/
def check_f488c3c61add_29 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的", "由省人民代表大会常务委员会向全国人民代表大会常务委员会提出审查请求", .assignment⟩
theorem rule_f488c3c61add_29 (e : Evidence) :
    applyRule check_f488c3c61add_29 e = result check_f488c3c61add_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f488c3c61add_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f488c3c61add_29.response = .yes :=
  triggered_iff check_f488c3c61add_29 e
example : tests check_f488c3c61add_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第四十条（节选）　生态环境主管部门或者其他负有固体废物污染防治监督管理职责的部门、机构未依照本条例规定履行职责的，由有权机关对负有责任的领导人员和其他直接责任人员依法给予处分。
完整前件与指定办理分支
-/
def check_9e85cf7fb87a_40 : Rule :=
  ⟨"生态环境主管部门或者其他负有固体废物污染防治监督管理职责的部门、机构未依照本条例规定履行职责的", "由有权机关对负有责任的领导人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_9e85cf7fb87a_40 (e : Evidence) :
    applyRule check_9e85cf7fb87a_40 e = result check_9e85cf7fb87a_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e85cf7fb87a_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e85cf7fb87a_40.response = .yes :=
  triggered_iff check_9e85cf7fb87a_40 e
example : tests check_9e85cf7fb87a_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十九条（节选）　建设项目占用具有合法使用权的国有农用地的，参照集体土地征收的补偿标准实施。
完整前件与适用依据分支
-/
def check_c35184502caf_39 : Rule :=
  ⟨"建设项目占用具有合法使用权的国有农用地的", "参照集体土地征收的补偿标准实施", .referral⟩
theorem rule_c35184502caf_39 (e : Evidence) :
    applyRule check_c35184502caf_39 e = result check_c35184502caf_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c35184502caf_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c35184502caf_39.response = .yes :=
  triggered_iff check_c35184502caf_39 e
example : tests check_c35184502caf_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第九条（节选）　过去无偿拨用的房产，改做生产、营业使用的，由房产归口经营单位按公企用房租金标准起租。
完整前件与指定办理分支
-/
def check_3cb78e362f64_9 : Rule :=
  ⟨"过去无偿拨用的房产，改做生产、营业使用的", "由房产归口经营单位按公企用房租金标准起租", .assignment⟩
theorem rule_3cb78e362f64_9 (e : Evidence) :
    applyRule check_3cb78e362f64_9 e = result check_3cb78e362f64_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cb78e362f64_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cb78e362f64_9.response = .yes :=
  triggered_iff check_3cb78e362f64_9 e
example : tests check_3cb78e362f64_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第三十四条（节选）　违反本条例规定，侵犯工会合法权益的，工会有权提请人民政府或者有关部门予以处理，或者依法向人民法院提起诉讼。
完整前件与行权分支
-/
def check_d15cef4cd80c_34 : Rule :=
  ⟨"违反本条例规定，侵犯工会合法权益的", "工会有权提请人民政府或者有关部门予以处理，或者依法向人民法院提起诉讼", .right⟩
theorem rule_d15cef4cd80c_34 (e : Evidence) :
    applyRule check_d15cef4cd80c_34 e = result check_d15cef4cd80c_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d15cef4cd80c_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d15cef4cd80c_34.response = .yes :=
  triggered_iff check_d15cef4cd80c_34 e
example : tests check_d15cef4cd80c_34 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第五十条（节选）　国家机关及其工作人员、法律援助机构及其工作人员、律师事务所、基层法律服务所、律师、基层法律服务工作者以及法律援助志愿者在法律援助工作中违反规定的，依照有关法律、法规、规章承担相应责任。
完整前件与适用依据分支
-/
def check_f3f7af0b30d0_50 : Rule :=
  ⟨"国家机关及其工作人员、法律援助机构及其工作人员、律师事务所、基层法律服务所、律师、基层法律服务工作者以及法律援助志愿者在法律援助工作中违反规定的", "依照有关法律、法规、规章承担相应责任", .referral⟩
theorem rule_f3f7af0b30d0_50 (e : Evidence) :
    applyRule check_f3f7af0b30d0_50 e = result check_f3f7af0b30d0_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3f7af0b30d0_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3f7af0b30d0_50.response = .yes :=
  triggered_iff check_f3f7af0b30d0_50 e
example : tests check_f3f7af0b30d0_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第五十一条（节选）　违反本条例规定，对截留、挤占、挪用、私分法律援助经费，或者擅自改变资金使用性质和用途以及拖延或者拒绝拨付法律援助经费的，由有关部门在各自职权范围内依法依规进行处理。
完整前件与指定办理分支
-/
def check_f3f7af0b30d0_51 : Rule :=
  ⟨"违反本条例规定，对截留、挤占、挪用、私分法律援助经费，或者擅自改变资金使用性质和用途以及拖延或者拒绝拨付法律援助经费的", "由有关部门在各自职权范围内依法依规进行处理", .assignment⟩
theorem rule_f3f7af0b30d0_51 (e : Evidence) :
    applyRule check_f3f7af0b30d0_51 e = result check_f3f7af0b30d0_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3f7af0b30d0_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3f7af0b30d0_51.response = .yes :=
  triggered_iff check_f3f7af0b30d0_51 e
example : tests check_f3f7af0b30d0_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二十七条（节选）　采矿许可证有效期满，需要继续采矿的，采矿权人应当在采矿许可证有效期届满的３０日前，到原发证机关办理延续登记手续。
完整前件与应办分支
-/
def check_0ec45ceee83f_27 : Rule :=
  ⟨"采矿许可证有效期满，需要继续采矿的", "采矿权人应当在采矿许可证有效期届满的３０日前，到原发证机关办理延续登记手续", .duty⟩
theorem rule_0ec45ceee83f_27 (e : Evidence) :
    applyRule check_0ec45ceee83f_27 e = result check_0ec45ceee83f_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ec45ceee83f_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ec45ceee83f_27.response = .yes :=
  triggered_iff check_0ec45ceee83f_27 e
example : tests check_0ec45ceee83f_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第四十二条（节选）　违反本条例的行为，法律、行政法规另有法律责任规定的，依照其规定处理。
完整前件与适用依据分支
-/
def check_f2c9fc2b78f2_42 : Rule :=
  ⟨"违反本条例的行为，法律、行政法规另有法律责任规定的", "依照其规定处理", .referral⟩
theorem rule_f2c9fc2b78f2_42 (e : Evidence) :
    applyRule check_f2c9fc2b78f2_42 e = result check_f2c9fc2b78f2_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f2c9fc2b78f2_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f2c9fc2b78f2_42.response = .yes :=
  triggered_iff check_f2c9fc2b78f2_42 e
example : tests check_f2c9fc2b78f2_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第四十四条（节选）　在边境管理工作中，我国与邻国签订的条约、协定、协议或者法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_745591c921d2_44 : Rule :=
  ⟨"在边境管理工作中，我国与邻国签订的条约、协定、协议或者法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_745591c921d2_44 (e : Evidence) :
    applyRule check_745591c921d2_44 e = result check_745591c921d2_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_745591c921d2_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_745591c921d2_44.response = .yes :=
  triggered_iff check_745591c921d2_44 e
example : tests check_745591c921d2_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
