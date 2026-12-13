import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第四十五条（节选）　违反本条例规定，未取得省级保健用品行政主管部门核发的保健用品生产批准证明文件的，生产经营者对其销售的产品声称具有特定保健功效或者以保健用品名义销售的，由县级以上食品药品监督管理部门责令停止生产、销售，没收违法产品和违法所得，处违法产品货值金额50％以上三倍以下的罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_96f5d98f296a_45 : Rule :=
  ⟨"违反本条例规定，未取得省级保健用品行政主管部门核发的保健用品生产批准证明文件的，生产经营者对其销售的产品声称具有特定保健功效或者以保健用品名义销售的", "由县级以上食品药品监督管理部门责令停止生产、销售，没收违法产品和违法所得，处违法产品货值金额50％以上三倍以下的罚款", .assignment⟩
theorem rule_96f5d98f296a_45 (e : Evidence) :
    applyRule check_96f5d98f296a_45 e = result check_96f5d98f296a_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96f5d98f296a_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96f5d98f296a_45.response = .yes :=
  triggered_iff check_96f5d98f296a_45 e
example : tests check_96f5d98f296a_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第五十六条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予治安处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ea4629deffd2_56 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法给予治安处罚", .assignment⟩
theorem rule_ea4629deffd2_56 (e : Evidence) :
    applyRule check_ea4629deffd2_56 e = result check_ea4629deffd2_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea4629deffd2_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea4629deffd2_56.response = .yes :=
  triggered_iff check_ea4629deffd2_56 e
example : tests check_ea4629deffd2_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二十六条（节选）　违反治安管理法律、法规规定的，由公安机关依法给予行政处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c41f018e438d_26 : Rule :=
  ⟨"违反治安管理法律、法规规定的", "由公安机关依法给予行政处罚", .assignment⟩
theorem rule_c41f018e438d_26 (e : Evidence) :
    applyRule check_c41f018e438d_26 e = result check_c41f018e438d_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c41f018e438d_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c41f018e438d_26.response = .yes :=
  triggered_iff check_c41f018e438d_26 e
example : tests check_c41f018e438d_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十条（节选）　旅馆、宾馆、酒店以及其他提供住宿服务的经营者接待未成年人入住，或者接待未成年人和成年人共同入住时，应当查验入住未成年人身份证件，询问未成年人的父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并按照规定做好信息登记、报送、安全巡查和访客管理等。
条件或办理时点对应的完整前件与应办分支
-/
def check_22c5cd8c48b6_30 : Rule :=
  ⟨"旅馆、宾馆、酒店以及其他提供住宿服务的经营者接待未成年人入住，或者接待未成年人和成年人共同入住时", "应当查验入住未成年人身份证件，询问未成年人的父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并按照规定做好信息登记、报送、安全巡查和访客管理等", .duty⟩
theorem rule_22c5cd8c48b6_30 (e : Evidence) :
    applyRule check_22c5cd8c48b6_30 e = result check_22c5cd8c48b6_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22c5cd8c48b6_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22c5cd8c48b6_30.response = .yes :=
  triggered_iff check_22c5cd8c48b6_30 e
example : tests check_22c5cd8c48b6_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第八条（节选）　符合规定的，由本人户籍所在地的县（市、区）残疾人联合会免费发放残疾人证。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_bed25dc007e5_8 : Rule :=
  ⟨"符合规定的", "由本人户籍所在地的县（市、区）残疾人联合会免费发放残疾人证", .assignment⟩
theorem rule_bed25dc007e5_8 (e : Evidence) :
    applyRule check_bed25dc007e5_8 e = result check_bed25dc007e5_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bed25dc007e5_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bed25dc007e5_8.response = .yes :=
  triggered_iff check_bed25dc007e5_8 e
example : tests check_bed25dc007e5_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第二十四条（节选）　对不符合规定的，有权拒领拒收。
条件或办理时点对应的完整前件与行权分支
-/
def check_ab29e1352fde_24 : Rule :=
  ⟨"对不符合规定的", "有权拒领拒收", .right⟩
theorem rule_ab29e1352fde_24 (e : Evidence) :
    applyRule check_ab29e1352fde_24 e = result check_ab29e1352fde_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ab29e1352fde_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ab29e1352fde_24.response = .yes :=
  triggered_iff check_ab29e1352fde_24 e
example : tests check_ab29e1352fde_24 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第三十四条（节选）　在户籍所在地以外的现居住地居住半年以上，有合法职业或者稳定住所的，可以在现居住地接受社区戒毒、社区康复。
条件或办理时点对应的完整前件与可选分支
-/
def check_22c99d627fbe_34 : Rule :=
  ⟨"在户籍所在地以外的现居住地居住半年以上，有合法职业或者稳定住所的", "可以在现居住地接受社区戒毒、社区康复", .option⟩
theorem rule_22c99d627fbe_34 (e : Evidence) :
    applyRule check_22c99d627fbe_34 e = result check_22c99d627fbe_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22c99d627fbe_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22c99d627fbe_34.response = .yes :=
  triggered_iff check_22c99d627fbe_34 e
example : tests check_22c99d627fbe_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第八十九条（节选）　违反机动车停放或者临时停车规定，驾驶人不在现场或者虽在现场但拒绝立即驶离的，由县级以上公安机关交通管理部门处一百元罚款，并可以将机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d4eb0b0ee6bd_89 : Rule :=
  ⟨"违反机动车停放或者临时停车规定，驾驶人不在现场或者虽在现场但拒绝立即驶离的", "由县级以上公安机关交通管理部门处一百元罚款，并可以将机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放", .assignment⟩
