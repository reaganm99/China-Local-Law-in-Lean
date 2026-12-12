import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第六十四条（节选）　有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和省地方性法规相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止有关法规的建议。
及时办理
-/
def check_f063caa8ad81_64 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和省地方性法规相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止有关法规的建议"⟩
theorem rule_f063caa8ad81_64 (e : Evidence) :
    review check_f063caa8ad81_64 e = .complete ↔ fulfilled check_f063caa8ad81_64 e :=
  complete_iff check_f063caa8ad81_64 e
example : tests check_f063caa8ad81_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第三十条（节选）　交通运输主管部门应当会同财政、发展改革、审计等部门建立公共交通经营成本审计和评价机制，
会同办理
-/
def check_80299e21f8eb_30 : Rule := ⟨.joint, "交通运输主管部门", "会同财政、发展改革、审计等部门", "建立公共交通经营成本审计和评价机制"⟩
theorem rule_80299e21f8eb_30 (e : Evidence) :
    review check_80299e21f8eb_30 e = .complete ↔ fulfilled check_80299e21f8eb_30 e :=
  complete_iff check_80299e21f8eb_30 e
example : tests check_80299e21f8eb_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第六条（节选）　市、县（市）文物行政主管部门应当会同规划行政主管部门组织编制工业遗产保护专项规划，
会同办理
-/
def check_50efdab57984_6 : Rule := ⟨.joint, "市、县（市）文物行政主管部门", "会同规划行政主管部门", "组织编制工业遗产保护专项规划"⟩
theorem rule_50efdab57984_6 (e : Evidence) :
    review check_50efdab57984_6 e = .complete ↔ fulfilled check_50efdab57984_6 e :=
  complete_iff check_50efdab57984_6 e
example : tests check_50efdab57984_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二十九条（节选）　从事生活垃圾收集、运输的单位应当及时清理作业场地，
及时办理
-/
def check_87aa5a181f3a_29 : Rule := ⟨.time, "从事生活垃圾收集、运输的单位", "及时", "清理作业场地"⟩
theorem rule_87aa5a181f3a_29 (e : Evidence) :
    review check_87aa5a181f3a_29 e = .complete ↔ fulfilled check_87aa5a181f3a_29 e :=
  complete_iff check_87aa5a181f3a_29 e
example : tests check_87aa5a181f3a_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十六条（节选）　自然资源、城乡建设、城乡规划等行政主管部门和乡镇人民政府、街道办事处应当及时准确地向房地产行政主管部门提供相关的房屋安全信息。
及时办理
-/
def check_706422380809_36 : Rule := ⟨.time, "自然资源、城乡建设、城乡规划等行政主管部门和乡镇人民政府、街道办事处", "及时", "准确地向房地产行政主管部门提供相关的房屋安全信息"⟩
theorem rule_706422380809_36 (e : Evidence) :
    review check_706422380809_36 e = .complete ↔ fulfilled check_706422380809_36 e :=
  complete_iff check_706422380809_36 e
example : tests check_706422380809_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十九条（节选）　因自然灾害或者突发事件导致房屋出现突发性险情时，房屋安全责任人应当立即采取妥善的处理措施，
立即办理
-/
def check_706422380809_39 : Rule := ⟨.time, "因自然灾害或者突发事件导致房屋出现突发性险情时，房屋安全责任人", "立即", "采取妥善的处理措施"⟩
theorem rule_706422380809_39 (e : Evidence) :
    review check_706422380809_39 e = .complete ↔ fulfilled check_706422380809_39 e :=
  complete_iff check_706422380809_39 e
example : tests check_706422380809_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第三十七条（节选）　属于违法行为，不听劝阻或者制止无效的，应当及时报告有关行政执法单位。
及时办理
-/
def check_c5c7a528b6c9_37 : Rule := ⟨.time, "属于违法行为，不听劝阻或者制止无效的，", "及时", "报告有关行政执法单位"⟩
theorem rule_c5c7a528b6c9_37 (e : Evidence) :
    review check_c5c7a528b6c9_37 e = .complete ↔ fulfilled check_c5c7a528b6c9_37 e :=
  complete_iff check_c5c7a528b6c9_37 e
example : tests check_c5c7a528b6c9_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第十条（节选）　市、县（市）住房和城乡建设部门应当会同自然资源和规划、水利和湖泊、城市管理、生态环境等部门编制海绵城市专项规划，
会同办理
-/
def check_1dc2b558c1ff_10 : Rule := ⟨.joint, "市、县（市）住房和城乡建设部门", "会同自然资源和规划、水利和湖泊、城市管理、生态环境等部门", "编制海绵城市专项规划"⟩
theorem rule_1dc2b558c1ff_10 (e : Evidence) :
    review check_1dc2b558c1ff_10 e = .complete ↔ fulfilled check_1dc2b558c1ff_10 e :=
  complete_iff check_1dc2b558c1ff_10 e
example : tests check_1dc2b558c1ff_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第十七条（节选）　采矿权人按照矿山生态修复方案完成生态修复后，应当及时向矿山所在地市、县（市）自然资源主管部门申请验收，
及时办理
-/
def check_8b5312fe23c7_17 : Rule := ⟨.time, "采矿权人按照矿山生态修复方案完成生态修复后，", "及时", "向矿山所在地市、县（市）自然资源主管部门申请验收"⟩
theorem rule_8b5312fe23c7_17 (e : Evidence) :
    review check_8b5312fe23c7_17 e = .complete ↔ fulfilled check_8b5312fe23c7_17 e :=
  complete_iff check_8b5312fe23c7_17 e
example : tests check_8b5312fe23c7_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当每年对矿山生态修复情况组织检查并通报结果。
逐年办理
-/
def check_8b5312fe23c7_23 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "对矿山生态修复情况组织检查并通报结果"⟩
theorem rule_8b5312fe23c7_23 (e : Evidence) :
    review check_8b5312fe23c7_23 e = .complete ↔ fulfilled check_8b5312fe23c7_23 e :=
  complete_iff check_8b5312fe23c7_23 e
example : tests check_8b5312fe23c7_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十七条（节选）　市、县（市、区）自然资源主管部门应当会同有关部门对有关投诉、举报事项及时进行处理。
会同办理
-/
def check_8b5312fe23c7_27 : Rule := ⟨.joint, "市、县（市、区）自然资源主管部门", "会同有关部门", "对有关投诉、举报事项及时进行处理"⟩
theorem rule_8b5312fe23c7_27 (e : Evidence) :
    review check_8b5312fe23c7_27 e = .complete ↔ fulfilled check_8b5312fe23c7_27 e :=
  complete_iff check_8b5312fe23c7_27 e
example : tests check_8b5312fe23c7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第十条（节选）　生态环境主管部门应当会同水行政主管部门根据饮用水水源地保护的需要及时调整水功能区划。
会同办理
-/
def check_915e26d67ffc_10 : Rule := ⟨.joint, "生态环境主管部门", "会同水行政主管部门", "根据饮用水水源地保护的需要及时调整水功能区划"⟩
theorem rule_915e26d67ffc_10 (e : Evidence) :
    review check_915e26d67ffc_10 e = .complete ↔ fulfilled check_915e26d67ffc_10 e :=
  complete_iff check_915e26d67ffc_10 e
example : tests check_915e26d67ffc_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
