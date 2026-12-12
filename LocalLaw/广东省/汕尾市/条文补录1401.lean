import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第四条（节选）　企业信用促进应当遵循政府引导、部门监管、企业自律、行业和社会监督、合理使用信用的原则。
并列原则核对
-/
def check_80f3ed62bca2_4 : Rule := ⟨.principles, "企业信用促进", "遵循", "政府引导", ["部门监管", "企业自律", "行业和社会监督", "合理使用信用"]⟩
theorem rule_80f3ed62bca2_4 (e : Evidence) :
    review check_80f3ed62bca2_4 e = .unmet ↔ gap check_80f3ed62bca2_4 e :=
  gap_iff check_80f3ed62bca2_4 e
example : tests check_80f3ed62bca2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十三条（节选）　生活垃圾处理设施、场所的选址应当坚持科学合理布局、严守生态保护红线、兼顾区域统筹的原则，
并列原则核对
-/
def check_6bcbf1f710e4_23 : Rule := ⟨.principles, "生活垃圾处理设施、场所的选址", "坚持", "科学合理布局", ["严守生态保护红线", "兼顾区域统筹"]⟩
theorem rule_6bcbf1f710e4_23 (e : Evidence) :
    review check_6bcbf1f710e4_23 e = .unmet ↔ gap check_6bcbf1f710e4_23 e :=
  gap_iff check_6bcbf1f710e4_23 e
example : tests check_6bcbf1f710e4_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三条（节选）　三线管理应当遵循规划引领、统筹建设、长效管护、保障安全的原则。
并列原则核对
-/
def check_7ff37d4643af_3 : Rule := ⟨.principles, "三线管理", "遵循", "规划引领", ["统筹建设", "长效管护", "保障安全"]⟩
theorem rule_7ff37d4643af_3 (e : Evidence) :
    review check_7ff37d4643af_3 e = .unmet ↔ gap check_7ff37d4643af_3 e :=
  gap_iff check_7ff37d4643af_3 e
example : tests check_7ff37d4643af_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第二十七条（节选）　三线整治应当符合强弱分设、标识清晰、牢固安全、美观协调的要求。
规定要求核对
-/
def check_7ff37d4643af_27 : Rule := ⟨.provisions, "三线整治", "符合", "强弱分设、标识清晰、牢固安全、美观协调的要求", []⟩
theorem rule_7ff37d4643af_27 (e : Evidence) :
    review check_7ff37d4643af_27 e = .unmet ↔ gap check_7ff37d4643af_27 e :=
  gap_iff check_7ff37d4643af_27 e
example : tests check_7ff37d4643af_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第十九条（节选）　建（构）筑物、城市道路、园林绿化、公共设施、广告设施与标识、城市照明、公共场所、城市水域、居住区等城市容貌建设与管理，应当符合城市容貌标准。
标准规范核对
-/
def check_54e14f82404f_19 : Rule := ⟨.technical, "建（构）筑物、城市道路、园林绿化、公共设施、广告设施与标识、城市照明、公共场所、城市水域、居住区等城市容貌建设与管理，", "符合", "城市容貌标准", []⟩
theorem rule_54e14f82404f_19 (e : Evidence) :
    review check_54e14f82404f_19 e = .unmet ↔ gap check_54e14f82404f_19 e :=
  gap_iff check_54e14f82404f_19 e
example : tests check_54e14f82404f_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第二十条（节选）　道路两侧建（构）筑物和其他设施的外部装修、装饰和管线铺设、物件安装等应当符合城市容貌标准。
标准规范核对
-/
def check_54e14f82404f_20 : Rule := ⟨.technical, "道路两侧建（构）筑物和其他设施的外部装修、装饰和管线铺设、物件安装等", "符合", "城市容貌标准", []⟩
theorem rule_54e14f82404f_20 (e : Evidence) :
    review check_54e14f82404f_20 e = .unmet ↔ gap check_54e14f82404f_20 e :=
  gap_iff check_54e14f82404f_20 e
