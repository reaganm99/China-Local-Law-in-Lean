import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第五条（节选）　县级以上人民政府专利管理部门负责本行政区域内的专利促进和保护工作。
直接负责事项
-/
def check_7c9c807c1a6a_5 : Rule := ⟨.direct, "县级以上人民政府专利管理部门", "本行政区域内的专利促进和保护工作"⟩
theorem rule_7c9c807c1a6a_5 (x : Record) :
    assess check_7c9c807c1a6a_5 x = .missing ↔
      x.inScope check_7c9c807c1a6a_5.office check_7c9c807c1a6a_5.matter = .yes ∧
      allocation check_7c9c807c1a6a_5 x = .yes ∧ x.performed check_7c9c807c1a6a_5.office check_7c9c807c1a6a_5.matter = .no :=
  missing_iff _ _
example : tests check_7c9c807c1a6a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第四条（节选）　县级以上人民政府绿化委员会负责组织、协调、指导、监督本行政区域的义务植树工作。
直接负责事项
-/
def check_cc9f9c34a959_4 : Rule := ⟨.direct, "县级以上人民政府绿化委员会", "组织、协调、指导、监督本行政区域的义务植树工作"⟩
theorem rule_cc9f9c34a959_4 (x : Record) :
    assess check_cc9f9c34a959_4 x = .missing ↔
      x.inScope check_cc9f9c34a959_4.office check_cc9f9c34a959_4.matter = .yes ∧
      allocation check_cc9f9c34a959_4 x = .yes ∧ x.performed check_cc9f9c34a959_4.office check_cc9f9c34a959_4.matter = .no :=
  missing_iff _ _
example : tests check_cc9f9c34a959_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第十二条（节选）　当地人民政府绿化委员会负责规划和提供植树场地。
直接负责事项
-/
def check_cc9f9c34a959_12 : Rule := ⟨.direct, "当地人民政府绿化委员会", "规划和提供植树场地"⟩
theorem rule_cc9f9c34a959_12 (x : Record) :
    assess check_cc9f9c34a959_12 x = .missing ↔
      x.inScope check_cc9f9c34a959_12.office check_cc9f9c34a959_12.matter = .yes ∧
      allocation check_cc9f9c34a959_12 x = .yes ∧ x.performed check_cc9f9c34a959_12.office check_cc9f9c34a959_12.matter = .no :=
  missing_iff _ _
example : tests check_cc9f9c34a959_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第七条（节选）　县级以上人民政府农业农村主管部门负责乡村振兴促进工作的统筹协调、指导和监督检查；
直接负责事项
-/
def check_5f8b6588fa94_7 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_5f8b6588fa94_7 (x : Record) :
    assess check_5f8b6588fa94_7 x = .missing ↔
      x.inScope check_5f8b6588fa94_7.office check_5f8b6588fa94_7.matter = .yes ∧
      allocation check_5f8b6588fa94_7 x = .yes ∧ x.performed check_5f8b6588fa94_7.office check_5f8b6588fa94_7.matter = .no :=
  missing_iff _ _
example : tests check_5f8b6588fa94_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第九条（节选）　市、县级人民政府负责组织编制实施本地区的乡村振兴规划。
直接负责事项
-/
def check_5f8b6588fa94_9 : Rule := ⟨.direct, "市、县级人民政府", "组织编制实施本地区的乡村振兴规划"⟩
theorem rule_5f8b6588fa94_9 (x : Record) :
    assess check_5f8b6588fa94_9 x = .missing ↔
      x.inScope check_5f8b6588fa94_9.office check_5f8b6588fa94_9.matter = .yes ∧
      allocation check_5f8b6588fa94_9 x = .yes ∧ x.performed check_5f8b6588fa94_9.office check_5f8b6588fa94_9.matter = .no :=
  missing_iff _ _
example : tests check_5f8b6588fa94_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第三条（节选）　县级以上产品质量监督部门负责本行政区域内生产领域产品质量的监督管理。
直接负责事项
-/
def check_b58a1ca4ad30_3 : Rule := ⟨.direct, "县级以上产品质量监督部门", "本行政区域内生产领域产品质量的监督管理"⟩
theorem rule_b58a1ca4ad30_3 (x : Record) :
    assess check_b58a1ca4ad30_3 x = .missing ↔
      x.inScope check_b58a1ca4ad30_3.office check_b58a1ca4ad30_3.matter = .yes ∧
      allocation check_b58a1ca4ad30_3 x = .yes ∧ x.performed check_b58a1ca4ad30_3.office check_b58a1ca4ad30_3.matter = .no :=
  missing_iff _ _
example : tests check_b58a1ca4ad30_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障部门负责本行政区域内人力资源政策落实和人力资源市场的统筹规划、服务保障、综合管理等工作。
直接负责事项
-/
def check_60274f72c4ac_6 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障部门", "本行政区域内人力资源政策落实和人力资源市场的统筹规划、服务保障、综合管理等工作"⟩
theorem rule_60274f72c4ac_6 (x : Record) :
    assess check_60274f72c4ac_6 x = .missing ↔
      x.inScope check_60274f72c4ac_6.office check_60274f72c4ac_6.matter = .yes ∧
      allocation check_60274f72c4ac_6 x = .yes ∧ x.performed check_60274f72c4ac_6.office check_60274f72c4ac_6.matter = .no :=
  missing_iff _ _
example : tests check_60274f72c4ac_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二十七条（节选）　省人大常委会代表工作机构负责对承办单位正在解决或者列入工作计划、规划逐步解决的代表建议、批评和意见跟踪督办。
直接负责事项
-/
def check_399f28a2a29b_27 : Rule := ⟨.direct, "省人大常委会代表工作机构", "对承办单位正在解决或者列入工作计划、规划逐步解决的代表建议、批评和意见跟踪督办"⟩
theorem rule_399f28a2a29b_27 (x : Record) :
    assess check_399f28a2a29b_27 x = .missing ↔
      x.inScope check_399f28a2a29b_27.office check_399f28a2a29b_27.matter = .yes ∧
      allocation check_399f28a2a29b_27 x = .yes ∧ x.performed check_399f28a2a29b_27.office check_399f28a2a29b_27.matter = .no :=
  missing_iff _ _
example : tests check_399f28a2a29b_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十五条（节选）　县级物价管理部门的派出机构负责检查涉农行政事业性收费。
直接负责事项
-/
def check_36cc2c82e290_15 : Rule := ⟨.direct, "县级物价管理部门的派出机构", "检查涉农行政事业性收费"⟩
theorem rule_36cc2c82e290_15 (x : Record) :
    assess check_36cc2c82e290_15 x = .missing ↔
      x.inScope check_36cc2c82e290_15.office check_36cc2c82e290_15.matter = .yes ∧
      allocation check_36cc2c82e290_15 x = .yes ∧ x.performed check_36cc2c82e290_15.office check_36cc2c82e290_15.matter = .no :=
  missing_iff _ _
example : tests check_36cc2c82e290_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第五条（节选）　县级以上地方人民政府劳动行政部门负责集体合同的审查、管理和监督检查。
直接负责事项
-/
def check_7badb2e6bccf_5 : Rule := ⟨.direct, "县级以上地方人民政府劳动行政部门", "集体合同的审查、管理和监督检查"⟩
theorem rule_7badb2e6bccf_5 (x : Record) :
    assess check_7badb2e6bccf_5 x = .missing ↔
      x.inScope check_7badb2e6bccf_5.office check_7badb2e6bccf_5.matter = .yes ∧
      allocation check_7badb2e6bccf_5 x = .yes ∧ x.performed check_7badb2e6bccf_5.office check_7badb2e6bccf_5.matter = .no :=
  missing_iff _ _
example : tests check_7badb2e6bccf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第四条（节选）　县级以上人民政府有关部门按照各自职责，做好电力供应和使用的相关工作。
职责分工事项
-/
def check_257d9f1ff3e6_4 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好电力供应和使用的相关工作"⟩
theorem rule_257d9f1ff3e6_4 (x : Record) :
    assess check_257d9f1ff3e6_4 x = .missing ↔
      x.inScope check_257d9f1ff3e6_4.office check_257d9f1ff3e6_4.matter = .yes ∧
      allocation check_257d9f1ff3e6_4 x = .yes ∧ x.performed check_257d9f1ff3e6_4.office check_257d9f1ff3e6_4.matter = .no :=
  missing_iff _ _
example : tests check_257d9f1ff3e6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第五条（节选）　县级以上人民政府科学技术、发展改革、工业和信息化、财政、税务、国土资源、环境保护、住房和城乡建设等部门应当按照各自职责，做好高新技术产业发展的相关工作。
职责分工事项
-/
def check_5e5278600723_5 : Rule := ⟨.allocated, "县级以上人民政府科学技术、发展改革、工业和信息化、财政、税务、国土资源、环境保护、住房和城乡建设等部门", "做好高新技术产业发展的相关工作"⟩
theorem rule_5e5278600723_5 (x : Record) :
    assess check_5e5278600723_5 x = .missing ↔
      x.inScope check_5e5278600723_5.office check_5e5278600723_5.matter = .yes ∧
      allocation check_5e5278600723_5 x = .yes ∧ x.performed check_5e5278600723_5.office check_5e5278600723_5.matter = .no :=
  missing_iff _ _
example : tests check_5e5278600723_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第五条（节选）　县级以上人民政府财政部门负责税收保障和服务的组织协调工作。
直接负责事项
-/
def check_79443357d75e_5 : Rule := ⟨.direct, "县级以上人民政府财政部门", "税收保障和服务的组织协调工作"⟩
theorem rule_79443357d75e_5 (x : Record) :
    assess check_79443357d75e_5 x = .missing ↔
      x.inScope check_79443357d75e_5.office check_79443357d75e_5.matter = .yes ∧
      allocation check_79443357d75e_5 x = .yes ∧ x.performed check_79443357d75e_5.office check_79443357d75e_5.matter = .no :=
  missing_iff _ _
example : tests check_79443357d75e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第五条（节选）　县级以上公安机关负责本行政区域内技防工作的规划、管理、指导和监督检查。
直接负责事项
-/
def check_c5560bdb8e23_5 : Rule := ⟨.direct, "县级以上公安机关", "本行政区域内技防工作的规划、管理、指导和监督检查"⟩
theorem rule_c5560bdb8e23_5 (x : Record) :
    assess check_c5560bdb8e23_5 x = .missing ↔
      x.inScope check_c5560bdb8e23_5.office check_c5560bdb8e23_5.matter = .yes ∧
      allocation check_c5560bdb8e23_5 x = .yes ∧ x.performed check_c5560bdb8e23_5.office check_c5560bdb8e23_5.matter = .no :=
  missing_iff _ _
