import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第三十三条（节选）　对化粪池负有管理责任的单位应当及时清掏、疏通，
及时办理
-/
def check_67478a49b90c_33 : Rule := ⟨.time, "对化粪池负有管理责任的单位", "及时", "清掏、疏通"⟩
theorem rule_67478a49b90c_33 (e : Evidence) :
    review check_67478a49b90c_33 e = .complete ↔ fulfilled check_67478a49b90c_33 e :=
  complete_iff check_67478a49b90c_33 e
example : tests check_67478a49b90c_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第三十四条（节选）　公共绿地（带）的植树、修剪作业所产生的废弃物，园林绿化行政主管部门应当及时清除并集中处置。
及时办理
-/
def check_67478a49b90c_34 : Rule := ⟨.time, "公共绿地（带）的植树、修剪作业所产生的废弃物，园林绿化行政主管部门", "及时", "清除并集中处置"⟩
theorem rule_67478a49b90c_34 (e : Evidence) :
    review check_67478a49b90c_34 e = .complete ↔ fulfilled check_67478a49b90c_34 e :=
  complete_iff check_67478a49b90c_34 e
example : tests check_67478a49b90c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第四十五条（节选）　被检查的单位应当如实反映情况，
如实提供
-/
def check_67478a49b90c_45 : Rule := ⟨.truthful, "被检查的单位", "如实", "反映情况"⟩
theorem rule_67478a49b90c_45 (e : Evidence) :
    review check_67478a49b90c_45 e = .complete ↔ fulfilled check_67478a49b90c_45 e :=
  complete_iff check_67478a49b90c_45 e
example : tests check_67478a49b90c_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第六十九条（节选）　物业存在安全隐患，危及公共利益或者他人合法权益的，相关业主应当及时采取修缮以及其他消除危险的安全治理措施。
及时办理
-/
def check_7aabbf2f887c_69 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益或者他人合法权益的，相关业主", "及时", "采取修缮以及其他消除危险的安全治理措施"⟩
theorem rule_7aabbf2f887c_69 (e : Evidence) :
    review check_7aabbf2f887c_69 e = .complete ↔ fulfilled check_7aabbf2f887c_69 e :=
  complete_iff check_7aabbf2f887c_69 e
example : tests check_7aabbf2f887c_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
