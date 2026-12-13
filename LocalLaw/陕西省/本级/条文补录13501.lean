import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十七条（节选）　违反本条例规定，致使学校或者教师、学生的财产权、人身权受到侵害时，受侵害单位或者受害人申请负有保护责任的行政主管部门依法履行职责，受申请的行政主管部门拒绝履行或者不予答复的，受侵害单位或者受害人，可以依照《中华人民共和国行政诉讼法》向人民法院提起诉讼。
转引依据与办理记录
-/
def check_4ad3348aae31_27 : Rule :=
  ⟨"违反本条例规定，致使学校或者教师、学生的财产权、人身权受到侵害时，受侵害单位或者受害人申请负有保护责任的行政主管部门依法履行职责，受申请的行政主管部门拒绝履行或者不予答复的，受侵害单位或者受害人，可以", "《中华人民共和国行政诉讼法》", "向人民法院提起诉讼", .direct⟩
theorem rule_4ad3348aae31_27 (e : Evidence) :
    documented check_4ad3348aae31_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_4ad3348aae31_27.matter = .yes ∧
      e.identified check_4ad3348aae31_27.basis = .yes ∧ e.fits check_4ad3348aae31_27.matter check_4ad3348aae31_27.basis = .yes ∧
      condition check_4ad3348aae31_27.mode e = true ∧ e.performed check_4ad3348aae31_27.basis check_4ad3348aae31_27.action = .yes :=
  documented_iff check_4ad3348aae31_27 e
example : tests check_4ad3348aae31_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十五条（节选）　公共信用信息工作机构按照公共信用信息技术规范征集公共信用信息，做好整理、保存、加工等工作。
转引依据与办理记录
-/
def check_dc5012fa6e24_15 : Rule :=
  ⟨"公共信用信息工作机构", "公共信用信息技术规范", "征集公共信用信息，做好整理、保存、加工等工作", .direct⟩
theorem rule_dc5012fa6e24_15 (e : Evidence) :
    documented check_dc5012fa6e24_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_dc5012fa6e24_15.matter = .yes ∧
      e.identified check_dc5012fa6e24_15.basis = .yes ∧ e.fits check_dc5012fa6e24_15.matter check_dc5012fa6e24_15.basis = .yes ∧
      condition check_dc5012fa6e24_15.mode e = true ∧ e.performed check_dc5012fa6e24_15.basis check_dc5012fa6e24_15.action = .yes :=
  documented_iff check_dc5012fa6e24_15 e
example : tests check_dc5012fa6e24_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第四十条（节选）　〔特别适用〕事业单位、社会组织信用信息的征集、披露、使用及其监督管理参照本条例执行。
参照依据与可比性记录
-/
def check_dc5012fa6e24_40 : Rule :=
  ⟨"〔特别适用〕事业单位、社会组织信用信息的征集、披露、使用及其监督管理", "本条例", "执行", .reference⟩
theorem rule_dc5012fa6e24_40 (e : Evidence) :
    documented check_dc5012fa6e24_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_dc5012fa6e24_40.matter = .yes ∧
      e.identified check_dc5012fa6e24_40.basis = .yes ∧ e.fits check_dc5012fa6e24_40.matter check_dc5012fa6e24_40.basis = .yes ∧
      condition check_dc5012fa6e24_40.mode e = true ∧ e.performed check_dc5012fa6e24_40.basis check_dc5012fa6e24_40.action = .yes :=
  documented_iff check_dc5012fa6e24_40 e
example : tests check_dc5012fa6e24_40 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第三十四条（节选）　华山风景名胜区内宗教活动场所的管理和文物古迹的保护，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_c4b4f35d218b_34 : Rule :=
  ⟨"华山风景名胜区内宗教活动场所的管理和文物古迹的保护，", "有关法律、法规", "执行", .direct⟩
theorem rule_c4b4f35d218b_34 (e : Evidence) :
    documented check_c4b4f35d218b_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_c4b4f35d218b_34.matter = .yes ∧
      e.identified check_c4b4f35d218b_34.basis = .yes ∧ e.fits check_c4b4f35d218b_34.matter check_c4b4f35d218b_34.basis = .yes ∧
      condition check_c4b4f35d218b_34.mode e = true ∧ e.performed check_c4b4f35d218b_34.basis check_c4b4f35d218b_34.action = .yes :=
  documented_iff check_c4b4f35d218b_34 e
