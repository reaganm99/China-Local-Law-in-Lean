import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第九条（节选）　接受投诉、举报的部门应当及时调查、处理和反馈，
及时办理
-/
def check_8a509f1694d2_9 : Rule := ⟨.time, "接受投诉、举报的部门", "及时", "调查、处理和反馈"⟩
theorem rule_8a509f1694d2_9 (e : Evidence) :
    review check_8a509f1694d2_9 e = .complete ↔ fulfilled check_8a509f1694d2_9 e :=
  complete_iff check_8a509f1694d2_9 e
example : tests check_8a509f1694d2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第二十一条（节选）　建筑垃圾的运输、综合利用等活动实行特许经营的，市、县（市、区）人民政府环境卫生主管部门应当按照国家有关规定进行监督管理，
依指定依据办理
-/
def check_8a509f1694d2_21 : Rule := ⟨.basis, "建筑垃圾的运输、综合利用等活动实行特许经营的，市、县（市、区）人民政府环境卫生主管部门", "按照国家有关规定", "进行监督管理"⟩
theorem rule_8a509f1694d2_21 (e : Evidence) :
    review check_8a509f1694d2_21 e = .complete ↔ fulfilled check_8a509f1694d2_21 e :=
  complete_iff check_8a509f1694d2_21 e
example : tests check_8a509f1694d2_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十七条（节选）　树木生长影响市民采光、通风、居住和交通安全，市民提出修剪请求的，保护管理责任人应当按照有关规定组织修剪。
依指定依据办理
-/
def check_a4212af67cb9_17 : Rule := ⟨.basis, "树木生长影响市民采光、通风、居住和交通安全，市民提出修剪请求的，保护管理责任人", "按照有关规定", "组织修剪"⟩
theorem rule_a4212af67cb9_17 (e : Evidence) :
    review check_a4212af67cb9_17 e = .complete ↔ fulfilled check_a4212af67cb9_17 e :=
  complete_iff check_a4212af67cb9_17 e
example : tests check_a4212af67cb9_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第三十五条（节选）　对特约监督员的意见建议，政务服务管理部门、政务服务部门应当及时处理和反馈。
及时办理
-/
def check_c8ebe208d210_35 : Rule := ⟨.time, "对特约监督员的意见建议，政务服务管理部门、政务服务部门", "及时", "处理和反馈"⟩
theorem rule_c8ebe208d210_35 (e : Evidence) :
    review check_c8ebe208d210_35 e = .complete ↔ fulfilled check_c8ebe208d210_35 e :=
  complete_iff check_c8ebe208d210_35 e
example : tests check_c8ebe208d210_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第三十二条（节选）　属于违法行为的，应当及时予以制止，
及时办理
-/
def check_f5baf8e9b95c_32 : Rule := ⟨.time, "属于违法行为的，", "及时", "予以制止"⟩
theorem rule_f5baf8e9b95c_32 (e : Evidence) :
    review check_f5baf8e9b95c_32 e = .complete ↔ fulfilled check_f5baf8e9b95c_32 e :=
  complete_iff check_f5baf8e9b95c_32 e
example : tests check_f5baf8e9b95c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第六条（节选）　劝阻、制止无效的，应当及时向乡镇人民政府、街道办事处或者消防救援机构、公安派出所报告，
及时办理
-/
def check_683f9d47e9aa_6 : Rule := ⟨.time, "劝阻、制止无效的，", "及时", "向乡镇人民政府、街道办事处或者消防救援机构、公安派出所报告"⟩
theorem rule_683f9d47e9aa_6 (e : Evidence) :
    review check_683f9d47e9aa_6 e = .complete ↔ fulfilled check_683f9d47e9aa_6 e :=
  complete_iff check_683f9d47e9aa_6 e
example : tests check_683f9d47e9aa_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当每年向本级人民代表大会常务委员会报告科技创新工作和财政科技经费的投入、使用情况，
逐年办理
-/
def check_feeca2d03bf8_24 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "向本级人民代表大会常务委员会报告科技创新工作和财政科技经费的投入、使用情况"⟩
theorem rule_feeca2d03bf8_24 (e : Evidence) :
    review check_feeca2d03bf8_24 e = .complete ↔ fulfilled check_feeca2d03bf8_24 e :=
  complete_iff check_feeca2d03bf8_24 e
example : tests check_feeca2d03bf8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二十三条（节选）　在贾鲁河流域保护管理区域内，经依法批准的建设工程项目施工结束后，建设单位应当及时清理施工场地、恢复原状。
及时办理
-/
def check_603d82e533de_23 : Rule := ⟨.time, "在贾鲁河流域保护管理区域内，经依法批准的建设工程项目施工结束后，建设单位", "及时", "清理施工场地、恢复原状"⟩
theorem rule_603d82e533de_23 (e : Evidence) :
    review check_603d82e533de_23 e = .complete ↔ fulfilled check_603d82e533de_23 e :=
  complete_iff check_603d82e533de_23 e
example : tests check_603d82e533de_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三十七条（节选）　居民热用户室内供热设施发生漏水等紧急情况，影响公共安全或者其他热用户利益的，热经营企业应当立即采取应急措施，
立即办理
-/
def check_c1de39ad20a4_37 : Rule := ⟨.time, "居民热用户室内供热设施发生漏水等紧急情况，影响公共安全或者其他热用户利益的，热经营企业", "立即", "采取应急措施"⟩
theorem rule_c1de39ad20a4_37 (e : Evidence) :
    review check_c1de39ad20a4_37 e = .complete ↔ fulfilled check_c1de39ad20a4_37 e :=
  complete_iff check_c1de39ad20a4_37 e
example : tests check_c1de39ad20a4_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
