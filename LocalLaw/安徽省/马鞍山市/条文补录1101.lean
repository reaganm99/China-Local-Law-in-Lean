import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第十五条（节选）　市、县（区）人民政府应当建立乡村旅游人才培养、引进和使用机制，制定政策措施，支持外出人员返乡就业创业，促进乡村旅游人才队伍建设。
并列四项任务
-/
def check_d7957285c5c0_15 : Rule := ⟨"市、县（区）人民政府", "建立乡村旅游人才培养、引进和使用机制", "制定政策措施", ["支持外出人员返乡就业创业", "促进乡村旅游人才队伍建设"]⟩
theorem rule_d7957285c5c0_15 (x : Record) :
    review check_d7957285c5c0_15 x = .missing ↔ gap check_d7957285c5c0_15 x :=
  missing_iff check_d7957285c5c0_15 x
example : tests check_d7957285c5c0_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第十七条（节选）　市、县（区）人民政府应当优化乡村旅游营商环境，制定支持乡村旅游投资的政策措施，鼓励农民、农村集体经济组织、企业等主体共同发展乡村旅游产业。
并列三项任务
-/
def check_d7957285c5c0_17 : Rule := ⟨"市、县（区）人民政府", "优化乡村旅游营商环境", "制定支持乡村旅游投资的政策措施", ["鼓励农民、农村集体经济组织、企业等主体共同发展乡村旅游产业"]⟩
theorem rule_d7957285c5c0_17 (x : Record) :
    review check_d7957285c5c0_17 x = .missing ↔ gap check_d7957285c5c0_17 x :=
  missing_iff check_d7957285c5c0_17 x
example : tests check_d7957285c5c0_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第十五条（节选）　市、县（区）人民政府卫生健康主管部门应当加强人工智能等信息化技术的综合运用，提高健康影响评估的数智化水平。
并列两项任务
-/
def check_7ec458a6a509_15 : Rule := ⟨"市、县（区）人民政府卫生健康主管部门", "加强人工智能等信息化技术的综合运用", "提高健康影响评估的数智化水平", []⟩
theorem rule_7ec458a6a509_15 (x : Record) :
    review check_7ec458a6a509_15 x = .missing ↔ gap check_7ec458a6a509_15 x :=
  missing_iff check_7ec458a6a509_15 x
example : tests check_7ec458a6a509_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十九条（节选）　市、县（区）人民政府应当采取孵化培育、公益创投等方式，支持社区养老服务组织培育发展。
并列两项任务
-/
def check_9fdd23174186_19 : Rule := ⟨"市、县（区）人民政府", "采取孵化培育、公益创投等方式", "支持社区养老服务组织培育发展", []⟩
theorem rule_9fdd23174186_19 (x : Record) :
    review check_9fdd23174186_19 x = .missing ↔ gap check_9fdd23174186_19 x :=
  missing_iff check_9fdd23174186_19 x
example : tests check_9fdd23174186_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第三十五条（节选）　市、县（区）人民政府及其卫生健康、医疗保障、民政等部门应当完善医养康养结合政策，建立健全老年健康服务体系，扶持护理型养老机构发展，保障老年人的基本健康养老服务需求。
并列四项任务
-/
def check_9fdd23174186_35 : Rule := ⟨"市、县（区）人民政府及其卫生健康、医疗保障、民政等部门", "完善医养康养结合政策", "建立健全老年健康服务体系", ["扶持护理型养老机构发展", "保障老年人的基本健康养老服务需求"]⟩
theorem rule_9fdd23174186_35 (x : Record) :
    review check_9fdd23174186_35 x = .missing ↔ gap check_9fdd23174186_35 x :=
  missing_iff check_9fdd23174186_35 x
example : tests check_9fdd23174186_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十八条（节选）　人力资源和社会保障、民政部门应当健全养老护理从业人员职业技能标准化培训体系，定期开展养老服务人才培养培训和养老护理技能等级认定工作。
并列两项任务
-/
def check_9fdd23174186_48 : Rule := ⟨"人力资源和社会保障、民政部门", "健全养老护理从业人员职业技能标准化培训体系", "定期开展养老服务人才培养培训和养老护理技能等级认定工作", []⟩
theorem rule_9fdd23174186_48 (x : Record) :
    review check_9fdd23174186_48 x = .missing ↔ gap check_9fdd23174186_48 x :=
  missing_iff check_9fdd23174186_48 x
example : tests check_9fdd23174186_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第五条（节选）　市、县（区）人民政府应当加强对城市更新工作的领导，建立协调机制，研究、解决城市更新工作中的重大问题，统筹推进城市更新工作。
并列四项任务
-/
def check_3c89a3d34a41_5 : Rule := ⟨"市、县（区）人民政府", "加强对城市更新工作的领导", "建立协调机制", ["研究、解决城市更新工作中的重大问题", "统筹推进城市更新工作"]⟩
theorem rule_3c89a3d34a41_5 (x : Record) :
    review check_3c89a3d34a41_5 x = .missing ↔ gap check_3c89a3d34a41_5 x :=
  missing_iff check_3c89a3d34a41_5 x
example : tests check_3c89a3d34a41_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十四条（节选）　市、县（区）人民政府应当建立城市更新项目全生命周期维护管理机制，支持和保障城市更新项目可持续运行。
并列两项任务
-/
def check_3c89a3d34a41_14 : Rule := ⟨"市、县（区）人民政府", "建立城市更新项目全生命周期维护管理机制", "支持和保障城市更新项目可持续运行", []⟩
theorem rule_3c89a3d34a41_14 (x : Record) :
    review check_3c89a3d34a41_14 x = .missing ↔ gap check_3c89a3d34a41_14 x :=
  missing_iff check_3c89a3d34a41_14 x
