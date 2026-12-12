import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十九条（节选）　市、县（市、区）人民政府及有关部门应当及时总结、复制、推广行之有效的经验和做法，
及时办理
-/
def check_3c6a2eefc720_49 : Rule := ⟨.time, "市、县（市、区）人民政府及有关部门", "及时", "总结、复制、推广行之有效的经验和做法"⟩
theorem rule_3c6a2eefc720_49 (e : Evidence) :
    review check_3c6a2eefc720_49 e = .complete ↔ fulfilled check_3c6a2eefc720_49 e :=
  complete_iff check_3c6a2eefc720_49 e
example : tests check_3c6a2eefc720_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第二十二条（节选）　养犬人、犬只经营机构、犬只收容场所应当按照国家有关规定做好病死犬只的无害化处理，
依指定依据办理
-/
def check_4f3fb5581378_22 : Rule := ⟨.basis, "养犬人、犬只经营机构、犬只收容场所", "按照国家有关规定", "做好病死犬只的无害化处理"⟩
theorem rule_4f3fb5581378_22 (e : Evidence) :
    review check_4f3fb5581378_22 e = .complete ↔ fulfilled check_4f3fb5581378_22 e :=
  complete_iff check_4f3fb5581378_22 e
example : tests check_4f3fb5581378_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十条（节选）　市、县（市、区）水行政主管部门应当会同有关部门制定地下水超采区综合治理方案，
会同办理
-/
def check_399ec06182be_10 : Rule := ⟨.joint, "市、县（市、区）水行政主管部门", "会同有关部门", "制定地下水超采区综合治理方案"⟩
theorem rule_399ec06182be_10 (e : Evidence) :
    review check_399ec06182be_10 e = .complete ↔ fulfilled check_399ec06182be_10 e :=
  complete_iff check_399ec06182be_10 e
example : tests check_399ec06182be_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第十八条（节选）　主要道路两侧和重点地区内的建筑物、构筑物和其他设施的外立面应当定期清洗、粉刷或者整饰。
周期办理
-/
def check_9747cfaed074_18 : Rule := ⟨.period, "主要道路两侧和重点地区内的建筑物、构筑物和其他设施的外立面", "定期", "清洗、粉刷或者整饰"⟩
theorem rule_9747cfaed074_18 (e : Evidence) :
    review check_9747cfaed074_18 e = .complete ↔ fulfilled check_9747cfaed074_18 e :=
  complete_iff check_9747cfaed074_18 e
example : tests check_9747cfaed074_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第七条（节选）　市、县（市、区）人民政府燃气管理部门应当会同有关部门按照国家和省有关规定，
会同办理
-/
def check_20b1da958355_7 : Rule := ⟨.joint, "市、县（市、区）人民政府燃气管理部门", "会同有关部门", "按照国家和省有关规定"⟩
theorem rule_20b1da958355_7 (e : Evidence) :
    review check_20b1da958355_7 e = .complete ↔ fulfilled check_20b1da958355_7 e :=
  complete_iff check_20b1da958355_7 e
example : tests check_20b1da958355_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第十三条（节选）　市、县（市、区）人民政府燃气管理部门应当会同有关部门建立相应机制，
会同办理
-/
def check_20b1da958355_13 : Rule := ⟨.joint, "市、县（市、区）人民政府燃气管理部门", "会同有关部门", "建立相应机制"⟩
theorem rule_20b1da958355_13 (e : Evidence) :
    review check_20b1da958355_13 e = .complete ↔ fulfilled check_20b1da958355_13 e :=
  complete_iff check_20b1da958355_13 e
example : tests check_20b1da958355_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第三十二条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_20b1da958355_32 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营企业", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_20b1da958355_32 (e : Evidence) :
    review check_20b1da958355_32 e = .complete ↔ fulfilled check_20b1da958355_32 e :=
  complete_iff check_20b1da958355_32 e
example : tests check_20b1da958355_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第十条（节选）　机关、团体、企业、事业单位应当按照国家有关规定制定本单位灭火和应急疏散预案，
依指定依据办理
-/
def check_d5d737dec897_10 : Rule := ⟨.basis, "机关、团体、企业、事业单位", "按照国家有关规定", "制定本单位灭火和应急疏散预案"⟩
theorem rule_d5d737dec897_10 (e : Evidence) :
    review check_d5d737dec897_10 e = .complete ↔ fulfilled check_d5d737dec897_10 e :=
  complete_iff check_d5d737dec897_10 e
example : tests check_d5d737dec897_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
