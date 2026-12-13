import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十二条（节选）　由常委会任命的国家机关工作人员调任新职、退休的，应当提请常委会免职；
条件与行为同案核对
-/
def check_5b669e38535e_12 : Rule :=
  ⟨"由常委会任命的国家机关工作人员调任新职、退休", .condition, .duty, "提请常委会免职"⟩
theorem rule_5b669e38535e_12 (e : Evidence) :
    review check_5b669e38535e_12 e = present check_5b669e38535e_12.mode ↔ matched check_5b669e38535e_12 e :=
  present_iff check_5b669e38535e_12 e
example : tests check_5b669e38535e_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第二十二条（节选）　给用能单位和个人造成损失的，应当赔偿损失；
条件与行为同案核对
-/
def check_81c1f7a66fad_22 : Rule :=
  ⟨"给用能单位和个人造成损失", .condition, .duty, "赔偿损失"⟩
theorem rule_81c1f7a66fad_22 (e : Evidence) :
    review check_81c1f7a66fad_22 e = present check_81c1f7a66fad_22.mode ↔ matched check_81c1f7a66fad_22 e :=
  present_iff check_81c1f7a66fad_22 e
example : tests check_81c1f7a66fad_22 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十五条（节选）　对不属于本部门职责范围的，应当及时移交相关部门依法查处。
条件与行为同案核对
-/
def check_84cb87b14cc1_35 : Rule :=
  ⟨"对不属于本部门职责范围", .condition, .duty, "及时移交相关部门依法查处"⟩
theorem rule_84cb87b14cc1_35 (e : Evidence) :
    review check_84cb87b14cc1_35 e = present check_84cb87b14cc1_35.mode ↔ matched check_84cb87b14cc1_35 e :=
  present_iff check_84cb87b14cc1_35 e
example : tests check_84cb87b14cc1_35 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十七条（节选）　有效期届满需要延续的，应当在届满三十日前依照有关规定向自治区人民政府司法行政部门申请。
条件与行为同案核对
-/
def check_31a6894971ec_17 : Rule :=
  ⟨"有效期届满需要延续", .condition, .duty, "在届满三十日前依照有关规定向自治区人民政府司法行政部门申请"⟩
theorem rule_31a6894971ec_17 (e : Evidence) :
    review check_31a6894971ec_17 e = present check_31a6894971ec_17.mode ↔ matched check_31a6894971ec_17 e :=
  present_iff check_31a6894971ec_17 e
example : tests check_31a6894971ec_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十四条（节选）　不具备安全生产条件的，不得从事生产经营活动。
条件与行为同案核对
-/
def check_5a84430c13b4_14 : Rule :=
  ⟨"不具备安全生产条件", .condition, .ban, "从事生产经营活动"⟩
theorem rule_5a84430c13b4_14 (e : Evidence) :
    review check_5a84430c13b4_14 e = present check_5a84430c13b4_14.mode ↔ matched check_5a84430c13b4_14 e :=
  present_iff check_5a84430c13b4_14 e
example : tests check_5a84430c13b4_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .prohibited, .prohibited,
     .prohibited, .prohibited, .prohibited] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十六条（节选）　修改涉及总体规划强制性内容的，应当先向原审批机关提出专题报告，
条件与行为同案核对
-/
def check_eb01f3285929_16 : Rule :=
  ⟨"修改涉及总体规划强制性内容", .condition, .duty, "先向原审批机关提出专题报告"⟩
theorem rule_eb01f3285929_16 (e : Evidence) :
    review check_eb01f3285929_16 e = present check_eb01f3285929_16.mode ↔ matched check_eb01f3285929_16 e :=
  present_iff check_eb01f3285929_16 e
example : tests check_eb01f3285929_16 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十一条（节选）　改变国家所有的林地使用权或者集体所有的林地权属，但不改变林地用途的，应当办理变更登记手续，
条件与行为同案核对
-/
def check_62b6d113b4d1_11 : Rule :=
  ⟨"改变国家所有的林地使用权或者集体所有的林地权属，但不改变林地用途", .condition, .duty, "办理变更登记手续"⟩
theorem rule_62b6d113b4d1_11 (e : Evidence) :
    review check_62b6d113b4d1_11 e = present check_62b6d113b4d1_11.mode ↔ matched check_62b6d113b4d1_11 e :=
  present_iff check_62b6d113b4d1_11 e
example : tests check_62b6d113b4d1_11 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十五条（节选）　基层群众性自治组织、公益活动举办单位和公共服务机构开展公益活动，需要志愿者提供志愿服务的，可以与志愿服务组织合作，
条件与行为同案核对
-/
def check_36cb7aec25a5_25 : Rule :=
  ⟨"基层群众性自治组织、公益活动举办单位和公共服务机构开展公益活动，需要志愿者提供志愿服务", .condition, .option, "与志愿服务组织合作"⟩
theorem rule_36cb7aec25a5_25 (e : Evidence) :
    review check_36cb7aec25a5_25 e = present check_36cb7aec25a5_25.mode ↔ matched check_36cb7aec25a5_25 e :=
  present_iff check_36cb7aec25a5_25 e
example : tests check_36cb7aec25a5_25 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十二条（节选）　没有法律、法规依据的，不得减损投资者的合法权益或者增加其义务，
条件与行为同案核对
-/
def check_589507efeda6_32 : Rule :=
  ⟨"没有法律、法规依据", .condition, .ban, "减损投资者的合法权益或者增加其义务"⟩