example : tests check_54e14f82404f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第三十三条（节选）　城市的环境卫生应当符合城市环境卫生标准。
标准规范核对
-/
def check_54e14f82404f_33 : Rule := ⟨.technical, "城市的环境卫生", "符合", "城市环境卫生标准", []⟩
theorem rule_54e14f82404f_33 (e : Evidence) :
    review check_54e14f82404f_33 e = .unmet ↔ gap check_54e14f82404f_33 e :=
  gap_iff check_54e14f82404f_33 e
example : tests check_54e14f82404f_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第十一条（节选）　山体保护规划应当符合国土空间规划，
规划方案核对
-/
def check_d1635d5953e7_11 : Rule := ⟨.planning, "山体保护规划", "符合", "国土空间规划", []⟩
theorem rule_d1635d5953e7_11 (e : Evidence) :
    review check_d1635d5953e7_11 e = .unmet ↔ gap check_d1635d5953e7_11 e :=
  gap_iff check_d1635d5953e7_11 e
example : tests check_d1635d5953e7_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第九条（节选）　新建、改建、扩建文化旅游项目、公共文化设施和旅游设施，应当符合文化和旅游发展规划，
规划方案核对
-/
def check_fb670b6773b9_9 : Rule := ⟨.planning, "新建、改建、扩建文化旅游项目、公共文化设施和旅游设施，", "符合", "文化和旅游发展规划", []⟩
theorem rule_fb670b6773b9_9 (e : Evidence) :
    review check_fb670b6773b9_9 e = .unmet ↔ gap check_fb670b6773b9_9 e :=
  gap_iff check_fb670b6773b9_9 e
example : tests check_fb670b6773b9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第七条（节选）　海砂资源保护与利用规划应当符合国土空间规划，
规划方案核对
-/
def check_6e496d53be81_7 : Rule := ⟨.planning, "海砂资源保护与利用规划", "符合", "国土空间规划", []⟩
theorem rule_6e496d53be81_7 (e : Evidence) :
    review check_6e496d53be81_7 e = .unmet ↔ gap check_6e496d53be81_7 e :=
  gap_iff check_6e496d53be81_7 e
example : tests check_6e496d53be81_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第三条（节选）　促进现代化海洋牧场发展应当坚持陆海统筹、创新驱动、绿色发展、开放合作的原则。
并列原则核对
-/
def check_b1902ca1f376_3 : Rule := ⟨.principles, "促进现代化海洋牧场发展", "坚持", "陆海统筹", ["创新驱动", "绿色发展", "开放合作"]⟩
theorem rule_b1902ca1f376_3 (e : Evidence) :
    review check_b1902ca1f376_3 e = .unmet ↔ gap check_b1902ca1f376_3 e :=
  gap_iff check_b1902ca1f376_3 e
example : tests check_b1902ca1f376_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第二十二条（节选）　保护责任人修缮红色资源保护单位，应当遵循不改变原状、最小干预的原则，
并列原则核对
-/
def check_af3e5da15d36_22 : Rule := ⟨.principles, "保护责任人修缮红色资源保护单位，", "遵循", "不改变原状", ["最小干预"]⟩
theorem rule_af3e5da15d36_22 (e : Evidence) :
    review check_af3e5da15d36_22 e = .unmet ↔ gap check_af3e5da15d36_22 e :=
  gap_iff check_af3e5da15d36_22 e
example : tests check_af3e5da15d36_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第三十一条（节选）　征集、收购应当遵循公平、自愿的原则。
并列原则核对
-/
def check_af3e5da15d36_31 : Rule := ⟨.principles, "征集、收购", "遵循", "公平", ["自愿"]⟩
theorem rule_af3e5da15d36_31 (e : Evidence) :
    review check_af3e5da15d36_31 e = .unmet ↔ gap check_af3e5da15d36_31 e :=
  gap_iff check_af3e5da15d36_31 e
example : tests check_af3e5da15d36_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