example : tests check_c5560bdb8e23_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第六条（节选）　教育主管部门负责组织、指导校园文化活动、文化艺术普及等工作。
直接负责事项
-/
def check_b66457cdcfc8_6 : Rule := ⟨.direct, "教育主管部门", "组织、指导校园文化活动、文化艺术普及等工作"⟩
theorem rule_b66457cdcfc8_6 (x : Record) :
    assess check_b66457cdcfc8_6 x = .missing ↔
      x.inScope check_b66457cdcfc8_6.office check_b66457cdcfc8_6.matter = .yes ∧
      allocation check_b66457cdcfc8_6 x = .yes ∧ x.performed check_b66457cdcfc8_6.office check_b66457cdcfc8_6.matter = .no :=
  missing_iff _ _
example : tests check_b66457cdcfc8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第七条（节选）　公安、住房城乡建设、农业农村、自然资源、市场监管等部门应当按照各自职责，配合交通运输主管部门做好公路管理工作。
职责分工事项
-/
def check_23b4da955db5_7 : Rule := ⟨.allocated, "公安、住房城乡建设、农业农村、自然资源、市场监管等部门", "配合交通运输主管部门做好公路管理工作"⟩
theorem rule_23b4da955db5_7 (x : Record) :
    assess check_23b4da955db5_7 x = .missing ↔
      x.inScope check_23b4da955db5_7.office check_23b4da955db5_7.matter = .yes ∧
      allocation check_23b4da955db5_7 x = .yes ∧ x.performed check_23b4da955db5_7.office check_23b4da955db5_7.matter = .no :=
  missing_iff _ _
example : tests check_23b4da955db5_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第七条（节选）　县级以上人民政府卫生健康部门负责统筹推进医养结合和老年人健康服务工作。
直接负责事项
-/
def check_6c7ad6bbc85f_7 : Rule := ⟨.direct, "县级以上人民政府卫生健康部门", "统筹推进医养结合和老年人健康服务工作"⟩
theorem rule_6c7ad6bbc85f_7 (x : Record) :
    assess check_6c7ad6bbc85f_7 x = .missing ↔
      x.inScope check_6c7ad6bbc85f_7.office check_6c7ad6bbc85f_7.matter = .yes ∧
      allocation check_6c7ad6bbc85f_7 x = .yes ∧ x.performed check_6c7ad6bbc85f_7.office check_6c7ad6bbc85f_7.matter = .no :=
  missing_iff _ _
example : tests check_6c7ad6bbc85f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第五条（节选）　省人民政府交通运输主管部门负责全省内河航运管理工作。
直接负责事项
-/
def check_35f68b6191dd_5 : Rule := ⟨.direct, "省人民政府交通运输主管部门", "全省内河航运管理工作"⟩
theorem rule_35f68b6191dd_5 (x : Record) :
    assess check_35f68b6191dd_5 x = .missing ↔
      x.inScope check_35f68b6191dd_5.office check_35f68b6191dd_5.matter = .yes ∧
      allocation check_35f68b6191dd_5 x = .yes ∧ x.performed check_35f68b6191dd_5.office check_35f68b6191dd_5.matter = .no :=
  missing_iff _ _
example : tests check_35f68b6191dd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十八条（节选）　省人民政府交通运输主管部门负责组织对航道通航条件影响评价审核意见的执行情况进行监督检查。
直接负责事项
-/
def check_35f68b6191dd_18 : Rule := ⟨.direct, "省人民政府交通运输主管部门", "组织对航道通航条件影响评价审核意见的执行情况进行监督检查"⟩
theorem rule_35f68b6191dd_18 (x : Record) :
    assess check_35f68b6191dd_18 x = .missing ↔
      x.inScope check_35f68b6191dd_18.office check_35f68b6191dd_18.matter = .yes ∧
      allocation check_35f68b6191dd_18 x = .yes ∧ x.performed check_35f68b6191dd_18.office check_35f68b6191dd_18.matter = .no :=
  missing_iff _ _
example : tests check_35f68b6191dd_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十二条（节选）　省人民政府交通运输主管部门负责干线航道和相关港口建设项目的质量监督管理；
直接负责事项
-/
def check_35f68b6191dd_22 : Rule := ⟨.direct, "省人民政府交通运输主管部门", "干线航道和相关港口建设项目的质量监督管理"⟩
theorem rule_35f68b6191dd_22 (x : Record) :
    assess check_35f68b6191dd_22 x = .missing ↔
      x.inScope check_35f68b6191dd_22.office check_35f68b6191dd_22.matter = .yes ∧
      allocation check_35f68b6191dd_22 x = .yes ∧ x.performed check_35f68b6191dd_22.office check_35f68b6191dd_22.matter = .no :=
  missing_iff _ _
example : tests check_35f68b6191dd_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第四条（节选）　县级以上人民政府农业机械行政主管部门负责本行政区域内农业机械化促进工作。
直接负责事项
-/
def check_479d8f8e07ee_4 : Rule := ⟨.direct, "县级以上人民政府农业机械行政主管部门", "本行政区域内农业机械化促进工作"⟩
theorem rule_479d8f8e07ee_4 (x : Record) :
    assess check_479d8f8e07ee_4 x = .missing ↔
      x.inScope check_479d8f8e07ee_4.office check_479d8f8e07ee_4.matter = .yes ∧
      allocation check_479d8f8e07ee_4 x = .yes ∧ x.performed check_479d8f8e07ee_4.office check_479d8f8e07ee_4.matter = .no :=
  missing_iff _ _
example : tests check_479d8f8e07ee_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第三十六条（节选）　县级以上交通运输主管部门负责做好本行政区域内农村公路管理和保护工作。
直接负责事项
-/
def check_9104310cc12f_36 : Rule := ⟨.direct, "县级以上交通运输主管部门", "做好本行政区域内农村公路管理和保护工作"⟩
theorem rule_9104310cc12f_36 (x : Record) :
    assess check_9104310cc12f_36 x = .missing ↔
      x.inScope check_9104310cc12f_36.office check_9104310cc12f_36.matter = .yes ∧
      allocation check_9104310cc12f_36 x = .yes ∧ x.performed check_9104310cc12f_36.office check_9104310cc12f_36.matter = .no :=
  missing_iff _ _
example : tests check_9104310cc12f_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农民专业合作社建设和发展的指导、扶持、服务工作。
直接负责事项
-/
def check_7d6005b5c16f_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内农民专业合作社建设和发展的指导、扶持、服务工作"⟩
theorem rule_7d6005b5c16f_5 (x : Record) :
    assess check_7d6005b5c16f_5 x = .missing ↔
      x.inScope check_7d6005b5c16f_5.office check_7d6005b5c16f_5.matter = .yes ∧
      allocation check_7d6005b5c16f_5 x = .yes ∧ x.performed check_7d6005b5c16f_5.office check_7d6005b5c16f_5.matter = .no :=
  missing_iff _ _
example : tests check_7d6005b5c16f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第六条（节选）　县级以上人民政府科技行政部门负责本行政区域内的创新驱动高质量发展工作。
直接负责事项
-/
def check_10eb2a81027e_6 : Rule := ⟨.direct, "县级以上人民政府科技行政部门", "本行政区域内的创新驱动高质量发展工作"⟩
theorem rule_10eb2a81027e_6 (x : Record) :
    assess check_10eb2a81027e_6 x = .missing ↔
      x.inScope check_10eb2a81027e_6.office check_10eb2a81027e_6.matter = .yes ∧
      allocation check_10eb2a81027e_6 x = .yes ∧ x.performed check_10eb2a81027e_6.office check_10eb2a81027e_6.matter = .no :=
  missing_iff _ _
example : tests check_10eb2a81027e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第九条（节选）　省劳动保障行政部门负责指导、协调全省劳动保障监察工作。
直接负责事项
-/
def check_693524add130_9 : Rule := ⟨.direct, "省劳动保障行政部门", "指导、协调全省劳动保障监察工作"⟩
theorem rule_693524add130_9 (x : Record) :
    assess check_693524add130_9 x = .missing ↔
      x.inScope check_693524add130_9.office check_693524add130_9.matter = .yes ∧
      allocation check_693524add130_9 x = .yes ∧ x.performed check_693524add130_9.office check_693524add130_9.matter = .no :=
  missing_iff _ _
example : tests check_693524add130_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第三条（节选）　县级以上人民政府工商行政管理部门负责对不正当竞争行为进行监督检查。
直接负责事项
-/
def check_3f887d66067d_3 : Rule := ⟨.direct, "县级以上人民政府工商行政管理部门", "对不正当竞争行为进行监督检查"⟩
theorem rule_3f887d66067d_3 (x : Record) :
    assess check_3f887d66067d_3 x = .missing ↔
      x.inScope check_3f887d66067d_3.office check_3f887d66067d_3.matter = .yes ∧
      allocation check_3f887d66067d_3 x = .yes ∧ x.performed check_3f887d66067d_3.office check_3f887d66067d_3.matter = .no :=
  missing_iff _ _
example : tests check_3f887d66067d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第四条（节选）　发展改革、财政、人力资源社会保障、自然资源、住房城乡建设、交通运输、农业农村、商务、应急管理、市场监管、税务、消防救援等部门和机构按照各自职责，做好老年助餐服务相关工作。
职责分工事项
-/
def check_29f7a5152ef7_4 : Rule := ⟨.allocated, "发展改革、财政、人力资源社会保障、自然资源、住房城乡建设、交通运输、农业农村、商务、应急管理、市场监管、税务、消防救援等部门和机构", "做好老年助餐服务相关工作"⟩
theorem rule_29f7a5152ef7_4 (x : Record) :
    assess check_29f7a5152ef7_4 x = .missing ↔
      x.inScope check_29f7a5152ef7_4.office check_29f7a5152ef7_4.matter = .yes ∧
      allocation check_29f7a5152ef7_4 x = .yes ∧ x.performed check_29f7a5152ef7_4.office check_29f7a5152ef7_4.matter = .no :=
  missing_iff _ _
example : tests check_29f7a5152ef7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三十一条（节选）　监察机关和审计机关在各自职责范围内对本级发展规划及专项规划、区域规划实施情况依法进行监督。
职责分工事项
-/
def check_d8803f276de1_31 : Rule := ⟨.allocated, "监察机关和审计机关", "对本级发展规划及专项规划、区域规划实施情况依法进行监督"⟩
theorem rule_d8803f276de1_31 (x : Record) :
    assess check_d8803f276de1_31 x = .missing ↔
      x.inScope check_d8803f276de1_31.office check_d8803f276de1_31.matter = .yes ∧
      allocation check_d8803f276de1_31 x = .yes ∧ x.performed check_d8803f276de1_31.office check_d8803f276de1_31.matter = .no :=
  missing_iff _ _
