import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第三十三条（节选）　违反本条例规定，侵害求职者或者用人单位合法权益，造成财产损失或者其他损害的，应当依法承担法律责任。
条件与规范方向核对
-/
def check_06004adb6b71_33 : Rule :=
  ⟨"违反本条例规定，侵害求职者或者用人单位合法权益，造成财产损失或者其他损害", .condition, "", .duty, "依法承担法律责任"⟩
theorem rule_06004adb6b71_33 (e : Evidence) :
    (review check_06004adb6b71_33 e = .missing ∨ review check_06004adb6b71_33 e = .prohibited) ↔
    conflict check_06004adb6b71_33 e := conflict_iff check_06004adb6b71_33 e
example : tests check_06004adb6b71_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十一条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
事项发生阶段核对
-/
def check_af71b7de1f3a_41 : Rule :=
  ⟨"如遇票数相等不能确定当选人", .during, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_af71b7de1f3a_41 (e : Evidence) :
    (review check_af71b7de1f3a_41 e = .missing ∨ review check_af71b7de1f3a_41 e = .prohibited) ↔
    conflict check_af71b7de1f3a_41 e := conflict_iff check_af71b7de1f3a_41 e
example : tests check_af71b7de1f3a_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十七条（节选）　主席团、专门委员会和代表团审议议案和有关报告时，有关国家机关负责人应当到会听取意见，回答询问，并可对有关议案或者报告作出补充说明。
事项发生阶段核对
-/
def check_af71b7de1f3a_47 : Rule :=
  ⟨"主席团、专门委员会和代表团审议议案和有关报告", .during, "有关国家机关负责人", .duty, "到会听取意见，回答询问，并可对有关议案或者报告作出补充说明"⟩
theorem rule_af71b7de1f3a_47 (e : Evidence) :
    (review check_af71b7de1f3a_47 e = .missing ∨ review check_af71b7de1f3a_47 e = .prohibited) ↔
    conflict check_af71b7de1f3a_47 e := conflict_iff check_af71b7de1f3a_47 e
example : tests check_af71b7de1f3a_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十二条（节选）　从事农村可再生能源开发利用和农村节约能源工作，属于国家实行就业准入职业的，必须取得相应职业资格证书，方可上岗。
条件与规范方向核对
-/
def check_3c4cde2b26c8_22 : Rule :=
  ⟨"从事农村可再生能源开发利用和农村节约能源工作，属于国家实行就业准入职业", .condition, "", .duty, "取得相应职业资格证书，方可上岗"⟩
theorem rule_3c4cde2b26c8_22 (e : Evidence) :
    (review check_3c4cde2b26c8_22 e = .missing ∨ review check_3c4cde2b26c8_22 e = .prohibited) ↔
    conflict check_3c4cde2b26c8_22 e := conflict_iff check_3c4cde2b26c8_22 e
example : tests check_3c4cde2b26c8_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第十三条（节选）　捐赠人到期不履行捐赠协议的，募捐人应当催告履行；
条件与规范方向核对
-/
def check_34028403cd11_13 : Rule :=
  ⟨"捐赠人到期不履行捐赠协议", .condition, "募捐人", .duty, "催告履行"⟩
theorem rule_34028403cd11_13 (e : Evidence) :
    (review check_34028403cd11_13 e = .missing ∨ review check_34028403cd11_13 e = .prohibited) ↔
    conflict check_34028403cd11_13 e := conflict_iff check_34028403cd11_13 e
example : tests check_34028403cd11_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二十二条（节选）　募捐财产按照约定或者计划用途使用后有剩余时，募捐人应当在尊重捐赠人捐赠意愿的基础上，将剩余部分继续用于与募捐目的相同或者相类似的公益事业。
事项发生阶段核对
-/
def check_34028403cd11_22 : Rule :=
  ⟨"募捐财产按照约定或者计划用途使用后有剩余", .during, "募捐人", .duty, "在尊重捐赠人捐赠意愿的基础上，将剩余部分继续用于与募捐目的相同或者相类似的公益事业"⟩