example : tests check_c4b4f35d218b_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第十六条（节选）　由开发区管理机构直接管理的街道，其人大街道工委工作依照本条例执行。
转引依据与办理记录
-/
def check_87fbb739f86f_16 : Rule :=
  ⟨"由开发区管理机构直接管理的街道，其人大街道工委工作", "本条例", "执行", .direct⟩
theorem rule_87fbb739f86f_16 (e : Evidence) :
    documented check_87fbb739f86f_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_87fbb739f86f_16.matter = .yes ∧
      e.identified check_87fbb739f86f_16.basis = .yes ∧ e.fits check_87fbb739f86f_16.matter check_87fbb739f86f_16.basis = .yes ∧
      condition check_87fbb739f86f_16.mode e = true ∧ e.performed check_87fbb739f86f_16.basis check_87fbb739f86f_16.action = .yes :=
  documented_iff check_87fbb739f86f_16 e
example : tests check_87fbb739f86f_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第五十一条（节选）　乡镇人民政府、街道办事处及其工作人员，违反本条例规定，依照前款规定处理。
转引依据与办理记录
-/
def check_5cbe3c1717c0_51 : Rule :=
  ⟨"乡镇人民政府、街道办事处及其工作人员，违反本条例规定，", "前款规定", "处理", .direct⟩
theorem rule_5cbe3c1717c0_51 (e : Evidence) :
    documented check_5cbe3c1717c0_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_5cbe3c1717c0_51.matter = .yes ∧
      e.identified check_5cbe3c1717c0_51.basis = .yes ∧ e.fits check_5cbe3c1717c0_51.matter check_5cbe3c1717c0_51.basis = .yes ∧
      condition check_5cbe3c1717c0_51.mode e = true ∧ e.performed check_5cbe3c1717c0_51.basis check_5cbe3c1717c0_51.action = .yes :=
  documented_iff check_5cbe3c1717c0_51 e
example : tests check_5cbe3c1717c0_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第十一条（节选）　规划修订应当按照前款规定程序批准公布和备案。
转引依据与办理记录
-/
def check_370b732889c7_11 : Rule :=
  ⟨"规划修订应当", "前款规定程序", "批准公布和备案", .direct⟩
theorem rule_370b732889c7_11 (e : Evidence) :
    documented check_370b732889c7_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_370b732889c7_11.matter = .yes ∧
      e.identified check_370b732889c7_11.basis = .yes ∧ e.fits check_370b732889c7_11.matter check_370b732889c7_11.basis = .yes ∧
      condition check_370b732889c7_11.mode e = true ∧ e.performed check_370b732889c7_11.basis check_370b732889c7_11.action = .yes :=
  documented_iff check_370b732889c7_11 e
example : tests check_370b732889c7_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第十一条（节选）　可以实行有偿使用的市政公用设施，其有偿使用的项目、标准和期限，依照国家规定的管理权限和审批程序报批后执行。
转引依据与办理记录
-/
def check_791e915abcf8_11 : Rule :=
  ⟨"可以实行有偿使用的市政公用设施，其有偿使用的项目、标准和期限，", "国家规定的管理权限和审批程序", "报批后执行", .direct⟩
theorem rule_791e915abcf8_11 (e : Evidence) :
    documented check_791e915abcf8_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_791e915abcf8_11.matter = .yes ∧
      e.identified check_791e915abcf8_11.basis = .yes ∧ e.fits check_791e915abcf8_11.matter check_791e915abcf8_11.basis = .yes ∧
      condition check_791e915abcf8_11.mode e = true ∧ e.performed check_791e915abcf8_11.basis check_791e915abcf8_11.action = .yes :=
  documented_iff check_791e915abcf8_11 e
