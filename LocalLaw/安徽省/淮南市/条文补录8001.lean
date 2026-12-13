import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第三十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_ce3e65f7da7d_34 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_ce3e65f7da7d_34 (e : Evidence) :
    review check_ce3e65f7da7d_34 e = branch check_ce3e65f7da7d_34 ↔ matched check_ce3e65f7da7d_34 e :=
  branch_iff check_ce3e65f7da7d_34 e
example : tests check_ce3e65f7da7d_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第二十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_6d7eafdbf981_23 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_6d7eafdbf981_23 (e : Evidence) :
    review check_6d7eafdbf981_23 e = branch check_6d7eafdbf981_23 ↔ matched check_6d7eafdbf981_23 e :=
  branch_iff check_6d7eafdbf981_23 e
example : tests check_6d7eafdbf981_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第三十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_108a9d5d5014_35 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_108a9d5d5014_35 (e : Evidence) :
    review check_108a9d5d5014_35 e = branch check_108a9d5d5014_35 ↔ matched check_108a9d5d5014_35 e :=
  branch_iff check_108a9d5d5014_35 e
example : tests check_108a9d5d5014_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第二十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_7faa80535d7c_28 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_7faa80535d7c_28 (e : Evidence) :
    review check_7faa80535d7c_28 e = branch check_7faa80535d7c_28 ↔ matched check_7faa80535d7c_28 e :=
  branch_iff check_7faa80535d7c_28 e
example : tests check_7faa80535d7c_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第九条（节选）　除法律、行政法规另有规定外，市场监督管理部门不得向任何其他单位或者个人提供乘用人的个人信息。
另有规定例外核对
-/
def check_36bb9d6bc32e_9 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，市场监督管理部门不得向任何其他单位或者个人提供乘用人的个人信息", .law, [.administrative], false⟩
theorem rule_36bb9d6bc32e_9 (e : Evidence) :
    review check_36bb9d6bc32e_9 e = branch check_36bb9d6bc32e_9 ↔ matched check_36bb9d6bc32e_9 e :=
  branch_iff check_36bb9d6bc32e_9 e
example : tests check_36bb9d6bc32e_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第二十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_3b54be59c4c1_25 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_3b54be59c4c1_25 (e : Evidence) :
    review check_3b54be59c4c1_25 e = branch check_3b54be59c4c1_25 ↔ matched check_3b54be59c4c1_25 e :=
  branch_iff check_3b54be59c4c1_25 e
example : tests check_3b54be59c4c1_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