theorem rule_34028403cd11_22 (e : Evidence) :
    (review check_34028403cd11_22 e = .missing ∨ review check_34028403cd11_22 e = .prohibited) ↔
    conflict check_34028403cd11_22 e := conflict_iff check_34028403cd11_22 e
example : tests check_34028403cd11_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第十条（节选）　以划拨土地使用权或者连同地上建筑物和其他附着物设定抵押权的，土地使用者应当依法申请抵押登记。
条件与规范方向核对
-/
def check_76d5e200440f_10 : Rule :=
  ⟨"以划拨土地使用权或者连同地上建筑物和其他附着物设定抵押权", .condition, "土地使用者", .duty, "依法申请抵押登记"⟩
theorem rule_76d5e200440f_10 (e : Evidence) :
    (review check_76d5e200440f_10 e = .missing ∨ review check_76d5e200440f_10 e = .prohibited) ↔
    conflict check_76d5e200440f_10 e := conflict_iff check_76d5e200440f_10 e
example : tests check_76d5e200440f_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第七条（节选）　村民委员会发包土地的，承包方案必须经本村村民会议或者村民代表会议三分之二以上成员同意。
条件与规范方向核对
-/
def check_48c22238d545_7 : Rule :=
  ⟨"村民委员会发包土地", .condition, "承包方案", .duty, "经本村村民会议或者村民代表会议三分之二以上成员同意"⟩
theorem rule_48c22238d545_7 (e : Evidence) :
    (review check_48c22238d545_7 e = .missing ∨ review check_48c22238d545_7 e = .prohibited) ↔
    conflict check_48c22238d545_7 e := conflict_iff check_48c22238d545_7 e
example : tests check_48c22238d545_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第二十三条（节选）　建设项目占用未利用地的，应当纳入土地利用年度计划，参照农用地转用的规定办理审批手续。
条件与规范方向核对
-/
def check_291b9d3cfd4d_23 : Rule :=
  ⟨"建设项目占用未利用地", .condition, "", .duty, "纳入土地利用年度计划，参照农用地转用的规定办理审批手续"⟩
theorem rule_291b9d3cfd4d_23 (e : Evidence) :
    (review check_291b9d3cfd4d_23 e = .missing ∨ review check_291b9d3cfd4d_23 e = .prohibited) ↔
    conflict check_291b9d3cfd4d_23 e := conflict_iff check_291b9d3cfd4d_23 e
example : tests check_291b9d3cfd4d_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第八条（节选）　老年人与赡养人或者其他亲属共有的房屋，改建或者产权调换时，赡养人或者其他亲属应当保障老年人的共有份额和其他权利。
事项发生阶段核对
-/
def check_7771e2965c12_8 : Rule :=
  ⟨"老年人与赡养人或者其他亲属共有的房屋，改建或者产权调换", .during, "赡养人或者其他亲属", .duty, "保障老年人的共有份额和其他权利"⟩
theorem rule_7771e2965c12_8 (e : Evidence) :
    (review check_7771e2965c12_8 e = .missing ∨ review check_7771e2965c12_8 e = .prohibited) ↔
    conflict check_7771e2965c12_8 e := conflict_iff check_7771e2965c12_8 e
example : tests check_7771e2965c12_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第三十五条（节选）　违反本条例规定，对风景名胜资源造成损失的，应当依法承担民事责任。
条件与规范方向核对
-/
def check_a7a7aa1d3ac1_35 : Rule :=
  ⟨"违反本条例规定，对风景名胜资源造成损失", .condition, "", .duty, "依法承担民事责任"⟩
theorem rule_a7a7aa1d3ac1_35 (e : Evidence) :
    (review check_a7a7aa1d3ac1_35 e = .missing ∨ review check_a7a7aa1d3ac1_35 e = .prohibited) ↔
    conflict check_a7a7aa1d3ac1_35 e := conflict_iff check_a7a7aa1d3ac1_35 e
example : tests check_a7a7aa1d3ac1_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三十五条（节选）　义务兵入伍前其家庭依法承包了农村土地的，服现役期间其家庭承包的土地、山林等属于该义务兵的份额应当予以保留。
条件与规范方向核对
-/
def check_aee67845f267_35 : Rule :=
  ⟨"义务兵入伍前其家庭依法承包了农村土地", .condition, "服现役期间其家庭承包的土地、山林等属于该义务兵的份额", .duty, "予以保留"⟩
