import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第五条（节选）　住房和城乡建设主管部门负责对本行政区域内传统村落保护和利用工作的指导、监督和管理。
直接负责事项
-/
def check_7902e4e621f0_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "对本行政区域内传统村落保护和利用工作的指导、监督和管理"⟩
theorem rule_7902e4e621f0_5 (x : Record) :
    assess check_7902e4e621f0_5 x = .missing ↔
      x.inScope check_7902e4e621f0_5.office check_7902e4e621f0_5.matter = .yes ∧
      allocation check_7902e4e621f0_5 x = .yes ∧ x.performed check_7902e4e621f0_5.office check_7902e4e621f0_5.matter = .no :=
  missing_iff _ _
example : tests check_7902e4e621f0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第三十四条（节选）　教育、公安、卫生健康、人力资源和社会保障等主管部门应当按照各自职责，在人才落户、配偶就业、子女教育、医疗保健以及创新创业等方面落实相关政策和待遇。
职责分工事项
-/
def check_c473d4a755b9_34 : Rule := ⟨.allocated, "教育、公安、卫生健康、人力资源和社会保障等主管部门", "在人才落户、配偶就业、子女教育、医疗保健以及创新创业等方面落实相关政策和待遇"⟩
theorem rule_c473d4a755b9_34 (x : Record) :
    assess check_c473d4a755b9_34 x = .missing ↔
      x.inScope check_c473d4a755b9_34.office check_c473d4a755b9_34.matter = .yes ∧
      allocation check_c473d4a755b9_34 x = .yes ∧ x.performed check_c473d4a755b9_34.office check_c473d4a755b9_34.matter = .no :=
  missing_iff _ _
example : tests check_c473d4a755b9_34 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第五条（节选）　市综合行政执法部门负责南明湖的综合行政执法工作。
直接负责事项
-/
def check_2e6147f04e90_5 : Rule := ⟨.direct, "市综合行政执法部门", "南明湖的综合行政执法工作"⟩
theorem rule_2e6147f04e90_5 (x : Record) :
    assess check_2e6147f04e90_5 x = .missing ↔
      x.inScope check_2e6147f04e90_5.office check_2e6147f04e90_5.matter = .yes ∧
      allocation check_2e6147f04e90_5 x = .yes ∧ x.performed check_2e6147f04e90_5.office check_2e6147f04e90_5.matter = .no :=
  missing_iff _ _
example : tests check_2e6147f04e90_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第六条（节选）　市文物行政主管部门负责对大窑龙泉窑遗址保护工作的指导、监督、管理。
直接负责事项
-/
def check_81adc6cd3826_6 : Rule := ⟨.direct, "市文物行政主管部门", "对大窑龙泉窑遗址保护工作的指导、监督、管理"⟩
theorem rule_81adc6cd3826_6 (x : Record) :
    assess check_81adc6cd3826_6 x = .missing ↔
      x.inScope check_81adc6cd3826_6.office check_81adc6cd3826_6.matter = .yes ∧
      allocation check_81adc6cd3826_6 x = .yes ∧ x.performed check_81adc6cd3826_6.office check_81adc6cd3826_6.matter = .no :=
  missing_iff _ _
example : tests check_81adc6cd3826_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文节选
第五条（节选）　住房城乡建设主管部门负责房屋建筑及其附属设施、市政基础设施、城市园林绿化等施工和工程渣土等建筑垃圾处置场所扬尘污染防治的监督管理。
直接负责事项
-/
def check_dcc52cd1a220_5 : Rule := ⟨.direct, "住房城乡建设主管部门", "房屋建筑及其附属设施、市政基础设施、城市园林绿化等施工和工程渣土等建筑垃圾处置场所扬尘污染防治的监督管理"⟩
theorem rule_dcc52cd1a220_5 (x : Record) :
    assess check_dcc52cd1a220_5 x = .missing ↔
      x.inScope check_dcc52cd1a220_5.office check_dcc52cd1a220_5.matter = .yes ∧
      allocation check_dcc52cd1a220_5 x = .yes ∧ x.performed check_dcc52cd1a220_5.office check_dcc52cd1a220_5.matter = .no :=
  missing_iff _ _
