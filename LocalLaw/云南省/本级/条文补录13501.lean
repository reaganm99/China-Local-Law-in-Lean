import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第六条（节选）　重大事项应当以议案或者报告的形式提出，其提出和审议的程序按照《云南省人民代表大会常务委员会议事规则》规定的程序办理。
转引依据与办理记录
-/
def check_0669701bbd59_6 : Rule :=
  ⟨"重大事项应当以议案或者报告的形式提出，其提出和审议的程序", "《云南省人民代表大会常务委员会议事规则》规定的程序", "办理", .direct⟩
theorem rule_0669701bbd59_6 (e : Evidence) :
    documented check_0669701bbd59_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_0669701bbd59_6.matter = .yes ∧
      e.identified check_0669701bbd59_6.basis = .yes ∧ e.fits check_0669701bbd59_6.matter check_0669701bbd59_6.basis = .yes ∧
      condition check_0669701bbd59_6.mode e = true ∧ e.performed check_0669701bbd59_6.basis check_0669701bbd59_6.action = .yes :=
  documented_iff check_0669701bbd59_6 e
example : tests check_0669701bbd59_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_b8a7c30951b7_2 : Rule :=
  ⟨"省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_b8a7c30951b7_2 (e : Evidence) :
    documented check_b8a7c30951b7_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_b8a7c30951b7_2.matter = .yes ∧
      e.identified check_b8a7c30951b7_2.basis = .yes ∧ e.fits check_b8a7c30951b7_2.matter check_b8a7c30951b7_2.basis = .yes ∧
      condition check_b8a7c30951b7_2.mode e = true ∧ e.performed check_b8a7c30951b7_2.basis check_b8a7c30951b7_2.action = .yes :=
  documented_iff check_b8a7c30951b7_2 e
example : tests check_b8a7c30951b7_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十四条（节选）　省人民代表大会秘书处根据各代表团的审议意见，向主席团提出工作报告的修改意见和相应的决议草案，将修改后的工作报告和相应的决议草案印发会议，并由主席团将工作报告决议草案提交大会全体会议表决。
转引依据与办理记录
-/
def check_b8a7c30951b7_44 : Rule :=
  ⟨"省人民代表大会秘书处", "各代表团的审议意见", "向主席团提出工作报告的修改意见和相应的决议草案，将修改后的工作报告和相应的决议草案印发会议，并由主席团将工作报告决议草案提交大会全体会议表决", .direct⟩
theorem rule_b8a7c30951b7_44 (e : Evidence) :
    documented check_b8a7c30951b7_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_b8a7c30951b7_44.matter = .yes ∧
      e.identified check_b8a7c30951b7_44.basis = .yes ∧ e.fits check_b8a7c30951b7_44.matter check_b8a7c30951b7_44.basis = .yes ∧
      condition check_b8a7c30951b7_44.mode e = true ∧ e.performed check_b8a7c30951b7_44.basis check_b8a7c30951b7_44.action = .yes :=
  documented_iff check_b8a7c30951b7_44 e
example : tests check_b8a7c30951b7_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第五十三条（节选）　侵犯他人著作权、专利权等合法权益或者违反技术合同法的单位和个人，按照有关法律处理。
转引依据与办理记录
-/
def check_7a5747c9611a_53 : Rule :=
  ⟨"侵犯他人著作权、专利权等合法权益或者违反技术合同法的单位和个人，", "有关法律", "处理", .direct⟩
theorem rule_7a5747c9611a_53 (e : Evidence) :
    documented check_7a5747c9611a_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_7a5747c9611a_53.matter = .yes ∧
      e.identified check_7a5747c9611a_53.basis = .yes ∧ e.fits check_7a5747c9611a_53.matter check_7a5747c9611a_53.basis = .yes ∧
      condition check_7a5747c9611a_53.mode e = true ∧ e.performed check_7a5747c9611a_53.basis check_7a5747c9611a_53.action = .yes :=
  documented_iff check_7a5747c9611a_53 e
example : tests check_7a5747c9611a_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第四十五条（节选）　违反本条例的行为，涉及县道、乡道的，由县（市、区）人民政府交通运输主管部门，按照《中华人民共和国公路法》和《公路安全保护条例》等法律、法规的规定处理。
转引依据与办理记录
-/
def check_d68e3d3cfcfe_45 : Rule :=
  ⟨"违反本条例的行为，涉及县道、乡道的，由县（市、区）人民政府交通运输主管部门，", "《中华人民共和国公路法》和《公路安全保护条例》等法律、法规的规定", "处理", .direct⟩
theorem rule_d68e3d3cfcfe_45 (e : Evidence) :
    documented check_d68e3d3cfcfe_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_d68e3d3cfcfe_45.matter = .yes ∧
      e.identified check_d68e3d3cfcfe_45.basis = .yes ∧ e.fits check_d68e3d3cfcfe_45.matter check_d68e3d3cfcfe_45.basis = .yes ∧
      condition check_d68e3d3cfcfe_45.mode e = true ∧ e.performed check_d68e3d3cfcfe_45.basis check_d68e3d3cfcfe_45.action = .yes :=
  documented_iff check_d68e3d3cfcfe_45 e
