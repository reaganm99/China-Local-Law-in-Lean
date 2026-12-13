import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第五条（节选）　代表建议、批评和意见涉及国家秘密的，在提出、交办、承办和答复过程中，代表和相关单位应当严格遵守相关法律和规定，做好保密工作。
分句明示条件·完整前件与应办分支
-/
def check_4a7ff8c618e2_5 : Rule :=
  ⟨"代表建议、批评和意见涉及国家秘密的", "在提出、交办、承办和答复过程中，代表和相关单位应当严格遵守相关法律和规定，做好保密工作", .duty⟩
theorem rule_4a7ff8c618e2_5 (e : Evidence) :
    applyRule check_4a7ff8c618e2_5 e = result check_4a7ff8c618e2_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a7ff8c618e2_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a7ff8c618e2_5.response = .yes :=
  triggered_iff check_4a7ff8c618e2_5 e
example : tests check_4a7ff8c618e2_5 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十四条（节选）　常务委员会在监督司法机关工作中发现任命的司法人员有违纪违法行为的，交由有关机关调查处理；
分句明示条件·完整前件与指定办理分支
-/
def check_65abac0ec069_14 : Rule :=
  ⟨"常务委员会在监督司法机关工作中发现任命的司法人员有违纪违法行为的", "交由有关机关调查处理", .assignment⟩
theorem rule_65abac0ec069_14 (e : Evidence) :
    applyRule check_65abac0ec069_14 e = result check_65abac0ec069_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65abac0ec069_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65abac0ec069_14.response = .yes :=
  triggered_iff check_65abac0ec069_14 e
example : tests check_65abac0ec069_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第六十四条（节选）　违反第一款规定，给经营主体造成名誉损害的，应当赔礼道歉、消除影响、恢复名誉；
分句明示条件·完整前件与应办分支
-/
def check_3fa898fd068d_64 : Rule :=
  ⟨"违反第一款规定，给经营主体造成名誉损害的", "应当赔礼道歉、消除影响、恢复名誉", .duty⟩
theorem rule_3fa898fd068d_64 (e : Evidence) :
    applyRule check_3fa898fd068d_64 e = result check_3fa898fd068d_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3fa898fd068d_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3fa898fd068d_64.response = .yes :=
  triggered_iff check_3fa898fd068d_64 e
example : tests check_3fa898fd068d_64 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第二十九条（节选）　辅警因工负伤、致残、死亡的，按照工伤保险有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_b4cb86695b0f_29 : Rule :=
  ⟨"辅警因工负伤、致残、死亡的", "按照工伤保险有关规定执行", .referral⟩
theorem rule_b4cb86695b0f_29 (e : Evidence) :
    applyRule check_b4cb86695b0f_29 e = result check_b4cb86695b0f_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4cb86695b0f_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4cb86695b0f_29.response = .yes :=
  triggered_iff check_b4cb86695b0f_29 e
example : tests check_b4cb86695b0f_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第四十条（节选）　辅警违反法律法规规定或者公安机关纪律要求、管理规章制度的，由公安机关或者其他有关机关依法予以处理；
分句明示条件·完整前件与指定办理分支
-/
def check_b4cb86695b0f_40 : Rule :=
  ⟨"辅警违反法律法规规定或者公安机关纪律要求、管理规章制度的", "由公安机关或者其他有关机关依法予以处理", .assignment⟩
theorem rule_b4cb86695b0f_40 (e : Evidence) :
    applyRule check_b4cb86695b0f_40 e = result check_b4cb86695b0f_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4cb86695b0f_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4cb86695b0f_40.response = .yes :=
  triggered_iff check_b4cb86695b0f_40 e
example : tests check_b4cb86695b0f_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十一条（节选）　因支付拖欠劳动报酬、工伤医疗费、经济补偿或者赔偿金事项达成调解协议，用人单位在协议约定期限内不履行的，农民工可以持调解协议书依法向人民法院申请支付令。
分句明示条件·完整前件与可选分支
-/
def check_452f45bcf5e9_51 : Rule :=
  ⟨"因支付拖欠劳动报酬、工伤医疗费、经济补偿或者赔偿金事项达成调解协议，用人单位在协议约定期限内不履行的", "农民工可以持调解协议书依法向人民法院申请支付令", .option⟩
