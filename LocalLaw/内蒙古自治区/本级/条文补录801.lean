import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第五条（节选）　发展改革、科学技术、财政、教育、工业和信息化、公安机关、人力资源和社会保障、商务、国有资产监督管理、金融管理、海关、税务等部门按照各自职责，做好专利促进与保护相关工作。
职责分工事项
-/
def check_732d5ae21aba_5 : Rule := ⟨.allocated, "发展改革、科学技术、财政、教育、工业和信息化、公安机关、人力资源和社会保障、商务、国有资产监督管理、金融管理、海关、税务等部门", "做好专利促进与保护相关工作"⟩
theorem rule_732d5ae21aba_5 (x : Record) :
    assess check_732d5ae21aba_5 x = .missing ↔
      x.inScope check_732d5ae21aba_5.office check_732d5ae21aba_5.matter = .yes ∧
      allocation check_732d5ae21aba_5 x = .yes ∧ x.performed check_732d5ae21aba_5.office check_732d5ae21aba_5.matter = .no :=
  missing_iff _ _
example : tests check_732d5ae21aba_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第四条（节选）　旗县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_ee63266b09b3_4 : Rule := ⟨.direct, "旗县级以上人民政府中医药主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_ee63266b09b3_4 (x : Record) :
    assess check_ee63266b09b3_4 x = .missing ↔
      x.inScope check_ee63266b09b3_4.office check_ee63266b09b3_4.matter = .yes ∧
      allocation check_ee63266b09b3_4 x = .yes ∧ x.performed check_ee63266b09b3_4.office check_ee63266b09b3_4.matter = .no :=
  missing_iff _ _
example : tests check_ee63266b09b3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第六条（节选）　其他有关部门在各自职责范围内负责中小企业促进工作。
职责分工事项
-/
def check_f5d37619ae8b_6 : Rule := ⟨.allocated, "其他有关部门", "负责中小企业促进工作"⟩
theorem rule_f5d37619ae8b_6 (x : Record) :
    assess check_f5d37619ae8b_6 x = .missing ↔
      x.inScope check_f5d37619ae8b_6.office check_f5d37619ae8b_6.matter = .yes ∧
      allocation check_f5d37619ae8b_6 x = .yes ∧ x.performed check_f5d37619ae8b_6.office check_f5d37619ae8b_6.matter = .no :=
  missing_iff _ _
example : tests check_f5d37619ae8b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第四条（节选）　旗县级以上人民政府绿化委员会负责本行政区域内的义务植树工作。
直接负责事项
-/
def check_8070c128766c_4 : Rule := ⟨.direct, "旗县级以上人民政府绿化委员会", "本行政区域内的义务植树工作"⟩
theorem rule_8070c128766c_4 (x : Record) :
    assess check_8070c128766c_4 x = .missing ↔
      x.inScope check_8070c128766c_4.office check_8070c128766c_4.matter = .yes ∧
      allocation check_8070c128766c_4 x = .yes ∧ x.performed check_8070c128766c_4.office check_8070c128766c_4.matter = .no :=
  missing_iff _ _
example : tests check_8070c128766c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第九条（节选）　苏木乡镇人民政府负责组织其所在地的农牧民参加义务植树。
直接负责事项
-/
def check_8070c128766c_9 : Rule := ⟨.direct, "苏木乡镇人民政府", "组织其所在地的农牧民参加义务植树"⟩
theorem rule_8070c128766c_9 (x : Record) :
    assess check_8070c128766c_9 x = .missing ↔
      x.inScope check_8070c128766c_9.office check_8070c128766c_9.matter = .yes ∧
      allocation check_8070c128766c_9 x = .yes ∧ x.performed check_8070c128766c_9.office check_8070c128766c_9.matter = .no :=
  missing_iff _ _
example : tests check_8070c128766c_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第七条（节选）　旗县级以上人民政府文化行政主管部门负责本行政区域内乌兰牧骑的管理工作。
直接负责事项
-/
def check_72351ed1f65a_7 : Rule := ⟨.direct, "旗县级以上人民政府文化行政主管部门", "本行政区域内乌兰牧骑的管理工作"⟩
theorem rule_72351ed1f65a_7 (x : Record) :
    assess check_72351ed1f65a_7 x = .missing ↔
      x.inScope check_72351ed1f65a_7.office check_72351ed1f65a_7.matter = .yes ∧
      allocation check_72351ed1f65a_7 x = .yes ∧ x.performed check_72351ed1f65a_7.office check_72351ed1f65a_7.matter = .no :=
  missing_iff _ _
example : tests check_72351ed1f65a_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第十九条（节选）　旗县级以上人民政府文化行政主管部门负责本地区乌兰牧骑相关史料的征集、整理、保护和研究工作。
直接负责事项
-/
def check_72351ed1f65a_19 : Rule := ⟨.direct, "旗县级以上人民政府文化行政主管部门", "本地区乌兰牧骑相关史料的征集、整理、保护和研究工作"⟩
theorem rule_72351ed1f65a_19 (x : Record) :
    assess check_72351ed1f65a_19 x = .missing ↔
      x.inScope check_72351ed1f65a_19.office check_72351ed1f65a_19.matter = .yes ∧
      allocation check_72351ed1f65a_19 x = .yes ∧ x.performed check_72351ed1f65a_19.office check_72351ed1f65a_19.matter = .no :=
  missing_iff _ _
example : tests check_72351ed1f65a_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第五条（节选）　其他相关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_53686dbd0bf8_5 : Rule := ⟨.allocated, "其他相关部门", "对大气污染防治实施监督管理"⟩
theorem rule_53686dbd0bf8_5 (x : Record) :
    assess check_53686dbd0bf8_5 x = .missing ↔
      x.inScope check_53686dbd0bf8_5.office check_53686dbd0bf8_5.matter = .yes ∧
      allocation check_53686dbd0bf8_5 x = .yes ∧ x.performed check_53686dbd0bf8_5.office check_53686dbd0bf8_5.matter = .no :=
  missing_iff _ _
example : tests check_53686dbd0bf8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第八条（节选）　发展改革、教育、科学技术、工业和信息化、财政、农牧、商务、文化和旅游、卫生健康、国有资产监督管理、林业和草原、金融管理等部门在各自职责范围内做好相关人才工作。
职责分工事项
-/
def check_1ae0a7d47f2d_8 : Rule := ⟨.allocated, "发展改革、教育、科学技术、工业和信息化、财政、农牧、商务、文化和旅游、卫生健康、国有资产监督管理、林业和草原、金融管理等部门", "做好相关人才工作"⟩
theorem rule_1ae0a7d47f2d_8 (x : Record) :
    assess check_1ae0a7d47f2d_8 x = .missing ↔
      x.inScope check_1ae0a7d47f2d_8.office check_1ae0a7d47f2d_8.matter = .yes ∧
      allocation check_1ae0a7d47f2d_8 x = .yes ∧ x.performed check_1ae0a7d47f2d_8.office check_1ae0a7d47f2d_8.matter = .no :=
  missing_iff _ _
example : tests check_1ae0a7d47f2d_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三十三条（节选）　自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院负责对其所属工作部门办理代表建议、批评和意见工作的组织领导、督促检查和协调落实。
直接负责事项
-/
def check_9fc243516b90_33 : Rule := ⟨.direct, "自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院", "对其所属工作部门办理代表建议、批评和意见工作的组织领导、督促检查和协调落实"⟩
theorem rule_9fc243516b90_33 (x : Record) :
    assess check_9fc243516b90_33 x = .missing ↔
      x.inScope check_9fc243516b90_33.office check_9fc243516b90_33.matter = .yes ∧
      allocation check_9fc243516b90_33 x = .yes ∧ x.performed check_9fc243516b90_33.office check_9fc243516b90_33.matter = .no :=
  missing_iff _ _
example : tests check_9fc243516b90_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第六条（节选）　自治区人民代表大会常务委员会人事代表选举工作委员会负责代表视察的组织、协调和服务的具体工作。
直接负责事项
-/
def check_353ec9772371_6 : Rule := ⟨.direct, "自治区人民代表大会常务委员会人事代表选举工作委员会", "代表视察的组织、协调和服务的具体工作"⟩
theorem rule_353ec9772371_6 (x : Record) :
    assess check_353ec9772371_6 x = .missing ↔
      x.inScope check_353ec9772371_6.office check_353ec9772371_6.matter = .yes ∧
      allocation check_353ec9772371_6 x = .yes ∧ x.performed check_353ec9772371_6.office check_353ec9772371_6.matter = .no :=
  missing_iff _ _
example : tests check_353ec9772371_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十一条（节选）　自治区人民代表大会常务委员会负责对代表议案处理工作和实施情况进行监督检查。
直接负责事项
-/
def check_6e1a6b7767d7_31 : Rule := ⟨.direct, "自治区人民代表大会常务委员会", "对代表议案处理工作和实施情况进行监督检查"⟩
theorem rule_6e1a6b7767d7_31 (x : Record) :
    assess check_6e1a6b7767d7_31 x = .missing ↔
      x.inScope check_6e1a6b7767d7_31.office check_6e1a6b7767d7_31.matter = .yes ∧
      allocation check_6e1a6b7767d7_31 x = .yes ∧ x.performed check_6e1a6b7767d7_31.office check_6e1a6b7767d7_31.matter = .no :=
  missing_iff _ _
example : tests check_6e1a6b7767d7_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第七条（节选）　旗县级以上人民政府财政、审计等部门应当按照各自职责，做好企业国有资产的相关监督管理工作。
职责分工事项
-/
def check_f2e590ff8ada_7 : Rule := ⟨.allocated, "旗县级以上人民政府财政、审计等部门", "做好企业国有资产的相关监督管理工作"⟩
theorem rule_f2e590ff8ada_7 (x : Record) :
    assess check_f2e590ff8ada_7 x = .missing ↔
      x.inScope check_f2e590ff8ada_7.office check_f2e590ff8ada_7.matter = .yes ∧
      allocation check_f2e590ff8ada_7 x = .yes ∧ x.performed check_f2e590ff8ada_7.office check_f2e590ff8ada_7.matter = .no :=
  missing_iff _ _
example : tests check_f2e590ff8ada_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第五条（节选）　旗县级以上人民政府人力资源社会保障行政部门负责集体合同的审查、管理和监督检查。
直接负责事项
-/
def check_71cb23cbecdd_5 : Rule := ⟨.direct, "旗县级以上人民政府人力资源社会保障行政部门", "集体合同的审查、管理和监督检查"⟩
theorem rule_71cb23cbecdd_5 (x : Record) :
    assess check_71cb23cbecdd_5 x = .missing ↔
      x.inScope check_71cb23cbecdd_5.office check_71cb23cbecdd_5.matter = .yes ∧
      allocation check_71cb23cbecdd_5 x = .yes ∧ x.performed check_71cb23cbecdd_5.office check_71cb23cbecdd_5.matter = .no :=
  missing_iff _ _
example : tests check_71cb23cbecdd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第五条（节选）　旗县级以上人民政府体育行政部门负责本行政区域内体育市场的监督管理工作。
直接负责事项
-/
def check_89fee36667d9_5 : Rule := ⟨.direct, "旗县级以上人民政府体育行政部门", "本行政区域内体育市场的监督管理工作"⟩
theorem rule_89fee36667d9_5 (x : Record) :
    assess check_89fee36667d9_5 x = .missing ↔
      x.inScope check_89fee36667d9_5.office check_89fee36667d9_5.matter = .yes ∧
      allocation check_89fee36667d9_5 x = .yes ∧ x.performed check_89fee36667d9_5.office check_89fee36667d9_5.matter = .no :=
  missing_iff _ _