example : tests check_d8803f276de1_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第九条（节选）　司法机关负责管理其内设司法鉴定机构的鉴定工作。
直接负责事项
-/
def check_d3a4547c00b5_9 : Rule := ⟨.direct, "司法机关", "管理其内设司法鉴定机构的鉴定工作"⟩
theorem rule_d3a4547c00b5_9 (x : Record) :
    assess check_d3a4547c00b5_9 x = .missing ↔
      x.inScope check_d3a4547c00b5_9.office check_d3a4547c00b5_9.matter = .yes ∧
      allocation check_d3a4547c00b5_9 x = .yes ∧ x.performed check_d3a4547c00b5_9.office check_d3a4547c00b5_9.matter = .no :=
  missing_iff _ _
example : tests check_d3a4547c00b5_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十条（节选）　司法行政部门负责管理面向社会服务的司法鉴定工作。
直接负责事项
-/
def check_d3a4547c00b5_10 : Rule := ⟨.direct, "司法行政部门", "管理面向社会服务的司法鉴定工作"⟩
theorem rule_d3a4547c00b5_10 (x : Record) :
    assess check_d3a4547c00b5_10 x = .missing ↔
      x.inScope check_d3a4547c00b5_10.office check_d3a4547c00b5_10.matter = .yes ∧
      allocation check_d3a4547c00b5_10 x = .yes ∧ x.performed check_d3a4547c00b5_10.office check_d3a4547c00b5_10.matter = .no :=
  missing_iff _ _
example : tests check_d3a4547c00b5_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第七条（节选）　省人民政府负责统筹、规划、协调全省无废城市建设工作。
直接负责事项
-/
def check_044d9136fc0b_7 : Rule := ⟨.direct, "省人民政府", "统筹、规划、协调全省无废城市建设工作"⟩
theorem rule_044d9136fc0b_7 (x : Record) :
    assess check_044d9136fc0b_7 x = .missing ↔
      x.inScope check_044d9136fc0b_7.office check_044d9136fc0b_7.matter = .yes ∧
      allocation check_044d9136fc0b_7 x = .yes ∧ x.performed check_044d9136fc0b_7.office check_044d9136fc0b_7.matter = .no :=
  missing_iff _ _
example : tests check_044d9136fc0b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第四十一条（节选）　县级以上人民政府环境卫生主管部门负责组织开展厨余垃圾资源化、无害化处理工作。
直接负责事项
-/
def check_044d9136fc0b_41 : Rule := ⟨.direct, "县级以上人民政府环境卫生主管部门", "组织开展厨余垃圾资源化、无害化处理工作"⟩
theorem rule_044d9136fc0b_41 (x : Record) :
    assess check_044d9136fc0b_41 x = .missing ↔
      x.inScope check_044d9136fc0b_41.office check_044d9136fc0b_41.matter = .yes ∧
      allocation check_044d9136fc0b_41 x = .yes ∧ x.performed check_044d9136fc0b_41.office check_044d9136fc0b_41.matter = .no :=
  missing_iff _ _
example : tests check_044d9136fc0b_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第二条（节选）　省辖市国家安全机关负责本行政区域内国家安全技术保卫工作。
直接负责事项
-/
def check_5dacc0773899_2 : Rule := ⟨.direct, "省辖市国家安全机关", "本行政区域内国家安全技术保卫工作"⟩
theorem rule_5dacc0773899_2 (x : Record) :
    assess check_5dacc0773899_2 x = .missing ↔
      x.inScope check_5dacc0773899_2.office check_5dacc0773899_2.matter = .yes ∧
      allocation check_5dacc0773899_2 x = .yes ∧ x.performed check_5dacc0773899_2.office check_5dacc0773899_2.matter = .no :=
  missing_iff _ _
example : tests check_5dacc0773899_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第十四条（节选）　省人民代表大会常务委员会法制工作委员会负责向省人民代表大会各专门委员会、省人民代表大会常务委员会各工作机构和办事机构、省直有关单位、各设区的市人民代表大会常务委员会及社会各界广泛征集立法建议项目。
直接负责事项
-/
def check_8f72b9c1c125_14 : Rule := ⟨.direct, "省人民代表大会常务委员会法制工作委员会", "向省人民代表大会各专门委员会、省人民代表大会常务委员会各工作机构和办事机构、省直有关单位、各设区的市人民代表大会常务委员会及社会各界广泛征集立法建议项目"⟩
theorem rule_8f72b9c1c125_14 (x : Record) :
    assess check_8f72b9c1c125_14 x = .missing ↔
      x.inScope check_8f72b9c1c125_14.office check_8f72b9c1c125_14.matter = .yes ∧
      allocation check_8f72b9c1c125_14 x = .yes ∧ x.performed check_8f72b9c1c125_14.office check_8f72b9c1c125_14.matter = .no :=
  missing_iff _ _
example : tests check_8f72b9c1c125_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第十七条（节选）　有关工作机构在各自职责范围内督促立法规划、立法计划的落实。
职责分工事项
-/
def check_8f72b9c1c125_17 : Rule := ⟨.allocated, "有关工作机构", "督促立法规划、立法计划的落实"⟩
theorem rule_8f72b9c1c125_17 (x : Record) :
    assess check_8f72b9c1c125_17 x = .missing ↔
      x.inScope check_8f72b9c1c125_17.office check_8f72b9c1c125_17.matter = .yes ∧
      allocation check_8f72b9c1c125_17 x = .yes ∧ x.performed check_8f72b9c1c125_17.office check_8f72b9c1c125_17.matter = .no :=
  missing_iff _ _
example : tests check_8f72b9c1c125_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门、生态环境主管部门按照各自职责负责本省行政区域内城镇排水与污水处理的监督管理工作。
职责分工事项
-/
def check_3cca5c803ff5_5 : Rule := ⟨.allocated, "省人民政府住房城乡建设主管部门、生态环境主管部门", "负责本省行政区域内城镇排水与污水处理的监督管理工作"⟩
theorem rule_3cca5c803ff5_5 (x : Record) :
    assess check_3cca5c803ff5_5 x = .missing ↔
      x.inScope check_3cca5c803ff5_5.office check_3cca5c803ff5_5.matter = .yes ∧
      allocation check_3cca5c803ff5_5 x = .yes ∧ x.performed check_3cca5c803ff5_5.office check_3cca5c803ff5_5.matter = .no :=
  missing_iff _ _
example : tests check_3cca5c803ff5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第六条（节选）　发展改革主管部门负责煤炭消费总量控制、能源结构调整、产业结构调整和优化布局及相关监督管理工作；
直接负责事项
-/
def check_770015c23e98_6 : Rule := ⟨.direct, "发展改革主管部门", "煤炭消费总量控制、能源结构调整、产业结构调整和优化布局及相关监督管理工作"⟩
theorem rule_770015c23e98_6 (x : Record) :
    assess check_770015c23e98_6 x = .missing ↔
      x.inScope check_770015c23e98_6.office check_770015c23e98_6.matter = .yes ∧
      allocation check_770015c23e98_6 x = .yes ∧ x.performed check_770015c23e98_6.office check_770015c23e98_6.matter = .no :=
  missing_iff _ _
example : tests check_770015c23e98_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第四条（节选）　税务机关负责失业保险费的征收工作。
直接负责事项
-/
def check_7cb307de9bd4_4 : Rule := ⟨.direct, "税务机关", "失业保险费的征收工作"⟩
theorem rule_7cb307de9bd4_4 (x : Record) :
    assess check_7cb307de9bd4_4 x = .missing ↔
      x.inScope check_7cb307de9bd4_4.office check_7cb307de9bd4_4.matter = .yes ∧
      allocation check_7cb307de9bd4_4 x = .yes ∧ x.performed check_7cb307de9bd4_4.office check_7cb307de9bd4_4.matter = .no :=
  missing_iff _ _
example : tests check_7cb307de9bd4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第九条（节选）　省、设区的市人民代表大会常务委员会选举工作机构负责办理选举事宜。
直接负责事项
-/
def check_e172c3ca7463_9 : Rule := ⟨.direct, "省、设区的市人民代表大会常务委员会选举工作机构", "办理选举事宜"⟩
theorem rule_e172c3ca7463_9 (x : Record) :
    assess check_e172c3ca7463_9 x = .missing ↔
      x.inScope check_e172c3ca7463_9.office check_e172c3ca7463_9.matter = .yes ∧
      allocation check_e172c3ca7463_9 x = .yes ∧ x.performed check_e172c3ca7463_9.office check_e172c3ca7463_9.matter = .no :=
  missing_iff _ _
example : tests check_e172c3ca7463_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农村宅基地管理和监督等相关工作。
直接负责事项
-/
def check_c587b7d92cc5_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内农村宅基地管理和监督等相关工作"⟩
theorem rule_c587b7d92cc5_5 (x : Record) :
    assess check_c587b7d92cc5_5 x = .missing ↔
      x.inScope check_c587b7d92cc5_5.office check_c587b7d92cc5_5.matter = .yes ∧
      allocation check_c587b7d92cc5_5 x = .yes ∧ x.performed check_c587b7d92cc5_5.office check_c587b7d92cc5_5.matter = .no :=
  missing_iff _ _
example : tests check_c587b7d92cc5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第五十八条（节选）　县级以上人民政府发展改革、公安、民政、财政、人力资源社会保障、生态环境、住房城乡建设、交通运输、水利等有关部门应当按照各自职责，落实共同责任。
职责分工事项
-/
def check_c587b7d92cc5_58 : Rule := ⟨.allocated, "县级以上人民政府发展改革、公安、民政、财政、人力资源社会保障、生态环境、住房城乡建设、交通运输、水利等有关部门", "落实共同责任"⟩
theorem rule_c587b7d92cc5_58 (x : Record) :
    assess check_c587b7d92cc5_58 x = .missing ↔
      x.inScope check_c587b7d92cc5_58.office check_c587b7d92cc5_58.matter = .yes ∧
      allocation check_c587b7d92cc5_58 x = .yes ∧ x.performed check_c587b7d92cc5_58.office check_c587b7d92cc5_58.matter = .no :=
  missing_iff _ _
example : tests check_c587b7d92cc5_58 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第四条（节选）　县级以上人民政府城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_dfa23be1148e_4 : Rule := ⟨.direct, "县级以上人民政府城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_dfa23be1148e_4 (x : Record) :
    assess check_dfa23be1148e_4 x = .missing ↔
      x.inScope check_dfa23be1148e_4.office check_dfa23be1148e_4.matter = .yes ∧
      allocation check_dfa23be1148e_4 x = .yes ∧ x.performed check_dfa23be1148e_4.office check_dfa23be1148e_4.matter = .no :=
  missing_iff _ _
