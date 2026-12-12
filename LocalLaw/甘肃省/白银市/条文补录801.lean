import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第四条（节选）　其他有关行政管理部门在各自的职责范围内，负责相关监督管理工作。
职责分工事项
-/
def check_c6cc90aee13c_4 : Rule := ⟨.allocated, "其他有关行政管理部门", "负责相关监督管理工作"⟩
theorem rule_c6cc90aee13c_4 (x : Record) :
    assess check_c6cc90aee13c_4 x = .missing ↔
      x.inScope check_c6cc90aee13c_4.office check_c6cc90aee13c_4.matter = .yes ∧
      allocation check_c6cc90aee13c_4 x = .yes ∧ x.performed check_c6cc90aee13c_4.office check_c6cc90aee13c_4.matter = .no :=
  missing_iff _ _
example : tests check_c6cc90aee13c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第六条（节选）　市生态环境主管部门及其派出机构负责本行政区域内农作物秸秆露天禁烧工作；
直接负责事项
-/
def check_16ae6e7e3757_6 : Rule := ⟨.direct, "市生态环境主管部门及其派出机构", "本行政区域内农作物秸秆露天禁烧工作"⟩
theorem rule_16ae6e7e3757_6 (x : Record) :
    assess check_16ae6e7e3757_6 x = .missing ↔
      x.inScope check_16ae6e7e3757_6.office check_16ae6e7e3757_6.matter = .yes ∧
      allocation check_16ae6e7e3757_6 x = .yes ∧ x.performed check_16ae6e7e3757_6.office check_16ae6e7e3757_6.matter = .no :=
  missing_iff _ _
example : tests check_16ae6e7e3757_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第六条（节选）　相关行政管理部门按照各自职责协同做好相关管理工作。
职责分工事项
-/
def check_f63c41f8068a_6 : Rule := ⟨.allocated, "相关行政管理部门", "协同做好相关管理工作"⟩
theorem rule_f63c41f8068a_6 (x : Record) :
    assess check_f63c41f8068a_6 x = .missing ↔
      x.inScope check_f63c41f8068a_6.office check_f63c41f8068a_6.matter = .yes ∧
      allocation check_f63c41f8068a_6 x = .yes ∧ x.performed check_f63c41f8068a_6.office check_f63c41f8068a_6.matter = .no :=
  missing_iff _ _
example : tests check_f63c41f8068a_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第二十九条（节选）　住房和城乡建设、生态环境、自然资源、市场监管、公安交通管理、水务管理等部门按照各自职责，协同做好城市管理综合执法相关的工作。
职责分工事项
-/
def check_8915c30b0427_29 : Rule := ⟨.allocated, "住房和城乡建设、生态环境、自然资源、市场监管、公安交通管理、水务管理等部门", "协同做好城市管理综合执法相关的工作"⟩
theorem rule_8915c30b0427_29 (x : Record) :
    assess check_8915c30b0427_29 x = .missing ↔
      x.inScope check_8915c30b0427_29.office check_8915c30b0427_29.matter = .yes ∧
      allocation check_8915c30b0427_29 x = .yes ∧ x.performed check_8915c30b0427_29.office check_8915c30b0427_29.matter = .no :=
  missing_iff _ _
example : tests check_8915c30b0427_29 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第五条（节选）　生态环境、自然资源、林草、发展改革、财政、公安、交通运输、水务、市场监管等部门按照各自职责，做好城市绿地管理有关工作。
职责分工事项
-/
def check_096385870b5a_5 : Rule := ⟨.allocated, "生态环境、自然资源、林草、发展改革、财政、公安、交通运输、水务、市场监管等部门", "做好城市绿地管理有关工作"⟩
theorem rule_096385870b5a_5 (x : Record) :
    assess check_096385870b5a_5 x = .missing ↔
      x.inScope check_096385870b5a_5.office check_096385870b5a_5.matter = .yes ∧
      allocation check_096385870b5a_5 x = .yes ∧ x.performed check_096385870b5a_5.office check_096385870b5a_5.matter = .no :=
  missing_iff _ _
example : tests check_096385870b5a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第六条（节选）　市人民政府生态环境主管部门及其派出机构负责再生水处理设施出水水质的监督检查工作。
直接负责事项
-/
def check_fb37517ae2c8_6 : Rule := ⟨.direct, "市人民政府生态环境主管部门及其派出机构", "再生水处理设施出水水质的监督检查工作"⟩
theorem rule_fb37517ae2c8_6 (x : Record) :
    assess check_fb37517ae2c8_6 x = .missing ↔
      x.inScope check_fb37517ae2c8_6.office check_fb37517ae2c8_6.matter = .yes ∧
      allocation check_fb37517ae2c8_6 x = .yes ∧ x.performed check_fb37517ae2c8_6.office check_fb37517ae2c8_6.matter = .no :=
  missing_iff _ _