example : tests check_89fee36667d9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第十四条（节选）　自治区人民政府体育行政部门负责国际、全国和全区经营性的体育竞赛、表演、展览、展示活动的监督管理。
直接负责事项
-/
def check_89fee36667d9_14 : Rule := ⟨.direct, "自治区人民政府体育行政部门", "国际、全国和全区经营性的体育竞赛、表演、展览、展示活动的监督管理"⟩
theorem rule_89fee36667d9_14 (x : Record) :
    assess check_89fee36667d9_14 x = .missing ↔
      x.inScope check_89fee36667d9_14.office check_89fee36667d9_14.matter = .yes ∧
      allocation check_89fee36667d9_14 x = .yes ∧ x.performed check_89fee36667d9_14.office check_89fee36667d9_14.matter = .no :=
  missing_iff _ _
example : tests check_89fee36667d9_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五十九条（节选）　旗县级以上人民政府民族事务部门负责本行政区域内促进民族团结进步的组织、协调、指导和监督工作。
直接负责事项
-/
def check_097263a8fa0a_59 : Rule := ⟨.direct, "旗县级以上人民政府民族事务部门", "本行政区域内促进民族团结进步的组织、协调、指导和监督工作"⟩
theorem rule_097263a8fa0a_59 (x : Record) :
    assess check_097263a8fa0a_59 x = .missing ↔
      x.inScope check_097263a8fa0a_59.office check_097263a8fa0a_59.matter = .yes ∧
      allocation check_097263a8fa0a_59 x = .yes ∧ x.performed check_097263a8fa0a_59.office check_097263a8fa0a_59.matter = .no :=
  missing_iff _ _
example : tests check_097263a8fa0a_59 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第六十九条（节选）　旗县级以上人民政府财政、审计等部门应当按照各自职责，加强对支持边境地区高质量发展的财政资金使用情况的监督。
职责分工事项
-/
def check_03e33d7493e5_69 : Rule := ⟨.allocated, "旗县级以上人民政府财政、审计等部门", "加强对支持边境地区高质量发展的财政资金使用情况的监督"⟩
theorem rule_03e33d7493e5_69 (x : Record) :
    assess check_03e33d7493e5_69 x = .missing ↔
      x.inScope check_03e33d7493e5_69.office check_03e33d7493e5_69.matter = .yes ∧
      allocation check_03e33d7493e5_69 x = .yes ∧ x.performed check_03e33d7493e5_69.office check_03e33d7493e5_69.matter = .no :=
  missing_iff _ _
example : tests check_03e33d7493e5_69 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第五条（节选）　自治区政务数据资源管理机构负责自治区公共信用信息的归集、整理工作。
直接负责事项
-/
def check_d3c87271b1e8_5 : Rule := ⟨.direct, "自治区政务数据资源管理机构", "自治区公共信用信息的归集、整理工作"⟩
theorem rule_d3c87271b1e8_5 (x : Record) :
    assess check_d3c87271b1e8_5 x = .missing ↔
      x.inScope check_d3c87271b1e8_5.office check_d3c87271b1e8_5.matter = .yes ∧
      allocation check_d3c87271b1e8_5 x = .yes ∧ x.performed check_d3c87271b1e8_5.office check_d3c87271b1e8_5.matter = .no :=
  missing_iff _ _
example : tests check_d3c87271b1e8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第五条（节选）　旗县级以上人民政府文化主管部门负责本行政区域内公共图书馆的管理工作。
直接负责事项
-/
def check_f58708f0fc6f_5 : Rule := ⟨.direct, "旗县级以上人民政府文化主管部门", "本行政区域内公共图书馆的管理工作"⟩
theorem rule_f58708f0fc6f_5 (x : Record) :
    assess check_f58708f0fc6f_5 x = .missing ↔
      x.inScope check_f58708f0fc6f_5.office check_f58708f0fc6f_5.matter = .yes ∧
      allocation check_f58708f0fc6f_5 x = .yes ∧ x.performed check_f58708f0fc6f_5.office check_f58708f0fc6f_5.matter = .no :=
  missing_iff _ _
example : tests check_f58708f0fc6f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第六条（节选）　旗县级以上公安机关负责本行政区域内公共安全技术防范工作的规划、管理、指导和监督。
直接负责事项
-/
def check_6747831494dc_6 : Rule := ⟨.direct, "旗县级以上公安机关", "本行政区域内公共安全技术防范工作的规划、管理、指导和监督"⟩
theorem rule_6747831494dc_6 (x : Record) :
    assess check_6747831494dc_6 x = .missing ↔
      x.inScope check_6747831494dc_6.office check_6747831494dc_6.matter = .yes ∧
      allocation check_6747831494dc_6 x = .yes ∧ x.performed check_6747831494dc_6.office check_6747831494dc_6.matter = .no :=
  missing_iff _ _
example : tests check_6747831494dc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第十条（节选）　旗县级以上公安机关负责规划、指导本辖区报警网络系统的建设。
直接负责事项
-/
def check_6747831494dc_10 : Rule := ⟨.direct, "旗县级以上公安机关", "规划、指导本辖区报警网络系统的建设"⟩
theorem rule_6747831494dc_10 (x : Record) :
    assess check_6747831494dc_10 x = .missing ↔
      x.inScope check_6747831494dc_10.office check_6747831494dc_10.matter = .yes ∧
      allocation check_6747831494dc_10 x = .yes ∧ x.performed check_6747831494dc_10.office check_6747831494dc_10.matter = .no :=
  missing_iff _ _
example : tests check_6747831494dc_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第六条（节选）　旗县级以上人民政府公安机关负责本行政区域辅警的管理监督工作。
直接负责事项
-/
def check_44d81e1be872_6 : Rule := ⟨.direct, "旗县级以上人民政府公安机关", "本行政区域辅警的管理监督工作"⟩
theorem rule_44d81e1be872_6 (x : Record) :
    assess check_44d81e1be872_6 x = .missing ↔
      x.inScope check_44d81e1be872_6.office check_44d81e1be872_6.matter = .yes ∧
      allocation check_44d81e1be872_6 x = .yes ∧ x.performed check_44d81e1be872_6.office check_44d81e1be872_6.matter = .no :=
  missing_iff _ _
example : tests check_44d81e1be872_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第二十二条（节选）　自治区人民政府司法行政部门负责监督指导本行政区域内公证执业活动投诉处理工作。
直接负责事项
-/
def check_72f411ea4910_22 : Rule := ⟨.direct, "自治区人民政府司法行政部门", "监督指导本行政区域内公证执业活动投诉处理工作"⟩
theorem rule_72f411ea4910_22 (x : Record) :
    assess check_72f411ea4910_22 x = .missing ↔
      x.inScope check_72f411ea4910_22.office check_72f411ea4910_22.matter = .yes ∧
      allocation check_72f411ea4910_22 x = .yes ∧ x.performed check_72f411ea4910_22.office check_72f411ea4910_22.matter = .no :=
  missing_iff _ _
example : tests check_72f411ea4910_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第五条（节选）　旗县级以上人民政府财政、住房和城乡建设、市场监督管理、生态环境等有关部门按照各自职责，依法做好公路工程质量管理相关工作。
职责分工事项
-/
def check_a1c634755d37_5 : Rule := ⟨.allocated, "旗县级以上人民政府财政、住房和城乡建设、市场监督管理、生态环境等有关部门", "依法做好公路工程质量管理相关工作"⟩
theorem rule_a1c634755d37_5 (x : Record) :
    assess check_a1c634755d37_5 x = .missing ↔
      x.inScope check_a1c634755d37_5.office check_a1c634755d37_5.matter = .yes ∧
      allocation check_a1c634755d37_5 x = .yes ∧ x.performed check_a1c634755d37_5.office check_a1c634755d37_5.matter = .no :=
  missing_iff _ _
example : tests check_a1c634755d37_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第五条（节选）　旗县级以上人民政府交通运输主管部门负责本行政区域内公路工作。
直接负责事项
-/
def check_4efbf2d4673e_5 : Rule := ⟨.direct, "旗县级以上人民政府交通运输主管部门", "本行政区域内公路工作"⟩
theorem rule_4efbf2d4673e_5 (x : Record) :
    assess check_4efbf2d4673e_5 x = .missing ↔
      x.inScope check_4efbf2d4673e_5.office check_4efbf2d4673e_5.matter = .yes ∧
      allocation check_4efbf2d4673e_5 x = .yes ∧ x.performed check_4efbf2d4673e_5.office check_4efbf2d4673e_5.matter = .no :=
  missing_iff _ _
example : tests check_4efbf2d4673e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第十五条（节选）　交通运输主管部门负责公路建设项目的实施。
直接负责事项
-/
def check_4efbf2d4673e_15 : Rule := ⟨.direct, "交通运输主管部门", "公路建设项目的实施"⟩
theorem rule_4efbf2d4673e_15 (x : Record) :
    assess check_4efbf2d4673e_15 x = .missing ↔
      x.inScope check_4efbf2d4673e_15.office check_4efbf2d4673e_15.matter = .yes ∧
      allocation check_4efbf2d4673e_15 x = .yes ∧ x.performed check_4efbf2d4673e_15.office check_4efbf2d4673e_15.matter = .no :=
  missing_iff _ _
example : tests check_4efbf2d4673e_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第五条（节选）　旗县级以上人民政府卫生健康行政部门负责统筹推进医养结合和老年人健康服务工作。
直接负责事项
-/
def check_91f81fe3da07_5 : Rule := ⟨.direct, "旗县级以上人民政府卫生健康行政部门", "统筹推进医养结合和老年人健康服务工作"⟩
theorem rule_91f81fe3da07_5 (x : Record) :
    assess check_91f81fe3da07_5 x = .missing ↔
      x.inScope check_91f81fe3da07_5.office check_91f81fe3da07_5.matter = .yes ∧
      allocation check_91f81fe3da07_5 x = .yes ∧ x.performed check_91f81fe3da07_5.office check_91f81fe3da07_5.matter = .no :=
  missing_iff _ _
example : tests check_91f81fe3da07_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第七条（节选）　旗县级以上人民政府发展改革、财政、公安、自然资源、生态环境、住房和城乡建设、应急管理、农牧、林业和草原、水行政等有关部门按照各自职责，依法做好农村牧区公路相关工作。
职责分工事项
-/
def check_96b796410faf_7 : Rule := ⟨.allocated, "旗县级以上人民政府发展改革、财政、公安、自然资源、生态环境、住房和城乡建设、应急管理、农牧、林业和草原、水行政等有关部门", "依法做好农村牧区公路相关工作"⟩
theorem rule_96b796410faf_7 (x : Record) :
    assess check_96b796410faf_7 x = .missing ↔
      x.inScope check_96b796410faf_7.office check_96b796410faf_7.matter = .yes ∧
      allocation check_96b796410faf_7 x = .yes ∧ x.performed check_96b796410faf_7.office check_96b796410faf_7.matter = .no :=
  missing_iff _ _
