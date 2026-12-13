import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第六条（节选）　因特殊情况，未按照本条例规定的期限提交有关材料的，相关部门应当作出说明。
条件与规范方向核对
-/
def check_16199372f0d1_6 : Rule :=
  ⟨"因特殊情况，未按照本条例规定的期限提交有关材料", .condition, "相关部门", .duty, "作出说明"⟩
theorem rule_16199372f0d1_6 (e : Evidence) :
    (review check_16199372f0d1_6 e = .missing ∨ review check_16199372f0d1_6 e = .prohibited) ↔
    conflict check_16199372f0d1_6 e := conflict_iff check_16199372f0d1_6 e
example : tests check_16199372f0d1_6 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第四十二条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_452da1ed019b_42 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_452da1ed019b_42 (e : Evidence) :
    (review check_452da1ed019b_42 e = .missing ∨ review check_452da1ed019b_42 e = .prohibited) ↔
    conflict check_452da1ed019b_42 e := conflict_iff check_452da1ed019b_42 e
example : tests check_452da1ed019b_42 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十五条（节选）　驾驶员或者乘务员不出具有效票证的，乘客有权拒付票款。
条件与规范方向核对
-/
def check_abe2e8cb0423_25 : Rule :=
  ⟨"驾驶员或者乘务员不出具有效票证", .condition, "乘客", .right, "拒付票款"⟩
theorem rule_abe2e8cb0423_25 (e : Evidence) :
    (review check_abe2e8cb0423_25 e = .missing ∨ review check_abe2e8cb0423_25 e = .prohibited) ↔
    conflict check_abe2e8cb0423_25 e := conflict_iff check_abe2e8cb0423_25 e
example : tests check_abe2e8cb0423_25 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第四十五条（节选）　违反本条例规定，对环境卫生设施造成损害的，应当依法承担民事责任。
条件与规范方向核对
-/
def check_839286ba6fc9_45 : Rule :=
  ⟨"违反本条例规定，对环境卫生设施造成损害", .condition, "", .duty, "依法承担民事责任"⟩
theorem rule_839286ba6fc9_45 (e : Evidence) :
    (review check_839286ba6fc9_45 e = .missing ∨ review check_839286ba6fc9_45 e = .prohibited) ↔
    conflict check_839286ba6fc9_45 e := conflict_iff check_839286ba6fc9_45 e
example : tests check_839286ba6fc9_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第七条（节选）　以国家机关、社会团体、企业事业单位名义组织或者参加集会、游行、示威的，其申请书必须经本单位负责人签名并加盖单位公章。
条件与规范方向核对
-/
def check_372f3d8903c5_7 : Rule :=
  ⟨"以国家机关、社会团体、企业事业单位名义组织或者参加集会、游行、示威", .condition, "其申请书", .duty, "经本单位负责人签名并加盖单位公章"⟩
theorem rule_372f3d8903c5_7 (e : Evidence) :
    (review check_372f3d8903c5_7 e = .missing ∨ review check_372f3d8903c5_7 e = .prohibited) ↔
    conflict check_372f3d8903c5_7 e := conflict_iff check_372f3d8903c5_7 e
example : tests check_372f3d8903c5_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第二十四条（节选）　经勘查符合条件的，燃气经营企业应当与用户签订供气用气合同，明确双方的权利和义务，并建立健全用户档案。
条件与规范方向核对
-/
def check_dfc427545f59_24 : Rule :=
  ⟨"经勘查符合条件", .condition, "燃气经营企业", .duty, "与用户签订供气用气合同，明确双方的权利和义务，并建立健全用户档案"⟩
theorem rule_dfc427545f59_24 (e : Evidence) :
    (review check_dfc427545f59_24 e = .missing ∨ review check_dfc427545f59_24 e = .prohibited) ↔
    conflict check_dfc427545f59_24 e := conflict_iff check_dfc427545f59_24 e
example : tests check_dfc427545f59_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第十条（节选）　购置的电动自行车未经强制性产品认证，消费者要求换货或者退货的，销售者应当予以换货或者退货。
条件与规范方向核对
-/
def check_fc47150c1b83_10 : Rule :=
  ⟨"购置的电动自行车未经强制性产品认证，消费者要求换货或者退货", .condition, "销售者", .duty, "予以换货或者退货"⟩
theorem rule_fc47150c1b83_10 (e : Evidence) :
    (review check_fc47150c1b83_10 e = .missing ∨ review check_fc47150c1b83_10 e = .prohibited) ↔
    conflict check_fc47150c1b83_10 e := conflict_iff check_fc47150c1b83_10 e
example : tests check_fc47150c1b83_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