example : tests check_fb37517ae2c8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第五条（节选）　景泰县人民政府负责永泰城址的保护、管理和利用工作。
直接负责事项
-/
def check_375f46d7720c_5 : Rule := ⟨.direct, "景泰县人民政府", "永泰城址的保护、管理和利用工作"⟩
theorem rule_375f46d7720c_5 (x : Record) :
    assess check_375f46d7720c_5 x = .missing ↔
      x.inScope check_375f46d7720c_5.office check_375f46d7720c_5.matter = .yes ∧
      allocation check_375f46d7720c_5 x = .yes ∧ x.performed check_375f46d7720c_5.office check_375f46d7720c_5.matter = .no :=
  missing_iff _ _
example : tests check_375f46d7720c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白银市烟花爆竹燃放管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内烟花爆竹燃放的统一管理和组织领导工作。
直接负责事项
-/
def check_94a975a4974d_5 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内烟花爆竹燃放的统一管理和组织领导工作"⟩
theorem rule_94a975a4974d_5 (x : Record) :
    assess check_94a975a4974d_5 x = .missing ↔
      x.inScope check_94a975a4974d_5.office check_94a975a4974d_5.matter = .yes ∧
      allocation check_94a975a4974d_5 x = .yes ∧ x.performed check_94a975a4974d_5.office check_94a975a4974d_5.matter = .no :=
  missing_iff _ _
example : tests check_94a975a4974d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白银市烟花爆竹燃放管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d
原文节选
第七条（节选）　应急管理、城市管理综合执法、生态环境、市场监管、民政、教育、宗教等部门应当按照各自的职责，做好烟花爆竹燃放等环节的相关工作。
职责分工事项
-/
def check_94a975a4974d_7 : Rule := ⟨.allocated, "应急管理、城市管理综合执法、生态环境、市场监管、民政、教育、宗教等部门", "做好烟花爆竹燃放等环节的相关工作"⟩
theorem rule_94a975a4974d_7 (x : Record) :
    assess check_94a975a4974d_7 x = .missing ↔
      x.inScope check_94a975a4974d_7.office check_94a975a4974d_7.matter = .yes ∧
      allocation check_94a975a4974d_7 x = .yes ∧ x.performed check_94a975a4974d_7.office check_94a975a4974d_7.matter = .no :=
  missing_iff _ _
example : tests check_94a975a4974d_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第四条（节选）　祖厉河流域县级人民政府负责本行政区域祖厉河流域水环境保护工作。
直接负责事项
-/
def check_0dfddc58cb18_4 : Rule := ⟨.direct, "祖厉河流域县级人民政府", "本行政区域祖厉河流域水环境保护工作"⟩
theorem rule_0dfddc58cb18_4 (x : Record) :
    assess check_0dfddc58cb18_4 x = .missing ↔
      x.inScope check_0dfddc58cb18_4.office check_0dfddc58cb18_4.matter = .yes ∧
      allocation check_0dfddc58cb18_4 x = .yes ∧ x.performed check_0dfddc58cb18_4.office check_0dfddc58cb18_4.matter = .no :=
  missing_iff _ _
example : tests check_0dfddc58cb18_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第五条（节选）　市人民政府、祖厉河流域县级人民政府水行政主管部门负责祖厉河流域水土保持、河道采砂、河道治理及水行政监督管理等工作。
直接负责事项
-/
def check_0dfddc58cb18_5 : Rule := ⟨.direct, "市人民政府、祖厉河流域县级人民政府水行政主管部门", "祖厉河流域水土保持、河道采砂、河道治理及水行政监督管理等工作"⟩
theorem rule_0dfddc58cb18_5 (x : Record) :
    assess check_0dfddc58cb18_5 x = .missing ↔
      x.inScope check_0dfddc58cb18_5.office check_0dfddc58cb18_5.matter = .yes ∧
      allocation check_0dfddc58cb18_5 x = .yes ∧ x.performed check_0dfddc58cb18_5.office check_0dfddc58cb18_5.matter = .no :=
  missing_iff _ _
example : tests check_0dfddc58cb18_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第五条（节选）　市、县（区）人民政府文化和旅游主管部门负责黄河文化保护传承弘扬工作的组织实施和监督管理。
直接负责事项
-/
def check_4f6fbe856662_5 : Rule := ⟨.direct, "市、县（区）人民政府文化和旅游主管部门", "黄河文化保护传承弘扬工作的组织实施和监督管理"⟩
theorem rule_4f6fbe856662_5 (x : Record) :
    assess check_4f6fbe856662_5 x = .missing ↔
      x.inScope check_4f6fbe856662_5.office check_4f6fbe856662_5.matter = .yes ∧
      allocation check_4f6fbe856662_5 x = .yes ∧ x.performed check_4f6fbe856662_5.office check_4f6fbe856662_5.matter = .no :=
  missing_iff _ _
example : tests check_4f6fbe856662_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
