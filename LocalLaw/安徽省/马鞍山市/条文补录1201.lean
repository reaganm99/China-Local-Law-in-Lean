import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第三十四条（节选）　实行信用信息异议处理和信用修复制度，市场主体提出异议的信用信息，有关部门应当及时核查处理。
及时办理
-/
def check_1135e221887c_34 : Rule := ⟨.time, "实行信用信息异议处理和信用修复制度，市场主体提出异议的信用信息，有关部门", "及时", "核查处理"⟩
theorem rule_1135e221887c_34 (e : Evidence) :
    review check_1135e221887c_34 e = .complete ↔ fulfilled check_1135e221887c_34 e :=
  complete_iff check_1135e221887c_34 e
example : tests check_1135e221887c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第十八条（节选）　犬只伤害他人的，养犬人应当及时将被伤害人送至医疗机构诊治。
及时办理
-/
def check_816d71ce1a18_18 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "及时", "将被伤害人送至医疗机构诊治"⟩
theorem rule_816d71ce1a18_18 (e : Evidence) :
    review check_816d71ce1a18_18 e = .complete ↔ fulfilled check_816d71ce1a18_18 e :=
  complete_iff check_816d71ce1a18_18 e
example : tests check_816d71ce1a18_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第三十二条（节选）　养老机构收费项目和标准应当向社会公布并接受监督。
社会公开
-/
def check_9fdd23174186_32 : Rule := ⟨.publicNotice, "养老机构收费项目和标准", "向社会", "公布并接受监督"⟩
theorem rule_9fdd23174186_32 (e : Evidence) :
    review check_9fdd23174186_32 e = .complete ↔ fulfilled check_9fdd23174186_32 e :=
  complete_iff check_9fdd23174186_32 e
example : tests check_9fdd23174186_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五十六条（节选）　养老服务组织在备案环节应当按照有关规定提交书面承诺并向社会公开。
依指定依据办理
-/
def check_9fdd23174186_56 : Rule := ⟨.basis, "养老服务组织在备案环节", "按照有关规定", "提交书面承诺并向社会公开"⟩
theorem rule_9fdd23174186_56 (e : Evidence) :
    review check_9fdd23174186_56 e = .complete ↔ fulfilled check_9fdd23174186_56 e :=
  complete_iff check_9fdd23174186_56 e
example : tests check_9fdd23174186_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十九条（节选）　市、县（区）人民政府应当按照有关规定进行处理。
依指定依据办理
-/
def check_3c89a3d34a41_19 : Rule := ⟨.basis, "市、县（区）人民政府", "按照有关规定", "进行处理"⟩
theorem rule_3c89a3d34a41_19 (e : Evidence) :
    review check_3c89a3d34a41_19 e = .complete ↔ fulfilled check_3c89a3d34a41_19 e :=
  complete_iff check_3c89a3d34a41_19 e
example : tests check_3c89a3d34a41_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第十五条（节选）　对不听劝阻的，应当及时报告当地卫生健康管理部门，
及时办理
-/
def check_7a374cbff06e_15 : Rule := ⟨.time, "对不听劝阻的，", "及时", "报告当地卫生健康管理部门"⟩
theorem rule_7a374cbff06e_15 (e : Evidence) :
    review check_7a374cbff06e_15 e = .complete ↔ fulfilled check_7a374cbff06e_15 e :=
  complete_iff check_7a374cbff06e_15 e
example : tests check_7a374cbff06e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第二十四条（节选）　各级各类学校应当定期组织学生到博物馆、纪念馆、档案馆、文物保护单位开展爱国主义、革命传统、中华优秀文化等主题的教育实践活动或者研学活动。
周期办理
-/
def check_ca0e308ea003_24 : Rule := ⟨.period, "各级各类学校", "定期", "组织学生到博物馆、纪念馆、档案馆、文物保护单位开展爱国主义、革命传统、中华优秀文化等主题的教育实践活动或者研学活动"⟩
theorem rule_ca0e308ea003_24 (e : Evidence) :
    review check_ca0e308ea003_24 e = .complete ↔ fulfilled check_ca0e308ea003_24 e :=
  complete_iff check_ca0e308ea003_24 e
example : tests check_ca0e308ea003_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第九条（节选）　停车设施的管理人、信息服务企业应当按照法律、法规规定履行数据安全保护义务，
依指定依据办理
-/
def check_c77c1758e643_9 : Rule := ⟨.basis, "停车设施的管理人、信息服务企业", "按照法律、法规规定", "履行数据安全保护义务"⟩
theorem rule_c77c1758e643_9 (e : Evidence) :
    review check_c77c1758e643_9 e = .complete ↔ fulfilled check_c77c1758e643_9 e :=
  complete_iff check_c77c1758e643_9 e
example : tests check_c77c1758e643_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第十条（节选）　天气情况发生变化，应当及时更新或者解除气象灾害预警信号。
及时办理
-/
def check_b17968234f49_10 : Rule := ⟨.time, "天气情况发生变化，", "及时", "更新或者解除气象灾害预警信号"⟩
theorem rule_b17968234f49_10 (e : Evidence) :
    review check_b17968234f49_10 e = .complete ↔ fulfilled check_b17968234f49_10 e :=
  complete_iff check_b17968234f49_10 e
