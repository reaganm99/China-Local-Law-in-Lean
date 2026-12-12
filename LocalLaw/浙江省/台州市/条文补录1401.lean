import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第四条（节选）　企业信用促进应当遵循政府引导、企业自律、行业和社会监督的原则。
并列原则核对
-/
def check_e1917e0f8ae2_4 : Rule := ⟨.principles, "企业信用促进", "遵循", "政府引导", ["企业自律", "行业和社会监督"]⟩
theorem rule_e1917e0f8ae2_4 (e : Evidence) :
    review check_e1917e0f8ae2_4 e = .unmet ↔ gap check_e1917e0f8ae2_4 e :=
  gap_iff check_e1917e0f8ae2_4 e
example : tests check_e1917e0f8ae2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第十八条（节选）　传统村落建设控制地带内新建、重建、改建、扩建、外装修、外装饰和修缮建（构）筑物，应当符合传统村落保护发展规划要求，
规划方案核对
-/
def check_eb7ff3bd2059_18 : Rule := ⟨.planning, "传统村落建设控制地带内新建、重建、改建、扩建、外装修、外装饰和修缮建（构）筑物，", "符合", "传统村落保护发展规划要求", []⟩
theorem rule_eb7ff3bd2059_18 (e : Evidence) :
    review check_eb7ff3bd2059_18 e = .unmet ↔ gap check_eb7ff3bd2059_18 e :=
  gap_iff check_eb7ff3bd2059_18 e
example : tests check_eb7ff3bd2059_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第三条（节选）　片区组团发展应当坚持党建引领、政府推动、规划先行、因地制宜、优势互补、共建共享的原则，
并列原则核对
-/
def check_09e0775738ae_3 : Rule := ⟨.principles, "片区组团发展", "坚持", "党建引领", ["政府推动", "规划先行", "因地制宜", "优势互补", "共建共享"]⟩
theorem rule_09e0775738ae_3 (e : Evidence) :
    review check_09e0775738ae_3 e = .unmet ↔ gap check_09e0775738ae_3 e :=
  gap_iff check_09e0775738ae_3 e
example : tests check_09e0775738ae_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第三条（节选）　共富工坊建设管理工作应当坚持党建引领、政府推动、市场运作、城乡互补、共建共享、稳步推进的原则。
并列原则核对
-/
def check_b7a5371a28f7_3 : Rule := ⟨.principles, "共富工坊建设管理工作", "坚持", "党建引领", ["政府推动", "市场运作", "城乡互补", "共建共享", "稳步推进"]⟩
theorem rule_b7a5371a28f7_3 (e : Evidence) :
    review check_b7a5371a28f7_3 e = .unmet ↔ gap check_b7a5371a28f7_3 e :=
  gap_iff check_b7a5371a28f7_3 e
example : tests check_b7a5371a28f7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第十二条（节选）　市容和环境卫生责任区的市容环境卫生应当符合城市容貌标准和国家、省城市环境卫生质量标准，
标准规范核对
-/
def check_4a0e015fb313_12 : Rule := ⟨.technical, "市容和环境卫生责任区的市容环境卫生", "符合", "城市容貌标准和国家、省城市环境卫生质量标准", []⟩
theorem rule_4a0e015fb313_12 (e : Evidence) :
    review check_4a0e015fb313_12 e = .unmet ↔ gap check_4a0e015fb313_12 e :=
  gap_iff check_4a0e015fb313_12 e
example : tests check_4a0e015fb313_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第三十四条（节选）　城市景观照明设施的设置应当符合城市容貌标准。
标准规范核对
-/
def check_4a0e015fb313_34 : Rule := ⟨.technical, "城市景观照明设施的设置", "符合", "城市容貌标准", []⟩
theorem rule_4a0e015fb313_34 (e : Evidence) :
    review check_4a0e015fb313_34 e = .unmet ↔ gap check_4a0e015fb313_34 e :=
  gap_iff check_4a0e015fb313_34 e
example : tests check_4a0e015fb313_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第十四条（节选）　城市轨道交通建设项目的勘察、设计、施工、监理、监测等活动，应当执行相关技术规范和标准，
标准规范核对
-/
def check_b709531ec42e_14 : Rule := ⟨.technical, "城市轨道交通建设项目的勘察、设计、施工、监理、监测等活动，", "执行", "相关技术规范和标准", []⟩
theorem rule_b709531ec42e_14 (e : Evidence) :
    review check_b709531ec42e_14 e = .unmet ↔ gap check_b709531ec42e_14 e :=
  gap_iff check_b709531ec42e_14 e