example : tests check_dfa23be1148e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第三条（节选）　政府有关部门应当在各自职责范围内做好妇女发展规划的实施以及监测、评估和分性别监测统计工作。
职责分工事项
-/
def check_cdbfca7e26ee_3 : Rule := ⟨.allocated, "政府有关部门", "做好妇女发展规划的实施以及监测、评估和分性别监测统计工作"⟩
theorem rule_cdbfca7e26ee_3 (x : Record) :
    assess check_cdbfca7e26ee_3 x = .missing ↔
      x.inScope check_cdbfca7e26ee_3.office check_cdbfca7e26ee_3.matter = .yes ∧
      allocation check_cdbfca7e26ee_3 x = .yes ∧ x.performed check_cdbfca7e26ee_3.office check_cdbfca7e26ee_3.matter = .no :=
  missing_iff _ _
example : tests check_cdbfca7e26ee_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第四条（节选）　省建设行政主管部门负责各类房屋建筑及其附属设施的建造和与其配套的线路、管道、设备的安装项目和市政工程项目的招标投标活动的监督执法。
直接负责事项
-/
def check_25a91bd07b24_4 : Rule := ⟨.direct, "省建设行政主管部门", "各类房屋建筑及其附属设施的建造和与其配套的线路、管道、设备的安装项目和市政工程项目的招标投标活动的监督执法"⟩
theorem rule_25a91bd07b24_4 (x : Record) :
    assess check_25a91bd07b24_4 x = .missing ↔
      x.inScope check_25a91bd07b24_4.office check_25a91bd07b24_4.matter = .yes ∧
      allocation check_25a91bd07b24_4 x = .yes ∧ x.performed check_25a91bd07b24_4.office check_25a91bd07b24_4.matter = .no :=
  missing_iff _ _
example : tests check_25a91bd07b24_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第五条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_25ba3f7da0ea_5 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_25ba3f7da0ea_5 (x : Record) :
    assess check_25ba3f7da0ea_5 x = .missing ↔
      x.inScope check_25ba3f7da0ea_5.office check_25ba3f7da0ea_5.matter = .yes ∧
      allocation check_25ba3f7da0ea_5 x = .yes ∧ x.performed check_25ba3f7da0ea_5.office check_25ba3f7da0ea_5.matter = .no :=
  missing_iff _ _
example : tests check_25ba3f7da0ea_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十二条（节选）　县级以上人民政府负责组织编制本行政区域内文物保护单位的保护规划。
直接负责事项
-/
def check_25ba3f7da0ea_12 : Rule := ⟨.direct, "县级以上人民政府", "组织编制本行政区域内文物保护单位的保护规划"⟩
theorem rule_25ba3f7da0ea_12 (x : Record) :
    assess check_25ba3f7da0ea_12 x = .missing ↔
      x.inScope check_25ba3f7da0ea_12.office check_25ba3f7da0ea_12.matter = .yes ∧
      allocation check_25ba3f7da0ea_12 x = .yes ∧ x.performed check_25ba3f7da0ea_12.office check_25ba3f7da0ea_12.matter = .no :=
  missing_iff _ _
example : tests check_25ba3f7da0ea_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第二十一条（节选）　人民法院、人民检察院和公安机关应当按照各自职责，依法及时查处盗掘古文化遗址、古墓葬等违法犯罪行为。
职责分工事项
-/
def check_25ba3f7da0ea_21 : Rule := ⟨.allocated, "人民法院、人民检察院和公安机关", "依法及时查处盗掘古文化遗址、古墓葬等违法犯罪行为"⟩
theorem rule_25ba3f7da0ea_21 (x : Record) :
    assess check_25ba3f7da0ea_21 x = .missing ↔
      x.inScope check_25ba3f7da0ea_21.office check_25ba3f7da0ea_21.matter = .yes ∧
      allocation check_25ba3f7da0ea_21 x = .yes ∧ x.performed check_25ba3f7da0ea_21.office check_25ba3f7da0ea_21.matter = .no :=
  missing_iff _ _
example : tests check_25ba3f7da0ea_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二条（节选）　省人民政府林业主管部门负责全省林业工作。
直接负责事项
-/
def check_e22dfacb51db_2 : Rule := ⟨.direct, "省人民政府林业主管部门", "全省林业工作"⟩
theorem rule_e22dfacb51db_2 (x : Record) :
    assess check_e22dfacb51db_2 x = .missing ↔
      x.inScope check_e22dfacb51db_2.office check_e22dfacb51db_2.matter = .yes ∧
      allocation check_e22dfacb51db_2 x = .yes ∧ x.performed check_e22dfacb51db_2.office check_e22dfacb51db_2.matter = .no :=
  missing_iff _ _
example : tests check_e22dfacb51db_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第二十九条（节选）　公共就业服务机构负责就业登记和失业登记工作。
直接负责事项
-/
def check_c4e74e50d9c5_29 : Rule := ⟨.direct, "公共就业服务机构", "就业登记和失业登记工作"⟩
theorem rule_c4e74e50d9c5_29 (x : Record) :
    assess check_c4e74e50d9c5_29 x = .missing ↔
      x.inScope check_c4e74e50d9c5_29.office check_c4e74e50d9c5_29.matter = .yes ∧
      allocation check_c4e74e50d9c5_29 x = .yes ∧ x.performed check_c4e74e50d9c5_29.office check_c4e74e50d9c5_29.matter = .no :=
  missing_iff _ _
example : tests check_c4e74e50d9c5_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十九条（节选）　基层工会委员会负责职工代表大会或者职工大会的日常工作。
直接负责事项
-/
def check_7ed7c9915be5_19 : Rule := ⟨.direct, "基层工会委员会", "职工代表大会或者职工大会的日常工作"⟩
theorem rule_7ed7c9915be5_19 (x : Record) :
    assess check_7ed7c9915be5_19 x = .missing ↔
      x.inScope check_7ed7c9915be5_19.office check_7ed7c9915be5_19.matter = .yes ∧
      allocation check_7ed7c9915be5_19 x = .yes ∧ x.performed check_7ed7c9915be5_19.office check_7ed7c9915be5_19.matter = .no :=
  missing_iff _ _
example : tests check_7ed7c9915be5_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第四条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内建筑市场的统一监督管理。
直接负责事项
-/
def check_7e283fb819b8_4 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内建筑市场的统一监督管理"⟩
theorem rule_7e283fb819b8_4 (x : Record) :
    assess check_7e283fb819b8_4 x = .missing ↔
      x.inScope check_7e283fb819b8_4.office check_7e283fb819b8_4.matter = .yes ∧
      allocation check_7e283fb819b8_4 x = .yes ∧ x.performed check_7e283fb819b8_4.office check_7e283fb819b8_4.matter = .no :=
  missing_iff _ _
example : tests check_7e283fb819b8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第五条（节选）　设区的市、县（市、区）人民政府发展改革部门负责本行政区域内开发区的综合协调等工作。
直接负责事项
-/
def check_1674a4dea68b_5 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府发展改革部门", "本行政区域内开发区的综合协调等工作"⟩
theorem rule_1674a4dea68b_5 (x : Record) :
    assess check_1674a4dea68b_5 x = .missing ↔
      x.inScope check_1674a4dea68b_5.office check_1674a4dea68b_5.matter = .yes ∧
      allocation check_1674a4dea68b_5 x = .yes ∧ x.performed check_1674a4dea68b_5.office check_1674a4dea68b_5.matter = .no :=
  missing_iff _ _
example : tests check_1674a4dea68b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第五条（节选）　县级以上人民政府民政部门负责本行政区域内志愿者注册、志愿服务组织登记、查处相关违法行为等志愿服务行政管理工作。
直接负责事项
-/
def check_e57ef731a3a7_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "本行政区域内志愿者注册、志愿服务组织登记、查处相关违法行为等志愿服务行政管理工作"⟩
theorem rule_e57ef731a3a7_5 (x : Record) :
    assess check_e57ef731a3a7_5 x = .missing ↔
      x.inScope check_e57ef731a3a7_5.office check_e57ef731a3a7_5.matter = .yes ∧
      allocation check_e57ef731a3a7_5 x = .yes ∧ x.performed check_e57ef731a3a7_5.office check_e57ef731a3a7_5.matter = .no :=
  missing_iff _ _
example : tests check_e57ef731a3a7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第四条（节选）　各级人民政府负责本行政区域内的扶贫开发工作。
直接负责事项
-/
def check_67d22869f36d_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的扶贫开发工作"⟩
theorem rule_67d22869f36d_4 (x : Record) :
    assess check_67d22869f36d_4 x = .missing ↔
      x.inScope check_67d22869f36d_4.office check_67d22869f36d_4.matter = .yes ∧
      allocation check_67d22869f36d_4 x = .yes ∧ x.performed check_67d22869f36d_4.office check_67d22869f36d_4.matter = .no :=
  missing_iff _ _
example : tests check_67d22869f36d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第十四条（节选）　省人民政府负责扶贫开发的政策制定、目标确定、资金投入、组织动员、监督考核以及精准扶贫大数据管理平台的建设等工作；
直接负责事项
-/
def check_67d22869f36d_14 : Rule := ⟨.direct, "省人民政府", "扶贫开发的政策制定、目标确定、资金投入、组织动员、监督考核以及精准扶贫大数据管理平台的建设等工作"⟩
theorem rule_67d22869f36d_14 (x : Record) :
    assess check_67d22869f36d_14 x = .missing ↔
      x.inScope check_67d22869f36d_14.office check_67d22869f36d_14.matter = .yes ∧
      allocation check_67d22869f36d_14 x = .yes ∧ x.performed check_67d22869f36d_14.office check_67d22869f36d_14.matter = .no :=
  missing_iff _ _
example : tests check_67d22869f36d_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第十五条（节选）　省辖市、县（市）技术市场管理部门负责本行政区域的技术合同认定登记。
直接负责事项
-/
def check_d08c58887238_15 : Rule := ⟨.direct, "省辖市、县（市）技术市场管理部门", "本行政区域的技术合同认定登记"⟩
theorem rule_d08c58887238_15 (x : Record) :
    assess check_d08c58887238_15 x = .missing ↔
      x.inScope check_d08c58887238_15.office check_d08c58887238_15.matter = .yes ∧
      allocation check_d08c58887238_15 x = .yes ∧ x.performed check_d08c58887238_15.office check_d08c58887238_15.matter = .no :=
  missing_iff _ _
example : tests check_d08c58887238_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第三条（节选）　发展改革、财政、住房和城乡建设、国土资源、环保、交通运输、教育、农业、水利等有关部门应当在各自职责范围内，协助、配合审计机关做好政府投资建设项目的审计监督工作。
职责分工事项
-/
def check_53c7c4463d2e_3 : Rule := ⟨.allocated, "发展改革、财政、住房和城乡建设、国土资源、环保、交通运输、教育、农业、水利等有关部门", "协助、配合审计机关做好政府投资建设项目的审计监督工作"⟩
theorem rule_53c7c4463d2e_3 (x : Record) :
    assess check_53c7c4463d2e_3 x = .missing ↔
      x.inScope check_53c7c4463d2e_3.office check_53c7c4463d2e_3.matter = .yes ∧
      allocation check_53c7c4463d2e_3 x = .yes ∧ x.performed check_53c7c4463d2e_3.office check_53c7c4463d2e_3.matter = .no :=
  missing_iff _ _
