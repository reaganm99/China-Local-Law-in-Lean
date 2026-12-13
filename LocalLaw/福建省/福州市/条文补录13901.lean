import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第三十二条（节选）　市人大常委会对代表建议、批评和意见办理工作成绩显著的单位和个人给予表彰。
指定主体实际经办的核对
-/
def check_a35e949f4005_32 : Rule :=
  ⟨"市人大常委会", "市人大常委会", "对代表建议、批评和意见办理工作成绩显著的单位和个人给予表彰", .routine⟩
theorem rule_a35e949f4005_32 (e : Evidence) :
    completed check_a35e949f4005_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_a35e949f4005_32.scope = .yes ∧
    e.identity check_a35e949f4005_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a35e949f4005_32.office check_a35e949f4005_32.task = .yes ∧
    e.recorded check_a35e949f4005_32.office check_a35e949f4005_32.task = .yes ∧ routeCheck check_a35e949f4005_32.route e = .yes :=
  completed_iff check_a35e949f4005_32 e
example : tests check_a35e949f4005_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十条（节选）　代表团审议议案和报告，采取代表团全体会议或者代表小组会议的形式。
指定主体实际经办的核对
-/
def check_89354d4785b3_20 : Rule :=
  ⟨"代表团", "代表团", "审议议案和报告，采取代表团全体会议或者代表小组会议的形式", .routine⟩
theorem rule_89354d4785b3_20 (e : Evidence) :
    completed check_89354d4785b3_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_89354d4785b3_20.scope = .yes ∧
    e.identity check_89354d4785b3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89354d4785b3_20.office check_89354d4785b3_20.task = .yes ∧
    e.recorded check_89354d4785b3_20.office check_89354d4785b3_20.task = .yes ∧ routeCheck check_89354d4785b3_20.route e = .yes :=
  completed_iff check_89354d4785b3_20 e
example : tests check_89354d4785b3_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三十三条（节选）　市人民代表大会审议地方性法规案，按照《中华人民共和国立法法》和《福州市人民代表大会及其常务委员会立法条例》规定的程序进行。
指定主体实际经办的核对
-/
def check_89354d4785b3_33 : Rule :=
  ⟨"市人民代表大会", "市人民代表大会", "审议地方性法规案，按照《中华人民共和国立法法》和《福州市人民代表大会及其常务委员会立法条例》规定的程序进行", .routine⟩
theorem rule_89354d4785b3_33 (e : Evidence) :
    completed check_89354d4785b3_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_89354d4785b3_33.scope = .yes ∧
    e.identity check_89354d4785b3_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89354d4785b3_33.office check_89354d4785b3_33.task = .yes ∧
    e.recorded check_89354d4785b3_33.office check_89354d4785b3_33.task = .yes ∧ routeCheck check_89354d4785b3_33.route e = .yes :=
  completed_iff check_89354d4785b3_33 e
example : tests check_89354d4785b3_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六十三条（节选）　市人民代表大会选举的常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，通过的专门委员会成员，本市选出的省人民代表大会代表，由主席团发布市人民代表大会公告予以公布。
指定主体实际经办的核对
-/
def check_89354d4785b3_63 : Rule :=
  ⟨"市人民代表大会选举的常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，通过的专门委员会成员，本市选出的省人民代表大会代表，由", "主席团发布市人民代表大会", "公告予以公布", .routine⟩
theorem rule_89354d4785b3_63 (e : Evidence) :
    completed check_89354d4785b3_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_89354d4785b3_63.scope = .yes ∧
    e.identity check_89354d4785b3_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89354d4785b3_63.office check_89354d4785b3_63.task = .yes ∧
    e.recorded check_89354d4785b3_63.office check_89354d4785b3_63.task = .yes ∧ routeCheck check_89354d4785b3_63.route e = .yes :=
  completed_iff check_89354d4785b3_63 e
