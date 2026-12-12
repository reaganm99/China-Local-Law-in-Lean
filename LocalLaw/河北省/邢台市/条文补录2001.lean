import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第十条（节选）　传统村落保护发展规划应当包括以下内容：（一）保护原则、保护内容和保护范围；（二）核心保护区和建设控制区的划定及其保护要求；（三）传统格局、不可移动文物、传统建筑、历史环境要素的分类保护要求及措施；（四）传统建筑的保护名录、分类保护和利用要求及措施；（五）基础设施更新改造、人居环境提升和消防安全措施；（六）保护和利用方向、发展定位和途径；（七）规划分期实施方案及近期保护项目；（八）其他应当规划的内容。
清单义务适用
-/
def check_4c5890a747ac_10 : Rule := ⟨.duty, "传统村落保护发展规划应当包括以下内容：", ["保护原则、保护内容和保护范围", "核心保护区和建设控制区的划定及其保护要求", "传统格局、不可移动文物、传统建筑、历史环境要素的分类保护要求及措施", "传统建筑的保护名录、分类保护和利用要求及措施", "基础设施更新改造、人居环境提升和消防安全措施", "保护和利用方向、发展定位和途径", "规划分期实施方案及近期保护项目", "其他应当规划的内容"]⟩
theorem rule_4c5890a747ac_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_4c5890a747ac_10.items[k]? = some s) (a : eligible e s) :
    review check_4c5890a747ac_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4c5890a747ac_10 e k s h a
example : tests check_4c5890a747ac_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第二十条（节选）　历史文化名镇、名村、街区的保护责任人应当依法履行下列保护责任：（一）维持保护范围内传统格局、街巷肌理、历史风貌、空间尺度和历史环境要素的完整性；（二）开展日常巡查，及时处置危害保护对象的行为；（三）优化人居环境配套服务设施，提升历史空间环境品质；（四）做好消防安全、防洪排涝、防腐防虫等工作；（五）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_30d470be526d_20 : Rule := ⟨.duty, "历史文化名镇、名村、街区的保护责任人应当依法履行下列保护责任：", ["维持保护范围内传统格局、街巷肌理、历史风貌、空间尺度和历史环境要素的完整性", "开展日常巡查，及时处置危害保护对象的行为", "优化人居环境配套服务设施，提升历史空间环境品质", "做好消防安全、防洪排涝、防腐防虫等工作", "法律、法规规定的其他保护责任"]⟩
theorem rule_30d470be526d_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_30d470be526d_20.items[k]? = some s) (a : eligible e s) :
    review check_30d470be526d_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_30d470be526d_20 e k s h a
example : tests check_30d470be526d_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第二十一条（节选）　历史建筑的保护责任人应当依法履行下列保护责任：（一）对历史建筑进行日常维护和修缮，保持原有历史建筑的高度、体量、内部结构、外观、色彩等特征；（二）保障历史建筑结构安全，确保消防、防灾等设施、设备、通道的正常使用，发现险情及时采取排险措施，并向有关部门报告；（三）转让、出租、出借历史建筑时，明确告知受让人、承租人、使用人对历史建筑的保护使用要求和法律责任；（四）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_30d470be526d_21 : Rule := ⟨.duty, "历史建筑的保护责任人应当依法履行下列保护责任：", ["对历史建筑进行日常维护和修缮，保持原有历史建筑的高度、体量、内部结构、外观、色彩等特征", "保障历史建筑结构安全，确保消防、防灾等设施、设备、通道的正常使用，发现险情及时采取排险措施，并向有关部门报告", "转让、出租、出借历史建筑时，明确告知受让人、承租人、使用人对历史建筑的保护使用要求和法律责任", "法律、法规规定的其他保护责任"]⟩
theorem rule_30d470be526d_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_30d470be526d_21.items[k]? = some s) (a : eligible e s) :
    review check_30d470be526d_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_30d470be526d_21 e k s h a
