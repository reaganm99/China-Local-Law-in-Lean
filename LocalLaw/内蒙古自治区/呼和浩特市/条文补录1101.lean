import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第五十一条（节选）　常务委员会和各专门委员会、工作机构应当建立健全常务委员会组成人员和各专门委员会、工作机构联系代表的工作机制，支持和保障代表依法履职，扩大代表对各项工作的参与，充分发挥代表作用。
并列四项任务
-/
def check_1e6d29cf4ee6_51 : Rule := ⟨"常务委员会和各专门委员会、工作机构", "建立健全常务委员会组成人员和各专门委员会、工作机构联系代表的工作机制", "支持和保障代表依法履职", ["扩大代表对各项工作的参与", "充分发挥代表作用"]⟩
theorem rule_1e6d29cf4ee6_51 (x : Record) :
    review check_1e6d29cf4ee6_51 x = .missing ↔ gap check_1e6d29cf4ee6_51 x :=
  missing_iff check_1e6d29cf4ee6_51 x
example : tests check_1e6d29cf4ee6_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第五条（节选）　市、旗县区人民政府应当建立与物业管理工作相适应的保障机制，完善政策扶持措施，促进物业规范管理与文明和谐社区建设。
并列三项任务
-/
def check_09efb66b2d87_5 : Rule := ⟨"市、旗县区人民政府", "建立与物业管理工作相适应的保障机制", "完善政策扶持措施", ["促进物业规范管理与文明和谐社区建设"]⟩
theorem rule_09efb66b2d87_5 (x : Record) :
    review check_09efb66b2d87_5 x = .missing ↔ gap check_09efb66b2d87_5 x :=
  missing_iff check_09efb66b2d87_5 x
example : tests check_09efb66b2d87_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第六条（节选）　市、旗县区人民政府应当建立健全人民调解、行政调解、司法调解等相衔接的物业服务纠纷多元调处、化解机制，加强纠纷源头治理。
并列两项任务
-/
def check_09efb66b2d87_6 : Rule := ⟨"市、旗县区人民政府", "建立健全人民调解、行政调解、司法调解等相衔接的物业服务纠纷多元调处、化解机制", "加强纠纷源头治理", []⟩
theorem rule_09efb66b2d87_6 (x : Record) :
    review check_09efb66b2d87_6 x = .missing ↔ gap check_09efb66b2d87_6 x :=
  missing_iff check_09efb66b2d87_6 x
example : tests check_09efb66b2d87_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第三十条（节选）　物业服务人应当履行物业服务合同，健全服务质量保障体系，健全薪酬制度和员工激励制度，提高从业人员整体素质和技能水平；
并列四项任务
-/
def check_09efb66b2d87_30 : Rule := ⟨"物业服务人", "履行物业服务合同", "健全服务质量保障体系", ["健全薪酬制度和员工激励制度", "提高从业人员整体素质和技能水平"]⟩
theorem rule_09efb66b2d87_30 (x : Record) :
    review check_09efb66b2d87_30 x = .missing ↔ gap check_09efb66b2d87_30 x :=
  missing_iff check_09efb66b2d87_30 x
example : tests check_09efb66b2d87_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第十四条（节选）　市、旗县区人民政府应当传承和发扬中医药历史文化，依法保护非物质文化遗产。
并列两项任务
-/
def check_12f800b63261_14 : Rule := ⟨"市、旗县区人民政府", "传承和发扬中医药历史文化", "依法保护非物质文化遗产", []⟩
theorem rule_12f800b63261_14 (x : Record) :
    review check_12f800b63261_14 x = .missing ↔ gap check_12f800b63261_14 x :=
  missing_iff check_12f800b63261_14 x
example : tests check_12f800b63261_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第十七条（节选）　市、旗县区人民政府应当加强蒙药材资源保护管理，做好蒙药材资源普查；
并列两项任务
-/
def check_12f800b63261_17 : Rule := ⟨"市、旗县区人民政府", "加强蒙药材资源保护管理", "做好蒙药材资源普查", []⟩
theorem rule_12f800b63261_17 (x : Record) :
    review check_12f800b63261_17 x = .missing ↔ gap check_12f800b63261_17 x :=
  missing_iff check_12f800b63261_17 x
