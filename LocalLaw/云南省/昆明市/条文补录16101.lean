import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第二十五条（节选）　未经市、县（市、区）人民政府批准，擅自拆迁或者侵占中小学、幼儿园场地校舍，或者虽经批准，但未按规定补还和重建的，由同级人民政府责令限期改正，赔偿中小学、幼儿园损失，并追究责任者的行政责任。
分句明示条件·完整前件与指定办理分支
-/
def check_2bcc2f292a39_25 : Rule :=
  ⟨"未经市、县（市、区）人民政府批准，擅自拆迁或者侵占中小学、幼儿园场地校舍，或者虽经批准，但未按规定补还和重建的", "由同级人民政府责令限期改正，赔偿中小学、幼儿园损失，并追究责任者的行政责任", .assignment⟩
theorem rule_2bcc2f292a39_25 (e : Evidence) :
    applyRule check_2bcc2f292a39_25 e = result check_2bcc2f292a39_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2bcc2f292a39_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2bcc2f292a39_25.response = .yes :=
  triggered_iff check_2bcc2f292a39_25 e
example : tests check_2bcc2f292a39_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第四十一条（节选）　列入常务委员会会议议程审议的地方性法规案，自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由有关委员会或者法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告；
分句明示条件·完整前件与可选分支
-/
def check_ad2f08168a05_41 : Rule :=
  ⟨"列入常务委员会会议议程审议的地方性法规案，自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的", "由有关委员会或者法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告", .option⟩
theorem rule_ad2f08168a05_41 (e : Evidence) :
    applyRule check_ad2f08168a05_41 e = result check_ad2f08168a05_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad2f08168a05_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad2f08168a05_41.response = .yes :=
  triggered_iff check_ad2f08168a05_41 e
example : tests check_ad2f08168a05_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第五十七条（节选）　建设单位未按照规定聘请有相应资质的测绘单位对建设工程进行规划监督测量或者未在施工现场公布建设工程规划许可证及附件、附图的，城乡规划主管部门不予规划核实，并由城管综合执法部门责令限期改正，处以5000元以上l万元以下的罚款。
分句明示条件·完整前件与排除分支
-/
def check_56aa018d56cd_57 : Rule :=
  ⟨"建设单位未按照规定聘请有相应资质的测绘单位对建设工程进行规划监督测量或者未在施工现场公布建设工程规划许可证及附件、附图的", "城乡规划主管部门不予规划核实，并由城管综合执法部门责令限期改正，处以5000元以上l万元以下的罚款", .exclusion⟩
theorem rule_56aa018d56cd_57 (e : Evidence) :
    applyRule check_56aa018d56cd_57 e = result check_56aa018d56cd_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56aa018d56cd_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56aa018d56cd_57.response = .yes :=
  triggered_iff check_56aa018d56cd_57 e
example : tests check_56aa018d56cd_57 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第四十二条（节选）　对可能影响城市轨道交通设施安全的，由城市轨道建设经营单位提请市住房城乡建设行政管理部门组织专家对安全保护方案论证。
分句明示条件·完整前件与指定办理分支
-/
def check_9fe057337e06_42 : Rule :=
  ⟨"对可能影响城市轨道交通设施安全的", "由城市轨道建设经营单位提请市住房城乡建设行政管理部门组织专家对安全保护方案论证", .assignment⟩
theorem rule_9fe057337e06_42 (e : Evidence) :
    applyRule check_9fe057337e06_42 e = result check_9fe057337e06_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fe057337e06_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fe057337e06_42.response = .yes :=
  triggered_iff check_9fe057337e06_42 e
example : tests check_9fe057337e06_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第四十六条（节选）　违反本条例第三十二条规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_b8e5cba23f30_46 : Rule :=
  ⟨"违反本条例第三十二条规定的", "由公安机关依法处理", .assignment⟩
theorem rule_b8e5cba23f30_46 (e : Evidence) :
    applyRule check_b8e5cba23f30_46 e = result check_b8e5cba23f30_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8e5cba23f30_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8e5cba23f30_46.response = .yes :=
  triggered_iff check_b8e5cba23f30_46 e
example : tests check_b8e5cba23f30_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第三十五条（节选）　对制止、劝阻不文明行为的公民进行辱骂、威胁、推搡或者公然侮辱的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_7299504fe63b_35 : Rule :=
  ⟨"对制止、劝阻不文明行为的公民进行辱骂、威胁、推搡或者公然侮辱的", "由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处理", .assignment⟩
theorem rule_7299504fe63b_35 (e : Evidence) :
    applyRule check_7299504fe63b_35 e = result check_7299504fe63b_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7299504fe63b_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7299504fe63b_35.response = .yes :=
  triggered_iff check_7299504fe63b_35 e
example : tests check_7299504fe63b_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第二十九条（节选）　违反本条例第十五条第三款规定，扰乱社会秩序，阻碍执行职务的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_966939bbf22f_29 : Rule :=
  ⟨"违反本条例第十五条第三款规定，扰乱社会秩序，阻碍执行职务的", "由公安机关依法处理", .assignment⟩