example : tests check_b709531ec42e_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第二十九条（节选）　票价的确定和调整应当遵循公益性、公平性和可持续性的原则。
并列原则核对
-/
def check_b709531ec42e_29 : Rule := ⟨.principles, "票价的确定和调整", "遵循", "公益性", ["公平性和可持续性"]⟩
theorem rule_b709531ec42e_29 (e : Evidence) :
    review check_b709531ec42e_29 e = .unmet ↔ gap check_b709531ec42e_29 e :=
  gap_iff check_b709531ec42e_29 e
example : tests check_b709531ec42e_29 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第三条（节选）　小微企业普惠金融服务促进工作应当坚持市场导向、政策激励、包容审慎、科技创新、数字赋能、健康可持续的原则。
并列原则核对
-/
def check_bc11b548a2a2_3 : Rule := ⟨.principles, "小微企业普惠金融服务促进工作", "坚持", "市场导向", ["政策激励", "包容审慎", "科技创新", "数字赋能", "健康可持续"]⟩
theorem rule_bc11b548a2a2_3 (e : Evidence) :
    review check_bc11b548a2a2_3 e = .unmet ↔ gap check_bc11b548a2a2_3 e :=
  gap_iff check_bc11b548a2a2_3 e
example : tests check_bc11b548a2a2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第三条（节选）　提高技术工人待遇工作应当遵循政府推动、市场主导、企业自主、多方协同的原则。
并列原则核对
-/
def check_027ae7662446_3 : Rule := ⟨.principles, "提高技术工人待遇工作", "遵循", "政府推动", ["市场主导", "企业自主", "多方协同"]⟩
theorem rule_027ae7662446_3 (e : Evidence) :
    review check_027ae7662446_3 e = .unmet ↔ gap check_027ae7662446_3 e :=
  gap_iff check_027ae7662446_3 e
example : tests check_027ae7662446_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第三条（节选）　浙东唐诗之路文化资源的保护和利用，应当遵循科学保护、合理利用、守正创新、区域协同、共建共享的原则。
并列原则核对
-/
def check_ac19a48ff19b_3 : Rule := ⟨.principles, "浙东唐诗之路文化资源的保护和利用，", "遵循", "科学保护", ["合理利用", "守正创新", "区域协同", "共建共享"]⟩
theorem rule_ac19a48ff19b_3 (e : Evidence) :
    review check_ac19a48ff19b_3 e = .unmet ↔ gap check_ac19a48ff19b_3 e :=
  gap_iff check_ac19a48ff19b_3 e
example : tests check_ac19a48ff19b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第十条（节选）　电梯底坑、井道、机房等工程的建设应当符合国家标准和技术规范，
标准规范核对
-/
def check_8fe19cdc3d45_10 : Rule := ⟨.technical, "电梯底坑、井道、机房等工程的建设", "符合", "国家标准和技术规范", []⟩
theorem rule_8fe19cdc3d45_10 (e : Evidence) :
    review check_8fe19cdc3d45_10 e = .unmet ↔ gap check_8fe19cdc3d45_10 e :=
  gap_iff check_8fe19cdc3d45_10 e
example : tests check_8fe19cdc3d45_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第三条（节选）　校企合作应当坚持育人为本、平等自愿、互利共赢的原则，
并列原则核对
-/
def check_1893699d781c_3 : Rule := ⟨.principles, "校企合作", "坚持", "育人为本", ["平等自愿", "互利共赢"]⟩
theorem rule_1893699d781c_3 (e : Evidence) :
    review check_1893699d781c_3 e = .unmet ↔ gap check_1893699d781c_3 e :=
  gap_iff check_1893699d781c_3 e
example : tests check_1893699d781c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第三条（节选）　饮用水水源保护应当坚持科学规划、优先保护、生态补偿、绿色发展的原则。
并列原则核对
-/
def check_b34c6488b7fd_3 : Rule := ⟨.principles, "饮用水水源保护", "坚持", "科学规划", ["优先保护", "生态补偿", "绿色发展"]⟩
theorem rule_b34c6488b7fd_3 (e : Evidence) :
    review check_b34c6488b7fd_3 e = .unmet ↔ gap check_b34c6488b7fd_3 e :=
  gap_iff check_b34c6488b7fd_3 e
example : tests check_b34c6488b7fd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