example : tests check_d68e3d3cfcfe_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第三十二条（节选）　乡、民族乡、镇人民代表大会代表建议、批评和意见的处理，参照本办法执行。
参照依据与可比性记录
-/
def check_e934690c6559_32 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表建议、批评和意见的处理，", "本办法", "执行", .reference⟩
theorem rule_e934690c6559_32 (e : Evidence) :
    documented check_e934690c6559_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_e934690c6559_32.matter = .yes ∧
      e.identified check_e934690c6559_32.basis = .yes ∧ e.fits check_e934690c6559_32.matter check_e934690c6559_32.basis = .yes ∧
      condition check_e934690c6559_32.mode e = true ∧ e.performed check_e934690c6559_32.basis check_e934690c6559_32.action = .yes :=
  documented_iff check_e934690c6559_32 e
example : tests check_e934690c6559_32 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第十八条（节选）　县级以上人民代表大会常务委员会按照有备必审的要求完善审查工作机制，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_82e591382a37_18 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_82e591382a37_18 (e : Evidence) :
    documented check_82e591382a37_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_82e591382a37_18.matter = .yes ∧
      e.identified check_82e591382a37_18.basis = .yes ∧ e.fits check_82e591382a37_18.matter check_82e591382a37_18.basis = .yes ∧
      condition check_82e591382a37_18.mode e = true ∧ e.performed check_82e591382a37_18.basis check_82e591382a37_18.action = .yes :=
  documented_iff check_82e591382a37_18 e
example : tests check_82e591382a37_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第四条（节选）　抚仙湖水质按照国家《地表水环境质量标准》（GB3838—2002）规定的Ⅰ类水标准保护。
转引依据与办理记录
-/
def check_825220ef7a38_4 : Rule :=
  ⟨"抚仙湖水质", "国家《地表水环境质量标准》（GB3838—2002）规定的Ⅰ类水标准", "保护", .direct⟩
theorem rule_825220ef7a38_4 (e : Evidence) :
    documented check_825220ef7a38_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_825220ef7a38_4.matter = .yes ∧
      e.identified check_825220ef7a38_4.basis = .yes ∧ e.fits check_825220ef7a38_4.matter check_825220ef7a38_4.basis = .yes ∧
      condition check_825220ef7a38_4.mode e = true ∧ e.performed check_825220ef7a38_4.basis check_825220ef7a38_4.action = .yes :=
  documented_iff check_825220ef7a38_4 e
example : tests check_825220ef7a38_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第四条（节选）　杞麓湖水质按照国家《地表水环境质量标准》（GB3838—2002）规定的Ⅲ类水标准保护。
转引依据与办理记录
-/
def check_3987c82b6028_4 : Rule :=
  ⟨"杞麓湖水质", "国家《地表水环境质量标准》（GB3838—2002）规定的Ⅲ类水标准", "保护", .direct⟩
theorem rule_3987c82b6028_4 (e : Evidence) :
    documented check_3987c82b6028_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_3987c82b6028_4.matter = .yes ∧
      e.identified check_3987c82b6028_4.basis = .yes ∧ e.fits check_3987c82b6028_4.matter check_3987c82b6028_4.basis = .yes ∧
      condition check_3987c82b6028_4.mode e = true ∧ e.performed check_3987c82b6028_4.basis check_3987c82b6028_4.action = .yes :=
  documented_iff check_3987c82b6028_4 e
example : tests check_3987c82b6028_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第四条（节选）　泸沽湖水质按照国家《地表水环境质量标准》（GB3838—2002）规定的Ⅰ类水标准保护。
转引依据与办理记录
-/
def check_73344a18beca_4 : Rule :=
  ⟨"泸沽湖水质", "国家《地表水环境质量标准》（GB3838—2002）规定的Ⅰ类水标准", "保护", .direct⟩
theorem rule_73344a18beca_4 (e : Evidence) :
    documented check_73344a18beca_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_73344a18beca_4.matter = .yes ∧
      e.identified check_73344a18beca_4.basis = .yes ∧ e.fits check_73344a18beca_4.matter check_73344a18beca_4.basis = .yes ∧
      condition check_73344a18beca_4.mode e = true ∧ e.performed check_73344a18beca_4.basis check_73344a18beca_4.action = .yes :=
  documented_iff check_73344a18beca_4 e
example : tests check_73344a18beca_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第八十六条（节选）　滇池流域的地下水资源、城乡饮用水水源保护区按照有关法律法规进行保护。
转引依据与办理记录
-/
def check_d6c95ee6fdca_86 : Rule :=
  ⟨"滇池流域的地下水资源、城乡饮用水水源保护区", "有关法律法规", "进行保护", .direct⟩
