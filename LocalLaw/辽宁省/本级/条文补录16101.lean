import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第五十八条（节选）　违反本条例规定，中医养生保健机构开展中医医疗活动的，由中医药主管部门依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_83c1cf6cfbdb_58 : Rule :=
  ⟨"违反本条例规定，中医养生保健机构开展中医医疗活动的", "由中医药主管部门依法处理", .assignment⟩
theorem rule_83c1cf6cfbdb_58 (e : Evidence) :
    applyRule check_83c1cf6cfbdb_58 e = result check_83c1cf6cfbdb_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_83c1cf6cfbdb_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_83c1cf6cfbdb_58.response = .yes :=
  triggered_iff check_83c1cf6cfbdb_58 e
example : tests check_83c1cf6cfbdb_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第五十一条（节选）　协商代表采取威胁、收买、欺骗等不正当手段或者过激、歧视性行为干扰工资集体协商的，依照相关法律、法规予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_872e9c994410_51 : Rule :=
  ⟨"协商代表采取威胁、收买、欺骗等不正当手段或者过激、歧视性行为干扰工资集体协商的", "依照相关法律、法规予以处罚", .referral⟩
theorem rule_872e9c994410_51 (e : Evidence) :
    applyRule check_872e9c994410_51 e = result check_872e9c994410_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_872e9c994410_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_872e9c994410_51.response = .yes :=
  triggered_iff check_872e9c994410_51 e
example : tests check_872e9c994410_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第二十五条（节选）　需要调取作为行政、民事、刑事案件证据的采获信息的，由负有举证责任一方向公安机关提出书面申请，并出具有效证明，经公安机关备案并出具手续后，持相关手续进行调取。
分句明示条件·完整前件与指定办理分支
-/
def check_e126017d3aba_25 : Rule :=
  ⟨"需要调取作为行政、民事、刑事案件证据的采获信息的", "由负有举证责任一方向公安机关提出书面申请，并出具有效证明，经公安机关备案并出具手续后，持相关手续进行调取", .assignment⟩
theorem rule_e126017d3aba_25 (e : Evidence) :
    applyRule check_e126017d3aba_25 e = result check_e126017d3aba_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e126017d3aba_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e126017d3aba_25.response = .yes :=
  triggered_iff check_e126017d3aba_25 e
example : tests check_e126017d3aba_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十四条（节选）　本条例施行前已采用劳务派遣等方式招聘的辅警，经公安机关审查符合本条例规定的，由公安机关依法逐步与其订立劳动合同。
分句明示条件·完整前件与指定办理分支
-/
def check_5a79a9060513_14 : Rule :=
  ⟨"本条例施行前已采用劳务派遣等方式招聘的辅警，经公安机关审查符合本条例规定的", "由公安机关依法逐步与其订立劳动合同", .assignment⟩
theorem rule_5a79a9060513_14 (e : Evidence) :
    applyRule check_5a79a9060513_14 e = result check_5a79a9060513_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a79a9060513_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a79a9060513_14.response = .yes :=
  triggered_iff check_5a79a9060513_14 e
example : tests check_5a79a9060513_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第十九条（节选）　从事犬只诊疗、养殖等活动的，应当依法办理相关许可和工商登记后，报所在地公安派出所备案，并签订安全责任书。
分句明示条件·完整前件与应办分支
-/
def check_484b83c44705_19 : Rule :=
  ⟨"从事犬只诊疗、养殖等活动的", "应当依法办理相关许可和工商登记后，报所在地公安派出所备案，并签订安全责任书", .duty⟩
theorem rule_484b83c44705_19 (e : Evidence) :
    applyRule check_484b83c44705_19 e = result check_484b83c44705_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_484b83c44705_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_484b83c44705_19.response = .yes :=
  triggered_iff check_484b83c44705_19 e
example : tests check_484b83c44705_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第二十三条（节选）　在养犬重点管理区内养烈性犬、大型犬的，由公安机关强制收容犬只，处二千元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_484b83c44705_23 : Rule :=
  ⟨"在养犬重点管理区内养烈性犬、大型犬的", "由公安机关强制收容犬只，处二千元罚款", .assignment⟩
