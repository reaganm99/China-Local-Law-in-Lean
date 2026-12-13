import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二条（节选）　代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_0e2a86c0d302_2 : Rule :=
  ⟨"代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_0e2a86c0d302_2 (e : Evidence) :
    documented check_0e2a86c0d302_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_0e2a86c0d302_2.matter = .yes ∧
      e.identified check_0e2a86c0d302_2.basis = .yes ∧ e.fits check_0e2a86c0d302_2.matter check_0e2a86c0d302_2.basis = .yes ∧
      condition check_0e2a86c0d302_2.mode e = true ∧ e.performed check_0e2a86c0d302_2.basis check_0e2a86c0d302_2.action = .yes :=
  documented_iff check_0e2a86c0d302_2 e
example : tests check_0e2a86c0d302_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第二十一条（节选）　传统建筑的所有权人或者使用权人应当按照传统村落保护发展规划的要求进行维护和修缮。
转引依据与办理记录
-/
def check_21c924dc56f4_21 : Rule :=
  ⟨"传统建筑的所有权人或者使用权人应当", "传统村落保护发展规划的要求", "进行维护和修缮", .direct⟩
theorem rule_21c924dc56f4_21 (e : Evidence) :
    documented check_21c924dc56f4_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_21c924dc56f4_21.matter = .yes ∧
      e.identified check_21c924dc56f4_21.basis = .yes ∧ e.fits check_21c924dc56f4_21.matter check_21c924dc56f4_21.basis = .yes ∧
      condition check_21c924dc56f4_21.mode e = true ∧ e.performed check_21c924dc56f4_21.basis check_21c924dc56f4_21.action = .yes :=
  documented_iff check_21c924dc56f4_21 e
example : tests check_21c924dc56f4_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第五十七条（节选）　经批准设立的其他教育机构的安全工作，参照本条例执行。
参照依据与可比性记录
-/
def check_e27fb7a7b4a1_57 : Rule :=
  ⟨"经批准设立的其他教育机构的安全工作，", "本条例", "执行", .reference⟩
theorem rule_e27fb7a7b4a1_57 (e : Evidence) :
    documented check_e27fb7a7b4a1_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_e27fb7a7b4a1_57.matter = .yes ∧
      e.identified check_e27fb7a7b4a1_57.basis = .yes ∧ e.fits check_e27fb7a7b4a1_57.matter check_e27fb7a7b4a1_57.basis = .yes ∧
      condition check_e27fb7a7b4a1_57.mode e = true ∧ e.performed check_e27fb7a7b4a1_57.basis check_e27fb7a7b4a1_57.action = .yes :=
  documented_iff check_e27fb7a7b4a1_57 e
example : tests check_e27fb7a7b4a1_57 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第四十七条（节选）　街道办事处对农村宅基地的管理职责，参照本办法有关乡（镇）人民政府职责的规定执行。
参照依据与可比性记录
-/
def check_d2a70db78af1_47 : Rule :=
  ⟨"街道办事处对农村宅基地的管理职责，", "本办法有关乡（镇）人民政府职责的规定", "执行", .reference⟩
theorem rule_d2a70db78af1_47 (e : Evidence) :
    documented check_d2a70db78af1_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_d2a70db78af1_47.matter = .yes ∧
      e.identified check_d2a70db78af1_47.basis = .yes ∧ e.fits check_d2a70db78af1_47.matter check_d2a70db78af1_47.basis = .yes ∧
      condition check_d2a70db78af1_47.mode e = true ∧ e.performed check_d2a70db78af1_47.basis check_d2a70db78af1_47.action = .yes :=
  documented_iff check_d2a70db78af1_47 e
example : tests check_d2a70db78af1_47 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第三条（节选）　本省行政区域内的归国华侨联合会，按照其章程开展活动，依法维护归侨、侨眷的合法权益。
转引依据与办理记录
-/
def check_17149e0ce26b_3 : Rule :=
  ⟨"本省行政区域内的归国华侨联合会，", "其章程", "开展活动，依法维护归侨、侨眷的合法权益", .direct⟩