example : tests check_12f800b63261_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第六条（节选）　市、旗县区人民政府应当采取措施，鼓励、支持再生水利用的科学研究和技术开发，引进和推广新技术、新工艺、新设备，促进再生水利用，提高再生水利用率。
并列五项任务
-/
def check_f939f8f6d0f4_6 : Rule := ⟨"市、旗县区人民政府", "采取措施", "鼓励、支持再生水利用的科学研究和技术开发", ["引进和推广新技术、新工艺、新设备", "促进再生水利用", "提高再生水利用率"]⟩
theorem rule_f939f8f6d0f4_6 (x : Record) :
    review check_f939f8f6d0f4_6 x = .missing ↔ gap check_f939f8f6d0f4_6 x :=
  missing_iff check_f939f8f6d0f4_6 x
example : tests check_f939f8f6d0f4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第十八条（节选）　市、旗县区人民政府文物主管部门应当促进博物馆行业组织建设，指导行业组织活动。
并列两项任务
-/
def check_088866b86a31_18 : Rule := ⟨"市、旗县区人民政府文物主管部门", "促进博物馆行业组织建设", "指导行业组织活动", []⟩
theorem rule_088866b86a31_18 (x : Record) :
    review check_088866b86a31_18 x = .missing ↔ gap check_088866b86a31_18 x :=
  missing_iff check_088866b86a31_18 x
example : tests check_088866b86a31_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十一条（节选）　市、旗县区人民政府应当建立专业人员稳定的博物馆管理者队伍，拓宽人才汇集机制，加大博物馆专业人才引进力度，提高队伍专业化水平；
并列四项任务
-/
def check_088866b86a31_31 : Rule := ⟨"市、旗县区人民政府", "建立专业人员稳定的博物馆管理者队伍", "拓宽人才汇集机制", ["加大博物馆专业人才引进力度", "提高队伍专业化水平"]⟩
theorem rule_088866b86a31_31 (x : Record) :
    review check_088866b86a31_31 x = .missing ↔ gap check_088866b86a31_31 x :=
  missing_iff check_088866b86a31_31 x
example : tests check_088866b86a31_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十五条（节选）　市、旗县区人民政府及其文物主管部门应当推进博物馆与文化旅游融合发展，支持博物馆旅游开放，促进旅游开发与文物保护、文化传播协调发展。
并列三项任务
-/
def check_088866b86a31_35 : Rule := ⟨"市、旗县区人民政府及其文物主管部门", "推进博物馆与文化旅游融合发展", "支持博物馆旅游开放", ["促进旅游开发与文物保护、文化传播协调发展"]⟩
theorem rule_088866b86a31_35 (x : Record) :
    review check_088866b86a31_35 x = .missing ↔ gap check_088866b86a31_35 x :=
  missing_iff check_088866b86a31_35 x
example : tests check_088866b86a31_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第六条（节选）　市、旗县区人民政府应当加强对古树名木保护科学研究工作的支持，推广应用科研成果，宣传普及保护知识，提高保护管理水平。
并列四项任务
-/
def check_0f193815e908_6 : Rule := ⟨"市、旗县区人民政府", "加强对古树名木保护科学研究工作的支持", "推广应用科研成果", ["宣传普及保护知识", "提高保护管理水平"]⟩
theorem rule_0f193815e908_6 (x : Record) :
    review check_0f193815e908_6 x = .missing ↔ gap check_0f193815e908_6 x :=
  missing_iff check_0f193815e908_6 x
example : tests check_0f193815e908_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第七条（节选）　城乡规划主管部门应当加强基础地理信息数据库建设，促进各有关部门之间基础地理信息数据共享，保障城乡规划的科学制定和有效实施。
并列三项任务
-/
def check_24cb41f81f3e_7 : Rule := ⟨"城乡规划主管部门", "加强基础地理信息数据库建设", "促进各有关部门之间基础地理信息数据共享", ["保障城乡规划的科学制定和有效实施"]⟩
theorem rule_24cb41f81f3e_7 (x : Record) :
    review check_24cb41f81f3e_7 x = .missing ↔ gap check_24cb41f81f3e_7 x :=
  missing_iff check_24cb41f81f3e_7 x
