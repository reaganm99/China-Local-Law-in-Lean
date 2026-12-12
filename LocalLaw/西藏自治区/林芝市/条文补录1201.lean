import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十四条（节选）　被任命人员就职时应当依照法律规定公开进行宪法宣誓。
依指定依据办理
-/
def check_31051b4ec6b7_24 : Rule := ⟨.basis, "被任命人员就职时", "依照法律规定", "公开进行宪法宣誓"⟩
theorem rule_31051b4ec6b7_24 (e : Evidence) :
    review check_31051b4ec6b7_24 e = .complete ↔ fulfilled check_31051b4ec6b7_24 e :=
  complete_iff check_31051b4ec6b7_24 e
example : tests check_31051b4ec6b7_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十七条（节选）　常务委员会组织的执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_31051b4ec6b7_27 : Rule := ⟨.time, "常务委员会组织的执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_31051b4ec6b7_27 (e : Evidence) :
    review check_31051b4ec6b7_27 e = .complete ↔ fulfilled check_31051b4ec6b7_27 e :=
  complete_iff check_31051b4ec6b7_27 e
example : tests check_31051b4ec6b7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十九条（节选）　大会秘书处应当及时将主席团通过的关于议案处理意见的报告印发全体代表。
及时办理
-/
def check_bbf407120c28_29 : Rule := ⟨.time, "大会秘书处", "及时", "将主席团通过的关于议案处理意见的报告印发全体代表"⟩
theorem rule_bbf407120c28_29 (e : Evidence) :
    review check_bbf407120c28_29 e = .complete ↔ fulfilled check_bbf407120c28_29 e :=
  complete_iff check_bbf407120c28_29 e
example : tests check_bbf407120c28_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十九条（节选）　市人大有关专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_bbf407120c28_39 : Rule := ⟨.time, "市人大有关专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_bbf407120c28_39 (e : Evidence) :
    review check_bbf407120c28_39 e = .complete ↔ fulfilled check_bbf407120c28_39 e :=
  complete_iff check_bbf407120c28_39 e
example : tests check_bbf407120c28_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第六十六条（节选）　市人民代表大会通过的地方性法规、决议、决定，发布的公告，应当及时在西藏林芝网、林芝发布等媒体上公布，
及时办理
-/
def check_bbf407120c28_66 : Rule := ⟨.time, "市人民代表大会通过的地方性法规、决议、决定，发布的公告，", "及时", "在西藏林芝网、林芝发布等媒体上公布"⟩
theorem rule_bbf407120c28_66 (e : Evidence) :
    review check_bbf407120c28_66 e = .complete ↔ fulfilled check_bbf407120c28_66 e :=
  complete_iff check_bbf407120c28_66 e
example : tests check_bbf407120c28_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五十五条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的市有关国家机关应当及时对地方性法规进行清理，
及时办理
-/
def check_50e926db5f3d_55 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的市有关国家机关", "及时", "对地方性法规进行清理"⟩
theorem rule_50e926db5f3d_55 (e : Evidence) :
    review check_50e926db5f3d_55 e = .complete ↔ fulfilled check_50e926db5f3d_55 e :=
  complete_iff check_50e926db5f3d_55 e
example : tests check_50e926db5f3d_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第八条（节选）　对投诉、举报应当及时调查处理，
及时办理
-/
def check_c6fdfacb15a4_8 : Rule := ⟨.time, "对投诉、举报", "及时", "调查处理"⟩
theorem rule_c6fdfacb15a4_8 (e : Evidence) :
    review check_c6fdfacb15a4_8 e = .complete ↔ fulfilled check_c6fdfacb15a4_8 e :=
  complete_iff check_c6fdfacb15a4_8 e
