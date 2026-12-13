import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十三条（节选）　自贸试验区应当支持产业链龙头企业和领军型企业联合上下游，
正向行为及其限定核对
-/
def check_3add263d9e0c_43 : Rule :=
  ⟨"自贸试验区", .duty, none, "支持", "产业链龙头企业和领军型企业联合上下游"⟩
theorem rule_3add263d9e0c_43 (e : Evidence) :
    review check_3add263d9e0c_43 e = .fulfilled ∨ review check_3add263d9e0c_43 e = .exercised ∨
      review check_3add263d9e0c_43 e = .prohibited ↔ occurred check_3add263d9e0c_43 e :=
  event_iff check_3add263d9e0c_43 e
example : tests check_3add263d9e0c_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第六十七条（节选）　地方各级人民政府和有关部门不得设定区域性、行业性或者部门间中介服务机构执业限制，
禁止行为与对象同案核对
-/
def check_9d2013bf8d66_67 : Rule :=
  ⟨"地方各级人民政府和有关部门", .ban, none, "设定", "区域性、行业性或者部门间中介服务机构执业限制"⟩
theorem rule_9d2013bf8d66_67 (e : Evidence) :
    review check_9d2013bf8d66_67 e = .fulfilled ∨ review check_9d2013bf8d66_67 e = .exercised ∨
      review check_9d2013bf8d66_67 e = .prohibited ↔ occurred check_9d2013bf8d66_67 e :=
  event_iff check_9d2013bf8d66_67 e
example : tests check_9d2013bf8d66_67 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第四条（节选）　乡镇人民代表大会工作经费和乡镇人民代表大会代表活动经费，应当列入本级财政预算予以保障。
正向行为及其限定核对
-/
def check_b2708d2804de_4 : Rule :=
  ⟨"乡镇人民代表大会工作经费和乡镇人民代表大会代表活动经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_b2708d2804de_4 (e : Evidence) :
    review check_b2708d2804de_4 e = .fulfilled ∨ review check_b2708d2804de_4 e = .exercised ∨
      review check_b2708d2804de_4 e = .prohibited ↔ occurred check_b2708d2804de_4 e :=
  event_iff check_b2708d2804de_4 e
example : tests check_b2708d2804de_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第二十五条（节选）　设在风景区的所有单位，进入、居住在风景区的个人，应当服从管理机构的统一管理，
正向行为及其限定核对
-/
def check_e5b45b057b67_25 : Rule :=
  ⟨"设在风景区的所有单位，进入、居住在风景区的个人，", .duty, none, "服从", "管理机构的统一管理"⟩
theorem rule_e5b45b057b67_25 (e : Evidence) :
    review check_e5b45b057b67_25 e = .fulfilled ∨ review check_e5b45b057b67_25 e = .exercised ∨
      review check_e5b45b057b67_25 e = .prohibited ↔ occurred check_e5b45b057b67_25 e :=
  event_iff check_e5b45b057b67_25 e
example : tests check_e5b45b057b67_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三十七条（节选）　计划生育技术服务人员应当指导育龄夫妻选择安全、有效、适宜的避孕措施。
正向行为及其限定核对
-/
def check_eb2e8e50a99c_37 : Rule :=
  ⟨"计划生育技术服务人员", .duty, none, "指导", "育龄夫妻选择安全、有效、适宜的避孕措施"⟩
theorem rule_eb2e8e50a99c_37 (e : Evidence) :
    review check_eb2e8e50a99c_37 e = .fulfilled ∨ review check_eb2e8e50a99c_37 e = .exercised ∨
      review check_eb2e8e50a99c_37 e = .prohibited ↔ occurred check_eb2e8e50a99c_37 e :=
  event_iff check_eb2e8e50a99c_37 e
example : tests check_eb2e8e50a99c_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第七条（节选）　专门委员会组成人员依法履行职责的时候，所在单位应当给予物质、时间保障，
正向行为及其限定核对
-/
def check_e2fabd448f96_7 : Rule :=
  ⟨"专门委员会组成人员依法履行职责的时候，所在单位", .duty, none, "给予", "物质、时间保障"⟩
theorem rule_e2fabd448f96_7 (e : Evidence) :
    review check_e2fabd448f96_7 e = .fulfilled ∨ review check_e2fabd448f96_7 e = .exercised ∨
      review check_e2fabd448f96_7 e = .prohibited ↔ occurred check_e2fabd448f96_7 e :=
  event_iff check_e2fabd448f96_7 e
example : tests check_e2fabd448f96_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第九条（节选）　对在人民调解工作中有突出贡献的集体、个人，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_1ea037ef26d3_9 : Rule :=
  ⟨"对在人民调解工作中有突出贡献的集体、个人，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_1ea037ef26d3_9 (e : Evidence) :
    review check_1ea037ef26d3_9 e = .fulfilled ∨ review check_1ea037ef26d3_9 e = .exercised ∨
      review check_1ea037ef26d3_9 e = .prohibited ↔ occurred check_1ea037ef26d3_9 e :=
  event_iff check_1ea037ef26d3_9 e
example : tests check_1ea037ef26d3_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第十九条（节选）　公司高级管理人员不得作为职工董事、职工监事候选人。
禁止行为与对象同案核对
-/
def check_ae37a3ab3520_19 : Rule :=
  ⟨"公司高级管理人员", .ban, none, "作为", "职工董事、职工监事候选人"⟩
theorem rule_ae37a3ab3520_19 (e : Evidence) :
    review check_ae37a3ab3520_19 e = .fulfilled ∨ review check_ae37a3ab3520_19 e = .exercised ∨
      review check_ae37a3ab3520_19 e = .prohibited ↔ occurred check_ae37a3ab3520_19 e :=
  event_iff check_ae37a3ab3520_19 e
example : tests check_ae37a3ab3520_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第十三条（节选）　行政机关在公布的办公时间内，无正当理由不得拒绝办理政务服务事项。
禁止行为与对象同案核对
-/
def check_7f9882335c0b_13 : Rule :=
  ⟨"行政机关在公布的办公时间内，无正当理由", .ban, none, "拒绝", "办理政务服务事项"⟩
theorem rule_7f9882335c0b_13 (e : Evidence) :
    review check_7f9882335c0b_13 e = .fulfilled ∨ review check_7f9882335c0b_13 e = .exercised ∨
      review check_7f9882335c0b_13 e = .prohibited ↔ occurred check_7f9882335c0b_13 e :=
  event_iff check_7f9882335c0b_13 e
example : tests check_7f9882335c0b_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第二十条（节选）　研究开发机构、高等学校等单位组织实施科技成果转化时，应当保障科技成果完成人的知情权，
正向行为及其限定核对
-/
def check_dffa907e08c8_20 : Rule :=
  ⟨"研究开发机构、高等学校等单位组织实施科技成果转化时，", .duty, none, "保障", "科技成果完成人的知情权"⟩
theorem rule_dffa907e08c8_20 (e : Evidence) :
    review check_dffa907e08c8_20 e = .fulfilled ∨ review check_dffa907e08c8_20 e = .exercised ∨
      review check_dffa907e08c8_20 e = .prohibited ↔ occurred check_dffa907e08c8_20 e :=
  event_iff check_dffa907e08c8_20 e
example : tests check_dffa907e08c8_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第二十三条（节选）　信访人应当使用真实姓名（名称），
正向行为及其限定核对
-/
def check_b6b5b679d27a_23 : Rule :=
  ⟨"信访人", .duty, none, "使用", "真实姓名（名称）"⟩
theorem rule_b6b5b679d27a_23 (e : Evidence) :
    review check_b6b5b679d27a_23 e = .fulfilled ∨ review check_b6b5b679d27a_23 e = .exercised ∨
      review check_b6b5b679d27a_23 e = .prohibited ↔ occurred check_b6b5b679d27a_23 e :=
  event_iff check_b6b5b679d27a_23 e
example : tests check_b6b5b679d27a_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第三条（节选）　养老服务应当尊重老年人的意愿和需求，
正向行为及其限定核对
-/
def check_56e31841522b_3 : Rule :=
  ⟨"养老服务", .duty, none, "尊重", "老年人的意愿和需求"⟩
theorem rule_56e31841522b_3 (e : Evidence) :
    review check_56e31841522b_3 e = .fulfilled ∨ review check_56e31841522b_3 e = .exercised ∨
      review check_56e31841522b_3 e = .prohibited ↔ occurred check_56e31841522b_3 e :=
  event_iff check_56e31841522b_3 e
example : tests check_56e31841522b_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十五条（节选）　船舶通过城市市区航段或者在市区港口作业，应当保持消声器正常工作，
正向行为及其限定核对
-/
def check_7881c7da7e2e_15 : Rule :=
  ⟨"船舶通过城市市区航段或者在市区港口作业，", .duty, none, "保持", "消声器正常工作"⟩
theorem rule_7881c7da7e2e_15 (e : Evidence) :
    review check_7881c7da7e2e_15 e = .fulfilled ∨ review check_7881c7da7e2e_15 e = .exercised ∨
      review check_7881c7da7e2e_15 e = .prohibited ↔ occurred check_7881c7da7e2e_15 e :=
  event_iff check_7881c7da7e2e_15 e
example : tests check_7881c7da7e2e_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第二十三条（节选）　省、设区的市和开发县农业综合开发主管部门应当做好农业综合开发工作考核和财政资金绩效评价，
正向行为及其限定核对
-/
def check_10687ce7411d_23 : Rule :=
  ⟨"省、设区的市和开发县农业综合开发主管部门", .duty, none, "做好", "农业综合开发工作考核和财政资金绩效评价"⟩
theorem rule_10687ce7411d_23 (e : Evidence) :
    review check_10687ce7411d_23 e = .fulfilled ∨ review check_10687ce7411d_23 e = .exercised ∨
      review check_10687ce7411d_23 e = .prohibited ↔ occurred check_10687ce7411d_23 e :=
  event_iff check_10687ce7411d_23 e