theorem rule_966939bbf22f_29 (e : Evidence) :
    applyRule check_966939bbf22f_29 e = result check_966939bbf22f_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_966939bbf22f_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_966939bbf22f_29.response = .yes :=
  triggered_iff check_966939bbf22f_29 e
example : tests check_966939bbf22f_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第二十条（节选）　多产权建筑存在重大火灾隐患的，由当地人民政府组织产权人采取措施予以整改，整改费用由产权人承担。
分句明示条件·完整前件与指定办理分支
-/
def check_30b2145e9465_20 : Rule :=
  ⟨"多产权建筑存在重大火灾隐患的", "由当地人民政府组织产权人采取措施予以整改，整改费用由产权人承担", .assignment⟩
theorem rule_30b2145e9465_20 (e : Evidence) :
    applyRule check_30b2145e9465_20 e = result check_30b2145e9465_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30b2145e9465_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30b2145e9465_20.response = .yes :=
  triggered_iff check_30b2145e9465_20 e
example : tests check_30b2145e9465_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三十一条（节选）　参保人员在本市医疗保险统筹区以外就医的，按照异地就医有关政策规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_b32455d340b4_31 : Rule :=
  ⟨"参保人员在本市医疗保险统筹区以外就医的", "按照异地就医有关政策规定执行", .referral⟩
theorem rule_b32455d340b4_31 (e : Evidence) :
    applyRule check_b32455d340b4_31 e = result check_b32455d340b4_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b32455d340b4_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b32455d340b4_31.response = .yes :=
  triggered_iff check_b32455d340b4_31 e
example : tests check_b32455d340b4_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第九条（节选）　机动车逾期未领取检验合格标志或者达到报废标准未办理注销登记的，公安机关交通管理部门不予办理该机动车所有人新增机动车注册登记、转移登记。
分句明示条件·完整前件与排除分支
-/
def check_fbea430a187b_9 : Rule :=
  ⟨"机动车逾期未领取检验合格标志或者达到报废标准未办理注销登记的", "公安机关交通管理部门不予办理该机动车所有人新增机动车注册登记、转移登记", .exclusion⟩
theorem rule_fbea430a187b_9 (e : Evidence) :
    applyRule check_fbea430a187b_9 e = result check_fbea430a187b_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbea430a187b_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbea430a187b_9.response = .yes :=
  triggered_iff check_fbea430a187b_9 e
example : tests check_fbea430a187b_9 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六十二条（节选）　车辆在道路以外通行时发生的交通事故，公安机关接到报案的，参照道路交通安全法律、法规和本条例的有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_fbea430a187b_62 : Rule :=
  ⟨"车辆在道路以外通行时发生的交通事故，公安机关接到报案的", "参照道路交通安全法律、法规和本条例的有关规定办理", .referral⟩
theorem rule_fbea430a187b_62 (e : Evidence) :
    applyRule check_fbea430a187b_62 e = result check_fbea430a187b_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbea430a187b_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbea430a187b_62.response = .yes :=
  triggered_iff check_fbea430a187b_62 e
example : tests check_fbea430a187b_62 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第八十一条（节选）　上道路行驶的机动车辆存在10起以上交通违法未处理的，由公安机关交通管理部门扣留机动车行驶证，处理完毕后，发还机动车行驶证。
分句明示条件·完整前件与指定办理分支
-/
def check_fbea430a187b_81 : Rule :=
  ⟨"上道路行驶的机动车辆存在10起以上交通违法未处理的", "由公安机关交通管理部门扣留机动车行驶证，处理完毕后，发还机动车行驶证", .assignment⟩
theorem rule_fbea430a187b_81 (e : Evidence) :
    applyRule check_fbea430a187b_81 e = result check_fbea430a187b_81.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbea430a187b_81.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbea430a187b_81.response = .yes :=
  triggered_iff check_fbea430a187b_81 e
example : tests check_fbea430a187b_81 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第二十四条（节选）　国家机关、国有公司、企业、事业单位、人民团体违反本条例规定，致使所属国家工作人员发生职务犯罪被人民法院判处刑罚的，由主管部门或者监察机关对负有领导责任的人员予以问责。
分句明示条件·完整前件与指定办理分支
-/
def check_42ecadf79dfa_24 : Rule :=
  ⟨"国家机关、国有公司、企业、事业单位、人民团体违反本条例规定，致使所属国家工作人员发生职务犯罪被人民法院判处刑罚的", "由主管部门或者监察机关对负有领导责任的人员予以问责", .assignment⟩
theorem rule_42ecadf79dfa_24 (e : Evidence) :
    applyRule check_42ecadf79dfa_24 e = result check_42ecadf79dfa_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42ecadf79dfa_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42ecadf79dfa_24.response = .yes :=
  triggered_iff check_42ecadf79dfa_24 e
example : tests check_42ecadf79dfa_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