theorem rule_484b83c44705_23 (e : Evidence) :
    applyRule check_484b83c44705_23 e = result check_484b83c44705_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_484b83c44705_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_484b83c44705_23.response = .yes :=
  triggered_iff check_484b83c44705_23 e
example : tests check_484b83c44705_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第二十七条（节选）　遗弃、虐待犬只的，由公安机关处2000元罚款并吊销《养犬登记证》，该养犬人五年内不得申请办理《养犬登记证》。
分句明示条件·完整前件与禁止分支
-/
def check_484b83c44705_27 : Rule :=
  ⟨"遗弃、虐待犬只的", "由公安机关处2000元罚款并吊销《养犬登记证》，该养犬人五年内不得申请办理《养犬登记证》", .ban⟩
theorem rule_484b83c44705_27 (e : Evidence) :
    applyRule check_484b83c44705_27 e = result check_484b83c44705_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_484b83c44705_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_484b83c44705_27.response = .yes :=
  triggered_iff check_484b83c44705_27 e
example : tests check_484b83c44705_27 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第三十条（节选）　在养犬重点管理区内不及时清除犬只在户外排泄的粪便的，由城市管理综合执法机构处100元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_484b83c44705_30 : Rule :=
  ⟨"在养犬重点管理区内不及时清除犬只在户外排泄的粪便的", "由城市管理综合执法机构处100元罚款", .assignment⟩
theorem rule_484b83c44705_30 (e : Evidence) :
    applyRule check_484b83c44705_30 e = result check_484b83c44705_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_484b83c44705_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_484b83c44705_30.response = .yes :=
  triggered_iff check_484b83c44705_30 e
example : tests check_484b83c44705_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第三十二条（节选）　未到指定场所销售犬只的，由城市管理综合执法机构处1000元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_484b83c44705_32 : Rule :=
  ⟨"未到指定场所销售犬只的", "由城市管理综合执法机构处1000元罚款", .assignment⟩
theorem rule_484b83c44705_32 (e : Evidence) :
    applyRule check_484b83c44705_32 e = result check_484b83c44705_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_484b83c44705_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_484b83c44705_32.response = .yes :=
  triggered_iff check_484b83c44705_32 e
example : tests check_484b83c44705_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第二条（节选）　《辽宁省医疗废物管理条例》对医疗废物污染环境防治另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_4ccffeecb6d9_2 : Rule :=
  ⟨"《辽宁省医疗废物管理条例》对医疗废物污染环境防治另有规定的", "依照其规定执行", .referral⟩
theorem rule_4ccffeecb6d9_2 (e : Evidence) :
    applyRule check_4ccffeecb6d9_2 e = result check_4ccffeecb6d9_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ccffeecb6d9_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ccffeecb6d9_2.response = .yes :=
  triggered_iff check_4ccffeecb6d9_2 e
example : tests check_4ccffeecb6d9_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十六条（节选）　公安人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，由其所在单位或者上级主管部门给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_444a3ba97230_16 : Rule :=
  ⟨"公安人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的", "由其所在单位或者上级主管部门给予行政处分", .assignment⟩
theorem rule_444a3ba97230_16 (e : Evidence) :
    applyRule check_444a3ba97230_16 e = result check_444a3ba97230_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_444a3ba97230_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_444a3ba97230_16.response = .yes :=
  triggered_iff check_444a3ba97230_16 e
example : tests check_444a3ba97230_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十八条（节选）　对考核优秀的，可按有关规定优先晋升工资、晋升教师职务；
分句明示条件·完整前件与可选分支
-/
def check_1f943f699e04_18 : Rule :=
  ⟨"对考核优秀的", "可按有关规定优先晋升工资、晋升教师职务", .option⟩
theorem rule_1f943f699e04_18 (e : Evidence) :
    applyRule check_1f943f699e04_18 e = result check_1f943f699e04_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f943f699e04_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f943f699e04_18.response = .yes :=
  triggered_iff check_1f943f699e04_18 e
example : tests check_1f943f699e04_18 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第十七条（节选）　冒用、借用、租用他人献血证件的，由卫生行政部门视情节轻重，予以警告，每例处以100元至1000元的罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_cb6714bc0a13_17 : Rule :=
  ⟨"冒用、借用、租用他人献血证件的", "由卫生行政部门视情节轻重，予以警告，每例处以100元至1000元的罚款", .assignment⟩
