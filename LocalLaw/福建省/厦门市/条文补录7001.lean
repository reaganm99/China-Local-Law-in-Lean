import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三十五条（节选）　建设工程发包人未按照合同约定结清工程款，致使承包人拖欠劳动者工资的，劳动和社会保障行政部门可以责令发包人先予支付劳动者工资。
条件与规范方向核对
-/
def check_6a04c9e59538_35 : Rule :=
  ⟨"建设工程发包人未按照合同约定结清工程款，致使承包人拖欠劳动者工资", .condition, "劳动和社会保障行政部门", .option, "责令发包人先予支付劳动者工资"⟩
theorem rule_6a04c9e59538_35 (e : Evidence) :
    (review check_6a04c9e59538_35 e = .missing ∨ review check_6a04c9e59538_35 e = .prohibited) ↔
    conflict check_6a04c9e59538_35 e := conflict_iff check_6a04c9e59538_35 e
example : tests check_6a04c9e59538_35 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第三十条（节选）　产生者自行处理餐厨垃圾的，其处理方法、处理设施应当符合相应标准。
条件与规范方向核对
-/
def check_d60bbb56fa37_30 : Rule :=
  ⟨"产生者自行处理餐厨垃圾", .condition, "其处理方法、处理设施", .duty, "符合相应标准"⟩
theorem rule_d60bbb56fa37_30 (e : Evidence) :
    (review check_d60bbb56fa37_30 e = .missing ∨ review check_d60bbb56fa37_30 e = .prohibited) ↔
    conflict check_d60bbb56fa37_30 e := conflict_iff check_d60bbb56fa37_30 e
example : tests check_d60bbb56fa37_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第二十五条（节选）　归侨、侨眷为本市引进资金、人才、先进技术和设备，开拓国际市场，开展经贸活动，资助兴办社会公益事业等贡献突出的，应当予表彰和奖励。
条件与规范方向核对
-/
def check_7d9ddf058f06_25 : Rule :=
  ⟨"归侨、侨眷为本市引进资金、人才、先进技术和设备，开拓国际市场，开展经贸活动，资助兴办社会公益事业等贡献突出", .condition, "", .duty, "予表彰和奖励"⟩
theorem rule_7d9ddf058f06_25 (e : Evidence) :
    (review check_7d9ddf058f06_25 e = .missing ∨ review check_7d9ddf058f06_25 e = .prohibited) ↔
    conflict check_7d9ddf058f06_25 e := conflict_iff check_7d9ddf058f06_25 e
example : tests check_7d9ddf058f06_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二十五条（节选）　单位或者个人违反法律、法规规定造成生态环境损害的，市人民政府或者其指定的部门有权按照相关规定要求其承担生态环境损害赔偿责任。
条件与规范方向核对
-/
def check_993539fdd7ec_25 : Rule :=
  ⟨"单位或者个人违反法律、法规规定造成生态环境损害", .condition, "市人民政府或者其指定的部门", .right, "按照相关规定要求其承担生态环境损害赔偿责任"⟩
theorem rule_993539fdd7ec_25 (e : Evidence) :
    (review check_993539fdd7ec_25 e = .missing ∨ review check_993539fdd7ec_25 e = .prohibited) ↔
    conflict check_993539fdd7ec_25 e := conflict_iff check_993539fdd7ec_25 e
example : tests check_993539fdd7ec_25 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第四十五条（节选）　按照本条例第四十一条、第四十二条、第四十三条、第四十四条规定，取消申请轮候资格或者收回房屋的，以及在信用档案中有不诚信记载且情节严重的，申请家庭五年内不得再申请社会保障性住房。
条件与规范方向核对
-/
def check_8714938a5e45_45 : Rule :=
  ⟨"按照本条例第四十一条、第四十二条、第四十三条、第四十四条规定，取消申请轮候资格或者收回房屋的，以及在信用档案中有不诚信记载且情节严重", .condition, "申请家庭五年内", .ban, "再申请社会保障性住房"⟩
theorem rule_8714938a5e45_45 (e : Evidence) :
    (review check_8714938a5e45_45 e = .missing ∨ review check_8714938a5e45_45 e = .prohibited) ↔
    conflict check_8714938a5e45_45 e := conflict_iff check_8714938a5e45_45 e
example : tests check_8714938a5e45_45 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
