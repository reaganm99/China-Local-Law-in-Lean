import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四条（节选）　县级人民政府负责本辖区内历史文化名城保护工作。
直接负责事项
-/
def check_336cf44b95eb_4 : Rule := ⟨.direct, "县级人民政府", "本辖区内历史文化名城保护工作"⟩
theorem rule_336cf44b95eb_4 (x : Record) :
    assess check_336cf44b95eb_4 x = .missing ↔
      x.inScope check_336cf44b95eb_4.office check_336cf44b95eb_4.matter = .yes ∧
      allocation check_336cf44b95eb_4 x = .yes ∧ x.performed check_336cf44b95eb_4.office check_336cf44b95eb_4.matter = .no :=
  missing_iff _ _
example : tests check_336cf44b95eb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第五条（节选）　住房城乡建设行政主管部门负责历史文化名城保护和管理的具体工作。
直接负责事项
-/
def check_336cf44b95eb_5 : Rule := ⟨.direct, "住房城乡建设行政主管部门", "历史文化名城保护和管理的具体工作"⟩
theorem rule_336cf44b95eb_5 (x : Record) :
    assess check_336cf44b95eb_5 x = .missing ↔
      x.inScope check_336cf44b95eb_5.office check_336cf44b95eb_5.matter = .yes ∧
      allocation check_336cf44b95eb_5 x = .yes ∧ x.performed check_336cf44b95eb_5.office check_336cf44b95eb_5.matter = .no :=
  missing_iff _ _
example : tests check_336cf44b95eb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第六条（节选）　发展改革、公安、民政、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化旅游、应急管理、城市管理和综合执法、林业等主管部门在各自职责范围内负责山体保护工作。
职责分工事项
-/
def check_4fb45ad8b517_6 : Rule := ⟨.allocated, "发展改革、公安、民政、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化旅游、应急管理、城市管理和综合执法、林业等主管部门", "负责山体保护工作"⟩
theorem rule_4fb45ad8b517_6 (x : Record) :
    assess check_4fb45ad8b517_6 x = .missing ↔
      x.inScope check_4fb45ad8b517_6.office check_4fb45ad8b517_6.matter = .yes ∧
      allocation check_4fb45ad8b517_6 x = .yes ∧ x.performed check_4fb45ad8b517_6.office check_4fb45ad8b517_6.matter = .no :=
  missing_iff _ _
example : tests check_4fb45ad8b517_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内井盐历史文化的保护工作。
直接负责事项
-/
def check_15d61d2c412f_4 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内井盐历史文化的保护工作"⟩
theorem rule_15d61d2c412f_4 (x : Record) :
    assess check_15d61d2c412f_4 x = .missing ↔
      x.inScope check_15d61d2c412f_4.office check_15d61d2c412f_4.matter = .yes ∧
      allocation check_15d61d2c412f_4 x = .yes ∧ x.performed check_15d61d2c412f_4.office check_15d61d2c412f_4.matter = .no :=
  missing_iff _ _
example : tests check_15d61d2c412f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十八条（节选）　常务委员会法制工作机构负责本市地方性法规的汇编、出版。
直接负责事项
-/
def check_ae10cae5e257_68 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的汇编、出版"⟩
theorem rule_ae10cae5e257_68 (x : Record) :
    assess check_ae10cae5e257_68 x = .missing ↔
      x.inScope check_ae10cae5e257_68.office check_ae10cae5e257_68.matter = .yes ∧
      allocation check_ae10cae5e257_68 x = .yes ∧ x.performed check_ae10cae5e257_68.office check_ae10cae5e257_68.matter = .no :=
  missing_iff _ _
example : tests check_ae10cae5e257_68 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第三条（节选）　市、县（区）人民政府优化营商环境工作主管部门负责组织、协调、指导、监督本行政区域内的优化营商环境日常工作。
直接负责事项
-/
def check_998a481e4706_3 : Rule := ⟨.direct, "市、县（区）人民政府优化营商环境工作主管部门", "组织、协调、指导、监督本行政区域内的优化营商环境日常工作"⟩
theorem rule_998a481e4706_3 (x : Record) :
    assess check_998a481e4706_3 x = .missing ↔
      x.inScope check_998a481e4706_3.office check_998a481e4706_3.matter = .yes ∧
      allocation check_998a481e4706_3 x = .yes ∧ x.performed check_998a481e4706_3.office check_998a481e4706_3.matter = .no :=
  missing_iff _ _
