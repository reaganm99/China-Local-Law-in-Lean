import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第二十六条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_15b3136bd09d_26 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_15b3136bd09d_26 (e : Evidence) :
    review check_15b3136bd09d_26 e = .complete ↔ fulfilled check_15b3136bd09d_26 e :=
  complete_iff check_15b3136bd09d_26 e
example : tests check_15b3136bd09d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第十三条（节选）　用于遗址保护管理的各类资金，应当按照有关法律、法规规定使用管理，
依指定依据办理
-/
def check_9abb529e6cd5_13 : Rule := ⟨.basis, "用于遗址保护管理的各类资金，", "按照有关法律、法规规定", "使用管理"⟩
theorem rule_9abb529e6cd5_13 (e : Evidence) :
    review check_9abb529e6cd5_13 e = .complete ↔ fulfilled check_9abb529e6cd5_13 e :=
  complete_iff check_9abb529e6cd5_13 e
example : tests check_9abb529e6cd5_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第四十三条（节选）　市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在宝鸡市人民代表大会常务委员会公报和中国人大网、陕西人大网、宝鸡人大网以及宝鸡日报上刊载。
及时办理
-/
def check_b74a5cc24ea3_43 : Rule := ⟨.time, "市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在宝鸡市人民代表大会常务委员会公报和中国人大网、陕西人大网、宝鸡人大网以及宝鸡日报上刊载"⟩
theorem rule_b74a5cc24ea3_43 (e : Evidence) :
    review check_b74a5cc24ea3_43 e = .complete ↔ fulfilled check_b74a5cc24ea3_43 e :=
  complete_iff check_b74a5cc24ea3_43 e
example : tests check_b74a5cc24ea3_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第九条（节选）　未达到国家大气环境质量标准的地区的市、县（区）人民政府，应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_0af3265117b0_9 : Rule := ⟨.time, "未达到国家大气环境质量标准的地区的市、县（区）人民政府，", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_0af3265117b0_9 (e : Evidence) :
    review check_0af3265117b0_9 e = .complete ↔ fulfilled check_0af3265117b0_9 e :=
  complete_iff check_0af3265117b0_9 e
example : tests check_0af3265117b0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第十六条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_0af3265117b0_16 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_0af3265117b0_16 (e : Evidence) :
    review check_0af3265117b0_16 e = .complete ↔ fulfilled check_0af3265117b0_16 e :=
  complete_iff check_0af3265117b0_16 e
example : tests check_0af3265117b0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第九条（节选）　在调查中发现濒临消失的非物质文化遗产应当立即予以记录、收集有关实物，
立即办理
-/
def check_9ccd462ab41d_9 : Rule := ⟨.time, "在调查中发现濒临消失的非物质文化遗产", "立即", "予以记录、收集有关实物"⟩
theorem rule_9ccd462ab41d_9 (e : Evidence) :
    review check_9ccd462ab41d_9 e = .complete ↔ fulfilled check_9ccd462ab41d_9 e :=
  complete_iff check_9ccd462ab41d_9 e
example : tests check_9ccd462ab41d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第三十条（节选）　市、县（区）人民政府应当定期组织生态环境、水利等有关部门及供水单位，
周期办理
-/
def check_5fac70c1f092_30 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "组织生态环境、水利等有关部门及供水单位"⟩
theorem rule_5fac70c1f092_30 (e : Evidence) :
    review check_5fac70c1f092_30 e = .complete ↔ fulfilled check_5fac70c1f092_30 e :=
  complete_iff check_5fac70c1f092_30 e
example : tests check_5fac70c1f092_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