example : tests check_791e915abcf8_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第十九条（节选）　常务委员会对决算草案和预算执行情况的监督，根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《陕西省预算审查监督条例》等法律法规进行。
转引依据与办理记录
-/
def check_221747cf4789_19 : Rule :=
  ⟨"常务委员会对决算草案和预算执行情况的监督，", "《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《陕西省预算审查监督条例》等法律法规", "进行", .direct⟩
theorem rule_221747cf4789_19 (e : Evidence) :
    documented check_221747cf4789_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_221747cf4789_19.matter = .yes ∧
      e.identified check_221747cf4789_19.basis = .yes ∧ e.fits check_221747cf4789_19.matter check_221747cf4789_19.basis = .yes ∧
      condition check_221747cf4789_19.mode e = true ∧ e.performed check_221747cf4789_19.basis check_221747cf4789_19.action = .yes :=
  documented_iff check_221747cf4789_19 e
example : tests check_221747cf4789_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第五十二条（节选）　违反本办法规定的其他行为，依照《中华人民共和国工会法》和有关法律、法规规定处理。
转引依据与办理记录
-/
def check_1e5dcf0eaa52_52 : Rule :=
  ⟨"违反本办法规定的其他行为，", "《中华人民共和国工会法》和有关法律、法规规定", "处理", .direct⟩
theorem rule_1e5dcf0eaa52_52 (e : Evidence) :
    documented check_1e5dcf0eaa52_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_1e5dcf0eaa52_52.matter = .yes ∧
      e.identified check_1e5dcf0eaa52_52.basis = .yes ∧ e.fits check_1e5dcf0eaa52_52.matter check_1e5dcf0eaa52_52.basis = .yes ∧
      condition check_1e5dcf0eaa52_52.mode e = true ∧ e.performed check_1e5dcf0eaa52_52.basis check_1e5dcf0eaa52_52.action = .yes :=
  documented_iff check_1e5dcf0eaa52_52 e
example : tests check_1e5dcf0eaa52_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第六条（节选）　省、设区的市、县（市、区）以及大专院校、企事业单位依法设立的归国华侨联合会，依照其章程开展活动，维护归侨、侨眷的合法权益。
转引依据与办理记录
-/
def check_00cac4a9806e_6 : Rule :=
  ⟨"省、设区的市、县（市、区）以及大专院校、企事业单位依法设立的归国华侨联合会，", "其章程", "开展活动，维护归侨、侨眷的合法权益", .direct⟩
theorem rule_00cac4a9806e_6 (e : Evidence) :
    documented check_00cac4a9806e_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_00cac4a9806e_6.matter = .yes ∧
      e.identified check_00cac4a9806e_6.basis = .yes ∧ e.fits check_00cac4a9806e_6.matter check_00cac4a9806e_6.basis = .yes ∧
      condition check_00cac4a9806e_6.mode e = true ∧ e.performed check_00cac4a9806e_6.basis check_00cac4a9806e_6.action = .yes :=
  documented_iff check_00cac4a9806e_6 e
example : tests check_00cac4a9806e_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第七条（节选）　行业协会、商会依照法律、法规和章程，发挥协调、服务和自律作用，引导民营经济组织依法开展生产经营活动，反映民营经济组织合理诉求，依法化解纠纷、调解争议。
转引依据与办理记录
-/
def check_5824505e4a11_7 : Rule :=
  ⟨"行业协会、商会", "法律、法规和章程", "发挥协调、服务和自律作用，引导民营经济组织依法开展生产经营活动，反映民营经济组织合理诉求，依法化解纠纷、调解争议", .direct⟩
theorem rule_5824505e4a11_7 (e : Evidence) :
    documented check_5824505e4a11_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_5824505e4a11_7.matter = .yes ∧
      e.identified check_5824505e4a11_7.basis = .yes ∧ e.fits check_5824505e4a11_7.matter check_5824505e4a11_7.basis = .yes ∧
      condition check_5824505e4a11_7.mode e = true ∧ e.performed check_5824505e4a11_7.basis check_5824505e4a11_7.action = .yes :=
  documented_iff check_5824505e4a11_7 e