example : tests check_89354d4785b3_63 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第十九条（节选）　市、县（市、区）住房和城乡建设主管部门根据不动产登记机构提供的房产变更信息，及时变更住宅专项维修资金业主信息。
指定主体实际经办的核对
-/
def check_a7b399073dfb_19 : Rule :=
  ⟨"市、县（市、区）住房和城乡建设主管部门", "市、县（市、区）住房和城乡建设主管部门", "根据不动产登记机构提供的房产变更信息，及时变更住宅专项维修资金业主信息", .routine⟩
theorem rule_a7b399073dfb_19 (e : Evidence) :
    completed check_a7b399073dfb_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_a7b399073dfb_19.scope = .yes ∧
    e.identity check_a7b399073dfb_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a7b399073dfb_19.office check_a7b399073dfb_19.task = .yes ∧
    e.recorded check_a7b399073dfb_19.office check_a7b399073dfb_19.task = .yes ∧ routeCheck check_a7b399073dfb_19.route e = .yes :=
  completed_iff check_a7b399073dfb_19 e
example : tests check_a7b399073dfb_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第六条（节选）　新区开发和旧区改建配套建设的中学、小学、幼儿园，其选址定点和设计方案由市城乡规划主管部门会同市教育等有关部门会审确定。
指定主体共同办理的核对
-/
def check_1979440c2432_6 : Rule :=
  ⟨"新区开发和旧区改建配套建设的中学、小学、幼儿园，其选址定点和设计方案由", "市城乡规划主管部门", "会同市教育等有关部门会审确定", .coordination⟩
theorem rule_1979440c2432_6 (e : Evidence) :
    completed check_1979440c2432_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_1979440c2432_6.scope = .yes ∧
    e.identity check_1979440c2432_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1979440c2432_6.office check_1979440c2432_6.task = .yes ∧
    e.recorded check_1979440c2432_6.office check_1979440c2432_6.task = .yes ∧ routeCheck check_1979440c2432_6.route e = .yes :=
  completed_iff check_1979440c2432_6 e
example : tests check_1979440c2432_6 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第三条（节选）　本市控制吸烟工作遵循政府主导、部门监管、单位负责、公众参与的原则。
指定主体实际经办的核对
-/
def check_c628b85c2c8b_3 : Rule :=
  ⟨"本市控制吸烟工作遵循政府主导、部门监管、单位", "本市控制吸烟工作遵循政府主导、部门监管、单位", "负责、公众参与的原则", .routine⟩
theorem rule_c628b85c2c8b_3 (e : Evidence) :
    completed check_c628b85c2c8b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_c628b85c2c8b_3.scope = .yes ∧
    e.identity check_c628b85c2c8b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c628b85c2c8b_3.office check_c628b85c2c8b_3.task = .yes ∧
    e.recorded check_c628b85c2c8b_3.office check_c628b85c2c8b_3.task = .yes ∧ routeCheck check_c628b85c2c8b_3.route e = .yes :=
  completed_iff check_c628b85c2c8b_3 e
example : tests check_c628b85c2c8b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第二十二条（节选）　无主犬尸体由所在地乡镇人民政府、街道办事处组织收集，送交符合法定条件的犬只尸体无害化处理场所进行处理。
指定主体实际经办的核对
-/
def check_a9d12d9a9870_22 : Rule :=
  ⟨"无主犬尸体由", "所在地乡镇人民政府、街道办事处", "组织收集，送交符合法定条件的犬只尸体无害化处理场所进行处理", .routine⟩
theorem rule_a9d12d9a9870_22 (e : Evidence) :
    completed check_a9d12d9a9870_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_a9d12d9a9870_22.scope = .yes ∧
    e.identity check_a9d12d9a9870_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a9d12d9a9870_22.office check_a9d12d9a9870_22.task = .yes ∧
    e.recorded check_a9d12d9a9870_22.office check_a9d12d9a9870_22.task = .yes ∧ routeCheck check_a9d12d9a9870_22.route e = .yes :=
  completed_iff check_a9d12d9a9870_22 e