theorem rule_452f45bcf5e9_51 (e : Evidence) :
    applyRule check_452f45bcf5e9_51 e = result check_452f45bcf5e9_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_452f45bcf5e9_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_452f45bcf5e9_51.response = .yes :=
  triggered_iff check_452f45bcf5e9_51 e
example : tests check_452f45bcf5e9_51 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第二十条（节选）　劳动和社会保障行政部门在查办使用童工或者克扣及无故拖欠劳动者工资的案件中，发现有关单位和个人有转移财产或者逃匿迹象的，可以依法申请人民法院扣押、查封、拍卖其价值相当的财物，用于支付劳动者的工资报酬、经济补偿、赔偿金和抵缴罚款。
分句明示条件·完整前件与可选分支
-/
def check_d625ad9909b8_20 : Rule :=
  ⟨"劳动和社会保障行政部门在查办使用童工或者克扣及无故拖欠劳动者工资的案件中，发现有关单位和个人有转移财产或者逃匿迹象的", "可以依法申请人民法院扣押、查封、拍卖其价值相当的财物，用于支付劳动者的工资报酬、经济补偿、赔偿金和抵缴罚款", .option⟩
theorem rule_d625ad9909b8_20 (e : Evidence) :
    applyRule check_d625ad9909b8_20 e = result check_d625ad9909b8_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d625ad9909b8_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d625ad9909b8_20.response = .yes :=
  triggered_iff check_d625ad9909b8_20 e
example : tests check_d625ad9909b8_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四条（节选）　本级财政确有困难的，可申请上级财政给予适当补贴。
分句明示条件·完整前件与可选分支
-/
def check_8cc259167bfe_4 : Rule :=
  ⟨"本级财政确有困难的", "可申请上级财政给予适当补贴", .option⟩
theorem rule_8cc259167bfe_4 (e : Evidence) :
    applyRule check_8cc259167bfe_4 e = result check_8cc259167bfe_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8cc259167bfe_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8cc259167bfe_4.response = .yes :=
  triggered_iff check_8cc259167bfe_4 e
example : tests check_8cc259167bfe_4 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第三十三条（节选）　当事人对依照本条例作出的行政处罚决定不服的，可依法申请复议或者提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_a64179e8574b_33 : Rule :=
  ⟨"当事人对依照本条例作出的行政处罚决定不服的", "可依法申请复议或者提起诉讼", .option⟩
theorem rule_a64179e8574b_33 (e : Evidence) :
    applyRule check_a64179e8574b_33 e = result check_a64179e8574b_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a64179e8574b_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a64179e8574b_33.response = .yes :=
  triggered_iff check_a64179e8574b_33 e
example : tests check_a64179e8574b_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第三十三条（节选）　违反规定的，按照国家有关法律、法规处理。
分句明示条件·完整前件与适用依据分支
-/
def check_204ded70c591_33 : Rule :=
  ⟨"违反规定的", "按照国家有关法律、法规处理", .referral⟩
theorem rule_204ded70c591_33 (e : Evidence) :
    applyRule check_204ded70c591_33 e = result check_204ded70c591_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_204ded70c591_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_204ded70c591_33.response = .yes :=
  triggered_iff check_204ded70c591_33 e
example : tests check_204ded70c591_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第五十条（节选）　实行相对集中行政处罚权的，按照国家和本省有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_204ded70c591_50 : Rule :=
  ⟨"实行相对集中行政处罚权的", "按照国家和本省有关规定执行", .referral⟩
theorem rule_204ded70c591_50 (e : Evidence) :
    applyRule check_204ded70c591_50 e = result check_204ded70c591_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_204ded70c591_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_204ded70c591_50.response = .yes :=
  triggered_iff check_204ded70c591_50 e
example : tests check_204ded70c591_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第二十八条（节选）　当事人对依据本条例作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_701435618c7e_28 : Rule :=
  ⟨"当事人对依据本条例作出的行政处罚决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_701435618c7e_28 (e : Evidence) :
    applyRule check_701435618c7e_28 e = result check_701435618c7e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_701435618c7e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_701435618c7e_28.response = .yes :=
  triggered_iff check_701435618c7e_28 e
