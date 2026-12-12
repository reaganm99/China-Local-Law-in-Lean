import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第十一条（节选）　市、县（区）人民政府应当制定农作物秸秆利用工作方案，加大财税、信贷、政府采购等政策支持，统筹推进农作物秸秆利用。
并列三项任务
-/
def check_16ae6e7e3757_11 : Rule := ⟨"市、县（区）人民政府", "制定农作物秸秆利用工作方案", "加大财税、信贷、政府采购等政策支持", ["统筹推进农作物秸秆利用"]⟩
theorem rule_16ae6e7e3757_11 (x : Record) :
    review check_16ae6e7e3757_11 x = .missing ↔ gap check_16ae6e7e3757_11 x :=
  missing_iff check_16ae6e7e3757_11 x
example : tests check_16ae6e7e3757_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第十二条（节选）　市、县（区）人民政府应当完善农作物秸秆利用方式，促进农作物秸秆饲料化、肥料化、能源化、食用菌基料化、工业原料化等综合利用。
并列两项任务
-/
def check_16ae6e7e3757_12 : Rule := ⟨"市、县（区）人民政府", "完善农作物秸秆利用方式", "促进农作物秸秆饲料化、肥料化、能源化、食用菌基料化、工业原料化等综合利用", []⟩
theorem rule_16ae6e7e3757_12 (x : Record) :
    review check_16ae6e7e3757_12 x = .missing ↔ gap check_16ae6e7e3757_12 x :=
  missing_iff check_16ae6e7e3757_12 x
example : tests check_16ae6e7e3757_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第十三条（节选）　市、县（区）人民政府应当建立完善县、乡、村三级收储运体系，推进农作物秸秆收储运专业化、标准化、市场化建设。
并列两项任务
-/
def check_16ae6e7e3757_13 : Rule := ⟨"市、县（区）人民政府", "建立完善县、乡、村三级收储运体系", "推进农作物秸秆收储运专业化、标准化、市场化建设", []⟩
theorem rule_16ae6e7e3757_13 (x : Record) :
    review check_16ae6e7e3757_13 x = .missing ↔ gap check_16ae6e7e3757_13 x :=
  missing_iff check_16ae6e7e3757_13 x
example : tests check_16ae6e7e3757_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第十九条（节选）　市、县（区）人民政府及其有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会应当开展农作物秸秆露天禁烧的宣传教育，普及农作物秸秆利用知识。
并列两项任务
-/
def check_16ae6e7e3757_19 : Rule := ⟨"市、县（区）人民政府及其有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会", "开展农作物秸秆露天禁烧的宣传教育", "普及农作物秸秆利用知识", []⟩
theorem rule_16ae6e7e3757_19 (x : Record) :
    review check_16ae6e7e3757_19 x = .missing ↔ gap check_16ae6e7e3757_19 x :=
  missing_iff check_16ae6e7e3757_19 x
example : tests check_16ae6e7e3757_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第五条（节选）　市、县（区）人民政府应当加强管廊工作的领导，建立健全协调机制，统筹协调本市管廊规划、建设、运营和管理中的重大问题。
并列三项任务
-/
def check_f63c41f8068a_5 : Rule := ⟨"市、县（区）人民政府", "加强管廊工作的领导", "建立健全协调机制", ["统筹协调本市管廊规划、建设、运营和管理中的重大问题"]⟩
theorem rule_f63c41f8068a_5 (x : Record) :
    review check_f63c41f8068a_5 x = .missing ↔ gap check_f63c41f8068a_5 x :=
  missing_iff check_f63c41f8068a_5 x
example : tests check_f63c41f8068a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立健全综合执法协调机制，组织协调解决综合执法工作中的重大问题。
并列两项任务
-/
def check_8915c30b0427_28 : Rule := ⟨"市、县（区）人民政府", "建立健全综合执法协调机制", "组织协调解决综合执法工作中的重大问题", []⟩
theorem rule_8915c30b0427_28 (x : Record) :
    review check_8915c30b0427_28 x = .missing ↔ gap check_8915c30b0427_28 x :=
  missing_iff check_8915c30b0427_28 x
example : tests check_8915c30b0427_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当加强城镇再生水利用管理宣传和知识普及，引导全社会共同理解、关心、支持再生水利用工作。
并列两项任务
-/
def check_fb37517ae2c8_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强城镇再生水利用管理宣传和知识普及", "引导全社会共同理解、关心、支持再生水利用工作", []⟩
theorem rule_fb37517ae2c8_7 (x : Record) :
    review check_fb37517ae2c8_7 x = .missing ↔ gap check_fb37517ae2c8_7 x :=
  missing_iff check_fb37517ae2c8_7 x
example : tests check_fb37517ae2c8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立健全平台诉求办理考核工作机制，制定以响应率、解决率、满意率为主要指标的考核办法。
并列两项任务
-/
def check_6a8630801f77_28 : Rule := ⟨"市、县（区）人民政府", "建立健全平台诉求办理考核工作机制", "制定以响应率、解决率、满意率为主要指标的考核办法", []⟩
theorem rule_6a8630801f77_28 (x : Record) :
    review check_6a8630801f77_28 x = .missing ↔ gap check_6a8630801f77_28 x :=
  missing_iff check_6a8630801f77_28 x
