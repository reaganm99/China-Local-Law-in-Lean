import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第四十条（节选）　修改情况应当及时向常务委员会会议报告。
及时办理
-/
def check_ddab9aed31ca_40 : Rule := ⟨.time, "修改情况", "及时", "向常务委员会会议报告"⟩
theorem rule_ddab9aed31ca_40 (e : Evidence) :
    review check_ddab9aed31ca_40 e = .complete ↔ fulfilled check_ddab9aed31ca_40 e :=
  complete_iff check_ddab9aed31ca_40 e
example : tests check_ddab9aed31ca_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第四十一条（节选）　市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在市人民代表大会常务委员会公报和中国人大网、陕西人大网、榆林人大网以及榆林日报等全市范围内发行的报纸上刊载。
及时办理
-/
def check_ddab9aed31ca_41 : Rule := ⟨.time, "市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在市人民代表大会常务委员会公报和中国人大网、陕西人大网、榆林人大网以及榆林日报等全市范围内发行的报纸上刊载"⟩
theorem rule_ddab9aed31ca_41 (e : Evidence) :
    review check_ddab9aed31ca_41 e = .complete ↔ fulfilled check_ddab9aed31ca_41 e :=
  complete_iff check_ddab9aed31ca_41 e
example : tests check_ddab9aed31ca_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第十条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_c17c298c4dee_10 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_c17c298c4dee_10 (e : Evidence) :
    review check_c17c298c4dee_10 e = .complete ↔ fulfilled check_c17c298c4dee_10 e :=
  complete_iff check_c17c298c4dee_10 e
example : tests check_c17c298c4dee_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第二十条（节选）　向无定河流域水体排放水污染物的企业事业单位和其他生产经营者，应当按照法律法规和国务院生态环境主管部门的规定设置、使用排污口；
依指定依据办理
-/
def check_4454751c6179_20 : Rule := ⟨.basis, "向无定河流域水体排放水污染物的企业事业单位和其他生产经营者，", "按照法律法规和国务院生态环境主管部门的规定", "设置、使用排污口"⟩
theorem rule_4454751c6179_20 (e : Evidence) :
    review check_4454751c6179_20 e = .complete ↔ fulfilled check_4454751c6179_20 e :=
  complete_iff check_4454751c6179_20 e
example : tests check_4454751c6179_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第九条（节选）　鼓励单位和个人对违法停车、违法从事停车经营等行为进行举报，公安机关交通管理、城市管理执法等部门应当向社会公布举报方式。
社会公开
-/
def check_1e93dbdc540a_9 : Rule := ⟨.publicNotice, "鼓励单位和个人对违法停车、违法从事停车经营等行为进行举报，公安机关交通管理、城市管理执法等部门", "向社会", "公布举报方式"⟩
theorem rule_1e93dbdc540a_9 (e : Evidence) :
    review check_1e93dbdc540a_9 e = .complete ↔ fulfilled check_1e93dbdc540a_9 e :=
  complete_iff check_1e93dbdc540a_9 e
example : tests check_1e93dbdc540a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第九条（节选）　市、县（市、区）气象主管机构应当会同有关部门组织专家对拟定重点单位名录进行评审，
会同办理
-/
def check_bfac67d6177d_9 : Rule := ⟨.joint, "市、县（市、区）气象主管机构", "会同有关部门", "组织专家对拟定重点单位名录进行评审"⟩
theorem rule_bfac67d6177d_9 (e : Evidence) :
    review check_bfac67d6177d_9 e = .complete ↔ fulfilled check_bfac67d6177d_9 e :=
  complete_iff check_bfac67d6177d_9 e
example : tests check_bfac67d6177d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十五条（节选）　市、县（市、区）气象主管机构应当会同有关部门建立健全气象灾害防御专家库，
会同办理
-/
def check_bfac67d6177d_15 : Rule := ⟨.joint, "市、县（市、区）气象主管机构", "会同有关部门", "建立健全气象灾害防御专家库"⟩
theorem rule_bfac67d6177d_15 (e : Evidence) :
    review check_bfac67d6177d_15 e = .complete ↔ fulfilled check_bfac67d6177d_15 e :=
  complete_iff check_bfac67d6177d_15 e
example : tests check_bfac67d6177d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第十八条（节选）　市、县（市、区）人民政府环境卫生主管部门应当会同有关部门制定生活垃圾收集、运输和处置应急预案，
会同办理
-/
def check_470d261d03ac_18 : Rule := ⟨.joint, "市、县（市、区）人民政府环境卫生主管部门", "会同有关部门", "制定生活垃圾收集、运输和处置应急预案"⟩
theorem rule_470d261d03ac_18 (e : Evidence) :
    review check_470d261d03ac_18 e = .complete ↔ fulfilled check_470d261d03ac_18 e :=
  complete_iff check_470d261d03ac_18 e
example : tests check_470d261d03ac_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第十三条（节选）　对于与取用水相关的水利规划、水利工程项目、需开展水资源论证的相关规划、办理取水许可的非水利建设项目等规划和建设项目，应当依照有关规定开展节水评价。
依指定依据办理
-/
def check_749cf656eb43_13 : Rule := ⟨.basis, "对于与取用水相关的水利规划、水利工程项目、需开展水资源论证的相关规划、办理取水许可的非水利建设项目等规划和建设项目，", "依照有关规定", "开展节水评价"⟩
theorem rule_749cf656eb43_13 (e : Evidence) :
    review check_749cf656eb43_13 e = .complete ↔ fulfilled check_749cf656eb43_13 e :=
  complete_iff check_749cf656eb43_13 e
example : tests check_749cf656eb43_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