theorem rule_589507efeda6_32 (e : Evidence) :
    review check_589507efeda6_32 e = present check_589507efeda6_32.mode ↔ matched check_589507efeda6_32 e :=
  present_iff check_589507efeda6_32 e
example : tests check_589507efeda6_32 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .prohibited, .prohibited,
     .prohibited, .prohibited, .prohibited] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十八条（节选）　造成损失的，应当依法赔偿损失。
条件与行为同案核对
-/
def check_1b91ffc9bf2c_28 : Rule :=
  ⟨"造成损失", .condition, .duty, "依法赔偿损失"⟩
theorem rule_1b91ffc9bf2c_28 (e : Evidence) :
    review check_1b91ffc9bf2c_28 e = present check_1b91ffc9bf2c_28.mode ↔ matched check_1b91ffc9bf2c_28 e :=
  present_iff check_1b91ffc9bf2c_28 e
example : tests check_1b91ffc9bf2c_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十五条（节选）　海域使用权依法转让、抵押、出租、继承、赠予的，应当向原不动产登记机构办理变更、抵押等相关登记手续，
条件与行为同案核对
-/
def check_ed6d36e39005_35 : Rule :=
  ⟨"海域使用权依法转让、抵押、出租、继承、赠予", .condition, .duty, "向原不动产登记机构办理变更、抵押等相关登记手续"⟩
theorem rule_ed6d36e39005_35 (e : Evidence) :
    review check_ed6d36e39005_35 e = present check_ed6d36e39005_35.mode ↔ matched check_ed6d36e39005_35 e :=
  present_iff check_ed6d36e39005_35 e
example : tests check_ed6d36e39005_35 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十七条（节选）　不属于本部门职责范围的，应当及时通知并转交有监督管理权的部门调查处理，
条件与行为同案核对
-/
def check_14f0bb271a82_17 : Rule :=
  ⟨"不属于本部门职责范围", .condition, .duty, "及时通知并转交有监督管理权的部门调查处理"⟩
theorem rule_14f0bb271a82_17 (e : Evidence) :
    review check_14f0bb271a82_17 e = present check_14f0bb271a82_17.mode ↔ matched check_14f0bb271a82_17 e :=
  present_iff check_14f0bb271a82_17 e
example : tests check_14f0bb271a82_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三十四条（节选）　给国家、单位和个人造成损失的，应当依法赔偿损失。
条件与行为同案核对
-/
def check_14f0bb271a82_34 : Rule :=
  ⟨"给国家、单位和个人造成损失", .condition, .duty, "依法赔偿损失"⟩
theorem rule_14f0bb271a82_34 (e : Evidence) :
    review check_14f0bb271a82_34 e = present check_14f0bb271a82_34.mode ↔ matched check_14f0bb271a82_34 e :=
  present_iff check_14f0bb271a82_34 e
example : tests check_14f0bb271a82_34 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十六条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织作出认定严重失信主体决定前，应当书面告知当事人作出决定的事由、依据及其享有的权利；
参照事件与行动次序核对
-/
def check_c7b050c547da_46 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织作出认定严重失信主体决定", .before, .duty, "书面告知当事人作出决定的事由、依据及其享有的权利"⟩
theorem rule_c7b050c547da_46 (e : Evidence) :
    review check_c7b050c547da_46 e = present check_c7b050c547da_46.mode ↔ matched check_c7b050c547da_46 e :=
  present_iff check_c7b050c547da_46 e
example : tests check_c7b050c547da_46 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十一条（节选）　商品现场交易计量时，应当明示计量操作过程和计量器具显示的示值，
参照事件与行动次序核对
-/
def check_0e9ac936dafa_21 : Rule :=
  ⟨"商品现场交易计量", .during, .duty, "明示计量操作过程和计量器具显示的示值"⟩
theorem rule_0e9ac936dafa_21 (e : Evidence) :
    review check_0e9ac936dafa_21 e = present check_0e9ac936dafa_21.mode ↔ matched check_0e9ac936dafa_21 e :=
  present_iff check_0e9ac936dafa_21 e
example : tests check_0e9ac936dafa_21 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十七条（节选）　快递服务组织接受网络购物、电视购物和邮购等经营者的委托，提供快递服务的，应当与经营者签订协议；
条件与行为同案核对
-/
def check_395b168e7eb3_27 : Rule :=
  ⟨"快递服务组织接受网络购物、电视购物和邮购等经营者的委托，提供快递服务", .condition, .duty, "与经营者签订协议"⟩
theorem rule_395b168e7eb3_27 (e : Evidence) :
    review check_395b168e7eb3_27 e = present check_395b168e7eb3_27.mode ↔ matched check_395b168e7eb3_27 e :=
  present_iff check_395b168e7eb3_27 e
example : tests check_395b168e7eb3_27 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十九条（节选）　不属于职责范围内的，应当及时通报铁路运输企业或者铁路监督管理机构依法处理。
条件与行为同案核对
-/
def check_2defe9659d0d_19 : Rule :=
  ⟨"不属于职责范围内", .condition, .duty, "及时通报铁路运输企业或者铁路监督管理机构依法处理"⟩
theorem rule_2defe9659d0d_19 (e : Evidence) :
    review check_2defe9659d0d_19 e = present check_2defe9659d0d_19.mode ↔ matched check_2defe9659d0d_19 e :=
  present_iff check_2defe9659d0d_19 e
example : tests check_2defe9659d0d_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
