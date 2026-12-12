import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当定期组织对企业信用促进工作情况进行监督检查和评估。
周期办理
-/
def check_e1917e0f8ae2_32 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织对企业信用促进工作情况进行监督检查和评估"⟩
theorem rule_e1917e0f8ae2_32 (e : Evidence) :
    review check_e1917e0f8ae2_32 e = .complete ↔ fulfilled check_e1917e0f8ae2_32 e :=
  complete_iff check_e1917e0f8ae2_32 e
example : tests check_e1917e0f8ae2_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第十三条（节选）　县（市、区）住房城乡建设主管部门应当会同有关部门组织本行政区域的传统建筑普查，
会同办理
-/
def check_eb7ff3bd2059_13 : Rule := ⟨.joint, "县（市、区）住房城乡建设主管部门", "会同有关部门", "组织本行政区域的传统建筑普查"⟩
theorem rule_eb7ff3bd2059_13 (e : Evidence) :
    review check_eb7ff3bd2059_13 e = .complete ↔ fulfilled check_eb7ff3bd2059_13 e :=
  complete_iff check_eb7ff3bd2059_13 e
example : tests check_eb7ff3bd2059_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当定期对本行政区域内传统村落保护和利用情况开展检查与评估，
周期办理
-/
def check_eb7ff3bd2059_31 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "对本行政区域内传统村落保护和利用情况开展检查与评估"⟩
theorem rule_eb7ff3bd2059_31 (e : Evidence) :
    review check_eb7ff3bd2059_31 e = .complete ↔ fulfilled check_eb7ff3bd2059_31 e :=
  complete_iff check_eb7ff3bd2059_31 e
example : tests check_eb7ff3bd2059_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第三十二条（节选）　市住房城乡建设主管部门应当会同有关部门对传统村落保护和利用状况进行监督检查和跟踪监测，
会同办理
-/
def check_eb7ff3bd2059_32 : Rule := ⟨.joint, "市住房城乡建设主管部门", "会同有关部门", "对传统村落保护和利用状况进行监督检查和跟踪监测"⟩
theorem rule_eb7ff3bd2059_32 (e : Evidence) :
    review check_eb7ff3bd2059_32 e = .complete ↔ fulfilled check_eb7ff3bd2059_32 e :=
  complete_iff check_eb7ff3bd2059_32 e
example : tests check_eb7ff3bd2059_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十七条（节选）　共富工坊经营主体应当定期开展岗位培训，
周期办理
-/
def check_b7a5371a28f7_17 : Rule := ⟨.period, "共富工坊经营主体", "定期", "开展岗位培训"⟩
theorem rule_b7a5371a28f7_17 (e : Evidence) :
    review check_b7a5371a28f7_17 e = .complete ↔ fulfilled check_b7a5371a28f7_17 e :=
  complete_iff check_b7a5371a28f7_17 e
example : tests check_b7a5371a28f7_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第四条（节选）　县（市、区）人民政府、台州湾新区管委会应当向社会公布重点管理区的范围。
社会公开
-/
def check_de02767fde9a_4 : Rule := ⟨.publicNotice, "县（市、区）人民政府、台州湾新区管委会", "向社会", "公布重点管理区的范围"⟩
theorem rule_de02767fde9a_4 (e : Evidence) :
    review check_de02767fde9a_4 e = .complete ↔ fulfilled check_de02767fde9a_4 e :=
  complete_iff check_de02767fde9a_4 e
example : tests check_de02767fde9a_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第二十条（节选）　市交通运输主管部门应当会同市自然资源和规划等相关部门提出城市轨道交通线路安全保护区划定方案，
会同办理
-/
def check_b709531ec42e_20 : Rule := ⟨.joint, "市交通运输主管部门", "会同市自然资源和规划等相关部门", "提出城市轨道交通线路安全保护区划定方案"⟩
theorem rule_b709531ec42e_20 (e : Evidence) :
    review check_b709531ec42e_20 e = .complete ↔ fulfilled check_b709531ec42e_20 e :=
  complete_iff check_b709531ec42e_20 e