example : tests check_53c7c4463d2e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第七条（节选）　县级以上价格主管、审计、监察等有关部门按照各自职责，负责政府非税收入管理的相关工作。
职责分工事项
-/
def check_f9862573d194_7 : Rule := ⟨.allocated, "县级以上价格主管、审计、监察等有关部门", "负责政府非税收入管理的相关工作"⟩
theorem rule_f9862573d194_7 (x : Record) :
    assess check_f9862573d194_7 x = .missing ↔
      x.inScope check_f9862573d194_7.office check_f9862573d194_7.matter = .yes ∧
      allocation check_f9862573d194_7 x = .yes ∧ x.performed check_f9862573d194_7.office check_f9862573d194_7.matter = .no :=
  missing_iff _ _
example : tests check_f9862573d194_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第七条（节选）　新乡市人民政府及其文物行政管理部门负责组织实施潞简王墓保护规划。
直接负责事项
-/
def check_380f58847a3a_7 : Rule := ⟨.direct, "新乡市人民政府及其文物行政管理部门", "组织实施潞简王墓保护规划"⟩
theorem rule_380f58847a3a_7 (x : Record) :
    assess check_380f58847a3a_7 x = .missing ↔
      x.inScope check_380f58847a3a_7.office check_380f58847a3a_7.matter = .yes ∧
      allocation check_380f58847a3a_7 x = .yes ∧ x.performed check_380f58847a3a_7.office check_380f58847a3a_7.matter = .no :=
  missing_iff _ _
example : tests check_380f58847a3a_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第六条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内旅游业的行业指导、综合协调、监督管理和公共服务等工作。
直接负责事项
-/
def check_3a12a0ee0679_6 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内旅游业的行业指导、综合协调、监督管理和公共服务等工作"⟩
theorem rule_3a12a0ee0679_6 (x : Record) :
    assess check_3a12a0ee0679_6 x = .missing ↔
      x.inScope check_3a12a0ee0679_6.office check_3a12a0ee0679_6.matter = .yes ∧
      allocation check_3a12a0ee0679_6 x = .yes ∧ x.performed check_3a12a0ee0679_6.office check_3a12a0ee0679_6.matter = .no :=
  missing_iff _ _
example : tests check_3a12a0ee0679_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第四十七条（节选）　县（市、区）人民政府文化和旅游主管部门负责本行政区域内乡村旅游的业务指导和监督管理。
直接负责事项
-/
def check_3a12a0ee0679_47 : Rule := ⟨.direct, "县（市、区）人民政府文化和旅游主管部门", "本行政区域内乡村旅游的业务指导和监督管理"⟩
theorem rule_3a12a0ee0679_47 (x : Record) :
    assess check_3a12a0ee0679_47 x = .missing ↔
      x.inScope check_3a12a0ee0679_47.office check_3a12a0ee0679_47.matter = .yes ∧
      allocation check_3a12a0ee0679_47 x = .yes ∧ x.performed check_3a12a0ee0679_47.office check_3a12a0ee0679_47.matter = .no :=
  missing_iff _ _
example : tests check_3a12a0ee0679_47 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第三十二条（节选）　网信部门负责统筹协调未成年人网络保护和相关监督管理工作。
直接负责事项
-/
def check_fdb00678f43a_32 : Rule := ⟨.direct, "网信部门", "统筹协调未成年人网络保护和相关监督管理工作"⟩
theorem rule_fdb00678f43a_32 (x : Record) :
    assess check_fdb00678f43a_32 x = .missing ↔
      x.inScope check_fdb00678f43a_32.office check_fdb00678f43a_32.matter = .yes ∧
      allocation check_fdb00678f43a_32 x = .yes ∧ x.performed check_fdb00678f43a_32.office check_fdb00678f43a_32.matter = .no :=
  missing_iff _ _
example : tests check_fdb00678f43a_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第五条（节选）　省民政部门负责全省的殡葬管理工作。
直接负责事项
-/
def check_64bafba1d763_5 : Rule := ⟨.direct, "省民政部门", "全省的殡葬管理工作"⟩
theorem rule_64bafba1d763_5 (x : Record) :
    assess check_64bafba1d763_5 x = .missing ↔
      x.inScope check_64bafba1d763_5.office check_64bafba1d763_5.matter = .yes ∧
      allocation check_64bafba1d763_5 x = .yes ∧ x.performed check_64bafba1d763_5.office check_64bafba1d763_5.matter = .no :=
  missing_iff _ _
example : tests check_64bafba1d763_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第四条（节选）　各级财政、民政等有关部门按照各自的职责配合卫生行政部门做好母婴保健工作。
职责分工事项
-/
def check_e2026acef7d8_4 : Rule := ⟨.allocated, "各级财政、民政等有关部门", "配合卫生行政部门做好母婴保健工作"⟩
theorem rule_e2026acef7d8_4 (x : Record) :
    assess check_e2026acef7d8_4 x = .missing ↔
      x.inScope check_e2026acef7d8_4.office check_e2026acef7d8_4.matter = .yes ∧
      allocation check_e2026acef7d8_4 x = .yes ∧ x.performed check_e2026acef7d8_4.office check_e2026acef7d8_4.matter = .no :=
  missing_iff _ _
example : tests check_e2026acef7d8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第二十六条（节选）　母婴保健医学技术鉴定委员会负责对婚前医学检查、遗传病诊断和产前诊断结果有异议的进行医学技术鉴定。
直接负责事项
-/
def check_e2026acef7d8_26 : Rule := ⟨.direct, "母婴保健医学技术鉴定委员会", "对婚前医学检查、遗传病诊断和产前诊断结果有异议的进行医学技术鉴定"⟩
theorem rule_e2026acef7d8_26 (x : Record) :
    assess check_e2026acef7d8_26 x = .missing ↔
      x.inScope check_e2026acef7d8_26.office check_e2026acef7d8_26.matter = .yes ∧
      allocation check_e2026acef7d8_26 x = .yes ∧ x.performed check_e2026acef7d8_26.office check_e2026acef7d8_26.matter = .no :=
  missing_iff _ _
example : tests check_e2026acef7d8_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三十二条（节选）　县级以上妇幼保健机构负责所辖区域内的母婴保健监测和技术指导。
直接负责事项
-/
def check_e2026acef7d8_32 : Rule := ⟨.direct, "县级以上妇幼保健机构", "所辖区域内的母婴保健监测和技术指导"⟩
theorem rule_e2026acef7d8_32 (x : Record) :
    assess check_e2026acef7d8_32 x = .missing ↔
      x.inScope check_e2026acef7d8_32.office check_e2026acef7d8_32.matter = .yes ∧
      allocation check_e2026acef7d8_32 x = .yes ∧ x.performed check_e2026acef7d8_32.office check_e2026acef7d8_32.matter = .no :=
  missing_iff _ _
example : tests check_e2026acef7d8_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第三条（节选）　政府有关部门按照各自职责，共同做好机场建设与发展的相关工作。
职责分工事项
-/
def check_4f52c375c26f_3 : Rule := ⟨.allocated, "政府有关部门", "共同做好机场建设与发展的相关工作"⟩
theorem rule_4f52c375c26f_3 (x : Record) :
    assess check_4f52c375c26f_3 x = .missing ↔
      x.inScope check_4f52c375c26f_3.office check_4f52c375c26f_3.matter = .yes ∧
      allocation check_4f52c375c26f_3 x = .yes ∧ x.performed check_4f52c375c26f_3.office check_4f52c375c26f_3.matter = .no :=
  missing_iff _ _
example : tests check_4f52c375c26f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第三十二条（节选）　机场管理机构负责协调、管理机场范围内停车、广告、客货运、零售、餐饮、通信和航空地面服务等业务。
直接负责事项
-/
def check_4f52c375c26f_32 : Rule := ⟨.direct, "机场管理机构", "协调、管理机场范围内停车、广告、客货运、零售、餐饮、通信和航空地面服务等业务"⟩
theorem rule_4f52c375c26f_32 (x : Record) :
    assess check_4f52c375c26f_32 x = .missing ↔
      x.inScope check_4f52c375c26f_32.office check_4f52c375c26f_32.matter = .yes ∧
      allocation check_4f52c375c26f_32 x = .yes ∧ x.performed check_4f52c375c26f_32.office check_4f52c375c26f_32.matter = .no :=
  missing_iff _ _
example : tests check_4f52c375c26f_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第三十六条（节选）　机场管理机构负责机场范围内公共秩序和场容环境维护。
直接负责事项
-/
def check_4f52c375c26f_36 : Rule := ⟨.direct, "机场管理机构", "机场范围内公共秩序和场容环境维护"⟩
theorem rule_4f52c375c26f_36 (x : Record) :
    assess check_4f52c375c26f_36 x = .missing ↔
      x.inScope check_4f52c375c26f_36.office check_4f52c375c26f_36.matter = .yes ∧
      allocation check_4f52c375c26f_36 x = .yes ∧ x.performed check_4f52c375c26f_36.office check_4f52c375c26f_36.matter = .no :=
  missing_iff _ _
example : tests check_4f52c375c26f_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第五条（节选）　县级以上气象主管机构负责本行政区域内气象灾害的监测、预报、预警和人工影响天气作业等工作。
直接负责事项
-/
def check_c040931188e8_5 : Rule := ⟨.direct, "县级以上气象主管机构", "本行政区域内气象灾害的监测、预报、预警和人工影响天气作业等工作"⟩
theorem rule_c040931188e8_5 (x : Record) :
    assess check_c040931188e8_5 x = .missing ↔
      x.inScope check_c040931188e8_5.office check_c040931188e8_5.matter = .yes ∧
      allocation check_c040931188e8_5 x = .yes ∧ x.performed check_c040931188e8_5.office check_c040931188e8_5.matter = .no :=
  missing_iff _ _
example : tests check_c040931188e8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第六条（节选）　县级以上人民政府发展改革、财政、自然资源、住房城乡建设、生态环境、交通运输、农业农村、林业等部门按照各自职责负责水利工程管理和保护的相关工作。
职责分工事项
-/
def check_f39e607db339_6 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、自然资源、住房城乡建设、生态环境、交通运输、农业农村、林业等部门", "负责水利工程管理和保护的相关工作"⟩
theorem rule_f39e607db339_6 (x : Record) :
    assess check_f39e607db339_6 x = .missing ↔
      x.inScope check_f39e607db339_6.office check_f39e607db339_6.matter = .yes ∧
      allocation check_f39e607db339_6 x = .yes ∧ x.performed check_f39e607db339_6.office check_f39e607db339_6.matter = .no :=
  missing_iff _ _
