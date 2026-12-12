import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第八条（节选）　市和县、区人民政府应当建立健全市场主体用工供需对接平台，促进人力资源精准对接，提高人力资源配置效率。
并列三项任务
-/
def check_61756dabb70e_8 : Rule := ⟨"市和县、区人民政府", "建立健全市场主体用工供需对接平台", "促进人力资源精准对接", ["提高人力资源配置效率"]⟩
theorem rule_61756dabb70e_8 (x : Record) :
    review check_61756dabb70e_8 x = .missing ↔ gap check_61756dabb70e_8 x :=
  missing_iff check_61756dabb70e_8 x
example : tests check_61756dabb70e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第九条（节选）　市和县、区人民政府应当建立健全政府性融资担保体系，制定和完善企业上市挂牌、知识产权质押融资等支持政策，拓宽市场主体融资渠道；
并列三项任务
-/
def check_61756dabb70e_9 : Rule := ⟨"市和县、区人民政府", "建立健全政府性融资担保体系", "制定和完善企业上市挂牌、知识产权质押融资等支持政策", ["拓宽市场主体融资渠道"]⟩
theorem rule_61756dabb70e_9 (x : Record) :
    review check_61756dabb70e_9 x = .missing ↔ gap check_61756dabb70e_9 x :=
  missing_iff check_61756dabb70e_9 x
example : tests check_61756dabb70e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十三条（节选）　市和县、区人民政府应当建立健全知识产权公共服务体系，支持知识产权服务机构、网点和平台建设，促进知识产权成果转化。
并列三项任务
-/
def check_61756dabb70e_13 : Rule := ⟨"市和县、区人民政府", "建立健全知识产权公共服务体系", "支持知识产权服务机构、网点和平台建设", ["促进知识产权成果转化"]⟩
theorem rule_61756dabb70e_13 (x : Record) :
    review check_61756dabb70e_13 x = .missing ↔ gap check_61756dabb70e_13 x :=
  missing_iff check_61756dabb70e_13 x
example : tests check_61756dabb70e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十五条（节选）　市和县、区人民政府应当支持工业互联网、物联网等数字经济基础设施建设，拓展规范化数据开发应用场景，引导数字经济和实体经济深度融合。
并列三项任务
-/
def check_61756dabb70e_15 : Rule := ⟨"市和县、区人民政府", "支持工业互联网、物联网等数字经济基础设施建设", "拓展规范化数据开发应用场景", ["引导数字经济和实体经济深度融合"]⟩
theorem rule_61756dabb70e_15 (x : Record) :
    review check_61756dabb70e_15 x = .missing ↔ gap check_61756dabb70e_15 x :=
  missing_iff check_61756dabb70e_15 x
example : tests check_61756dabb70e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第四条（节选）　市和县、区人民政府应当加强农村村民住房建设管理工作的领导，建立农村村民住房建设管理工作协调机制。
并列两项任务
-/
def check_ae117bee136b_4 : Rule := ⟨"市和县、区人民政府", "加强农村村民住房建设管理工作的领导", "建立农村村民住房建设管理工作协调机制", []⟩
theorem rule_ae117bee136b_4 (x : Record) :
    review check_ae117bee136b_4 x = .missing ↔ gap check_ae117bee136b_4 x :=
  missing_iff check_ae117bee136b_4 x
example : tests check_ae117bee136b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第十八条（节选）　市、县区人民政府应当培育发展居家养老服务产业，支持与健康、旅游、文化等产业融合发展，鼓励、引导社会资本投资兴办居家养老服务机构。
并列三项任务
-/
def check_a25ae08e6792_18 : Rule := ⟨"市、县区人民政府", "培育发展居家养老服务产业", "支持与健康、旅游、文化等产业融合发展", ["鼓励、引导社会资本投资兴办居家养老服务机构"]⟩
theorem rule_a25ae08e6792_18 (x : Record) :
    review check_a25ae08e6792_18 x = .missing ↔ gap check_a25ae08e6792_18 x :=
  missing_iff check_a25ae08e6792_18 x
