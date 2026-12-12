import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第十条（节选）　市、县环境卫生行政主管部门应当会同农业农村、生态环境等行政主管部门编制农村垃圾处置体系规划，
会同办理
-/
def check_d37c537ce573_10 : Rule := ⟨.joint, "市、县环境卫生行政主管部门", "会同农业农村、生态环境等行政主管部门", "编制农村垃圾处置体系规划"⟩
theorem rule_d37c537ce573_10 (e : Evidence) :
    review check_d37c537ce573_10 e = .complete ↔ fulfilled check_d37c537ce573_10 e :=
  complete_iff check_d37c537ce573_10 e
example : tests check_d37c537ce573_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十条（节选）　畜禽养殖场、养殖小区、养殖专业户应当按照有关法律法规规定处理畜禽养殖废弃物。
依指定依据办理
-/
def check_d37c537ce573_20 : Rule := ⟨.basis, "畜禽养殖场、养殖小区、养殖专业户", "按照有关法律法规规定", "处理畜禽养殖废弃物"⟩
theorem rule_d37c537ce573_20 (e : Evidence) :
    review check_d37c537ce573_20 e = .complete ↔ fulfilled check_d37c537ce573_20 e :=
  complete_iff check_d37c537ce573_20 e
example : tests check_d37c537ce573_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十四条（节选）　在农村地区的工程施工单位，应当及时清运施工过程中产生的建筑垃圾等固体废物，
及时办理
-/
def check_d37c537ce573_24 : Rule := ⟨.time, "在农村地区的工程施工单位，", "及时", "清运施工过程中产生的建筑垃圾等固体废物"⟩
theorem rule_d37c537ce573_24 (e : Evidence) :
    review check_d37c537ce573_24 e = .complete ↔ fulfilled check_d37c537ce573_24 e :=
  complete_iff check_d37c537ce573_24 e
example : tests check_d37c537ce573_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第六条（节选）　市容环卫主管部门对损害、破坏城市市容和环境卫生行为的投诉或者举报，应当及时受理并依法查处，
及时办理
-/
def check_7e4537d1923e_6 : Rule := ⟨.time, "市容环卫主管部门对损害、破坏城市市容和环境卫生行为的投诉或者举报，", "及时", "受理并依法查处"⟩
theorem rule_7e4537d1923e_6 (e : Evidence) :
    review check_7e4537d1923e_6 e = .complete ↔ fulfilled check_7e4537d1923e_6 e :=
  complete_iff check_7e4537d1923e_6 e
example : tests check_7e4537d1923e_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第十条（节选）　市、县人民政府应当定期向本级人民代表大会常务委员会报告查海文化文物资源资产管理情况。
周期办理
-/
def check_f1358fea9ff0_10 : Rule := ⟨.period, "市、县人民政府", "定期", "向本级人民代表大会常务委员会报告查海文化文物资源资产管理情况"⟩
theorem rule_f1358fea9ff0_10 (e : Evidence) :
    review check_f1358fea9ff0_10 e = .complete ↔ fulfilled check_f1358fea9ff0_10 e :=
  complete_iff check_f1358fea9ff0_10 e
example : tests check_f1358fea9ff0_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第十条（节选）　市、县气象主管机构应当会同有关主管部门对气象灾害防御重点单位的防御准备工作进行指导和监督检查。
会同办理
-/
def check_8191661c3847_10 : Rule := ⟨.joint, "市、县气象主管机构", "会同有关主管部门", "对气象灾害防御重点单位的防御准备工作进行指导和监督检查"⟩
theorem rule_8191661c3847_10 (e : Evidence) :
    review check_8191661c3847_10 e = .complete ↔ fulfilled check_8191661c3847_10 e :=
  complete_iff check_8191661c3847_10 e
example : tests check_8191661c3847_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第十三条（节选）　气象主管机构所属的气象台站作出的灾害性天气警报和气象灾害预警信号应当立即报告当地人民政府和上级气象主管机构，
立即办理
-/
def check_8191661c3847_13 : Rule := ⟨.time, "气象主管机构所属的气象台站作出的灾害性天气警报和气象灾害预警信号", "立即", "报告当地人民政府和上级气象主管机构"⟩
theorem rule_8191661c3847_13 (e : Evidence) :
    review check_8191661c3847_13 e = .complete ↔ fulfilled check_8191661c3847_13 e :=
  complete_iff check_8191661c3847_13 e
example : tests check_8191661c3847_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第十条（节选）　市、细河流域县人民政府应当定期向本级人民代表大会或者其常务委员会报告本级人民政府细河流域生态保护和高质量发展情况。
周期办理
-/
def check_99b2301e1739_10 : Rule := ⟨.period, "市、细河流域县人民政府", "定期", "向本级人民代表大会或者其常务委员会报告本级人民政府细河流域生态保护和高质量发展情况"⟩
theorem rule_99b2301e1739_10 (e : Evidence) :
    review check_99b2301e1739_10 e = .complete ↔ fulfilled check_99b2301e1739_10 e :=
  complete_iff check_99b2301e1739_10 e
example : tests check_99b2301e1739_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第十五条（节选）　县文化和旅游行政主管部门应当向社会公开草原文化旅游景区（景点）及其活动区域和路线。
社会公开
-/
def check_bdeef2c0502c_15 : Rule := ⟨.publicNotice, "县文化和旅游行政主管部门", "向社会", "公开草原文化旅游景区（景点）及其活动区域和路线"⟩
theorem rule_bdeef2c0502c_15 (e : Evidence) :
    review check_bdeef2c0502c_15 e = .complete ↔ fulfilled check_bdeef2c0502c_15 e :=
  complete_iff check_bdeef2c0502c_15 e
example : tests check_bdeef2c0502c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第八条（节选）　市、县文物行政部门应当向社会公布举报方式，
社会公开
-/
def check_4552e5af0e39_8 : Rule := ⟨.publicNotice, "市、县文物行政部门", "向社会", "公布举报方式"⟩
theorem rule_4552e5af0e39_8 (e : Evidence) :
    review check_4552e5af0e39_8 e = .complete ↔ fulfilled check_4552e5af0e39_8 e :=
  complete_iff check_4552e5af0e39_8 e
example : tests check_4552e5af0e39_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第六条（节选）　市人民政府、沙化土地所在地区的县人民政府应当每年向同级人民代表大会常务委员会报告防沙治沙工作。
逐年办理
-/
def check_b8d03d69c54a_6 : Rule := ⟨.period, "市人民政府、沙化土地所在地区的县人民政府", "每年", "向同级人民代表大会常务委员会报告防沙治沙工作"⟩
theorem rule_b8d03d69c54a_6 (e : Evidence) :
    review check_b8d03d69c54a_6 e = .complete ↔ fulfilled check_b8d03d69c54a_6 e :=
  complete_iff check_b8d03d69c54a_6 e
example : tests check_b8d03d69c54a_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