example : tests check_c6fdfacb15a4_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第二十四条（节选）　城市道路、景观灯等照明亮化设施出现故障无法正常使用，市容和环境卫生主管部门应当及时维修、更换。
及时办理
-/
def check_c6fdfacb15a4_24 : Rule := ⟨.time, "城市道路、景观灯等照明亮化设施出现故障无法正常使用，市容和环境卫生主管部门", "及时", "维修、更换"⟩
theorem rule_c6fdfacb15a4_24 (e : Evidence) :
    review check_c6fdfacb15a4_24 e = .complete ↔ fulfilled check_c6fdfacb15a4_24 e :=
  complete_iff check_c6fdfacb15a4_24 e
example : tests check_c6fdfacb15a4_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第十二条（节选）　用地单位应当按照有关规定缴纳恢复植被保证金和森林植被恢复费。
依指定依据办理
-/
def check_f5e18b26812c_12 : Rule := ⟨.basis, "用地单位", "按照有关规定", "缴纳恢复植被保证金和森林植被恢复费"⟩
theorem rule_f5e18b26812c_12 (e : Evidence) :
    review check_f5e18b26812c_12 e = .complete ↔ fulfilled check_f5e18b26812c_12 e :=
  complete_iff check_f5e18b26812c_12 e
example : tests check_f5e18b26812c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第三十一条（节选）　审计部门应当定期对森林生态效益补偿基金的使用情况进行审计监督。
周期办理
-/
def check_f5e18b26812c_31 : Rule := ⟨.period, "审计部门", "定期", "对森林生态效益补偿基金的使用情况进行审计监督"⟩
theorem rule_f5e18b26812c_31 (e : Evidence) :
    review check_f5e18b26812c_31 e = .complete ↔ fulfilled check_f5e18b26812c_31 e :=
  complete_iff check_f5e18b26812c_31 e
example : tests check_f5e18b26812c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十二条（节选）　市、县（市、区）人民政府文化（文物）和旅游主管部门应当会同党史研究（地方志）、退役军人事务、民族宗教事务、档案、民政、自然资源等部门组织开展红色文化资源的调查工作，
会同办理
-/
def check_baf2b0814e43_12 : Rule := ⟨.joint, "市、县（市、区）人民政府文化（文物）和旅游主管部门", "会同党史研究（地方志）、退役军人事务、民族宗教事务、档案、民政、自然资源等部门", "组织开展红色文化资源的调查工作"⟩
theorem rule_baf2b0814e43_12 (e : Evidence) :
    review check_baf2b0814e43_12 e = .complete ↔ fulfilled check_baf2b0814e43_12 e :=
  complete_iff check_baf2b0814e43_12 e
example : tests check_baf2b0814e43_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第二十四条（节选）　在建设工程、农牧业生产或者其他作业中，任何组织和个人发现红色文化资源，应当立即停止建设或者生产活动，
立即办理
-/
def check_baf2b0814e43_24 : Rule := ⟨.time, "在建设工程、农牧业生产或者其他作业中，任何组织和个人发现红色文化资源，", "立即", "停止建设或者生产活动"⟩
theorem rule_baf2b0814e43_24 (e : Evidence) :
    review check_baf2b0814e43_24 e = .complete ↔ fulfilled check_baf2b0814e43_24 e :=
  complete_iff check_baf2b0814e43_24 e
example : tests check_baf2b0814e43_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第二十五条（节选）　市、县（市、区）人民政府文化（文物）和旅游主管部门应当会同有关部门建立健全红色文化资源保护管理安全机制，
会同办理
-/
def check_baf2b0814e43_25 : Rule := ⟨.joint, "市、县（市、区）人民政府文化（文物）和旅游主管部门", "会同有关部门", "建立健全红色文化资源保护管理安全机制"⟩
theorem rule_baf2b0814e43_25 (e : Evidence) :
    review check_baf2b0814e43_25 e = .complete ↔ fulfilled check_baf2b0814e43_25 e :=
  complete_iff check_baf2b0814e43_25 e
example : tests check_baf2b0814e43_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
