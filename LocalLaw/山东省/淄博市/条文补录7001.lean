import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第二十三条（节选）　车辆在运行中出现故障不能营运时，驾驶员、乘务员应当向乘客说明原因，安排乘客免费改乘下一班次车辆或者全额退还票款。
事项发生阶段核对
-/
def check_84ff438e164a_23 : Rule :=
  ⟨"车辆在运行中出现故障不能营运", .during, "驾驶员、乘务员", .duty, "向乘客说明原因，安排乘客免费改乘下一班次车辆或者全额退还票款"⟩
theorem rule_84ff438e164a_23 (e : Evidence) :
    (review check_84ff438e164a_23 e = .missing ∨ review check_84ff438e164a_23 e = .prohibited) ↔
    conflict check_84ff438e164a_23 e := conflict_iff check_84ff438e164a_23 e
example : tests check_84ff438e164a_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第三十一条（节选）　确需拆除、迁移的，建设单位应当事先提出拆除、迁移方案，报行政审批服务部门批准后方可实施，并依法进行重建或者给予补偿。
条件与规范方向核对
-/
def check_a8d377d02356_31 : Rule :=
  ⟨"确需拆除、迁移", .condition, "建设单位", .duty, "事先提出拆除、迁移方案，报行政审批服务部门批准后方可实施，并依法进行重建或者给予补偿"⟩
theorem rule_a8d377d02356_31 (e : Evidence) :
    (review check_a8d377d02356_31 e = .missing ∨ review check_a8d377d02356_31 e = .prohibited) ↔
    conflict check_a8d377d02356_31 e := conflict_iff check_a8d377d02356_31 e
example : tests check_a8d377d02356_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十九条（节选）　房地产开发企业和商品房承销机构在销售场所设置沙盘模型的，沙盘模型应当与经审定的建设工程设计方案一致。
条件与规范方向核对
-/
def check_a18af50f8859_39 : Rule :=
  ⟨"房地产开发企业和商品房承销机构在销售场所设置沙盘模型", .condition, "沙盘模型", .duty, "与经审定的建设工程设计方案一致"⟩
theorem rule_a18af50f8859_39 (e : Evidence) :
    (review check_a18af50f8859_39 e = .missing ∨ review check_a18af50f8859_39 e = .prohibited) ↔
    conflict check_a18af50f8859_39 e := conflict_iff check_a18af50f8859_39 e
example : tests check_a18af50f8859_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第十七条（节选）　在林地内采石、挖沙、取土的，必须经区、县以上林业行政主管部门批准，方可按照规定办理其他手续。
条件与规范方向核对
-/
def check_bba5986f57b5_17 : Rule :=
  ⟨"在林地内采石、挖沙、取土", .condition, "", .duty, "经区、县以上林业行政主管部门批准，方可按照规定办理其他手续"⟩
theorem rule_bba5986f57b5_17 (e : Evidence) :
    (review check_bba5986f57b5_17 e = .missing ∨ review check_bba5986f57b5_17 e = .prohibited) ↔
    conflict check_bba5986f57b5_17 e := conflict_iff check_bba5986f57b5_17 e
example : tests check_bba5986f57b5_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十八条（节选）　违反本规定第八条规定，给当事人造成损失的，应当承担赔偿责任。
条件与规范方向核对
-/
def check_cf3ea7570375_18 : Rule :=
  ⟨"违反本规定第八条规定，给当事人造成损失", .condition, "", .duty, "承担赔偿责任"⟩
theorem rule_cf3ea7570375_18 (e : Evidence) :
    (review check_cf3ea7570375_18 e = .missing ∨ review check_cf3ea7570375_18 e = .prohibited) ↔
    conflict check_cf3ea7570375_18 e := conflict_iff check_cf3ea7570375_18 e
example : tests check_cf3ea7570375_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第十七条（节选）　烟草专卖行政主管部门对依法登记保存的烟草专卖品，当事人无正当理由，经两次书面通知或者自公告通知之日起满六十日仍不接受调查处理的，可以依法予以没收。
条件与规范方向核对
-/
def check_15b5ac0d291c_17 : Rule :=
  ⟨"烟草专卖行政主管部门对依法登记保存的烟草专卖品，当事人无正当理由，经两次书面通知或者自公告通知之日起满六十日仍不接受调查处理", .condition, "", .option, "依法予以没收"⟩
theorem rule_15b5ac0d291c_17 (e : Evidence) :
    (review check_15b5ac0d291c_17 e = .missing ∨ review check_15b5ac0d291c_17 e = .prohibited) ↔
    conflict check_15b5ac0d291c_17 e := conflict_iff check_15b5ac0d291c_17 e
example : tests check_15b5ac0d291c_17 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第五十八条（节选）　物业服务人违反规定及物业服务合同，擅自扩大收费范围、提高收费标准、重复收费的，业主委员会或者业主有权拒绝。
条件与规范方向核对
-/
def check_a19fcb1ab656_58 : Rule :=
  ⟨"物业服务人违反规定及物业服务合同，擅自扩大收费范围、提高收费标准、重复收费", .condition, "业主委员会或者业主", .right, "拒绝"⟩
theorem rule_a19fcb1ab656_58 (e : Evidence) :
    (review check_a19fcb1ab656_58 e = .missing ∨ review check_a19fcb1ab656_58 e = .prohibited) ↔
    conflict check_a19fcb1ab656_58 e := conflict_iff check_a19fcb1ab656_58 e
example : tests check_a19fcb1ab656_58 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第二十七条（节选）　因非法扣押生猪或者生猪产品，给货主造成经济损失的，应当依法赔偿。
条件与规范方向核对
-/
def check_6c90f1998add_27 : Rule :=
  ⟨"因非法扣押生猪或者生猪产品，给货主造成经济损失", .condition, "", .duty, "依法赔偿"⟩
theorem rule_6c90f1998add_27 (e : Evidence) :
    (review check_6c90f1998add_27 e = .missing ∨ review check_6c90f1998add_27 e = .prohibited) ↔
    conflict check_6c90f1998add_27 e := conflict_iff check_6c90f1998add_27 e
example : tests check_6c90f1998add_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