example : tests check_96b796410faf_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第六条（节选）　旗县级以上人民政府水行政主管部门负责本行政区域内农村牧区饮用水供水的监督管理工作。
直接负责事项
-/
def check_0448ab8b6778_6 : Rule := ⟨.direct, "旗县级以上人民政府水行政主管部门", "本行政区域内农村牧区饮用水供水的监督管理工作"⟩
theorem rule_0448ab8b6778_6 (x : Record) :
    assess check_0448ab8b6778_6 x = .missing ↔
      x.inScope check_0448ab8b6778_6.office check_0448ab8b6778_6.matter = .yes ∧
      allocation check_0448ab8b6778_6 x = .yes ∧ x.performed check_0448ab8b6778_6.office check_0448ab8b6778_6.matter = .no :=
  missing_iff _ _
example : tests check_0448ab8b6778_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第七条（节选）　旗县级以上人民政府农牧业机械化主管部门负责本行政区域内农牧业机械化促进工作。
直接负责事项
-/
def check_f030eb92fbd2_7 : Rule := ⟨.direct, "旗县级以上人民政府农牧业机械化主管部门", "本行政区域内农牧业机械化促进工作"⟩
theorem rule_f030eb92fbd2_7 (x : Record) :
    assess check_f030eb92fbd2_7 x = .missing ↔
      x.inScope check_f030eb92fbd2_7.office check_f030eb92fbd2_7.matter = .yes ∧
      allocation check_f030eb92fbd2_7 x = .yes ∧ x.performed check_f030eb92fbd2_7.office check_f030eb92fbd2_7.matter = .no :=
  missing_iff _ _
example : tests check_f030eb92fbd2_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第十六条（节选）　农牧业机械化、质量技术监督、工商行政管理部门按照各自职责，对农牧业机械维修质量、作业质量和产品质量及市场进行监督管理。
职责分工事项
-/
def check_f030eb92fbd2_16 : Rule := ⟨.allocated, "农牧业机械化、质量技术监督、工商行政管理部门", "对农牧业机械维修质量、作业质量和产品质量及市场进行监督管理"⟩
theorem rule_f030eb92fbd2_16 (x : Record) :
    assess check_f030eb92fbd2_16 x = .missing ↔
      x.inScope check_f030eb92fbd2_16.office check_f030eb92fbd2_16.matter = .yes ∧
      allocation check_f030eb92fbd2_16 x = .yes ∧ x.performed check_f030eb92fbd2_16.office check_f030eb92fbd2_16.matter = .no :=
  missing_iff _ _
example : tests check_f030eb92fbd2_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第五条（节选）　盟行政公署、设区的市以上人民政府生态环境主管部门负责农用薄膜回收、处理、再利用过程中环境污染防治的监督管理工作。
直接负责事项
-/
def check_9d63519564a1_5 : Rule := ⟨.direct, "盟行政公署、设区的市以上人民政府生态环境主管部门", "农用薄膜回收、处理、再利用过程中环境污染防治的监督管理工作"⟩
theorem rule_9d63519564a1_5 (x : Record) :
    assess check_9d63519564a1_5 x = .missing ↔
      x.inScope check_9d63519564a1_5.office check_9d63519564a1_5.matter = .yes ∧
      allocation check_9d63519564a1_5 x = .yes ∧ x.performed check_9d63519564a1_5.office check_9d63519564a1_5.matter = .no :=
  missing_iff _ _
example : tests check_9d63519564a1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第五条（节选）　旗县级以上人民政府卫生健康主管部门负责本行政区域出生缺陷防治工作。
直接负责事项
-/
def check_196bc935b676_5 : Rule := ⟨.direct, "旗县级以上人民政府卫生健康主管部门", "本行政区域出生缺陷防治工作"⟩
theorem rule_196bc935b676_5 (x : Record) :
    assess check_196bc935b676_5 x = .missing ↔
      x.inScope check_196bc935b676_5.office check_196bc935b676_5.matter = .yes ∧
      allocation check_196bc935b676_5 x = .yes ∧ x.performed check_196bc935b676_5.office check_196bc935b676_5.matter = .no :=
  missing_iff _ _
example : tests check_196bc935b676_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第三条（节选）　旗县级以上人民政府劳动保障行政部门负责本行政区域内的劳动保障监察工作。
直接负责事项
-/
def check_84d842b52e57_3 : Rule := ⟨.direct, "旗县级以上人民政府劳动保障行政部门", "本行政区域内的劳动保障监察工作"⟩
theorem rule_84d842b52e57_3 (x : Record) :
    assess check_84d842b52e57_3 x = .missing ↔
      x.inScope check_84d842b52e57_3.office check_84d842b52e57_3.matter = .yes ∧
      allocation check_84d842b52e57_3 x = .yes ∧ x.performed check_84d842b52e57_3.office check_84d842b52e57_3.matter = .no :=
  missing_iff _ _
example : tests check_84d842b52e57_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第十二条（节选）　自治区劳动保障行政部门负责全区劳动保障监察工作的指导、组织、协调、监督和检查。
直接负责事项
-/
def check_84d842b52e57_12 : Rule := ⟨.direct, "自治区劳动保障行政部门", "全区劳动保障监察工作的指导、组织、协调、监督和检查"⟩
theorem rule_84d842b52e57_12 (x : Record) :
    assess check_84d842b52e57_12 x = .missing ↔
      x.inScope check_84d842b52e57_12.office check_84d842b52e57_12.matter = .yes ∧
      allocation check_84d842b52e57_12 x = .yes ∧ x.performed check_84d842b52e57_12.office check_84d842b52e57_12.matter = .no :=
  missing_iff _ _
example : tests check_84d842b52e57_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第六条（节选）　自治区人民政府司法行政部门负责全区司法鉴定机构、司法鉴定人从事司法鉴定活动的监督管理。
直接负责事项
-/
def check_0db48b5bed72_6 : Rule := ⟨.direct, "自治区人民政府司法行政部门", "全区司法鉴定机构、司法鉴定人从事司法鉴定活动的监督管理"⟩
theorem rule_0db48b5bed72_6 (x : Record) :
    assess check_0db48b5bed72_6 x = .missing ↔
      x.inScope check_0db48b5bed72_6.office check_0db48b5bed72_6.matter = .yes ∧
      allocation check_0db48b5bed72_6 x = .yes ∧ x.performed check_0db48b5bed72_6.office check_0db48b5bed72_6.matter = .no :=
  missing_iff _ _
example : tests check_0db48b5bed72_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第四条（节选）　设区的市人民政府、旗县级人民政府负责本行政区域内的房屋征收与补偿工作。
直接负责事项
-/
def check_ffa789dfe62e_4 : Rule := ⟨.direct, "设区的市人民政府、旗县级人民政府", "本行政区域内的房屋征收与补偿工作"⟩
theorem rule_ffa789dfe62e_4 (x : Record) :
    assess check_ffa789dfe62e_4 x = .missing ↔
      x.inScope check_ffa789dfe62e_4.office check_ffa789dfe62e_4.matter = .yes ∧
      allocation check_ffa789dfe62e_4 x = .yes ∧ x.performed check_ffa789dfe62e_4.office check_ffa789dfe62e_4.matter = .no :=
  missing_iff _ _
example : tests check_ffa789dfe62e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第九条（节选）　旗县级以上国防动员委员会负责组织、指导和协调本行政区域内国防动员工作。
直接负责事项
-/
def check_12c85ed2d521_9 : Rule := ⟨.direct, "旗县级以上国防动员委员会", "组织、指导和协调本行政区域内国防动员工作"⟩
theorem rule_12c85ed2d521_9 (x : Record) :
    assess check_12c85ed2d521_9 x = .missing ↔
      x.inScope check_12c85ed2d521_9.office check_12c85ed2d521_9.matter = .yes ∧
      allocation check_12c85ed2d521_9 x = .yes ∧ x.performed check_12c85ed2d521_9.office check_12c85ed2d521_9.matter = .no :=
  missing_iff _ _
example : tests check_12c85ed2d521_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第十六条（节选）　旗县级以上国防动员委员会负责组织协调本行政区域内国防动员潜力统计调查工作。
直接负责事项
-/
def check_12c85ed2d521_16 : Rule := ⟨.direct, "旗县级以上国防动员委员会", "组织协调本行政区域内国防动员潜力统计调查工作"⟩
theorem rule_12c85ed2d521_16 (x : Record) :
    assess check_12c85ed2d521_16 x = .missing ↔
      x.inScope check_12c85ed2d521_16.office check_12c85ed2d521_16.matter = .yes ∧
      allocation check_12c85ed2d521_16 x = .yes ∧ x.performed check_12c85ed2d521_16.office check_12c85ed2d521_16.matter = .no :=
  missing_iff _ _
example : tests check_12c85ed2d521_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第六条（节选）　自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门负责本行政区域内地下水污染防治监督管理工作。
直接负责事项
-/
def check_68fb8c479f28_6 : Rule := ⟨.direct, "自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门", "本行政区域内地下水污染防治监督管理工作"⟩
theorem rule_68fb8c479f28_6 (x : Record) :
    assess check_68fb8c479f28_6 x = .missing ↔
      x.inScope check_68fb8c479f28_6.office check_68fb8c479f28_6.matter = .yes ∧
      allocation check_68fb8c479f28_6 x = .yes ∧ x.performed check_68fb8c479f28_6.office check_68fb8c479f28_6.matter = .no :=
  missing_iff _ _
example : tests check_68fb8c479f28_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第五条（节选）　旗县级以上人民政府卫生健康主管部门负责本行政区域的地方病防治工作。
直接负责事项
-/
def check_d67b3554f5c8_5 : Rule := ⟨.direct, "旗县级以上人民政府卫生健康主管部门", "本行政区域的地方病防治工作"⟩
theorem rule_d67b3554f5c8_5 (x : Record) :
    assess check_d67b3554f5c8_5 x = .missing ↔
      x.inScope check_d67b3554f5c8_5.office check_d67b3554f5c8_5.matter = .yes ∧
      allocation check_d67b3554f5c8_5 x = .yes ∧ x.performed check_d67b3554f5c8_5.office check_d67b3554f5c8_5.matter = .no :=
  missing_iff _ _
example : tests check_d67b3554f5c8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第八条（节选）　自治区人民政府卫生健康主管部门负责协调有关部门制定自治区地方病防治方案和技术标准。
直接负责事项
-/
def check_d67b3554f5c8_8 : Rule := ⟨.direct, "自治区人民政府卫生健康主管部门", "协调有关部门制定自治区地方病防治方案和技术标准"⟩
theorem rule_d67b3554f5c8_8 (x : Record) :
    assess check_d67b3554f5c8_8 x = .missing ↔
      x.inScope check_d67b3554f5c8_8.office check_d67b3554f5c8_8.matter = .yes ∧
      allocation check_d67b3554f5c8_8 x = .yes ∧ x.performed check_d67b3554f5c8_8.office check_d67b3554f5c8_8.matter = .no :=
  missing_iff _ _
example : tests check_d67b3554f5c8_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第二十一条（节选）　旗县级以上人民政府卫生健康主管部门负责对地方病防治措施落实及防治效果的监督检查和评估；
直接负责事项
-/
def check_d67b3554f5c8_21 : Rule := ⟨.direct, "旗县级以上人民政府卫生健康主管部门", "对地方病防治措施落实及防治效果的监督检查和评估"⟩
theorem rule_d67b3554f5c8_21 (x : Record) :
    assess check_d67b3554f5c8_21 x = .missing ↔
      x.inScope check_d67b3554f5c8_21.office check_d67b3554f5c8_21.matter = .yes ∧
      allocation check_d67b3554f5c8_21 x = .yes ∧ x.performed check_d67b3554f5c8_21.office check_d67b3554f5c8_21.matter = .no :=
  missing_iff _ _