example : tests check_998a481e4706_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第四条（节选）　市住房城乡建设主管部门负责本市施工现场的统一监督管理。
直接负责事项
-/
def check_873902405857_4 : Rule := ⟨.direct, "市住房城乡建设主管部门", "本市施工现场的统一监督管理"⟩
theorem rule_873902405857_4 (x : Record) :
    assess check_873902405857_4 x = .missing ↔
      x.inScope check_873902405857_4.office check_873902405857_4.matter = .yes ∧
      allocation check_873902405857_4 x = .yes ∧ x.performed check_873902405857_4.office check_873902405857_4.matter = .no :=
  missing_iff _ _
example : tests check_873902405857_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第五条（节选）　市、县级人民政府文化主管部门负责彩灯文化保护工作。
直接负责事项
-/
def check_0c4a4018ba94_5 : Rule := ⟨.direct, "市、县级人民政府文化主管部门", "彩灯文化保护工作"⟩
theorem rule_0c4a4018ba94_5 (x : Record) :
    assess check_0c4a4018ba94_5 x = .missing ↔
      x.inScope check_0c4a4018ba94_5.office check_0c4a4018ba94_5.matter = .yes ∧
      allocation check_0c4a4018ba94_5 x = .yes ∧ x.performed check_0c4a4018ba94_5.office check_0c4a4018ba94_5.matter = .no :=
  missing_iff _ _
example : tests check_0c4a4018ba94_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第六条（节选）　自然资源主管部门负责恐龙地质遗迹保护的管理和监督检查工作。
直接负责事项
-/
def check_270f8c71081a_6 : Rule := ⟨.direct, "自然资源主管部门", "恐龙地质遗迹保护的管理和监督检查工作"⟩
theorem rule_270f8c71081a_6 (x : Record) :
    assess check_270f8c71081a_6 x = .missing ↔
      x.inScope check_270f8c71081a_6.office check_270f8c71081a_6.matter = .yes ∧
      allocation check_270f8c71081a_6 x = .yes ∧ x.performed check_270f8c71081a_6.office check_270f8c71081a_6.matter = .no :=
  missing_iff _ _
example : tests check_270f8c71081a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第五条（节选）　城市管理和综合执法主管部门负责户外广告和招牌设置的监督管理工作。
直接负责事项
-/
def check_fc82d0858a7d_5 : Rule := ⟨.direct, "城市管理和综合执法主管部门", "户外广告和招牌设置的监督管理工作"⟩
theorem rule_fc82d0858a7d_5 (x : Record) :
    assess check_fc82d0858a7d_5 x = .missing ↔
      x.inScope check_fc82d0858a7d_5.office check_fc82d0858a7d_5.matter = .yes ∧
      allocation check_fc82d0858a7d_5 x = .yes ∧ x.performed check_fc82d0858a7d_5.office check_fc82d0858a7d_5.matter = .no :=
  missing_iff _ _
example : tests check_fc82d0858a7d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第六条（节选）　自然资源和规划主管部门负责确定建设项目停车场配建标准和机动车公共停车场用地保障。
直接负责事项
-/
def check_dea53478dd04_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "确定建设项目停车场配建标准和机动车公共停车场用地保障"⟩
theorem rule_dea53478dd04_6 (x : Record) :
    assess check_dea53478dd04_6 x = .missing ↔
      x.inScope check_dea53478dd04_6.office check_dea53478dd04_6.matter = .yes ∧
      allocation check_dea53478dd04_6 x = .yes ∧ x.performed check_dea53478dd04_6.office check_dea53478dd04_6.matter = .no :=
  missing_iff _ _
example : tests check_dea53478dd04_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第五条（节选）　生态环境主管部门负责畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_a80637c54d00_5 : Rule := ⟨.direct, "生态环境主管部门", "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_a80637c54d00_5 (x : Record) :
    assess check_a80637c54d00_5 x = .missing ↔
      x.inScope check_a80637c54d00_5.office check_a80637c54d00_5.matter = .yes ∧
      allocation check_a80637c54d00_5 x = .yes ∧ x.performed check_a80637c54d00_5.office check_a80637c54d00_5.matter = .no :=
  missing_iff _ _
example : tests check_a80637c54d00_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第五条（节选）　其他有关部门、单位和乡镇人民政府按照各自职责对集中式饮用水水源地保护实施监督管理。
职责分工事项
-/
def check_82603b88909e_5 : Rule := ⟨.allocated, "其他有关部门、单位和乡镇人民政府", "对集中式饮用水水源地保护实施监督管理"⟩
theorem rule_82603b88909e_5 (x : Record) :
    assess check_82603b88909e_5 x = .missing ↔
      x.inScope check_82603b88909e_5.office check_82603b88909e_5.matter = .yes ∧
      allocation check_82603b88909e_5 x = .yes ∧ x.performed check_82603b88909e_5.office check_82603b88909e_5.matter = .no :=
  missing_iff _ _
example : tests check_82603b88909e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
