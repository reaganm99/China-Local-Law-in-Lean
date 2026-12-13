import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第二十三条（节选）　省人事行政部门可根据本条例制定实施细则，报省人民政府批准实施。
转引依据与办理记录
-/
def check_60835743f05b_23 : Rule :=
  ⟨"省人事行政部门可", "本条例", "制定实施细则，报省人民政府批准实施", .direct⟩
theorem rule_60835743f05b_23 (e : Evidence) :
    documented check_60835743f05b_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_60835743f05b_23.matter = .yes ∧
      e.identified check_60835743f05b_23.basis = .yes ∧ e.fits check_60835743f05b_23.matter check_60835743f05b_23.basis = .yes ∧
      condition check_60835743f05b_23.mode e = true ∧ e.performed check_60835743f05b_23.basis check_60835743f05b_23.action = .yes :=
  documented_iff check_60835743f05b_23 e
example : tests check_60835743f05b_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十八条（节选）　各市、县（区）人民代表大会代表建议、批评和意见办理工作，可以参照本规定执行。
参照依据与可比性记录
-/
def check_99fcf72dac5d_38 : Rule :=
  ⟨"各市、县（区）人民代表大会代表建议、批评和意见办理工作，可以", "本规定", "执行", .reference⟩
theorem rule_99fcf72dac5d_38 (e : Evidence) :
    documented check_99fcf72dac5d_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_99fcf72dac5d_38.matter = .yes ∧
      e.identified check_99fcf72dac5d_38.basis = .yes ∧ e.fits check_99fcf72dac5d_38.matter check_99fcf72dac5d_38.basis = .yes ∧
      condition check_99fcf72dac5d_38.mode e = true ∧ e.performed check_99fcf72dac5d_38.basis check_99fcf72dac5d_38.action = .yes :=
  documented_iff check_99fcf72dac5d_38 e
example : tests check_99fcf72dac5d_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十三条（节选）　省人民代表大会审议地方性法规案，按照《中华人民共和国立法法》和《福建省人民代表大会及其常务委员会立法条例》规定的程序进行。
转引依据与办理记录
-/
def check_5c39907991c8_33 : Rule :=
  ⟨"省人民代表大会审议地方性法规案，", "《中华人民共和国立法法》和《福建省人民代表大会及其常务委员会立法条例》规定的程序", "进行", .direct⟩
theorem rule_5c39907991c8_33 (e : Evidence) :
    documented check_5c39907991c8_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_5c39907991c8_33.matter = .yes ∧
      e.identified check_5c39907991c8_33.basis = .yes ∧ e.fits check_5c39907991c8_33.matter check_5c39907991c8_33.basis = .yes ∧
      condition check_5c39907991c8_33.mode e = true ∧ e.performed check_5c39907991c8_33.basis check_5c39907991c8_33.action = .yes :=
  documented_iff check_5c39907991c8_33 e
example : tests check_5c39907991c8_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第三十四条（节选）　个体经济组织、民办非企业单位及实行企业化管理的事业单位等与本单位职工就劳动关系有关事项进行集体协商、签订集体合同，参照本条例执行。
参照依据与可比性记录
-/
def check_4f4d54f4ee91_34 : Rule :=
  ⟨"个体经济组织、民办非企业单位及实行企业化管理的事业单位等与本单位职工就劳动关系有关事项进行集体协商、签订集体合同，", "本条例", "执行", .reference⟩
theorem rule_4f4d54f4ee91_34 (e : Evidence) :
    documented check_4f4d54f4ee91_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_4f4d54f4ee91_34.matter = .yes ∧
      e.identified check_4f4d54f4ee91_34.basis = .yes ∧ e.fits check_4f4d54f4ee91_34.matter check_4f4d54f4ee91_34.basis = .yes ∧
      condition check_4f4d54f4ee91_34.mode e = true ∧ e.performed check_4f4d54f4ee91_34.basis check_4f4d54f4ee91_34.action = .yes :=
  documented_iff check_4f4d54f4ee91_34 e