example : tests check_10687ce7411d_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三条（节选）　农产品质量安全工作应当实行源头治理、风险管理、全程控制，
正向行为及其限定核对
-/
def check_712c51b3bf79_3 : Rule :=
  ⟨"农产品质量安全工作", .duty, none, "实行", "源头治理、风险管理、全程控制"⟩
theorem rule_712c51b3bf79_3 (e : Evidence) :
    review check_712c51b3bf79_3 e = .fulfilled ∨ review check_712c51b3bf79_3 e = .exercised ∨
      review check_712c51b3bf79_3 e = .prohibited ↔ occurred check_712c51b3bf79_3 e :=
  event_iff check_712c51b3bf79_3 e
example : tests check_712c51b3bf79_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第十七条（节选）　农村公路建设项目的勘察、设计、施工、监理等单位应当具有相应的资质。
正向行为及其限定核对
-/
def check_d1053381eeca_17 : Rule :=
  ⟨"农村公路建设项目的勘察、设计、施工、监理等单位", .duty, none, "具有", "相应的资质"⟩
theorem rule_d1053381eeca_17 (e : Evidence) :
    review check_d1053381eeca_17 e = .fulfilled ∨ review check_d1053381eeca_17 e = .exercised ∨
      review check_d1053381eeca_17 e = .prohibited ↔ occurred check_d1053381eeca_17 e :=
  event_iff check_d1053381eeca_17 e
example : tests check_d1053381eeca_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第二十三条（节选）　农村公路建设不得损害农民合法权益，
禁止行为与对象同案核对
-/
def check_d1053381eeca_23 : Rule :=
  ⟨"农村公路建设", .ban, none, "损害", "农民合法权益"⟩
theorem rule_d1053381eeca_23 (e : Evidence) :
    review check_d1053381eeca_23 e = .fulfilled ∨ review check_d1053381eeca_23 e = .exercised ∨
      review check_d1053381eeca_23 e = .prohibited ↔ occurred check_d1053381eeca_23 e :=
  event_iff check_d1053381eeca_23 e
example : tests check_d1053381eeca_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第五十五条（节选）　财政资金投入农村集体经济组织形成的经营性资产归农村集体经济组织所有，在股份合作制改革时可以纳入折股量化的资产范围。
可选行为及其限定核对
-/
def check_59d375b99fa9_55 : Rule :=
  ⟨"财政资金投入农村集体经济组织形成的经营性资产归农村集体经济组织所有，在股份合作制改革时", .option, none, "纳入", "折股量化的资产范围"⟩
theorem rule_59d375b99fa9_55 (e : Evidence) :
    review check_59d375b99fa9_55 e = .fulfilled ∨ review check_59d375b99fa9_55 e = .exercised ∨
      review check_59d375b99fa9_55 e = .prohibited ↔ occurred check_59d375b99fa9_55 e :=
  event_iff check_59d375b99fa9_55 e
example : tests check_59d375b99fa9_55 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第五条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_b6c8d2f959a6_5 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_b6c8d2f959a6_5 (e : Evidence) :
    review check_b6c8d2f959a6_5 e = .fulfilled ∨ review check_b6c8d2f959a6_5 e = .exercised ∨
      review check_b6c8d2f959a6_5 e = .prohibited ↔ occurred check_b6c8d2f959a6_5 e :=
  event_iff check_b6c8d2f959a6_5 e
example : tests check_b6c8d2f959a6_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_b6c8d2f959a6_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_b6c8d2f959a6_6 (e : Evidence) :
    review check_b6c8d2f959a6_6 e = .fulfilled ∨ review check_b6c8d2f959a6_6 e = .exercised ∨
      review check_b6c8d2f959a6_6 e = .prohibited ↔ occurred check_b6c8d2f959a6_6 e :=
  event_iff check_b6c8d2f959a6_6 e
example : tests check_b6c8d2f959a6_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第九条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_b6c8d2f959a6_9 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_b6c8d2f959a6_9 (e : Evidence) :
    review check_b6c8d2f959a6_9 e = .fulfilled ∨ review check_b6c8d2f959a6_9 e = .exercised ∨
      review check_b6c8d2f959a6_9 e = .prohibited ↔ occurred check_b6c8d2f959a6_9 e :=
  event_iff check_b6c8d2f959a6_9 e
example : tests check_b6c8d2f959a6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第二十条（节选）　对法规起草过程中的重大分歧意见，提出地方性法规案的机关应当做好协调工作。
正向行为及其限定核对
-/
def check_b6c8d2f959a6_20 : Rule :=
  ⟨"对法规起草过程中的重大分歧意见，提出地方性法规案的机关", .duty, none, "做好", "协调工作"⟩
theorem rule_b6c8d2f959a6_20 (e : Evidence) :
    review check_b6c8d2f959a6_20 e = .fulfilled ∨ review check_b6c8d2f959a6_20 e = .exercised ∨
      review check_b6c8d2f959a6_20 e = .prohibited ↔ occurred check_b6c8d2f959a6_20 e :=
  event_iff check_b6c8d2f959a6_20 e
example : tests check_b6c8d2f959a6_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八十一条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_b6c8d2f959a6_81 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_b6c8d2f959a6_81 (e : Evidence) :
    review check_b6c8d2f959a6_81 e = .fulfilled ∨ review check_b6c8d2f959a6_81 e = .exercised ∨
      review check_b6c8d2f959a6_81 e = .prohibited ↔ occurred check_b6c8d2f959a6_81 e :=
  event_iff check_b6c8d2f959a6_81 e
example : tests check_b6c8d2f959a6_81 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八十二条（节选）　基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_b6c8d2f959a6_82 : Rule :=
  ⟨"基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_b6c8d2f959a6_82 (e : Evidence) :
    review check_b6c8d2f959a6_82 e = .fulfilled ∨ review check_b6c8d2f959a6_82 e = .exercised ∨
      review check_b6c8d2f959a6_82 e = .prohibited ↔ occurred check_b6c8d2f959a6_82 e :=
  event_iff check_b6c8d2f959a6_82 e
example : tests check_b6c8d2f959a6_82 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第三十六条（节选）　动物饲养场（养殖小区）、动物隔离场所、动物屠宰加工厂（场）、经营动物的集贸市场等，应当具有符合国家规定的无害化处理设施、设备。
正向行为及其限定核对
-/
def check_1328765c49c7_36 : Rule :=
  ⟨"动物饲养场（养殖小区）、动物隔离场所、动物屠宰加工厂（场）、经营动物的集贸市场等，", .duty, none, "具有", "符合国家规定的无害化处理设施、设备"⟩
theorem rule_1328765c49c7_36 (e : Evidence) :
    review check_1328765c49c7_36 e = .fulfilled ∨ review check_1328765c49c7_36 e = .exercised ∨
      review check_1328765c49c7_36 e = .prohibited ↔ occurred check_1328765c49c7_36 e :=
  event_iff check_1328765c49c7_36 e
example : tests check_1328765c49c7_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十五条（节选）　旧城改造和新区建设不得影响历史文化名城、名镇和历史文化保护区的传统风貌和格局，
禁止行为与对象同案核对
-/
def check_2890a8c09f0c_25 : Rule :=
  ⟨"旧城改造和新区建设", .ban, none, "影响", "历史文化名城、名镇和历史文化保护区的传统风貌和格局"⟩
theorem rule_2890a8c09f0c_25 (e : Evidence) :
    review check_2890a8c09f0c_25 e = .fulfilled ∨ review check_2890a8c09f0c_25 e = .exercised ∨
      review check_2890a8c09f0c_25 e = .prohibited ↔ occurred check_2890a8c09f0c_25 e :=
  event_iff check_2890a8c09f0c_25 e
example : tests check_2890a8c09f0c_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十六条（节选）　历史文化名城、名镇和历史文化保护区所在地人民政府，应当鼓励社会力量捐资或者通过其他多种形式筹集资金，
正向行为及其限定核对
-/
def check_2890a8c09f0c_36 : Rule :=
  ⟨"历史文化名城、名镇和历史文化保护区所在地人民政府，", .duty, none, "鼓励", "社会力量捐资或者通过其他多种形式筹集资金"⟩
theorem rule_2890a8c09f0c_36 (e : Evidence) :
    review check_2890a8c09f0c_36 e = .fulfilled ∨ review check_2890a8c09f0c_36 e = .exercised ∨
      review check_2890a8c09f0c_36 e = .prohibited ↔ occurred check_2890a8c09f0c_36 e :=
  event_iff check_2890a8c09f0c_36 e
example : tests check_2890a8c09f0c_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第四条（节选）　下位规划应当服从上位规划，
正向行为及其限定核对
-/
def check_e55bd150b552_4 : Rule :=
  ⟨"下位规划", .duty, none, "服从", "上位规划"⟩
theorem rule_e55bd150b552_4 (e : Evidence) :
    review check_e55bd150b552_4 e = .fulfilled ∨ review check_e55bd150b552_4 e = .exercised ∨
      review check_e55bd150b552_4 e = .prohibited ↔ occurred check_e55bd150b552_4 e :=
  event_iff check_e55bd150b552_4 e
example : tests check_e55bd150b552_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第十条（节选）　发展规划以及专项规划、区域规划的编制应当贯彻国家经济社会发展的方针政策和战略部署，
正向行为及其限定核对
-/
def check_e55bd150b552_10 : Rule :=
  ⟨"发展规划以及专项规划、区域规划的编制", .duty, none, "贯彻", "国家经济社会发展的方针政策和战略部署"⟩
theorem rule_e55bd150b552_10 (e : Evidence) :
    review check_e55bd150b552_10 e = .fulfilled ∨ review check_e55bd150b552_10 e = .exercised ∨
      review check_e55bd150b552_10 e = .prohibited ↔ occurred check_e55bd150b552_10 e :=
  event_iff check_e55bd150b552_10 e