example : tests check_5824505e4a11_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第六十二条（节选）　违反本办法规定的其他行为，依照《中华人民共和国民营经济促进法》等法律、法规的规定给予处理。
转引依据与办理记录
-/
def check_5824505e4a11_62 : Rule :=
  ⟨"违反本办法规定的其他行为，", "《中华人民共和国民营经济促进法》等法律、法规的规定", "给予处理", .direct⟩
theorem rule_5824505e4a11_62 (e : Evidence) :
    documented check_5824505e4a11_62 e = true ↔ e.sameVersion = true ∧ e.inScope check_5824505e4a11_62.matter = .yes ∧
      e.identified check_5824505e4a11_62.basis = .yes ∧ e.fits check_5824505e4a11_62.matter check_5824505e4a11_62.basis = .yes ∧
      condition check_5824505e4a11_62.mode e = true ∧ e.performed check_5824505e4a11_62.basis check_5824505e4a11_62.action = .yes :=
  documented_iff check_5824505e4a11_62 e
example : tests check_5824505e4a11_62 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第三十七条（节选）　违反本办法规定的行为，依照《中华人民共和国粮食安全保障法》等法律、法规规定处理。
转引依据与办理记录
-/
def check_835ba899f1a9_37 : Rule :=
  ⟨"违反本办法规定的行为，", "《中华人民共和国粮食安全保障法》等法律、法规规定", "处理", .direct⟩
theorem rule_835ba899f1a9_37 (e : Evidence) :
    documented check_835ba899f1a9_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_835ba899f1a9_37.matter = .yes ∧
      e.identified check_835ba899f1a9_37.basis = .yes ∧ e.fits check_835ba899f1a9_37.matter check_835ba899f1a9_37.basis = .yes ∧
      condition check_835ba899f1a9_37.mode e = true ∧ e.performed check_835ba899f1a9_37.basis check_835ba899f1a9_37.action = .yes :=
  documented_iff check_835ba899f1a9_37 e
example : tests check_835ba899f1a9_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第七十二条（节选）　违反本办法规定的其他行为，依照《中华人民共和国老年人权益保障法》等有关法律、法规规定处理。
转引依据与办理记录
-/
def check_d8db80da7842_72 : Rule :=
  ⟨"违反本办法规定的其他行为，", "《中华人民共和国老年人权益保障法》等有关法律、法规规定", "处理", .direct⟩
theorem rule_d8db80da7842_72 (e : Evidence) :
    documented check_d8db80da7842_72 e = true ↔ e.sameVersion = true ∧ e.inScope check_d8db80da7842_72.matter = .yes ∧
      e.identified check_d8db80da7842_72.basis = .yes ∧ e.fits check_d8db80da7842_72.matter check_d8db80da7842_72.basis = .yes ∧
      condition check_d8db80da7842_72.mode e = true ∧ e.performed check_d8db80da7842_72.basis check_d8db80da7842_72.action = .yes :=
  documented_iff check_d8db80da7842_72 e
example : tests check_d8db80da7842_72 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第五十一条（节选）　违反本办法规定的其他行为，依照《中华人民共和国职业教育法》和有关法律、法规规定处理。
转引依据与办理记录
-/
def check_732fcf0854bd_51 : Rule :=
  ⟨"违反本办法规定的其他行为，", "《中华人民共和国职业教育法》和有关法律、法规规定", "处理", .direct⟩
theorem rule_732fcf0854bd_51 (e : Evidence) :
    documented check_732fcf0854bd_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_732fcf0854bd_51.matter = .yes ∧
      e.identified check_732fcf0854bd_51.basis = .yes ∧ e.fits check_732fcf0854bd_51.matter check_732fcf0854bd_51.basis = .yes ∧
      condition check_732fcf0854bd_51.mode e = true ∧ e.performed check_732fcf0854bd_51.basis check_732fcf0854bd_51.action = .yes :=
  documented_iff check_732fcf0854bd_51 e
example : tests check_732fcf0854bd_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十条（节选）　设区的市、县（市）负责建筑保护的部门对本行政区域内具有保护价值的建筑开展普查，对符合条件的按照本条例第九条第二款的规定进行重点保护建筑认定。
转引依据与办理记录
-/
def check_08393770acca_10 : Rule :=
  ⟨"设区的市、县（市）负责建筑保护的部门对本行政区域内具有保护价值的建筑开展普查，对符合条件的", "本条例第九条第二款的规定", "进行重点保护建筑认定", .direct⟩