example : tests check_a25ae08e6792_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第十九条（节选）　市、县区人民政府应当加强医疗服务与居家养老服务融合发展，支持医疗机构依法运营居家养老服务设施和居家养老服务机构依法设立老年护理站点、康复中心以及安宁疗护中心等医疗机构。
并列两项任务
-/
def check_a25ae08e6792_19 : Rule := ⟨"市、县区人民政府", "加强医疗服务与居家养老服务融合发展", "支持医疗机构依法运营居家养老服务设施和居家养老服务机构依法设立老年护理站点、康复中心以及安宁疗护中心等医疗机构", []⟩
theorem rule_a25ae08e6792_19 (x : Record) :
    review check_a25ae08e6792_19 x = .missing ↔ gap check_a25ae08e6792_19 x :=
  missing_iff check_a25ae08e6792_19 x
example : tests check_a25ae08e6792_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十二条（节选）　市、县区人民政府应当推动老年教育融入居家养老服务，提供居家老年人线上、线下教育服务。
并列两项任务
-/
def check_a25ae08e6792_22 : Rule := ⟨"市、县区人民政府", "推动老年教育融入居家养老服务", "提供居家老年人线上、线下教育服务", []⟩
theorem rule_a25ae08e6792_22 (x : Record) :
    review check_a25ae08e6792_22 x = .missing ↔ gap check_a25ae08e6792_22 x :=
  missing_iff check_a25ae08e6792_22 x
example : tests check_a25ae08e6792_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十六条（节选）　市、县区人民政府应当支持居家老年人生活设施适老化改造，配备使用适老性产品、康复辅助器具；
并列两项任务
-/
def check_a25ae08e6792_26 : Rule := ⟨"市、县区人民政府", "支持居家老年人生活设施适老化改造", "配备使用适老性产品、康复辅助器具", []⟩
theorem rule_a25ae08e6792_26 (x : Record) :
    review check_a25ae08e6792_26 x = .missing ↔ gap check_a25ae08e6792_26 x :=
  missing_iff check_a25ae08e6792_26 x
example : tests check_a25ae08e6792_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十八条（节选）　居家养老服务机构应当加强对从业人员的职业道德教育和职业技能培训，提高其职业道德素养和业务能力。
并列两项任务
-/
def check_a25ae08e6792_28 : Rule := ⟨"居家养老服务机构", "加强对从业人员的职业道德教育和职业技能培训", "提高其职业道德素养和业务能力", []⟩
theorem rule_a25ae08e6792_28 (x : Record) :
    review check_a25ae08e6792_28 x = .missing ↔ gap check_a25ae08e6792_28 x :=
  missing_iff check_a25ae08e6792_28 x
example : tests check_a25ae08e6792_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十九条（节选）　市、县区人民政府及其有关部门应当扶持、发展居家养老志愿服务组织，鼓励、引导志愿服务组织提供志愿服务。
并列两项任务
-/
def check_a25ae08e6792_29 : Rule := ⟨"市、县区人民政府及其有关部门", "扶持、发展居家养老志愿服务组织", "鼓励、引导志愿服务组织提供志愿服务", []⟩
theorem rule_a25ae08e6792_29 (x : Record) :
    review check_a25ae08e6792_29 x = .missing ↔ gap check_a25ae08e6792_29 x :=
  missing_iff check_a25ae08e6792_29 x
example : tests check_a25ae08e6792_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三十条（节选）　市、县区人民政府应当推动人工智能、物联网、云计算、大数据等信息技术在居家养老服务领域的应用，推广使用人形机器人等智能产品。
并列两项任务
-/
def check_a25ae08e6792_30 : Rule := ⟨"市、县区人民政府", "推动人工智能、物联网、云计算、大数据等信息技术在居家养老服务领域的应用", "推广使用人形机器人等智能产品", []⟩
theorem rule_a25ae08e6792_30 (x : Record) :
    review check_a25ae08e6792_30 x = .missing ↔ gap check_a25ae08e6792_30 x :=
  missing_iff check_a25ae08e6792_30 x
example : tests check_a25ae08e6792_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三十四条（节选）　市、县区人民政府应当建立健全养老服务综合监管制度，制定居家养老服务监管责任清单，明确职责分工，加强协同监管。
并列四项任务
-/
def check_a25ae08e6792_34 : Rule := ⟨"市、县区人民政府", "建立健全养老服务综合监管制度", "制定居家养老服务监管责任清单", ["明确职责分工", "加强协同监管"]⟩
theorem rule_a25ae08e6792_34 (x : Record) :
    review check_a25ae08e6792_34 x = .missing ↔ gap check_a25ae08e6792_34 x :=
  missing_iff check_a25ae08e6792_34 x
