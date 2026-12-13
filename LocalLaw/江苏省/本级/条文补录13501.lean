import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第五十四条（节选）　常务委员会补选全国人民代表大会代表，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和省有关地方性法规规定的程序进行。
转引依据与办理记录
-/
def check_4ed353778875_54 : Rule :=
  ⟨"常务委员会补选全国人民代表大会代表，", "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和省有关地方性法规规定的程序", "进行", .direct⟩
theorem rule_4ed353778875_54 (e : Evidence) :
    documented check_4ed353778875_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_4ed353778875_54.matter = .yes ∧
      e.identified check_4ed353778875_54.basis = .yes ∧ e.fits check_4ed353778875_54.matter check_4ed353778875_54.basis = .yes ∧
      condition check_4ed353778875_54.mode e = true ∧ e.performed check_4ed353778875_54.basis check_4ed353778875_54.action = .yes :=
  documented_iff check_4ed353778875_54 e
example : tests check_4ed353778875_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第十八条（节选）　本省按照长江三角洲区域一体化发展、长江经济带发展等国家战略要求，依托长江三角洲区域工作协作机制等，协同推进重点领域对外开放，加强外商投资工作的跨省域合作，增强开放联动效应，引导外商投资产业合理布局。
转引依据与办理记录
-/
def check_1c670f310d5c_18 : Rule :=
  ⟨"本省", "长江三角洲区域一体化发展、长江经济带发展等国家战略要求", "依托长江三角洲区域工作协作机制等，协同推进重点领域对外开放，加强外商投资工作的跨省域合作，增强开放联动效应，引导外商投资产业合理布局", .direct⟩
theorem rule_1c670f310d5c_18 (e : Evidence) :
    documented check_1c670f310d5c_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_1c670f310d5c_18.matter = .yes ∧
      e.identified check_1c670f310d5c_18.basis = .yes ∧ e.fits check_1c670f310d5c_18.matter check_1c670f310d5c_18.basis = .yes ∧
      condition check_1c670f310d5c_18.mode e = true ∧ e.performed check_1c670f310d5c_18.basis check_1c670f310d5c_18.action = .yes :=
  documented_iff check_1c670f310d5c_18 e
example : tests check_1c670f310d5c_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第三十一条（节选）　公证协会依据章程制定行业自律规范，提供业务咨询和培训，协助办理公证执业责任保险，组织办证质量检查和评定，处理投诉事项，实施行业奖惩，维护行业合法权益。
转引依据与办理记录
-/
def check_0b7b3c3720a4_31 : Rule :=
  ⟨"公证协会", "章程制定行业自律规范", "提供业务咨询和培训，协助办理公证执业责任保险，组织办证质量检查和评定，处理投诉事项，实施行业奖惩，维护行业合法权益", .direct⟩
theorem rule_0b7b3c3720a4_31 (e : Evidence) :
    documented check_0b7b3c3720a4_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_0b7b3c3720a4_31.matter = .yes ∧
      e.identified check_0b7b3c3720a4_31.basis = .yes ∧ e.fits check_0b7b3c3720a4_31.matter check_0b7b3c3720a4_31.basis = .yes ∧
      condition check_0b7b3c3720a4_31.mode e = true ∧ e.performed check_0b7b3c3720a4_31.basis check_0b7b3c3720a4_31.action = .yes :=
  documented_iff check_0b7b3c3720a4_31 e
example : tests check_0b7b3c3720a4_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第四十七条（节选）　经批准收回国有农用地，参照征收农民集体所有同类土地的标准予以补偿。
参照依据与可比性记录
-/
def check_9ab3ca9b6267_47 : Rule :=
  ⟨"经批准收回国有农用地，", "征收农民集体所有同类土地的标准", "予以补偿", .reference⟩