example : tests check_f39e607db339_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、水行政、自然资源、卫生健康、住房城乡建设、交通运输、农业农村、文化和旅游等有关部门在各自职责范围内，对有关水污染防治实施监督管理。
职责分工事项
-/
def check_59572cad7cb7_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、水行政、自然资源、卫生健康、住房城乡建设、交通运输、农业农村、文化和旅游等有关部门", "对有关水污染防治实施监督管理"⟩
theorem rule_59572cad7cb7_5 (x : Record) :
    assess check_59572cad7cb7_5 x = .missing ↔
      x.inScope check_59572cad7cb7_5.office check_59572cad7cb7_5.matter = .yes ∧
      allocation check_59572cad7cb7_5 x = .yes ∧ x.performed check_59572cad7cb7_5.office check_59572cad7cb7_5.matter = .no :=
  missing_iff _ _
example : tests check_59572cad7cb7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第四条（节选）　县级以上人民政府其他有关部门依照各自职责，为法律援助工作提供支持和保障。
职责分工事项
-/
def check_72ee10df47e5_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "为法律援助工作提供支持和保障"⟩
theorem rule_72ee10df47e5_4 (x : Record) :
    assess check_72ee10df47e5_4 x = .missing ↔
      x.inScope check_72ee10df47e5_4.office check_72ee10df47e5_4.matter = .yes ∧
      allocation check_72ee10df47e5_4 x = .yes ∧ x.performed check_72ee10df47e5_4.office check_72ee10df47e5_4.matter = .no :=
  missing_iff _ _
example : tests check_72ee10df47e5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四条（节选）　县级以上人民政府其他有关部门在各自的职责范围内依法做好消防工作。
职责分工事项
-/
def check_c61207ddad50_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "依法做好消防工作"⟩
theorem rule_c61207ddad50_4 (x : Record) :
    assess check_c61207ddad50_4 x = .missing ↔
      x.inScope check_c61207ddad50_4.office check_c61207ddad50_4.matter = .yes ∧
      allocation check_c61207ddad50_4 x = .yes ∧ x.performed check_c61207ddad50_4.office check_c61207ddad50_4.matter = .no :=
  missing_iff _ _
example : tests check_c61207ddad50_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第六条（节选）　县级以上人民政府财政部门负责指导、监督有关单位共同做好涉案财物的管理工作。
直接负责事项
-/
def check_7a7a9e3bc31f_6 : Rule := ⟨.direct, "县级以上人民政府财政部门", "指导、监督有关单位共同做好涉案财物的管理工作"⟩
theorem rule_7a7a9e3bc31f_6 (x : Record) :
    assess check_7a7a9e3bc31f_6 x = .missing ↔
      x.inScope check_7a7a9e3bc31f_6.office check_7a7a9e3bc31f_6.matter = .yes ∧
      allocation check_7a7a9e3bc31f_6 x = .yes ∧ x.performed check_7a7a9e3bc31f_6.office check_7a7a9e3bc31f_6.matter = .no :=
  missing_iff _ _
example : tests check_7a7a9e3bc31f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第六条（节选）　县级以上人民政府林业部门负责本行政区域湿地保护的组织、协调、指导和监督工作。
直接负责事项
-/
def check_759913f3cad4_6 : Rule := ⟨.direct, "县级以上人民政府林业部门", "本行政区域湿地保护的组织、协调、指导和监督工作"⟩
theorem rule_759913f3cad4_6 (x : Record) :
    assess check_759913f3cad4_6 x = .missing ↔
      x.inScope check_759913f3cad4_6.office check_759913f3cad4_6.matter = .yes ∧
      allocation check_759913f3cad4_6 x = .yes ∧ x.performed check_759913f3cad4_6.office check_759913f3cad4_6.matter = .no :=
  missing_iff _ _
example : tests check_759913f3cad4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第三条（节选）　省煤炭管理部门负责全省煤炭行业的监督管理。
直接负责事项
-/
def check_8ea8d7d183af_3 : Rule := ⟨.direct, "省煤炭管理部门", "全省煤炭行业的监督管理"⟩
theorem rule_8ea8d7d183af_3 (x : Record) :
    assess check_8ea8d7d183af_3 x = .missing ↔
      x.inScope check_8ea8d7d183af_3.office check_8ea8d7d183af_3.matter = .yes ∧
      allocation check_8ea8d7d183af_3 x = .yes ∧ x.performed check_8ea8d7d183af_3.office check_8ea8d7d183af_3.matter = .no :=
  missing_iff _ _
example : tests check_8ea8d7d183af_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第三十四条（节选）　省煤炭管理部门负责全省煤炭经营活动的监督管理。
直接负责事项
-/
def check_8ea8d7d183af_34 : Rule := ⟨.direct, "省煤炭管理部门", "全省煤炭经营活动的监督管理"⟩
theorem rule_8ea8d7d183af_34 (x : Record) :
    assess check_8ea8d7d183af_34 x = .missing ↔
      x.inScope check_8ea8d7d183af_34.office check_8ea8d7d183af_34.matter = .yes ∧
      allocation check_8ea8d7d183af_34 x = .yes ∧ x.performed check_8ea8d7d183af_34.office check_8ea8d7d183af_34.matter = .no :=
  missing_iff _ _
example : tests check_8ea8d7d183af_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七条（节选）　县级以上人民政府其他有关行政部门按照各自职责，负责物业管理活动相关的监督管理工作。
职责分工事项
-/
def check_f97e84ca3def_7 : Rule := ⟨.allocated, "县级以上人民政府其他有关行政部门", "负责物业管理活动相关的监督管理工作"⟩
theorem rule_f97e84ca3def_7 (x : Record) :
    assess check_f97e84ca3def_7 x = .missing ↔
      x.inScope check_f97e84ca3def_7.office check_f97e84ca3def_7.matter = .yes ∧
      allocation check_f97e84ca3def_7 x = .yes ∧ x.performed check_f97e84ca3def_7.office check_f97e84ca3def_7.matter = .no :=
  missing_iff _ _
example : tests check_f97e84ca3def_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十七条（节选）　城市管理执法部门负责查处违法建筑、毁坏绿地等行为；
直接负责事项
-/
def check_f97e84ca3def_77 : Rule := ⟨.direct, "城市管理执法部门", "查处违法建筑、毁坏绿地等行为"⟩
theorem rule_f97e84ca3def_77 (x : Record) :
    assess check_f97e84ca3def_77 x = .missing ↔
      x.inScope check_f97e84ca3def_77.office check_f97e84ca3def_77.matter = .yes ∧
      allocation check_f97e84ca3def_77 x = .yes ∧ x.performed check_f97e84ca3def_77.office check_f97e84ca3def_77.matter = .no :=
  missing_iff _ _
example : tests check_f97e84ca3def_77 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第四十二条（节选）　省电信管理机构负责组织、指导、监督本行政区域内电信网和互联网网络安全事件预警、监测和处置工作。
直接负责事项
-/
def check_c2668f00ea28_42 : Rule := ⟨.direct, "省电信管理机构", "组织、指导、监督本行政区域内电信网和互联网网络安全事件预警、监测和处置工作"⟩
theorem rule_c2668f00ea28_42 (x : Record) :
    assess check_c2668f00ea28_42 x = .missing ↔
      x.inScope check_c2668f00ea28_42.office check_c2668f00ea28_42.matter = .yes ∧
      allocation check_c2668f00ea28_42 x = .yes ∧ x.performed check_c2668f00ea28_42.office check_c2668f00ea28_42.matter = .no :=
  missing_iff _ _
example : tests check_c2668f00ea28_42 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第四条（节选）　省人民政府盐业行政主管部门负责全省的盐业管理工作。
直接负责事项
-/
def check_8dffd0848354_4 : Rule := ⟨.direct, "省人民政府盐业行政主管部门", "全省的盐业管理工作"⟩
theorem rule_8dffd0848354_4 (x : Record) :
    assess check_8dffd0848354_4 x = .missing ↔
      x.inScope check_8dffd0848354_4.office check_8dffd0848354_4.matter = .yes ∧
      allocation check_8dffd0848354_4 x = .yes ∧ x.performed check_8dffd0848354_4.office check_8dffd0848354_4.matter = .no :=
  missing_iff _ _
example : tests check_8dffd0848354_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十四条（节选）　各级盐业行政主管部门负责本辖区内的盐政执法工作。
直接负责事项
-/
def check_8dffd0848354_14 : Rule := ⟨.direct, "各级盐业行政主管部门", "本辖区内的盐政执法工作"⟩
theorem rule_8dffd0848354_14 (x : Record) :
    assess check_8dffd0848354_14 x = .missing ↔
      x.inScope check_8dffd0848354_14.office check_8dffd0848354_14.matter = .yes ∧
      allocation check_8dffd0848354_14 x = .yes ∧ x.performed check_8dffd0848354_14.office check_8dffd0848354_14.matter = .no :=
  missing_iff _ _
example : tests check_8dffd0848354_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第七条（节选）　政府其他部门应当按照各自职责，共同做好促进多元预防化解矛盾纠纷工作。
职责分工事项
-/
def check_2b4ffb3c0643_7 : Rule := ⟨.allocated, "政府其他部门", "共同做好促进多元预防化解矛盾纠纷工作"⟩
theorem rule_2b4ffb3c0643_7 (x : Record) :
    assess check_2b4ffb3c0643_7 x = .missing ↔
      x.inScope check_2b4ffb3c0643_7.office check_2b4ffb3c0643_7.matter = .yes ∧
      allocation check_2b4ffb3c0643_7 x = .yes ∧ x.performed check_2b4ffb3c0643_7.office check_2b4ffb3c0643_7.matter = .no :=
  missing_iff _ _
example : tests check_2b4ffb3c0643_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第六条（节选）　县级以上人民政府其他部门按照各自职责，做好社会信用建设工作。
职责分工事项
-/
def check_d26d6050f7b1_6 : Rule := ⟨.allocated, "县级以上人民政府其他部门", "做好社会信用建设工作"⟩
theorem rule_d26d6050f7b1_6 (x : Record) :
    assess check_d26d6050f7b1_6 x = .missing ↔
      x.inScope check_d26d6050f7b1_6.office check_d26d6050f7b1_6.matter = .yes ∧
      allocation check_d26d6050f7b1_6 x = .yes ∧ x.performed check_d26d6050f7b1_6.office check_d26d6050f7b1_6.matter = .no :=
  missing_iff _ _
example : tests check_d26d6050f7b1_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第六条（节选）　省、市、县（市、区）及乡（镇）、街道办事处的社会治安综合治理委员会负责贯彻执行有关社会治安综合治理的法律、法规和政策；
直接负责事项
-/
def check_e3c15382db1c_6 : Rule := ⟨.direct, "省、市、县（市、区）及乡（镇）、街道办事处的社会治安综合治理委员会", "贯彻执行有关社会治安综合治理的法律、法规和政策"⟩
theorem rule_e3c15382db1c_6 (x : Record) :
    assess check_e3c15382db1c_6 x = .missing ↔
      x.inScope check_e3c15382db1c_6.office check_e3c15382db1c_6.matter = .yes ∧
      allocation check_e3c15382db1c_6 x = .yes ∧ x.performed check_e3c15382db1c_6.office check_e3c15382db1c_6.matter = .no :=
  missing_iff _ _
