import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第十一条（节选）　在处理专利侵权纠纷过程中，管理专利工作的部门可以根据当事人的申请或者案情的需要，委托专利技术鉴定机构对专利技术进行鉴定。
可选委托、授权及邀请
-/
def check_6ee21cddb671_11 : Rule := ⟨"在处理专利侵权纠纷过程中，管理专利工作的部门", none, some "根据当事人的申请或者案情的需要", .entrust, "委托", "专利技术鉴定机构对专利技术进行鉴定"⟩
theorem rule_6ee21cddb671_11 (e : Evidence) (c : Claim) :
    review check_6ee21cddb671_11 e c = .supported ↔ supported check_6ee21cddb671_11 e c :=
  supported_iff check_6ee21cddb671_11 e c
example : tests check_6ee21cddb671_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第二十六条（节选）　持同一意见的陈述人数量较多的，主持人可以要求陈述人推选代表发言或者提交书面陈述材料。
可选申请及提议
-/
def check_273e78f1c4f8_26 : Rule := ⟨"持同一意见的陈述人数量较多的，主持人", none, none, .request, "要求", "陈述人推选代表发言或者提交书面陈述材料"⟩
theorem rule_273e78f1c4f8_26 (e : Evidence) (c : Claim) :
    review check_273e78f1c4f8_26 e c = .supported ↔ supported check_273e78f1c4f8_26 e c :=
  supported_iff check_273e78f1c4f8_26 e c
example : tests check_273e78f1c4f8_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第十一条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围，
可选决策程序
-/
def check_bc010170df86_11 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_bc010170df86_11 (e : Evidence) (c : Claim) :
    review check_bc010170df86_11 e c = .supported ↔ supported check_bc010170df86_11 e c :=
  supported_iff check_bc010170df86_11 e c
example : tests check_bc010170df86_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第十四条（节选）　常务委员会会议举行前，主任会议、专门委员会、常务委员会工作机构可以组织常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_bc010170df86_14 : Rule := ⟨"常务委员会会议举行前，主任会议、专门委员会、常务委员会工作机构", none, none, .organization, "组织", "常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_bc010170df86_14 (e : Evidence) (c : Claim) :
    review check_bc010170df86_14 e c = .supported ↔ supported check_bc010170df86_14 e c :=
  supported_iff check_bc010170df86_14 e c
example : tests check_bc010170df86_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二十二条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_bc010170df86_22 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_bc010170df86_22 (e : Evidence) (c : Claim) :
    review check_bc010170df86_22 e c = .supported ↔ supported check_bc010170df86_22 e c :=
  supported_iff check_bc010170df86_22 e c
example : tests check_bc010170df86_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第七条（节选）　根据工作需要可以设立副总河长，
可选组织及规划
-/
def check_41ed45dc8920_7 : Rule := ⟨"根据工作需要", some "根据工作需要", none, .organization, "设立", "副总河长"⟩
theorem rule_41ed45dc8920_7 (e : Evidence) (c : Claim) :
    review check_41ed45dc8920_7 e c = .supported ↔ supported check_41ed45dc8920_7 e c :=
  supported_iff check_41ed45dc8920_7 e c
example : tests check_41ed45dc8920_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十五条（节选）　对高层次人才、关键岗位、业务骨干或者紧缺急需人才，可以实行协议工资、项目工资、年薪制等分配方式。
可选办理方式
-/
def check_9eb90714e863_15 : Rule := ⟨"对高层次人才、关键岗位、业务骨干或者紧缺急需人才，", none, none, .method, "实行", "协议工资、项目工资、年薪制等分配方式"⟩
theorem rule_9eb90714e863_15 (e : Evidence) (c : Claim) :
    review check_9eb90714e863_15 e c = .supported ↔ supported check_9eb90714e863_15 e c :=
  supported_iff check_9eb90714e863_15 e c
example : tests check_9eb90714e863_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第十六条（节选）　市总工会、团市委、市妇联等人民团体可以组织起草相关领域的法规草案，
可选组织及规划
-/
def check_93fd6904b1ab_16 : Rule := ⟨"市总工会、团市委、市妇联等人民团体", none, none, .organization, "组织", "起草相关领域的法规草案"⟩
theorem rule_93fd6904b1ab_16 (e : Evidence) (c : Claim) :
    review check_93fd6904b1ab_16 e c = .supported ↔ supported check_93fd6904b1ab_16 e c :=
  supported_iff check_93fd6904b1ab_16 e c
example : tests check_93fd6904b1ab_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第十八条（节选）　专业性较强的法规案，提案人、起草责任单位可以委托有关专家学者、教学科研单位、社会组织起草。
可选委托、授权及邀请
-/
def check_93fd6904b1ab_18 : Rule := ⟨"专业性较强的法规案，提案人、起草责任单位", none, none, .entrust, "委托", "有关专家学者、教学科研单位、社会组织起草"⟩
theorem rule_93fd6904b1ab_18 (e : Evidence) (c : Claim) :
    review check_93fd6904b1ab_18 e c = .supported ↔ supported check_93fd6904b1ab_18 e c :=
  supported_iff check_93fd6904b1ab_18 e c