example : tests check_24cb41f81f3e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第五条（节选）　市、旗县区人民政府应当加强对促进就业工作的组织领导，研究解决就业工作中的重大问题，推动本行政区域内促进就业工作。
并列三项任务
-/
def check_b867e2a67988_5 : Rule := ⟨"市、旗县区人民政府", "加强对促进就业工作的组织领导", "研究解决就业工作中的重大问题", ["推动本行政区域内促进就业工作"]⟩
theorem rule_b867e2a67988_5 (x : Record) :
    review check_b867e2a67988_5 x = .missing ↔ gap check_b867e2a67988_5 x :=
  missing_iff check_b867e2a67988_5 x
example : tests check_b867e2a67988_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十五条（节选）　市、旗县区人民政府应当完善城镇落户、住房保障、生育支持、子女入学、医疗保障、科研经费支持和人才奖励等政策，推动促进就业与人才引进、人口集聚协同发展。
并列两项任务
-/
def check_b867e2a67988_15 : Rule := ⟨"市、旗县区人民政府", "完善城镇落户、住房保障、生育支持、子女入学、医疗保障、科研经费支持和人才奖励等政策", "推动促进就业与人才引进、人口集聚协同发展", []⟩
theorem rule_b867e2a67988_15 (x : Record) :
    review check_b867e2a67988_15 x = .missing ↔ gap check_b867e2a67988_15 x :=
  missing_iff check_b867e2a67988_15 x
example : tests check_b867e2a67988_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十五条（节选）　各级公共就业服务机构应当强化常住地和就业地服务责任，完善服务清单，优化服务流程，提升服务质效。
并列四项任务
-/
def check_b867e2a67988_25 : Rule := ⟨"各级公共就业服务机构", "强化常住地和就业地服务责任", "完善服务清单", ["优化服务流程", "提升服务质效"]⟩
theorem rule_b867e2a67988_25 (x : Record) :
    review check_b867e2a67988_25 x = .missing ↔ gap check_b867e2a67988_25 x :=
  missing_iff check_b867e2a67988_25 x
example : tests check_b867e2a67988_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四十四条（节选）　市、旗县区人民政府及其有关部门应当支持残疾人辅助性就业机构建设，提供场地、资金等必要扶持，促进残疾人就业创业。
并列三项任务
-/
def check_b867e2a67988_44 : Rule := ⟨"市、旗县区人民政府及其有关部门", "支持残疾人辅助性就业机构建设", "提供场地、资金等必要扶持", ["促进残疾人就业创业"]⟩
theorem rule_b867e2a67988_44 (x : Record) :
    review check_b867e2a67988_44 x = .missing ↔ gap check_b867e2a67988_44 x :=
  missing_iff check_b867e2a67988_44 x
example : tests check_b867e2a67988_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四十九条（节选）　市、旗县区人民政府应当健全劳动关系协商协调机制、劳动人事争议多元化解机制和劳动保障监察执法体系，依法维护劳动者与用人单位合法权益。
并列两项任务
-/
def check_b867e2a67988_49 : Rule := ⟨"市、旗县区人民政府", "健全劳动关系协商协调机制、劳动人事争议多元化解机制和劳动保障监察执法体系", "依法维护劳动者与用人单位合法权益", []⟩
theorem rule_b867e2a67988_49 (x : Record) :
    review check_b867e2a67988_49 x = .missing ↔ gap check_b867e2a67988_49 x :=
  missing_iff check_b867e2a67988_49 x
example : tests check_b867e2a67988_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十八条（节选）　教育行政管理部门、各级各类学校和其他教育机构应当加强文明行为的宣传教育，组织开展学校与家庭、社会的文明共建活动。
并列两项任务
-/
def check_693b3424b1c4_28 : Rule := ⟨"教育行政管理部门、各级各类学校和其他教育机构", "加强文明行为的宣传教育", "组织开展学校与家庭、社会的文明共建活动", []⟩
theorem rule_693b3424b1c4_28 (x : Record) :
    review check_693b3424b1c4_28 x = .missing ↔ gap check_693b3424b1c4_28 x :=
  missing_iff check_693b3424b1c4_28 x
example : tests check_693b3424b1c4_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第二十三条（节选）　市、旗县区人民政府应当加强饮用水水源保护区和水源涵养区水土流失的预防和保护，开展清洁小流域建设。
并列两项任务
-/
def check_15edd20c3e19_23 : Rule := ⟨"市、旗县区人民政府", "加强饮用水水源保护区和水源涵养区水土流失的预防和保护", "开展清洁小流域建设", []⟩
theorem rule_15edd20c3e19_23 (x : Record) :
    review check_15edd20c3e19_23 x = .missing ↔ gap check_15edd20c3e19_23 x :=
  missing_iff check_15edd20c3e19_23 x