example : tests check_b709531ec42e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第四十四条（节选）　发生突发事件，城市轨道交通建设单位或者运营单位应当立即启动应急处置方案，
立即办理
-/
def check_b709531ec42e_44 : Rule := ⟨.time, "发生突发事件，城市轨道交通建设单位或者运营单位", "立即", "启动应急处置方案"⟩
theorem rule_b709531ec42e_44 (e : Evidence) :
    review check_b709531ec42e_44 e = .complete ↔ fulfilled check_b709531ec42e_44 e :=
  complete_iff check_b709531ec42e_44 e
example : tests check_b709531ec42e_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第四十五条（节选）　因突发事件严重危及城市轨道交通运营安全时，城市轨道交通运营单位应当及时启动相应应急预案，
及时办理
-/
def check_b709531ec42e_45 : Rule := ⟨.time, "因突发事件严重危及城市轨道交通运营安全时，城市轨道交通运营单位", "及时", "启动相应应急预案"⟩
theorem rule_b709531ec42e_45 (e : Evidence) :
    review check_b709531ec42e_45 e = .complete ↔ fulfilled check_b709531ec42e_45 e :=
  complete_iff check_b709531ec42e_45 e
example : tests check_b709531ec42e_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第四十条（节选）　市、县（市、区）人民政府应当定期组织对小微企业普惠金融服务促进工作的监督检查，
周期办理
-/
def check_bc11b548a2a2_40 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织对小微企业普惠金融服务促进工作的监督检查"⟩
theorem rule_bc11b548a2a2_40 (e : Evidence) :
    review check_bc11b548a2a2_40 e = .complete ↔ fulfilled check_bc11b548a2a2_40 e :=
  complete_iff check_bc11b548a2a2_40 e
example : tests check_bc11b548a2a2_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第十五条（节选）　出租人在房屋出租前，对出租房屋是否符合建筑、消防安全要求咨询乡（镇）人民政府、街道办事处或者有关部门的，有关单位应当及时予以答复或者上门提供服务。
及时办理
-/
def check_b2492acd9a8e_15 : Rule := ⟨.time, "出租人在房屋出租前，对出租房屋是否符合建筑、消防安全要求咨询乡（镇）人民政府、街道办事处或者有关部门的，有关单位", "及时", "予以答复或者上门提供服务"⟩
theorem rule_b2492acd9a8e_15 (e : Evidence) :
    review check_b2492acd9a8e_15 e = .complete ↔ fulfilled check_b2492acd9a8e_15 e :=
  complete_iff check_b2492acd9a8e_15 e
example : tests check_b2492acd9a8e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第十九条（节选）　对居住出租房屋存在超负荷用电、违规拉线接电等可能引发火灾事故行为的，供电企业应当及时予以制止，
及时办理
-/
def check_b2492acd9a8e_19 : Rule := ⟨.time, "对居住出租房屋存在超负荷用电、违规拉线接电等可能引发火灾事故行为的，供电企业", "及时", "予以制止"⟩
theorem rule_b2492acd9a8e_19 (e : Evidence) :
    review check_b2492acd9a8e_19 e = .complete ↔ fulfilled check_b2492acd9a8e_19 e :=
  complete_iff check_b2492acd9a8e_19 e
example : tests check_b2492acd9a8e_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第二十条（节选）　居住出租房屋为危险房屋，有发生安全事故现实危险的，市、县（市、区）住房城乡建设管理部门应当立即告知出租人、承租人，
立即办理
-/
def check_b2492acd9a8e_20 : Rule := ⟨.time, "居住出租房屋为危险房屋，有发生安全事故现实危险的，市、县（市、区）住房城乡建设管理部门", "立即", "告知出租人、承租人"⟩
theorem rule_b2492acd9a8e_20 (e : Evidence) :
    review check_b2492acd9a8e_20 e = .complete ↔ fulfilled check_b2492acd9a8e_20 e :=
  complete_iff check_b2492acd9a8e_20 e
example : tests check_b2492acd9a8e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十二条（节选）　民政部门应当会同有关部门根据评估结论确定居家养老公共服务的对象、照护等级和服务标准。
会同办理
-/
def check_173307afd12c_22 : Rule := ⟨.joint, "民政部门", "会同有关部门", "根据评估结论确定居家养老公共服务的对象、照护等级和服务标准"⟩
theorem rule_173307afd12c_22 (e : Evidence) :
    review check_173307afd12c_22 e = .complete ↔ fulfilled check_173307afd12c_22 e :=
  complete_iff check_173307afd12c_22 e