example : tests check_93fd6904b1ab_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第二十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_93fd6904b1ab_26 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_93fd6904b1ab_26 (e : Evidence) (c : Claim) :
    review check_93fd6904b1ab_26 e c = .supported ↔ supported check_93fd6904b1ab_26 e c :=
  supported_iff check_93fd6904b1ab_26 e c
example : tests check_93fd6904b1ab_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三十五条（节选）　开展第三方评估，可以委托一家或者多家评估机构进行。
可选委托、授权及邀请
-/
def check_93fd6904b1ab_35 : Rule := ⟨"开展第三方评估，", none, none, .entrust, "委托", "一家或者多家评估机构进行"⟩
theorem rule_93fd6904b1ab_35 (e : Evidence) (c : Claim) :
    review check_93fd6904b1ab_35 e c = .supported ↔ supported check_93fd6904b1ab_35 e c :=
  supported_iff check_93fd6904b1ab_35 e c
example : tests check_93fd6904b1ab_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十一条（节选）　常务委员会会议审议法规案，对法规草案内容有重大分歧意见的，经主任会议决定，可以根据需要召开联组会议进行讨论或者辩论。
可选议事与提交程序
-/
def check_93fd6904b1ab_41 : Rule := ⟨"常务委员会会议审议法规案，对法规草案内容有重大分歧意见的，经主任会议决定，", some "经主任会议决定", some "根据需要", .convene, "召开", "联组会议进行讨论或者辩论"⟩
theorem rule_93fd6904b1ab_41 (e : Evidence) (c : Claim) :
    review check_93fd6904b1ab_41 e c = .supported ↔ supported check_93fd6904b1ab_41 e c :=
  supported_iff check_93fd6904b1ab_41 e c
example : tests check_93fd6904b1ab_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十九条（节选）　法规草案表决稿交付常务委员会会议表决前，常务委员会组成人员对法规草案表决稿涉及重大问题的个别条款有较大意见分歧的，主任会议可以决定提请常务委员会会议单独表决该个别条款，
可选决策程序
-/
def check_93fd6904b1ab_49 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，常务委员会组成人员对法规草案表决稿涉及重大问题的个别条款有较大意见分歧的，主任会议", none, none, .decision, "决定", "提请常务委员会会议单独表决该个别条款"⟩
theorem rule_93fd6904b1ab_49 (e : Evidence) (c : Claim) :
    review check_93fd6904b1ab_49 e c = .supported ↔ supported check_93fd6904b1ab_49 e c :=
  supported_iff check_93fd6904b1ab_49 e c
example : tests check_93fd6904b1ab_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第五十条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_93fd6904b1ab_50 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_93fd6904b1ab_50 (e : Evidence) (c : Claim) :
    review check_93fd6904b1ab_50 e c = .supported ↔ supported check_93fd6904b1ab_50 e c :=
  supported_iff check_93fd6904b1ab_50 e c
example : tests check_93fd6904b1ab_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
原文节选
第三条（节选）　市政协、各民主党派和人民团体、市人民政府有关部门、各区（县、市）人民政府，可以依照本办法规定推荐授予荣誉市民称号的人士。
可选申请及提议
-/
def check_86be86dab0b2_3 : Rule := ⟨"市政协、各民主党派和人民团体、市人民政府有关部门、各区（县、市）人民政府，", none, some "依照本办法规定", .request, "推荐", "授予荣誉市民称号的人士"⟩
theorem rule_86be86dab0b2_3 (e : Evidence) (c : Claim) :
    review check_86be86dab0b2_3 e c = .supported ↔ supported check_86be86dab0b2_3 e c :=
  supported_iff check_86be86dab0b2_3 e c
example : tests check_86be86dab0b2_3 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第六条（节选）　行业根据需要可以依法成立行业青年志愿者协会。
可选组织及规划
-/
def check_5c67d4ab7ea2_6 : Rule := ⟨"行业根据需要", none, some "依法", .organization, "成立", "行业青年志愿者协会"⟩
theorem rule_5c67d4ab7ea2_6 (e : Evidence) (c : Claim) :
    review check_5c67d4ab7ea2_6 e c = .supported ↔ supported check_5c67d4ab7ea2_6 e c :=
  supported_iff check_5c67d4ab7ea2_6 e c
example : tests check_5c67d4ab7ea2_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十五条（节选）　青年志愿服务组织、青年志愿者和服务对象之间在志愿服务活动中发生争议的，可以自行协商解决或者由市青年志愿者协会、人民调解组织主持调解，
可选办理方式
-/
def check_5c67d4ab7ea2_35 : Rule := ⟨"青年志愿服务组织、青年志愿者和服务对象之间在志愿服务活动中发生争议的，", none, some "自行", .method, "协商", "解决或者由市青年志愿者协会、人民调解组织主持调解"⟩
theorem rule_5c67d4ab7ea2_35 (e : Evidence) (c : Claim) :
    review check_5c67d4ab7ea2_35 e c = .supported ↔ supported check_5c67d4ab7ea2_35 e c :=
  supported_iff check_5c67d4ab7ea2_35 e c
example : tests check_5c67d4ab7ea2_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