theorem rule_9ab3ca9b6267_47 (e : Evidence) :
    documented check_9ab3ca9b6267_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ab3ca9b6267_47.matter = .yes ∧
      e.identified check_9ab3ca9b6267_47.basis = .yes ∧ e.fits check_9ab3ca9b6267_47.matter check_9ab3ca9b6267_47.basis = .yes ∧
      condition check_9ab3ca9b6267_47.mode e = true ∧ e.performed check_9ab3ca9b6267_47.basis check_9ab3ca9b6267_47.action = .yes :=
  documented_iff check_9ab3ca9b6267_47 e
example : tests check_9ab3ca9b6267_47 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第六十三条（节选）　前款第（二）项、第（三）项所列行为同时违反有关民防法律、法规规定的，按照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_29cc7912d1b1_63 : Rule :=
  ⟨"前款第（二）项、第（三）项所列行为同时违反有关民防法律、法规规定的，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_29cc7912d1b1_63 (e : Evidence) :
    documented check_29cc7912d1b1_63 e = true ↔ e.sameVersion = true ∧ e.inScope check_29cc7912d1b1_63.matter = .yes ∧
      e.identified check_29cc7912d1b1_63.basis = .yes ∧ e.fits check_29cc7912d1b1_63.matter check_29cc7912d1b1_63.basis = .yes ∧
      condition check_29cc7912d1b1_63.mode e = true ∧ e.performed check_29cc7912d1b1_63.basis check_29cc7912d1b1_63.action = .yes :=
  documented_iff check_29cc7912d1b1_63 e
example : tests check_29cc7912d1b1_63 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第十五条（节选）　本省实施初中毕业升学体育考试，按照国家和省规定的比例将中考体育成绩计入总分。
转引依据与办理记录
-/
def check_13606added3b_15 : Rule :=
  ⟨"本省实施初中毕业升学体育考试，", "国家和省规定的比例", "将中考体育成绩计入总分", .direct⟩
theorem rule_13606added3b_15 (e : Evidence) :
    documented check_13606added3b_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_13606added3b_15.matter = .yes ∧
      e.identified check_13606added3b_15.basis = .yes ∧ e.fits check_13606added3b_15.matter check_13606added3b_15.basis = .yes ∧
      condition check_13606added3b_15.mode e = true ∧ e.performed check_13606added3b_15.basis check_13606added3b_15.action = .yes :=
  documented_iff check_13606added3b_15 e
example : tests check_13606added3b_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十七条（节选）　归侨、侨眷职工（包括离休、退休职工）出境探望定居境外的父母、配偶和子女，归侨职工在父母去世后出境探望定居境外的兄弟姐妹，归侨、侨眷会见从境外回来的亲属，其假期和工资、旅费待遇，按照国家和本省有关规定执行。
转引依据与办理记录
-/
def check_1b8f62231854_17 : Rule :=
  ⟨"归侨、侨眷职工（包括离休、退休职工）出境探望定居境外的父母、配偶和子女，归侨职工在父母去世后出境探望定居境外的兄弟姐妹，归侨、侨眷会见从境外回来的亲属，其假期和工资、旅费待遇，", "国家和本省有关规定", "执行", .direct⟩
theorem rule_1b8f62231854_17 (e : Evidence) :
    documented check_1b8f62231854_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_1b8f62231854_17.matter = .yes ∧
      e.identified check_1b8f62231854_17.basis = .yes ∧ e.fits check_1b8f62231854_17.matter check_1b8f62231854_17.basis = .yes ∧
      condition check_1b8f62231854_17.mode e = true ∧ e.performed check_1b8f62231854_17.basis check_1b8f62231854_17.action = .yes :=
  documented_iff check_1b8f62231854_17 e
example : tests check_1b8f62231854_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三十八条（节选）　城市规划区的绿化管理，按照有关法律、法规执行。
转引依据与办理记录
-/
def check_00d744c7fbe9_38 : Rule :=
  ⟨"城市规划区的绿化管理，", "有关法律、法规", "执行", .direct⟩