example : tests check_a25ae08e6792_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十三条（节选）　市和县、区精神文明建设指导委员会应当组织开展文明城市、文明村镇（社区）、文明单位、文明家庭、文明校园等创建活动和道德先进人物评选活动，建立健全文明行为表彰奖励和道德先进人物的礼遇、困难帮扶制度。
并列两项任务
-/
def check_13d2d2e04aa2_13 : Rule := ⟨"市和县、区精神文明建设指导委员会", "组织开展文明城市、文明村镇（社区）、文明单位、文明家庭、文明校园等创建活动和道德先进人物评选活动", "建立健全文明行为表彰奖励和道德先进人物的礼遇、困难帮扶制度", []⟩
theorem rule_13d2d2e04aa2_13 (x : Record) :
    review check_13d2d2e04aa2_13 x = .missing ↔ gap check_13d2d2e04aa2_13 x :=
  missing_iff check_13d2d2e04aa2_13 x
example : tests check_13d2d2e04aa2_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第六条（节选）　市和县、区人民政府应当鼓励、支持海绵城市科学技术研究，加强人才队伍建设，推广应用先进适用的技术、工艺、设备和材料，发挥科学技术在海绵城市建设和管理中的支撑作用。
并列四项任务
-/
def check_6f9b970f7a58_6 : Rule := ⟨"市和县、区人民政府", "鼓励、支持海绵城市科学技术研究", "加强人才队伍建设", ["推广应用先进适用的技术、工艺、设备和材料", "发挥科学技术在海绵城市建设和管理中的支撑作用"]⟩
theorem rule_6f9b970f7a58_6 (x : Record) :
    review check_6f9b970f7a58_6 x = .missing ↔ gap check_6f9b970f7a58_6 x :=
  missing_iff check_6f9b970f7a58_6 x
example : tests check_6f9b970f7a58_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十九条（节选）　市和县、区人民政府应当运用大数据、互联网等技术手段，提升海绵城市建设和管理水平。
并列两项任务
-/
def check_6f9b970f7a58_19 : Rule := ⟨"市和县、区人民政府", "运用大数据、互联网等技术手段", "提升海绵城市建设和管理水平", []⟩
theorem rule_6f9b970f7a58_19 (x : Record) :
    review check_6f9b970f7a58_19 x = .missing ↔ gap check_6f9b970f7a58_19 x :=
  missing_iff check_6f9b970f7a58_19 x
example : tests check_6f9b970f7a58_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第十一条（节选）　市和县、区人民政府应当加强饮用水质量监督以及饮用水卫生设施的建设、维护和管理，推进城乡供水一体化和规模化供水工程建设，保障饮用水安全。
并列三项任务
-/
def check_1d40e6196a55_11 : Rule := ⟨"市和县、区人民政府", "加强饮用水质量监督以及饮用水卫生设施的建设、维护和管理", "推进城乡供水一体化和规模化供水工程建设", ["保障饮用水安全"]⟩
theorem rule_1d40e6196a55_11 (x : Record) :
    review check_1d40e6196a55_11 x = .missing ↔ gap check_1d40e6196a55_11 x :=
  missing_iff check_1d40e6196a55_11 x
example : tests check_1d40e6196a55_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第十三条（节选）　市和县、区人民政府应当建立健康影响评估制度，开展健康影响评估。
并列两项任务
-/
def check_1d40e6196a55_13 : Rule := ⟨"市和县、区人民政府", "建立健康影响评估制度", "开展健康影响评估", []⟩
theorem rule_1d40e6196a55_13 (x : Record) :
    review check_1d40e6196a55_13 x = .missing ↔ gap check_1d40e6196a55_13 x :=
  missing_iff check_1d40e6196a55_13 x
example : tests check_1d40e6196a55_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第十六条（节选）　市和县、区人民政府应当健全全民健身公共服务体系，完善体育场地设施建设，组织开展和支持全民健身运动，提升公民健康水平。
并列四项任务
-/
def check_1d40e6196a55_16 : Rule := ⟨"市和县、区人民政府", "健全全民健身公共服务体系", "完善体育场地设施建设", ["组织开展和支持全民健身运动", "提升公民健康水平"]⟩
theorem rule_1d40e6196a55_16 (x : Record) :
    review check_1d40e6196a55_16 x = .missing ↔ gap check_1d40e6196a55_16 x :=
  missing_iff check_1d40e6196a55_16 x
example : tests check_1d40e6196a55_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
