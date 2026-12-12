import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第五十二条（节选）　民政部门应当会同公安、市场监督管理、应急管理、卫生健康等部门建立跨部门协同监管机制，
会同办理
-/
def check_2fd93f15a258_52 : Rule := ⟨.joint, "民政部门", "会同公安、市场监督管理、应急管理、卫生健康等部门", "建立跨部门协同监管机制"⟩
theorem rule_2fd93f15a258_52 (e : Evidence) :
    review check_2fd93f15a258_52 e = .complete ↔ fulfilled check_2fd93f15a258_52 e :=
  complete_iff check_2fd93f15a258_52 e
example : tests check_2fd93f15a258_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第八条（节选）　交通运输部门应当会同住房和城乡建设、自然资源和规划等部门根据国土空间规划组织编制城市公共交通规划，
会同办理
-/
def check_828faf43a59b_8 : Rule := ⟨.joint, "交通运输部门", "会同住房和城乡建设、自然资源和规划等部门", "根据国土空间规划组织编制城市公共交通规划"⟩
theorem rule_828faf43a59b_8 (e : Evidence) :
    review check_828faf43a59b_8 e = .complete ↔ fulfilled check_828faf43a59b_8 e :=
  complete_iff check_828faf43a59b_8 e
example : tests check_828faf43a59b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第十三条（节选）　设置大型户外广告，应当按照有关规定办理审批手续。
依指定依据办理
-/
def check_4a8c5ce4c918_13 : Rule := ⟨.basis, "设置大型户外广告，", "按照有关规定", "办理审批手续"⟩
theorem rule_4a8c5ce4c918_13 (e : Evidence) :
    review check_4a8c5ce4c918_13 e = .complete ↔ fulfilled check_4a8c5ce4c918_13 e :=
  complete_iff check_4a8c5ce4c918_13 e
example : tests check_4a8c5ce4c918_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十六条（节选）　畜禽养殖场应当定期将畜禽养殖品种、规模以及畜禽养殖废弃物的产生、排放、综合利用和无害化处理等情况，
周期办理
-/
def check_6d3924ce6023_26 : Rule := ⟨.period, "畜禽养殖场", "定期", "将畜禽养殖品种、规模以及畜禽养殖废弃物的产生、排放、综合利用和无害化处理等情况"⟩
theorem rule_6d3924ce6023_26 (e : Evidence) :
    review check_6d3924ce6023_26 e = .complete ↔ fulfilled check_6d3924ce6023_26 e :=
  complete_iff check_6d3924ce6023_26 e
example : tests check_6d3924ce6023_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第四条（节选）　白莲河库区划分为饮用水水源保护区、水域及岸线、陆域及集雨区三个保护区域，市人民政府应当及时将具体界线范围向社会公布。
及时办理
-/
def check_4d5783b3d225_4 : Rule := ⟨.time, "白莲河库区划分为饮用水水源保护区、水域及岸线、陆域及集雨区三个保护区域，市人民政府", "及时", "将具体界线范围向社会公布"⟩
theorem rule_4d5783b3d225_4 (e : Evidence) :
    review check_4d5783b3d225_4 e = .complete ↔ fulfilled check_4d5783b3d225_4 e :=
  complete_iff check_4d5783b3d225_4 e
example : tests check_4d5783b3d225_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第十八条（节选）　向水体排放污染物的企业事业单位和其他生产经营者，应当按照法律、行政法规和国务院生态环境主管部门的规定设置排污口。
依指定依据办理
-/
def check_4d5783b3d225_18 : Rule := ⟨.basis, "向水体排放污染物的企业事业单位和其他生产经营者，", "按照法律、行政法规和国务院生态环境主管部门的规定", "设置排污口"⟩
theorem rule_4d5783b3d225_18 (e : Evidence) :
    review check_4d5783b3d225_18 e = .complete ↔ fulfilled check_4d5783b3d225_18 e :=
  complete_iff check_4d5783b3d225_18 e
example : tests check_4d5783b3d225_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第十条（节选）　查处机关应当向社会公布举报电话、电子邮箱和网站等，
社会公开
-/
def check_3d4d48a10e05_10 : Rule := ⟨.publicNotice, "查处机关", "向社会", "公布举报电话、电子邮箱和网站等"⟩
theorem rule_3d4d48a10e05_10 (e : Evidence) :
    review check_3d4d48a10e05_10 e = .complete ↔ fulfilled check_3d4d48a10e05_10 e :=
  complete_iff check_3d4d48a10e05_10 e
example : tests check_3d4d48a10e05_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第十四条（节选）　革命遗址遗迹发生重大安全紧急情况的，市、县（市、区）人民政府应当及时安排专项资金，
及时办理
-/
def check_4b8fcd4debff_14 : Rule := ⟨.time, "革命遗址遗迹发生重大安全紧急情况的，市、县（市、区）人民政府", "及时", "安排专项资金"⟩
theorem rule_4b8fcd4debff_14 (e : Evidence) :
    review check_4b8fcd4debff_14 e = .complete ↔ fulfilled check_4b8fcd4debff_14 e :=
  complete_iff check_4b8fcd4debff_14 e
example : tests check_4b8fcd4debff_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