example : tests check_15edd20c3e19_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第六条（节选）　市、旗县区人民政府及其有关部门应当加强节约用水和水资源保护宣传，提高全社会节约、保护水资源意识。
并列两项任务
-/
def check_254c8a2a0995_6 : Rule := ⟨"市、旗县区人民政府及其有关部门", "加强节约用水和水资源保护宣传", "提高全社会节约、保护水资源意识", []⟩
theorem rule_254c8a2a0995_6 (x : Record) :
    review check_254c8a2a0995_6 x = .missing ↔ gap check_254c8a2a0995_6 x :=
  missing_iff check_254c8a2a0995_6 x
example : tests check_254c8a2a0995_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第四十一条（节选）　市、旗县区人民政府供水行政主管部门应当推进再生水管网规划和建设，提升再生水利用率。
并列两项任务
-/
def check_254c8a2a0995_41 : Rule := ⟨"市、旗县区人民政府供水行政主管部门", "推进再生水管网规划和建设", "提升再生水利用率", []⟩
theorem rule_254c8a2a0995_41 (x : Record) :
    review check_254c8a2a0995_41 x = .missing ↔ gap check_254c8a2a0995_41 x :=
  missing_iff check_254c8a2a0995_41 x
example : tests check_254c8a2a0995_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第四条（节选）　市、旗县区人民政府应当加强对海绵城市建设管理工作的领导，统筹推进海绵城市建设管理，建立健全海绵城市建设管理体制，协调解决海绵城市建设管理工作中的重大问题。
并列四项任务
-/
def check_ca3361116b48_4 : Rule := ⟨"市、旗县区人民政府", "加强对海绵城市建设管理工作的领导", "统筹推进海绵城市建设管理", ["建立健全海绵城市建设管理体制", "协调解决海绵城市建设管理工作中的重大问题"]⟩
theorem rule_ca3361116b48_4 (x : Record) :
    review check_ca3361116b48_4 x = .missing ↔ gap check_ca3361116b48_4 x :=
  missing_iff check_ca3361116b48_4 x
example : tests check_ca3361116b48_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第六条（节选）　市、旗县区人民政府应当建立多元化海绵城市建设投融资机制，鼓励和吸引社会资本参与海绵城市投资、建设、运营管理。
并列两项任务
-/
def check_ca3361116b48_6 : Rule := ⟨"市、旗县区人民政府", "建立多元化海绵城市建设投融资机制", "鼓励和吸引社会资本参与海绵城市投资、建设、运营管理", []⟩
theorem rule_ca3361116b48_6 (x : Record) :
    review check_ca3361116b48_6 x = .missing ↔ gap check_ca3361116b48_6 x :=
  missing_iff check_ca3361116b48_6 x
example : tests check_ca3361116b48_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第七条（节选）　市、旗县区人民政府应当制定雨水、再生水等非常规水资源利用以及有偿使用的引导政策和补贴政策，推动非常规水资源利用设施规划、建设、运营和维护等相关工作。
并列两项任务
-/
def check_ca3361116b48_7 : Rule := ⟨"市、旗县区人民政府", "制定雨水、再生水等非常规水资源利用以及有偿使用的引导政策和补贴政策", "推动非常规水资源利用设施规划、建设、运营和维护等相关工作", []⟩
theorem rule_ca3361116b48_7 (x : Record) :
    review check_ca3361116b48_7 x = .missing ↔ gap check_ca3361116b48_7 x :=
  missing_iff check_ca3361116b48_7 x
example : tests check_ca3361116b48_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第八条（节选）　市、旗县区人民政府应当加强人才队伍建设，鼓励、支持海绵城市科学技术研究，推广应用先进适用的技术、工艺、设备和材料，发挥科学技术在海绵城市建设管理中的支撑作用；
并列四项任务
-/
def check_ca3361116b48_8 : Rule := ⟨"市、旗县区人民政府", "加强人才队伍建设", "鼓励、支持海绵城市科学技术研究", ["推广应用先进适用的技术、工艺、设备和材料", "发挥科学技术在海绵城市建设管理中的支撑作用"]⟩
theorem rule_ca3361116b48_8 (x : Record) :
    review check_ca3361116b48_8 x = .missing ↔ gap check_ca3361116b48_8 x :=
  missing_iff check_ca3361116b48_8 x