example : tests check_e55bd150b552_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第二十八条（节选）　鉴定机构接受当事人递交的材料，应当征得委托人的同意。
正向行为及其限定核对
-/
def check_8fa0cd95c18d_28 : Rule :=
  ⟨"鉴定机构接受当事人递交的材料，", .duty, none, "征得", "委托人的同意"⟩
theorem rule_8fa0cd95c18d_28 (e : Evidence) :
    review check_8fa0cd95c18d_28 e = .fulfilled ∨ review check_8fa0cd95c18d_28 e = .exercised ∨
      review check_8fa0cd95c18d_28 e = .prohibited ↔ occurred check_8fa0cd95c18d_28 e :=
  event_iff check_8fa0cd95c18d_28 e
example : tests check_8fa0cd95c18d_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第六十五条（节选）　生态环境主管部门可以采用卫星遥感、无人机巡查等监管手段，
可选行为及其限定核对
-/
def check_0a2b1f5bf235_65 : Rule :=
  ⟨"生态环境主管部门", .option, none, "采用", "卫星遥感、无人机巡查等监管手段"⟩
theorem rule_0a2b1f5bf235_65 (e : Evidence) :
    review check_0a2b1f5bf235_65 e = .fulfilled ∨ review check_0a2b1f5bf235_65 e = .exercised ∨
      review check_0a2b1f5bf235_65 e = .prohibited ↔ occurred check_0a2b1f5bf235_65 e :=
  event_iff check_0a2b1f5bf235_65 e
example : tests check_0a2b1f5bf235_65 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第二十七条（节选）　乡、镇行政区划调整方案，应当符合城镇体系规划和城市、县人民政府所在地镇总体规划中的城镇布局。
正向行为及其限定核对
-/
def check_29cc7912d1b1_27 : Rule :=
  ⟨"乡、镇行政区划调整方案，", .duty, none, "符合", "城镇体系规划和城市、县人民政府所在地镇总体规划中的城镇布局"⟩
theorem rule_29cc7912d1b1_27 (e : Evidence) :
    review check_29cc7912d1b1_27 e = .fulfilled ∨ review check_29cc7912d1b1_27 e = .exercised ∨
      review check_29cc7912d1b1_27 e = .prohibited ↔ occurred check_29cc7912d1b1_27 e :=
  event_iff check_29cc7912d1b1_27 e
example : tests check_29cc7912d1b1_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第四十六条（节选）　临时建设不得妨碍城市交通和公共安全，
禁止行为与对象同案核对
-/
def check_29cc7912d1b1_46 : Rule :=
  ⟨"临时建设", .ban, none, "妨碍", "城市交通和公共安全"⟩
theorem rule_29cc7912d1b1_46 (e : Evidence) :
    review check_29cc7912d1b1_46 e = .fulfilled ∨ review check_29cc7912d1b1_46 e = .exercised ∨
      review check_29cc7912d1b1_46 e = .prohibited ↔ occurred check_29cc7912d1b1_46 e :=
  event_iff check_29cc7912d1b1_46 e
example : tests check_29cc7912d1b1_46 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十四条（节选）　经依法批准临时占用道路或者其他公共场地举办节庆、文化、体育等活动，有关单位和个人应当保持环境卫生、整洁、有序，
正向行为及其限定核对
-/
def check_1761c1f1f33c_34 : Rule :=
  ⟨"经依法批准临时占用道路或者其他公共场地举办节庆、文化、体育等活动，有关单位和个人", .duty, none, "保持", "环境卫生、整洁、有序"⟩
theorem rule_1761c1f1f33c_34 (e : Evidence) :
    review check_1761c1f1f33c_34 e = .fulfilled ∨ review check_1761c1f1f33c_34 e = .exercised ∨
      review check_1761c1f1f33c_34 e = .prohibited ↔ occurred check_1761c1f1f33c_34 e :=
  event_iff check_1761c1f1f33c_34 e
example : tests check_1761c1f1f33c_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第四十二条（节选）　太湖流域一级保护区内的饭店、疗养院、旅游度假村、集中式畜禽养殖场等，应当建设污水污物处理设施，
正向行为及其限定核对
-/
def check_f5c26ac4078e_42 : Rule :=
  ⟨"太湖流域一级保护区内的饭店、疗养院、旅游度假村、集中式畜禽养殖场等，", .duty, none, "建设", "污水污物处理设施"⟩
theorem rule_f5c26ac4078e_42 (e : Evidence) :
    review check_f5c26ac4078e_42 e = .fulfilled ∨ review check_f5c26ac4078e_42 e = .exercised ∨
      review check_f5c26ac4078e_42 e = .prohibited ↔ occurred check_f5c26ac4078e_42 e :=
  event_iff check_f5c26ac4078e_42 e
example : tests check_f5c26ac4078e_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第十六条（节选）　进入或者居住在太湖风景名胜区的人员，应当自觉遵守太湖风景名胜区的有关规定，
正向行为及其限定核对
-/
def check_7cb34833cf75_16 : Rule :=
  ⟨"进入或者居住在太湖风景名胜区的人员，", .duty, (some "自觉"), "遵守", "太湖风景名胜区的有关规定"⟩
theorem rule_7cb34833cf75_16 (e : Evidence) :
    review check_7cb34833cf75_16 e = .fulfilled ∨ review check_7cb34833cf75_16 e = .exercised ∨
      review check_7cb34833cf75_16 e = .prohibited ↔ occurred check_7cb34833cf75_16 e :=
  event_iff check_7cb34833cf75_16 e
example : tests check_7cb34833cf75_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十七条（节选）　国家机关、社会团体、企业事业单位可以支持受侵害妇女向人民法院起诉，
可选行为及其限定核对
-/
def check_d09616cdb5f5_57 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", .option, none, "支持", "受侵害妇女向人民法院起诉"⟩
theorem rule_d09616cdb5f5_57 (e : Evidence) :
    review check_d09616cdb5f5_57 e = .fulfilled ∨ review check_d09616cdb5f5_57 e = .exercised ∨
      review check_d09616cdb5f5_57 e = .prohibited ↔ occurred check_d09616cdb5f5_57 e :=
  event_iff check_d09616cdb5f5_57 e
example : tests check_d09616cdb5f5_57 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第四十七条（节选）　经批准筹备设立、尚未登记的宗教活动场所，被撤销筹备设立许可的，应当进行财产清算，
正向行为及其限定核对
-/
def check_35d9f85b351c_47 : Rule :=
  ⟨"经批准筹备设立、尚未登记的宗教活动场所，被撤销筹备设立许可的，", .duty, none, "进行", "财产清算"⟩
theorem rule_35d9f85b351c_47 (e : Evidence) :
    review check_35d9f85b351c_47 e = .fulfilled ∨ review check_35d9f85b351c_47 e = .exercised ∨
      review check_35d9f85b351c_47 e = .prohibited ↔ occurred check_35d9f85b351c_47 e :=
  event_iff check_35d9f85b351c_47 e
example : tests check_35d9f85b351c_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第四条（节选）　义务教育应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_d8eb20f487d2_4 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_d8eb20f487d2_4 (e : Evidence) :
    review check_d8eb20f487d2_4 e = .fulfilled ∨ review check_d8eb20f487d2_4 e = .exercised ∨
      review check_d8eb20f487d2_4 e = .prohibited ↔ occurred check_d8eb20f487d2_4 e :=
  event_iff check_d8eb20f487d2_4 e
example : tests check_d8eb20f487d2_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第九条（节选）　乡镇（街道）的国家农业技术推广机构，可以实行县级人民政府农业技术推广部门管理为主或者乡镇人民政府（街道办事处）管理为主、县级人民政府农业技术推广部门业务指导的体制。
可选行为及其限定核对
-/
def check_ca67efd60384_9 : Rule :=
  ⟨"乡镇（街道）的国家农业技术推广机构，", .option, none, "实行", "县级人民政府农业技术推广部门管理为主或者乡镇人民政府（街道办事处）管理为主、县级人民政府农业技术推广部门业务指导的体制"⟩
theorem rule_ca67efd60384_9 (e : Evidence) :
    review check_ca67efd60384_9 e = .fulfilled ∨ review check_ca67efd60384_9 e = .exercised ∨
      review check_ca67efd60384_9 e = .prohibited ↔ occurred check_ca67efd60384_9 e :=
  event_iff check_ca67efd60384_9 e
example : tests check_ca67efd60384_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位在公务或者公共活动中，应当使用规范汉字。
正向行为及其限定核对
-/
def check_19eec91bc319_7 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位在公务或者公共活动中，", .duty, none, "使用", "规范汉字"⟩
theorem rule_19eec91bc319_7 (e : Evidence) :
    review check_19eec91bc319_7 e = .fulfilled ∨ review check_19eec91bc319_7 e = .exercised ∨
      review check_19eec91bc319_7 e = .prohibited ↔ occurred check_19eec91bc319_7 e :=
  event_iff check_19eec91bc319_7 e
example : tests check_19eec91bc319_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十五条（节选）　董事会、监事会中的职工代表参与公司重大问题决策，应当事先听取职工和工会的意见，
正向行为及其限定核对
-/
def check_7c677d2a6b44_15 : Rule :=
  ⟨"董事会、监事会中的职工代表参与公司重大问题决策，", .duty, (some "事先"), "听取", "职工和工会的意见"⟩
theorem rule_7c677d2a6b44_15 (e : Evidence) :
    review check_7c677d2a6b44_15 e = .fulfilled ∨ review check_7c677d2a6b44_15 e = .exercised ∨
      review check_7c677d2a6b44_15 e = .prohibited ↔ occurred check_7c677d2a6b44_15 e :=
  event_iff check_7c677d2a6b44_15 e
