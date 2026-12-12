import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
-/
/- 原文节选　第九条　规划行政主管部门应当会同园林绿化行政主管部门划定公园的保护范围。 -/
def norm_d9fef56c45ff_9 : Norm := ⟨"规划行政主管部门", "会同园林绿化行政主管部门划定公园的保护范围", .require⟩
theorem cases_d9fef56c45ff_9 : Cases norm_d9fef56c45ff_9 .aligned .opposed := obligation _ _

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
-/
/- 原文节选　第五条　公民应当遵守法律、法规，自觉遵守市民公约、村规民约、学生守则以及行业规范，尊重公序良俗。 -/
def norm_83f7e081f7a3_5 : Norm := ⟨"公民", "遵守法律、法规，自觉遵守市民公约、村规民约、学生守则以及行业规范，尊重公序良俗", .require⟩
theorem cases_83f7e081f7a3_5 : Cases norm_83f7e081f7a3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当爱护生态环境，不非法猎捕野生动物、采挖野生植物，自觉参加义务植树、养绿护绿等活动，遵守护林防火规定。 -/
def norm_83f7e081f7a3_10 : Norm := ⟨"公民", "爱护生态环境，不非法猎捕野生动物、采挖野生植物，自觉参加义务植树、养绿护绿等活动，遵守护林防火规定", .require⟩
theorem cases_83f7e081f7a3_10 : Cases norm_83f7e081f7a3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当文明就医，尊重医务人员，遵守医疗机构管理制度，通过合法途径处理医疗纠纷。 -/
def norm_83f7e081f7a3_11 : Norm := ⟨"公民", "文明就医，尊重医务人员，遵守医疗机构管理制度，通过合法途径处理医疗纠纷", .require⟩
theorem cases_83f7e081f7a3_11 : Cases norm_83f7e081f7a3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公民应当文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，爱护自然遗迹、文物古迹和旅游设施。 -/
def norm_83f7e081f7a3_12 : Norm := ⟨"公民", "文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，爱护自然遗迹、文物古迹和旅游设施", .require⟩
theorem cases_83f7e081f7a3_12 : Cases norm_83f7e081f7a3_12 .aligned .opposed := obligation _ _

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
-/
/- 原文节选　第四条　市城市市容和环境卫生行政主管部门应当会同规划主管部门等，制定本市的城市容貌标准，报市人民政府批准后公布实施。 -/
def norm_4ca2e7861668_4 : Norm := ⟨"市城市市容和环境卫生行政主管部门", "会同规划主管部门等，制定本市的城市容貌标准，报市人民政府批准后公布实施", .require⟩
theorem cases_4ca2e7861668_4 : Cases norm_4ca2e7861668_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公安机关交通管理部门应当会同城市市容和环境卫生行政主管部门、城市管理综合执法部门等合理施划机动车、非机动车公共停车泊位。 -/
def norm_4ca2e7861668_13 : Norm := ⟨"公安机关交通管理部门", "会同城市市容和环境卫生行政主管部门、城市管理综合执法部门等合理施划机动车、非机动车公共停车泊位", .require⟩
theorem cases_4ca2e7861668_13 : Cases norm_4ca2e7861668_13 .aligned .opposed := obligation _ _

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
-/
/- 原文节选　第五条　电动自行车行业协会应当加强行业自律，规范会员行为，协助有关部门做好电动自行车的管理工作。 -/
def norm_ffa451c7b02c_5 : Norm := ⟨"电动自行车行业协会", "加强行业自律，规范会员行为，协助有关部门做好电动自行车的管理工作", .require⟩
theorem cases_ffa451c7b02c_5 : Cases norm_ffa451c7b02c_5 .aligned .opposed := obligation _ _

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
-/
/- 原文节选　第十六条　市人民政府文化旅游主管部门应当会同退役军人事务、自然资源、住房和城乡建设、党史研究等部门和单位，编制红色资源保护专项规划，报市人民政府批准后公布实施。 -/
def norm_5de7790272c4_16 : Norm := ⟨"市人民政府文化旅游主管部门", "会同退役军人事务、自然资源、住房和城乡建设、党史研究等部门和单位，编制红色资源保护专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_5de7790272c4_16 : Cases norm_5de7790272c4_16 .aligned .opposed := obligation _ _

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
-/
/- 原文节选　第四条　市人民政府应当建立统一领导、属地管理、分级负责、协调联动的工作机制，制定水源保护专项规划并纳入国民经济和社会发展规划，促进经济建设和水源保护协调发展。 -/
def norm_393c663015b8_4 : Norm := ⟨"市人民政府", "建立统一领导、属地管理、分级负责、协调联动的工作机制，制定水源保护专项规划并纳入国民经济和社会发展规划，促进经济建设和水源保护协调发展", .require⟩
theorem cases_393c663015b8_4 : Cases norm_393c663015b8_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当建立水源保护目标责任制和考核评价制度，将水源保护目标完成情况列入对相关部门和水源所在地的县人民政府及其负责人的考核评价内容。 -/
def norm_393c663015b8_6 : Norm := ⟨"市人民政府", "建立水源保护目标责任制和考核评价制度，将水源保护目标完成情况列入对相关部门和水源所在地的县人民政府及其负责人的考核评价内容", .require⟩
theorem cases_393c663015b8_6 : Cases norm_393c663015b8_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和水源所在地的县人民政府应当建立水源生态保护补偿机制，保护和改善水源保护区的生态环境，促进水源保护地区和其他地区的协调发展。 -/
def norm_393c663015b8_7 : Norm := ⟨"市和水源所在地的县人民政府", "建立水源生态保护补偿机制，保护和改善水源保护区的生态环境，促进水源保护地区和其他地区的协调发展", .require⟩
theorem cases_393c663015b8_7 : Cases norm_393c663015b8_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立沟通协调机制，防止跨市界的水源污染。 -/
def norm_393c663015b8_11 : Norm := ⟨"市人民政府", "建立沟通协调机制，防止跨市界的水源污染", .require⟩
theorem cases_393c663015b8_11 : Cases norm_393c663015b8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当加强水源保护区网格化环境监管体系建设，落实水源保护区环境监管主体职责。 -/
def norm_393c663015b8_12 : Norm := ⟨"市人民政府", "加强水源保护区网格化环境监管体系建设，落实水源保护区环境监管主体职责", .require⟩
theorem cases_393c663015b8_12 : Cases norm_393c663015b8_12 .aligned .opposed := obligation _ _

end LocalLaw.Duty