example : tests check_a9d12d9a9870_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二十九条（节选）　业主对车辆停放有特殊保管要求的，由业主和物业服务企业另行签订保管合同。
指定主体实际经办的核对
-/
def check_e2cc5eec283e_29 : Rule :=
  ⟨"业主对车辆停放有特殊保管要求的，由", "业主和物业服务企业", "另行签订保管合同", .routine⟩
theorem rule_e2cc5eec283e_29 (e : Evidence) :
    completed check_e2cc5eec283e_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2cc5eec283e_29.scope = .yes ∧
    e.identity check_e2cc5eec283e_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2cc5eec283e_29.office check_e2cc5eec283e_29.task = .yes ∧
    e.recorded check_e2cc5eec283e_29.office check_e2cc5eec283e_29.task = .yes ∧ routeCheck check_e2cc5eec283e_29.route e = .yes :=
  completed_iff check_e2cc5eec283e_29 e
example : tests check_e2cc5eec283e_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十一条（节选）　私营企业依法享受自主决定企业的生产销售方式、利润分配方法、企业机构设置和管理制度等权利。
指定主体实际经办的核对
-/
def check_25865606be1a_11 : Rule :=
  ⟨"私营企业", "私营企业", "依法享受自主决定企业的生产销售方式、利润分配方法、企业机构设置和管理制度等权利", .routine⟩
theorem rule_25865606be1a_11 (e : Evidence) :
    completed check_25865606be1a_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_25865606be1a_11.scope = .yes ∧
    e.identity check_25865606be1a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25865606be1a_11.office check_25865606be1a_11.task = .yes ∧
    e.recorded check_25865606be1a_11.office check_25865606be1a_11.task = .yes ∧ routeCheck check_25865606be1a_11.route e = .yes :=
  completed_iff check_25865606be1a_11 e
example : tests check_25865606be1a_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第五条（节选）　除四害实行政府组织、分级管理、部门协作、单位负责、全民参与的原则。
指定主体实际经办的核对
-/
def check_d4bce5fd1a53_5 : Rule :=
  ⟨"除四害实行政府组织、分级管理、部门协作、单位", "除四害实行政府组织、分级管理、部门协作、单位", "负责、全民参与的原则", .routine⟩
theorem rule_d4bce5fd1a53_5 (e : Evidence) :
    completed check_d4bce5fd1a53_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4bce5fd1a53_5.scope = .yes ∧
    e.identity check_d4bce5fd1a53_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4bce5fd1a53_5.office check_d4bce5fd1a53_5.task = .yes ∧
    e.recorded check_d4bce5fd1a53_5.office check_d4bce5fd1a53_5.task = .yes ∧ routeCheck check_d4bce5fd1a53_5.route e = .yes :=
  completed_iff check_d4bce5fd1a53_5 e
example : tests check_d4bce5fd1a53_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第三条（节选）　市、县(市)人民政府电力行政管理部门负责本行政区域内的供用电监督管理，预防和查处窃电行为。
指定主体实际经办的核对
-/
def check_3bb53ac0bd19_3 : Rule :=
  ⟨"市、县(市)人民政府电力行政管理部门", "市、县(市)人民政府电力行政管理部门", "负责本行政区域内的供用电监督管理，预防和查处窃电行为", .routine⟩
theorem rule_3bb53ac0bd19_3 (e : Evidence) :
    completed check_3bb53ac0bd19_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_3bb53ac0bd19_3.scope = .yes ∧
    e.identity check_3bb53ac0bd19_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3bb53ac0bd19_3.office check_3bb53ac0bd19_3.task = .yes ∧
    e.recorded check_3bb53ac0bd19_3.office check_3bb53ac0bd19_3.task = .yes ∧ routeCheck check_3bb53ac0bd19_3.route e = .yes :=
  completed_iff check_3bb53ac0bd19_3 e
example : tests check_3bb53ac0bd19_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