example : tests check_7c677d2a6b44_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第七条（节选）　对在工会劳动法律监督工作中贡献突出的工会组织和个人，地方各级人民政府和地方各级总工会应当给予表彰、奖励。
正向行为及其限定核对
-/
def check_9ceba6c05c3d_7 : Rule :=
  ⟨"对在工会劳动法律监督工作中贡献突出的工会组织和个人，地方各级人民政府和地方各级总工会", .duty, none, "给予", "表彰、奖励"⟩
theorem rule_9ceba6c05c3d_7 (e : Evidence) :
    review check_9ceba6c05c3d_7 e = .fulfilled ∨ review check_9ceba6c05c3d_7 e = .exercised ∨
      review check_9ceba6c05c3d_7 e = .prohibited ↔ occurred check_9ceba6c05c3d_7 e :=
  event_iff check_9ceba6c05c3d_7 e
example : tests check_9ceba6c05c3d_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第九条（节选）　用人单位与职工一方就职工年度工资调整水平和调整部分的分配办法等签订集体合同或者工资专项集体合同，应当采取集体协商的方式。
正向行为及其限定核对
-/
def check_3a48a7636af6_9 : Rule :=
  ⟨"用人单位与职工一方就职工年度工资调整水平和调整部分的分配办法等签订集体合同或者工资专项集体合同，", .duty, none, "采取", "集体协商的方式"⟩
theorem rule_3a48a7636af6_9 (e : Evidence) :
    review check_3a48a7636af6_9 e = .fulfilled ∨ review check_3a48a7636af6_9 e = .exercised ∨
      review check_3a48a7636af6_9 e = .prohibited ↔ occurred check_3a48a7636af6_9 e :=
  event_iff check_3a48a7636af6_9 e
example : tests check_3a48a7636af6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第三十四条（节选）　用人单位依法变动劳动者工作岗位降低其工资水平，应当符合用人单位依法制定的规章制度的规定，
正向行为及其限定核对
-/
def check_3a48a7636af6_34 : Rule :=
  ⟨"用人单位依法变动劳动者工作岗位降低其工资水平，", .duty, none, "符合", "用人单位依法制定的规章制度的规定"⟩
theorem rule_3a48a7636af6_34 (e : Evidence) :
    review check_3a48a7636af6_34 e = .fulfilled ∨ review check_3a48a7636af6_34 e = .exercised ∨
      review check_3a48a7636af6_34 e = .prohibited ↔ occurred check_3a48a7636af6_34 e :=
  event_iff check_3a48a7636af6_34 e
example : tests check_3a48a7636af6_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十七条（节选）　人大街道工委的工作经费应当列入财政预算。
正向行为及其限定核对
-/
def check_123c48696ff8_17 : Rule :=
  ⟨"人大街道工委的工作经费", .duty, none, "列入", "财政预算"⟩
theorem rule_123c48696ff8_17 (e : Evidence) :
    review check_123c48696ff8_17 e = .fulfilled ∨ review check_123c48696ff8_17 e = .exercised ∨
      review check_123c48696ff8_17 e = .prohibited ↔ occurred check_123c48696ff8_17 e :=
  event_iff check_123c48696ff8_17 e
example : tests check_123c48696ff8_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二十四条（节选）　利用互联网发布、发送广告，不得影响用户正常使用网络，
禁止行为与对象同案核对
-/
def check_48cf6f57df5d_24 : Rule :=
  ⟨"利用互联网发布、发送广告，", .ban, none, "影响", "用户正常使用网络"⟩
theorem rule_48cf6f57df5d_24 (e : Evidence) :
    review check_48cf6f57df5d_24 e = .fulfilled ∨ review check_48cf6f57df5d_24 e = .exercised ∨
      review check_48cf6f57df5d_24 e = .prohibited ↔ occurred check_48cf6f57df5d_24 e :=
  event_iff check_48cf6f57df5d_24 e
example : tests check_48cf6f57df5d_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第七条（节选）　从事建筑市场活动，实施建筑市场监督管理，应当严格执行工程建设程序以及国家和省工程建设标准、规范、规程，
正向行为及其限定核对
-/
def check_1c8035c2d78a_7 : Rule :=
  ⟨"从事建筑市场活动，实施建筑市场监督管理，", .duty, (some "严格"), "执行", "工程建设程序以及国家和省工程建设标准、规范、规程"⟩
theorem rule_1c8035c2d78a_7 (e : Evidence) :
    review check_1c8035c2d78a_7 e = .fulfilled ∨ review check_1c8035c2d78a_7 e = .exercised ∨
      review check_1c8035c2d78a_7 e = .prohibited ↔ occurred check_1c8035c2d78a_7 e :=
  event_iff check_1c8035c2d78a_7 e
example : tests check_1c8035c2d78a_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第三十四条（节选）　逾期不拨付的，承包人可以停止勘察、设计、施工等活动，
可选行为及其限定核对
-/
def check_1c8035c2d78a_34 : Rule :=
  ⟨"逾期不拨付的，承包人", .option, none, "停止", "勘察、设计、施工等活动"⟩
theorem rule_1c8035c2d78a_34 (e : Evidence) :
    review check_1c8035c2d78a_34 e = .fulfilled ∨ review check_1c8035c2d78a_34 e = .exercised ∨
      review check_1c8035c2d78a_34 e = .prohibited ↔ occurred check_1c8035c2d78a_34 e :=
  event_iff check_1c8035c2d78a_34 e
example : tests check_1c8035c2d78a_34 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第十七条（节选）　开发区的设立、升级、调整规划面积或者区位，应当符合省开发区总体发展规划要求，
正向行为及其限定核对
-/
def check_4b9c0512a750_17 : Rule :=
  ⟨"开发区的设立、升级、调整规划面积或者区位，", .duty, none, "符合", "省开发区总体发展规划要求"⟩
theorem rule_4b9c0512a750_17 (e : Evidence) :
    review check_4b9c0512a750_17 e = .fulfilled ∨ review check_4b9c0512a750_17 e = .exercised ∨
      review check_4b9c0512a750_17 e = .prohibited ↔ occurred check_4b9c0512a750_17 e :=
  event_iff check_4b9c0512a750_17 e
example : tests check_4b9c0512a750_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第二十一条（节选）　新建民用建筑应当符合绿色建筑标准，
正向行为及其限定核对
-/
def check_e3de8dab7a2d_21 : Rule :=
  ⟨"新建民用建筑", .duty, none, "符合", "绿色建筑标准"⟩
theorem rule_e3de8dab7a2d_21 (e : Evidence) :
    review check_e3de8dab7a2d_21 e = .fulfilled ∨ review check_e3de8dab7a2d_21 e = .exercised ∨
      review check_e3de8dab7a2d_21 e = .prohibited ↔ occurred check_e3de8dab7a2d_21 e :=
  event_iff check_e3de8dab7a2d_21 e
example : tests check_e3de8dab7a2d_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第七条（节选）　共产主义青年团应当做好青年志愿服务工作，
正向行为及其限定核对
-/
def check_1baaeea07f40_7 : Rule :=
  ⟨"共产主义青年团", .duty, none, "做好", "青年志愿服务工作"⟩
theorem rule_1baaeea07f40_7 (e : Evidence) :
    review check_1baaeea07f40_7 e = .fulfilled ∨ review check_1baaeea07f40_7 e = .exercised ∨
      review check_1baaeea07f40_7 e = .prohibited ↔ occurred check_1baaeea07f40_7 e :=
  event_iff check_1baaeea07f40_7 e
example : tests check_1baaeea07f40_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三十一条（节选）　招标人根据项目具体情况，可以组织潜在投标人踏勘项目现场或者召开投标预备会，
可选行为及其限定核对
-/
def check_1f012bf1d8d5_31 : Rule :=
  ⟨"招标人根据项目具体情况，", .option, none, "组织", "潜在投标人踏勘项目现场或者召开投标预备会"⟩
theorem rule_1f012bf1d8d5_31 (e : Evidence) :
    review check_1f012bf1d8d5_31 e = .fulfilled ∨ review check_1f012bf1d8d5_31 e = .exercised ∨
      review check_1f012bf1d8d5_31 e = .prohibited ↔ occurred check_1f012bf1d8d5_31 e :=
  event_iff check_1f012bf1d8d5_31 e
example : tests check_1f012bf1d8d5_31 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第二十七条（节选）　高速公路以及其他封闭式收费公路，应当实行联网收费、统一结算和管理。
正向行为及其限定核对
-/
def check_1fe930c4113d_27 : Rule :=
  ⟨"高速公路以及其他封闭式收费公路，", .duty, none, "实行", "联网收费、统一结算和管理"⟩
theorem rule_1fe930c4113d_27 (e : Evidence) :
    review check_1fe930c4113d_27 e = .fulfilled ∨ review check_1fe930c4113d_27 e = .exercised ∨
      review check_1fe930c4113d_27 e = .prohibited ↔ occurred check_1fe930c4113d_27 e :=
  event_iff check_1fe930c4113d_27 e
example : tests check_1fe930c4113d_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第三十二条（节选）　非封闭式收费公路经营管理者对经常通过收费站的车辆或者收费站所在地一定范围内的车辆，应当给予便利化服务，
正向行为及其限定核对
-/
def check_1fe930c4113d_32 : Rule :=
  ⟨"非封闭式收费公路经营管理者对经常通过收费站的车辆或者收费站所在地一定范围内的车辆，", .duty, none, "给予", "便利化服务"⟩
theorem rule_1fe930c4113d_32 (e : Evidence) :
    review check_1fe930c4113d_32 e = .fulfilled ∨ review check_1fe930c4113d_32 e = .exercised ∨
      review check_1fe930c4113d_32 e = .prohibited ↔ occurred check_1fe930c4113d_32 e :=
  event_iff check_1fe930c4113d_32 e