example : tests check_4f4d54f4ee91_34 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十四条（节选）　传统风貌建筑确因国家和省重点项目建设或者其他公共利益需要实施拆除的，由设区的市、县（市、区）人民政府实施拆除的部门提出，按照前款规定程序退出保护名录。
转引依据与办理记录
-/
def check_541ff0189d65_14 : Rule :=
  ⟨"传统风貌建筑确因国家和省重点项目建设或者其他公共利益需要实施拆除的，由设区的市、县（市、区）人民政府实施拆除的部门提出，", "前款规定程序", "退出保护名录", .direct⟩
theorem rule_541ff0189d65_14 (e : Evidence) :
    documented check_541ff0189d65_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_541ff0189d65_14.matter = .yes ∧
      e.identified check_541ff0189d65_14.basis = .yes ∧ e.fits check_541ff0189d65_14.matter check_541ff0189d65_14.basis = .yes ∧
      condition check_541ff0189d65_14.mode e = true ∧ e.performed check_541ff0189d65_14.basis check_541ff0189d65_14.action = .yes :=
  documented_iff check_541ff0189d65_14 e
example : tests check_541ff0189d65_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第九条（节选）　华侨投资企业用于公益、救济性的捐赠，经税务部门批准，可依照规定比例给予税前扣除。
转引依据与办理记录
-/
def check_00e72ec6a4c3_9 : Rule :=
  ⟨"华侨投资企业用于公益、救济性的捐赠，经税务部门批准，可", "规定比例", "给予税前扣除", .direct⟩
theorem rule_00e72ec6a4c3_9 (e : Evidence) :
    documented check_00e72ec6a4c3_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_00e72ec6a4c3_9.matter = .yes ∧
      e.identified check_00e72ec6a4c3_9.basis = .yes ∧ e.fits check_00e72ec6a4c3_9.matter check_00e72ec6a4c3_9.basis = .yes ∧
      condition check_00e72ec6a4c3_9.mode e = true ∧ e.performed check_00e72ec6a4c3_9.basis check_00e72ec6a4c3_9.action = .yes :=
  documented_iff check_00e72ec6a4c3_9 e
example : tests check_00e72ec6a4c3_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第三十九条（节选）　公共文化服务相关行业协会依照章程健全各项自律性管理制度，加强行业自律管理，组织行业培训，制定公共文化服务相关团体标准，提高相关行业公共文化服务水平。
转引依据与办理记录
-/
def check_21e41f5ac9d3_39 : Rule :=
  ⟨"公共文化服务相关行业协会", "章程健全各项自律性管理制度", "加强行业自律管理，组织行业培训，制定公共文化服务相关团体标准，提高相关行业公共文化服务水平", .direct⟩
theorem rule_21e41f5ac9d3_39 (e : Evidence) :
    documented check_21e41f5ac9d3_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_21e41f5ac9d3_39.matter = .yes ∧
      e.identified check_21e41f5ac9d3_39.basis = .yes ∧ e.fits check_21e41f5ac9d3_39.matter check_21e41f5ac9d3_39.basis = .yes ∧
      condition check_21e41f5ac9d3_39.mode e = true ∧ e.performed check_21e41f5ac9d3_39.basis check_21e41f5ac9d3_39.action = .yes :=
  documented_iff check_21e41f5ac9d3_39 e
example : tests check_21e41f5ac9d3_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第十六条（节选）　已列入文物、档案、历史建筑、传统风貌建筑以及烈士纪念设施的华侨历史文化遗存的保护管理按照有关法律、法规执行。
转引依据与办理记录
-/
def check_b7c73e090ffa_16 : Rule :=
  ⟨"已列入文物、档案、历史建筑、传统风貌建筑以及烈士纪念设施的华侨历史文化遗存的保护管理", "有关法律、法规", "执行", .direct⟩