example : tests check_e3c15382db1c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第十条（节选）　县级以上人民政府农业农村主管部门负责农用薄膜使用、回收监督管理工作。
直接负责事项
-/
def check_ac3f254e8c13_10 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "农用薄膜使用、回收监督管理工作"⟩
theorem rule_ac3f254e8c13_10 (x : Record) :
    assess check_ac3f254e8c13_10 x = .missing ↔
      x.inScope check_ac3f254e8c13_10.office check_ac3f254e8c13_10.matter = .yes ∧
      allocation check_ac3f254e8c13_10 x = .yes ∧ x.performed check_ac3f254e8c13_10.office check_ac3f254e8c13_10.matter = .no :=
  missing_iff _ _
example : tests check_ac3f254e8c13_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第四条（节选）　县级以上人民政府统计机构负责本行政区域内统计工作的组织实施、管理协调和监督检查。
直接负责事项
-/
def check_13b32714f667_4 : Rule := ⟨.direct, "县级以上人民政府统计机构", "本行政区域内统计工作的组织实施、管理协调和监督检查"⟩
theorem rule_13b32714f667_4 (x : Record) :
    assess check_13b32714f667_4 x = .missing ↔
      x.inScope check_13b32714f667_4.office check_13b32714f667_4.matter = .yes ∧
      allocation check_13b32714f667_4 x = .yes ∧ x.performed check_13b32714f667_4.office check_13b32714f667_4.matter = .no :=
  missing_iff _ _
example : tests check_13b32714f667_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第二十六条（节选）　县级以上人民政府统计机构负责本级统计基本单位名录库的建立、维护和动态管理工作。
直接负责事项
-/
def check_13b32714f667_26 : Rule := ⟨.direct, "县级以上人民政府统计机构", "本级统计基本单位名录库的建立、维护和动态管理工作"⟩
theorem rule_13b32714f667_26 (x : Record) :
    assess check_13b32714f667_26 x = .missing ↔
      x.inScope check_13b32714f667_26.office check_13b32714f667_26.matter = .yes ∧
      allocation check_13b32714f667_26 x = .yes ∧ x.performed check_13b32714f667_26.office check_13b32714f667_26.matter = .no :=
  missing_iff _ _
example : tests check_13b32714f667_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域内绿色建筑工作的指导和监督管理。
直接负责事项
-/
def check_9e22f5844bb1_5 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设主管部门", "本行政区域内绿色建筑工作的指导和监督管理"⟩
theorem rule_9e22f5844bb1_5 (x : Record) :
    assess check_9e22f5844bb1_5 x = .missing ↔
      x.inScope check_9e22f5844bb1_5.office check_9e22f5844bb1_5.matter = .yes ∧
      allocation check_9e22f5844bb1_5 x = .yes ∧ x.performed check_9e22f5844bb1_5.office check_9e22f5844bb1_5.matter = .no :=
  missing_iff _ _
example : tests check_9e22f5844bb1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第十二条（节选）　省人民政府标准化部门和省网信、行政审批政务信息管理等部门应当根据各自职责，组织网络安全标准的宣传、推广和应用。
职责分工事项
-/
def check_01a0511e2fc0_12 : Rule := ⟨.allocated, "省人民政府标准化部门和省网信、行政审批政务信息管理等部门", "组织网络安全标准的宣传、推广和应用"⟩
theorem rule_01a0511e2fc0_12 (x : Record) :
    assess check_01a0511e2fc0_12 x = .missing ↔
      x.inScope check_01a0511e2fc0_12.office check_01a0511e2fc0_12.matter = .yes ∧
      allocation check_01a0511e2fc0_12 x = .yes ∧ x.performed check_01a0511e2fc0_12.office check_01a0511e2fc0_12.matter = .no :=
  missing_iff _ _
example : tests check_01a0511e2fc0_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十三条（节选）　县级以上网信部门负责统筹协调本行政区域内网络安全保障体系建设、网络安全监测预警和应急处置工作；
直接负责事项
-/
def check_01a0511e2fc0_33 : Rule := ⟨.direct, "县级以上网信部门", "统筹协调本行政区域内网络安全保障体系建设、网络安全监测预警和应急处置工作"⟩
theorem rule_01a0511e2fc0_33 (x : Record) :
    assess check_01a0511e2fc0_33 x = .missing ↔
      x.inScope check_01a0511e2fc0_33.office check_01a0511e2fc0_33.matter = .yes ∧
      allocation check_01a0511e2fc0_33 x = .yes ∧ x.performed check_01a0511e2fc0_33.office check_01a0511e2fc0_33.matter = .no :=
  missing_iff _ _
example : tests check_01a0511e2fc0_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十四条（节选）　县级以上人民政府工业和信息化部门负责工业领域网络安全的监督管理工作。
直接负责事项
-/
def check_01a0511e2fc0_34 : Rule := ⟨.direct, "县级以上人民政府工业和信息化部门", "工业领域网络安全的监督管理工作"⟩
theorem rule_01a0511e2fc0_34 (x : Record) :
    assess check_01a0511e2fc0_34 x = .missing ↔
      x.inScope check_01a0511e2fc0_34.office check_01a0511e2fc0_34.matter = .yes ∧
      allocation check_01a0511e2fc0_34 x = .yes ∧ x.performed check_01a0511e2fc0_34.office check_01a0511e2fc0_34.matter = .no :=
  missing_iff _ _
example : tests check_01a0511e2fc0_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十五条（节选）　县级以上人民政府公安部门负责指导、监督、检查网络安全等级保护、关键信息基础设施安全保护和重要信息系统保护工作；
直接负责事项
-/
def check_01a0511e2fc0_35 : Rule := ⟨.direct, "县级以上人民政府公安部门", "指导、监督、检查网络安全等级保护、关键信息基础设施安全保护和重要信息系统保护工作"⟩
theorem rule_01a0511e2fc0_35 (x : Record) :
    assess check_01a0511e2fc0_35 x = .missing ↔
      x.inScope check_01a0511e2fc0_35.office check_01a0511e2fc0_35.matter = .yes ∧
      allocation check_01a0511e2fc0_35 x = .yes ∧ x.performed check_01a0511e2fc0_35.office check_01a0511e2fc0_35.matter = .no :=
  missing_iff _ _
example : tests check_01a0511e2fc0_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十六条（节选）　保密管理部门负责指导监督机关、单位网络保密工作；
直接负责事项
-/
def check_01a0511e2fc0_36 : Rule := ⟨.direct, "保密管理部门", "指导监督机关、单位网络保密工作"⟩
theorem rule_01a0511e2fc0_36 (x : Record) :
    assess check_01a0511e2fc0_36 x = .missing ↔
      x.inScope check_01a0511e2fc0_36.office check_01a0511e2fc0_36.matter = .yes ∧
      allocation check_01a0511e2fc0_36 x = .yes ∧ x.performed check_01a0511e2fc0_36.office check_01a0511e2fc0_36.matter = .no :=
  missing_iff _ _
example : tests check_01a0511e2fc0_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十八条（节选）　省、设区的市国家安全机关负责开展网络反间谍安全防范指导、检查及反间谍技术防范检查检测、处置等相关工作。
直接负责事项
-/
def check_01a0511e2fc0_38 : Rule := ⟨.direct, "省、设区的市国家安全机关", "开展网络反间谍安全防范指导、检查及反间谍技术防范检查检测、处置等相关工作"⟩
theorem rule_01a0511e2fc0_38 (x : Record) :
    assess check_01a0511e2fc0_38 x = .missing ↔
      x.inScope check_01a0511e2fc0_38.office check_01a0511e2fc0_38.matter = .yes ∧
      allocation check_01a0511e2fc0_38 x = .yes ∧ x.performed check_01a0511e2fc0_38.office check_01a0511e2fc0_38.matter = .no :=
  missing_iff _ _
example : tests check_01a0511e2fc0_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第六条（节选）　县级以上人民政府教育行政部门负责本行政区域内职业教育工作的统筹规划、综合协调、宏观管理。
直接负责事项
-/
def check_c0c90a627d25_6 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "本行政区域内职业教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_c0c90a627d25_6 (x : Record) :
    assess check_c0c90a627d25_6 x = .missing ↔
      x.inScope check_c0c90a627d25_6.office check_c0c90a627d25_6.matter = .yes ∧
      allocation check_c0c90a627d25_6 x = .yes ∧ x.performed check_c0c90a627d25_6.office check_c0c90a627d25_6.matter = .no :=
  missing_iff _ _
example : tests check_c0c90a627d25_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第六条（节选）　各级人民政府有关部门依照各自职责，协同卫生行政部门开展职业病防治工作。
职责分工事项
-/
def check_4b98b7353f48_6 : Rule := ⟨.allocated, "各级人民政府有关部门", "协同卫生行政部门开展职业病防治工作"⟩
theorem rule_4b98b7353f48_6 (x : Record) :
    assess check_4b98b7353f48_6 x = .missing ↔
      x.inScope check_4b98b7353f48_6.office check_4b98b7353f48_6.matter = .yes ∧
      allocation check_4b98b7353f48_6 x = .yes ∧ x.performed check_4b98b7353f48_6.office check_4b98b7353f48_6.matter = .no :=
  missing_iff _ _
example : tests check_4b98b7353f48_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二十六条（节选）　省卫生行政部门的职业病诊断鉴定委员会负责全省职业病诊断的技术指导和疑难、无诊断标准的职业病诊断与鉴定工作；
直接负责事项
-/
def check_4b98b7353f48_26 : Rule := ⟨.direct, "省卫生行政部门的职业病诊断鉴定委员会", "全省职业病诊断的技术指导和疑难、无诊断标准的职业病诊断与鉴定工作"⟩
theorem rule_4b98b7353f48_26 (x : Record) :
    assess check_4b98b7353f48_26 x = .missing ↔
      x.inScope check_4b98b7353f48_26.office check_4b98b7353f48_26.matter = .yes ∧
      allocation check_4b98b7353f48_26 x = .yes ∧ x.performed check_4b98b7353f48_26.office check_4b98b7353f48_26.matter = .no :=
  missing_iff _ _
example : tests check_4b98b7353f48_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第六条（节选）　县级以上人民政府公安机关负责辅警管理工作。
直接负责事项
-/
def check_7a31d4aad759_6 : Rule := ⟨.direct, "县级以上人民政府公安机关", "辅警管理工作"⟩
theorem rule_7a31d4aad759_6 (x : Record) :
    assess check_7a31d4aad759_6 x = .missing ↔
      x.inScope check_7a31d4aad759_6.office check_7a31d4aad759_6.matter = .yes ∧
      allocation check_7a31d4aad759_6 x = .yes ∧ x.performed check_7a31d4aad759_6.office check_7a31d4aad759_6.matter = .no :=
  missing_iff _ _