example : tests check_701435618c7e_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第二十七条（节选）　没有责任人、加害人，不能确定责任人、加害人，责任人、加害人逃逸或者无力赔偿，且负伤、致残、死亡的见义勇为行为人符合社会保险法律、法规规定的支出情形的，按照规定从社会保险基金中支付。
分句明示条件·完整前件与适用依据分支
-/
def check_98777e5c8912_27 : Rule :=
  ⟨"没有责任人、加害人，不能确定责任人、加害人，责任人、加害人逃逸或者无力赔偿，且负伤、致残、死亡的见义勇为行为人符合社会保险法律、法规规定的支出情形的", "按照规定从社会保险基金中支付", .referral⟩
theorem rule_98777e5c8912_27 (e : Evidence) :
    applyRule check_98777e5c8912_27 e = result check_98777e5c8912_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98777e5c8912_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98777e5c8912_27.response = .yes :=
  triggered_iff check_98777e5c8912_27 e
example : tests check_98777e5c8912_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第二条（节选）　有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_16c5d607e5bb_2 : Rule :=
  ⟨"有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_16c5d607e5bb_2 (e : Evidence) :
    applyRule check_16c5d607e5bb_2 e = result check_16c5d607e5bb_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16c5d607e5bb_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16c5d607e5bb_2.response = .yes :=
  triggered_iff check_16c5d607e5bb_2 e
example : tests check_16c5d607e5bb_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第五十九条（节选）　学生父母或者其他监护人处理在校学生伤害事故过程中，寻衅滋事，扰乱学校正常教育教学秩序的，由公安机关依法予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_f9114d1f9da8_59 : Rule :=
  ⟨"学生父母或者其他监护人处理在校学生伤害事故过程中，寻衅滋事，扰乱学校正常教育教学秩序的", "由公安机关依法予以处罚", .assignment⟩
theorem rule_f9114d1f9da8_59 (e : Evidence) :
    applyRule check_f9114d1f9da8_59 e = result check_f9114d1f9da8_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9114d1f9da8_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9114d1f9da8_59.response = .yes :=
  triggered_iff check_f9114d1f9da8_59 e
example : tests check_f9114d1f9da8_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第六十一条（节选）　县级以上人民政府教育行政部门和乡镇人民政府未采取措施防止适龄儿童、少年辍学，致使当地辍学率高于国家规定标准的，由县级以上人民政府依照管理权限对相关责任人员给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_f9114d1f9da8_61 : Rule :=
  ⟨"县级以上人民政府教育行政部门和乡镇人民政府未采取措施防止适龄儿童、少年辍学，致使当地辍学率高于国家规定标准的", "由县级以上人民政府依照管理权限对相关责任人员给予行政处分", .assignment⟩
theorem rule_f9114d1f9da8_61 (e : Evidence) :
    applyRule check_f9114d1f9da8_61 e = result check_f9114d1f9da8_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9114d1f9da8_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9114d1f9da8_61.response = .yes :=
  triggered_iff check_f9114d1f9da8_61 e
example : tests check_f9114d1f9da8_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第七十三条（节选）　对违反监督法和本办法规定，不执行常务委员会有关决议决定、不按时报送会议文件、对常务委员会提出的审议意见不予研究处理、不按照规定报送规范性文件的，应当向常务委员会相关工作机构说明原因；
分句明示条件·完整前件与应办分支
-/
def check_8d5e0ad5b425_73 : Rule :=
  ⟨"对违反监督法和本办法规定，不执行常务委员会有关决议决定、不按时报送会议文件、对常务委员会提出的审议意见不予研究处理、不按照规定报送规范性文件的", "应当向常务委员会相关工作机构说明原因", .duty⟩
theorem rule_8d5e0ad5b425_73 (e : Evidence) :
    applyRule check_8d5e0ad5b425_73 e = result check_8d5e0ad5b425_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d5e0ad5b425_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d5e0ad5b425_73.response = .yes :=
  triggered_iff check_8d5e0ad5b425_73 e