theorem rule_b7c73e090ffa_16 (e : Evidence) :
    documented check_b7c73e090ffa_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_b7c73e090ffa_16.matter = .yes ∧
      e.identified check_b7c73e090ffa_16.basis = .yes ∧ e.fits check_b7c73e090ffa_16.matter check_b7c73e090ffa_16.basis = .yes ∧
      condition check_b7c73e090ffa_16.mode e = true ∧ e.performed check_b7c73e090ffa_16.basis check_b7c73e090ffa_16.action = .yes :=
  documented_iff check_b7c73e090ffa_16 e
example : tests check_b7c73e090ffa_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第三十一条（节选）　华侨捐赠救灾进口物资，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_6549541c9c36_31 : Rule :=
  ⟨"华侨捐赠救灾进口物资，", "有关法律、法规", "执行", .direct⟩
theorem rule_6549541c9c36_31 (e : Evidence) :
    documented check_6549541c9c36_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_6549541c9c36_31.matter = .yes ∧
      e.identified check_6549541c9c36_31.basis = .yes ∧ e.fits check_6549541c9c36_31.matter check_6549541c9c36_31.basis = .yes ∧
      condition check_6549541c9c36_31.mode e = true ∧ e.performed check_6549541c9c36_31.basis check_6549541c9c36_31.action = .yes :=
  documented_iff check_6549541c9c36_31 e
example : tests check_6549541c9c36_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十七条（节选）　福建省人民政府可根据本条例制定实施细则。
转引依据与办理记录
-/
def check_ba140424a521_47 : Rule :=
  ⟨"福建省人民政府可", "本条例", "制定实施细则", .direct⟩
theorem rule_ba140424a521_47 (e : Evidence) :
    documented check_ba140424a521_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_ba140424a521_47.matter = .yes ∧
      e.identified check_ba140424a521_47.basis = .yes ∧ e.fits check_ba140424a521_47.matter check_ba140424a521_47.basis = .yes ∧
      condition check_ba140424a521_47.mode e = true ∧ e.performed check_ba140424a521_47.basis check_ba140424a521_47.action = .yes :=
  documented_iff check_ba140424a521_47 e
example : tests check_ba140424a521_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二条（节选）　本省行政区域内依法成立的各类企业、事业单位、社会团体、民办非企业单位、有雇工的个体工商户（以下统称单位）及与之建立劳动关系的劳动者（以下统称职工），应当按照本条例参加失业保险。
转引依据与办理记录
-/
def check_0bf2f3cfdc27_2 : Rule :=
  ⟨"本省行政区域内依法成立的各类企业、事业单位、社会团体、民办非企业单位、有雇工的个体工商户（以下统称单位）及与之建立劳动关系的劳动者（以下统称职工），应当", "本条例", "参加失业保险", .direct⟩
theorem rule_0bf2f3cfdc27_2 (e : Evidence) :
    documented check_0bf2f3cfdc27_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_0bf2f3cfdc27_2.matter = .yes ∧
      e.identified check_0bf2f3cfdc27_2.basis = .yes ∧ e.fits check_0bf2f3cfdc27_2.matter check_0bf2f3cfdc27_2.basis = .yes ∧
      condition check_0bf2f3cfdc27_2.mode e = true ∧ e.performed check_0bf2f3cfdc27_2.basis check_0bf2f3cfdc27_2.action = .yes :=
  documented_iff check_0bf2f3cfdc27_2 e
example : tests check_0bf2f3cfdc27_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十八条（节选）　经批准设立的其他教育机构的安全管理工作，参照本条例执行。
参照依据与可比性记录
-/
def check_b5496b09eb24_58 : Rule :=
  ⟨"经批准设立的其他教育机构的安全管理工作，", "本条例", "执行", .reference⟩
theorem rule_b5496b09eb24_58 (e : Evidence) :
    documented check_b5496b09eb24_58 e = true ↔ e.sameVersion = true ∧ e.inScope check_b5496b09eb24_58.matter = .yes ∧
      e.identified check_b5496b09eb24_58.basis = .yes ∧ e.fits check_b5496b09eb24_58.matter check_b5496b09eb24_58.basis = .yes ∧
      condition check_b5496b09eb24_58.mode e = true ∧ e.performed check_b5496b09eb24_58.basis check_b5496b09eb24_58.action = .yes :=
  documented_iff check_b5496b09eb24_58 e