example : tests check_1fe930c4113d_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第六十四条（节选）　开展数据处理活动，不得危害国家安全、公共利益，
禁止行为与对象同案核对
-/
def check_fbaa91550a49_64 : Rule :=
  ⟨"开展数据处理活动，", .ban, none, "危害", "国家安全、公共利益"⟩
theorem rule_fbaa91550a49_64 (e : Evidence) :
    review check_fbaa91550a49_64 e = .fulfilled ∨ review check_fbaa91550a49_64 e = .exercised ∨
      review check_fbaa91550a49_64 e = .prohibited ↔ occurred check_fbaa91550a49_64 e :=
  event_iff check_fbaa91550a49_64 e
example : tests check_fbaa91550a49_64 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十九条（节选）　数据交易场所应当建立规范透明、高效便利、安全可控、可追溯的数据交易服务环境，
正向行为及其限定核对
-/
def check_6b8312be9606_39 : Rule :=
  ⟨"数据交易场所", .duty, none, "建立", "规范透明、高效便利、安全可控、可追溯的数据交易服务环境"⟩
theorem rule_6b8312be9606_39 (e : Evidence) :
    review check_6b8312be9606_39 e = .fulfilled ∨ review check_6b8312be9606_39 e = .exercised ∨
      review check_6b8312be9606_39 e = .prohibited ↔ occurred check_6b8312be9606_39 e :=
  event_iff check_6b8312be9606_39 e
example : tests check_6b8312be9606_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十一条（节选）　各级各类档案馆（室）应当使用符合国家标准的档案用品和装具；
正向行为及其限定核对
-/
def check_65364a9ef3d4_21 : Rule :=
  ⟨"各级各类档案馆（室）", .duty, none, "使用", "符合国家标准的档案用品和装具"⟩
theorem rule_65364a9ef3d4_21 (e : Evidence) :
    review check_65364a9ef3d4_21 e = .fulfilled ∨ review check_65364a9ef3d4_21 e = .exercised ∨
      review check_65364a9ef3d4_21 e = .prohibited ↔ occurred check_65364a9ef3d4_21 e :=
  event_iff check_65364a9ef3d4_21 e
example : tests check_65364a9ef3d4_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第二十四条（节选）　普及残疾儿童少年义务教育，适合接受义务教育的残疾儿童少年入学率应当达到健全儿童少年同等水平。
正向行为及其限定核对
-/
def check_fa87354493a0_24 : Rule :=
  ⟨"普及残疾儿童少年义务教育，适合接受义务教育的残疾儿童少年入学率", .duty, none, "达到", "健全儿童少年同等水平"⟩
theorem rule_fa87354493a0_24 (e : Evidence) :
    review check_fa87354493a0_24 e = .fulfilled ∨ review check_fa87354493a0_24 e = .exercised ∨
      review check_fa87354493a0_24 e = .prohibited ↔ occurred check_fa87354493a0_24 e :=
  event_iff check_fa87354493a0_24 e
example : tests check_fa87354493a0_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第五十九条（节选）　工业和信息化、通信管理、广播电视等部门应当全面推进信息无障碍建设，
正向行为及其限定核对
-/
def check_fa87354493a0_59 : Rule :=
  ⟨"工业和信息化、通信管理、广播电视等部门", .duty, (some "全面"), "推进", "信息无障碍建设"⟩
theorem rule_fa87354493a0_59 (e : Evidence) :
    review check_fa87354493a0_59 e = .fulfilled ∨ review check_fa87354493a0_59 e = .exercised ∨
      review check_fa87354493a0_59 e = .prohibited ↔ occurred check_fa87354493a0_59 e :=
  event_iff check_fa87354493a0_59 e
example : tests check_fa87354493a0_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第十条（节选）　新建、改建、扩建殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬设施，应当符合国土空间规划和殡葬设施建设规划并依法办理许可手续，
正向行为及其限定核对
-/
def check_13b1277af2ef_10 : Rule :=
  ⟨"新建、改建、扩建殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬设施，", .duty, none, "符合", "国土空间规划和殡葬设施建设规划并依法办理许可手续"⟩
theorem rule_13b1277af2ef_10 (e : Evidence) :
    review check_13b1277af2ef_10 e = .fulfilled ∨ review check_13b1277af2ef_10 e = .exercised ∨
      review check_13b1277af2ef_10 e = .prohibited ↔ occurred check_13b1277af2ef_10 e :=
  event_iff check_13b1277af2ef_10 e
example : tests check_13b1277af2ef_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第二十七条（节选）　从事公益性殡葬服务的单位应当依法办理事业单位或者社会服务机构登记，
正向行为及其限定核对
-/
def check_13b1277af2ef_27 : Rule :=
  ⟨"从事公益性殡葬服务的单位", .duty, (some "依法"), "办理", "事业单位或者社会服务机构登记"⟩
theorem rule_13b1277af2ef_27 (e : Evidence) :
    review check_13b1277af2ef_27 e = .fulfilled ∨ review check_13b1277af2ef_27 e = .exercised ∨
      review check_13b1277af2ef_27 e = .prohibited ↔ occurred check_13b1277af2ef_27 e :=
  event_iff check_13b1277af2ef_27 e
example : tests check_13b1277af2ef_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第十二条（节选）　运输机场应当建设完善旅客服务、航空货运集散、公共交通、油料供应以及航空器维修保障等配套基础设施。
正向行为及其限定核对
-/
def check_7995fee0d640_12 : Rule :=
  ⟨"运输机场", .duty, none, "建设", "完善旅客服务、航空货运集散、公共交通、油料供应以及航空器维修保障等配套基础设施"⟩
theorem rule_7995fee0d640_12 (e : Evidence) :
    review check_7995fee0d640_12 e = .fulfilled ∨ review check_7995fee0d640_12 e = .exercised ∨
      review check_7995fee0d640_12 e = .prohibited ↔ occurred check_7995fee0d640_12 e :=
  event_iff check_7995fee0d640_12 e
example : tests check_7995fee0d640_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第十九条（节选）　进行气候可行性论证，应当使用符合国家气象技术标准的气象资料。
正向行为及其限定核对
-/
def check_e79c9ce463b2_19 : Rule :=
  ⟨"进行气候可行性论证，", .duty, none, "使用", "符合国家气象技术标准的气象资料"⟩
theorem rule_e79c9ce463b2_19 (e : Evidence) :
    review check_e79c9ce463b2_19 e = .fulfilled ∨ review check_e79c9ce463b2_19 e = .exercised ∨
      review check_e79c9ce463b2_19 e = .prohibited ↔ occurred check_e79c9ce463b2_19 e :=
  event_iff check_e79c9ce463b2_19 e
example : tests check_e79c9ce463b2_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第三十七条（节选）　水库水产养殖应当合理确定养殖规模、密度，
正向行为及其限定核对
-/
def check_d62f180aa3a4_37 : Rule :=
  ⟨"水库水产养殖", .duty, (some "合理"), "确定", "养殖规模、密度"⟩
theorem rule_d62f180aa3a4_37 (e : Evidence) :
    review check_d62f180aa3a4_37 e = .fulfilled ∨ review check_d62f180aa3a4_37 e = .exercised ∨
      review check_d62f180aa3a4_37 e = .prohibited ↔ occurred check_d62f180aa3a4_37 e :=
  event_iff check_d62f180aa3a4_37 e
example : tests check_d62f180aa3a4_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第十二条（节选）　出现严重旱情，应当服从水行政主管部门的统一调度安排。
正向行为及其限定核对
-/
def check_2ec49ccdef84_12 : Rule :=
  ⟨"出现严重旱情，", .duty, none, "服从", "水行政主管部门的统一调度安排"⟩
theorem rule_2ec49ccdef84_12 (e : Evidence) :
    review check_2ec49ccdef84_12 e = .fulfilled ∨ review check_2ec49ccdef84_12 e = .exercised ∨
      review check_2ec49ccdef84_12 e = .prohibited ↔ occurred check_2ec49ccdef84_12 e :=
  event_iff check_2ec49ccdef84_12 e
example : tests check_2ec49ccdef84_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第六十一条（节选）　任何单位和个人不得非法干涉水路交通运输经营人的生产经营活动，
禁止行为明示修饰语核对
-/
def check_cea0c0e1bcaa_61 : Rule :=
  ⟨"任何单位和个人", .ban, (some "非法"), "干涉", "水路交通运输经营人的生产经营活动"⟩
theorem rule_cea0c0e1bcaa_61 (e : Evidence) :
    review check_cea0c0e1bcaa_61 e = .fulfilled ∨ review check_cea0c0e1bcaa_61 e = .exercised ∨
      review check_cea0c0e1bcaa_61 e = .prohibited ↔ occurred check_cea0c0e1bcaa_61 e :=
  event_iff check_cea0c0e1bcaa_61 e
example : tests check_cea0c0e1bcaa_61 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十一条（节选）　建立数字区域地理空间信息基础框架、地理信息公共服务平台和财政投资的地理信息系统，应当采用全省统一标准的基础地理信息数据。
正向行为及其限定核对
-/
def check_c6c452e0011e_11 : Rule :=
  ⟨"建立数字区域地理空间信息基础框架、地理信息公共服务平台和财政投资的地理信息系统，", .duty, none, "采用", "全省统一标准的基础地理信息数据"⟩
theorem rule_c6c452e0011e_11 (e : Evidence) :
    review check_c6c452e0011e_11 e = .fulfilled ∨ review check_c6c452e0011e_11 e = .exercised ∨
      review check_c6c452e0011e_11 e = .prohibited ↔ occurred check_c6c452e0011e_11 e :=
  event_iff check_c6c452e0011e_11 e
