import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第五十三条（节选）　代表在全体会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_f5f90def05f0_53 : Rule :=
  ⟨"代表在全体会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_f5f90def05f0_53 (e : Evidence) :
    (review check_f5f90def05f0_53 e = .missing ∨ review check_f5f90def05f0_53 e = .prohibited) ↔
    conflict check_f5f90def05f0_53 e := conflict_iff check_f5f90def05f0_53 e
example : tests check_f5f90def05f0_53 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第二十条（节选）　因物业买受人原因未能按时完成交付的，前期物业服务费应当自通知办理交付手续的次月起由物业买受人支付。
条件与规范方向核对
-/
def check_8b1d0031dabf_20 : Rule :=
  ⟨"因物业买受人原因未能按时完成交付", .condition, "前期物业服务费", .duty, "自通知办理交付手续的次月起由物业买受人支付"⟩
theorem rule_8b1d0031dabf_20 (e : Evidence) :
    (review check_8b1d0031dabf_20 e = .missing ∨ review check_8b1d0031dabf_20 e = .prohibited) ↔
    conflict check_8b1d0031dabf_20 e := conflict_iff check_8b1d0031dabf_20 e
example : tests check_8b1d0031dabf_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第十三条（节选）　经营者停业、歇业的，应当凭市客运出租汽车管理机构的证明，到有关部门办理相关手续并缴回有关证照。
条件与规范方向核对
-/
def check_0c7313950453_13 : Rule :=
  ⟨"经营者停业、歇业", .condition, "", .duty, "凭市客运出租汽车管理机构的证明，到有关部门办理相关手续并缴回有关证照"⟩
theorem rule_0c7313950453_13 (e : Evidence) :
    (review check_0c7313950453_13 e = .missing ∨ review check_0c7313950453_13 e = .prohibited) ↔
    conflict check_0c7313950453_13 e := conflict_iff check_0c7313950453_13 e
example : tests check_0c7313950453_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第四十五条（节选）　抵押人到期未能履行债务或抵押期间宣告解散、破产或者抵押人死亡且无继承人的，抵押权人有权依照法律、法规和抵押合同的约定处分抵押财产。
条件与规范方向核对
-/
def check_a7efacf4f037_45 : Rule :=
  ⟨"抵押人到期未能履行债务或抵押期间宣告解散、破产或者抵押人死亡且无继承人", .condition, "抵押权人", .right, "依照法律、法规和抵押合同的约定处分抵押财产"⟩
theorem rule_a7efacf4f037_45 (e : Evidence) :
    (review check_a7efacf4f037_45 e = .missing ∨ review check_a7efacf4f037_45 e = .prohibited) ↔
    conflict check_a7efacf4f037_45 e := conflict_iff check_a7efacf4f037_45 e
example : tests check_a7efacf4f037_45 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五十三条（节选）　因住宅买卖涉及划拨土地使用权转移的，购房者应当到自然资源主管部门补办土地使用权出让或者租赁手续。
条件与规范方向核对
-/
def check_a7efacf4f037_53 : Rule :=
  ⟨"因住宅买卖涉及划拨土地使用权转移", .condition, "购房者", .duty, "到自然资源主管部门补办土地使用权出让或者租赁手续"⟩
theorem rule_a7efacf4f037_53 (e : Evidence) :
    (review check_a7efacf4f037_53 e = .missing ∨ review check_a7efacf4f037_53 e = .prohibited) ↔
    conflict check_a7efacf4f037_53 e := conflict_iff check_a7efacf4f037_53 e
example : tests check_a7efacf4f037_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十条（节选）　无法实施原址保护，需要迁移异地保护的，应当报市人民政府工业和信息化主管部门审查，经市人民政府批准后实施。
条件与规范方向核对
-/
def check_a215fae0fbd1_20 : Rule :=
  ⟨"无法实施原址保护，需要迁移异地保护", .condition, "", .duty, "报市人民政府工业和信息化主管部门审查，经市人民政府批准后实施"⟩
theorem rule_a215fae0fbd1_20 (e : Evidence) :
    (review check_a215fae0fbd1_20 e = .missing ∨ review check_a215fae0fbd1_20 e = .prohibited) ↔
    conflict check_a215fae0fbd1_20 e := conflict_iff check_a215fae0fbd1_20 e