example : tests check_ca3361116b48_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第九条（节选）　国家机关、社会团体、企事业单位及其他组织应当配备专兼职爱国卫生工作人员，接受当地爱卫会的指导、监督和检查。
并列两项任务
-/
def check_0efe65f382f1_9 : Rule := ⟨"国家机关、社会团体、企事业单位及其他组织", "配备专兼职爱国卫生工作人员", "接受当地爱卫会的指导、监督和检查", []⟩
theorem rule_0efe65f382f1_9 (x : Record) :
    review check_0efe65f382f1_9 x = .missing ↔ gap check_0efe65f382f1_9 x :=
  missing_iff check_0efe65f382f1_9 x
example : tests check_0efe65f382f1_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第十八条（节选）　环境保护、城管执法、农业等行政主管部门应当加强对落叶和秸秆焚烧的监管，推广秸秆综合利用。
并列两项任务
-/
def check_0efe65f382f1_18 : Rule := ⟨"环境保护、城管执法、农业等行政主管部门", "加强对落叶和秸秆焚烧的监管", "推广秸秆综合利用", []⟩
theorem rule_0efe65f382f1_18 (x : Record) :
    review check_0efe65f382f1_18 x = .missing ↔ gap check_0efe65f382f1_18 x :=
  missing_iff check_0efe65f382f1_18 x
example : tests check_0efe65f382f1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第三十四条（节选）　党政机关、企事业单位应当落实工间操制度，建立职工健身团队，开展符合人群特点的健身和竞赛活动。
并列三项任务
-/
def check_0efe65f382f1_34 : Rule := ⟨"党政机关、企事业单位", "落实工间操制度", "建立职工健身团队", ["开展符合人群特点的健身和竞赛活动"]⟩
theorem rule_0efe65f382f1_34 (x : Record) :
    review check_0efe65f382f1_34 x = .missing ↔ gap check_0efe65f382f1_34 x :=
  missing_iff check_0efe65f382f1_34 x
example : tests check_0efe65f382f1_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第二十一条（节选）　市、有关旗县区人民政府及科学技术、金融管理等部门应当建立政府引导、市场参与的多元化投入机制，强化产业基金引导撬动作用，支持生物制造产业集聚发展。
并列三项任务
-/
def check_e636eba15350_21 : Rule := ⟨"市、有关旗县区人民政府及科学技术、金融管理等部门", "建立政府引导、市场参与的多元化投入机制", "强化产业基金引导撬动作用", ["支持生物制造产业集聚发展"]⟩
theorem rule_e636eba15350_21 (x : Record) :
    review check_e636eba15350_21 x = .missing ↔ gap check_e636eba15350_21 x :=
  missing_iff check_e636eba15350_21 x
example : tests check_e636eba15350_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第二十二条（节选）　市、有关旗县区人民政府应当建立健全生物制造产业人才培养、引进、使用和激励机制，扩大产业技能人才供给，促进高层次人才聚集。
并列三项任务
-/
def check_e636eba15350_22 : Rule := ⟨"市、有关旗县区人民政府", "建立健全生物制造产业人才培养、引进、使用和激励机制", "扩大产业技能人才供给", ["促进高层次人才聚集"]⟩
theorem rule_e636eba15350_22 (x : Record) :
    review check_e636eba15350_22 x = .missing ↔ gap check_e636eba15350_22 x :=
  missing_iff check_e636eba15350_22 x
example : tests check_e636eba15350_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第二十三条（节选）　市、有关旗县区人民政府及其市场监督管理等部门应当加强生物制造领域知识产权保护，加大对相关专利研究开发、预审、申请、维护、运用等服务的支持力度；
并列两项任务
-/
def check_e636eba15350_23 : Rule := ⟨"市、有关旗县区人民政府及其市场监督管理等部门", "加强生物制造领域知识产权保护", "加大对相关专利研究开发、预审、申请、维护、运用等服务的支持力度", []⟩
theorem rule_e636eba15350_23 (x : Record) :
    review check_e636eba15350_23 x = .missing ↔ gap check_e636eba15350_23 x :=
  missing_iff check_e636eba15350_23 x