example : tests check_8d5e0ad5b425_73 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，按照《中华人民共和国矿山安全法》第四十五条的规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_c27ae4528192_26 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "按照《中华人民共和国矿山安全法》第四十五条的规定办理", .referral⟩
theorem rule_c27ae4528192_26 (e : Evidence) :
    applyRule check_c27ae4528192_26 e = result check_c27ae4528192_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c27ae4528192_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c27ae4528192_26.response = .yes :=
  triggered_iff check_c27ae4528192_26 e
example : tests check_c27ae4528192_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第十八条（节选）　违反本办法第十五条、第十六条、第十七条规定的，人民警察可以将其强行带离现场或者立即拘留。
分句明示条件·完整前件与可选分支
-/
def check_899137d7a792_18 : Rule :=
  ⟨"违反本办法第十五条、第十六条、第十七条规定的", "人民警察可以将其强行带离现场或者立即拘留", .option⟩
theorem rule_899137d7a792_18 (e : Evidence) :
    applyRule check_899137d7a792_18 e = result check_899137d7a792_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_899137d7a792_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_899137d7a792_18.response = .yes :=
  triggered_iff check_899137d7a792_18 e
example : tests check_899137d7a792_18 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第五十七条（节选）　违反本条例第二十条规定，发包人不支付工程价款的，承包人可以催告发包人在合理期限内支付工程价款。
分句明示条件·完整前件与可选分支
-/
def check_71241f330ea1_57 : Rule :=
  ⟨"违反本条例第二十条规定，发包人不支付工程价款的", "承包人可以催告发包人在合理期限内支付工程价款", .option⟩
theorem rule_71241f330ea1_57 (e : Evidence) :
    applyRule check_71241f330ea1_57 e = result check_71241f330ea1_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_71241f330ea1_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_71241f330ea1_57.response = .yes :=
  triggered_iff check_71241f330ea1_57 e
example : tests check_71241f330ea1_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第三十三条（节选）　对政治条件有特别要求的，县级人民政府征兵办公室还应当组织走访调查；
分句明示条件·完整前件与应办分支
-/
def check_e6db9c955604_33 : Rule :=
  ⟨"对政治条件有特别要求的", "县级人民政府征兵办公室还应当组织走访调查", .duty⟩
theorem rule_e6db9c955604_33 (e : Evidence) :
    applyRule check_e6db9c955604_33 e = result check_e6db9c955604_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6db9c955604_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6db9c955604_33.response = .yes :=
  triggered_iff check_e6db9c955604_33 e
example : tests check_e6db9c955604_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四十四条（节选）　原征集地的设区的市人民政府征兵办公室对退回人员身体复查结果有异议的，按照规定向指定的医学鉴定机构提出鉴定申请。
分句明示条件·完整前件与适用依据分支
-/
def check_e6db9c955604_44 : Rule :=
  ⟨"原征集地的设区的市人民政府征兵办公室对退回人员身体复查结果有异议的", "按照规定向指定的医学鉴定机构提出鉴定申请", .referral⟩
theorem rule_e6db9c955604_44 (e : Evidence) :
    applyRule check_e6db9c955604_44 e = result check_e6db9c955604_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6db9c955604_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6db9c955604_44.response = .yes :=
  triggered_iff check_e6db9c955604_44 e
example : tests check_e6db9c955604_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二十九条（节选）　对在诉讼活动中的律师采取强制措施或者实施限制人身自由处罚的，应当在四十八小时以内通知其所在的律师事务所或者所属的律师协会。
分句明示条件·完整前件与应办分支
-/
def check_bc4e25ffa328_29 : Rule :=
  ⟨"对在诉讼活动中的律师采取强制措施或者实施限制人身自由处罚的", "应当在四十八小时以内通知其所在的律师事务所或者所属的律师协会", .duty⟩
theorem rule_bc4e25ffa328_29 (e : Evidence) :
    applyRule check_bc4e25ffa328_29 e = result check_bc4e25ffa328_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc4e25ffa328_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc4e25ffa328_29.response = .yes :=
  triggered_iff check_bc4e25ffa328_29 e