example : tests check_d67b3554f5c8_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第五条（节选）　自治区人民政府住房和城乡建设主管部门负责组织、协调、指导和监督全区城乡生活垃圾管理工作。
直接负责事项
-/
def check_e14b1fca1121_5 : Rule := ⟨.direct, "自治区人民政府住房和城乡建设主管部门", "组织、协调、指导和监督全区城乡生活垃圾管理工作"⟩
theorem rule_e14b1fca1121_5 (x : Record) :
    assess check_e14b1fca1121_5 x = .missing ↔
      x.inScope check_e14b1fca1121_5.office check_e14b1fca1121_5.matter = .yes ∧
      allocation check_e14b1fca1121_5 x = .yes ∧ x.performed check_e14b1fca1121_5.office check_e14b1fca1121_5.matter = .no :=
  missing_iff _ _
example : tests check_e14b1fca1121_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第十八条（节选）　旗县级以上人民政府商务、市场监督管理、邮政等有关部门应当按照各自职责，加强对过度包装和包装材料使用的监督管理。
职责分工事项
-/
def check_e14b1fca1121_18 : Rule := ⟨.allocated, "旗县级以上人民政府商务、市场监督管理、邮政等有关部门", "加强对过度包装和包装材料使用的监督管理"⟩
theorem rule_e14b1fca1121_18 (x : Record) :
    assess check_e14b1fca1121_18 x = .missing ↔
      x.inScope check_e14b1fca1121_18.office check_e14b1fca1121_18.matter = .yes ∧
      allocation check_e14b1fca1121_18 x = .yes ∧ x.performed check_e14b1fca1121_18.office check_e14b1fca1121_18.matter = .no :=
  missing_iff _ _
example : tests check_e14b1fca1121_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第十条（节选）　旗县级以上人民政府城乡规划主管部门负责本行政区域内城乡规划的管理工作。
直接负责事项
-/
def check_cb61adabdd67_10 : Rule := ⟨.direct, "旗县级以上人民政府城乡规划主管部门", "本行政区域内城乡规划的管理工作"⟩
theorem rule_cb61adabdd67_10 (x : Record) :
    assess check_cb61adabdd67_10 x = .missing ↔
      x.inScope check_cb61adabdd67_10.office check_cb61adabdd67_10.matter = .yes ∧
      allocation check_cb61adabdd67_10 x = .yes ∧ x.performed check_cb61adabdd67_10.office check_cb61adabdd67_10.matter = .no :=
  missing_iff _ _
example : tests check_cb61adabdd67_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第三条（节选）　旗县级以上人民政府住房和城乡建设主管部门负责本行政区域内房地产开发经营活动的监督管理工作。
直接负责事项
-/
def check_d7887108c40f_3 : Rule := ⟨.direct, "旗县级以上人民政府住房和城乡建设主管部门", "本行政区域内房地产开发经营活动的监督管理工作"⟩
theorem rule_d7887108c40f_3 (x : Record) :
    assess check_d7887108c40f_3 x = .missing ↔
      x.inScope check_d7887108c40f_3.office check_d7887108c40f_3.matter = .yes ∧
      allocation check_d7887108c40f_3 x = .yes ∧ x.performed check_d7887108c40f_3.office check_d7887108c40f_3.matter = .no :=
  missing_iff _ _
example : tests check_d7887108c40f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第六条（节选）　旗县级以上人民政府供热行政主管部门负责本行政区域内的供热管理工作。
直接负责事项
-/
def check_bf8296c44935_6 : Rule := ⟨.direct, "旗县级以上人民政府供热行政主管部门", "本行政区域内的供热管理工作"⟩
theorem rule_bf8296c44935_6 (x : Record) :
    assess check_bf8296c44935_6 x = .missing ↔
      x.inScope check_bf8296c44935_6.office check_bf8296c44935_6.matter = .yes ∧
      allocation check_bf8296c44935_6 x = .yes ∧ x.performed check_bf8296c44935_6.office check_bf8296c44935_6.matter = .no :=
  missing_iff _ _
example : tests check_bf8296c44935_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第九条（节选）　发展和改革、卫生、食品药品、民政、公安、教育等有关行政管理部门应当按照各自职责，协调做好基本医疗保险管理工作。
职责分工事项
-/
def check_0900a18a86fb_9 : Rule := ⟨.allocated, "发展和改革、卫生、食品药品、民政、公安、教育等有关行政管理部门", "协调做好基本医疗保险管理工作"⟩
theorem rule_0900a18a86fb_9 (x : Record) :
    assess check_0900a18a86fb_9 x = .missing ↔
      x.inScope check_0900a18a86fb_9.office check_0900a18a86fb_9.matter = .yes ∧
      allocation check_0900a18a86fb_9 x = .yes ∧ x.performed check_0900a18a86fb_9.office check_0900a18a86fb_9.matter = .no :=
  missing_iff _ _
example : tests check_0900a18a86fb_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第四十七条（节选）　财政部门、审计机关按照各自职责，对基本医疗保险基金的收支、管理和投资运营情况实施监督。
职责分工事项
-/
def check_0900a18a86fb_47 : Rule := ⟨.allocated, "财政部门、审计机关", "对基本医疗保险基金的收支、管理和投资运营情况实施监督"⟩
theorem rule_0900a18a86fb_47 (x : Record) :
    assess check_0900a18a86fb_47 x = .missing ↔
      x.inScope check_0900a18a86fb_47.office check_0900a18a86fb_47.matter = .yes ∧
      allocation check_0900a18a86fb_47 x = .yes ∧ x.performed check_0900a18a86fb_47.office check_0900a18a86fb_47.matter = .no :=
  missing_iff _ _
example : tests check_0900a18a86fb_47 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第五条（节选）　自治区人民政府住房和城乡建设主管部门负责自治区行政区域内城镇规划区的城镇绿化管理工作。
直接负责事项
-/
def check_06852a159302_5 : Rule := ⟨.direct, "自治区人民政府住房和城乡建设主管部门", "自治区行政区域内城镇规划区的城镇绿化管理工作"⟩
theorem rule_06852a159302_5 (x : Record) :
    assess check_06852a159302_5 x = .missing ↔
      x.inScope check_06852a159302_5.office check_06852a159302_5.matter = .yes ∧
      allocation check_06852a159302_5 x = .yes ∧ x.performed check_06852a159302_5.office check_06852a159302_5.matter = .no :=
  missing_iff _ _
example : tests check_06852a159302_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第三条（节选）　苏木乡镇人民政府和街道办事处的综合行政执法机构负责综合行政执法的具体工作。
直接负责事项
-/
def check_498c1b783817_3 : Rule := ⟨.direct, "苏木乡镇人民政府和街道办事处的综合行政执法机构", "综合行政执法的具体工作"⟩
theorem rule_498c1b783817_3 (x : Record) :
    assess check_498c1b783817_3 x = .missing ↔
      x.inScope check_498c1b783817_3.office check_498c1b783817_3.matter = .yes ∧
      allocation check_498c1b783817_3 x = .yes ∧ x.performed check_498c1b783817_3.office check_498c1b783817_3.matter = .no :=
  missing_iff _ _
example : tests check_498c1b783817_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第六条（节选）　自治区人民政府负责编制基层综合行政执法事项赋权清单。
直接负责事项
-/
def check_498c1b783817_6 : Rule := ⟨.direct, "自治区人民政府", "编制基层综合行政执法事项赋权清单"⟩
theorem rule_498c1b783817_6 (x : Record) :
    assess check_498c1b783817_6 x = .missing ↔
      x.inScope check_498c1b783817_6.office check_498c1b783817_6.matter = .yes ∧
      allocation check_498c1b783817_6 x = .yes ∧ x.performed check_498c1b783817_6.office check_498c1b783817_6.matter = .no :=
  missing_iff _ _
example : tests check_498c1b783817_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第九条（节选）　旗县级以上人民政府其他有关部门在各自职责范围内对大气污染防治工作实施监督管理。
职责分工事项
-/
def check_d4b55fb3a4a9_9 : Rule := ⟨.allocated, "旗县级以上人民政府其他有关部门", "对大气污染防治工作实施监督管理"⟩
theorem rule_d4b55fb3a4a9_9 (x : Record) :
    assess check_d4b55fb3a4a9_9 x = .missing ↔
      x.inScope check_d4b55fb3a4a9_9.office check_d4b55fb3a4a9_9.matter = .yes ∧
      allocation check_d4b55fb3a4a9_9 x = .yes ∧ x.performed check_d4b55fb3a4a9_9.office check_d4b55fb3a4a9_9.matter = .no :=
  missing_iff _ _
example : tests check_d4b55fb3a4a9_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第五条（节选）　各级人民政府负责本行政区域内促进奶业高质量发展工作。
直接负责事项
-/
def check_2c16d4a8301a_5 : Rule := ⟨.direct, "各级人民政府", "本行政区域内促进奶业高质量发展工作"⟩
theorem rule_2c16d4a8301a_5 (x : Record) :
    assess check_2c16d4a8301a_5 x = .missing ↔
      x.inScope check_2c16d4a8301a_5.office check_2c16d4a8301a_5.matter = .yes ∧
      allocation check_2c16d4a8301a_5 x = .yes ∧ x.performed check_2c16d4a8301a_5.office check_2c16d4a8301a_5.matter = .no :=
  missing_iff _ _
example : tests check_2c16d4a8301a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第五条（节选）　旗县级以上人民政府农牧主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_fdeaff023468_5 : Rule := ⟨.direct, "旗县级以上人民政府农牧主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_fdeaff023468_5 (x : Record) :
    assess check_fdeaff023468_5 x = .missing ↔
      x.inScope check_fdeaff023468_5.office check_fdeaff023468_5.matter = .yes ∧
      allocation check_fdeaff023468_5 x = .yes ∧ x.performed check_fdeaff023468_5.office check_fdeaff023468_5.matter = .no :=
  missing_iff _ _
example : tests check_fdeaff023468_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第五条（节选）　旗县级以上人民政府发展改革、财政、文化和旅游、民政、公安、应急管理、市场监督管理等部门应当在各自职责范围内管理相关体育工作。
职责分工事项
-/
def check_35eaa63dfc74_5 : Rule := ⟨.allocated, "旗县级以上人民政府发展改革、财政、文化和旅游、民政、公安、应急管理、市场监督管理等部门", "管理相关体育工作"⟩
theorem rule_35eaa63dfc74_5 (x : Record) :
    assess check_35eaa63dfc74_5 x = .missing ↔
      x.inScope check_35eaa63dfc74_5.office check_35eaa63dfc74_5.matter = .yes ∧
      allocation check_35eaa63dfc74_5 x = .yes ∧ x.performed check_35eaa63dfc74_5.office check_35eaa63dfc74_5.matter = .no :=
  missing_iff _ _
example : tests check_35eaa63dfc74_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第四十五条（节选）　自治区各级人民代表大会常务委员会代表工作机构负责本级代表活动经费的管理和使用。
直接负责事项
-/
def check_527de15b9cc5_45 : Rule := ⟨.direct, "自治区各级人民代表大会常务委员会代表工作机构", "本级代表活动经费的管理和使用"⟩
theorem rule_527de15b9cc5_45 (x : Record) :
    assess check_527de15b9cc5_45 x = .missing ↔
      x.inScope check_527de15b9cc5_45.office check_527de15b9cc5_45.matter = .yes ∧
      allocation check_527de15b9cc5_45 x = .yes ∧ x.performed check_527de15b9cc5_45.office check_527de15b9cc5_45.matter = .no :=
  missing_iff _ _
