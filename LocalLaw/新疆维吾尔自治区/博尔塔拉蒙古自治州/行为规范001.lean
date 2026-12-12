import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
-/
/- 原文节选　第五十三条　自治州人民代表大会常务委员会工作机构应当会同自治州有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_1d541eeecafa_53 : Norm := ⟨"自治州人民代表大会常务委员会工作机构", "会同自治州有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_1d541eeecafa_53 : Cases norm_1d541eeecafa_53 .aligned .opposed := obligation _ _

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
-/
/- 原文节选　第七条　单位和个人应当积极参与文明行为促进工作，有权对不文明行为进行劝阻、投诉和举报。 -/
def norm_2c428dda46f2_7 : Norm := ⟨"单位和个人", "积极参与文明行为促进工作，有权对不文明行为进行劝阻、投诉和举报", .require⟩
theorem cases_2c428dda46f2_7 : Cases norm_2c428dda46f2_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当牢固树立国家意识、公民意识、法律意识，铸牢中华民族共同体意识，弘扬爱国主义精神，维护国家安全、荣誉和利益，维护国家统一和民族团结。 -/
def norm_2c428dda46f2_8 : Norm := ⟨"公民", "牢固树立国家意识、公民意识、法律意识，铸牢中华民族共同体意识，弘扬爱国主义精神，维护国家安全、荣誉和利益，维护国家统一和民族团结", .require⟩
theorem cases_2c428dda46f2_8 : Cases norm_2c428dda46f2_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，自觉抵制不文明行为，维护公序良俗。 -/
def norm_2c428dda46f2_9 : Norm := ⟨"公民", "践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，自觉抵制不文明行为，维护公序良俗", .require⟩
theorem cases_2c428dda46f2_9 : Cases norm_2c428dda46f2_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　网信部门应当加强网络信息内容监督管理，净化网络环境，推动网络文明建设。 -/
def norm_2c428dda46f2_23 : Norm := ⟨"网信部门", "加强网络信息内容监督管理，净化网络环境，推动网络文明建设", .require⟩
theorem cases_2c428dda46f2_23 : Cases norm_2c428dda46f2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　教育部门和教育机构应当结合文明校园创建等活动，加强师德师风和学风建设，将文明行为、文明礼仪的培养纳入教育、教学内容，培育师生良好的文明行为习惯。 -/
def norm_2c428dda46f2_24 : Norm := ⟨"教育部门和教育机构", "结合文明校园创建等活动，加强师德师风和学风建设，将文明行为、文明礼仪的培养纳入教育、教学内容，培育师生良好的文明行为习惯", .require⟩
theorem cases_2c428dda46f2_24 : Cases norm_2c428dda46f2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当加强社会治安管理、交通安全管理和公共秩序维护，依法制止扰乱公共场所秩序、破坏交通秩序的不文明行为。 -/
def norm_2c428dda46f2_25 : Norm := ⟨"公安机关", "加强社会治安管理、交通安全管理和公共秩序维护，依法制止扰乱公共场所秩序、破坏交通秩序的不文明行为", .require⟩
theorem cases_2c428dda46f2_25 : Cases norm_2c428dda46f2_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　民政部门应当加强社会组织、志愿服务组织和志愿者登记注册管理，充分发挥社会组织、志愿服务组织和志愿者在文明行为促进工作中的作用。 -/
def norm_2c428dda46f2_26 : Norm := ⟨"民政部门", "加强社会组织、志愿服务组织和志愿者登记注册管理，充分发挥社会组织、志愿服务组织和志愿者在文明行为促进工作中的作用", .require⟩
theorem cases_2c428dda46f2_26 : Cases norm_2c428dda46f2_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生态环境部门应当引导公民爱护环境、保护生态，及时发现、制止和查处损害生态环境的不文明行为。 -/
def norm_2c428dda46f2_27 : Norm := ⟨"生态环境部门", "引导公民爱护环境、保护生态，及时发现、制止和查处损害生态环境的不文明行为", .require⟩
theorem cases_2c428dda46f2_27 : Cases norm_2c428dda46f2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　住房和城乡建设部门应当加强市容和环境卫生管理，引导公民参与生活垃圾分类，保护和改善城乡人居环境。 -/
def norm_2c428dda46f2_28 : Norm := ⟨"住房和城乡建设部门", "加强市容和环境卫生管理，引导公民参与生活垃圾分类，保护和改善城乡人居环境", .require⟩
theorem cases_2c428dda46f2_28 : Cases norm_2c428dda46f2_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　文化体育广电旅游部门应当加强公共文化服务体系建设，加大旅游服务质量监管力度，依法制止、查处文化、体育、广播电视、旅游等领域的不文明行为。 -/
def norm_2c428dda46f2_29 : Norm := ⟨"文化体育广电旅游部门", "加强公共文化服务体系建设，加大旅游服务质量监管力度，依法制止、查处文化、体育、广播电视、旅游等领域的不文明行为", .require⟩
theorem cases_2c428dda46f2_29 : Cases norm_2c428dda46f2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　卫生健康部门应当加强医疗卫生行业文明建设，完善医疗服务评价和监督管理体系，普及疾病预防和健康科学知识与技能，倡导文明健康的生活方式。 -/
def norm_2c428dda46f2_30 : Norm := ⟨"卫生健康部门", "加强医疗卫生行业文明建设，完善医疗服务评价和监督管理体系，普及疾病预防和健康科学知识与技能，倡导文明健康的生活方式", .require⟩
theorem cases_2c428dda46f2_30 : Cases norm_2c428dda46f2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市场监督管理部门应当规范和维护市场秩序，引导经营主体文明诚信经营，营造重诺守约、公平竞争的市场环境，及时制止，依法查处扰乱市场秩序的违法行为。 -/
def norm_2c428dda46f2_31 : Norm := ⟨"市场监督管理部门", "规范和维护市场秩序，引导经营主体文明诚信经营，营造重诺守约、公平竞争的市场环境，及时制止，依法查处扰乱市场秩序的违法行为", .require⟩
theorem cases_2c428dda46f2_31 : Cases norm_2c428dda46f2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　行政执法部门应当规范执法行为，改进执法方式，推进文明执法，提高执法效能。 -/
def norm_2c428dda46f2_32 : Norm := ⟨"行政执法部门", "规范执法行为，改进执法方式，推进文明执法，提高执法效能", .require⟩
theorem cases_2c428dda46f2_32 : Cases norm_2c428dda46f2_32 .aligned .opposed := obligation _ _

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
-/
/- 原文节选　第四条　县级以上人民政府应当将语言文字工作纳入国民经济和社会发展规划，经费列入本级财政预算。 -/
def norm_31e098dac39d_4 : Norm := ⟨"县级以上人民政府", "将语言文字工作纳入国民经济和社会发展规划，经费列入本级财政预算", .require⟩
theorem cases_31e098dac39d_4 : Cases norm_31e098dac39d_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　教育行政部门应当加强中小学双语教育，培养双语人才。 -/
def norm_31e098dac39d_9 : Norm := ⟨"教育行政部门", "加强中小学双语教育，培养双语人才", .require⟩
theorem cases_31e098dac39d_9 : Cases norm_31e098dac39d_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