theorem rule_cb6714bc0a13_17 (e : Evidence) :
    applyRule check_cb6714bc0a13_17 e = result check_cb6714bc0a13_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb6714bc0a13_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb6714bc0a13_17.response = .yes :=
  triggered_iff check_cb6714bc0a13_17 e
example : tests check_cb6714bc0a13_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第十九条（节选）　私营企业以及外资企业的治安保卫工作，国家法律、法规有规定的，按国家法律、法规的规定执行；
分句明示条件·完整前件与适用依据分支
-/
def check_6d71afaefa2a_19 : Rule :=
  ⟨"私营企业以及外资企业的治安保卫工作，国家法律、法规有规定的", "按国家法律、法规的规定执行", .referral⟩
theorem rule_6d71afaefa2a_19 (e : Evidence) :
    applyRule check_6d71afaefa2a_19 e = result check_6d71afaefa2a_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d71afaefa2a_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d71afaefa2a_19.response = .yes :=
  triggered_iff check_6d71afaefa2a_19 e
example : tests check_6d71afaefa2a_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十三条（节选）　复检不合格的，按照有关技术规程或者标准进行除害处理。
分句明示条件·完整前件与适用依据分支
-/
def check_a57b32c2d1d4_23 : Rule :=
  ⟨"复检不合格的", "按照有关技术规程或者标准进行除害处理", .referral⟩
theorem rule_a57b32c2d1d4_23 (e : Evidence) :
    applyRule check_a57b32c2d1d4_23 e = result check_a57b32c2d1d4_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a57b32c2d1d4_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a57b32c2d1d4_23.response = .yes :=
  triggered_iff check_a57b32c2d1d4_23 e
example : tests check_a57b32c2d1d4_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十四条（节选）　当事人对处罚决定不服的，可依法申请行政复议或者向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_e4c371b8f299_44 : Rule :=
  ⟨"当事人对处罚决定不服的", "可依法申请行政复议或者向人民法院起诉", .option⟩
theorem rule_e4c371b8f299_44 (e : Evidence) :
    applyRule check_e4c371b8f299_44 e = result check_e4c371b8f299_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4c371b8f299_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4c371b8f299_44.response = .yes :=
  triggered_iff check_e4c371b8f299_44 e
example : tests check_e4c371b8f299_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第十三条（节选）　单位未依法履行对火灾隐患排查整治职责，经查实属于重大火灾隐患的，应当依法处理。
分句明示条件·完整前件与应办分支
-/
def check_7de84bb45287_13 : Rule :=
  ⟨"单位未依法履行对火灾隐患排查整治职责，经查实属于重大火灾隐患的", "应当依法处理", .duty⟩
theorem rule_7de84bb45287_13 (e : Evidence) :
    applyRule check_7de84bb45287_13 e = result check_7de84bb45287_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7de84bb45287_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7de84bb45287_13.response = .yes :=
  triggered_iff check_7de84bb45287_13 e
example : tests check_7de84bb45287_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第十九条（节选）　估价机构未按规定的估价方法和估价程序估价的，由物价部门宣布其估价结论无效，责令重新估价，并根据情节轻重给予警告、通报批评、责令停业整顿。
分句明示条件·完整前件与指定办理分支
-/
def check_a171c15d6162_19 : Rule :=
  ⟨"估价机构未按规定的估价方法和估价程序估价的", "由物价部门宣布其估价结论无效，责令重新估价，并根据情节轻重给予警告、通报批评、责令停业整顿", .assignment⟩
theorem rule_a171c15d6162_19 (e : Evidence) :
    applyRule check_a171c15d6162_19 e = result check_a171c15d6162_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a171c15d6162_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a171c15d6162_19.response = .yes :=
  triggered_iff check_a171c15d6162_19 e
example : tests check_a171c15d6162_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十六条（节选）　本单位不具备无害化处理条件的，交由环境保护专业单位采取有偿服务办法，统一密闭运出，集中处理。
分句明示条件·完整前件与指定办理分支
-/
def check_e67428e3329d_16 : Rule :=
  ⟨"本单位不具备无害化处理条件的", "交由环境保护专业单位采取有偿服务办法，统一密闭运出，集中处理", .assignment⟩
