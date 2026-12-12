import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第十五条（节选）　畜禽养殖专业户、畜禽散养户应当及时对畜禽粪便、污水等进行科学处置，
及时办理
-/
def check_84cd01a5f514_15 : Rule := ⟨.time, "畜禽养殖专业户、畜禽散养户", "及时", "对畜禽粪便、污水等进行科学处置"⟩
theorem rule_84cd01a5f514_15 (e : Evidence) :
    review check_84cd01a5f514_15 e = .complete ↔ fulfilled check_84cd01a5f514_15 e :=
  complete_iff check_84cd01a5f514_15 e
example : tests check_84cd01a5f514_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第二十五条（节选）　养老机构服务主体资质、服务项目、服务内容、收费标准、收费依据应当向社会公布并接受监督。
社会公开
-/
def check_a71f237d9f2d_25 : Rule := ⟨.publicNotice, "养老机构服务主体资质、服务项目、服务内容、收费标准、收费依据", "向社会", "公布并接受监督"⟩
theorem rule_a71f237d9f2d_25 (e : Evidence) :
    review check_a71f237d9f2d_25 e = .complete ↔ fulfilled check_a71f237d9f2d_25 e :=
  complete_iff check_a71f237d9f2d_25 e
example : tests check_a71f237d9f2d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第八条（节选）　对投诉、举报应当及时调查处理，
及时办理
-/
def check_d7c4982696b7_8 : Rule := ⟨.time, "对投诉、举报", "及时", "调查处理"⟩
theorem rule_d7c4982696b7_8 (e : Evidence) :
    review check_d7c4982696b7_8 e = .complete ↔ fulfilled check_d7c4982696b7_8 e :=
  complete_iff check_d7c4982696b7_8 e
example : tests check_d7c4982696b7_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第二十二条（节选）　在公共场所举办文化、体育、娱乐、贸易、庆典、集会等活动，应当及时清除垃圾，
及时办理
-/
def check_d7c4982696b7_22 : Rule := ⟨.time, "在公共场所举办文化、体育、娱乐、贸易、庆典、集会等活动，", "及时", "清除垃圾"⟩
theorem rule_d7c4982696b7_22 (e : Evidence) :
    review check_d7c4982696b7_22 e = .complete ↔ fulfilled check_d7c4982696b7_22 e :=
  complete_iff check_d7c4982696b7_22 e
example : tests check_d7c4982696b7_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第七条（节选）　昌宁县人民政府应当向社会公布举报电话、电子邮箱，
社会公开
-/
def check_d7ca7bd1ef78_7 : Rule := ⟨.publicNotice, "昌宁县人民政府", "向社会", "公布举报电话、电子邮箱"⟩
theorem rule_d7ca7bd1ef78_7 (e : Evidence) :
    review check_d7ca7bd1ef78_7 e = .complete ↔ fulfilled check_d7ca7bd1ef78_7 e :=
  complete_iff check_d7ca7bd1ef78_7 e
example : tests check_d7ca7bd1ef78_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第九条（节选）　昌宁县人民政府应当定期组织有关部门和专家对昌宁田园城市保护规划实施情况进行评估；
周期办理
-/
def check_d7ca7bd1ef78_9 : Rule := ⟨.period, "昌宁县人民政府", "定期", "组织有关部门和专家对昌宁田园城市保护规划实施情况进行评估"⟩
theorem rule_d7ca7bd1ef78_9 (e : Evidence) :
    review check_d7ca7bd1ef78_9 e = .complete ↔ fulfilled check_d7ca7bd1ef78_9 e :=
  complete_iff check_d7ca7bd1ef78_9 e
example : tests check_d7ca7bd1ef78_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第八条（节选）　市、县（市、区）人民政府应当向社会公开举报渠道，
社会公开
-/
def check_98ccfe2faed2_8 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府", "向社会", "公开举报渠道"⟩
theorem rule_98ccfe2faed2_8 (e : Evidence) :
    review check_98ccfe2faed2_8 e = .complete ↔ fulfilled check_98ccfe2faed2_8 e :=
  complete_iff check_98ccfe2faed2_8 e
example : tests check_98ccfe2faed2_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