theorem rule_08393770acca_10 (e : Evidence) :
    documented check_08393770acca_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_08393770acca_10.matter = .yes ∧
      e.identified check_08393770acca_10.basis = .yes ∧ e.fits check_08393770acca_10.matter check_08393770acca_10.basis = .yes ∧
      condition check_08393770acca_10.mode e = true ∧ e.performed check_08393770acca_10.basis check_08393770acca_10.action = .yes :=
  documented_iff check_08393770acca_10 e
example : tests check_08393770acca_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十二条（节选）　建设工程的招标投标范围及方式，依照招标投标的相关法律、法规执行。
转引依据与办理记录
-/
def check_7e62a9b07b49_22 : Rule :=
  ⟨"建设工程的招标投标范围及方式，", "招标投标的相关法律、法规", "执行", .direct⟩
theorem rule_7e62a9b07b49_22 (e : Evidence) :
    documented check_7e62a9b07b49_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_7e62a9b07b49_22.matter = .yes ∧
      e.identified check_7e62a9b07b49_22.basis = .yes ∧ e.fits check_7e62a9b07b49_22.matter check_7e62a9b07b49_22.basis = .yes ∧
      condition check_7e62a9b07b49_22.mode e = true ∧ e.performed check_7e62a9b07b49_22.basis check_7e62a9b07b49_22.action = .yes :=
  documented_iff check_7e62a9b07b49_22 e
example : tests check_7e62a9b07b49_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第四十六条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_47c4715ba7f8_46 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_47c4715ba7f8_46 (e : Evidence) :
    documented check_47c4715ba7f8_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_47c4715ba7f8_46.matter = .yes ∧
      e.identified check_47c4715ba7f8_46.basis = .yes ∧ e.fits check_47c4715ba7f8_46.matter check_47c4715ba7f8_46.basis = .yes ∧
      condition check_47c4715ba7f8_46.mode e = true ∧ e.performed check_47c4715ba7f8_46.basis check_47c4715ba7f8_46.action = .yes :=
  documented_iff check_47c4715ba7f8_46 e
example : tests check_47c4715ba7f8_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第四十二条（节选）　违反本条例规定的行为，依照《中华人民共和国森林法》等法律、法规规定处理。
转引依据与办理记录
-/
def check_d5a3e04a9e1a_42 : Rule :=
  ⟨"违反本条例规定的行为，", "《中华人民共和国森林法》等法律、法规规定", "处理", .direct⟩
theorem rule_d5a3e04a9e1a_42 (e : Evidence) :
    documented check_d5a3e04a9e1a_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5a3e04a9e1a_42.matter = .yes ∧
      e.identified check_d5a3e04a9e1a_42.basis = .yes ∧ e.fits check_d5a3e04a9e1a_42.matter check_d5a3e04a9e1a_42.basis = .yes ∧
      condition check_d5a3e04a9e1a_42.mode e = true ∧ e.performed check_d5a3e04a9e1a_42.basis check_d5a3e04a9e1a_42.action = .yes :=
  documented_iff check_d5a3e04a9e1a_42 e
example : tests check_d5a3e04a9e1a_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第五十四条（节选）　绿色建筑按照国家标准，由低到高划分为基本级、一星级、二星级、三星级四个等级。
转引依据与办理记录
-/
def check_60dc079f50f2_54 : Rule :=
  ⟨"绿色建筑", "国家标准", "由低到高划分为基本级、一星级、二星级、三星级四个等级", .direct⟩
theorem rule_60dc079f50f2_54 (e : Evidence) :
    documented check_60dc079f50f2_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_60dc079f50f2_54.matter = .yes ∧
      e.identified check_60dc079f50f2_54.basis = .yes ∧ e.fits check_60dc079f50f2_54.matter check_60dc079f50f2_54.basis = .yes ∧
      condition check_60dc079f50f2_54.mode e = true ∧ e.performed check_60dc079f50f2_54.basis check_60dc079f50f2_54.action = .yes :=
  documented_iff check_60dc079f50f2_54 e