example : tests check_e636eba15350_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第二十六条（节选）　金融机构、地方金融组织应当加强对资金异常流动情况、非法资金外流通道及其他非法金融活动的监测，防范化解重大经济金融风险。
并列两项任务
-/
def check_926fa9078f70_26 : Rule := ⟨"金融机构、地方金融组织", "加强对资金异常流动情况、非法资金外流通道及其他非法金融活动的监测", "防范化解重大经济金融风险", []⟩
theorem rule_926fa9078f70_26 (x : Record) :
    review check_926fa9078f70_26 x = .missing ↔ gap check_926fa9078f70_26 x :=
  missing_iff check_926fa9078f70_26 x
example : tests check_926fa9078f70_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第二十八条（节选）　卫生健康主管部门、医疗机构应当建立健全医疗纠纷预防和处置制度，加强宣传疏导，引导医患双方依法解决医疗纠纷。
并列三项任务
-/
def check_926fa9078f70_28 : Rule := ⟨"卫生健康主管部门、医疗机构", "建立健全医疗纠纷预防和处置制度", "加强宣传疏导", ["引导医患双方依法解决医疗纠纷"]⟩
theorem rule_926fa9078f70_28 (x : Record) :
    review check_926fa9078f70_28 x = .missing ↔ gap check_926fa9078f70_28 x :=
  missing_iff check_926fa9078f70_28 x
example : tests check_926fa9078f70_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十六条（节选）　物业服务人应当执行人民政府依法实施的应急处置措施和其他管理措施，配合做好社区治理工作。
并列两项任务
-/
def check_926fa9078f70_56 : Rule := ⟨"物业服务人", "执行人民政府依法实施的应急处置措施和其他管理措施", "配合做好社区治理工作", []⟩
theorem rule_926fa9078f70_56 (x : Record) :
    review check_926fa9078f70_56 x = .missing ↔ gap check_926fa9078f70_56 x :=
  missing_iff check_926fa9078f70_56 x
example : tests check_926fa9078f70_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第五条（节选）　科学技术协会和其他社会团体、学术组织应当开展经常性、群众性科学技术普及活动，组织学术技术交流。
并列两项任务
-/
def check_adc4bb2b4d44_5 : Rule := ⟨"科学技术协会和其他社会团体、学术组织", "开展经常性、群众性科学技术普及活动", "组织学术技术交流", []⟩
theorem rule_adc4bb2b4d44_5 (x : Record) :
    review check_adc4bb2b4d44_5 x = .missing ↔ gap check_adc4bb2b4d44_5 x :=
  missing_iff check_adc4bb2b4d44_5 x
example : tests check_adc4bb2b4d44_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第十一条（节选）　市人民政府应当整合各类科学技术资源，建设全市科学技术资源信息平台；
并列两项任务
-/
def check_adc4bb2b4d44_11 : Rule := ⟨"市人民政府", "整合各类科学技术资源", "建设全市科学技术资源信息平台", []⟩
theorem rule_adc4bb2b4d44_11 (x : Record) :
    review check_adc4bb2b4d44_11 x = .missing ↔ gap check_adc4bb2b4d44_11 x :=
  missing_iff check_adc4bb2b4d44_11 x
example : tests check_adc4bb2b4d44_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第十五条（节选）　市人民政府应当发挥知识产权行政执法作用，支持建立以行业协会为主导的知识产权联盟和维权援助机制。
并列两项任务
-/
def check_adc4bb2b4d44_15 : Rule := ⟨"市人民政府", "发挥知识产权行政执法作用", "支持建立以行业协会为主导的知识产权联盟和维权援助机制", []⟩
theorem rule_adc4bb2b4d44_15 (x : Record) :
    review check_adc4bb2b4d44_15 x = .missing ↔ gap check_adc4bb2b4d44_15 x :=
  missing_iff check_adc4bb2b4d44_15 x