example : tests check_c6c452e0011e_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第四条（节选）　单位和个人使用海域，应当依法取得海域使用权。
正向行为及其限定核对
-/
def check_4a1e892b9c1c_4 : Rule :=
  ⟨"单位和个人使用海域，", .duty, (some "依法"), "取得", "海域使用权"⟩
theorem rule_4a1e892b9c1c_4 (e : Evidence) :
    review check_4a1e892b9c1c_4 e = .fulfilled ∨ review check_4a1e892b9c1c_4 e = .exercised ∨
      review check_4a1e892b9c1c_4 e = .prohibited ↔ occurred check_4a1e892b9c1c_4 e :=
  event_iff check_4a1e892b9c1c_4 e
example : tests check_4a1e892b9c1c_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第二十七条（节选）　海岸工程、海洋工程建设项目应当依法进行生态环境影响评价，
正向行为及其限定核对
-/
def check_aed9ba28e3b9_27 : Rule :=
  ⟨"海岸工程、海洋工程建设项目", .duty, (some "依法"), "进行", "生态环境影响评价"⟩
theorem rule_aed9ba28e3b9_27 (e : Evidence) :
    review check_aed9ba28e3b9_27 e = .fulfilled ∨ review check_aed9ba28e3b9_27 e = .exercised ∨
      review check_aed9ba28e3b9_27 e = .prohibited ↔ occurred check_aed9ba28e3b9_27 e :=
  event_iff check_aed9ba28e3b9_27 e
example : tests check_aed9ba28e3b9_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第十六条（节选）　取得渔业港口经营许可，应当具有固定的经营场所，
正向行为及其限定核对
-/
def check_8b440ac3f355_16 : Rule :=
  ⟨"取得渔业港口经营许可，", .duty, none, "具有", "固定的经营场所"⟩
theorem rule_8b440ac3f355_16 (e : Evidence) :
    review check_8b440ac3f355_16 e = .fulfilled ∨ review check_8b440ac3f355_16 e = .exercised ∨
      review check_8b440ac3f355_16 e = .prohibited ↔ occurred check_8b440ac3f355_16 e :=
  event_iff check_8b440ac3f355_16 e
example : tests check_8b440ac3f355_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第三十六条（节选）　从事海洋渔业生产的企业和业主应当依法办理有关保险。
正向行为及其限定核对
-/
def check_9467bd115ba2_36 : Rule :=
  ⟨"从事海洋渔业生产的企业和业主", .duty, (some "依法"), "办理", "有关保险"⟩
theorem rule_9467bd115ba2_36 (e : Evidence) :
    review check_9467bd115ba2_36 e = .fulfilled ∨ review check_9467bd115ba2_36 e = .exercised ∨
      review check_9467bd115ba2_36 e = .prohibited ↔ occurred check_9467bd115ba2_36 e :=
  event_iff check_9467bd115ba2_36 e
example : tests check_9467bd115ba2_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第四十七条（节选）　湿地的保护、修复和管理情况，应当纳入本省领导干部自然资源资产离任审计。
正向行为及其限定核对
-/
def check_76bd6ac33b75_47 : Rule :=
  ⟨"湿地的保护、修复和管理情况，", .duty, none, "纳入", "本省领导干部自然资源资产离任审计"⟩
theorem rule_76bd6ac33b75_47 (e : Evidence) :
    review check_76bd6ac33b75_47 e = .fulfilled ∨ review check_76bd6ac33b75_47 e = .exercised ∨
      review check_76bd6ac33b75_47 e = .prohibited ↔ occurred check_76bd6ac33b75_47 e :=
  event_iff check_76bd6ac33b75_47 e
example : tests check_76bd6ac33b75_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第二十一条（节选）　候补成员可以列席业主委员会会议，
可选行为及其限定核对
-/
def check_4ba1afce5484_21 : Rule :=
  ⟨"候补成员", .option, none, "列席", "业主委员会会议"⟩
theorem rule_4ba1afce5484_21 (e : Evidence) :
    review check_4ba1afce5484_21 e = .fulfilled ∨ review check_4ba1afce5484_21 e = .exercised ∨
      review check_4ba1afce5484_21 e = .prohibited ↔ occurred check_4ba1afce5484_21 e :=
  event_iff check_4ba1afce5484_21 e
example : tests check_4ba1afce5484_21 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第四十三条（节选）　从事物业服务的企业应当具有独立的法人资格。
正向行为及其限定核对
-/
def check_4ba1afce5484_43 : Rule :=
  ⟨"从事物业服务的企业", .duty, none, "具有", "独立的法人资格"⟩
theorem rule_4ba1afce5484_43 (e : Evidence) :
    review check_4ba1afce5484_43 e = .fulfilled ∨ review check_4ba1afce5484_43 e = .exercised ∨
      review check_4ba1afce5484_43 e = .prohibited ↔ occurred check_4ba1afce5484_43 e :=
  event_iff check_4ba1afce5484_43 e
example : tests check_4ba1afce5484_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第七十五条（节选）　住宅专项维修资金属于业主所有，专项用于国家规定的保修期届满后物业共用部分、共用设施设备的维修、更新和改造，不得挪作他用。
禁止行为与对象同案核对
-/
def check_4ba1afce5484_75 : Rule :=
  ⟨"住宅专项维修资金属于业主所有，专项用于国家规定的保修期届满后物业共用部分、共用设施设备的维修、更新和改造，", .ban, none, "挪作", "他用"⟩
theorem rule_4ba1afce5484_75 (e : Evidence) :
    review check_4ba1afce5484_75 e = .fulfilled ∨ review check_4ba1afce5484_75 e = .exercised ∨
      review check_4ba1afce5484_75 e = .prohibited ↔ occurred check_4ba1afce5484_75 e :=
  event_iff check_4ba1afce5484_75 e
example : tests check_4ba1afce5484_75 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第十五条（节选）　电力建设项目应当符合电力规划和国家产业政策，
正向行为及其限定核对
-/
def check_f19cabe5c762_15 : Rule :=
  ⟨"电力建设项目", .duty, none, "符合", "电力规划和国家产业政策"⟩
theorem rule_f19cabe5c762_15 (e : Evidence) :
    review check_f19cabe5c762_15 e = .fulfilled ∨ review check_f19cabe5c762_15 e = .exercised ∨
      review check_f19cabe5c762_15 e = .prohibited ↔ occurred check_f19cabe5c762_15 e :=
  event_iff check_f19cabe5c762_15 e
example : tests check_f19cabe5c762_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第五十三条（节选）　供电企业应当采用信息化和智能化技术，
正向行为及其限定核对
-/
def check_f19cabe5c762_53 : Rule :=
  ⟨"供电企业", .duty, none, "采用", "信息化和智能化技术"⟩
theorem rule_f19cabe5c762_53 (e : Evidence) :
    review check_f19cabe5c762_53 e = .fulfilled ∨ review check_f19cabe5c762_53 e = .exercised ∨
      review check_f19cabe5c762_53 e = .prohibited ↔ occurred check_f19cabe5c762_53 e :=
  event_iff check_f19cabe5c762_53 e
example : tests check_f19cabe5c762_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第十二条（节选）　国家机关、企业事业单位和其他社会组织应当结合各自实际开展社会科学普及活动。
正向行为及其限定核对
-/
def check_7c737ddaa256_12 : Rule :=
  ⟨"国家机关、企业事业单位和其他社会组织", .duty, none, "结合", "各自实际开展社会科学普及活动"⟩
theorem rule_7c737ddaa256_12 (e : Evidence) :
    review check_7c737ddaa256_12 e = .fulfilled ∨ review check_7c737ddaa256_12 e = .exercised ∨
      review check_7c737ddaa256_12 e = .prohibited ↔ occurred check_7c737ddaa256_12 e :=
  event_iff check_7c737ddaa256_12 e
example : tests check_7c737ddaa256_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第十四条（节选）　社区矫正对象的监护人、家庭成员、所在单位或者就读学校，应当协助社区矫正机构做好社区矫正工作。
正向行为及其限定核对
-/
def check_a6691669b07e_14 : Rule :=
  ⟨"社区矫正对象的监护人、家庭成员、所在单位或者就读学校，", .duty, none, "协助", "社区矫正机构做好社区矫正工作"⟩
theorem rule_a6691669b07e_14 (e : Evidence) :
    review check_a6691669b07e_14 e = .fulfilled ∨ review check_a6691669b07e_14 e = .exercised ∨
      review check_a6691669b07e_14 e = .prohibited ↔ occurred check_a6691669b07e_14 e :=
  event_iff check_a6691669b07e_14 e
example : tests check_a6691669b07e_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位以及其他组织和公民，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_e3534dd3b7ce_3 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织和公民，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_e3534dd3b7ce_3 (e : Evidence) :
    review check_e3534dd3b7ce_3 e = .fulfilled ∨ review check_e3534dd3b7ce_3 e = .exercised ∨
      review check_e3534dd3b7ce_3 e = .prohibited ↔ occurred check_e3534dd3b7ce_3 e :=
  event_iff check_e3534dd3b7ce_3 e
example : tests check_e3534dd3b7ce_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十七条（节选）　种子生产经营者通过网络销售种子的，应当依法取得种子生产经营许可证或者向当地农业、林业主管部门备案，
正向行为及其限定核对
-/
def check_29db3561825c_27 : Rule :=
  ⟨"种子生产经营者通过网络销售种子的，", .duty, (some "依法"), "取得", "种子生产经营许可证或者向当地农业、林业主管部门备案"⟩
theorem rule_29db3561825c_27 (e : Evidence) :
    review check_29db3561825c_27 e = .fulfilled ∨ review check_29db3561825c_27 e = .exercised ∨
      review check_29db3561825c_27 e = .prohibited ↔ occurred check_29db3561825c_27 e :=
  event_iff check_29db3561825c_27 e
