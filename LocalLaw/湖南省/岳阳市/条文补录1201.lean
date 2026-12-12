import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十条（节选）　任何单位和个人在保护区内发现受伤、受困、病弱等需要救助的受保护野生动物时，应当及时报告保护区管理机构或者当地野生动物行政主管部门，
及时办理
-/
def check_6c24c17b7428_20 : Rule := ⟨.time, "任何单位和个人在保护区内发现受伤、受困、病弱等需要救助的受保护野生动物时，", "及时", "报告保护区管理机构或者当地野生动物行政主管部门"⟩
theorem rule_6c24c17b7428_20 (e : Evidence) :
    review check_6c24c17b7428_20 e = .complete ↔ fulfilled check_6c24c17b7428_20 e :=
  complete_iff check_6c24c17b7428_20 e
example : tests check_6c24c17b7428_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第二十三条（节选）　暂时无法拆除的，应当及时进行无害化处理，
及时办理
-/
def check_3e4fb5724ef6_23 : Rule := ⟨.time, "暂时无法拆除的，", "及时", "进行无害化处理"⟩
theorem rule_3e4fb5724ef6_23 (e : Evidence) :
    review check_3e4fb5724ef6_23 e = .complete ↔ fulfilled check_3e4fb5724ef6_23 e :=
  complete_iff check_3e4fb5724ef6_23 e
example : tests check_3e4fb5724ef6_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第八条（节选）　各级网格责任主体发现本级网格内有扬尘污染行为或者接到相关报告，应当及时进行调查处理；
及时办理
-/
def check_0aa6eda68f80_8 : Rule := ⟨.time, "各级网格责任主体发现本级网格内有扬尘污染行为或者接到相关报告，", "及时", "进行调查处理"⟩
theorem rule_0aa6eda68f80_8 (e : Evidence) :
    review check_0aa6eda68f80_8 e = .complete ↔ fulfilled check_0aa6eda68f80_8 e :=
  complete_iff check_0aa6eda68f80_8 e
example : tests check_0aa6eda68f80_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第十三条（节选）　生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门应当向社会公布统一的举报电话、电子邮箱等。
社会公开
-/
def check_0aa6eda68f80_13 : Rule := ⟨.publicNotice, "生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门", "向社会", "公布统一的举报电话、电子邮箱等"⟩
theorem rule_0aa6eda68f80_13 (e : Evidence) :
    review check_0aa6eda68f80_13 e = .complete ↔ fulfilled check_0aa6eda68f80_13 e :=
  complete_iff check_0aa6eda68f80_13 e
example : tests check_0aa6eda68f80_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第六条（节选）　城市管理、公安机关交通管理等部门应当向社会公开举报方式。
社会公开
-/
def check_32942594e3c1_6 : Rule := ⟨.publicNotice, "城市管理、公安机关交通管理等部门", "向社会", "公开举报方式"⟩
theorem rule_32942594e3c1_6 (e : Evidence) :
    review check_32942594e3c1_6 e = .complete ↔ fulfilled check_32942594e3c1_6 e :=
  complete_iff check_32942594e3c1_6 e
example : tests check_32942594e3c1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