example : tests check_527de15b9cc5_45 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第三条（节选）　苏木乡镇人民政府负责本行政区域内农村牧区土地承包经营及土地承包经营合同管理。
直接负责事项
-/
def check_b4e427d19eb2_3 : Rule := ⟨.direct, "苏木乡镇人民政府", "本行政区域内农村牧区土地承包经营及土地承包经营合同管理"⟩
theorem rule_b4e427d19eb2_3 (x : Record) :
    assess check_b4e427d19eb2_3 x = .missing ↔
      x.inScope check_b4e427d19eb2_3.office check_b4e427d19eb2_3.matter = .yes ∧
      allocation check_b4e427d19eb2_3 x = .yes ∧ x.performed check_b4e427d19eb2_3.office check_b4e427d19eb2_3.matter = .no :=
  missing_iff _ _
example : tests check_b4e427d19eb2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第七条（节选）　教育、民族事务、人力资源和社会保障、文化和旅游、民政、新闻出版、广播电视、市场监督管理等部门应当按照各自职责，做好国家通用语言文字的相关工作。
职责分工事项
-/
def check_8b478eeaee30_7 : Rule := ⟨.allocated, "教育、民族事务、人力资源和社会保障、文化和旅游、民政、新闻出版、广播电视、市场监督管理等部门", "做好国家通用语言文字的相关工作"⟩
theorem rule_8b478eeaee30_7 (x : Record) :
    assess check_8b478eeaee30_7 x = .missing ↔
      x.inScope check_8b478eeaee30_7.office check_8b478eeaee30_7.matter = .yes ∧
      allocation check_8b478eeaee30_7 x = .yes ∧ x.performed check_8b478eeaee30_7.office check_8b478eeaee30_7.matter = .no :=
  missing_iff _ _
example : tests check_8b478eeaee30_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第五条（节选）　旗县级以上人民政府农牧主管部门负责本行政区域内耕地质量管理、农村牧区宅基地改革和管理的相关工作。
直接负责事项
-/
def check_6e04ed47fe64_5 : Rule := ⟨.direct, "旗县级以上人民政府农牧主管部门", "本行政区域内耕地质量管理、农村牧区宅基地改革和管理的相关工作"⟩
theorem rule_6e04ed47fe64_5 (x : Record) :
    assess check_6e04ed47fe64_5 x = .missing ↔
      x.inScope check_6e04ed47fe64_5.office check_6e04ed47fe64_5.matter = .yes ∧
      allocation check_6e04ed47fe64_5 x = .yes ∧ x.performed check_6e04ed47fe64_5.office check_6e04ed47fe64_5.matter = .no :=
  missing_iff _ _
example : tests check_6e04ed47fe64_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六条（节选）　旗县级以上人民政府妇女儿童工作委员会负责组织、协调、指导、督促有关部门做好妇女权益保障工作。
直接负责事项
-/
def check_f4b089e6a679_6 : Rule := ⟨.direct, "旗县级以上人民政府妇女儿童工作委员会", "组织、协调、指导、督促有关部门做好妇女权益保障工作"⟩
theorem rule_f4b089e6a679_6 (x : Record) :
    assess check_f4b089e6a679_6 x = .missing ↔
      x.inScope check_f4b089e6a679_6.office check_f4b089e6a679_6.matter = .yes ∧
      allocation check_f4b089e6a679_6 x = .yes ∧ x.performed check_f4b089e6a679_6.office check_f4b089e6a679_6.matter = .no :=
  missing_iff _ _
example : tests check_f4b089e6a679_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第三条（节选）　各级人民政府有关部门在各自职责范围内，负责有关的教师工作。
职责分工事项
-/
def check_ffca3d5b83f3_3 : Rule := ⟨.allocated, "各级人民政府有关部门", "负责有关的教师工作"⟩
theorem rule_ffca3d5b83f3_3 (x : Record) :
    assess check_ffca3d5b83f3_3 x = .missing ↔
      x.inScope check_ffca3d5b83f3_3.office check_ffca3d5b83f3_3.matter = .yes ∧
      allocation check_ffca3d5b83f3_3 x = .yes ∧ x.performed check_ffca3d5b83f3_3.office check_ffca3d5b83f3_3.matter = .no :=
  missing_iff _ _
example : tests check_ffca3d5b83f3_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第五条（节选）　旗县级以上人民政府林业和草原主管部门负责本行政区域内林业工作。
直接负责事项
-/
def check_b5fc6387a56f_5 : Rule := ⟨.direct, "旗县级以上人民政府林业和草原主管部门", "本行政区域内林业工作"⟩
theorem rule_b5fc6387a56f_5 (x : Record) :
    assess check_b5fc6387a56f_5 x = .missing ↔
      x.inScope check_b5fc6387a56f_5.office check_b5fc6387a56f_5.matter = .yes ∧
      allocation check_b5fc6387a56f_5 x = .yes ∧ x.performed check_b5fc6387a56f_5.office check_b5fc6387a56f_5.matter = .no :=
  missing_iff _ _
example : tests check_b5fc6387a56f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第四十条（节选）　旗县级人民政府负责本行政区域内农田防护林规划、建设、管理和保护工作。
直接负责事项
-/
def check_b5fc6387a56f_40 : Rule := ⟨.direct, "旗县级人民政府", "本行政区域内农田防护林规划、建设、管理和保护工作"⟩
theorem rule_b5fc6387a56f_40 (x : Record) :
    assess check_b5fc6387a56f_40 x = .missing ↔
      x.inScope check_b5fc6387a56f_40.office check_b5fc6387a56f_40.matter = .yes ∧
      allocation check_b5fc6387a56f_40 x = .yes ∧ x.performed check_b5fc6387a56f_40.office check_b5fc6387a56f_40.matter = .no :=
  missing_iff _ _
example : tests check_b5fc6387a56f_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第六条（节选）　旗县级以上人民政府发展改革、教育、民政、财政、人力资源和社会保障、住房城乡建设、交通运输、文化和旅游、卫生健康、医疗保障等部门在各自职责范围内，做好残疾人保障相关工作。
职责分工事项
-/
def check_19b0aed66228_6 : Rule := ⟨.allocated, "旗县级以上人民政府发展改革、教育、民政、财政、人力资源和社会保障、住房城乡建设、交通运输、文化和旅游、卫生健康、医疗保障等部门", "做好残疾人保障相关工作"⟩
theorem rule_19b0aed66228_6 (x : Record) :
    assess check_19b0aed66228_6 x = .missing ↔
      x.inScope check_19b0aed66228_6.office check_19b0aed66228_6.matter = .yes ∧
      allocation check_19b0aed66228_6 x = .yes ∧ x.performed check_19b0aed66228_6.office check_19b0aed66228_6.matter = .no :=
  missing_iff _ _
example : tests check_19b0aed66228_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第四条（节选）　旗县级以上人民政府卫生健康主管部门负责本行政区域内的母婴保健工作。
直接负责事项
-/
def check_1465f11e94df_4 : Rule := ⟨.direct, "旗县级以上人民政府卫生健康主管部门", "本行政区域内的母婴保健工作"⟩
theorem rule_1465f11e94df_4 (x : Record) :
    assess check_1465f11e94df_4 x = .missing ↔
      x.inScope check_1465f11e94df_4.office check_1465f11e94df_4.matter = .yes ∧
      allocation check_1465f11e94df_4 x = .yes ∧ x.performed check_1465f11e94df_4.office check_1465f11e94df_4.matter = .no :=
  missing_iff _ _
example : tests check_1465f11e94df_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第五条（节选）　自治区人民政府水行政主管部门负责自治区行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_f3810f119ebd_5 : Rule := ⟨.direct, "自治区人民政府水行政主管部门", "自治区行政区域内水资源的统一管理和监督工作"⟩
theorem rule_f3810f119ebd_5 (x : Record) :
    assess check_f3810f119ebd_5 x = .missing ↔
      x.inScope check_f3810f119ebd_5.office check_f3810f119ebd_5.matter = .yes ∧
      allocation check_f3810f119ebd_5 x = .yes ∧ x.performed check_f3810f119ebd_5.office check_f3810f119ebd_5.matter = .no :=
  missing_iff _ _
example : tests check_f3810f119ebd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第七条（节选）　自治区人民政府发展和改革行政主管部门和水行政主管部门负责全区水资源的宏观调配。
直接负责事项
-/
def check_f3810f119ebd_7 : Rule := ⟨.direct, "自治区人民政府发展和改革行政主管部门和水行政主管部门", "全区水资源的宏观调配"⟩
theorem rule_f3810f119ebd_7 (x : Record) :
    assess check_f3810f119ebd_7 x = .missing ↔
      x.inScope check_f3810f119ebd_7.office check_f3810f119ebd_7.matter = .yes ∧
      allocation check_f3810f119ebd_7 x = .yes ∧ x.performed check_f3810f119ebd_7.office check_f3810f119ebd_7.matter = .no :=
  missing_iff _ _
example : tests check_f3810f119ebd_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第十条（节选）　旗县级以上人民政府经济和信息化、住房和城乡建设、交通运输、质量技术监督、农牧业、商务、机关事务等有关部门应当按照各自职责，会同同级管理节能工作的部门制定行业节能规划、年度节能计划并组织实施。
职责分工事项
-/
def check_bba3928a378a_10 : Rule := ⟨.allocated, "旗县级以上人民政府经济和信息化、住房和城乡建设、交通运输、质量技术监督、农牧业、商务、机关事务等有关部门", "会同同级管理节能工作的部门制定行业节能规划、年度节能计划并组织实施"⟩
theorem rule_bba3928a378a_10 (x : Record) :
    assess check_bba3928a378a_10 x = .missing ↔
      x.inScope check_bba3928a378a_10.office check_bba3928a378a_10.matter = .yes ∧
      allocation check_bba3928a378a_10 x = .yes ∧ x.performed check_bba3928a378a_10.office check_bba3928a378a_10.matter = .no :=
  missing_iff _ _
example : tests check_bba3928a378a_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第三条（节选）　旗县级以上人民政府有关部门按照各自的职责负责与药品有关的监督管理工作。
职责分工事项
-/
def check_a3bd5ca8520a_3 : Rule := ⟨.allocated, "旗县级以上人民政府有关部门", "负责与药品有关的监督管理工作"⟩
theorem rule_a3bd5ca8520a_3 (x : Record) :
    assess check_a3bd5ca8520a_3 x = .missing ↔
      x.inScope check_a3bd5ca8520a_3.office check_a3bd5ca8520a_3.matter = .yes ∧
      allocation check_a3bd5ca8520a_3 x = .yes ∧ x.performed check_a3bd5ca8520a_3.office check_a3bd5ca8520a_3.matter = .no :=
  missing_iff _ _
example : tests check_a3bd5ca8520a_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四条（节选）　旗县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_01492ff1935c_4 : Rule := ⟨.direct, "旗县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_01492ff1935c_4 (x : Record) :
    assess check_01492ff1935c_4 x = .missing ↔
      x.inScope check_01492ff1935c_4.office check_01492ff1935c_4.matter = .yes ∧
      allocation check_01492ff1935c_4 x = .yes ∧ x.performed check_01492ff1935c_4.office check_01492ff1935c_4.matter = .no :=
  missing_iff _ _
