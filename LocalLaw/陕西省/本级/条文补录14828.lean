import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第六条（节选）　人力资源服务行业协会依照法律、法规、规章及其章程的规定，制定行业自律规范，推进行业诚信建设，提高服务质量，对会员的人力资源服务活动进行指导、监督，依法维护会员合法权益，反映会员诉求，促进行业公平竞争。
转引依据与办理记录
-/
def check_0d5e7ec4a0ea_6 : Rule :=
  ⟨"人力资源服务行业协会", "法律、法规、规章及其章程的规定", "制定行业自律规范，推进行业诚信建设，提高服务质量，对会员的人力资源服务活动进行指导、监督，依法维护会员合法权益，反映会员诉求，促进行业公平竞争", .direct⟩
theorem rule_0d5e7ec4a0ea_6 (e : Evidence) :
    documented check_0d5e7ec4a0ea_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_0d5e7ec4a0ea_6.matter = .yes ∧
      e.identified check_0d5e7ec4a0ea_6.basis = .yes ∧ e.fits check_0d5e7ec4a0ea_6.matter check_0d5e7ec4a0ea_6.basis = .yes ∧
      condition check_0d5e7ec4a0ea_6.mode e = true ∧ e.performed check_0d5e7ec4a0ea_6.basis check_0d5e7ec4a0ea_6.action = .yes :=
  documented_iff check_0d5e7ec4a0ea_6 e
example : tests check_0d5e7ec4a0ea_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第九条（节选）　代表要求在大会全体会议上发言的，按照本级人民代表大会议事规则执行。
转引依据与办理记录
-/
def check_b2b4f1052571_9 : Rule :=
  ⟨"代表要求在大会全体会议上发言的，", "本级人民代表大会议事规则", "执行", .direct⟩
theorem rule_b2b4f1052571_9 (e : Evidence) :
    documented check_b2b4f1052571_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_b2b4f1052571_9.matter = .yes ∧
      e.identified check_b2b4f1052571_9.basis = .yes ∧ e.fits check_b2b4f1052571_9.matter check_b2b4f1052571_9.basis = .yes ∧
      condition check_b2b4f1052571_9.mode e = true ∧ e.performed check_b2b4f1052571_9.basis check_b2b4f1052571_9.action = .yes :=
  documented_iff check_b2b4f1052571_9 e
example : tests check_b2b4f1052571_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十七条（节选）　〔临时召集大会〕代表五分之一以上联名，有权依照法定程序提议临时召集本级人民代表大会会议。
转引依据与办理记录
-/
def check_b2b4f1052571_27 : Rule :=
  ⟨"〔临时召集大会〕代表五分之一以上联名，有权", "法定程序", "提议临时召集本级人民代表大会会议", .direct⟩
theorem rule_b2b4f1052571_27 (e : Evidence) :
    documented check_b2b4f1052571_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_b2b4f1052571_27.matter = .yes ∧
      e.identified check_b2b4f1052571_27.basis = .yes ∧ e.fits check_b2b4f1052571_27.matter check_b2b4f1052571_27.basis = .yes ∧
      condition check_b2b4f1052571_27.mode e = true ∧ e.performed check_b2b4f1052571_27.basis check_b2b4f1052571_27.action = .yes :=
  documented_iff check_b2b4f1052571_27 e
example : tests check_b2b4f1052571_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十三条（节选）　归侨、侨眷将其在境外的财产转入国内的，按照国家有关规定办理。
转引依据与办理记录
-/
def check_00cac4a9806e_13 : Rule :=
  ⟨"归侨、侨眷将其在境外的财产转入国内的，", "国家有关规定", "办理", .direct⟩
theorem rule_00cac4a9806e_13 (e : Evidence) :
    documented check_00cac4a9806e_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_00cac4a9806e_13.matter = .yes ∧
      e.identified check_00cac4a9806e_13.basis = .yes ∧ e.fits check_00cac4a9806e_13.matter check_00cac4a9806e_13.basis = .yes ∧
      condition check_00cac4a9806e_13.mode e = true ∧ e.performed check_00cac4a9806e_13.basis check_00cac4a9806e_13.action = .yes :=
  documented_iff check_00cac4a9806e_13 e
example : tests check_00cac4a9806e_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第八条（节选）　依法成立的旅游行业组织应当按照法律、法规和行业组织的章程开展活动，完善行业自律管理，加强会员信用建设，引导会员诚信服务，维护会员合法权益。
转引依据与办理记录
-/
def check_115f71d614de_8 : Rule :=
  ⟨"依法成立的旅游行业组织应当", "法律、法规和行业组织的章程", "开展活动，完善行业自律管理，加强会员信用建设，引导会员诚信服务，维护会员合法权益", .direct⟩
theorem rule_115f71d614de_8 (e : Evidence) :
    documented check_115f71d614de_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_115f71d614de_8.matter = .yes ∧
      e.identified check_115f71d614de_8.basis = .yes ∧ e.fits check_115f71d614de_8.matter check_115f71d614de_8.basis = .yes ∧
      condition check_115f71d614de_8.mode e = true ∧ e.performed check_115f71d614de_8.basis check_115f71d614de_8.action = .yes :=
  documented_iff check_115f71d614de_8 e
example : tests check_115f71d614de_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第四十二条（节选）　违反本条例规定的其他行为，依照《中华人民共和国电力法》和有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_4fd6db380f87_42 : Rule :=
  ⟨"违反本条例规定的其他行为，", "《中华人民共和国电力法》和有关法律、法规的规定", "执行", .direct⟩
theorem rule_4fd6db380f87_42 (e : Evidence) :
    documented check_4fd6db380f87_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_4fd6db380f87_42.matter = .yes ∧
      e.identified check_4fd6db380f87_42.basis = .yes ∧ e.fits check_4fd6db380f87_42.matter check_4fd6db380f87_42.basis = .yes ∧
      condition check_4fd6db380f87_42.mode e = true ∧ e.performed check_4fd6db380f87_42.basis check_4fd6db380f87_42.action = .yes :=
  documented_iff check_4fd6db380f87_42 e
example : tests check_4fd6db380f87_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第十二条（节选）　省、榆林市、神木市人民政府对在石峁遗址保护工作中做出突出贡献的组织或者个人，可以依照有关规定给予表彰奖励。
转引依据与办理记录
-/
def check_e26d9d33de57_12 : Rule :=
  ⟨"省、榆林市、神木市人民政府对在石峁遗址保护工作中做出突出贡献的组织或者个人，可以", "有关规定", "给予表彰奖励", .direct⟩
theorem rule_e26d9d33de57_12 (e : Evidence) :
    documented check_e26d9d33de57_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_e26d9d33de57_12.matter = .yes ∧
      e.identified check_e26d9d33de57_12.basis = .yes ∧ e.fits check_e26d9d33de57_12.matter check_e26d9d33de57_12.basis = .yes ∧
      condition check_e26d9d33de57_12.mode e = true ∧ e.performed check_e26d9d33de57_12.basis check_e26d9d33de57_12.action = .yes :=
  documented_iff check_e26d9d33de57_12 e
example : tests check_e26d9d33de57_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