example : tests check_3c89a3d34a41_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第三十六条（节选）　市、县（区）精神文明建设指导委员会应当建立文明行为表彰奖励制度，支持和推动各种形式的群众性文明创建活动。
并列两项任务
-/
def check_7a374cbff06e_36 : Rule := ⟨"市、县（区）精神文明建设指导委员会", "建立文明行为表彰奖励制度", "支持和推动各种形式的群众性文明创建活动", []⟩
theorem rule_7a374cbff06e_36 (x : Record) :
    review check_7a374cbff06e_36 x = .missing ↔ gap check_7a374cbff06e_36 x :=
  missing_iff check_7a374cbff06e_36 x
example : tests check_7a374cbff06e_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第二十九条（节选）　市、县人民政府应当明确文物执法机构及其职能，配备相应的文物专业人员。
并列两项任务
-/
def check_ca0e308ea003_29 : Rule := ⟨"市、县人民政府", "明确文物执法机构及其职能", "配备相应的文物专业人员", []⟩
theorem rule_ca0e308ea003_29 (x : Record) :
    review check_ca0e308ea003_29 x = .missing ↔ gap check_ca0e308ea003_29 x :=
  missing_iff check_ca0e308ea003_29 x
example : tests check_ca0e308ea003_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第十四条（节选）　城市管理、公安机关交通管理、住房和城乡建设等部门应当建立执法联动机制，依法查处违法停车行为。
并列两项任务
-/
def check_c77c1758e643_14 : Rule := ⟨"城市管理、公安机关交通管理、住房和城乡建设等部门", "建立执法联动机制", "依法查处违法停车行为", []⟩
theorem rule_c77c1758e643_14 (x : Record) :
    review check_c77c1758e643_14 x = .missing ↔ gap check_c77c1758e643_14 x :=
  missing_iff check_c77c1758e643_14 x
example : tests check_c77c1758e643_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第五条（节选）　市、县（区）人民政府及有关部门应当采取多种形式宣传普及气象灾害防御知识，提高公众防灾减灾意识和能力。
并列两项任务
-/
def check_b17968234f49_5 : Rule := ⟨"市、县（区）人民政府及有关部门", "采取多种形式宣传普及气象灾害防御知识", "提高公众防灾减灾意识和能力", []⟩
theorem rule_b17968234f49_5 (x : Record) :
    review check_b17968234f49_5 x = .missing ↔ gap check_b17968234f49_5 x :=
  missing_iff check_b17968234f49_5 x
example : tests check_b17968234f49_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第十二条（节选）　市、县（区）人民政府应当制定涵盖生产、流通、消费等领域的生活垃圾源头减量制度，鼓励单位、家庭和个人实施生活垃圾减量。
并列两项任务
-/
def check_4bf8addc7eae_12 : Rule := ⟨"市、县（区）人民政府", "制定涵盖生产、流通、消费等领域的生活垃圾源头减量制度", "鼓励单位、家庭和个人实施生活垃圾减量", []⟩
theorem rule_4bf8addc7eae_12 (x : Record) :
    review check_4bf8addc7eae_12 x = .missing ↔ gap check_4bf8addc7eae_12 x :=
  missing_iff check_4bf8addc7eae_12 x
example : tests check_4bf8addc7eae_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第四条（节选）　市人民政府应当建立综合协调机制，统筹处理风景名胜区规划、建设、保护、利用和管理中的重大问题。
并列两项任务
-/
def check_0d0b2a2ed124_4 : Rule := ⟨"市人民政府", "建立综合协调机制", "统筹处理风景名胜区规划、建设、保护、利用和管理中的重大问题", []⟩
theorem rule_0d0b2a2ed124_4 (x : Record) :
    review check_0d0b2a2ed124_4 x = .missing ↔ gap check_0d0b2a2ed124_4 x :=
  missing_iff check_0d0b2a2ed124_4 x
example : tests check_0d0b2a2ed124_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强院前医疗急救人员队伍建设，合理配置人员。
并列两项任务
-/
def check_c13008f716c7_26 : Rule := ⟨"市、县（区）人民政府", "加强院前医疗急救人员队伍建设", "合理配置人员", []⟩
theorem rule_c13008f716c7_26 (x : Record) :
    review check_c13008f716c7_26 x = .missing ↔ gap check_c13008f716c7_26 x :=
  missing_iff check_c13008f716c7_26 x
example : tests check_c13008f716c7_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第二十二条（节选）　市、县（区）人民政府应当采取措施，保护与代表性项目密切相关的珍稀矿产、动物、植物等天然原材料。
并列两项任务
-/
def check_db93bfc20414_22 : Rule := ⟨"市、县（区）人民政府", "采取措施", "保护与代表性项目密切相关的珍稀矿产、动物、植物等天然原材料", []⟩
theorem rule_db93bfc20414_22 (x : Record) :
    review check_db93bfc20414_22 x = .missing ↔ gap check_db93bfc20414_22 x :=
  missing_iff check_db93bfc20414_22 x
example : tests check_db93bfc20414_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第二十四条（节选）　教育主管部门应当引导中小学校将具有本地特色的非物质文化遗产知识纳入素质教育内容，开展相关教育活动。
并列两项任务
-/
def check_db93bfc20414_24 : Rule := ⟨"教育主管部门", "引导中小学校将具有本地特色的非物质文化遗产知识纳入素质教育内容", "开展相关教育活动", []⟩
theorem rule_db93bfc20414_24 (x : Record) :
    review check_db93bfc20414_24 x = .missing ↔ gap check_db93bfc20414_24 x :=
  missing_iff check_db93bfc20414_24 x
example : tests check_db93bfc20414_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