example : tests check_a215fae0fbd1_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第二十八条（节选）　依照生效的法律文书或者行政决定申请转移登记，原权利人拒不提交原房屋权属证书的，权利承受人应当先申请登记机关公告其作废。
条件与规范方向核对
-/
def check_eb81c31c59b4_28 : Rule :=
  ⟨"依照生效的法律文书或者行政决定申请转移登记，原权利人拒不提交原房屋权属证书", .condition, "权利承受人", .duty, "先申请登记机关公告其作废"⟩
theorem rule_eb81c31c59b4_28 (e : Evidence) :
    (review check_eb81c31c59b4_28 e = .missing ∨ review check_eb81c31c59b4_28 e = .prohibited) ↔
    conflict check_eb81c31c59b4_28 e := conflict_iff check_eb81c31c59b4_28 e
example : tests check_eb81c31c59b4_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第四十二条（节选）　司法机关、行政机关对房屋权属进行部分查封的，查封范围应当按套或者有明确具体的房屋权属界线，符合房屋权属登记要求，并且提供房屋面积测绘资料。
条件与规范方向核对
-/
def check_eb81c31c59b4_42 : Rule :=
  ⟨"司法机关、行政机关对房屋权属进行部分查封", .condition, "查封范围", .duty, "按套或者有明确具体的房屋权属界线，符合房屋权属登记要求，并且提供房屋面积测绘资料"⟩
theorem rule_eb81c31c59b4_42 (e : Evidence) :
    (review check_eb81c31c59b4_42 e = .missing ∨ review check_eb81c31c59b4_42 e = .prohibited) ↔
    conflict check_eb81c31c59b4_42 e := conflict_iff check_eb81c31c59b4_42 e
example : tests check_eb81c31c59b4_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第二十七条（节选）　对未取得相关证件运输木材或者树木的，木材检查站有权扣押所运木材或者树木。
条件与规范方向核对
-/
def check_ccb04b3dc651_27 : Rule :=
  ⟨"对未取得相关证件运输木材或者树木", .condition, "木材检查站", .right, "扣押所运木材或者树木"⟩
theorem rule_ccb04b3dc651_27 (e : Evidence) :
    (review check_ccb04b3dc651_27 e = .missing ∨ review check_ccb04b3dc651_27 e = .prohibited) ↔
    conflict check_ccb04b3dc651_27 e := conflict_iff check_ccb04b3dc651_27 e
example : tests check_ccb04b3dc651_27 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十三条（节选）　在河道内设置和扩大排污口的，排污单位在向生态环境部门申报前，应当征得河道主管部门的同意。
事项发生阶段核对
-/
def check_1730cf77969b_23 : Rule :=
  ⟨"在河道内设置和扩大排污口的，排污单位在向生态环境部门申报", .before, "", .duty, "征得河道主管部门的同意"⟩
theorem rule_1730cf77969b_23 (e : Evidence) :
    (review check_1730cf77969b_23 e = .missing ∨ review check_1730cf77969b_23 e = .prohibited) ↔
    conflict check_1730cf77969b_23 e := conflict_iff check_1730cf77969b_23 e
example : tests check_1730cf77969b_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十二条（节选）　收缴单位或者代交单位不向商品房购买人出具物业专项维修资金专用票据的，商品房买受人有权拒缴。
条件与规范方向核对
-/
def check_eb7a7c354e0f_72 : Rule :=
  ⟨"收缴单位或者代交单位不向商品房购买人出具物业专项维修资金专用票据", .condition, "商品房买受人", .right, "拒缴"⟩
theorem rule_eb7a7c354e0f_72 (e : Evidence) :
    (review check_eb7a7c354e0f_72 e = .missing ∨ review check_eb7a7c354e0f_72 e = .prohibited) ↔
    conflict check_eb7a7c354e0f_72 e := conflict_iff check_eb7a7c354e0f_72 e
example : tests check_eb7a7c354e0f_72 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第十九条（节选）　自监督检验合格之日起超过国家规定使用年限的，电梯使用单位应当根据电梯运行的实际状况或者电梯维护保养单位的建议，经电梯所有人同意，增加维护保养频次和维护保养项目。
条件与规范方向核对
-/
def check_757531087719_19 : Rule :=
  ⟨"自监督检验合格之日起超过国家规定使用年限", .condition, "电梯使用单位", .duty, "根据电梯运行的实际状况或者电梯维护保养单位的建议，经电梯所有人同意，增加维护保养频次和维护保养项目"⟩
theorem rule_757531087719_19 (e : Evidence) :
    (review check_757531087719_19 e = .missing ∨ review check_757531087719_19 e = .prohibited) ↔
    conflict check_757531087719_19 e := conflict_iff check_757531087719_19 e
example : tests check_757531087719_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