example : tests check_01492ff1935c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六条（节选）　各级人民政府负责本行政区域内建设国家向北开放重要桥头堡工作。
直接负责事项
-/
def check_2f8fc2b24433_6 : Rule := ⟨.direct, "各级人民政府", "本行政区域内建设国家向北开放重要桥头堡工作"⟩
theorem rule_2f8fc2b24433_6 (x : Record) :
    assess check_2f8fc2b24433_6 x = .missing ↔
      x.inScope check_2f8fc2b24433_6.office check_2f8fc2b24433_6.matter = .yes ∧
      allocation check_2f8fc2b24433_6 x = .yes ∧ x.performed check_2f8fc2b24433_6.office check_2f8fc2b24433_6.matter = .no :=
  missing_iff _ _
example : tests check_2f8fc2b24433_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第八条（节选）　各级人民政府负责本行政区域内建设国家重要农畜产品生产基地工作。
直接负责事项
-/
def check_27724aaca072_8 : Rule := ⟨.direct, "各级人民政府", "本行政区域内建设国家重要农畜产品生产基地工作"⟩
theorem rule_27724aaca072_8 (x : Record) :
    assess check_27724aaca072_8 x = .missing ↔
      x.inScope check_27724aaca072_8.office check_27724aaca072_8.matter = .yes ∧
      allocation check_27724aaca072_8 x = .yes ∧ x.performed check_27724aaca072_8.office check_27724aaca072_8.matter = .no :=
  missing_iff _ _
example : tests check_27724aaca072_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第八条（节选）　各级人民政府负责本行政区域内建设我国北方重要生态安全屏障工作。
直接负责事项
-/
def check_32c322bcd58d_8 : Rule := ⟨.direct, "各级人民政府", "本行政区域内建设我国北方重要生态安全屏障工作"⟩
theorem rule_32c322bcd58d_8 (x : Record) :
    assess check_32c322bcd58d_8 x = .missing ↔
      x.inScope check_32c322bcd58d_8.office check_32c322bcd58d_8.matter = .yes ∧
      allocation check_32c322bcd58d_8 x = .yes ∧ x.performed check_32c322bcd58d_8.office check_32c322bcd58d_8.matter = .no :=
  missing_iff _ _
example : tests check_32c322bcd58d_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第十三条（节选）　旗县级以上人民政府教育行政部门负责本行政区域内的教育工作。
直接负责事项
-/
def check_b3f9693070ff_13 : Rule := ⟨.direct, "旗县级以上人民政府教育行政部门", "本行政区域内的教育工作"⟩
theorem rule_b3f9693070ff_13 (x : Record) :
    assess check_b3f9693070ff_13 x = .missing ↔
      x.inScope check_b3f9693070ff_13.office check_b3f9693070ff_13.matter = .yes ∧
      allocation check_b3f9693070ff_13 x = .yes ∧ x.performed check_b3f9693070ff_13.office check_b3f9693070ff_13.matter = .no :=
  missing_iff _ _
example : tests check_b3f9693070ff_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第五条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_7a8372014cb8_5 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_7a8372014cb8_5 (x : Record) :
    assess check_7a8372014cb8_5 x = .missing ↔
      x.inScope check_7a8372014cb8_5.office check_7a8372014cb8_5.matter = .yes ∧
      allocation check_7a8372014cb8_5 x = .yes ∧ x.performed check_7a8372014cb8_5.office check_7a8372014cb8_5.matter = .no :=
  missing_iff _ _
example : tests check_7a8372014cb8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五条（节选）　旗县级以上人民政府旅游主管部门负责本行政区域内旅游业的统筹协调、综合指导、公共服务和监督管理等工作。
直接负责事项
-/
def check_0a3696357db0_5 : Rule := ⟨.direct, "旗县级以上人民政府旅游主管部门", "本行政区域内旅游业的统筹协调、综合指导、公共服务和监督管理等工作"⟩
theorem rule_0a3696357db0_5 (x : Record) :
    assess check_0a3696357db0_5 x = .missing ↔
      x.inScope check_0a3696357db0_5.office check_0a3696357db0_5.matter = .yes ∧
      allocation check_0a3696357db0_5 x = .yes ∧ x.performed check_0a3696357db0_5.office check_0a3696357db0_5.matter = .no :=
  missing_iff _ _
example : tests check_0a3696357db0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第五条（节选）　自治区无线电管理机构负责自治区行政区域内的无线电管理工作。
直接负责事项
-/
def check_d214ececace4_5 : Rule := ⟨.direct, "自治区无线电管理机构", "自治区行政区域内的无线电管理工作"⟩
theorem rule_d214ececace4_5 (x : Record) :
    assess check_d214ececace4_5 x = .missing ↔
      x.inScope check_d214ececace4_5.office check_d214ececace4_5.matter = .yes ∧
      allocation check_d214ececace4_5 x = .yes ∧ x.performed check_d214ececace4_5.office check_d214ececace4_5.matter = .no :=
  missing_iff _ _
example : tests check_d214ececace4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第四条（节选）　旗县级以上人民政府财政部门负责本级机关运行的预算保障、资产综合管理及其监督工作。
直接负责事项
-/
def check_aee5d3896f66_4 : Rule := ⟨.direct, "旗县级以上人民政府财政部门", "本级机关运行的预算保障、资产综合管理及其监督工作"⟩
theorem rule_aee5d3896f66_4 (x : Record) :
    assess check_aee5d3896f66_4 x = .missing ↔
      x.inScope check_aee5d3896f66_4.office check_aee5d3896f66_4.matter = .yes ∧
      allocation check_aee5d3896f66_4 x = .yes ∧ x.performed check_aee5d3896f66_4.office check_aee5d3896f66_4.matter = .no :=
  missing_iff _ _
example : tests check_aee5d3896f66_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十八条（节选）　各级林业和草原主管部门负责本行政区域内林木种子质量的监督管理。
直接负责事项
-/
def check_740fc5c5dd7d_18 : Rule := ⟨.direct, "各级林业和草原主管部门", "本行政区域内林木种子质量的监督管理"⟩
theorem rule_740fc5c5dd7d_18 (x : Record) :
    assess check_740fc5c5dd7d_18 x = .missing ↔
      x.inScope check_740fc5c5dd7d_18.office check_740fc5c5dd7d_18.matter = .yes ∧
      allocation check_740fc5c5dd7d_18 x = .yes ∧ x.performed check_740fc5c5dd7d_18.office check_740fc5c5dd7d_18.matter = .no :=
  missing_iff _ _
example : tests check_740fc5c5dd7d_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第六条（节选）　旗县级以上人民政府住房和城乡建设行政主管部门负责本行政区域内民用建筑节能和绿色建筑发展的监督管理工作。
直接负责事项
-/
def check_10b765ff0dd5_6 : Rule := ⟨.direct, "旗县级以上人民政府住房和城乡建设行政主管部门", "本行政区域内民用建筑节能和绿色建筑发展的监督管理工作"⟩
theorem rule_10b765ff0dd5_6 (x : Record) :
    assess check_10b765ff0dd5_6 x = .missing ↔
      x.inScope check_10b765ff0dd5_6.office check_10b765ff0dd5_6.matter = .yes ∧
      allocation check_10b765ff0dd5_6 x = .yes ∧ x.performed check_10b765ff0dd5_6.office check_10b765ff0dd5_6.matter = .no :=
  missing_iff _ _
example : tests check_10b765ff0dd5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第五条（节选）　旗县级以上人民政府水行政主管部门负责本行政区域的水土保持工作。
直接负责事项
-/
def check_5119914f213f_5 : Rule := ⟨.direct, "旗县级以上人民政府水行政主管部门", "本行政区域的水土保持工作"⟩
theorem rule_5119914f213f_5 (x : Record) :
    assess check_5119914f213f_5 x = .missing ↔
      x.inScope check_5119914f213f_5.office check_5119914f213f_5.matter = .yes ∧
      allocation check_5119914f213f_5 x = .yes ∧ x.performed check_5119914f213f_5.office check_5119914f213f_5.matter = .no :=
  missing_iff _ _
example : tests check_5119914f213f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第三十八条（节选）　旗县级以上人民政府水行政主管部门负责对水土保持情况进行监督检查。
直接负责事项
-/
def check_5119914f213f_38 : Rule := ⟨.direct, "旗县级以上人民政府水行政主管部门", "对水土保持情况进行监督检查"⟩
theorem rule_5119914f213f_38 (x : Record) :
    assess check_5119914f213f_38 x = .missing ↔
      x.inScope check_5119914f213f_38.office check_5119914f213f_38.matter = .yes ∧
      allocation check_5119914f213f_38 x = .yes ∧ x.performed check_5119914f213f_38.office check_5119914f213f_38.matter = .no :=
  missing_iff _ _
example : tests check_5119914f213f_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第十条（节选）　旗县级以上人民政府财政、发展改革、自然资源、工业和信息化、住房城乡建设、水行政、农牧、卫生健康等部门在各自的职责范围内对水污染防治实施监督管理。
职责分工事项
-/
def check_1e405dbf05f4_10 : Rule := ⟨.allocated, "旗县级以上人民政府财政、发展改革、自然资源、工业和信息化、住房城乡建设、水行政、农牧、卫生健康等部门", "对水污染防治实施监督管理"⟩
theorem rule_1e405dbf05f4_10 (x : Record) :
    assess check_1e405dbf05f4_10 x = .missing ↔
      x.inScope check_1e405dbf05f4_10.office check_1e405dbf05f4_10.matter = .yes ∧
      allocation check_1e405dbf05f4_10 x = .yes ∧ x.performed check_1e405dbf05f4_10.office check_1e405dbf05f4_10.matter = .no :=
  missing_iff _ _
example : tests check_1e405dbf05f4_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三十四条（节选）　旗县级以上人民政府测绘行政主管部门负责测绘成果质量监督管理。
直接负责事项
-/
def check_4b2772e0d3f8_34 : Rule := ⟨.direct, "旗县级以上人民政府测绘行政主管部门", "测绘成果质量监督管理"⟩
theorem rule_4b2772e0d3f8_34 (x : Record) :
    assess check_4b2772e0d3f8_34 x = .missing ↔
      x.inScope check_4b2772e0d3f8_34.office check_4b2772e0d3f8_34.matter = .yes ∧
      allocation check_4b2772e0d3f8_34 x = .yes ∧ x.performed check_4b2772e0d3f8_34.office check_4b2772e0d3f8_34.matter = .no :=
  missing_iff _ _
example : tests check_4b2772e0d3f8_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第四条（节选）　旗县级以上人民政府其他有关部门应当在各自职责范围内做好消防工作。
职责分工事项
-/
def check_f1006d1b24f5_4 : Rule := ⟨.allocated, "旗县级以上人民政府其他有关部门", "做好消防工作"⟩
theorem rule_f1006d1b24f5_4 (x : Record) :
    assess check_f1006d1b24f5_4 x = .missing ↔
      x.inScope check_f1006d1b24f5_4.office check_f1006d1b24f5_4.matter = .yes ∧
      allocation check_f1006d1b24f5_4 x = .yes ∧ x.performed check_f1006d1b24f5_4.office check_f1006d1b24f5_4.matter = .no :=
  missing_iff _ _