example : tests check_dcc52cd1a220_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文节选
第五条（节选）　市场监督管理、生态环境、交通运输、文化和广电旅游体育、教育、民族宗教、民政、自然资源和规划、综合行政执法、消防救援、邮政管理等部门按照各自职责，共同做好烟花爆竹经营、燃放管理相关工作。
职责分工事项
-/
def check_270a9c4cfc08_5 : Rule := ⟨.allocated, "市场监督管理、生态环境、交通运输、文化和广电旅游体育、教育、民族宗教、民政、自然资源和规划、综合行政执法、消防救援、邮政管理等部门", "共同做好烟花爆竹经营、燃放管理相关工作"⟩
theorem rule_270a9c4cfc08_5 (x : Record) :
    assess check_270a9c4cfc08_5 x = .missing ↔
      x.inScope check_270a9c4cfc08_5.office check_270a9c4cfc08_5.matter = .yes ∧
      allocation check_270a9c4cfc08_5 x = .yes ∧ x.performed check_270a9c4cfc08_5.office check_270a9c4cfc08_5.matter = .no :=
  missing_iff _ _
example : tests check_270a9c4cfc08_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第四条（节选）　应急管理、消防救援、公安、教育、自然资源和规划、财政、数据、经信、交通运输、商务、文广旅体、卫生健康等部门应当按照各自职责，做好电梯安全管理相关工作。
职责分工事项
-/
def check_3a127ea42977_4 : Rule := ⟨.allocated, "应急管理、消防救援、公安、教育、自然资源和规划、财政、数据、经信、交通运输、商务、文广旅体、卫生健康等部门", "做好电梯安全管理相关工作"⟩
theorem rule_3a127ea42977_4 (x : Record) :
    assess check_3a127ea42977_4 x = .missing ↔
      x.inScope check_3a127ea42977_4.office check_3a127ea42977_4.matter = .yes ∧
      allocation check_3a127ea42977_4 x = .yes ∧ x.performed check_3a127ea42977_4.office check_3a127ea42977_4.matter = .no :=
  missing_iff _ _
example : tests check_3a127ea42977_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第六条（节选）　发展和改革、财政、自然资源和规划、科技、水利、林业、交通运输等部门按照各自职责，做好青田稻鱼共生系统保护利用和稻鱼共生种养模式推广应用的相关工作。
职责分工事项
-/
def check_5fe519a4b377_6 : Rule := ⟨.allocated, "发展和改革、财政、自然资源和规划、科技、水利、林业、交通运输等部门", "做好青田稻鱼共生系统保护利用和稻鱼共生种养模式推广应用的相关工作"⟩
theorem rule_5fe519a4b377_6 (x : Record) :
    assess check_5fe519a4b377_6 x = .missing ↔
      x.inScope check_5fe519a4b377_6.office check_5fe519a4b377_6.matter = .yes ∧
      allocation check_5fe519a4b377_6 x = .yes ∧ x.performed check_5fe519a4b377_6.office check_5fe519a4b377_6.matter = .no :=
  missing_iff _ _
example : tests check_5fe519a4b377_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第六条（节选）　文化（文物）行政主管部门负责指导、协调和监督本行政区域内革命遗址保护、管理和利用工作。
直接负责事项
-/
def check_73fbb7c1012e_6 : Rule := ⟨.direct, "文化（文物）行政主管部门", "指导、协调和监督本行政区域内革命遗址保护、管理和利用工作"⟩
theorem rule_73fbb7c1012e_6 (x : Record) :
    assess check_73fbb7c1012e_6 x = .missing ↔
      x.inScope check_73fbb7c1012e_6.office check_73fbb7c1012e_6.matter = .yes ∧
      allocation check_73fbb7c1012e_6 x = .yes ∧ x.performed check_73fbb7c1012e_6.office check_73fbb7c1012e_6.matter = .no :=
  missing_iff _ _
example : tests check_73fbb7c1012e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