example : tests check_bc4e25ffa328_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十七条（节选）　有以下行为之一的，由相关行政部门予以警告，责令改正、没收违法所得；
分句明示条件·完整前件与指定办理分支
-/
def check_7e0768fe959d_47 : Rule :=
  ⟨"有以下行为之一的", "由相关行政部门予以警告，责令改正、没收违法所得", .assignment⟩
theorem rule_7e0768fe959d_47 (e : Evidence) :
    applyRule check_7e0768fe959d_47 e = result check_7e0768fe959d_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7e0768fe959d_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7e0768fe959d_47.response = .yes :=
  triggered_iff check_7e0768fe959d_47 e
example : tests check_7e0768fe959d_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第十五条（节选）　公安机关交通管理部门在办理机动车注册登记和转入业务时，对不符合本省执行的国家机动车排放标准的，不予办理登记、转入手续。
分句明示条件·完整前件与排除分支
-/
def check_a72f1bb9e6b2_15 : Rule :=
  ⟨"公安机关交通管理部门在办理机动车注册登记和转入业务时，对不符合本省执行的国家机动车排放标准的", "不予办理登记、转入手续", .exclusion⟩
theorem rule_a72f1bb9e6b2_15 (e : Evidence) :
    applyRule check_a72f1bb9e6b2_15 e = result check_a72f1bb9e6b2_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a72f1bb9e6b2_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a72f1bb9e6b2_15.response = .yes :=
  triggered_iff check_a72f1bb9e6b2_15 e
example : tests check_a72f1bb9e6b2_15 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第十五条（节选）　在村务公开中，发现的挥霍、侵占、贪污集体财物和对提意见的村民打击报复以及其他违法行为，情节轻微的，由有关人民政府及其主管部门调查核实，进行处理；
分句明示条件·完整前件与指定办理分支
-/
def check_d9248bd9d7f8_15 : Rule :=
  ⟨"在村务公开中，发现的挥霍、侵占、贪污集体财物和对提意见的村民打击报复以及其他违法行为，情节轻微的", "由有关人民政府及其主管部门调查核实，进行处理", .assignment⟩
theorem rule_d9248bd9d7f8_15 (e : Evidence) :
    applyRule check_d9248bd9d7f8_15 e = result check_d9248bd9d7f8_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d9248bd9d7f8_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d9248bd9d7f8_15.response = .yes :=
  triggered_iff check_d9248bd9d7f8_15 e
example : tests check_d9248bd9d7f8_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第九条（节选）　村民选举委员会成员缺额的，按推选村民选举委员会成员时得票多少的顺序递补，也可以另行推选。
分句明示条件·完整前件与可选分支
-/
def check_861609c9625e_9 : Rule :=
  ⟨"村民选举委员会成员缺额的", "按推选村民选举委员会成员时得票多少的顺序递补，也可以另行推选", .option⟩
theorem rule_861609c9625e_9 (e : Evidence) :
    applyRule check_861609c9625e_9 e = result check_861609c9625e_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_861609c9625e_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_861609c9625e_9.response = .yes :=
  triggered_iff check_861609c9625e_9 e
example : tests check_861609c9625e_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十一条（节选）　对保管条件不符合要求或者存在可能导致档案严重损毁和安全隐患的，县级以上档案主管部门可以指定档案馆代为保管，确保档案完整和安全；
分句明示条件·完整前件与可选分支
-/
def check_eba6ccc7c2d7_31 : Rule :=
  ⟨"对保管条件不符合要求或者存在可能导致档案严重损毁和安全隐患的", "县级以上档案主管部门可以指定档案馆代为保管，确保档案完整和安全", .option⟩
theorem rule_eba6ccc7c2d7_31 (e : Evidence) :
    applyRule check_eba6ccc7c2d7_31 e = result check_eba6ccc7c2d7_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eba6ccc7c2d7_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eba6ccc7c2d7_31.response = .yes :=
  triggered_iff check_eba6ccc7c2d7_31 e