example : tests check_60dc079f50f2_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第二十五条（节选）　违反本条例规定的行为，依照《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规规定执行。
转引依据与办理记录
-/
def check_57107dad1d56_25 : Rule :=
  ⟨"违反本条例规定的行为，", "《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规规定", "执行", .direct⟩
theorem rule_57107dad1d56_25 (e : Evidence) :
    documented check_57107dad1d56_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_57107dad1d56_25.matter = .yes ∧
      e.identified check_57107dad1d56_25.basis = .yes ∧ e.fits check_57107dad1d56_25.matter check_57107dad1d56_25.basis = .yes ∧
      condition check_57107dad1d56_25.mode e = true ∧ e.performed check_57107dad1d56_25.basis check_57107dad1d56_25.action = .yes :=
  documented_iff check_57107dad1d56_25 e
example : tests check_57107dad1d56_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第五十条（节选）　违反本条例规定的行为，依照《中华人民共和国生态环境法典》等法律、行政法规规定执行。
转引依据与办理记录
-/
def check_8c4495325ef9_50 : Rule :=
  ⟨"违反本条例规定的行为，", "《中华人民共和国生态环境法典》等法律、行政法规规定", "执行", .direct⟩
theorem rule_8c4495325ef9_50 (e : Evidence) :
    documented check_8c4495325ef9_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_8c4495325ef9_50.matter = .yes ∧
      e.identified check_8c4495325ef9_50.basis = .yes ∧ e.fits check_8c4495325ef9_50.matter check_8c4495325ef9_50.basis = .yes ∧
      condition check_8c4495325ef9_50.mode e = true ∧ e.performed check_8c4495325ef9_50.basis check_8c4495325ef9_50.action = .yes :=
  documented_iff check_8c4495325ef9_50 e
example : tests check_8c4495325ef9_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十六条（节选）　新农村民居建设和移民搬迁、灾后恢复重建等村民住宅建设以及乡村公共设施、三层以上农村村民住宅按照抗震设防要求和有关建设工程的强制性标准进行抗震设防。
转引依据与办理记录
-/
def check_0e4ea36d8450_46 : Rule :=
  ⟨"新农村民居建设和移民搬迁、灾后恢复重建等村民住宅建设以及乡村公共设施、三层以上农村村民住宅", "抗震设防要求和有关建设工程的强制性标准", "进行抗震设防", .direct⟩
theorem rule_0e4ea36d8450_46 (e : Evidence) :
    documented check_0e4ea36d8450_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_0e4ea36d8450_46.matter = .yes ∧
      e.identified check_0e4ea36d8450_46.basis = .yes ∧ e.fits check_0e4ea36d8450_46.matter check_0e4ea36d8450_46.basis = .yes ∧
      condition check_0e4ea36d8450_46.mode e = true ∧ e.performed check_0e4ea36d8450_46.basis check_0e4ea36d8450_46.action = .yes :=
  documented_iff check_0e4ea36d8450_46 e
example : tests check_0e4ea36d8450_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第四十三条（节选）　农业、渔业、畜牧业用盐按照其相关规定执行。
转引依据与办理记录
-/
def check_3dbf31db2e1d_43 : Rule :=
  ⟨"农业、渔业、畜牧业用盐", "其相关规定", "执行", .direct⟩
theorem rule_3dbf31db2e1d_43 (e : Evidence) :
    documented check_3dbf31db2e1d_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_3dbf31db2e1d_43.matter = .yes ∧
      e.identified check_3dbf31db2e1d_43.basis = .yes ∧ e.fits check_3dbf31db2e1d_43.matter check_3dbf31db2e1d_43.basis = .yes ∧
      condition check_3dbf31db2e1d_43.mode e = true ∧ e.performed check_3dbf31db2e1d_43.basis check_3dbf31db2e1d_43.action = .yes :=
  documented_iff check_3dbf31db2e1d_43 e
example : tests check_3dbf31db2e1d_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