example : tests check_b17968234f49_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第十二条（节选）　启动和终止气象灾害应急预案，应当及时向社会公布，
及时办理
-/
def check_b17968234f49_12 : Rule := ⟨.time, "启动和终止气象灾害应急预案，", "及时", "向社会公布"⟩
theorem rule_b17968234f49_12 (e : Evidence) :
    review check_b17968234f49_12 e = .complete ↔ fulfilled check_b17968234f49_12 e :=
  complete_iff check_b17968234f49_12 e
example : tests check_b17968234f49_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第三十一条（节选）　城市管理行政主管部门应当向社会公开聘请生活垃圾分类社会监督员，
社会公开
-/
def check_4bf8addc7eae_31 : Rule := ⟨.publicNotice, "城市管理行政主管部门", "向社会", "公开聘请生活垃圾分类社会监督员"⟩
theorem rule_4bf8addc7eae_31 (e : Evidence) :
    review check_4bf8addc7eae_31 e = .complete ↔ fulfilled check_4bf8addc7eae_31 e :=
  complete_iff check_4bf8addc7eae_31 e
example : tests check_4bf8addc7eae_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第三十四条（节选）　城市管理行政主管部门应当及时调查和依法处理，
及时办理
-/
def check_4bf8addc7eae_34 : Rule := ⟨.time, "城市管理行政主管部门", "及时", "调查和依法处理"⟩
theorem rule_4bf8addc7eae_34 (e : Evidence) :
    review check_4bf8addc7eae_34 e = .complete ↔ fulfilled check_4bf8addc7eae_34 e :=
  complete_iff check_4bf8addc7eae_34 e
example : tests check_4bf8addc7eae_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第二十七条（节选）　市场监督管理部门接到电梯安全事故报告后，应当立即赶赴事故现场，
立即办理
-/
def check_65c545c4f346_27 : Rule := ⟨.time, "市场监督管理部门接到电梯安全事故报告后，", "立即", "赶赴事故现场"⟩
theorem rule_65c545c4f346_27 (e : Evidence) :
    review check_65c545c4f346_27 e = .complete ↔ fulfilled check_65c545c4f346_27 e :=
  complete_iff check_65c545c4f346_27 e
example : tests check_65c545c4f346_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第八条（节选）　风景区管委会应当及时将经批准的风景名胜区规划向社会公布，
及时办理
-/
def check_0d0b2a2ed124_8 : Rule := ⟨.time, "风景区管委会", "及时", "将经批准的风景名胜区规划向社会公布"⟩
theorem rule_0d0b2a2ed124_8 (e : Evidence) :
    review check_0d0b2a2ed124_8 e = .complete ↔ fulfilled check_0d0b2a2ed124_8 e :=
  complete_iff check_0d0b2a2ed124_8 e
example : tests check_0d0b2a2ed124_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第十条（节选）　编制城乡规划以及有关规划，涉及风景名胜区和外围保护地带的，有关部门应当书面征求风景区管委会意见。
书面方式
-/
def check_0d0b2a2ed124_10 : Rule := ⟨.written, "编制城乡规划以及有关规划，涉及风景名胜区和外围保护地带的，有关部门", "书面", "征求风景区管委会意见"⟩
theorem rule_0d0b2a2ed124_10 (e : Evidence) :
    review check_0d0b2a2ed124_10 e = .complete ↔ fulfilled check_0d0b2a2ed124_10 e :=
  complete_iff check_0d0b2a2ed124_10 e
example : tests check_0d0b2a2ed124_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第十二条（节选）　在外围保护地带内从事建设活动，有关部门在审批时应当书面征求风景区管委会意见。
书面方式
-/
def check_0d0b2a2ed124_12 : Rule := ⟨.written, "在外围保护地带内从事建设活动，有关部门在审批时", "书面", "征求风景区管委会意见"⟩
theorem rule_0d0b2a2ed124_12 (e : Evidence) :
    review check_0d0b2a2ed124_12 e = .complete ↔ fulfilled check_0d0b2a2ed124_12 e :=
  complete_iff check_0d0b2a2ed124_12 e
example : tests check_0d0b2a2ed124_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第十九条（节选）　市紧急救援中心、急救网络医院、急救站应当定期对救护车进行维护保养，
周期办理
-/
def check_c13008f716c7_19 : Rule := ⟨.period, "市紧急救援中心、急救网络医院、急救站", "定期", "对救护车进行维护保养"⟩
theorem rule_c13008f716c7_19 (e : Evidence) :
    review check_c13008f716c7_19 e = .complete ↔ fulfilled check_c13008f716c7_19 e :=
  complete_iff check_c13008f716c7_19 e
example : tests check_c13008f716c7_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第十七条（节选）　文化主管部门应当会同有关部门制定抢救性保护方案，
会同办理
-/
def check_db93bfc20414_17 : Rule := ⟨.joint, "文化主管部门", "会同有关部门", "制定抢救性保护方案"⟩
theorem rule_db93bfc20414_17 (e : Evidence) :
    review check_db93bfc20414_17 e = .complete ↔ fulfilled check_db93bfc20414_17 e :=
  complete_iff check_db93bfc20414_17 e
example : tests check_db93bfc20414_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