example : tests check_eba6ccc7c2d7_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第三十八条（节选）　从事母婴保健工作的人员违反本条例规定，出具有关虚假医学证明或者进行胎儿性别鉴定的，由医疗保健机构或者卫生行政部门根据情节给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_78aeaaba71f9_38 : Rule :=
  ⟨"从事母婴保健工作的人员违反本条例规定，出具有关虚假医学证明或者进行胎儿性别鉴定的", "由医疗保健机构或者卫生行政部门根据情节给予行政处分", .assignment⟩
theorem rule_78aeaaba71f9_38 (e : Evidence) :
    applyRule check_78aeaaba71f9_38 e = result check_78aeaaba71f9_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78aeaaba71f9_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78aeaaba71f9_38.response = .yes :=
  triggered_iff check_78aeaaba71f9_38 e
example : tests check_78aeaaba71f9_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第十九条（节选）　消费者明确要求经营者删除、修改其个人信息的，经营者应当予以删除、修改。
分句明示条件·完整前件与应办分支
-/
def check_e832468b6ebf_19 : Rule :=
  ⟨"消费者明确要求经营者删除、修改其个人信息的", "经营者应当予以删除、修改", .duty⟩
theorem rule_e832468b6ebf_19 (e : Evidence) :
    applyRule check_e832468b6ebf_19 e = result check_e832468b6ebf_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e832468b6ebf_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e832468b6ebf_19.response = .yes :=
  triggered_iff check_e832468b6ebf_19 e
example : tests check_e832468b6ebf_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第十九条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_68f1d18be020_19 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者向人民法院起诉", .option⟩
theorem rule_68f1d18be020_19 (e : Evidence) :
    applyRule check_68f1d18be020_19 e = result check_68f1d18be020_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68f1d18be020_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68f1d18be020_19.response = .yes :=
  triggered_iff check_68f1d18be020_19 e
example : tests check_68f1d18be020_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第三十七条（节选）　确需围填或者改作其他功能的，应当在书面征求省人民政府渔业行政主管部门意见后，报省人民政府批准。
分句明示条件·完整前件与应办分支
-/
def check_02a90266dee8_37 : Rule :=
  ⟨"确需围填或者改作其他功能的", "应当在书面征求省人民政府渔业行政主管部门意见后，报省人民政府批准", .duty⟩
theorem rule_02a90266dee8_37 (e : Evidence) :
    applyRule check_02a90266dee8_37 e = result check_02a90266dee8_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02a90266dee8_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02a90266dee8_37.response = .yes :=
  triggered_iff check_02a90266dee8_37 e
example : tests check_02a90266dee8_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第四十一条（节选）　因养殖或者其他特殊需要确需捕捞的，按规定取得捕捞许可证后，在指定的区域和时间内按照核定的数量捕捞，同时缴纳渔业资源增殖保护费。
分句明示条件·完整前件与适用依据分支
-/
def check_02a90266dee8_41 : Rule :=
  ⟨"因养殖或者其他特殊需要确需捕捞的", "按规定取得捕捞许可证后，在指定的区域和时间内按照核定的数量捕捞，同时缴纳渔业资源增殖保护费", .referral⟩
theorem rule_02a90266dee8_41 (e : Evidence) :
    applyRule check_02a90266dee8_41 e = result check_02a90266dee8_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02a90266dee8_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02a90266dee8_41.response = .yes :=
  triggered_iff check_02a90266dee8_41 e
example : tests check_02a90266dee8_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第四十五条（节选）　对公众反映强烈、造成重大环境污染等违法案件的，由上级人民政府以及负有港口污染防治监督管理职责的部门对下级人民政府以及负有港口污染防治监督管理职责的部门进行挂牌督办，限期查处、整改，并向社会公开挂牌督办情况。
分句明示条件·完整前件与指定办理分支
-/
def check_abfd3a490c9c_45 : Rule :=
  ⟨"对公众反映强烈、造成重大环境污染等违法案件的", "由上级人民政府以及负有港口污染防治监督管理职责的部门对下级人民政府以及负有港口污染防治监督管理职责的部门进行挂牌督办，限期查处、整改，并向社会公开挂牌督办情况", .assignment⟩
