import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四十二条（节选）　公共厕所的维护管理责任人应当及时清掏粪便，
及时办理
-/
def check_aca150766727_42 : Rule := ⟨.time, "公共厕所的维护管理责任人", "及时", "清掏粪便"⟩
theorem rule_aca150766727_42 (e : Evidence) :
    review check_aca150766727_42 e = .complete ↔ fulfilled check_aca150766727_42 e :=
  complete_iff check_aca150766727_42 e
example : tests check_aca150766727_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第七条（节选）　受理部门应当及时依法处理和答复，
及时办理
-/
def check_e4ea37d0610d_7 : Rule := ⟨.time, "受理部门", "及时", "依法处理和答复"⟩
theorem rule_e4ea37d0610d_7 (e : Evidence) :
    review check_e4ea37d0610d_7 e = .complete ↔ fulfilled check_e4ea37d0610d_7 e :=
  complete_iff check_e4ea37d0610d_7 e
example : tests check_e4ea37d0610d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第十九条（节选）　乡（镇）人民政府或者街道办事处应当及时向县（区）人民政府水行政主管部门进行备案，
及时办理
-/
def check_0bb8b763f17f_19 : Rule := ⟨.time, "乡（镇）人民政府或者街道办事处", "及时", "向县（区）人民政府水行政主管部门进行备案"⟩
theorem rule_0bb8b763f17f_19 (e : Evidence) :
    review check_0bb8b763f17f_19 e = .complete ↔ fulfilled check_0bb8b763f17f_19 e :=
  complete_iff check_0bb8b763f17f_19 e
example : tests check_0bb8b763f17f_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第八条（节选）　对在红色资源保护传承工作中做出突出贡献的单位和个人，市、县（区）人民政府应当按照国家和自治区有关规定给予表彰、奖励。
依指定依据办理
-/
def check_4524668c2df9_8 : Rule := ⟨.basis, "对在红色资源保护传承工作中做出突出贡献的单位和个人，市、县（区）人民政府", "按照国家和自治区有关规定", "给予表彰、奖励"⟩
theorem rule_4524668c2df9_8 (e : Evidence) :
    review check_4524668c2df9_8 e = .complete ↔ fulfilled check_4524668c2df9_8 e :=
  complete_iff check_4524668c2df9_8 e
example : tests check_4524668c2df9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第十七条（节选）　在工程建设、农牧业生产等活动中，任何单位和个人发现红色资源或者疑似红色资源的，应当立即停止建设或者生产活动，
立即办理
-/
def check_4524668c2df9_17 : Rule := ⟨.time, "在工程建设、农牧业生产等活动中，任何单位和个人发现红色资源或者疑似红色资源的，", "立即", "停止建设或者生产活动"⟩
theorem rule_4524668c2df9_17 (e : Evidence) :
    review check_4524668c2df9_17 e = .complete ↔ fulfilled check_4524668c2df9_17 e :=
  complete_iff check_4524668c2df9_17 e
example : tests check_4524668c2df9_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十九条（节选）　市、县（区）人民政府有关部门应当及时搜集老党员、老干部、老支前、老战士、老模范等革命前辈和模范人物的口述记忆、回忆录等，
及时办理
-/
def check_4524668c2df9_29 : Rule := ⟨.time, "市、县（区）人民政府有关部门", "及时", "搜集老党员、老干部、老支前、老战士、老模范等革命前辈和模范人物的口述记忆、回忆录等"⟩
theorem rule_4524668c2df9_29 (e : Evidence) :
    review check_4524668c2df9_29 e = .complete ↔ fulfilled check_4524668c2df9_29 e :=
  complete_iff check_4524668c2df9_29 e
example : tests check_4524668c2df9_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第二十五条（节选）　市、县（区）人民政府应当定期组织生态环境、水行政等有关部门以及供水单位，
周期办理
-/
def check_a12d7e6b2700_25 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "组织生态环境、水行政等有关部门以及供水单位"⟩
theorem rule_a12d7e6b2700_25 (e : Evidence) :
    review check_a12d7e6b2700_25 e = .complete ↔ fulfilled check_a12d7e6b2700_25 e :=
  complete_iff check_a12d7e6b2700_25 e
example : tests check_a12d7e6b2700_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