example : tests check_f1006d1b24f5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第五条（节选）　自然资源主管部门负责湿地资源调查评价、确权登记等工作。
直接负责事项
-/
def check_a1bf5b9fc344_5 : Rule := ⟨.direct, "自然资源主管部门", "湿地资源调查评价、确权登记等工作"⟩
theorem rule_a1bf5b9fc344_5 (x : Record) :
    assess check_a1bf5b9fc344_5 x = .missing ↔
      x.inScope check_a1bf5b9fc344_5.office check_a1bf5b9fc344_5.matter = .yes ∧
      allocation check_a1bf5b9fc344_5 x = .yes ∧ x.performed check_a1bf5b9fc344_5.office check_a1bf5b9fc344_5.matter = .no :=
  missing_iff _ _
example : tests check_a1bf5b9fc344_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第六条（节选）　旗县级以上人民政府煤炭管理部门负责本行政区域内煤炭行业的监督管理。
直接负责事项
-/
def check_907ec407a9dd_6 : Rule := ⟨.direct, "旗县级以上人民政府煤炭管理部门", "本行政区域内煤炭行业的监督管理"⟩
theorem rule_907ec407a9dd_6 (x : Record) :
    assess check_907ec407a9dd_6 x = .missing ↔
      x.inScope check_907ec407a9dd_6.office check_907ec407a9dd_6.matter = .yes ∧
      allocation check_907ec407a9dd_6 x = .yes ∧ x.performed check_907ec407a9dd_6.office check_907ec407a9dd_6.matter = .no :=
  missing_iff _ _
example : tests check_907ec407a9dd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第七条（节选）　盟行政公署、设区的市人民政府煤炭管理部门负责编制煤炭矿区总体规划。
直接负责事项
-/
def check_907ec407a9dd_7 : Rule := ⟨.direct, "盟行政公署、设区的市人民政府煤炭管理部门", "编制煤炭矿区总体规划"⟩
theorem rule_907ec407a9dd_7 (x : Record) :
    assess check_907ec407a9dd_7 x = .missing ↔
      x.inScope check_907ec407a9dd_7.office check_907ec407a9dd_7.matter = .yes ∧
      allocation check_907ec407a9dd_7 x = .yes ∧ x.performed check_907ec407a9dd_7.office check_907ec407a9dd_7.matter = .no :=
  missing_iff _ _
example : tests check_907ec407a9dd_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第五条（节选）　旗县级以上人民政府燃气管理部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_ef5ac17367ca_5 : Rule := ⟨.direct, "旗县级以上人民政府燃气管理部门", "本行政区域内的燃气管理工作"⟩
theorem rule_ef5ac17367ca_5 (x : Record) :
    assess check_ef5ac17367ca_5 x = .missing ↔
      x.inScope check_ef5ac17367ca_5.office check_ef5ac17367ca_5.matter = .yes ∧
      allocation check_ef5ac17367ca_5 x = .yes ∧ x.performed check_ef5ac17367ca_5.office check_ef5ac17367ca_5.matter = .no :=
  missing_iff _ _
example : tests check_ef5ac17367ca_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第七条（节选）　旗县级以上人民政府卫生健康主管部门负责本行政区域内爱国卫生工作的组织协调和监督管理。
直接负责事项
-/
def check_4cac192cc90b_7 : Rule := ⟨.direct, "旗县级以上人民政府卫生健康主管部门", "本行政区域内爱国卫生工作的组织协调和监督管理"⟩
theorem rule_4cac192cc90b_7 (x : Record) :
    assess check_4cac192cc90b_7 x = .missing ↔
      x.inScope check_4cac192cc90b_7.office check_4cac192cc90b_7.matter = .yes ∧
      allocation check_4cac192cc90b_7 x = .yes ∧ x.performed check_4cac192cc90b_7.office check_4cac192cc90b_7.matter = .no :=
  missing_iff _ _
example : tests check_4cac192cc90b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六条（节选）　旗县级以上人民政府物业行政主管部门负责本行政区域内物业服务活动的监督管理工作。
直接负责事项
-/
def check_3a4804a65aff_6 : Rule := ⟨.direct, "旗县级以上人民政府物业行政主管部门", "本行政区域内物业服务活动的监督管理工作"⟩
theorem rule_3a4804a65aff_6 (x : Record) :
    assess check_3a4804a65aff_6 x = .missing ↔
      x.inScope check_3a4804a65aff_6.office check_3a4804a65aff_6.matter = .yes ∧
      allocation check_3a4804a65aff_6 x = .yes ∧ x.performed check_3a4804a65aff_6.office check_3a4804a65aff_6.matter = .no :=
  missing_iff _ _
example : tests check_3a4804a65aff_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四条（节选）　旗县级以上人民政府特种设备安全监督管理部门负责本行政区域内的特种设备安全监察工作。
直接负责事项
-/
def check_9e1afc177b30_4 : Rule := ⟨.direct, "旗县级以上人民政府特种设备安全监督管理部门", "本行政区域内的特种设备安全监察工作"⟩
theorem rule_9e1afc177b30_4 (x : Record) :
    assess check_9e1afc177b30_4 x = .missing ↔
      x.inScope check_9e1afc177b30_4.office check_9e1afc177b30_4.matter = .yes ∧
      allocation check_9e1afc177b30_4 x = .yes ∧ x.performed check_9e1afc177b30_4.office check_9e1afc177b30_4.matter = .no :=
  missing_iff _ _
example : tests check_9e1afc177b30_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第五条（节选）　自治区电信管理机构负责本行政区域内电信设施建设和保护的组织协调、监督管理工作。
直接负责事项
-/
def check_4ec95f7c3ceb_5 : Rule := ⟨.direct, "自治区电信管理机构", "本行政区域内电信设施建设和保护的组织协调、监督管理工作"⟩
theorem rule_4ec95f7c3ceb_5 (x : Record) :
    assess check_4ec95f7c3ceb_5 x = .missing ↔
      x.inScope check_4ec95f7c3ceb_5.office check_4ec95f7c3ceb_5.matter = .yes ∧
      allocation check_4ec95f7c3ceb_5 x = .yes ∧ x.performed check_4ec95f7c3ceb_5.office check_4ec95f7c3ceb_5.matter = .no :=
  missing_iff _ _
example : tests check_4ec95f7c3ceb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第三条（节选）　各级公安部门、司法机关负责依法查处破坏电力设施或者哄抢、盗窃电力设施器材的案件。
直接负责事项
-/
def check_cf1ce8b61574_3 : Rule := ⟨.direct, "各级公安部门、司法机关", "依法查处破坏电力设施或者哄抢、盗窃电力设施器材的案件"⟩
theorem rule_cf1ce8b61574_3 (x : Record) :
    assess check_cf1ce8b61574_3 x = .missing ↔
      x.inScope check_cf1ce8b61574_3.office check_cf1ce8b61574_3.matter = .yes ∧
      allocation check_cf1ce8b61574_3 x = .yes ∧ x.performed check_cf1ce8b61574_3.office check_cf1ce8b61574_3.matter = .no :=
  missing_iff _ _
example : tests check_cf1ce8b61574_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第五条（节选）　旗县级以上人民政府公安机关交通管理部门负责电动自行车的登记和道路交通安全管理工作。
直接负责事项
-/
def check_9139632c2e46_5 : Rule := ⟨.direct, "旗县级以上人民政府公安机关交通管理部门", "电动自行车的登记和道路交通安全管理工作"⟩
theorem rule_9139632c2e46_5 (x : Record) :
    assess check_9139632c2e46_5 x = .missing ↔
      x.inScope check_9139632c2e46_5.office check_9139632c2e46_5.matter = .yes ∧
      allocation check_9139632c2e46_5 x = .yes ∧ x.performed check_9139632c2e46_5.office check_9139632c2e46_5.matter = .no :=
  missing_iff _ _
example : tests check_9139632c2e46_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第六条（节选）　旗县级以上人民政府农牧主管部门负责本行政区域内畜禽屠宰活动的监督管理。
直接负责事项
-/
def check_d307f81e550e_6 : Rule := ⟨.direct, "旗县级以上人民政府农牧主管部门", "本行政区域内畜禽屠宰活动的监督管理"⟩
theorem rule_d307f81e550e_6 (x : Record) :
    assess check_d307f81e550e_6 x = .missing ↔
      x.inScope check_d307f81e550e_6.office check_d307f81e550e_6.matter = .yes ∧
      allocation check_d307f81e550e_6 x = .yes ∧ x.performed check_d307f81e550e_6.office check_d307f81e550e_6.matter = .no :=
  missing_iff _ _
example : tests check_d307f81e550e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第七条（节选）　其他行政部门按照各自的职责范围，负责有关的科普工作。
职责分工事项
-/
def check_f6e0eb5eba3b_7 : Rule := ⟨.allocated, "其他行政部门", "负责有关的科普工作"⟩
theorem rule_f6e0eb5eba3b_7 (x : Record) :
    assess check_f6e0eb5eba3b_7 x = .missing ↔
      x.inScope check_f6e0eb5eba3b_7.office check_f6e0eb5eba3b_7.matter = .yes ∧
      allocation check_f6e0eb5eba3b_7 x = .yes ∧ x.performed check_f6e0eb5eba3b_7.office check_f6e0eb5eba3b_7.matter = .no :=
  missing_iff _ _
example : tests check_f6e0eb5eba3b_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第六条（节选）　旗县级以上人民政府科学技术行政部门负责本行政区域科学技术进步工作的统筹协调、服务保障和监督实施。
直接负责事项
-/
def check_455e1f8db19a_6 : Rule := ⟨.direct, "旗县级以上人民政府科学技术行政部门", "本行政区域科学技术进步工作的统筹协调、服务保障和监督实施"⟩
theorem rule_455e1f8db19a_6 (x : Record) :
    assess check_455e1f8db19a_6 x = .missing ↔
      x.inScope check_455e1f8db19a_6.office check_455e1f8db19a_6.matter = .yes ∧
      allocation check_455e1f8db19a_6 x = .yes ∧ x.performed check_455e1f8db19a_6.office check_455e1f8db19a_6.matter = .no :=
  missing_iff _ _
example : tests check_455e1f8db19a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第六条（节选）　各级人民政府负责本行政区域内筑牢祖国北疆安全稳定屏障工作。
直接负责事项
-/
def check_18b607b76238_6 : Rule := ⟨.direct, "各级人民政府", "本行政区域内筑牢祖国北疆安全稳定屏障工作"⟩
theorem rule_18b607b76238_6 (x : Record) :
    assess check_18b607b76238_6 x = .missing ↔
      x.inScope check_18b607b76238_6.office check_18b607b76238_6.matter = .yes ∧
      allocation check_18b607b76238_6 x = .yes ∧ x.performed check_18b607b76238_6.office check_18b607b76238_6.matter = .no :=
  missing_iff _ _
example : tests check_18b607b76238_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第四条（节选）　旗县级以上人民政府卫生健康行政部门负责本行政区域的精神卫生工作。
直接负责事项
-/
def check_b498fa8ea938_4 : Rule := ⟨.direct, "旗县级以上人民政府卫生健康行政部门", "本行政区域的精神卫生工作"⟩
theorem rule_b498fa8ea938_4 (x : Record) :
    assess check_b498fa8ea938_4 x = .missing ↔
      x.inScope check_b498fa8ea938_4.office check_b498fa8ea938_4.matter = .yes ∧
      allocation check_b498fa8ea938_4 x = .yes ∧ x.performed check_b498fa8ea938_4.office check_b498fa8ea938_4.matter = .no :=
  missing_iff _ _