example : tests check_adc4bb2b4d44_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第四条（节选）　市、旗县区人民政府应当加强对网络虚假信息治理工作的领导，建立健全网络虚假信息综合治理工作协调机制，协调解决网络虚假信息治理有关重大事项，统筹推进网络虚假信息治理工作。
并列四项任务
-/
def check_fd355c1b82ca_4 : Rule := ⟨"市、旗县区人民政府", "加强对网络虚假信息治理工作的领导", "建立健全网络虚假信息综合治理工作协调机制", ["协调解决网络虚假信息治理有关重大事项", "统筹推进网络虚假信息治理工作"]⟩
theorem rule_fd355c1b82ca_4 (x : Record) :
    review check_fd355c1b82ca_4 x = .missing ↔ gap check_fd355c1b82ca_4 x :=
  missing_iff check_fd355c1b82ca_4 x
example : tests check_fd355c1b82ca_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第六条（节选）　市、旗县区人民政府及有关部门应当组织开展网络虚假信息治理宣传教育，指导、督促有关单位做好网络虚假信息治理宣传教育工作，推动形成全社会健康文明用网的良好氛围。
并列三项任务
-/
def check_fd355c1b82ca_6 : Rule := ⟨"市、旗县区人民政府及有关部门", "组织开展网络虚假信息治理宣传教育", "指导、督促有关单位做好网络虚假信息治理宣传教育工作", ["推动形成全社会健康文明用网的良好氛围"]⟩
theorem rule_fd355c1b82ca_6 (x : Record) :
    review check_fd355c1b82ca_6 x = .missing ↔ gap check_fd355c1b82ca_6 x :=
  missing_iff check_fd355c1b82ca_6 x
example : tests check_fd355c1b82ca_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第二十三条（节选）　市人民政府和新城区、赛罕区人民政府应当组织公安、交通、应急管理等部门建立健全大客流应对机制，加强对文化轴带内人群聚集相关安全风险的评估、预防和突发事件的应急处置。
并列两项任务
-/
def check_81a747b44da5_23 : Rule := ⟨"市人民政府和新城区、赛罕区人民政府", "组织公安、交通、应急管理等部门建立健全大客流应对机制", "加强对文化轴带内人群聚集相关安全风险的评估、预防和突发事件的应急处置", []⟩
theorem rule_81a747b44da5_23 (x : Record) :
    review check_81a747b44da5_23 x = .missing ↔ gap check_81a747b44da5_23 x :=
  missing_iff check_81a747b44da5_23 x
example : tests check_81a747b44da5_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十四条（节选）　市、区人民政府应当督促街道办事处做好应急物资储备保障，指导街道办事处做好应急准备工作，强化应急状态下对街道办事处人、财、物的支持。
并列三项任务
-/
def check_f0d140b1bfe4_24 : Rule := ⟨"市、区人民政府", "督促街道办事处做好应急物资储备保障", "指导街道办事处做好应急准备工作", ["强化应急状态下对街道办事处人、财、物的支持"]⟩
theorem rule_f0d140b1bfe4_24 (x : Record) :
    review check_f0d140b1bfe4_24 x = .missing ↔ gap check_f0d140b1bfe4_24 x :=
  missing_iff check_f0d140b1bfe4_24 x
example : tests check_f0d140b1bfe4_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十八条（节选）　市、区人民政府应当建立网格员工作岗位薪酬制度并完善动态调整机制，落实网格员社会保险待遇。
并列两项任务
-/
def check_f0d140b1bfe4_28 : Rule := ⟨"市、区人民政府", "建立网格员工作岗位薪酬制度并完善动态调整机制", "落实网格员社会保险待遇", []⟩
theorem rule_f0d140b1bfe4_28 (x : Record) :
    review check_f0d140b1bfe4_28 x = .missing ↔ gap check_f0d140b1bfe4_28 x :=
  missing_iff check_f0d140b1bfe4_28 x
example : tests check_f0d140b1bfe4_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三十八条（节选）　市、区人民政府应当建立健全街道办事处激励制度和容错纠错机制，鼓励担当作为。
并列两项任务
-/
def check_f0d140b1bfe4_38 : Rule := ⟨"市、区人民政府", "建立健全街道办事处激励制度和容错纠错机制", "鼓励担当作为", []⟩
theorem rule_f0d140b1bfe4_38 (x : Record) :
    review check_f0d140b1bfe4_38 x = .missing ↔ gap check_f0d140b1bfe4_38 x :=
  missing_iff check_f0d140b1bfe4_38 x
example : tests check_f0d140b1bfe4_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