example : tests check_29db3561825c_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第三条（节选）　科普工作应当贯彻长期、稳定、有效发展的方针，
正向行为及其限定核对
-/
def check_612dcd9a0340_3 : Rule :=
  ⟨"科普工作", .duty, none, "贯彻", "长期、稳定、有效发展的方针"⟩
theorem rule_612dcd9a0340_3 (e : Evidence) :
    review check_612dcd9a0340_3 e = .fulfilled ∨ review check_612dcd9a0340_3 e = .exercised ∨
      review check_612dcd9a0340_3 e = .prohibited ↔ occurred check_612dcd9a0340_3 e :=
  event_iff check_612dcd9a0340_3 e
example : tests check_612dcd9a0340_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十二条（节选）　对国家机关工作人员和企业事业单位管理人员开展的科普活动，应当帮助他们了解科技发展动态，
正向行为及其限定核对
-/
def check_612dcd9a0340_12 : Rule :=
  ⟨"对国家机关工作人员和企业事业单位管理人员开展的科普活动，", .duty, none, "帮助", "他们了解科技发展动态"⟩
theorem rule_612dcd9a0340_12 (e : Evidence) :
    review check_612dcd9a0340_12 e = .fulfilled ∨ review check_612dcd9a0340_12 e = .exercised ∨
      review check_612dcd9a0340_12 e = .prohibited ↔ occurred check_612dcd9a0340_12 e :=
  event_iff check_612dcd9a0340_12 e
example : tests check_612dcd9a0340_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第二十六条（节选）　商场、商店应当结合商品销售做好科普宣传工作。
正向行为及其限定核对
-/
def check_612dcd9a0340_26 : Rule :=
  ⟨"商场、商店", .duty, none, "结合", "商品销售做好科普宣传工作"⟩
theorem rule_612dcd9a0340_26 (e : Evidence) :
    review check_612dcd9a0340_26 e = .fulfilled ∨ review check_612dcd9a0340_26 e = .exercised ∨
      review check_612dcd9a0340_26 e = .prohibited ↔ occurred check_612dcd9a0340_26 e :=
  event_iff check_612dcd9a0340_26 e
example : tests check_612dcd9a0340_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第二十七条（节选）　环境保护、资源开发、监测等相关单位在开展工作的同时，应当宣传可持续发展的有关知识。
正向行为及其限定核对
-/
def check_612dcd9a0340_27 : Rule :=
  ⟨"环境保护、资源开发、监测等相关单位在开展工作的同时，", .duty, none, "宣传", "可持续发展的有关知识"⟩
theorem rule_612dcd9a0340_27 (e : Evidence) :
    review check_612dcd9a0340_27 e = .fulfilled ∨ review check_612dcd9a0340_27 e = .exercised ∨
      review check_612dcd9a0340_27 e = .prohibited ↔ occurred check_612dcd9a0340_27 e :=
  event_iff check_612dcd9a0340_27 e
example : tests check_612dcd9a0340_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第二十九条（节选）　新闻工作者、国家机关工作人员和企业事业单位管理人员，应当结合本职工作积极参与科普工作。
正向行为及其限定核对
-/
def check_612dcd9a0340_29 : Rule :=
  ⟨"新闻工作者、国家机关工作人员和企业事业单位管理人员，", .duty, none, "结合", "本职工作积极参与科普工作"⟩
theorem rule_612dcd9a0340_29 (e : Evidence) :
    review check_612dcd9a0340_29 e = .fulfilled ∨ review check_612dcd9a0340_29 e = .exercised ∨
      review check_612dcd9a0340_29 e = .prohibited ↔ occurred check_612dcd9a0340_29 e :=
  event_iff check_612dcd9a0340_29 e
example : tests check_612dcd9a0340_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第三条（节选）　开展科学技术进步促进工作，应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_1ee820d50066_3 : Rule :=
  ⟨"开展科学技术进步促进工作，", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_1ee820d50066_3 (e : Evidence) :
    review check_1ee820d50066_3 e = .fulfilled ∨ review check_1ee820d50066_3 e = .exercised ∨
      review check_1ee820d50066_3 e = .prohibited ↔ occurred check_1ee820d50066_3 e :=
  event_iff check_1ee820d50066_3 e
example : tests check_1ee820d50066_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第四十二条（节选）　广播、电视、报刊、互联网等媒体应当宣传红十字事业、弘扬红十字精神，
正向行为及其限定核对
-/
def check_b65dfe32da79_42 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", .duty, none, "宣传", "红十字事业、弘扬红十字精神"⟩
theorem rule_b65dfe32da79_42 (e : Evidence) :
    review check_b65dfe32da79_42 e = .fulfilled ∨ review check_b65dfe32da79_42 e = .exercised ∨
      review check_b65dfe32da79_42 e = .prohibited ↔ occurred check_b65dfe32da79_42 e :=
  event_iff check_b65dfe32da79_42 e
example : tests check_b65dfe32da79_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第四十四条（节选）　任何组织和个人不得阻碍红十字会工作人员依法履行职责，
禁止行为与对象同案核对
-/
def check_b65dfe32da79_44 : Rule :=
  ⟨"任何组织和个人", .ban, none, "阻碍", "红十字会工作人员依法履行职责"⟩
theorem rule_b65dfe32da79_44 (e : Evidence) :
    review check_b65dfe32da79_44 e = .fulfilled ∨ review check_b65dfe32da79_44 e = .exercised ∨
      review check_b65dfe32da79_44 e = .prohibited ↔ occurred check_b65dfe32da79_44 e :=
  event_iff check_b65dfe32da79_44 e
example : tests check_b65dfe32da79_44 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第三十二条（节选）　建筑节能改造应当进行建筑节能量核定。
正向行为及其限定核对
-/
def check_8714c60de370_32 : Rule :=
  ⟨"建筑节能改造", .duty, none, "进行", "建筑节能量核定"⟩
theorem rule_8714c60de370_32 (e : Evidence) :
    review check_8714c60de370_32 e = .fulfilled ∨ review check_8714c60de370_32 e = .exercised ∨
      review check_8714c60de370_32 e = .prohibited ↔ occurred check_8714c60de370_32 e :=
  event_iff check_8714c60de370_32 e
example : tests check_8714c60de370_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第十四条（节选）　签订赡养协议应当征得老年人同意。
正向行为及其限定核对
-/
def check_a0eebf2a4b94_14 : Rule :=
  ⟨"签订赡养协议", .duty, none, "征得", "老年人同意"⟩
theorem rule_a0eebf2a4b94_14 (e : Evidence) :
    review check_a0eebf2a4b94_14 e = .fulfilled ∨ review check_a0eebf2a4b94_14 e = .exercised ∨
      review check_a0eebf2a4b94_14 e = .prohibited ↔ occurred check_a0eebf2a4b94_14 e :=
  event_iff check_a0eebf2a4b94_14 e
example : tests check_a0eebf2a4b94_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第十六条（节选）　其他产生职业病危害的用人单位，应当配备专职或者兼职的职业健康管理人员，
正向行为及其限定核对
-/
def check_c8722aaca1a0_16 : Rule :=
  ⟨"其他产生职业病危害的用人单位，", .duty, none, "配备", "专职或者兼职的职业健康管理人员"⟩
theorem rule_c8722aaca1a0_16 (e : Evidence) :
    review check_c8722aaca1a0_16 e = .fulfilled ∨ review check_c8722aaca1a0_16 e = .exercised ∨
      review check_c8722aaca1a0_16 e = .prohibited ↔ occurred check_c8722aaca1a0_16 e :=
  event_iff check_c8722aaca1a0_16 e
example : tests check_c8722aaca1a0_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第二十二条（节选）　以水为主要原料生产饮料、饮用水等产品的企业应当采用节水型生产工艺、技术和设备。
正向行为及其限定核对
-/
def check_9398348b5efe_22 : Rule :=
  ⟨"以水为主要原料生产饮料、饮用水等产品的企业", .duty, none, "采用", "节水型生产工艺、技术和设备"⟩
theorem rule_9398348b5efe_22 (e : Evidence) :
    review check_9398348b5efe_22 e = .fulfilled ∨ review check_9398348b5efe_22 e = .exercised ∨
      review check_9398348b5efe_22 e = .prohibited ↔ occurred check_9398348b5efe_22 e :=
  event_iff check_9398348b5efe_22 e
example : tests check_9398348b5efe_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第二十三条（节选）　公共供水企业应当采用先进的制水工艺，
正向行为及其限定核对
-/
def check_9398348b5efe_23 : Rule :=
  ⟨"公共供水企业", .duty, none, "采用", "先进的制水工艺"⟩
theorem rule_9398348b5efe_23 (e : Evidence) :
    review check_9398348b5efe_23 e = .fulfilled ∨ review check_9398348b5efe_23 e = .exercised ∨
      review check_9398348b5efe_23 e = .prohibited ↔ occurred check_9398348b5efe_23 e :=
  event_iff check_9398348b5efe_23 e
example : tests check_9398348b5efe_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第八条（节选）　成立行业协会，应当依法履行登记手续。
正向行为及其限定核对
-/
def check_13a0435d95ff_8 : Rule :=
  ⟨"成立行业协会，", .duty, (some "依法"), "履行", "登记手续"⟩
theorem rule_13a0435d95ff_8 (e : Evidence) :
    review check_13a0435d95ff_8 e = .fulfilled ∨ review check_13a0435d95ff_8 e = .exercised ∨
      review check_13a0435d95ff_8 e = .prohibited ↔ occurred check_13a0435d95ff_8 e :=
  event_iff check_13a0435d95ff_8 e
example : tests check_13a0435d95ff_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第十三条（节选）　经营者应当保证商品计量和服务计量的准确。
正向行为及其限定核对
-/
def check_cd12087beec2_13 : Rule :=
  ⟨"经营者", .duty, none, "保证", "商品计量和服务计量的准确"⟩