example : tests check_b498fa8ea938_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第七条（节选）　旗县级以上人民政府老龄工作机构负责组织、协调、指导、督促、检查有关部门做好老年人权益保障工作。
直接负责事项
-/
def check_bbafc62abd6b_7 : Rule := ⟨.direct, "旗县级以上人民政府老龄工作机构", "组织、协调、指导、督促、检查有关部门做好老年人权益保障工作"⟩
theorem rule_bbafc62abd6b_7 (x : Record) :
    assess check_bbafc62abd6b_7 x = .missing ↔
      x.inScope check_bbafc62abd6b_7.office check_bbafc62abd6b_7.matter = .yes ∧
      allocation check_bbafc62abd6b_7 x = .yes ∧ x.performed check_bbafc62abd6b_7.office check_bbafc62abd6b_7.matter = .no :=
  missing_iff _ _
example : tests check_bbafc62abd6b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第五条（节选）　旗县级以上人民政府农牧行政主管部门负责促进肉业高质量发展的组织实施工作。
直接负责事项
-/
def check_8c196b277867_5 : Rule := ⟨.direct, "旗县级以上人民政府农牧行政主管部门", "促进肉业高质量发展的组织实施工作"⟩
theorem rule_8c196b277867_5 (x : Record) :
    assess check_8c196b277867_5 x = .missing ↔
      x.inScope check_8c196b277867_5.office check_8c196b277867_5.matter = .yes ∧
      allocation check_8c196b277867_5 x = .yes ∧ x.performed check_8c196b277867_5.office check_8c196b277867_5.matter = .no :=
  missing_iff _ _
example : tests check_8c196b277867_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第六条（节选）　住房和城乡建设主管部门负责指导城镇节水有关工作。
直接负责事项
-/
def check_ca4ab8dafed7_6 : Rule := ⟨.direct, "住房和城乡建设主管部门", "指导城镇节水有关工作"⟩
theorem rule_ca4ab8dafed7_6 (x : Record) :
    assess check_ca4ab8dafed7_6 x = .missing ↔
      x.inScope check_ca4ab8dafed7_6.office check_ca4ab8dafed7_6.matter = .yes ∧
      allocation check_ca4ab8dafed7_6 x = .yes ∧ x.performed check_ca4ab8dafed7_6.office check_ca4ab8dafed7_6.matter = .no :=
  missing_iff _ _
example : tests check_ca4ab8dafed7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第五条（节选）　旗县级以上人民政府草原行政主管部门负责本行政区域内的草原保护和管理工作。
直接负责事项
-/
def check_0a9b6a3c3d84_5 : Rule := ⟨.direct, "旗县级以上人民政府草原行政主管部门", "本行政区域内的草原保护和管理工作"⟩
theorem rule_0a9b6a3c3d84_5 (x : Record) :
    assess check_0a9b6a3c3d84_5 x = .missing ↔
      x.inScope check_0a9b6a3c3d84_5.office check_0a9b6a3c3d84_5.matter = .yes ∧
      allocation check_0a9b6a3c3d84_5 x = .yes ∧ x.performed check_0a9b6a3c3d84_5.office check_0a9b6a3c3d84_5.matter = .no :=
  missing_iff _ _
example : tests check_0a9b6a3c3d84_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第五条（节选）　公安、民政、人事、财政、劳动保障、教育、卫生等部门应当在各自的职责范围内协助做好见义勇为人员的确认、奖励和保护工作。
职责分工事项
-/
def check_3e34661575be_5 : Rule := ⟨.allocated, "公安、民政、人事、财政、劳动保障、教育、卫生等部门", "协助做好见义勇为人员的确认、奖励和保护工作"⟩
theorem rule_3e34661575be_5 (x : Record) :
    assess check_3e34661575be_5 x = .missing ↔
      x.inScope check_3e34661575be_5.office check_3e34661575be_5.matter = .yes ∧
      allocation check_3e34661575be_5 x = .yes ∧ x.performed check_3e34661575be_5.office check_3e34661575be_5.matter = .no :=
  missing_iff _ _
example : tests check_3e34661575be_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第三条（节选）　旗县级以上人民政府交通运输主管部门负责组织领导本行政区域的道路运输管理工作。
直接负责事项
-/
def check_71cb0ec0684f_3 : Rule := ⟨.direct, "旗县级以上人民政府交通运输主管部门", "组织领导本行政区域的道路运输管理工作"⟩
theorem rule_71cb0ec0684f_3 (x : Record) :
    assess check_71cb0ec0684f_3 x = .missing ↔
      x.inScope check_71cb0ec0684f_3.office check_71cb0ec0684f_3.matter = .yes ∧
      allocation check_71cb0ec0684f_3 x = .yes ∧ x.performed check_71cb0ec0684f_3.office check_71cb0ec0684f_3.matter = .no :=
  missing_iff _ _
example : tests check_71cb0ec0684f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第四条（节选）　自治区邮政管理部门负责对本行政区域内的邮政普遍服务和邮政市场实施监督管理。
直接负责事项
-/
def check_af706742a885_4 : Rule := ⟨.direct, "自治区邮政管理部门", "对本行政区域内的邮政普遍服务和邮政市场实施监督管理"⟩
theorem rule_af706742a885_4 (x : Record) :
    assess check_af706742a885_4 x = .missing ↔
      x.inScope check_af706742a885_4.office check_af706742a885_4.matter = .yes ∧
      allocation check_af706742a885_4 x = .yes ∧ x.performed check_af706742a885_4.office check_af706742a885_4.matter = .no :=
  missing_iff _ _
example : tests check_af706742a885_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第七条（节选）　旗县级以上人民政府人民防空主管部门负责指导、协调和监督本行政区域内重要经济目标防护管理工作。
直接负责事项
-/
def check_460ee8a1af61_7 : Rule := ⟨.direct, "旗县级以上人民政府人民防空主管部门", "指导、协调和监督本行政区域内重要经济目标防护管理工作"⟩
theorem rule_460ee8a1af61_7 (x : Record) :
    assess check_460ee8a1af61_7 x = .missing ↔
      x.inScope check_460ee8a1af61_7.office check_460ee8a1af61_7.matter = .yes ∧
      allocation check_460ee8a1af61_7 x = .yes ∧ x.performed check_460ee8a1af61_7.office check_460ee8a1af61_7.matter = .no :=
  missing_iff _ _
example : tests check_460ee8a1af61_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第六条（节选）　旗县级以上人民政府林业草原行政主管部门负责组织、协调、指导本行政区域的防沙治沙工作。
直接负责事项
-/
def check_25760ed43daa_6 : Rule := ⟨.direct, "旗县级以上人民政府林业草原行政主管部门", "组织、协调、指导本行政区域的防沙治沙工作"⟩
theorem rule_25760ed43daa_6 (x : Record) :
    assess check_25760ed43daa_6 x = .missing ↔
      x.inScope check_25760ed43daa_6.office check_25760ed43daa_6.matter = .yes ∧
      allocation check_25760ed43daa_6 x = .yes ∧ x.performed check_25760ed43daa_6.office check_25760ed43daa_6.matter = .no :=
  missing_iff _ _
example : tests check_25760ed43daa_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第六条（节选）　旗县级以上人民政府文化主管部门负责本行政区域内非物质文化遗产保护工作。
直接负责事项
-/
def check_6aff1fe5dfaf_6 : Rule := ⟨.direct, "旗县级以上人民政府文化主管部门", "本行政区域内非物质文化遗产保护工作"⟩
theorem rule_6aff1fe5dfaf_6 (x : Record) :
    assess check_6aff1fe5dfaf_6 x = .missing ↔
      x.inScope check_6aff1fe5dfaf_6.office check_6aff1fe5dfaf_6.matter = .yes ∧
      allocation check_6aff1fe5dfaf_6 x = .yes ∧ x.performed check_6aff1fe5dfaf_6.office check_6aff1fe5dfaf_6.matter = .no :=
  missing_iff _ _
example : tests check_6aff1fe5dfaf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第四十条（节选）　旗县级以上人民政府财政部门负责对本级部门和预算单位、下级人民政府财政部门预算绩效管理工作情况进行考核。
直接负责事项
-/
def check_dab818efd14d_40 : Rule := ⟨.direct, "旗县级以上人民政府财政部门", "对本级部门和预算单位、下级人民政府财政部门预算绩效管理工作情况进行考核"⟩
theorem rule_dab818efd14d_40 (x : Record) :
    assess check_dab818efd14d_40 x = .missing ↔
      x.inScope check_dab818efd14d_40.office check_dab818efd14d_40.matter = .yes ∧
      allocation check_dab818efd14d_40 x = .yes ∧ x.performed check_dab818efd14d_40.office check_dab818efd14d_40.matter = .no :=
  missing_iff _ _
example : tests check_dab818efd14d_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第四条（节选）　额济纳旗人民政府负责胡杨林的保护和管理工作。
直接负责事项
-/
def check_8a02c131fe2b_4 : Rule := ⟨.direct, "额济纳旗人民政府", "胡杨林的保护和管理工作"⟩
theorem rule_8a02c131fe2b_4 (x : Record) :
    assess check_8a02c131fe2b_4 x = .missing ↔
      x.inScope check_8a02c131fe2b_4.office check_8a02c131fe2b_4.matter = .yes ∧
      allocation check_8a02c131fe2b_4 x = .yes ∧ x.performed check_8a02c131fe2b_4.office check_8a02c131fe2b_4.matter = .no :=
  missing_iff _ _
example : tests check_8a02c131fe2b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第七条（节选）　旗县级以上人民政府食品安全监督管理部门负责食品小作坊、小餐饮店、小食杂店和食品摊贩的食品安全监督管理工作。
直接负责事项
-/
def check_0c1b0e5c5225_7 : Rule := ⟨.direct, "旗县级以上人民政府食品安全监督管理部门", "食品小作坊、小餐饮店、小食杂店和食品摊贩的食品安全监督管理工作"⟩
theorem rule_0c1b0e5c5225_7 (x : Record) :
    assess check_0c1b0e5c5225_7 x = .missing ↔
      x.inScope check_0c1b0e5c5225_7.office check_0c1b0e5c5225_7.matter = .yes ∧
      allocation check_0c1b0e5c5225_7 x = .yes ∧ x.performed check_0c1b0e5c5225_7.office check_0c1b0e5c5225_7.matter = .no :=
  missing_iff _ _
example : tests check_0c1b0e5c5225_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第六条（节选）　发展改革、科学技术、公安机关、财政、生态环境、水行政、市场监督管理、林业和草原、民政等有关部门按照各自职责，做好黑土地保护相关工作。
职责分工事项
-/
def check_25dcaf5699e7_6 : Rule := ⟨.allocated, "发展改革、科学技术、公安机关、财政、生态环境、水行政、市场监督管理、林业和草原、民政等有关部门", "做好黑土地保护相关工作"⟩
theorem rule_25dcaf5699e7_6 (x : Record) :
    assess check_25dcaf5699e7_6 x = .missing ↔
      x.inScope check_25dcaf5699e7_6.office check_25dcaf5699e7_6.matter = .yes ∧
      allocation check_25dcaf5699e7_6 x = .yes ∧ x.performed check_25dcaf5699e7_6.office check_25dcaf5699e7_6.matter = .no :=
  missing_iff _ _
example : tests check_25dcaf5699e7_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