theorem rule_00d744c7fbe9_38 (e : Evidence) :
    documented check_00d744c7fbe9_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_00d744c7fbe9_38.matter = .yes ∧
      e.identified check_00d744c7fbe9_38.basis = .yes ∧ e.fits check_00d744c7fbe9_38.matter check_00d744c7fbe9_38.basis = .yes ∧
      condition check_00d744c7fbe9_38.mode e = true ∧ e.performed check_00d744c7fbe9_38.basis check_00d744c7fbe9_38.action = .yes :=
  documented_iff check_00d744c7fbe9_38 e
example : tests check_00d744c7fbe9_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第七条（节选）　行业协会商会依照法律、法规和章程，发挥协调和自律作用，及时反映行业诉求，提供信息咨询、宣传培训、市场拓展、权益保护等服务，依法化解纠纷、调解争议，引导、规范民营经济组织依法竞争，维护市场竞争秩序。
转引依据与办理记录
-/
def check_4db926376db4_7 : Rule :=
  ⟨"行业协会商会", "法律、法规和章程", "发挥协调和自律作用，及时反映行业诉求，提供信息咨询、宣传培训、市场拓展、权益保护等服务，依法化解纠纷、调解争议，引导、规范民营经济组织依法竞争，维护市场竞争秩序", .direct⟩
theorem rule_4db926376db4_7 (e : Evidence) :
    documented check_4db926376db4_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_4db926376db4_7.matter = .yes ∧
      e.identified check_4db926376db4_7.basis = .yes ∧ e.fits check_4db926376db4_7.matter check_4db926376db4_7.basis = .yes ∧
      condition check_4db926376db4_7.mode e = true ∧ e.performed check_4db926376db4_7.basis check_4db926376db4_7.action = .yes :=
  documented_iff check_4db926376db4_7 e
example : tests check_4db926376db4_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第十二条（节选）　新建住宅建筑区划内业主专有部分以外燃气设施的建设，建设单位与管道燃气经营企业就组织燃气设施建设签订合同的，相关费用按照价格主管部门核定的标准执行。
转引依据与办理记录
-/
def check_bd58f25bb91e_12 : Rule :=
  ⟨"新建住宅建筑区划内业主专有部分以外燃气设施的建设，建设单位与管道燃气经营企业就组织燃气设施建设签订合同的，相关费用", "价格主管部门核定的标准", "执行", .direct⟩
theorem rule_bd58f25bb91e_12 (e : Evidence) :
    documented check_bd58f25bb91e_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_bd58f25bb91e_12.matter = .yes ∧
      e.identified check_bd58f25bb91e_12.basis = .yes ∧ e.fits check_bd58f25bb91e_12.matter check_bd58f25bb91e_12.basis = .yes ∧
      condition check_bd58f25bb91e_12.mode e = true ∧ e.performed check_bd58f25bb91e_12.basis check_bd58f25bb91e_12.action = .yes :=
  documented_iff check_bd58f25bb91e_12 e
example : tests check_bd58f25bb91e_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第六十三条（节选）　乡镇（街道）、村（社区）承担社会保险服务工作的机构，参照社会保险经办机构相关规定执行。
参照依据与可比性记录
-/
def check_c4ffbea6240c_63 : Rule :=
  ⟨"乡镇（街道）、村（社区）承担社会保险服务工作的机构，", "社会保险经办机构相关规定", "执行", .reference⟩
theorem rule_c4ffbea6240c_63 (e : Evidence) :
    documented check_c4ffbea6240c_63 e = true ↔ e.sameVersion = true ∧ e.inScope check_c4ffbea6240c_63.matter = .yes ∧
      e.identified check_c4ffbea6240c_63.basis = .yes ∧ e.fits check_c4ffbea6240c_63.matter check_c4ffbea6240c_63.basis = .yes ∧
      condition check_c4ffbea6240c_63.mode e = true ∧ e.performed check_c4ffbea6240c_63.basis check_c4ffbea6240c_63.action = .yes :=
  documented_iff check_c4ffbea6240c_63 e
example : tests check_c4ffbea6240c_63 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
