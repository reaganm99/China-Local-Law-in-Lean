import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第三十二条（节选）　市、县(区)人民政府应当加大民营经济组织人才政策的优惠力度。
加强工作力度核对
-/
def check_80aaaaa7d9dc_32 : Rule := ⟨"市、县(区)人民政府", .strengthen, "加大", "民营经济组织人才政策的优惠力度"⟩
theorem rule_80aaaaa7d9dc_32 (e : Evidence) :
    review check_80aaaaa7d9dc_32 e = .met ↔ fulfilled check_80aaaaa7d9dc_32 e :=
  met_iff check_80aaaaa7d9dc_32 e
example : tests check_80aaaaa7d9dc_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第十八条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b5313527971d_18 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b5313527971d_18 (e : Evidence) :
    review check_b5313527971d_18 e = .met ↔ fulfilled check_b5313527971d_18 e :=
  met_iff check_b5313527971d_18 e
example : tests check_b5313527971d_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第二十九条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人听取意见，
派员职责核对
-/
def check_b5313527971d_29 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b5313527971d_29 (e : Evidence) :
    review check_b5313527971d_29 e = .met ↔ fulfilled check_b5313527971d_29 e :=
  met_iff check_b5313527971d_29 e
example : tests check_b5313527971d_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第十条（节选）　施工图审查机构审查供水工程设计方案应当征求城市供水企业的意见。
征求职责核对
-/
def check_80292d0d0b18_10 : Rule := ⟨"施工图审查机构审查供水工程设计方案", .procedure, "征求", "城市供水企业的意见"⟩
theorem rule_80292d0d0b18_10 (e : Evidence) :
    review check_80292d0d0b18_10 e = .met ↔ fulfilled check_80292d0d0b18_10 e :=
  met_iff check_80292d0d0b18_10 e
example : tests check_80292d0d0b18_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第十二条（节选）　城市绿地应当加强养护管理，
加强工作力度核对
-/
def check_f6ee7d367eff_12 : Rule := ⟨"城市绿地", .strengthen, "加强", "养护管理"⟩
theorem rule_f6ee7d367eff_12 (e : Evidence) :
    review check_f6ee7d367eff_12 e = .met ↔ fulfilled check_f6ee7d367eff_12 e :=
  met_iff check_f6ee7d367eff_12 e
example : tests check_f6ee7d367eff_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十八条（节选）　市、县（区）人民政府应当支持养老服务机构和有条件的餐饮服务机构，
支持职责核对
-/
def check_2adb98857260_18 : Rule := ⟨"市、县（区）人民政府", .assistance, "支持", "养老服务机构和有条件的餐饮服务机构"⟩
theorem rule_2adb98857260_18 (e : Evidence) :
    review check_2adb98857260_18 e = .met ↔ fulfilled check_2adb98857260_18 e :=
  met_iff check_2adb98857260_18 e
example : tests check_2adb98857260_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第七条（节选）　报刊、广播、电视、网站等新闻媒体应当配合志愿服务组织义务开展公益性宣传，
配合职责核对
-/
def check_50f6d1ab0b4c_7 : Rule := ⟨"报刊、广播、电视、网站等新闻媒体", .assistance, "配合", "志愿服务组织义务开展公益性宣传"⟩
theorem rule_50f6d1ab0b4c_7 (e : Evidence) :
    review check_50f6d1ab0b4c_7 e = .met ↔ fulfilled check_50f6d1ab0b4c_7 e :=
  met_iff check_50f6d1ab0b4c_7 e
example : tests check_50f6d1ab0b4c_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十条（节选）　学校、幼儿园、托儿所应当加强对未成年人的安全教育，
加强工作力度核对
-/
def check_010531181eae_10 : Rule := ⟨"学校、幼儿园、托儿所", .strengthen, "加强", "对未成年人的安全教育"⟩
theorem rule_010531181eae_10 (e : Evidence) :
    review check_010531181eae_10 e = .met ↔ fulfilled check_010531181eae_10 e :=
  met_iff check_010531181eae_10 e