theorem rule_cd12087beec2_13 (e : Evidence) :
    review check_cd12087beec2_13 e = .fulfilled ∨ review check_cd12087beec2_13 e = .exercised ∨
      review check_cd12087beec2_13 e = .prohibited ↔ occurred check_cd12087beec2_13 e :=
  event_iff check_cd12087beec2_13 e
example : tests check_cd12087beec2_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第二十三条（节选）　国家法定计量检定机构和通过计量认证的测试机构，应当依法开展检定、测试，
正向行为及其限定核对
-/
def check_cd12087beec2_23 : Rule :=
  ⟨"国家法定计量检定机构和通过计量认证的测试机构，", .duty, (some "依法"), "开展", "检定、测试"⟩
theorem rule_cd12087beec2_23 (e : Evidence) :
    review check_cd12087beec2_23 e = .fulfilled ∨ review check_cd12087beec2_23 e = .exercised ∨
      review check_cd12087beec2_23 e = .prohibited ↔ occurred check_cd12087beec2_23 e :=
  event_iff check_cd12087beec2_23 e
example : tests check_cd12087beec2_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第十六条（节选）　较大的车站、机场、港口、旅游景区、商品交易市场、高等院校等人员密集、流动量大的公共场所应当设置提供邮政普遍服务的营业场所，
正向行为及其限定核对
-/
def check_9bfbcb0f3f29_16 : Rule :=
  ⟨"较大的车站、机场、港口、旅游景区、商品交易市场、高等院校等人员密集、流动量大的公共场所", .duty, none, "设置", "提供邮政普遍服务的营业场所"⟩
theorem rule_9bfbcb0f3f29_16 (e : Evidence) :
    review check_9bfbcb0f3f29_16 e = .fulfilled ∨ review check_9bfbcb0f3f29_16 e = .exercised ∨
      review check_9bfbcb0f3f29_16 e = .prohibited ↔ occurred check_9bfbcb0f3f29_16 e :=
  event_iff check_9bfbcb0f3f29_16 e
example : tests check_9bfbcb0f3f29_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第七条（节选）　从事铁路建设、运输、设备制造维修等活动的单位应当依法加强安全管理，
正向行为及其限定核对
-/
def check_3dd2126df802_7 : Rule :=
  ⟨"从事铁路建设、运输、设备制造维修等活动的单位", .duty, (some "依法"), "加强", "安全管理"⟩
theorem rule_3dd2126df802_7 (e : Evidence) :
    review check_3dd2126df802_7 e = .fulfilled ∨ review check_3dd2126df802_7 e = .exercised ∨
      review check_3dd2126df802_7 e = .prohibited ↔ occurred check_3dd2126df802_7 e :=
  event_iff check_3dd2126df802_7 e
example : tests check_3dd2126df802_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十五条（节选）　铁路线路安全保护区内既有建筑物、构筑物和供水、油气输送、光（电）缆等管线设施的产权人或者管理人，应当加强日常巡查维护，
正向行为及其限定核对
-/
def check_3dd2126df802_25 : Rule :=
  ⟨"铁路线路安全保护区内既有建筑物、构筑物和供水、油气输送、光（电）缆等管线设施的产权人或者管理人，", .duty, none, "加强", "日常巡查维护"⟩
theorem rule_3dd2126df802_25 (e : Evidence) :
    review check_3dd2126df802_25 e = .fulfilled ∨ review check_3dd2126df802_25 e = .exercised ∨
      review check_3dd2126df802_25 e = .prohibited ↔ occurred check_3dd2126df802_25 e :=
  event_iff check_3dd2126df802_25 e
example : tests check_3dd2126df802_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第二十四条（节选）　从事地震安全性评价相关工作的单位或者机构应当严格执行国家要求和技术标准，
正向行为及其限定核对
-/
def check_63d1cbdae674_24 : Rule :=
  ⟨"从事地震安全性评价相关工作的单位或者机构", .duty, (some "严格"), "执行", "国家要求和技术标准"⟩
theorem rule_63d1cbdae674_24 (e : Evidence) :
    review check_63d1cbdae674_24 e = .fulfilled ∨ review check_63d1cbdae674_24 e = .exercised ∨
      review check_63d1cbdae674_24 e = .prohibited ↔ occurred check_63d1cbdae674_24 e :=
  event_iff check_63d1cbdae674_24 e
example : tests check_63d1cbdae674_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第三十四条（节选）　集体合同草案应当提交职工（代表）大会或者全体职工审议通过。
正向行为及其限定核对
-/
def check_7456336c1af2_34 : Rule :=
  ⟨"集体合同草案", .duty, none, "提交", "职工（代表）大会或者全体职工审议通过"⟩
theorem rule_7456336c1af2_34 (e : Evidence) :
    review check_7456336c1af2_34 e = .fulfilled ∨ review check_7456336c1af2_34 e = .exercised ∨
      review check_7456336c1af2_34 e = .prohibited ↔ occurred check_7456336c1af2_34 e :=
  event_iff check_7456336c1af2_34 e
example : tests check_7456336c1af2_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第十二条（节选）　开展非物质文化遗产调查、考察、采访和实物征集等活动时，应当征得被调查对象的同意，
正向行为及其限定核对
-/
def check_3790a84de09f_12 : Rule :=
  ⟨"开展非物质文化遗产调查、考察、采访和实物征集等活动时，", .duty, none, "征得", "被调查对象的同意"⟩
theorem rule_3790a84de09f_12 (e : Evidence) :
    review check_3790a84de09f_12 e = .fulfilled ∨ review check_3790a84de09f_12 e = .exercised ∨
      review check_3790a84de09f_12 e = .prohibited ↔ occurred check_3790a84de09f_12 e :=
  event_iff check_3790a84de09f_12 e
example : tests check_3790a84de09f_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三十九条（节选）　利用非物质文化遗产进行创作、改编、展示、表演、产品开发、旅游观光等活动，应当尊重其原真性和文化内涵，
正向行为及其限定核对
-/
def check_3790a84de09f_39 : Rule :=
  ⟨"利用非物质文化遗产进行创作、改编、展示、表演、产品开发、旅游观光等活动，", .duty, none, "尊重", "其原真性和文化内涵"⟩
theorem rule_3790a84de09f_39 (e : Evidence) :
    review check_3790a84de09f_39 e = .fulfilled ∨ review check_3790a84de09f_39 e = .exercised ∨
      review check_3790a84de09f_39 e = .prohibited ↔ occurred check_3790a84de09f_39 e :=
  event_iff check_3790a84de09f_39 e
example : tests check_3790a84de09f_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第九条（节选）　风景名胜区范围应当保持景观完整，
正向行为及其限定核对
-/
def check_2f536304f663_9 : Rule :=
  ⟨"风景名胜区范围", .duty, none, "保持", "景观完整"⟩
theorem rule_2f536304f663_9 (e : Evidence) :
    review check_2f536304f663_9 e = .fulfilled ∨ review check_2f536304f663_9 e = .exercised ∨
      review check_2f536304f663_9 e = .prohibited ↔ occurred check_2f536304f663_9 e :=
  event_iff check_2f536304f663_9 e
example : tests check_2f536304f663_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第十七条（节选）　风景名胜区道路、输变电线路、通讯、供水、排水、供气等主要基础设施建设，应当列入各有关部门的建设计划。
正向行为及其限定核对
-/
def check_2f536304f663_17 : Rule :=
  ⟨"风景名胜区道路、输变电线路、通讯、供水、排水、供气等主要基础设施建设，", .duty, none, "列入", "各有关部门的建设计划"⟩
theorem rule_2f536304f663_17 (e : Evidence) :
    review check_2f536304f663_17 e = .fulfilled ∨ review check_2f536304f663_17 e = .exercised ∨
      review check_2f536304f663_17 e = .prohibited ↔ occurred check_2f536304f663_17 e :=
  event_iff check_2f536304f663_17 e
example : tests check_2f536304f663_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二十六条（节选）　在风景名胜区内的单位，凡涉及风景名胜资源保护与开发、利用的活动，必须服从风景名胜区管理机构的统一管理。
正向行为及其限定核对
-/
def check_2f536304f663_26 : Rule :=
  ⟨"在风景名胜区内的单位，凡涉及风景名胜资源保护与开发、利用的活动，", .duty, none, "服从", "风景名胜区管理机构的统一管理"⟩
theorem rule_2f536304f663_26 (e : Evidence) :
    review check_2f536304f663_26 e = .fulfilled ∨ review check_2f536304f663_26 e = .exercised ∨
      review check_2f536304f663_26 e = .prohibited ↔ occurred check_2f536304f663_26 e :=
  event_iff check_2f536304f663_26 e
example : tests check_2f536304f663_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十九条（节选）　行人、非机动车、摩托车、残疾人专用车、拖拉机、履带车、低速载货汽车、三轮汽车、轮式专用机械车、铰接式客车、全挂拖斗车、悬挂教练车号牌的车辆，以及其他设计最高时速低于七十公里的车辆，禁止进入高速公路。
禁止行为与对象同案核对
-/
def check_c88e4faede7c_29 : Rule :=
  ⟨"行人、非机动车、摩托车、残疾人专用车、拖拉机、履带车、低速载货汽车、三轮汽车、轮式专用机械车、铰接式客车、全挂拖斗车、悬挂教练车号牌的车辆，以及其他设计最高时速低于七十公里的车辆，", .ban, none, "进入", "高速公路"⟩
theorem rule_c88e4faede7c_29 (e : Evidence) :
    review check_c88e4faede7c_29 e = .fulfilled ∨ review check_c88e4faede7c_29 e = .exercised ∨
      review check_c88e4faede7c_29 e = .prohibited ↔ occurred check_c88e4faede7c_29 e :=
  event_iff check_c88e4faede7c_29 e
example : tests check_c88e4faede7c_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