theorem rule_17149e0ce26b_3 (e : Evidence) :
    documented check_17149e0ce26b_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_17149e0ce26b_3.matter = .yes ∧
      e.identified check_17149e0ce26b_3.basis = .yes ∧ e.fits check_17149e0ce26b_3.matter check_17149e0ce26b_3.basis = .yes ∧
      condition check_17149e0ce26b_3.mode e = true ∧ e.performed check_17149e0ce26b_3.basis check_17149e0ce26b_3.action = .yes :=
  documented_iff check_17149e0ce26b_3 e
example : tests check_17149e0ce26b_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第二十五条（节选）　劳动者参加前款第（四）项规定之外项目培训的，按照国家和本省有关规定享受职业培训、职业技能鉴定等补贴。
转引依据与办理记录
-/
def check_6a0607183667_25 : Rule :=
  ⟨"劳动者参加前款第（四）项规定之外项目培训的，", "国家和本省有关规定", "享受职业培训、职业技能鉴定等补贴", .direct⟩
theorem rule_6a0607183667_25 (e : Evidence) :
    documented check_6a0607183667_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_6a0607183667_25.matter = .yes ∧
      e.identified check_6a0607183667_25.basis = .yes ∧ e.fits check_6a0607183667_25.matter check_6a0607183667_25.basis = .yes ∧
      condition check_6a0607183667_25.mode e = true ∧ e.performed check_6a0607183667_25.basis check_6a0607183667_25.action = .yes :=
  documented_iff check_6a0607183667_25 e
example : tests check_6a0607183667_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第十一条（节选）　本条例第十条规定以外的建设工程，建设单位应当在项目申请前，按照有关规定报设区的市或者县（市、区）地震工作主管部门确定抗震设防要求。
转引依据与办理记录
-/
def check_638e27c35494_11 : Rule :=
  ⟨"本条例第十条规定以外的建设工程，建设单位应当在项目申请前，", "有关规定", "报设区的市或者县（市、区）地震工作主管部门确定抗震设防要求", .direct⟩
theorem rule_638e27c35494_11 (e : Evidence) :
    documented check_638e27c35494_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_638e27c35494_11.matter = .yes ∧
      e.identified check_638e27c35494_11.basis = .yes ∧ e.fits check_638e27c35494_11.matter check_638e27c35494_11.basis = .yes ∧
      condition check_638e27c35494_11.mode e = true ∧ e.performed check_638e27c35494_11.basis check_638e27c35494_11.action = .yes :=
  documented_iff check_638e27c35494_11 e
example : tests check_638e27c35494_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第十一条（节选）　业主在物业管理活动中根据法律法规规定、临时管理规约、管理规约和物业服务合同约定，享有业主权利，履行业主义务。
转引依据与办理记录
-/
def check_17b1f4937134_11 : Rule :=
  ⟨"业主在物业管理活动中", "法律法规规定、临时管理规约、管理规约和物业服务合同约定", "享有业主权利，履行业主义务", .direct⟩
theorem rule_17b1f4937134_11 (e : Evidence) :
    documented check_17b1f4937134_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_17b1f4937134_11.matter = .yes ∧
      e.identified check_17b1f4937134_11.basis = .yes ∧ e.fits check_17b1f4937134_11.matter check_17b1f4937134_11.basis = .yes ∧
      condition check_17b1f4937134_11.mode e = true ∧ e.performed check_17b1f4937134_11.basis check_17b1f4937134_11.action = .yes :=
  documented_iff check_17b1f4937134_11 e
example : tests check_17b1f4937134_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第四十二条（节选）　风景名胜区内由企业或者个人依法投资建设的景点，其门票收入按照风景名胜区管理机构与经营者签订的合同所确定的比例进行分配。
转引依据与办理记录
-/
def check_3b799e172a21_42 : Rule :=
  ⟨"风景名胜区内由企业或者个人依法投资建设的景点，其门票收入", "风景名胜区管理机构与经营者签订的合同所确定的比例", "进行分配", .direct⟩
theorem rule_3b799e172a21_42 (e : Evidence) :
    documented check_3b799e172a21_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_3b799e172a21_42.matter = .yes ∧
      e.identified check_3b799e172a21_42.basis = .yes ∧ e.fits check_3b799e172a21_42.matter check_3b799e172a21_42.basis = .yes ∧
      condition check_3b799e172a21_42.mode e = true ∧ e.performed check_3b799e172a21_42.basis check_3b799e172a21_42.action = .yes :=
  documented_iff check_3b799e172a21_42 e
example : tests check_3b799e172a21_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