example : tests check_6a8630801f77_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第十四条（节选）　市、县（区）人民政府应当推进健康城市、健康县（区）、健康乡（镇）和健康社区（村）建设，优化健康服务，倡导健康文化，构建健康社会。
并列四项任务
-/
def check_e01d2490cd33_14 : Rule := ⟨"市、县（区）人民政府", "推进健康城市、健康县（区）、健康乡（镇）和健康社区（村）建设", "优化健康服务", ["倡导健康文化", "构建健康社会"]⟩
theorem rule_e01d2490cd33_14 (x : Record) :
    review check_e01d2490cd33_14 x = .missing ↔ gap check_e01d2490cd33_14 x :=
  missing_iff check_e01d2490cd33_14 x
example : tests check_e01d2490cd33_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第二十条（节选）　市、县（区）人民政府应当制定和实施健康教育与健康促进规划，加强健康教育专业机构和人才队伍建设，建立健全健康教育与健康促进工作体系。
并列三项任务
-/
def check_e01d2490cd33_20 : Rule := ⟨"市、县（区）人民政府", "制定和实施健康教育与健康促进规划", "加强健康教育专业机构和人才队伍建设", ["建立健全健康教育与健康促进工作体系"]⟩
theorem rule_e01d2490cd33_20 (x : Record) :
    review check_e01d2490cd33_20 x = .missing ↔ gap check_e01d2490cd33_20 x :=
  missing_iff check_e01d2490cd33_20 x
example : tests check_e01d2490cd33_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第六条（节选）　市人民政府、祖厉河流域县级人民政府应当建立祖厉河流域水环境保护联席会议制度，完善祖厉河流域跨部门、跨区域的流域联合执法协同机制。
并列两项任务
-/
def check_0dfddc58cb18_6 : Rule := ⟨"市人民政府、祖厉河流域县级人民政府", "建立祖厉河流域水环境保护联席会议制度", "完善祖厉河流域跨部门、跨区域的流域联合执法协同机制", []⟩
theorem rule_0dfddc58cb18_6 (x : Record) :
    review check_0dfddc58cb18_6 x = .missing ↔ gap check_0dfddc58cb18_6 x :=
  missing_iff check_0dfddc58cb18_6 x
example : tests check_0dfddc58cb18_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第二十一条（节选）　市人民政府、祖厉河流域县级人民政府应当加强祖厉河防洪工程建设和管理，开展祖厉河堤防、河道、护岸综合治理，维护河床稳定，提升防洪能力。
并列四项任务
-/
def check_0dfddc58cb18_21 : Rule := ⟨"市人民政府、祖厉河流域县级人民政府", "加强祖厉河防洪工程建设和管理", "开展祖厉河堤防、河道、护岸综合治理", ["维护河床稳定", "提升防洪能力"]⟩
theorem rule_0dfddc58cb18_21 (x : Record) :
    review check_0dfddc58cb18_21 x = .missing ↔ gap check_0dfddc58cb18_21 x :=
  missing_iff check_0dfddc58cb18_21 x
example : tests check_0dfddc58cb18_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第二十七条（节选）　市人民政府、祖厉河流域县级人民政府应当加强祖厉河流域城镇污水集中处理及配套管网建设，提高城镇污水收集率和处理率。
并列两项任务
-/
def check_0dfddc58cb18_27 : Rule := ⟨"市人民政府、祖厉河流域县级人民政府", "加强祖厉河流域城镇污水集中处理及配套管网建设", "提高城镇污水收集率和处理率", []⟩
theorem rule_0dfddc58cb18_27 (x : Record) :
    review check_0dfddc58cb18_27 x = .missing ↔ gap check_0dfddc58cb18_27 x :=
  missing_iff check_0dfddc58cb18_27 x
example : tests check_0dfddc58cb18_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第二十八条（节选）　市人民政府、祖厉河流域县级人民政府应当统筹规划建设农村生活垃圾和生活污水处理设施，推进农村生活垃圾收运处置和生活污水集中处理，提升农村生活垃圾无害化处理水平和农村生活污水治理率。
并列三项任务
-/
def check_0dfddc58cb18_28 : Rule := ⟨"市人民政府、祖厉河流域县级人民政府", "统筹规划建设农村生活垃圾和生活污水处理设施", "推进农村生活垃圾收运处置和生活污水集中处理", ["提升农村生活垃圾无害化处理水平和农村生活污水治理率"]⟩
theorem rule_0dfddc58cb18_28 (x : Record) :
    review check_0dfddc58cb18_28 x = .missing ↔ gap check_0dfddc58cb18_28 x :=
  missing_iff check_0dfddc58cb18_28 x