example : tests check_7a31d4aad759_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第三条（节选）　县级以上人民政府有关部门在各自职责范围内，做好计量监督管理工作。
职责分工事项
-/
def check_12406aee531a_3 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好计量监督管理工作"⟩
theorem rule_12406aee531a_3 (x : Record) :
    assess check_12406aee531a_3 x = .missing ↔
      x.inScope check_12406aee531a_3.office check_12406aee531a_3.matter = .yes ∧
      allocation check_12406aee531a_3 x = .yes ∧ x.performed check_12406aee531a_3.office check_12406aee531a_3.matter = .no :=
  missing_iff _ _
example : tests check_12406aee531a_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第五条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内豫剧保护传承发展工作。
直接负责事项
-/
def check_53b46cfad359_5 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内豫剧保护传承发展工作"⟩
theorem rule_53b46cfad359_5 (x : Record) :
    assess check_53b46cfad359_5 x = .missing ↔
      x.inScope check_53b46cfad359_5.office check_53b46cfad359_5.matter = .yes ∧
      allocation check_53b46cfad359_5 x = .yes ∧ x.performed check_53b46cfad359_5.office check_53b46cfad359_5.matter = .no :=
  missing_iff _ _
example : tests check_53b46cfad359_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第五条（节选）　县级以上公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_3964195a0ce9_5 : Rule := ⟨.direct, "县级以上公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_3964195a0ce9_5 (x : Record) :
    assess check_3964195a0ce9_5 x = .missing ↔
      x.inScope check_3964195a0ce9_5.office check_3964195a0ce9_5.matter = .yes ∧
      allocation check_3964195a0ce9_5 x = .yes ∧ x.performed check_3964195a0ce9_5.office check_3964195a0ce9_5.matter = .no :=
  missing_iff _ _
example : tests check_3964195a0ce9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第四条（节选）　省、设区的市邮政管理部门负责本行政区域内邮政业的监督管理。
直接负责事项
-/
def check_4bce119aadf3_4 : Rule := ⟨.direct, "省、设区的市邮政管理部门", "本行政区域内邮政业的监督管理"⟩
theorem rule_4bce119aadf3_4 (x : Record) :
    assess check_4bce119aadf3_4 x = .missing ↔
      x.inScope check_4bce119aadf3_4.office check_4bce119aadf3_4.matter = .yes ∧
      allocation check_4bce119aadf3_4 x = .yes ∧ x.performed check_4bce119aadf3_4.office check_4bce119aadf3_4.matter = .no :=
  missing_iff _ _
example : tests check_4bce119aadf3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第二十六条（节选）　县级以上人民政府地震工作主管部门负责本行政区域内以地震动参数、地震烈度表述的抗震设防要求和地震安全性评价的监督管理工作。
直接负责事项
-/
def check_8ce0bf711ffe_26 : Rule := ⟨.direct, "县级以上人民政府地震工作主管部门", "本行政区域内以地震动参数、地震烈度表述的抗震设防要求和地震安全性评价的监督管理工作"⟩
theorem rule_8ce0bf711ffe_26 (x : Record) :
    assess check_8ce0bf711ffe_26 x = .missing ↔
      x.inScope check_8ce0bf711ffe_26.office check_8ce0bf711ffe_26.matter = .yes ∧
      allocation check_8ce0bf711ffe_26 x = .yes ∧ x.performed check_8ce0bf711ffe_26.office check_8ce0bf711ffe_26.matter = .no :=
  missing_iff _ _
example : tests check_8ce0bf711ffe_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第六条（节选）　县级以上人民政府文物行政部门负责本行政区域内革命文物保护的监督管理工作。
直接负责事项
-/
def check_79fafb9e3bc0_6 : Rule := ⟨.direct, "县级以上人民政府文物行政部门", "本行政区域内革命文物保护的监督管理工作"⟩
theorem rule_79fafb9e3bc0_6 (x : Record) :
    assess check_79fafb9e3bc0_6 x = .missing ↔
      x.inScope check_79fafb9e3bc0_6.office check_79fafb9e3bc0_6.matter = .yes ∧
      allocation check_79fafb9e3bc0_6 x = .yes ∧ x.performed check_79fafb9e3bc0_6.office check_79fafb9e3bc0_6.matter = .no :=
  missing_iff _ _
example : tests check_79fafb9e3bc0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第五十条（节选）　监察机关和审计、财政部门应当根据各自职责，对革命老区振兴发展工作及资金使用情况进行监督。
职责分工事项
-/
def check_55b46a71c163_50 : Rule := ⟨.allocated, "监察机关和审计、财政部门", "对革命老区振兴发展工作及资金使用情况进行监督"⟩
theorem rule_55b46a71c163_50 (x : Record) :
    assess check_55b46a71c163_50 x = .missing ↔
      x.inScope check_55b46a71c163_50.office check_55b46a71c163_50.matter = .yes ∧
      allocation check_55b46a71c163_50 x = .yes ∧ x.performed check_55b46a71c163_50.office check_55b46a71c163_50.matter = .no :=
  missing_iff _ _
example : tests check_55b46a71c163_50 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第八条（节选）　县级以上人民政府食品药品监督管理部门负责小作坊、小经营店和小摊点食品生产经营活动的监督管理工作。
直接负责事项
-/
def check_a3d89c95c867_8 : Rule := ⟨.direct, "县级以上人民政府食品药品监督管理部门", "小作坊、小经营店和小摊点食品生产经营活动的监督管理工作"⟩
theorem rule_a3d89c95c867_8 (x : Record) :
    assess check_a3d89c95c867_8 x = .missing ↔
      x.inScope check_a3d89c95c867_8.office check_a3d89c95c867_8.matter = .yes ∧
      allocation check_a3d89c95c867_8 x = .yes ∧ x.performed check_a3d89c95c867_8.office check_a3d89c95c867_8.matter = .no :=
  missing_iff _ _
example : tests check_a3d89c95c867_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第六条（节选）　县级以上人民政府农业部门负责本行政区域高标准粮田的规划、建设、管理、保护和监督工作。
直接负责事项
-/
def check_5a858afb2679_6 : Rule := ⟨.direct, "县级以上人民政府农业部门", "本行政区域高标准粮田的规划、建设、管理、保护和监督工作"⟩
theorem rule_5a858afb2679_6 (x : Record) :
    assess check_5a858afb2679_6 x = .missing ↔
      x.inScope check_5a858afb2679_6.office check_5a858afb2679_6.matter = .yes ∧
      allocation check_5a858afb2679_6 x = .yes ∧ x.performed check_5a858afb2679_6.office check_5a858afb2679_6.matter = .no :=
  missing_iff _ _
example : tests check_5a858afb2679_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三条（节选）　省高速公路管理机构负责全省高速公路运营管理、联网收费等工作。
直接负责事项
-/
def check_36a9e4726305_3 : Rule := ⟨.direct, "省高速公路管理机构", "全省高速公路运营管理、联网收费等工作"⟩
theorem rule_36a9e4726305_3 (x : Record) :
    assess check_36a9e4726305_3 x = .missing ↔
      x.inScope check_36a9e4726305_3.office check_36a9e4726305_3.matter = .yes ∧
      allocation check_36a9e4726305_3 x = .yes ∧ x.performed check_36a9e4726305_3.office check_36a9e4726305_3.matter = .no :=
  missing_iff _ _
example : tests check_36a9e4726305_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第四条（节选）　公安机关高速公路交通管理部门负责高速公路交通秩序管理、交通事故处理等工作。
直接负责事项
-/
def check_36a9e4726305_4 : Rule := ⟨.direct, "公安机关高速公路交通管理部门", "高速公路交通秩序管理、交通事故处理等工作"⟩
theorem rule_36a9e4726305_4 (x : Record) :
    assess check_36a9e4726305_4 x = .missing ↔
      x.inScope check_36a9e4726305_4.office check_36a9e4726305_4.matter = .yes ∧
      allocation check_36a9e4726305_4 x = .yes ∧ x.performed check_36a9e4726305_4.office check_36a9e4726305_4.matter = .no :=
  missing_iff _ _
example : tests check_36a9e4726305_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三十二条（节选）　省交通运输主管部门负责省高速公路联网收费系统建设、维护及通行费清算、结算等工作。
直接负责事项
-/
def check_36a9e4726305_32 : Rule := ⟨.direct, "省交通运输主管部门", "省高速公路联网收费系统建设、维护及通行费清算、结算等工作"⟩
theorem rule_36a9e4726305_32 (x : Record) :
    assess check_36a9e4726305_32 x = .missing ↔
      x.inScope check_36a9e4726305_32.office check_36a9e4726305_32.matter = .yes ∧
      allocation check_36a9e4726305_32 x = .yes ∧ x.performed check_36a9e4726305_32.office check_36a9e4726305_32.matter = .no :=
  missing_iff _ _
example : tests check_36a9e4726305_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十九条（节选）　各级人民政府负责滞洪区的建设与管理。
直接负责事项
-/
def check_af5bc69ebd3e_29 : Rule := ⟨.direct, "各级人民政府", "滞洪区的建设与管理"⟩
theorem rule_af5bc69ebd3e_29 (x : Record) :
    assess check_af5bc69ebd3e_29 x = .missing ↔
      x.inScope check_af5bc69ebd3e_29.office check_af5bc69ebd3e_29.matter = .yes ∧
      allocation check_af5bc69ebd3e_29 x = .yes ∧ x.performed check_af5bc69ebd3e_29.office check_af5bc69ebd3e_29.matter = .no :=
  missing_iff _ _
example : tests check_af5bc69ebd3e_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第四条（节选）　教育、公安、民政、自然资源和规划、住房城乡建设、城市管理、农业农村、文化广电和旅游、市场监管、行政审批和政务信息管理等部门在各自职责范围内，依法做好居民住宅区消防安全管理工作。
职责分工事项
-/
def check_0c1eaaead68c_4 : Rule := ⟨.allocated, "教育、公安、民政、自然资源和规划、住房城乡建设、城市管理、农业农村、文化广电和旅游、市场监管、行政审批和政务信息管理等部门", "依法做好居民住宅区消防安全管理工作"⟩
theorem rule_0c1eaaead68c_4 (x : Record) :
    assess check_0c1eaaead68c_4 x = .missing ↔
      x.inScope check_0c1eaaead68c_4.office check_0c1eaaead68c_4.matter = .yes ∧
      allocation check_0c1eaaead68c_4 x = .yes ∧ x.performed check_0c1eaaead68c_4.office check_0c1eaaead68c_4.matter = .no :=
  missing_iff _ _
example : tests check_0c1eaaead68c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