example : tests check_b5496b09eb24_58 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第十六条（节选）　归侨、侨眷私有房屋租赁权益的保护，参照《福建省保护华侨房屋租赁权益的若干规定》执行。
参照依据与可比性记录
-/
def check_1d876f5b6e0a_16 : Rule :=
  ⟨"归侨、侨眷私有房屋租赁权益的保护，", "《福建省保护华侨房屋租赁权益的若干规定》", "执行", .reference⟩
theorem rule_1d876f5b6e0a_16 (e : Evidence) :
    documented check_1d876f5b6e0a_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_1d876f5b6e0a_16.matter = .yes ∧
      e.identified check_1d876f5b6e0a_16.basis = .yes ∧ e.fits check_1d876f5b6e0a_16.matter check_1d876f5b6e0a_16.basis = .yes ∧
      condition check_1d876f5b6e0a_16.mode e = true ∧ e.performed check_1d876f5b6e0a_16.basis check_1d876f5b6e0a_16.action = .yes :=
  documented_iff check_1d876f5b6e0a_16 e
example : tests check_1d876f5b6e0a_16 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第六十四条（节选）　消费者权益保护委员会工作人员不履行职责或者偏袒、包庇侵害消费者合法权益经营者的，依照前款规定处理。
转引依据与办理记录
-/
def check_daa5c4dc28a9_64 : Rule :=
  ⟨"消费者权益保护委员会工作人员不履行职责或者偏袒、包庇侵害消费者合法权益经营者的，", "前款规定", "处理", .direct⟩
theorem rule_daa5c4dc28a9_64 (e : Evidence) :
    documented check_daa5c4dc28a9_64 e = true ↔ e.sameVersion = true ∧ e.inScope check_daa5c4dc28a9_64.matter = .yes ∧
      e.identified check_daa5c4dc28a9_64.basis = .yes ∧ e.fits check_daa5c4dc28a9_64.matter check_daa5c4dc28a9_64.basis = .yes ∧
      condition check_daa5c4dc28a9_64.mode e = true ∧ e.performed check_daa5c4dc28a9_64.basis check_daa5c4dc28a9_64.action = .yes :=
  documented_iff check_daa5c4dc28a9_64 e
example : tests check_daa5c4dc28a9_64 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第四十二条（节选）　本条例第二条规定以外的其他机关、组织的效能建设参照本条例执行。
参照依据与可比性记录
-/
def check_711703063382_42 : Rule :=
  ⟨"本条例第二条规定以外的其他机关、组织的效能建设", "本条例", "执行", .reference⟩
theorem rule_711703063382_42 (e : Evidence) :
    documented check_711703063382_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_711703063382_42.matter = .yes ∧
      e.identified check_711703063382_42.basis = .yes ∧ e.fits check_711703063382_42.matter check_711703063382_42.basis = .yes ∧
      condition check_711703063382_42.mode e = true ∧ e.performed check_711703063382_42.basis check_711703063382_42.action = .yes :=
  documented_iff check_711703063382_42 e
example : tests check_711703063382_42 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第三条（节选）　县级以上地方人民政府及其财政、审计、监察等部门依照有关法律、法规实施财政监督。
转引依据与办理记录
-/
def check_69957600e75c_3 : Rule :=
  ⟨"县级以上地方人民政府及其财政、审计、监察等部门", "有关法律、法规", "实施财政监督", .direct⟩
theorem rule_69957600e75c_3 (e : Evidence) :
    documented check_69957600e75c_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_69957600e75c_3.matter = .yes ∧
      e.identified check_69957600e75c_3.basis = .yes ∧ e.fits check_69957600e75c_3.matter check_69957600e75c_3.basis = .yes ∧
      condition check_69957600e75c_3.mode e = true ∧ e.performed check_69957600e75c_3.basis check_69957600e75c_3.action = .yes :=
  documented_iff check_69957600e75c_3 e
example : tests check_69957600e75c_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