theorem rule_d6c95ee6fdca_86 (e : Evidence) :
    documented check_d6c95ee6fdca_86 e = true ↔ e.sameVersion = true ∧ e.inScope check_d6c95ee6fdca_86.matter = .yes ∧
      e.identified check_d6c95ee6fdca_86.basis = .yes ∧ e.fits check_d6c95ee6fdca_86.matter check_d6c95ee6fdca_86.basis = .yes ∧
      condition check_d6c95ee6fdca_86.mode e = true ∧ e.performed check_d6c95ee6fdca_86.basis check_d6c95ee6fdca_86.action = .yes :=
  documented_iff check_d6c95ee6fdca_86 e
example : tests check_d6c95ee6fdca_86 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四十条（节选）　信访部门收到信访事项，应当依法甄别处理，对应当由仲裁、行政裁决、行政复议、诉讼、检察监督等法定程序解决的事项，告知信访人按照相应程序办理。
转引依据与办理记录
-/
def check_107e7062defb_40 : Rule :=
  ⟨"信访部门收到信访事项，应当依法甄别处理，对应当由仲裁、行政裁决、行政复议、诉讼、检察监督等法定程序解决的事项，告知信访人", "相应程序", "办理", .direct⟩
theorem rule_107e7062defb_40 (e : Evidence) :
    documented check_107e7062defb_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_107e7062defb_40.matter = .yes ∧
      e.identified check_107e7062defb_40.basis = .yes ∧ e.fits check_107e7062defb_40.matter check_107e7062defb_40.basis = .yes ∧
      condition check_107e7062defb_40.mode e = true ∧ e.performed check_107e7062defb_40.basis check_107e7062defb_40.action = .yes :=
  documented_iff check_107e7062defb_40 e
example : tests check_107e7062defb_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第十一条（节选）　乡村违法建筑应当拆除的情形，由州（市）、县（市）人民政府根据城乡规划法律、法规和国家有关规定作出具体规定，并向社会公布。
转引依据与办理记录
-/
def check_4ed51133e6c5_11 : Rule :=
  ⟨"乡村违法建筑应当拆除的情形，由州（市）、县（市）人民政府", "城乡规划法律、法规和国家有关规定", "作出具体规定，并向社会公布", .direct⟩
theorem rule_4ed51133e6c5_11 (e : Evidence) :
    documented check_4ed51133e6c5_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_4ed51133e6c5_11.matter = .yes ∧
      e.identified check_4ed51133e6c5_11.basis = .yes ∧ e.fits check_4ed51133e6c5_11.matter check_4ed51133e6c5_11.basis = .yes ∧
      condition check_4ed51133e6c5_11.mode e = true ∧ e.performed check_4ed51133e6c5_11.basis check_4ed51133e6c5_11.action = .yes :=
  documented_iff check_4ed51133e6c5_11 e
example : tests check_4ed51133e6c5_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第四条（节选）　阳宗海水质按照国家《地表水环境质量标准》（GB3838—2002）规定的Ⅱ类水标准保护。
转引依据与办理记录
-/
def check_a6c1c93fcfac_4 : Rule :=
  ⟨"阳宗海水质", "国家《地表水环境质量标准》（GB3838—2002）规定的Ⅱ类水标准", "保护", .direct⟩
theorem rule_a6c1c93fcfac_4 (e : Evidence) :
    documented check_a6c1c93fcfac_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_a6c1c93fcfac_4.matter = .yes ∧
      e.identified check_a6c1c93fcfac_4.basis = .yes ∧ e.fits check_a6c1c93fcfac_4.matter check_a6c1c93fcfac_4.basis = .yes ∧
      condition check_a6c1c93fcfac_4.mode e = true ∧ e.performed check_a6c1c93fcfac_4.basis check_a6c1c93fcfac_4.action = .yes :=
  documented_iff check_a6c1c93fcfac_4 e
example : tests check_a6c1c93fcfac_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第八条（节选）　非物质文化遗产项目保护名录分为国家级、省级、州（市）级和县（市、区）级四个等级，按照逐级推荐的程序，由下一级文化行政主管部门向上一级文化行政主管部门推荐。
转引依据与办理记录
-/
def check_f5ea3bef7e3b_8 : Rule :=
  ⟨"非物质文化遗产项目保护名录分为国家级、省级、州（市）级和县（市、区）级四个等级，", "逐级推荐的程序", "由下一级文化行政主管部门向上一级文化行政主管部门推荐", .direct⟩
theorem rule_f5ea3bef7e3b_8 (e : Evidence) :
    documented check_f5ea3bef7e3b_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5ea3bef7e3b_8.matter = .yes ∧
      e.identified check_f5ea3bef7e3b_8.basis = .yes ∧ e.fits check_f5ea3bef7e3b_8.matter check_f5ea3bef7e3b_8.basis = .yes ∧
      condition check_f5ea3bef7e3b_8.mode e = true ∧ e.performed check_f5ea3bef7e3b_8.basis check_f5ea3bef7e3b_8.action = .yes :=
  documented_iff check_f5ea3bef7e3b_8 e
example : tests check_f5ea3bef7e3b_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