theorem rule_d4eb0b0ee6bd_89 (e : Evidence) :
    applyRule check_d4eb0b0ee6bd_89 e = result check_d4eb0b0ee6bd_89.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4eb0b0ee6bd_89.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4eb0b0ee6bd_89.response = .yes :=
  triggered_iff check_d4eb0b0ee6bd_89 e
example : tests check_d4eb0b0ee6bd_89 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第五条（节选）　游行、示威路线经过两个以上县（市、区）的，由所经过的县（市、区）公安机关的共同上一级公安机关主管。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a67d45cffd37_5 : Rule :=
  ⟨"游行、示威路线经过两个以上县（市、区）的", "由所经过的县（市、区）公安机关的共同上一级公安机关主管", .assignment⟩
theorem rule_a67d45cffd37_5 (e : Evidence) :
    applyRule check_a67d45cffd37_5 e = result check_a67d45cffd37_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a67d45cffd37_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a67d45cffd37_5.response = .yes :=
  triggered_iff check_a67d45cffd37_5 e
example : tests check_a67d45cffd37_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第十五条（节选）　游行在行进中遇有不可预料的情况，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线。
条件或办理时点对应的完整前件与行权分支
-/
def check_a67d45cffd37_15 : Rule :=
  ⟨"游行在行进中遇有不可预料的情况，不能按照许可的路线行进时", "人民警察现场负责人有权改变游行队伍的行进路线", .right⟩
theorem rule_a67d45cffd37_15 (e : Evidence) :
    applyRule check_a67d45cffd37_15 e = result check_a67d45cffd37_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a67d45cffd37_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a67d45cffd37_15.response = .yes :=
  triggered_iff check_a67d45cffd37_15 e
example : tests check_a67d45cffd37_15 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十六条（节选）　逾期不处理的，由县级林检机构代为处理，所需费用由受检单位或者个人承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c71534bd0c83_26 : Rule :=
  ⟨"逾期不处理的", "由县级林检机构代为处理，所需费用由受检单位或者个人承担", .assignment⟩
theorem rule_c71534bd0c83_26 (e : Evidence) :
    applyRule check_c71534bd0c83_26 e = result check_c71534bd0c83_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c71534bd0c83_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c71534bd0c83_26.response = .yes :=
  triggered_iff check_c71534bd0c83_26 e
example : tests check_c71534bd0c83_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十九条（节选）　水土保持设施属于国家所有的，在单位、集体经济组织或者个人使用土地范围内，由使用权人承担管护责任；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_882d21ad74e2_29 : Rule :=
  ⟨"水土保持设施属于国家所有的，在单位、集体经济组织或者个人使用土地范围内", "由使用权人承担管护责任", .assignment⟩
theorem rule_882d21ad74e2_29 (e : Evidence) :
    applyRule check_882d21ad74e2_29 e = result check_882d21ad74e2_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_882d21ad74e2_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_882d21ad74e2_29.response = .yes :=
  triggered_iff check_882d21ad74e2_29 e
example : tests check_882d21ad74e2_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第三十二条（节选）　违反本条例第二十四条第一、第二款，生产不合格的卫生杀灭病媒生物药品的，由县级以上质量监督行政主管部门根据有关产品质量的法律、法规予以处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ac633ebc2004_32 : Rule :=
  ⟨"违反本条例第二十四条第一、第二款，生产不合格的卫生杀灭病媒生物药品的", "由县级以上质量监督行政主管部门根据有关产品质量的法律、法规予以处罚", .assignment⟩
theorem rule_ac633ebc2004_32 (e : Evidence) :
    applyRule check_ac633ebc2004_32 e = result check_ac633ebc2004_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ac633ebc2004_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ac633ebc2004_32.response = .yes :=
  triggered_iff check_ac633ebc2004_32 e
example : tests check_ac633ebc2004_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第四十二条（节选）　情节严重的，由发证机关吊销《计量认证合格证书》、资质确认证书。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_de5a51cdc7f9_42 : Rule :=
  ⟨"情节严重的", "由发证机关吊销《计量认证合格证书》、资质确认证书", .assignment⟩
theorem rule_de5a51cdc7f9_42 (e : Evidence) :
    applyRule check_de5a51cdc7f9_42 e = result check_de5a51cdc7f9_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de5a51cdc7f9_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de5a51cdc7f9_42.response = .yes :=
  triggered_iff check_de5a51cdc7f9_42 e
example : tests check_de5a51cdc7f9_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十六条（节选）　对信件以外的邮件、快件，工作人员收寄时当场验视内件，用户拒绝验视的，不予收寄。
条件或办理时点对应的完整前件与排除分支
-/
def check_1dd78c77459d_46 : Rule :=
  ⟨"对信件以外的邮件、快件，工作人员收寄时当场验视内件，用户拒绝验视的", "不予收寄", .exclusion⟩
theorem rule_1dd78c77459d_46 (e : Evidence) :
    applyRule check_1dd78c77459d_46 e = result check_1dd78c77459d_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1dd78c77459d_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1dd78c77459d_46.response = .yes :=
  triggered_iff check_1dd78c77459d_46 e
example : tests check_1dd78c77459d_46 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