example : tests check_010531181eae_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十三条（节选）　学校、幼儿园、托儿所和其他教育机构在招聘教师、教辅人员、保幼人员时，应当加强对应聘人员的准入资质审查，
加强工作力度核对
-/
def check_010531181eae_13 : Rule := ⟨"学校、幼儿园、托儿所和其他教育机构在招聘教师、教辅人员、保幼人员时，", .strengthen, "加强", "对应聘人员的准入资质审查"⟩
theorem rule_010531181eae_13 (e : Evidence) :
    review check_010531181eae_13 e = .met ↔ fulfilled check_010531181eae_13 e :=
  met_iff check_010531181eae_13 e
example : tests check_010531181eae_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第二十七条（节选）　市、县（区）人民政府林业主管部门应当督促国有林业企业事业单位编制森林经营方案，
督促职责核对
-/
def check_6de4a3562e15_27 : Rule := ⟨"市、县（区）人民政府林业主管部门", .procedure, "督促", "国有林业企业事业单位编制森林经营方案"⟩
theorem rule_6de4a3562e15_27 (e : Evidence) :
    review check_6de4a3562e15_27 e = .met ↔ fulfilled check_6de4a3562e15_27 e :=
  met_iff check_6de4a3562e15_27 e
example : tests check_6de4a3562e15_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第二十二条（节选）　单位和个人开发利用河道内水资源，兴建永久性拦水、引水、提水及抽取地下水的工程设施，水行政主管部门应当组织科学论证，
组织职责核对
-/
def check_7bc2d5dfc859_22 : Rule := ⟨"单位和个人开发利用河道内水资源，兴建永久性拦水、引水、提水及抽取地下水的工程设施，水行政主管部门", .coordination, "组织", "科学论证"⟩
theorem rule_7bc2d5dfc859_22 (e : Evidence) :
    review check_7bc2d5dfc859_22 e = .met ↔ fulfilled check_7bc2d5dfc859_22 e :=
  met_iff check_7bc2d5dfc859_22 e
example : tests check_7bc2d5dfc859_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第三十二条（节选）　市、县（区）人民政府应当推动红色旅游与文化旅游、乡村旅游、生态旅游等融合发展，
推动职责核对
-/
def check_b828ce1a951d_32 : Rule := ⟨"市、县（区）人民政府", .promotion, "推动", "红色旅游与文化旅游、乡村旅游、生态旅游等融合发展"⟩
theorem rule_b828ce1a951d_32 (e : Evidence) :
    review check_b828ce1a951d_32 e = .met ↔ fulfilled check_b828ce1a951d_32 e :=
  met_iff check_b828ce1a951d_32 e
example : tests check_b828ce1a951d_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第八条（节选）　赡养人的配偶应当协助赡养人履行赡养义务。
协助职责核对
-/
def check_1d737ae02982_8 : Rule := ⟨"赡养人的配偶", .assistance, "协助", "赡养人履行赡养义务"⟩
theorem rule_1d737ae02982_8 (e : Evidence) :
    review check_1d737ae02982_8 e = .met ↔ fulfilled check_1d737ae02982_8 e :=
  met_iff check_1d737ae02982_8 e
example : tests check_1d737ae02982_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第二十三条（节选）　节能主管部门应当组织有关部门对重点用能单位在能源利用状况、节能检验测试、节能专题论证、产品能耗限额、能源计量和能源消费统计等方面进行监督管理。
组织职责核对
-/
def check_8cf206011961_23 : Rule := ⟨"节能主管部门", .coordination, "组织", "有关部门对重点用能单位在能源利用状况、节能检验测试、节能专题论证、产品能耗限额、能源计量和能源消费统计等方面进行监督管理"⟩
theorem rule_8cf206011961_23 (e : Evidence) :
    review check_8cf206011961_23 e = .met ↔ fulfilled check_8cf206011961_23 e :=
  met_iff check_8cf206011961_23 e
example : tests check_8cf206011961_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第五条（节选）　市、县（含区、开发区，下同）人民政府应当加强对非税收入管理工作的领导，
加强工作力度核对
-/
def check_4b58b5f2d0f0_5 : Rule := ⟨"市、县（含区、开发区，下同）人民政府", .strengthen, "加强", "对非税收入管理工作的领导"⟩
theorem rule_4b58b5f2d0f0_5 (e : Evidence) :
    review check_4b58b5f2d0f0_5 e = .met ↔ fulfilled check_4b58b5f2d0f0_5 e :=
  met_iff check_4b58b5f2d0f0_5 e
example : tests check_4b58b5f2d0f0_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