theorem rule_aee67845f267_35 (e : Evidence) :
    (review check_aee67845f267_35 e = .missing ∨ review check_aee67845f267_35 e = .prohibited) ↔
    conflict check_aee67845f267_35 e := conflict_iff check_aee67845f267_35 e
example : tests check_aee67845f267_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第三十五条（节选）　违反本条例规定，造成他人损失的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_f34796336f02_35 : Rule :=
  ⟨"违反本条例规定，造成他人损失", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_f34796336f02_35 (e : Evidence) :
    (review check_f34796336f02_35 e = .missing ∨ review check_f34796336f02_35 e = .prohibited) ↔
    conflict check_f34796336f02_35 e := conflict_iff check_f34796336f02_35 e
example : tests check_f34796336f02_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五十七条（节选）　物业专项维修资金划转业主大会管理的，业主大会应当依照有关法律、法规和国家、省有关规定筹集和使用物业专项维修资金。
条件与规范方向核对
-/
def check_f6cb45b649f8_57 : Rule :=
  ⟨"物业专项维修资金划转业主大会管理", .condition, "业主大会", .duty, "依照有关法律、法规和国家、省有关规定筹集和使用物业专项维修资金"⟩
theorem rule_f6cb45b649f8_57 (e : Evidence) :
    (review check_f6cb45b649f8_57 e = .missing ∨ review check_f6cb45b649f8_57 e = .prohibited) ↔
    conflict check_f6cb45b649f8_57 e := conflict_iff check_f6cb45b649f8_57 e
example : tests check_f6cb45b649f8_57 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第十二条（节选）　销售种猪、晚阉猪产品的，销售者应当在销售场所以明示方式告知消费者。
条件与规范方向核对
-/
def check_05bbd60d7081_12 : Rule :=
  ⟨"销售种猪、晚阉猪产品", .condition, "销售者", .duty, "在销售场所以明示方式告知消费者"⟩
theorem rule_05bbd60d7081_12 (e : Evidence) :
    (review check_05bbd60d7081_12 e = .missing ∨ review check_05bbd60d7081_12 e = .prohibited) ↔
    conflict check_05bbd60d7081_12 e := conflict_iff check_05bbd60d7081_12 e
example : tests check_05bbd60d7081_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第十五条（节选）　矿产储量勘查报告经批准后，探矿权人应当在规定的期限内向省人民政府地质矿产主管部门办理储量登记。
事项发生阶段核对
-/
def check_f909db27834b_15 : Rule :=
  ⟨"矿产储量勘查报告经批准", .after, "探矿权人", .duty, "在规定的期限内向省人民政府地质矿产主管部门办理储量登记"⟩
theorem rule_f909db27834b_15 (e : Evidence) :
    (review check_f909db27834b_15 e = .missing ∨ review check_f909db27834b_15 e = .prohibited) ↔
    conflict check_f909db27834b_15 e := conflict_iff check_f909db27834b_15 e
example : tests check_f909db27834b_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第四十条（节选）　利用财政性资金设立的高等学校和科学技术研究开发机构的科学技术人员，在履行岗位职责、完成岗位工作、不发生利益冲突的前提下，向所在单位提出书面申请，经所在单位主要负责人或者分管负责人审批同意后，可以从事兼职工作，获得合法收入。
事项发生阶段核对
-/
def check_93489db5f353_40 : Rule :=
  ⟨"利用财政性资金设立的高等学校和科学技术研究开发机构的科学技术人员，在履行岗位职责、完成岗位工作、不发生利益冲突的前提下，向所在单位提出书面申请，经所在单位主要负责人或者分管负责人审批同意", .after, "", .option, "从事兼职工作，获得合法收入"⟩
theorem rule_93489db5f353_40 (e : Evidence) :
    (review check_93489db5f353_40 e = .missing ∨ review check_93489db5f353_40 e = .prohibited) ↔
    conflict check_93489db5f353_40 e := conflict_iff check_93489db5f353_40 e
example : tests check_93489db5f353_40 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

end LocalLaw.Supplement