theorem rule_abfd3a490c9c_45 (e : Evidence) :
    applyRule check_abfd3a490c9c_45 e = result check_abfd3a490c9c_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abfd3a490c9c_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abfd3a490c9c_45.response = .yes :=
  triggered_iff check_abfd3a490c9c_45 e
example : tests check_abfd3a490c9c_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第三十二条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_b40629d06a8d_32 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或向人民法院提起诉讼", .option⟩
theorem rule_b40629d06a8d_32 (e : Evidence) :
    applyRule check_b40629d06a8d_32 e = result check_b40629d06a8d_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b40629d06a8d_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b40629d06a8d_32.response = .yes :=
  triggered_iff check_b40629d06a8d_32 e
example : tests check_b40629d06a8d_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第四十五条（节选）　违反本条例规定，驾驶拼装的电动自行车上路行驶的，由公安机关交通管理部门依法扣留并强制报废；
分句明示条件·完整前件与指定办理分支
-/
def check_5929cc01053f_45 : Rule :=
  ⟨"违反本条例规定，驾驶拼装的电动自行车上路行驶的", "由公安机关交通管理部门依法扣留并强制报废", .assignment⟩
theorem rule_5929cc01053f_45 (e : Evidence) :
    applyRule check_5929cc01053f_45 e = result check_5929cc01053f_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5929cc01053f_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5929cc01053f_45.response = .yes :=
  triggered_iff check_5929cc01053f_45 e
example : tests check_5929cc01053f_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第四十七条（节选）　公安机关商请农业农村主管部门给予检验、认定、无害化处理等协助的，农业农村主管部门应当给予协助。
分句明示条件·完整前件与应办分支
-/
def check_66b50374a6d6_47 : Rule :=
  ⟨"公安机关商请农业农村主管部门给予检验、认定、无害化处理等协助的", "农业农村主管部门应当给予协助", .duty⟩
theorem rule_66b50374a6d6_47 (e : Evidence) :
    applyRule check_66b50374a6d6_47 e = result check_66b50374a6d6_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66b50374a6d6_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66b50374a6d6_47.response = .yes :=
  triggered_iff check_66b50374a6d6_47 e
example : tests check_66b50374a6d6_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第六十条（节选）　高等学校、科研机构利用财政资金形成的专利和植物授权品种，转移转化比例低于全国同期同类平均转移转化比例的，由知识产权管理部门或者其主管部门对单位负责人进行约谈提醒、督促整改；
分句明示条件·完整前件与指定办理分支
-/
def check_e6bc2931737d_60 : Rule :=
  ⟨"高等学校、科研机构利用财政资金形成的专利和植物授权品种，转移转化比例低于全国同期同类平均转移转化比例的", "由知识产权管理部门或者其主管部门对单位负责人进行约谈提醒、督促整改", .assignment⟩
theorem rule_e6bc2931737d_60 (e : Evidence) :
    applyRule check_e6bc2931737d_60 e = result check_e6bc2931737d_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6bc2931737d_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6bc2931737d_60.response = .yes :=
  triggered_iff check_e6bc2931737d_60 e
example : tests check_e6bc2931737d_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第六十五条（节选）　知识产权侵权行为行政处罚决定、行政裁决、司法判决生效后，侵权人以相同行为再次侵犯同一知识产权的，知识产权主管部门、管理部门应当对其从重处罚。
分句明示条件·完整前件与应办分支
-/
def check_e6bc2931737d_65 : Rule :=
  ⟨"知识产权侵权行为行政处罚决定、行政裁决、司法判决生效后，侵权人以相同行为再次侵犯同一知识产权的", "知识产权主管部门、管理部门应当对其从重处罚", .duty⟩
theorem rule_e6bc2931737d_65 (e : Evidence) :
    applyRule check_e6bc2931737d_65 e = result check_e6bc2931737d_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6bc2931737d_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6bc2931737d_65.response = .yes :=
  triggered_iff check_e6bc2931737d_65 e
example : tests check_e6bc2931737d_65 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第四十条（节选）　国家工作人员参加封建迷信、反科学、伪科学活动的，由其所在单位或者上级机关给予批评教育或者行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_a84fe293e96d_40 : Rule :=
  ⟨"国家工作人员参加封建迷信、反科学、伪科学活动的", "由其所在单位或者上级机关给予批评教育或者行政处分", .assignment⟩