example : tests check_173307afd12c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十五条（节选）　民政部门应当会同市场监督管理部门建立居家养老助餐服务质量评价和监督体系。
会同办理
-/
def check_173307afd12c_25 : Rule := ⟨.joint, "民政部门", "会同市场监督管理部门", "建立居家养老助餐服务质量评价和监督体系"⟩
theorem rule_173307afd12c_25 (e : Evidence) :
    review check_173307afd12c_25 e = .complete ↔ fulfilled check_173307afd12c_25 e :=
  complete_iff check_173307afd12c_25 e
example : tests check_173307afd12c_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第十九条（节选）　对通过调查或者其他途径发现的濒临消失的非物质文化资源，县级人民政府文化旅游主管部门应当立即予以记录并收集有关实物，
立即办理
-/
def check_ac19a48ff19b_19 : Rule := ⟨.time, "对通过调查或者其他途径发现的濒临消失的非物质文化资源，县级人民政府文化旅游主管部门", "立即", "予以记录并收集有关实物"⟩
theorem rule_ac19a48ff19b_19 (e : Evidence) :
    review check_ac19a48ff19b_19 e = .complete ↔ fulfilled check_ac19a48ff19b_19 e :=
  complete_iff check_ac19a48ff19b_19 e
example : tests check_ac19a48ff19b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十条（节选）　建立海洋塑料废弃物管理责任人制度，管理责任人应当按照有关规定履行海洋塑料废弃物清理、收集责任。
依指定依据办理
-/
def check_938631de3541_10 : Rule := ⟨.basis, "建立海洋塑料废弃物管理责任人制度，管理责任人", "按照有关规定", "履行海洋塑料废弃物清理、收集责任"⟩
theorem rule_938631de3541_10 (e : Evidence) :
    review check_938631de3541_10 e = .complete ↔ fulfilled check_938631de3541_10 e :=
  complete_iff check_938631de3541_10 e
example : tests check_938631de3541_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第五十条（节选）　物业主管部门应当定期对物业服务人的服务质量进行评估，
周期办理
-/
def check_2a6797460486_50 : Rule := ⟨.period, "物业主管部门", "定期", "对物业服务人的服务质量进行评估"⟩
theorem rule_2a6797460486_50 (e : Evidence) :
    review check_2a6797460486_50 e = .complete ↔ fulfilled check_2a6797460486_50 e :=
  complete_iff check_2a6797460486_50 e
example : tests check_2a6797460486_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第十五条（节选）　电梯管理责任人应当按照国家有关规定设置电梯安全管理机构或者配备专职、兼职安全管理人员。
依指定依据办理
-/
def check_8fe19cdc3d45_15 : Rule := ⟨.basis, "电梯管理责任人", "按照国家有关规定", "设置电梯安全管理机构或者配备专职、兼职安全管理人员"⟩
theorem rule_8fe19cdc3d45_15 (e : Evidence) :
    review check_8fe19cdc3d45_15 e = .complete ↔ fulfilled check_8fe19cdc3d45_15 e :=
  complete_iff check_8fe19cdc3d45_15 e
example : tests check_8fe19cdc3d45_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第十三条（节选）　鼓励企业采取独资、合资、合作等方式依法参与举办职业院校，市、县（市、区）人民政府应当按照有关规定给予相应支持。
依指定依据办理
-/
def check_1893699d781c_13 : Rule := ⟨.basis, "鼓励企业采取独资、合资、合作等方式依法参与举办职业院校，市、县（市、区）人民政府", "按照有关规定", "给予相应支持"⟩
theorem rule_1893699d781c_13 (e : Evidence) :
    review check_1893699d781c_13 e = .complete ↔ fulfilled check_1893699d781c_13 e :=
  complete_iff check_1893699d781c_13 e
example : tests check_1893699d781c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第二十二条（节选）　临海市文物保护管理机构应当及时进行回收。
及时办理
-/
def check_898bf84f1a66_22 : Rule := ⟨.time, "临海市文物保护管理机构", "及时", "进行回收"⟩
theorem rule_898bf84f1a66_22 (e : Evidence) :
    review check_898bf84f1a66_22 e = .complete ↔ fulfilled check_898bf84f1a66_22 e :=
  complete_iff check_898bf84f1a66_22 e
example : tests check_898bf84f1a66_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