example : tests check_30d470be526d_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第二十条（节选）　户外广告和招牌的设置应当符合以下要求：（一）符合城市容貌标准、专项设置规划和技术标准，外观形式与整体建筑风格以及周边市容环境相协调，保持完好、整洁；（二）内容真实、健康，符合社会主义核心价值观和有关法律、法规的要求；（三）出现脏污、破损或者字体残缺，影响市容的，设置人应当及时清洗、维修、更换或者拆除。
清单义务适用
-/
def check_b29cbe1416e3_20 : Rule := ⟨.duty, "户外广告和招牌的设置应当符合以下要求：", ["符合城市容貌标准、专项设置规划和技术标准，外观形式与整体建筑风格以及周边市容环境相协调，保持完好、整洁", "内容真实、健康，符合社会主义核心价值观和有关法律、法规的要求", "出现脏污、破损或者字体残缺，影响市容的，设置人应当及时清洗、维修、更换或者拆除"]⟩
theorem rule_b29cbe1416e3_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_b29cbe1416e3_20.items[k]? = some s) (a : eligible e s) :
    review check_b29cbe1416e3_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b29cbe1416e3_20 e k s h a
example : tests check_b29cbe1416e3_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三条（节选）　家庭教育应当符合以下要求：（一）尊重未成年人身心发展规律和个体差异；（二）尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益；（三）遵循家庭教育特点，贯彻科学的家庭教育理念和方法；（四）家庭教育、学校教育、社会教育紧密结合、协调一致；（五）结合实际情况采取灵活多样的措施。
清单义务适用
-/
def check_bae0cf870a55_3 : Rule := ⟨.duty, "家庭教育应当符合以下要求：", ["尊重未成年人身心发展规律和个体差异", "尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益", "遵循家庭教育特点，贯彻科学的家庭教育理念和方法", "家庭教育、学校教育、社会教育紧密结合、协调一致", "结合实际情况采取灵活多样的措施"]⟩
theorem rule_bae0cf870a55_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_bae0cf870a55_3.items[k]? = some s) (a : eligible e s) :
    review check_bae0cf870a55_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bae0cf870a55_3 e k s h a
example : tests check_bae0cf870a55_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第六条（节选）　教育行政部门应当加强对中小学校、幼儿园家庭教育工作的管理，具体履行以下职责：（一）推动中小学校、幼儿园将家庭教育指导服务纳入工作计划，加强对教师和教育管理人员的培训，设立家长学校、家长委员会等，定期开展家庭教育指导服务工作；（二）将中小学校、幼儿园的家庭教育指导服务工作纳入教育督导范围，依法实施教育督导；（三）会同有关部门加强指导和监管，减轻中小学校学生作业负担和校外培训负担；（四）其他应当承担的家庭教育工作日常事务。
清单义务适用
-/
def check_bae0cf870a55_6 : Rule := ⟨.duty, "教育行政部门应当加强对中小学校、幼儿园家庭教育工作的管理，具体履行以下职责：", ["推动中小学校、幼儿园将家庭教育指导服务纳入工作计划，加强对教师和教育管理人员的培训，设立家长学校、家长委员会等，定期开展家庭教育指导服务工作", "将中小学校、幼儿园的家庭教育指导服务工作纳入教育督导范围，依法实施教育督导", "会同有关部门加强指导和监管，减轻中小学校学生作业负担和校外培训负担", "其他应当承担的家庭教育工作日常事务"]⟩
theorem rule_bae0cf870a55_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_bae0cf870a55_6.items[k]? = some s) (a : eligible e s) :
    review check_bae0cf870a55_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bae0cf870a55_6 e k s h a
example : tests check_bae0cf870a55_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第十四条（节选）　申请办理河道采砂许可证，应当提交下列资料：（一）河道采砂许可申请书；（二）营业执照及相关有效身份证明；（三）河道采砂设备和相应技术人员的有关证明文件；（四）河道采砂项目可行性论证报告及专家评审意见；（五）与第三人有利害关系的，应当提交与第三人达成的协议。
清单义务适用
-/
def check_f451e0e16617_14 : Rule := ⟨.duty, "申请办理河道采砂许可证，应当提交下列资料：", ["河道采砂许可申请书", "营业执照及相关有效身份证明", "河道采砂设备和相应技术人员的有关证明文件", "河道采砂项目可行性论证报告及专家评审意见", "与第三人有利害关系的，应当提交与第三人达成的协议"]⟩
theorem rule_f451e0e16617_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_f451e0e16617_14.items[k]? = some s) (a : eligible e s) :
    review check_f451e0e16617_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f451e0e16617_14 e k s h a
example : tests check_f451e0e16617_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