theorem rule_e67428e3329d_16 (e : Evidence) :
    applyRule check_e67428e3329d_16 e = result check_e67428e3329d_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e67428e3329d_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e67428e3329d_16.response = .yes :=
  triggered_iff check_e67428e3329d_16 e
example : tests check_e67428e3329d_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第四十九条（节选）　违反本条例第三十六条、第三十七条、第三十八条规定行为之一的，由省电信管理机构会同有关部门，根据情节轻重，可责令停止侵害行为、恢复原状、赔偿损失；
分句明示条件·完整前件与指定办理分支
-/
def check_d7c453eee350_49 : Rule :=
  ⟨"违反本条例第三十六条、第三十七条、第三十八条规定行为之一的", "由省电信管理机构会同有关部门，根据情节轻重，可责令停止侵害行为、恢复原状、赔偿损失", .assignment⟩
theorem rule_d7c453eee350_49 (e : Evidence) :
    applyRule check_d7c453eee350_49 e = result check_d7c453eee350_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7c453eee350_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7c453eee350_49.response = .yes :=
  triggered_iff check_d7c453eee350_49 e
example : tests check_d7c453eee350_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第二十九条（节选）　拒不处理的，由畜牧兽医主管部门予以处理，无害化处理费用由货主承担。
分句明示条件·完整前件与指定办理分支
-/
def check_95a90ad40c50_29 : Rule :=
  ⟨"拒不处理的", "由畜牧兽医主管部门予以处理，无害化处理费用由货主承担", .assignment⟩
theorem rule_95a90ad40c50_29 (e : Evidence) :
    applyRule check_95a90ad40c50_29 e = result check_95a90ad40c50_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95a90ad40c50_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95a90ad40c50_29.response = .yes :=
  triggered_iff check_95a90ad40c50_29 e
example : tests check_95a90ad40c50_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第四十三条（节选）　探矿权人或采矿权人不按照规定到自然资源主管部门办理年检手续的，不予注册，并吊销其勘查、采矿许可证。
分句明示条件·完整前件与排除分支
-/
def check_4d35f96b8c0c_43 : Rule :=
  ⟨"探矿权人或采矿权人不按照规定到自然资源主管部门办理年检手续的", "不予注册，并吊销其勘查、采矿许可证", .exclusion⟩
theorem rule_4d35f96b8c0c_43 (e : Evidence) :
    applyRule check_4d35f96b8c0c_43 e = result check_4d35f96b8c0c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d35f96b8c0c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d35f96b8c0c_43.response = .yes :=
  triggered_iff check_4d35f96b8c0c_43 e
example : tests check_4d35f96b8c0c_43 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第三十八条（节选）　因支付拖欠劳动报酬、工伤医疗费、经济补偿或者赔偿金事项达成调解协议，用人单位在协议约定期限内不履行的，职工可以持调解协议书依法向人民法院申请支付令。
分句明示条件·完整前件与可选分支
-/
def check_8c9a21e0286c_38 : Rule :=
  ⟨"因支付拖欠劳动报酬、工伤医疗费、经济补偿或者赔偿金事项达成调解协议，用人单位在协议约定期限内不履行的", "职工可以持调解协议书依法向人民法院申请支付令", .option⟩
theorem rule_8c9a21e0286c_38 (e : Evidence) :
    applyRule check_8c9a21e0286c_38 e = result check_8c9a21e0286c_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c9a21e0286c_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c9a21e0286c_38.response = .yes :=
  triggered_iff check_8c9a21e0286c_38 e
example : tests check_8c9a21e0286c_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第二十七条（节选）　地方金融从业机构拒绝、阻碍省地方金融监管部门依法实施监督检查，构成违反治安管理行为的，由公安机关依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_319c27a2b260_27 : Rule :=
  ⟨"地方金融从业机构拒绝、阻碍省地方金融监管部门依法实施监督检查，构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_319c27a2b260_27 (e : Evidence) :
    applyRule check_319c27a2b260_27 e = result check_319c27a2b260_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_319c27a2b260_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_319c27a2b260_27.response = .yes :=
  triggered_iff check_319c27a2b260_27 e
example : tests check_319c27a2b260_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
