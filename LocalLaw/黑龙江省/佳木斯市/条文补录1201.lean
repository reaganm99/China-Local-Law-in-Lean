import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第五十四条（节选）　地方性法规公布后，其文本以及有关草案的说明、审议结果报告等，应当及时在佳木斯市人民代表大会常务委员会公报、《佳木斯日报》及网站上全文刊载。
及时办理
-/
def check_90be3d8a3bbb_54 : Rule := ⟨.time, "地方性法规公布后，其文本以及有关草案的说明、审议结果报告等，", "及时", "在佳木斯市人民代表大会常务委员会公报、《佳木斯日报》及网站上全文刊载"⟩
theorem rule_90be3d8a3bbb_54 (e : Evidence) :
    review check_90be3d8a3bbb_54 e = .complete ↔ fulfilled check_90be3d8a3bbb_54 e :=
  complete_iff check_90be3d8a3bbb_54 e
example : tests check_90be3d8a3bbb_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十五条（节选）　停工场地应当及时整理并做必要覆盖；
及时办理
-/
def check_a084b2183d8e_25 : Rule := ⟨.time, "停工场地", "及时", "整理并做必要覆盖"⟩
theorem rule_a084b2183d8e_25 (e : Evidence) :
    review check_a084b2183d8e_25 e = .complete ↔ fulfilled check_a084b2183d8e_25 e :=
  complete_iff check_a084b2183d8e_25 e
example : tests check_a084b2183d8e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十八条（节选）　街道办事处或者物业服务人应当及时委托垃圾清运作业单位将装修垃圾和废旧家具、家电等大件垃圾运至市容环境卫生行政主管部门指定的场所处置。
及时办理
-/
def check_a084b2183d8e_28 : Rule := ⟨.time, "街道办事处或者物业服务人", "及时", "委托垃圾清运作业单位将装修垃圾和废旧家具、家电等大件垃圾运至市容环境卫生行政主管部门指定的场所处置"⟩
theorem rule_a084b2183d8e_28 (e : Evidence) :
    review check_a084b2183d8e_28 e = .complete ↔ fulfilled check_a084b2183d8e_28 e :=
  complete_iff check_a084b2183d8e_28 e
example : tests check_a084b2183d8e_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第十五条（节选）　市、县（市、区）人民政府应当定期组织相关部门开展机动车停车资源普查，
周期办理
-/
def check_8f469c6285a3_15 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织相关部门开展机动车停车资源普查"⟩
theorem rule_8f469c6285a3_15 (e : Evidence) :
    review check_8f469c6285a3_15 e = .complete ↔ fulfilled check_8f469c6285a3_15 e :=
  complete_iff check_8f469c6285a3_15 e
example : tests check_8f469c6285a3_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第十一条（节选）　民政及有关部门在接到投诉和举报后，应当及时进行处理，
及时办理
-/
def check_7f0e6b209e7f_11 : Rule := ⟨.time, "民政及有关部门在接到投诉和举报后，", "及时", "进行处理"⟩
theorem rule_7f0e6b209e7f_11 (e : Evidence) :
    review check_7f0e6b209e7f_11 e = .complete ↔ fulfilled check_7f0e6b209e7f_11 e :=
  complete_iff check_7f0e6b209e7f_11 e
example : tests check_7f0e6b209e7f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第二十六条（节选）　有关部门应当向社会公布举报方式和途径，
社会公开
-/
def check_13543cb89a2a_26 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布举报方式和途径"⟩
theorem rule_13543cb89a2a_26 (e : Evidence) :
    review check_13543cb89a2a_26 e = .complete ↔ fulfilled check_13543cb89a2a_26 e :=
  complete_iff check_13543cb89a2a_26 e
example : tests check_13543cb89a2a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第十四条（节选）　建设单位应当及时报送筹备首次业主大会所需的文件资料。
及时办理
-/
def check_1e496df3e292_14 : Rule := ⟨.time, "建设单位", "及时", "报送筹备首次业主大会所需的文件资料"⟩
theorem rule_1e496df3e292_14 (e : Evidence) :
    review check_1e496df3e292_14 e = .complete ↔ fulfilled check_1e496df3e292_14 e :=
  complete_iff check_1e496df3e292_14 e
example : tests check_1e496df3e292_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第二十三条（节选）　业主委员会任期届满前3个月，应当书面告知街道办事处或者乡（镇）人民政府、居（村）民委员会。
书面方式
-/
def check_1e496df3e292_23 : Rule := ⟨.written, "业主委员会任期届满前3个月，", "书面", "告知街道办事处或者乡（镇）人民政府、居（村）民委员会"⟩
theorem rule_1e496df3e292_23 (e : Evidence) :
    review check_1e496df3e292_23 e = .complete ↔ fulfilled check_1e496df3e292_23 e :=
  complete_iff check_1e496df3e292_23 e
example : tests check_1e496df3e292_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第四十二条（节选）　原物业服务企业撤出物业管理区域，尚未选聘新物业服务企业的，街道办事处或者乡（镇）人民政府应当会同县（市）区住房和城乡建设、城市管理、公安、卫生、市场监督等部门组织提供应急服务。
会同办理
-/
def check_1e496df3e292_42 : Rule := ⟨.joint, "原物业服务企业撤出物业管理区域，尚未选聘新物业服务企业的，街道办事处或者乡（镇）人民政府", "会同县（市）区住房和城乡建设、城市管理、公安、卫生、市场监督等部门", "组织提供应急服务"⟩
theorem rule_1e496df3e292_42 (e : Evidence) :
    review check_1e496df3e292_42 e = .complete ↔ fulfilled check_1e496df3e292_42 e :=
  complete_iff check_1e496df3e292_42 e
example : tests check_1e496df3e292_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第六十二条（节选）　老旧小区改造项目验收合格后，建设单位应当及时向该小区物业服务企业或业主委员会移交相关资料，
及时办理
-/
def check_1e496df3e292_62 : Rule := ⟨.time, "老旧小区改造项目验收合格后，建设单位", "及时", "向该小区物业服务企业或业主委员会移交相关资料"⟩
theorem rule_1e496df3e292_62 (e : Evidence) :
    review check_1e496df3e292_62 e = .complete ↔ fulfilled check_1e496df3e292_62 e :=
  complete_iff check_1e496df3e292_62 e
example : tests check_1e496df3e292_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第二十五条（节选）　特种设备安全监督管理部门和其他有关部门接到电梯事故报告后，应当立即赶赴现场，
立即办理
-/
def check_f9bdb0fbea7b_25 : Rule := ⟨.time, "特种设备安全监督管理部门和其他有关部门接到电梯事故报告后，", "立即", "赶赴现场"⟩
theorem rule_f9bdb0fbea7b_25 (e : Evidence) :
    review check_f9bdb0fbea7b_25 e = .complete ↔ fulfilled check_f9bdb0fbea7b_25 e :=
  complete_iff check_f9bdb0fbea7b_25 e
example : tests check_f9bdb0fbea7b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
