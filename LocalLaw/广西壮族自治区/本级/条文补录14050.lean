import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十一条（节选）　申请人承诺符合办理条件的，有关政府部门应当直接作出同意的决定；
条件与规范方向核对
-/
def check_07de1756cc35_41 : Rule :=
  ⟨"申请人承诺符合办理条件", .condition, "有关政府部门", .duty, "直接作出同意的决定"⟩
theorem rule_07de1756cc35_41 (e : Evidence) :
    (review check_07de1756cc35_41 e = .missing ∨ review check_07de1756cc35_41 e = .prohibited) ↔
    conflict check_07de1756cc35_41 e := conflict_iff check_07de1756cc35_41 e
example : tests check_07de1756cc35_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第十七条（节选）　承包合同签订后，应当于合同签订之日起一个月内送乡（镇）农村经济经营管理机构备案。
事项发生阶段核对
-/
def check_3b4bc875ad85_17 : Rule :=
  ⟨"承包合同签订", .after, "", .duty, "于合同签订之日起一个月内送乡（镇）农村经济经营管理机构备案"⟩
theorem rule_3b4bc875ad85_17 (e : Evidence) :
    (review check_3b4bc875ad85_17 e = .missing ∨ review check_3b4bc875ad85_17 e = .prohibited) ↔
    conflict check_3b4bc875ad85_17 e := conflict_iff check_3b4bc875ad85_17 e
example : tests check_3b4bc875ad85_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得交付使用。
条件与规范方向核对
-/
def check_9dd09d1d19e5_18 : Rule :=
  ⟨"未经验收或者验收不合格", .condition, "", .ban, "交付使用"⟩
theorem rule_9dd09d1d19e5_18 (e : Evidence) :
    (review check_9dd09d1d19e5_18 e = .missing ∨ review check_9dd09d1d19e5_18 e = .prohibited) ↔
    conflict check_9dd09d1d19e5_18 e := conflict_iff check_9dd09d1d19e5_18 e
example : tests check_9dd09d1d19e5_18 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十五条（节选）　在特殊情况下，根据社会公众利益的需要，须实行征收的，应当依照法律程序进行，并给予相应的补偿。
条件与规范方向核对
-/
def check_60290c8d1d1c_15 : Rule :=
  ⟨"在特殊情况下，根据社会公众利益的需要，须实行征收", .condition, "", .duty, "依照法律程序进行，并给予相应的补偿"⟩
theorem rule_60290c8d1d1c_15 (e : Evidence) :
    (review check_60290c8d1d1c_15 e = .missing ∨ review check_60290c8d1d1c_15 e = .prohibited) ↔
    conflict check_60290c8d1d1c_15 e := conflict_iff check_60290c8d1d1c_15 e
example : tests check_60290c8d1d1c_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十八条（节选）　对难以判明是否已成年的，应当要求其出示身份证件。
条件与规范方向核对
-/
def check_8874921c0d76_38 : Rule :=
  ⟨"对难以判明是否已成年", .condition, "", .duty, "要求其出示身份证件"⟩
theorem rule_8874921c0d76_38 (e : Evidence) :
    (review check_8874921c0d76_38 e = .missing ∨ review check_8874921c0d76_38 e = .prohibited) ↔
    conflict check_8874921c0d76_38 e := conflict_iff check_8874921c0d76_38 e
example : tests check_8874921c0d76_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十九条（节选）　未在规定期限内整改或者整改后仍然不符合海岛保护规划的，由沿海设区的市、县级人民政府收回，造成使用权人财产损失的，应当给予补偿。
条件与规范方向核对
-/
def check_33235bf33820_29 : Rule :=
  ⟨"未在规定期限内整改或者整改后仍然不符合海岛保护规划的，由沿海设区的市、县级人民政府收回，造成使用权人财产损失", .condition, "", .duty, "给予补偿"⟩
theorem rule_33235bf33820_29 (e : Evidence) :
    (review check_33235bf33820_29 e = .missing ∨ review check_33235bf33820_29 e = .prohibited) ↔
    conflict check_33235bf33820_29 e := conflict_iff check_33235bf33820_29 e
example : tests check_33235bf33820_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第七条（节选）　国务院各业务主管部门下达的收费项目和收费标准，未经国务院或者国家价格、财政主管部门核准的，各级业务主管部门不得转发执行。
条件与规范方向核对
-/
def check_78251c3ff5b0_7 : Rule :=
  ⟨"国务院各业务主管部门下达的收费项目和收费标准，未经国务院或者国家价格、财政主管部门核准", .condition, "各级业务主管部门", .ban, "转发执行"⟩
theorem rule_78251c3ff5b0_7 (e : Evidence) :
    (review check_78251c3ff5b0_7 e = .missing ∨ review check_78251c3ff5b0_7 e = .prohibited) ↔
    conflict check_78251c3ff5b0_7 e := conflict_iff check_78251c3ff5b0_7 e
example : tests check_78251c3ff5b0_7 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十七条（节选）　人民检察院对于未成年犯罪嫌疑人决定附条件不起诉、不起诉的，应当对被附条件不起诉、不起诉的未成年人开展必要的教育。
条件与规范方向核对
-/
def check_7fb4ee274020_37 : Rule :=
  ⟨"人民检察院对于未成年犯罪嫌疑人决定附条件不起诉、不起诉", .condition, "", .duty, "对被附条件不起诉、不起诉的未成年人开展必要的教育"⟩
theorem rule_7fb4ee274020_37 (e : Evidence) :
    (review check_7fb4ee274020_37 e = .missing ∨ review check_7fb4ee274020_37 e = .prohibited) ↔
    conflict check_7fb4ee274020_37 e := conflict_iff check_7fb4ee274020_37 e
example : tests check_7fb4ee274020_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