example : tests check_0dfddc58cb18_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第三十九条（节选）　市人民政府、祖厉河流域县级人民政府及其有关部门和检察机关应当建立健全祖厉河流域水环境行政执法与公益诉讼协作机制，保障祖厉河流域水环境安全。
并列两项任务
-/
def check_0dfddc58cb18_39 : Rule := ⟨"市人民政府、祖厉河流域县级人民政府及其有关部门和检察机关", "建立健全祖厉河流域水环境行政执法与公益诉讼协作机制", "保障祖厉河流域水环境安全", []⟩
theorem rule_0dfddc58cb18_39 (x : Record) :
    review check_0dfddc58cb18_39 x = .missing ↔ gap check_0dfddc58cb18_39 x :=
  missing_iff check_0dfddc58cb18_39 x
example : tests check_0dfddc58cb18_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第十九条（节选）　市、县（区）人民政府应当统筹推进黄河自然景观与文化遗产协同保护，加强自然保护地内的文化遗产保护，建立健全自然生态与黄河文化遗产协同保护长效机制。
并列三项任务
-/
def check_4f6fbe856662_19 : Rule := ⟨"市、县（区）人民政府", "统筹推进黄河自然景观与文化遗产协同保护", "加强自然保护地内的文化遗产保护", ["建立健全自然生态与黄河文化遗产协同保护长效机制"]⟩
theorem rule_4f6fbe856662_19 (x : Record) :
    review check_4f6fbe856662_19 x = .missing ↔ gap check_4f6fbe856662_19 x :=
  missing_iff check_4f6fbe856662_19 x
example : tests check_4f6fbe856662_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十条（节选）　市、县（区）人民政府地名行政主管部门应当建立本地区行政区划和地名文物名录，推动行政区划历史文化和地名文化遗产保护传承的实体化、科学化。
并列两项任务
-/
def check_4f6fbe856662_20 : Rule := ⟨"市、县（区）人民政府地名行政主管部门", "建立本地区行政区划和地名文物名录", "推动行政区划历史文化和地名文化遗产保护传承的实体化、科学化", []⟩
theorem rule_4f6fbe856662_20 (x : Record) :
    review check_4f6fbe856662_20 x = .missing ↔ gap check_4f6fbe856662_20 x :=
  missing_iff check_4f6fbe856662_20 x
example : tests check_4f6fbe856662_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十四条（节选）　市、县（区）人民政府应当组织开展历史文化遗产数字复原，加强黄河文化数字化、信息化、智能化保护，发展数字文创、智慧旅游、沉浸式体验等新型业态，推动文化装备制造、传播服务等全链条数字化转型，提升公共文化服务数字化水平，促进黄河文化数字化发展。
并列六项任务
-/
def check_4f6fbe856662_34 : Rule := ⟨"市、县（区）人民政府", "组织开展历史文化遗产数字复原", "加强黄河文化数字化、信息化、智能化保护", ["发展数字文创、智慧旅游、沉浸式体验等新型业态", "推动文化装备制造、传播服务等全链条数字化转型", "提升公共文化服务数字化水平", "促进黄河文化数字化发展"]⟩
theorem rule_4f6fbe856662_34 (x : Record) :
    review check_4f6fbe856662_34 x = .missing ↔ gap check_4f6fbe856662_34 x :=
  missing_iff check_4f6fbe856662_34 x
example : tests check_4f6fbe856662_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十五条（节选）　市、县（区）人民政府应当加强黄河文化国际传播能力建设，支持文化机构、学术团体、企业等开展国际文化合作。
并列两项任务
-/
def check_4f6fbe856662_35 : Rule := ⟨"市、县（区）人民政府", "加强黄河文化国际传播能力建设", "支持文化机构、学术团体、企业等开展国际文化合作", []⟩
theorem rule_4f6fbe856662_35 (x : Record) :
    review check_4f6fbe856662_35 x = .missing ↔ gap check_4f6fbe856662_35 x :=
  missing_iff check_4f6fbe856662_35 x
example : tests check_4f6fbe856662_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四十九条（节选）　市、县（区）人民政府及其有关部门应当建立黄河文化保护人才引进、培养和激励机制，鼓励、支持文化专业人员、高校毕业生和志愿者到基层工作，扶持和培养黄河文化遗产保护修复、研究传承、宣传推广、文旅开发、资源管理等人才，加强黄河文化保护队伍建设。
并列四项任务
-/
def check_4f6fbe856662_49 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立黄河文化保护人才引进、培养和激励机制", "鼓励、支持文化专业人员、高校毕业生和志愿者到基层工作", ["扶持和培养黄河文化遗产保护修复、研究传承、宣传推广、文旅开发、资源管理等人才", "加强黄河文化保护队伍建设"]⟩
theorem rule_4f6fbe856662_49 (x : Record) :
    review check_4f6fbe856662_49 x = .missing ↔ gap check_4f6fbe856662_49 x :=
  missing_iff check_4f6fbe856662_49 x
example : tests check_4f6fbe856662_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