theorem rule_a84fe293e96d_40 (e : Evidence) :
    applyRule check_a84fe293e96d_40 e = result check_a84fe293e96d_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a84fe293e96d_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a84fe293e96d_40.response = .yes :=
  triggered_iff check_a84fe293e96d_40 e
example : tests check_a84fe293e96d_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第二十四条（节选）　鼓励和支持社会各方主动参与租赁房屋治安、消防安全监督，对违反本条例规定行为进行举报，查证属实的，应当对举报人予以奖励。
分句明示条件·完整前件与应办分支
-/
def check_4158a3f5597b_24 : Rule :=
  ⟨"鼓励和支持社会各方主动参与租赁房屋治安、消防安全监督，对违反本条例规定行为进行举报，查证属实的", "应当对举报人予以奖励", .duty⟩
theorem rule_4158a3f5597b_24 (e : Evidence) :
    applyRule check_4158a3f5597b_24 e = result check_4158a3f5597b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4158a3f5597b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4158a3f5597b_24.response = .yes :=
  triggered_iff check_4158a3f5597b_24 e
example : tests check_4158a3f5597b_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三十八条（节选）　引导和鼓励民营企业招用自主就业退役军人，对招用自主就业退役军人达到一定比例的，按照国家规定，适当降低相关水、电、租金等费用，并给予项目、金融等方面支持。
分句明示条件·完整前件与适用依据分支
-/
def check_9542cafb405c_38 : Rule :=
  ⟨"引导和鼓励民营企业招用自主就业退役军人，对招用自主就业退役军人达到一定比例的", "按照国家规定，适当降低相关水、电、租金等费用，并给予项目、金融等方面支持", .referral⟩
theorem rule_9542cafb405c_38 (e : Evidence) :
    applyRule check_9542cafb405c_38 e = result check_9542cafb405c_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9542cafb405c_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9542cafb405c_38.response = .yes :=
  triggered_iff check_9542cafb405c_38 e
example : tests check_9542cafb405c_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三十六条（节选）　邮政企业、快递企业发现交寄、夹寄禁止寄递物品的，不予收寄，并交由有关部门依法处理。
分句明示条件·完整前件与排除分支
-/
def check_65ee4754b1f2_36 : Rule :=
  ⟨"邮政企业、快递企业发现交寄、夹寄禁止寄递物品的", "不予收寄，并交由有关部门依法处理", .exclusion⟩
theorem rule_65ee4754b1f2_36 (e : Evidence) :
    applyRule check_65ee4754b1f2_36 e = result check_65ee4754b1f2_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65ee4754b1f2_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65ee4754b1f2_36.response = .yes :=
  triggered_iff check_65ee4754b1f2_36 e
example : tests check_65ee4754b1f2_36 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第四十二条（节选）　未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定对其进行专门矫治教育。
分句明示条件·完整前件与可选分支
-/
def check_b7359f663cf3_42 : Rule :=
  ⟨"未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的", "经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定对其进行专门矫治教育", .option⟩
theorem rule_b7359f663cf3_42 (e : Evidence) :
    applyRule check_b7359f663cf3_42 e = result check_b7359f663cf3_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7359f663cf3_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7359f663cf3_42.response = .yes :=
  triggered_iff check_b7359f663cf3_42 e
example : tests check_b7359f663cf3_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第五十六条（节选）　违反本条例规定，在自然保护区不服从自然保护区管理机构管理的，自然保护区管理机构有权予以劝阻、制止；
分句明示条件·完整前件与行权分支
-/
def check_98953e5f8e97_56 : Rule :=
  ⟨"违反本条例规定，在自然保护区不服从自然保护区管理机构管理的", "自然保护区管理机构有权予以劝阻、制止", .right⟩
theorem rule_98953e5f8e97_56 (e : Evidence) :
    applyRule check_98953e5f8e97_56 e = result check_98953e5f8e97_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98953e5f8e97_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98953e5f8e97_56.response = .yes :=
  triggered_iff check_98953e5f8e97_56 e
example : tests check_98953e5f8e97_56 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
